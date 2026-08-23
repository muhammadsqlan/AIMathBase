import { describe, expect, it } from "vitest";
import scienceArtifact from "../public/data/science-registry.json";
import { SCIENCE_BOARDS, boardForDiscipline } from "./scienceBoards";
import type { ScienceRecord } from "./scienceTypes";

const records = scienceArtifact.snapshot.datasets.discoveries as ScienceRecord[];

describe("Science Board registry", () => {
  it("publishes the bounded 37-record reviewed seed census", () => {
    expect(records).toHaveLength(37);
    expect(records.filter((record) => record.validation_tier === "A")).toHaveLength(33);
    expect(records.filter((record) => record.validation_tier === "B")).toHaveLength(4);
    expect(new Set(records.map((record) => record.id)).size).toBe(records.length);
  });

  it("maps every reviewed discipline to an active board", () => {
    for (const record of records) {
      const board = boardForDiscipline(record.discipline);
      expect(board, record.discipline).toBeDefined();
    }
  });

  it("keeps provenance and limiting caveats on every science record", () => {
    for (const record of records) {
      expect(record.ai_role.length).toBeGreaterThan(20);
      expect(record.human_role.length).toBeGreaterThan(20);
      expect(record.novelty_scope.length).toBeGreaterThan(20);
      expect(record.caveat.length).toBeGreaterThan(20);
      expect(record.primary_source_url).toMatch(/^https:\/\//);
      expect(record.supporting_source_url).toMatch(/^https:\/\//);
    }
  });

  it("keeps Math Board as the original separate board", () => {
    const mathematics = SCIENCE_BOARDS.find((board) => board.slug === "mathematics");
    expect(mathematics?.original).toBe(true);
    expect(mathematics?.name).toBe("Math Board");
    expect(mathematics?.discipline).toBeNull();
  });

  it("publishes only boards that contain reviewed records", () => {
    expect(SCIENCE_BOARDS).toHaveLength(10);
    for (const board of SCIENCE_BOARDS.filter((item) => !item.original)) {
      expect(records.some((record) => record.discipline === board.discipline), board.name).toBe(true);
    }
  });
});
