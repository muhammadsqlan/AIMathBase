INSERT INTO records
  (slug, title, summary, outcome, novelty, domain, event_date, ai_system, ai_role, human_role, verification, verification_tier, caveat, featured, tags_json)
VALUES
  (
    'multicolor-odd-cycle-ramsey',
    'Multicolor Ramsey numbers of fixed odd cycles',
    'For every fixed odd cycle, the multicolor Ramsey number was proved to grow superexponentially in the number of colors, extending the recursive construction used for the triangle case.',
    'proved',
    'new-result',
    'Extremal combinatorics',
    '2026-08-03',
    'ChatGPT 5.6 Pro/Sol',
    'Autonomously found the proof and produced substantial parts of the initial draft.',
    'Raphael Steiner edited and rewrote the draft and took responsibility for the mathematical correctness, while disclaiming contribution to the proof ideas.',
    'Author-checked public preprint.',
    'expert',
    'This is a version-one preprint without an independent specialist review or formal certificate located in this audit; the proof adapts auxiliary lemmas and the recursive framework from OpenAI''s triangle result.',
    0,
    '["Ramsey theory","odd cycles","extremal combinatorics"]'
  ),
  (
    'algebraic-tori-artin-conductor-upper-bound',
    'Upper bound for counting algebraic tori by Artin conductor',
    'For every fixed dimension n at least two, the number of n-dimensional algebraic tori over the rationals with Artin conductor at most X was bounded by X raised to a subexponential-in-n exponent.',
    'proved',
    'human-ai',
    'Number theory',
    '2026-08-04',
    'ChatGPT 5.6 Pro',
    'Generated initial proofs for central representation-theoretic and counting arguments, first proposing a weaker bound.',
    'Jungin Lee formulated the project, critically revised and improved the model''s suggestions, independently verified every argument, and wrote the manuscript.',
    'Author-checked public preprint.',
    'expert',
    'The bound is substantially weaker than the best general number-field exponent and does not prove the conjectured asymptotic; this audit found no independent review of the version-one preprint.',
    0,
    '["algebraic tori","Artin conductor","arithmetic statistics"]'
  ),
  (
    'large-width-ehrhart-real-rootedness',
    'Real-rooted Ehrhart h-star polynomials for large-width lattice polytopes',
    'In each fixed dimension, sufficiently large lattice width was proved to force the Ehrhart h-star polynomial to have distinct negative real roots, implying strict log-concavity and unimodality and answering a published question.',
    'proved',
    'new-result',
    'Discrete geometry',
    '2026-08-04',
    'ChatGPT 5.6 Sol',
    'Found the proofs from an earlier lattice-point approximation result and produced the first manuscript draft.',
    'Benjamin Nill edited the final version and accepted responsibility for it.',
    'Author-checked public preprint.',
    'expert',
    'The large-width constants are not made explicit here and are expected to be far from optimal; the analogous local h-star statement for arbitrary lattice polytopes remains conjectural, and independent review is pending.',
    0,
    '["Ehrhart theory","lattice polytopes","real-rootedness"]'
  );

INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'Multicolor Ramsey numbers of odd cycles are superexponential', 'https://arxiv.org/abs/2608.02537', 1
FROM records WHERE slug = 'multicolor-odd-cycle-ramsey';

INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'Ten Advances in Mathematics and Theoretical Computer Science', 'https://cdn.openai.com/pdf/ten-proofs-oai.pdf', 0
FROM records WHERE slug = 'multicolor-odd-cycle-ramsey';

INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'An upper bound for counting algebraic tori over Q by Artin conductor', 'https://arxiv.org/abs/2608.03651', 1
FROM records WHERE slug = 'algebraic-tori-artin-conductor-upper-bound';

INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'Lattice polytopes of large width have real-rooted Ehrhart h-star-polynomials', 'https://arxiv.org/abs/2608.03635', 1
FROM records WHERE slug = 'large-width-ehrhart-real-rootedness';

INSERT INTO record_labs (record_id, lab_id)
SELECT records.id, labs.id
FROM records CROSS JOIN labs
WHERE labs.slug = 'openai'
  AND records.slug IN (
    'multicolor-odd-cycle-ramsey',
    'algebraic-tori-artin-conductor-upper-bound',
    'large-width-ehrhart-real-rootedness'
  );

UPDATE records
SET caveat = 'OpenAI''s 6 August revision now cites Cohn–Miller (2016) for a key antecedent after specialists challenged the original attribution framing. The asymptotic result and claimed exponent improvement remain the new contribution, but the argument is not wholly without recent precursors and independent review is still developing.'
WHERE slug = 'astra-cohn-elkies-sphere-packing';

UPDATE records
SET caveat = 'OpenAI''s 6 August revision explicitly builds on Kun (2016/2019) and Kun–Thom (2019, revised 2026). Andreas Thom described the new expander-matching step as creative but rooted in those results; the novelty is the combination and construction, not a method without recent antecedents.'
WHERE slug = 'astra-nonsofic-group';

INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'Cohn and Miller: optimal functions for sphere packing', 'https://arxiv.org/abs/1603.04759', 0
FROM records WHERE slug = 'astra-cohn-elkies-sphere-packing';

INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'expert-review', 'Scientific American: specialist attribution review', 'https://www.scientificamerican.com/article/openais-latest-math-breakthroughs-commit-research-misconduct-experts-say/', 0
FROM records WHERE slug IN ('astra-cohn-elkies-sphere-packing', 'astra-nonsofic-group');

INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'Kun: sofic approximations of property-(T) groups', 'https://arxiv.org/abs/1606.04471', 0
FROM records WHERE slug = 'astra-nonsofic-group';

INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'Kun and Thom: inapproximability of actions and property (T)', 'https://arxiv.org/abs/1901.03963', 0
FROM records WHERE slug = 'astra-nonsofic-group';

INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'expert-review', 'Andreas Thom on the new nonsofic-group construction', 'https://mathoverflow.net/questions/513866/what-are-the-key-new-ideas-in-the-proof-of-nonsoficity-of-groups-in-openai-s-con', 0
FROM records WHERE slug = 'astra-nonsofic-group';
