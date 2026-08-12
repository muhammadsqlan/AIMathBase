import { readFileSync, readdirSync, writeFileSync } from "node:fs";
import { dirname, join, resolve } from "node:path";
import { fileURLToPath } from "node:url";

const baseDir = dirname(fileURLToPath(import.meta.url));
const repositoryRoot = resolve(baseDir, "../../..");
const sourcePath = join(baseDir, "leaderboard_attributions.csv");
const outputPath = join(repositoryRoot, "public/data/leaderboard-attributions.json");
const checkOnly = process.argv.includes("--check");

function parseCsv(text) {
  const rows = [];
  let row = [];
  let field = "";
  let quoted = false;

  for (let index = 0; index < text.length; index += 1) {
    const character = text[index];
    const next = text[index + 1];
    if (quoted) {
      if (character === '"' && next === '"') {
        field += '"';
        index += 1;
      } else if (character === '"') quoted = false;
      else field += character;
    } else if (character === '"') quoted = true;
    else if (character === ",") {
      row.push(field);
      field = "";
    } else if (character === "\n") {
      row.push(field.replace(/\r$/, ""));
      if (row.some((value) => value !== "")) rows.push(row);
      row = [];
      field = "";
    } else field += character;
  }

  if (field !== "" || row.length > 0) {
    row.push(field.replace(/\r$/, ""));
    if (row.some((value) => value !== "")) rows.push(row);
  }

  const [headers, ...dataRows] = rows;
  return dataRows.map((values) => Object.fromEntries(headers.map((header, index) => [header, values[index] ?? ""])));
}

function mathRecordKeys() {
  const migrationsDir = join(repositoryRoot, "migrations");
  const keys = new Set();
  for (const filename of readdirSync(migrationsDir).filter((name) => name.endsWith(".sql")).sort()) {
    const sql = readFileSync(join(migrationsDir, filename), "utf8");
    for (const insert of sql.matchAll(/INSERT INTO records[\s\S]*?VALUES([\s\S]*?)(?=\nINSERT INTO|$)/g)) {
      for (const tuple of insert[1].matchAll(/\(\s*'([a-z0-9-]+)'\s*,/g)) keys.add(`math:${tuple[1]}`);
    }
  }
  return keys;
}

const scienceKeys = new Set(parseCsv(readFileSync(join(baseDir, "discoveries.csv"), "utf8")).map((row) => `science:${row.id}`));
const mathKeys = mathRecordKeys();
const knownRecordKeys = new Set([...scienceKeys, ...mathKeys]);
const rows = parseCsv(readFileSync(sourcePath, "utf8"));
const requiredFields = [
  "record_key",
  "entity_slug",
  "display_name",
  "entity_type",
  "role",
  "credit_eligible",
  "evidence_url",
  "evidence_note",
];
const seenPairs = new Set();
const entities = new Map();

for (const [index, row] of rows.entries()) {
  for (const field of requiredFields) {
    if (!row[field]?.trim()) throw new Error(`Attribution row ${index + 2} is missing ${field}.`);
  }
  if (!knownRecordKeys.has(row.record_key)) throw new Error(`Unknown record key: ${row.record_key}`);
  if (!/^[a-z0-9]+(?:-[a-z0-9]+)*$/.test(row.entity_slug)) throw new Error(`Invalid entity slug: ${row.entity_slug}`);
  if (!new Set(["organization", "individual"]).has(row.entity_type)) throw new Error(`Invalid entity type: ${row.entity_type}`);
  if (!new Set(["true", "false"]).has(row.credit_eligible)) throw new Error(`Invalid credit flag for ${row.record_key}/${row.entity_slug}`);
  if (!row.evidence_url.startsWith("https://")) throw new Error(`Attribution lacks HTTPS evidence: ${row.record_key}/${row.entity_slug}`);

  const pair = `${row.record_key}\u0000${row.entity_slug}`;
  if (seenPairs.has(pair)) throw new Error(`Duplicate attribution: ${row.record_key}/${row.entity_slug}`);
  seenPairs.add(pair);

  const identity = `${row.display_name}\u0000${row.entity_type}`;
  const existing = entities.get(row.entity_slug);
  if (existing && existing !== identity) throw new Error(`Conflicting entity identity for ${row.entity_slug}`);
  entities.set(row.entity_slug, identity);
}

const scienceOrganizationCoverage = new Set(rows
  .filter((row) => row.credit_eligible === "true" && row.entity_type === "organization" && row.record_key.startsWith("science:"))
  .map((row) => row.record_key));
for (const recordKey of scienceKeys) {
  if (!scienceOrganizationCoverage.has(recordKey)) {
    throw new Error(`Science record lacks an eligible organization attribution: ${recordKey}`);
  }
}

const attributions = rows
  .map((row) => ({
    recordKey: row.record_key,
    entity: {
      slug: row.entity_slug,
      name: row.display_name,
      type: row.entity_type,
    },
    role: row.role,
    creditEligible: row.credit_eligible === "true",
    evidenceUrl: row.evidence_url,
    evidenceNote: row.evidence_note,
  }))
  .sort((left, right) => left.recordKey.localeCompare(right.recordKey) || left.entity.slug.localeCompare(right.entity.slug));

const payload = {
  updatedAt: "2026-08-12",
  metric: "One reviewed contribution per eligible record and explicitly attributed entity; shared credits are non-additive.",
  individualCoverage: "Named contributors only; missing names mean attribution has not been reviewed, not zero contribution.",
  attributions,
};
const serialized = `${JSON.stringify(payload, null, 2)}\n`;

if (checkOnly) {
  const current = readFileSync(outputPath, "utf8");
  if (current !== serialized) throw new Error("leaderboard-attributions.json is out of date; run pnpm leaderboard:data.");
  console.log(`Leaderboard attribution data is current (${attributions.length} rows).`);
} else {
  writeFileSync(outputPath, serialized);
  console.log(`Wrote ${outputPath} (${attributions.length} rows).`);
}
