INSERT INTO records
  (slug, title, summary, outcome, novelty, domain, event_date, ai_system, ai_role, human_role, verification, verification_tier, caveat, featured, tags_json)
VALUES
  (
    'sharp-renyi-conditional-entropy-continuity',
    'Sharp continuity of Petz and sandwiched Rényi conditional entropies',
    'The sharp trace-distance modulus of continuity was determined for optimized Petz and sandwiched Rényi conditional entropies at every order alpha in [1/2, 1), with equality attained by an isotropic pair with a maximally entangled anchor.',
    'proved',
    'human-ai',
    'Quantum information',
    '2026-08-05',
    'ChatGPT 5.6 Sol',
    'Assisted with the noncommutative calibration estimate used to retain the sharp constant; the authors also state that the manuscript and its content were partly developed with the model.',
    'Hao-Chung Cheng and Po-Chieh Liu developed and wrote the theorem and manuscript; the paper does not assign separate proof components to the two authors.',
    'Author-checked public preprint with an explicit equality construction.',
    'expert',
    'The disclosed model contribution is limited to assistance with one technical estimate rather than an autonomous proof. This version-one preprint has no independent specialist review located in this audit, and unrestricted sharp bounds outside the stated order range remain open.',
    0,
    '["quantum entropy","Rényi entropy","continuity bounds"]'
  ),
  (
    'ame-mds-exact-certification',
    'New absolutely maximally entangled states from exact MDS-code searches',
    'Hermitian self-dual MDS codes with parameters [12,6,7] over order 25 and [18,9,10] over orders 121 and 169 were constructed, yielding five absolutely maximally entangled states including the one-party projections.',
    'discovered',
    'human-ai',
    'Quantum information',
    '2026-08-06',
    'Claude Fable 5 and ChatGPT 5.6 Sol',
    'Under the authors'' direction, designed and implemented search and verification software, proposed the three candidate matrices through those searches, and helped draft prose, figures, and bibliographic searches.',
    'Samuel Bevins and Yunus Bidav directed the systems, contributed equally, independently reviewed the code, proofs, and text, and approved the final manuscript.',
    'Public preprint, construction data, and stand-alone exact-arithmetic verifiers.',
    'published',
    'The arXiv comment calls the four later states autonomously found, while the paper describes all system use as under the authors'' direction. The exact verifiers re-establish the certificates, but this is still a version-one preprint and broader equivalence and classification questions remain open.',
    0,
    '["absolutely maximally entangled states","MDS codes","exact certification"]'
  );

INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'Sharp Continuity of Petz and Sandwiched Rényi Conditional Entropies', 'https://arxiv.org/abs/2608.04947', 1
FROM records WHERE slug = 'sharp-renyi-conditional-entropy-continuity';

INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'Symmetry-guided construction and exact certification of absolutely maximally entangled states', 'https://arxiv.org/abs/2608.05781', 1
FROM records WHERE slug = 'ame-mds-exact-certification';

INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'project', 'AME paper materials and stand-alone verifiers', 'https://github.com/sjbevins/AME-paper-materials', 1
FROM records WHERE slug = 'ame-mds-exact-certification';

INSERT INTO record_labs (record_id, lab_id)
SELECT records.id, labs.id
FROM records CROSS JOIN labs
WHERE labs.slug = 'openai'
  AND records.slug IN (
    'sharp-renyi-conditional-entropy-continuity',
    'ame-mds-exact-certification'
  );

INSERT INTO record_labs (record_id, lab_id)
SELECT records.id, labs.id
FROM records CROSS JOIN labs
WHERE labs.slug = 'anthropic'
  AND records.slug = 'ame-mds-exact-certification';
