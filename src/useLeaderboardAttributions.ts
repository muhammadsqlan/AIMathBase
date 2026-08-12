import { useEffect, useState } from "react";
import type { ContributorAttributionResponse } from "./contributorScores";

export function useLeaderboardAttributions() {
  const [data, setData] = useState<ContributorAttributionResponse | null>(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);

  useEffect(() => {
    const controller = new AbortController();
    fetch("/data/leaderboard-attributions.json", { cache: "no-cache", signal: controller.signal })
      .then(async (response) => {
        if (!response.ok) throw new Error(`Leaderboard attribution request failed (${response.status})`);
        return (await response.json()) as ContributorAttributionResponse;
      })
      .then(setData)
      .catch((reason: unknown) => {
        if (reason instanceof DOMException && reason.name === "AbortError") return;
        setError(reason instanceof Error ? reason.message : "Could not load leaderboard attribution");
      })
      .finally(() => { if (!controller.signal.aborted) setLoading(false); });
    return () => controller.abort();
  }, []);

  return { data, loading, error };
}
