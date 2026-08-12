import { describe, expect, it } from "vitest";
import {
  buildContributorScores,
  competitionRanks,
  contributorCoverage,
  mathContributionRecords,
  type ContributionRecord,
} from "./contributorScores";
import type { MathRecord } from "./types";

function contribution(
  key: string,
  boardName: string,
  publishedAt: string,
  entities: Array<{ slug: string; name: string; type: "organization" | "individual" }>,
): ContributionRecord {
  return {
    key,
    boardSlug: boardName.toLocaleLowerCase(),
    boardName,
    title: key,
    href: `/${key}`,
    publishedAt,
    attributions: entities.map((entity) => ({
      recordKey: key,
      entity,
      role: "Contributor",
      creditEligible: true,
      evidenceUrl: "https://example.com/source",
      evidenceNote: "Explicit contribution.",
    })),
  };
}

describe("contributor leaderboard scoring", () => {
  it("gives shared work one full, non-additive credit to each named entity", () => {
    const records = [contribution("science:one", "Astronomy", "2026-01-01", [
      { slug: "alpha-lab", name: "Alpha Lab", type: "organization" },
      { slug: "beta-lab", name: "Beta Lab", type: "organization" },
    ])];

    expect(buildContributorScores(records, "organization").map((score) => score.contributions)).toEqual([1, 1]);
  });

  it("deduplicates repeated roles for one entity on one record", () => {
    const record = contribution("science:one", "Astronomy", "2026-01-01", [
      { slug: "alpha-lab", name: "Alpha Lab", type: "organization" },
      { slug: "alpha-lab", name: "Alpha Lab", type: "organization" },
    ]);

    expect(buildContributorScores([record], "organization")[0]?.contributions).toBe(1);
  });

  it("separates organizations and people and reports reviewed person coverage", () => {
    const records = [
      contribution("science:one", "Astronomy", "2025-01-01", [
        { slug: "alpha-lab", name: "Alpha Lab", type: "organization" },
        { slug: "ada", name: "Ada", type: "individual" },
      ]),
      contribution("science:two", "Biomedical", "2026-01-01", [
        { slug: "alpha-lab", name: "Alpha Lab", type: "organization" },
      ]),
    ];

    expect(buildContributorScores(records, "organization")[0]).toMatchObject({ contributions: 2, boards: ["Astronomy", "Biomedical"] });
    expect(buildContributorScores(records, "individual")).toHaveLength(1);
    expect(contributorCoverage(records, "individual")).toBe(1);
  });

  it("uses latest contribution and then canonical ASCII slug as deterministic tie-breakers", () => {
    const records = [
      contribution("science:one", "Astronomy", "2025-01-01", [{ slug: "zeta", name: "Zeta", type: "organization" }]),
      contribution("science:two", "Astronomy", "2026-01-01", [{ slug: "beta", name: "Beta", type: "organization" }]),
      contribution("science:three", "Astronomy", "2026-01-01", [{ slug: "alpha", name: "Alpha", type: "organization" }]),
    ];

    expect(buildContributorScores(records, "organization").map((score) => score.entity.slug)).toEqual(["alpha", "beta", "zeta"]);
  });

  it("gives equal contribution totals the same visible competition rank", () => {
    const records = [
      contribution("science:one", "Astronomy", "2025-01-01", [{ slug: "alpha", name: "Alpha", type: "organization" }]),
      contribution("science:two", "Astronomy", "2025-01-02", [{ slug: "beta", name: "Beta", type: "organization" }]),
      contribution("science:three", "Astronomy", "2025-01-03", [{ slug: "gamma", name: "Gamma", type: "organization" }]),
      contribution("science:four", "Astronomy", "2025-01-04", [{ slug: "gamma", name: "Gamma", type: "organization" }]),
    ];

    expect(competitionRanks(buildContributorScores(records, "organization"))).toEqual([1, 2, 2]);
  });

  it("uses the same record union for global and local contribution totals", () => {
    const records = [
      contribution("science:one", "Astronomy", "2025-01-01", [{ slug: "alpha", name: "Alpha", type: "organization" }]),
      contribution("science:two", "Biomedical", "2026-01-01", [{ slug: "alpha", name: "Alpha", type: "organization" }]),
    ];
    const global = buildContributorScores(records, "organization")[0]?.contributions;
    const localTotal = ["Astronomy", "Biomedical"].reduce((sum, board) => (
      sum + (buildContributorScores(records.filter((record) => record.boardName === board), "organization")[0]?.contributions ?? 0)
    ), 0);

    expect(global).toBe(localTotal);
  });

  it("includes new and human-AI Math work but excludes non-result novelty classes", () => {
    const base: MathRecord = {
      id: 1,
      slug: "new-proof",
      title: "New proof",
      summary: "Summary",
      outcome: "proved",
      novelty: "new-result",
      domain: "Number theory",
      eventDate: "2026-01-01",
      aiSystem: "System",
      aiRole: "Found a route.",
      humanRole: "Checked it.",
      verification: "Checked.",
      verificationTier: "expert",
      caveat: "Narrow result.",
      featured: false,
      tags: [],
      sources: [{ kind: "paper", title: "Paper", url: "https://example.com/paper", primary: true }],
      labs: [{ slug: "alpha", name: "Alpha", kind: "company" }],
    };
    const records = mathContributionRecords([
      base,
      { ...base, id: 2, slug: "collaboration", novelty: "human-ai" },
      { ...base, id: 3, slug: "formalization", novelty: "formalization" },
    ], []);

    expect(records.map((record) => record.key)).toEqual(["math:new-proof", "math:collaboration"]);
  });
});
