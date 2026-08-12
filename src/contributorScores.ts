import { boardForDiscipline } from "./scienceBoards";
import type { ScienceRecord } from "./scienceTypes";
import type { MathRecord } from "./types";

export type ContributorType = "organization" | "individual";

export interface ContributorIdentity {
  slug: string;
  name: string;
  type: ContributorType;
}

export interface ContributorAttribution {
  recordKey: string;
  entity: ContributorIdentity;
  role: string;
  creditEligible: boolean;
  evidenceUrl: string;
  evidenceNote: string;
}

export interface ContributorAttributionResponse {
  updatedAt: string;
  metric: string;
  individualCoverage: string;
  attributions: ContributorAttribution[];
}

export interface ContributionRecord {
  key: string;
  boardSlug: string;
  boardName: string;
  title: string;
  href: string;
  publishedAt: string;
  attributions: ContributorAttribution[];
}

export interface ContributorScore {
  entity: ContributorIdentity;
  contributions: number;
  boards: string[];
  latestAt: string;
  records: Array<ContributionRecord & { attribution: ContributorAttribution }>;
}

function compareAscii(left: string, right: string): number {
  return left < right ? -1 : left > right ? 1 : 0;
}

function attributionsByRecord(attributions: ContributorAttribution[]): Map<string, ContributorAttribution[]> {
  const byRecord = new Map<string, ContributorAttribution[]>();
  for (const attribution of attributions) {
    if (!attribution.creditEligible) continue;
    const bucket = byRecord.get(attribution.recordKey) ?? [];
    bucket.push(attribution);
    byRecord.set(attribution.recordKey, bucket);
  }
  return byRecord;
}

export function scienceContributionRecords(
  records: ScienceRecord[],
  attributions: ContributorAttribution[],
): ContributionRecord[] {
  const byRecord = attributionsByRecord(attributions);
  return records.flatMap((record) => {
    const board = boardForDiscipline(record.discipline);
    if (!board) return [];
    const key = `science:${record.id}`;
    return [{
      key,
      boardSlug: board.slug,
      boardName: board.name,
      title: record.title,
      href: `/boards/${board.slug}#record/${encodeURIComponent(record.id)}`,
      publishedAt: `${record.publication_year}-01-01`,
      attributions: byRecord.get(key) ?? [],
    }];
  });
}

export function mathContributionRecords(
  records: MathRecord[],
  attributions: ContributorAttribution[],
): ContributionRecord[] {
  const byRecord = attributionsByRecord(attributions);
  return records
    .filter((record) => record.novelty === "new-result" || record.novelty === "human-ai")
    .map((record) => {
      const key = `math:${record.slug}`;
      const evidenceUrl = record.sources.find((source) => source.primary)?.url ?? record.sources[0]?.url ?? "";
      const labAttributions: ContributorAttribution[] = record.labs.map((lab) => ({
        recordKey: key,
        entity: { slug: lab.slug, name: lab.name, type: "organization" },
        role: "AI lab or research team",
        creditEligible: true,
        evidenceUrl,
        evidenceNote: "Structured record-level attribution in the Math Board registry.",
      }));
      const sidecar = byRecord.get(key) ?? [];
      const seen = new Set(labAttributions.map((item) => `${item.entity.type}:${item.entity.slug}`));
      return {
        key,
        boardSlug: "mathematics",
        boardName: "Math Board",
        title: record.title,
        href: `/math#result/${encodeURIComponent(record.slug)}`,
        publishedAt: record.eventDate,
        attributions: [...labAttributions, ...sidecar.filter((item) => !seen.has(`${item.entity.type}:${item.entity.slug}`))],
      };
    });
}

export function buildContributorScores(
  records: ContributionRecord[],
  type: ContributorType,
): ContributorScore[] {
  const scores = new Map<string, ContributorScore>();

  for (const record of records) {
    const seenOnRecord = new Set<string>();
    for (const attribution of record.attributions) {
      if (attribution.entity.type !== type || seenOnRecord.has(attribution.entity.slug)) continue;
      seenOnRecord.add(attribution.entity.slug);
      const score = scores.get(attribution.entity.slug) ?? {
        entity: attribution.entity,
        contributions: 0,
        boards: [],
        latestAt: record.publishedAt,
        records: [],
      };
      score.contributions += 1;
      if (!score.boards.includes(record.boardName)) score.boards.push(record.boardName);
      if (record.publishedAt > score.latestAt) score.latestAt = record.publishedAt;
      score.records.push({ ...record, attribution });
      scores.set(attribution.entity.slug, score);
    }
  }

  return [...scores.values()]
    .map((score) => ({
      ...score,
      boards: [...score.boards].sort(compareAscii),
      records: [...score.records].sort((left, right) =>
        compareAscii(right.publishedAt, left.publishedAt) || compareAscii(left.key, right.key)),
    }))
    .sort((left, right) =>
      right.contributions - left.contributions
      || compareAscii(right.latestAt, left.latestAt)
      || compareAscii(left.entity.slug, right.entity.slug));
}

export function contributorCoverage(records: ContributionRecord[], type: ContributorType): number {
  return records.filter((record) => record.attributions.some((attribution) => attribution.entity.type === type)).length;
}

export function competitionRanks(scores: ContributorScore[]): number[] {
  let rank = 0;
  let previousTotal: number | null = null;
  return scores.map((score, index) => {
    if (score.contributions !== previousTotal) rank = index + 1;
    previousTotal = score.contributions;
    return rank;
  });
}
