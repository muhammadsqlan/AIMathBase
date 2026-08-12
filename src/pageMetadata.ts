import { boardBySlug } from "./scienceBoards";

export interface PageMetadata {
  title: string;
  description: string;
  canonicalUrl: string;
}

const ORIGIN = "https://scienceboard.sqlan.workers.dev";
const SCIENCE_DESCRIPTION = "A provenance-first registry of discoveries made with AI across scientific disciplines, with AI roles, human work, validation, sources, and caveats kept separate.";
const MATH_DESCRIPTION = "A source-first registry of mathematical results proved, disproved, improved, or formally verified with AI involvement.";

function normalizePath(path: string): string {
  const normalized = path.replace(/\/+$/, "") || "/";
  return normalized.startsWith("/") ? normalized : `/${normalized}`;
}

function titleForSciencePath(path: string): string {
  if (path === "/leaderboard") return "Global leaderboard — Science Board";
  if (path === "/method") return "Data — Science Board";

  const leaderboardMatch = path.match(/^\/boards\/([a-z0-9-]+)\/leaderboard$/);
  if (leaderboardMatch) {
    const board = boardBySlug(leaderboardMatch[1]);
    if (board && !board.original) return `${board.name} leaderboard — Science Board`;
  }

  const boardMatch = path.match(/^\/boards\/([a-z0-9-]+)$/);
  if (boardMatch) {
    const board = boardBySlug(boardMatch[1]);
    if (board && !board.original) return `${board.name} — Science Board`;
  }

  return "Science Board";
}

export function pageMetadataForPath(path: string, scienceTitle?: string): PageMetadata {
  const normalizedPath = normalizePath(path);
  if (normalizedPath === "/math" || normalizedPath === "/math/leaderboard") {
    return {
      title: normalizedPath === "/math" ? "Math Board" : "Math Board leaderboard",
      description: MATH_DESCRIPTION,
      canonicalUrl: `${ORIGIN}${normalizedPath}`,
    };
  }

  return {
    title: scienceTitle ?? titleForSciencePath(normalizedPath),
    description: SCIENCE_DESCRIPTION,
    canonicalUrl: `${ORIGIN}${normalizedPath === "/" ? "/" : normalizedPath}`,
  };
}
