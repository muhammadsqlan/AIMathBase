INSERT INTO records
  (slug, title, summary, outcome, novelty, domain, event_date, ai_system, ai_role, human_role, verification, verification_tier, caveat, featured, tags_json)
VALUES
  (
    'covering-codes-q6-q7-upper-bounds',
    'New upper bounds for covering codes over alphabets of size six and seven',
    'Nine explicit q-ary codes improved the recorded upper bounds for K_q(n,R) when q is six or seven; the authors report these as the first improvements for any q at least five since 2011.',
    'discovered',
    'human-ai',
    'Coding theory',
    '2026-08-20',
    'Claude',
    'Produced the focused-search software, verification protocol, explicit constructions, and manuscript in an autonomous compute run.',
    'Mark Marosi supplied the initiating idea, methodological guidance, and compute, then released the codes, verifier, and paper.',
    'All nine explicit codes were checked by four independent exhaustive methods and released with a standalone verifier.',
    'published',
    'These are improved upper bounds, not exact values of K_q(n,R). The historical-priority statement is author-reported in a recent preprint and was not independently literature-audited here.',
    0,
    '["covering codes","coding theory","explicit constructions","exhaustive verification"]'
  ),
  (
    'smooth-random-fast-dynamo-t3',
    'A smooth random fast dynamo on the three-torus',
    'A random, time-dependent, divergence-free smooth velocity field on the three-torus was constructed whose resistive induction equation has an almost-sure exponential magnetic-field growth rate of at least one half for every fixed sufficiently small resistivity.',
    'proved',
    'new-result',
    'Partial differential equations',
    '2026-08-20',
    'ChatGPT 5.6 Sol Ultra',
    'Generated the central Fourier-space proof idea autonomously, reducing the infinite-dimensional dynamics to a recursion for three selected modes.',
    'Keefer Rowan rewrote, simplified, and hand-checked the argument and authored the public manuscript.',
    'Author-verified public preprint with a complete presented proof.',
    'expert',
    'The construction is a random time-dependent flow; the exceptional null set and prefactor may depend on resistivity. It does not exhibit one deterministic flow with a uniform claim for every resistivity, and no independent review was located.',
    0,
    '["fast dynamo","three-torus","magnetohydrodynamics","Fourier analysis"]'
  ),
  (
    'fractional-coloring-shadow-tomography-counterexamples',
    'Counterexamples to the fractional-coloring conjecture for shadow tomography',
    'Families of quantum states and Pauli observables were constructed for which no finite constant bounds the fractional chromatic number times epsilon squared, refuting Conjecture 13 of King, Gosset, Kothari, and Babbush.',
    'disproved',
    'human-ai',
    'Quantum information',
    '2026-08-20',
    'GPT-5.6 Sol',
    'Derived the two main counterexample theorems using amplification through lexicographic graph products.',
    'Jędrzej Stempin, Santiago Llorens, and Felix Huber verified the constructions, supplied the quantum-information context, and wrote the paper.',
    'Author-checked public preprint with explicit constructions and proofs.',
    'expert',
    'The result refutes the stated fractional-coloring bound and its proposed route to triply efficient Pauli shadow tomography; it does not rule out every possible efficient shadow-tomography method.',
    0,
    '["shadow tomography","fractional coloring","Pauli observables","counterexample"]'
  ),
  (
    'marton-inner-bound-suboptimality',
    'Strict sub-optimality of Marton’s inner bound for two-receiver broadcast channels',
    'Discrete memoryless two-receiver broadcast channels were constructed whose capacity region is strictly larger than Marton’s inner bound, resolving the long-open question of whether that inner bound is always capacity-achieving.',
    'disproved',
    'human-ai',
    'Information theory',
    '2026-08-20',
    'GPT-5.6 Sol, Claude Fable 5, and Claude Opus 5',
    'Helped find Markovity, tensorization, and additivity counterexamples and develop the final unconstrained counterexample establishing strict sub-optimality.',
    'Mian Huang, Yanxiao Liu, and Yi Liu directed the searches, converted intermediate counterexamples into the final result, checked the proof, and authored the paper with expert guidance acknowledged in the disclosure.',
    'Author-checked public preprint presenting the full counterexample argument.',
    'expert',
    'This is an existence result for general discrete memoryless two-receiver channels; it does not characterize the full capacity region or quantify sub-optimality for every broadcast channel. Independent review was not located.',
    0,
    '["broadcast channels","Marton inner bound","capacity region","counterexample"]'
  ),
  (
    'complete-intersection-code-hamming-weights',
    'Generalized Hamming weights for codes from complete intersections',
    'The Tohăneanu–Van Tuyl minimum-distance conjecture for codes on reduced complete intersections was proved, together with bounds for generalized Hamming weights and for evaluation codes using higher-degree forms.',
    'proved',
    'human-ai',
    'Coding theory',
    '2026-08-20',
    'ChatGPT Pro 5.5',
    'Suggested an initial projection-based proof strategy using a weaker intermediate proposition.',
    'Eduardo Camps Moreno, Flavio Salizzoni, and Rodrigo San-José independently simplified the argument, proved the final statement, extended it to generalized weights and higher degrees, and wrote the paper.',
    'Author-checked public preprint with a self-contained proof of the required refined Bézout bound.',
    'expert',
    'The model contribution was limited to an early strategy; the authors developed the final simplified proof and its generalizations. No independent or formal verification was located.',
    0,
    '["generalized Hamming weights","complete intersections","evaluation codes","Bézout bound"]'
  ),
  (
    'lichiardopol-distinct-directed-cycles',
    'Lichiardopol’s conjecture on disjoint directed cycles of distinct lengths',
    'Lichiardopol’s 2014 conjecture was proved in full: sufficiently large minimum out-degree forces any prescribed number of vertex-disjoint directed cycles of distinct lengths; the paper also proves a weighted generalization.',
    'proved',
    'human-ai',
    'Structural graph theory',
    '2026-08-20',
    'ChatGPT 5.5 Pro',
    'Suggested one theorem and one supporting lemma in Section 4.2 and supplied a proof of the lemma.',
    'Sandra Albrechtsen and Raphael Steiner developed the overall structural-digraph argument, checked and integrated the assisted section, proved the remaining results, and wrote the paper.',
    'Author-checked public preprint with a complete proof.',
    'expert',
    'The AI contribution is confined to one component of a substantially human-developed proof. The result depends on the paper’s non-explicit threshold function, and no independent review was located.',
    0,
    '["Lichiardopol conjecture","directed cycles","minimum out-degree","structural digraph theory"]'
  ),
  (
    'stable-harmonic-maps-optimal-regularity',
    'Optimal regularity of stable harmonic maps to spheres',
    'For stable stationary harmonic maps into a round k-sphere, the singular-set codimension was bounded below by k+1 for k from three through six and by seven for k at least seven, with sharp critical-dimensional examples and additional index bounds.',
    'proved',
    'human-ai',
    'Geometric analysis and mathematical physics',
    '2026-08-20',
    'ChatGPT 5.6 Sol',
    'Assisted development of the paper’s proof strategy and later exposition.',
    'Xuanyu Li directed the work, selected and revised the useful material, independently verified every proof, and wrote the manuscript.',
    'Author-checked public preprint with complete presented proofs.',
    'expert',
    'The disclosure does not isolate which mathematical steps came from the model and also characterizes part of its use as exposition support. The result is a recent single-author preprint without independent or formal verification located.',
    0,
    '["harmonic maps","singular sets","regularity","index bounds"]'
  ),
  (
    'random-walk-metropolis-steep-potentials',
    'Robust random-walk Metropolis sampling for steep potentials',
    'For a broad class of light-tailed target distributions, random-walk Metropolis was shown to retain stable acceptance for suitable proposal variance, yielding favorable quantitative mixing estimates from a curvature–force relationship.',
    'proved',
    'human-ai',
    'Probability',
    '2026-08-20',
    'ChatGPT and OpenAI Codex',
    'Helped identify useful smoothness assumptions, develop derivations and drafts, and prompted the curvature–force profile used to organize the analysis.',
    'Sam Power identified the connection to known smoothness conditions, refined the assumptions and arguments, verified the mathematics, and wrote the paper.',
    'Author-checked public preprint with quantitative proofs.',
    'expert',
    'The curvature–force profile substantially reformulates and refines a known smoothness concept rather than introducing an unrelated mechanism. Guarantees apply only under the paper’s assumptions, and no independent review was located.',
    0,
    '["random-walk Metropolis","Markov chain Monte Carlo","light-tailed targets","mixing time"]'
  ),
  (
    'honeycomb-code-bounds',
    'The honeycomb framework for asymptotic code bounds',
    'A representation-theoretic honeycomb hierarchy was introduced that improves the prior strongest general asymptotic upper bounds for binary codes at low levels and converges toward the exact finite-dimensional code-size problem as its depth increases.',
    'proved',
    'human-ai',
    'Coding theory',
    '2026-08-20',
    'GPT-5.6 Pro',
    'Materially assisted exploratory analysis, idea testing, and development of the code-bound framework, alongside editorial support.',
    'William Gay, Fernando Granha Jeronimo, and Lenny Liu designed the framework, finalized every claim and proof, checked the optimizations, and wrote the paper.',
    'Author-checked public preprint with explicit bounds and proofs.',
    'expert',
    'The disclosure does not allocate the model contribution to exact theorem steps. The first low levels provide the demonstrated improvements; stronger hierarchy levels and broader consequences remain research directions in a recent preprint.',
    0,
    '["coding theory","asymptotic bounds","representation theory","honeycomb hierarchy"]'
  ),
  (
    'parallel-quantum-limited-adaptivity-simulation',
    'Classical simulation of parallel quantum queries with limited adaptivity',
    'The Aaronson–Ambainis almost-everywhere simulation conjecture was proved for massively parallel quantum-query algorithms and extended to bounded-prefix, hybrid, and constant-round adaptive settings.',
    'proved',
    'human-ai',
    'Quantum information',
    '2026-08-20',
    'ChatGPT 5.5 Pro',
    'Research conversations helped produce the constant-depth case and assisted proofs of a further simulation theorem.',
    'Qipeng Liu and Saachi Mutreja developed the coupling framework, proved and checked the full set of restricted-structure simulation theorems, and wrote the paper.',
    'Author-checked public preprint with complete proofs.',
    'expert',
    'This is progress under parallel-query and limited-adaptivity structure, not a proof of the full Aaronson–Ambainis conjecture for arbitrary quantum-query algorithms. Some components have concurrent independent work, and no formal verification was located.',
    0,
    '["quantum query complexity","classical simulation","parallel queries","limited adaptivity"]'
  );

INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'New upper bounds on covering codes K_q(n,R) for alphabets of size six and seven', 'https://arxiv.org/abs/2608.19872', 1 FROM records WHERE slug='covering-codes-q6-q7-upper-bounds';
INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'An AI-discovered smooth random fast dynamo on T^3', 'https://arxiv.org/abs/2608.20105', 1 FROM records WHERE slug='smooth-random-fast-dynamo-t3';
INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'Counterexamples to the fractional coloring conjecture for triply efficient shadow tomography', 'https://arxiv.org/abs/2608.20113', 1 FROM records WHERE slug='fractional-coloring-shadow-tomography-counterexamples';
INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'Sub-optimality of Marton''s Inner Bound for the Two-Receiver Broadcast Channel', 'https://arxiv.org/abs/2608.19869', 1 FROM records WHERE slug='marton-inner-bound-suboptimality';
INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'Generalized Hamming weights of codes arising from complete intersection', 'https://arxiv.org/abs/2608.19978', 1 FROM records WHERE slug='complete-intersection-code-hamming-weights';
INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'Proof of Lichiardopol''s conjecture on disjoint directed cycles of distinct lengths', 'https://arxiv.org/abs/2608.20012', 1 FROM records WHERE slug='lichiardopol-distinct-directed-cycles';
INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'Optimal regularity of stable harmonic maps to spheres', 'https://arxiv.org/abs/2608.20272', 1 FROM records WHERE slug='stable-harmonic-maps-optimal-regularity';
INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'Robustness of random-walk Metropolis for steep potentials', 'https://arxiv.org/abs/2608.20279', 1 FROM records WHERE slug='random-walk-metropolis-steep-potentials';
INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'The Honeycomb Framework for Code Bounds', 'https://arxiv.org/abs/2608.20287', 1 FROM records WHERE slug='honeycomb-code-bounds';
INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'Parallel Quantum Advantage with Limited Adaptivity Requires Structure', 'https://arxiv.org/abs/2608.20297', 1 FROM records WHERE slug='parallel-quantum-limited-adaptivity-simulation';

INSERT INTO record_labs (record_id, lab_id)
SELECT records.id, labs.id
FROM records CROSS JOIN labs
WHERE labs.slug = 'openai'
  AND records.slug IN (
    'smooth-random-fast-dynamo-t3',
    'fractional-coloring-shadow-tomography-counterexamples',
    'marton-inner-bound-suboptimality',
    'complete-intersection-code-hamming-weights',
    'lichiardopol-distinct-directed-cycles',
    'stable-harmonic-maps-optimal-regularity',
    'random-walk-metropolis-steep-potentials',
    'honeycomb-code-bounds',
    'parallel-quantum-limited-adaptivity-simulation'
  );

INSERT INTO record_labs (record_id, lab_id)
SELECT records.id, labs.id
FROM records CROSS JOIN labs
WHERE labs.slug = 'anthropic'
  AND records.slug IN (
    'covering-codes-q6-q7-upper-bounds',
    'marton-inner-bound-suboptimality'
  );
