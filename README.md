# Science Board

Science Board is a provenance-first registry of discoveries made with AI across scientific disciplines. The former AIMathBase experience is now the dedicated [Math Board](https://scienceboard.sqlan.workers.dev/math); the old hostname redirects there.

The live product follows one rule: **the caveat travels with the claim**. Science records keep the AI contribution, human scientific work, validation stage, source links, novelty scope, and limiting caveat separate. Mathematics keeps its existing outcome, novelty, formal-verification, attribution, and source model.

## Current reviewed coverage

The cross-science seed census contains 37 reviewed study-level cases in nine populated discipline groups: astronomy; Earth and planetary science; archaeology and paleontology; chemistry and materials; biomedical science; genomics and virology; ecology and animal behaviour; neuroscience; and social and behavioural science. Thirty-three are Tier A and four are Tier B under the science methodology.

Math Board contains 107 reviewed records across 73 mathematical fields, with links to papers, formal-proof repositories, original announcements, expert reviews, project pages, and canonical problem trackers.

These are curated collections, not systematic reviews, claims of completeness, or proof of historical priority. A discipline appears as a public board only after at least one reviewed record is present; zero-result research areas remain in the internal coverage ledger.

Science Board currently exposes ten populated boards: Math Board plus nine cross-science discipline boards.

## Math Board

Math Board distinguishes:

- `proved`, `disproved`, `discovered`, `formalized`, and `benchmark` outcomes;
- new results from human–AI work, rediscoveries, formalizations, and capability-only demonstrations;
- formal kernel checking, publication, expert checking, and reported-but-unverified claims.

Its interface retains full-text search, outcome/novelty/evidence/field filters, evidence drawers, stable result hash links, and its JSON export. It also has a local organization and named-contributor leaderboard.

The global leaderboard and every local board use the same metric: one reviewed contribution per eligible record and explicitly attributed entity. All included science records are eligible; Math Board includes records labelled `new-result` or `human-ai`. Shared work gives each named entity one full, non-additive credit. Rankings measure this registry's reviewed attribution, not scientific impact or absolute productivity. Individual attribution is deliberately limited to people with a source-backed, record-specific material role; missing names mean not yet reviewed.

## Architecture

- React + TypeScript + Vite frontend
- Cloudflare Worker API and static-asset delivery
- Cloudflare D1 for the versioned Mathematics registry
- A versioned, inspectable cross-science research artifact and public JSON asset
- A source-backed leaderboard attribution ledger generated into a public JSON asset
- SQL migrations checked into the repository for Mathematics changes
- GitHub issue forms for submissions and corrections

API routes:

- `GET /api/science`
- `GET /api/science/records/:id`
- `GET /api/science/export.json`
- `GET /api/science/export.json?board=:slug`
- `GET /api/records`
- `GET /api/records/:slug`
- `GET /api/meta`
- `GET /api/export.json`
- `GET /api/health`

## Run locally

Use Node 22 or newer and pnpm.

```bash
pnpm install
pnpm db:migrate:local
pnpm build
pnpm cf:dev
```

Open `http://127.0.0.1:8787`.

Run the complete local validation:

```bash
pnpm check
```

## Deployment and legacy URL

- Canonical product: `https://scienceboard.sqlan.workers.dev/`
- Math Board: `https://scienceboard.sqlan.workers.dev/math`
- Global leaderboard: `https://scienceboard.sqlan.workers.dev/leaderboard`
- Legacy AIMathBase hostname: `https://aimathbase.sqlan.workers.dev/` permanently redirects browser navigation to Math Board.
- Legacy `/api/*` routes remain available for existing integrations.

The two Workers share the same built assets, Worker code, and D1 binding. Deploy the canonical Worker first and the legacy redirect second:

```bash
pnpm check
pnpm cf:deploy
pnpm cf:deploy:legacy
```

## Add a reviewed record

For a public contribution, use the submission issue form and provide direct sources. Submissions are reviewed and added manually.

For Math Board:

1. Add a new numbered SQL migration. Do not rewrite an already-deployed migration.
2. Include at least one direct evidence link and a specific caveat.
3. State what the AI did and what people did.
4. Use the narrowest defensible outcome and novelty labels.
5. Apply and inspect the migration locally before opening a pull request.

For a science-board record, update the bounded research ledger and regenerate `artifact.json` and `public/data/science-registry.json` from the same reviewed data. Preserve the AI role, human role, evidence stage, tier, source links, exact reported result, and caveat. Add leaderboard attribution only when an organization or individual has a direct source for a material record-level role, then regenerate `public/data/leaderboard-attributions.json`.

See the [Mathematics methodology](./METHODOLOGY.md), [science methodology](./docs/research/ai-science-discoveries-2026-08-02/METHODOLOGY.md), and [contribution guide](./CONTRIBUTING.md).

## Data reuse

The API exports are intended for research and noncommercial reuse with attribution to Science Board/Math Board and the linked original sources. Source papers, repositories, posts, and project pages retain their own licenses and terms.

## License

The application code is released under the MIT License. Facts and citations remain subject to the rights and terms of their original sources.
