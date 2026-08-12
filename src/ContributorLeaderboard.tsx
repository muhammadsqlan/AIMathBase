import { ArrowRight, ArrowUpRight, CircleAlert } from "lucide-react";
import { useMemo, useRef, useState } from "react";
import {
  buildContributorScores,
  competitionRanks,
  contributorCoverage,
  type ContributionRecord,
  type ContributorType,
} from "./contributorScores";

interface ContributorLeaderboardProps {
  records: ContributionRecord[];
  title: string;
  loading?: boolean;
  error?: string | null;
  organizationScopeNote?: string;
}

function yearFromDate(value: string): string {
  return value.slice(0, 4);
}

export function ContributorLeaderboard({
  records,
  title,
  loading = false,
  error = null,
  organizationScopeNote,
}: ContributorLeaderboardProps) {
  const [type, setType] = useState<ContributorType>("organization");
  const scores = useMemo(() => buildContributorScores(records, type), [records, type]);
  const [selectedSlug, setSelectedSlug] = useState<string | null>(null);
  const organizationCount = useMemo(() => buildContributorScores(records, "organization").length, [records]);
  const individualCount = useMemo(() => buildContributorScores(records, "individual").length, [records]);
  const namedCoverage = contributorCoverage(records, "individual");
  const detailRef = useRef<HTMLElement>(null);
  const ranks = useMemo(() => competitionRanks(scores), [scores]);

  const selected = scores.find((score) => score.entity.slug === selectedSlug) ?? scores[0] ?? null;
  const selectedIndex = selected ? scores.indexOf(selected) : -1;
  const entityLabel = type === "organization" ? "Lab / organization" : "Named contributor";

  function selectContributor(slug: string) {
    setSelectedSlug(slug);
    if (!window.matchMedia("(max-width: 900px)").matches) return;
    window.requestAnimationFrame(() => {
      detailRef.current?.scrollIntoView({ behavior: "smooth", block: "start" });
      detailRef.current?.focus({ preventScroll: true });
    });
  }

  return (
    <main className="labs-page" id="leaderboard">
      <section className="labs-hero">
        <h1>{title}</h1>
        <div className="leaderboard-tabs" role="group" aria-label="Leaderboard type">
          <button type="button" aria-pressed={type === "organization"} onClick={() => setType("organization")}>Labs &amp; organizations</button>
          <button type="button" aria-pressed={type === "individual"} onClick={() => setType("individual")}>Named contributors</button>
        </div>
        <p className="leaderboard-method">
          {type === "organization"
            ? `One reviewed contribution per eligible registry record and explicitly credited organization. Shared credits are non-additive.${organizationScopeNote ? ` ${organizationScopeNote}` : ""}`
            : `Named individual attribution is reviewed for ${namedCoverage} of ${records.length} eligible records. Missing names mean not yet reviewed, not zero contribution.`}
          {" "}Equal contribution totals share a rank.
        </p>
        <dl className="score-summary" aria-label="Leaderboard summary">
          <div><dt>Organizations</dt><dd>{organizationCount}</dd></div>
          <div><dt>Named people</dt><dd>{individualCount}</dd></div>
          <div><dt>Eligible records</dt><dd>{records.length}</dd></div>
        </dl>
      </section>

      <section className="labs-layout" aria-label={`${title} ${type} rankings`}>
        <div className="leaderboard-panel">
          {loading && <div className="empty-state"><span className="loader" /> Loading…</div>}
          {error && <div className="empty-state error-state"><CircleAlert /> {error}</div>}
          {!loading && !error && scores.length === 0 && <div className="empty-state">No reviewed attributions.</div>}

          {!loading && !error && scores.length > 0 && (
            <div className="leaderboard-scroll">
              <table className="leaderboard-table contributor-table">
                <thead>
                  <tr>
                    <th scope="col">Rank</th>
                    <th scope="col">{entityLabel}</th>
                    <th scope="col">Contributions</th>
                    <th scope="col">Boards</th>
                    <th scope="col">Latest</th>
                  </tr>
                </thead>
                <tbody>
                  {scores.map((score, index) => (
                    <tr key={score.entity.slug} className={score.entity.slug === selected?.entity.slug ? "is-selected" : undefined}>
                      <td className="rank-cell">{ranks[index]}</td>
                      <th scope="row">
                        <button type="button" onClick={() => selectContributor(score.entity.slug)} aria-pressed={score.entity.slug === selected?.entity.slug}>
                          <strong>{score.entity.name}</strong>
                          <small>{type === "organization" ? "Lab or organization" : "Named individual"}</small>
                        </button>
                      </th>
                      <td className="score-cell">{score.contributions}</td>
                      <td>{score.boards.length}</td>
                      <td>{yearFromDate(score.latestAt)}</td>
                    </tr>
                  ))}
                </tbody>
              </table>
            </div>
          )}
        </div>

        <aside ref={detailRef} className="lab-detail-panel" aria-label="Selected leaderboard entry detail" tabIndex={-1}>
          {selected ? (
            <div className="lab-detail-inner">
              <div className="lab-detail-topline"><span>#{ranks[selectedIndex]}</span><span>{type === "organization" ? "Organization" : "Named contributor"}</span></div>
              <h2>{selected.entity.name}</h2>
              <div className="lab-score-callout"><strong>{selected.contributions}</strong><span>reviewed {selected.contributions === 1 ? "contribution" : "contributions"}</span></div>
              <dl className="lab-metrics contributor-metrics">
                <div><dt>Boards</dt><dd>{selected.boards.length}</dd></div>
                <div><dt>Latest</dt><dd>{yearFromDate(selected.latestAt)}</dd></div>
              </dl>

              <section className="credited-results">
                <h3>Credited records</h3>
                {selected.records.map((record) => (
                  <div className="credited-result" key={record.key}>
                    <a href={record.href}>
                      <span><small>{record.boardName} · {yearFromDate(record.publishedAt)}</small>{record.title}</span>
                      <ArrowRight size={15} aria-hidden="true" />
                    </a>
                    <a className="credited-evidence" href={record.attribution.evidenceUrl} target="_blank" rel="noreferrer">
                      {record.attribution.role}<ArrowUpRight size={13} aria-hidden="true" />
                    </a>
                  </div>
                ))}
              </section>
            </div>
          ) : <div className="detail-placeholder">Select an entry.</div>}
        </aside>
      </section>
    </main>
  );
}
