import type { ScienceBoardDefinition } from "./scienceTypes";

export const SCIENCE_BOARDS: ScienceBoardDefinition[] = [
  {
    slug: "mathematics",
    name: "Math Board",
    discipline: null,
    description: "Proofs, counterexamples, formalizations, algorithms, and research benchmarks.",
    coverage: "The dedicated mathematics registry.",
    original: true,
  },
  {
    slug: "biomedical-health",
    name: "Biomedical & Health",
    discipline: "Biomedical science",
    description: "Therapeutic candidates, targets, mechanisms, and experimentally tested hypotheses.",
    coverage: "Seed audit strong but not exhaustive.",
  },
  {
    slug: "astronomy",
    name: "Astronomy",
    discipline: "Astronomy",
    description: "Objects, signals, and transient events recovered or classified with AI.",
    coverage: "Exoplanets, radio transients, and autonomous classification reviewed.",
  },
  {
    slug: "chemistry-materials",
    name: "Chemistry & Materials",
    discipline: "Materials and chemistry",
    description: "Experimentally tested formulations, materials, and computational candidate atlases.",
    coverage: "Catalysis and materials-design seed review in progress.",
  },
  {
    slug: "earth-planetary",
    name: "Earth & Planetary Science",
    discipline: "Planetary and Earth science",
    description: "Planetary mapping, seismology, geology, and geophysical process evidence.",
    coverage: "Lunar mapping and seismology reviewed so far.",
  },
  {
    slug: "archaeology-paleontology",
    name: "Archaeology & Paleontology",
    discipline: "Archaeology and paleontology",
    description: "Field-verified objects, fossil reconstruction, and evolutionary evidence.",
    coverage: "Nazca survey and fossil segmentation reviewed so far.",
  },
  {
    slug: "neuroscience",
    name: "Neuroscience",
    discipline: "Neuroscience",
    description: "Connectomes, circuit structure, and AI-assisted neural measurements.",
    coverage: "Connectomics and circuit-wiring seed review in progress.",
  },
  {
    slug: "genomics-virology",
    name: "Genomics & Virology",
    discipline: "Genomics and virology",
    description: "Sequence-defined candidates, genomic patterns, and molecular validation.",
    coverage: "Metatranscriptomic virology reviewed so far.",
  },
  {
    slug: "ecology-animal-behaviour",
    name: "Ecology & Animal Behaviour",
    discipline: "Ecology and animal behaviour",
    description: "Biodiversity, behaviour, bioacoustics, and ecosystem observations.",
    coverage: "Bioacoustics reviewed so far.",
  },
  {
    slug: "social-behavioural",
    name: "Social & Behavioural Science",
    discipline: "Other social and behavioural sciences",
    description: "Cultural transmission, decision making, and machine-discovered strategies.",
    coverage: "Cultural evolution reviewed so far.",
  },
];

export function boardForDiscipline(discipline: string): ScienceBoardDefinition | undefined {
  return SCIENCE_BOARDS.find((board) => board.discipline === discipline);
}

export function boardBySlug(slug: string): ScienceBoardDefinition | undefined {
  return SCIENCE_BOARDS.find((board) => board.slug === slug);
}
