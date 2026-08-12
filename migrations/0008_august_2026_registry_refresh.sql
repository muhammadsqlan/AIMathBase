INSERT INTO records
  (slug, title, summary, outcome, novelty, domain, event_date, ai_system, ai_role, human_role, verification, verification_tier, caveat, featured, tags_json)
VALUES
  (
    'schubitopes-not-ehrhart-positive',
    'Schubitopes are not Ehrhart positive',
    'An explicit Schubitope was shown to have a negative coefficient in its Ehrhart polynomial, disproving the Monical–Tokcan–Yong positivity conjecture.',
    'disproved',
    'new-result',
    'Discrete geometry and algebraic combinatorics',
    '2026-08-01',
    'GPT-5.6 Sol Pro in ChatGPT',
    'Found the counterexample in the first prompted search and supplied SageMath code used to validate it.',
    'Yupeng Li and Avery St. Dizier posed and curated the search, checked the construction, and prepared the proof.',
    'Author-checked version-two preprint with an explicit computational counterexample.',
    'published',
    'This supplies one counterexample, not a classification of Schubitopes. The construction is computationally inspectable, but the preprint has not received external specialist review located in this audit.',
    0,
    '["counterexample","Ehrhart theory","Schubitopes","algebraic combinatorics","SageMath"]'
  ),
  (
    'ehrhart-volume-equality-case',
    'The equality case of Ehrhart''s volume conjecture',
    'Every full-dimensional compact convex body whose barycenter is its unique interior lattice point and whose volume is (n+1)^n/n! was classified as a unimodular image of the extremal simplex.',
    'proved',
    'human-ai',
    'Convex and discrete geometry',
    '2026-08-02',
    'Danus, GPT-5.6 Sol, and Claude Fable 5',
    'Danus developed the first half from a human-suggested K-stability correspondence and found mechanisms for the second half; GPT-5.6 Sol and Fable 5 assisted analysis and explanation.',
    'Jihao Liu recognized the equality-case connection, supplied the strategic direction, and verified and polished the proof.',
    'Author-verified public preprint.',
    'expert',
    'This equality classification is distinct from the previously recorded inequality theorem. The checking reported in the paper is internal and author-led, and later literature parallels were identified after the result was developed.',
    0,
    '["Ehrhart volume","equality case","convex geometry","K-stability"]'
  ),
  (
    'sparse-lattice-eigenfunctions',
    'Sparse supports of lattice eigenfunctions: quantitative growth and algebraic rigidity',
    'A 10^-10 n^2/d support lower bound was proved for real harmonic functions on the integer lattice with a nonzero origin value, with sharp quadratic order in dimension three and further high-dimensional and Zariski-rigidity results.',
    'proved',
    'human-ai',
    'Discrete harmonic analysis',
    '2026-08-03',
    'OpenAI Codex with GPT-5.6 Sol Ultra',
    'Developed arguments for the stated results over several human-guided rounds, including the three-dimensional bound, high-dimensional extension, and Zariski theorem.',
    'Yunlei Wang guided the research rounds and independently verified every argument and citation.',
    'Author-verified public preprint.',
    'expert',
    'This is a broad multi-theorem preprint whose claims were checked by its author; no public formal artifact or external specialist review was located in this audit.',
    0,
    '["lattice eigenfunctions","unique continuation","harmonic functions","algebraic rigidity"]'
  ),
  (
    'nonjoin-extremal-graphs-counterexample',
    'A finite forbidden family with superlinear surplus and non-join extremal graphs',
    'A finite forbidden family with p(L)=2 was constructed whose extremal number exceeds the Turan bound by order n^(3/2) and which has non-join extremal graphs, refuting two exact product-structure conjectures.',
    'disproved',
    'human-ai',
    'Extremal graph theory',
    '2026-08-03',
    'OpenAI Codex with GPT-5.6 Sol',
    'Developed the construction and proof from the conjectures and key references supplied by the author.',
    'Chuandong Xu supplied the targets and sources, checked and refined the proof and manuscript, and accepted responsibility for the result.',
    'Author-verified public preprint.',
    'expert',
    'The result does not refute the Weak Product Conjecture, which only asks for a join extremizer at each sufficiently large order. No independent review of this preprint was located.',
    0,
    '["extremal graph theory","Simonovits","product conjecture","counterexample"]'
  ),
  (
    'two-terminal-reliability-fpras',
    'Approximating two-terminal network reliability',
    'A fully polynomial-time randomized approximation scheme was given for directed and undirected two-terminal reliability, while the complementary unreliability problem was proved #BIS-hard.',
    'proved',
    'human-ai',
    'Randomized algorithms and counting complexity',
    '2026-08-03',
    'GPT-5.6 Sol Ultra, GPT-5.6 Sol, and Claude Opus 5',
    'A long GPT-5.6 Sol Ultra run produced the key directed algorithm and Markov-chain ideas; later OpenAI and Anthropic systems assisted editing.',
    'Weiming Feng, Yucheng Fu, and Heng Guo selected and prompted the problem, verified and simplified the algorithm, improved its runtime, and wrote the proofs.',
    'Author-verified public preprint.',
    'expert',
    'The complementary problem is #BIS-hard; the paper does not make a blanket NP-hardness or no-FPRAS claim. The result remains an author-checked preprint without independent review located here.',
    0,
    '["network reliability","FPRAS","#BIS","Markov chain","randomized algorithms"]'
  ),
  (
    'discrete-unique-continuation-simplex',
    'Discrete Unique Continuation on Simplex',
    'For oriented-simplex difference relations, a nonzero value at the balanced point was proved to force support of order at least R^ceil(n/2), with an optimal exponent obtained through a Pascal uncertainty principle.',
    'proved',
    'human-ai',
    'Discrete analysis and mathematical physics',
    '2026-08-03',
    'GPT-5.6 Sol',
    'Assisted a human-guided process of discovery and proof exploration.',
    'Linjun Li guided the work and independently verified the resulting proof.',
    'Author-verified public preprint.',
    'expert',
    'The disclosure does not assign finer-grained proof steps to the model. The theorem concerns the stated oriented-simplex relation, not arbitrary lattice unique continuation, and external review is pending.',
    0,
    '["unique continuation","simplex","Pascal uncertainty","discrete analysis"]'
  ),
  (
    'qrom-many-round-key-agreement-impossibility',
    'Impossibility of perfectly complete many-round key agreement in the QROM',
    'Every finite-round perfectly complete key-agreement protocol with classical communication in the quantum random-oracle model was shown to admit a passive eavesdropper that recovers the key with certainty using O((q_A+q_B)^5) classical oracle queries.',
    'proved',
    'human-ai',
    'Quantum cryptography and theoretical computer science',
    '2026-08-04',
    'GPT-5.6 Sol Ultra',
    'Discovered the proof and produced a preliminary draft in a one-shot conversation.',
    'Longcheng Li, Qian Li, Xingjian Li, and Qipeng Liu independently verified, simplified, refined, and wrote the final argument.',
    'Author-verified public preprint.',
    'expert',
    'The theorem assumes perfect completeness, classical communication, and independent initial states without preshared entanglement or correlated setup. Its query bound is information-theoretic and permits unbounded computation.',
    0,
    '["QROM","key agreement","impossibility","quantum cryptography"]'
  ),
  (
    'parallel-chip-firing-period-two',
    'All parallel chip-firing games in the strict middle band have period two',
    'The Ji–Li–Wang conjecture was proved: every parallel chip-firing game on a finite connected simple graph with 2|E|-|V|<|sigma|<2|E| has period two and activity one half.',
    'proved',
    'human-ai',
    'Algebraic combinatorics and discrete dynamics',
    '2026-08-04',
    'GPT-5.6 Sol',
    'Found the proof presented in the main technical section.',
    'Daniel Wang and Nathan Lannan verified the proof and prepared the paper.',
    'Author-verified public preprint.',
    'expert',
    'The result applies to the strict chip-count band on finite connected simple graphs. No formal artifact or independent specialist review was located in this audit.',
    0,
    '["chip firing","periodicity","graph dynamics"]'
  ),
  (
    'single-neuron-fourier-alignment-counterexample',
    'A counterexample to Fourier alignment in single-neuron modular addition',
    'An open set of initially active ReLU parameters was shown to become dead and frozen with spread Fourier energy; AI-assisted appendices extend the failure to every Clarke trajectory in the stated regime, smooth dead-zone activations, and fixed-step full-batch gradient descent.',
    'disproved',
    'human-ai',
    'Learning theory and mechanistic interpretability',
    '2026-08-05',
    'GPT-5.6 Sol',
    'Developed and initially drafted the strengthened appendix variants.',
    'Gautam Neelakantan Memana developed and wrote the base counterexample and reviewed and edited the model-assisted appendices.',
    'Author-verified version-two preprint.',
    'expert',
    'The original counterexample was human work; the AI contribution is limited to material strengthening variants. The result concerns a single-neuron modular-addition model under the specified activations and dynamics.',
    0,
    '["Fourier alignment","modular addition","ReLU","gradient descent","counterexample"]'
  ),
  (
    'planar-spin-systems-approximation',
    'Approximating spin systems on planar graphs',
    'The paper proves a small-activity hard-core FPRAS on planar graphs, NP-hardness of approximating planar q-colorings for q at least four, and a small-external-field classification for two-spin systems.',
    'proved',
    'human-ai',
    'Approximation algorithms and counting complexity',
    '2026-08-06',
    'GPT-5.6 Sol Ultra',
    'Found the main ideas of all proofs, particularly the hardness reductions.',
    'Heng Guo and Xinyuan Zhang simplified, streamlined, and wrote the proofs and accepted responsibility for them.',
    'Author-verified version-two preprint.',
    'expert',
    'The hard-core result assumes a sufficiently small constant activity, while the coloring and two-spin conclusions have their stated parameter regimes. The paper added contextual antecedents after posting and remains a preprint.',
    0,
    '["spin systems","planar graphs","FPRAS","hard-core model","graph coloring"]'
  ),
  (
    'balanced-allocations-ef1-fpo',
    'Fair and efficient balanced allocations for additive valuations',
    'Balanced allocations that are both envy-free up to one good and fractionally Pareto optimal were proved to exist for arbitrary additive valuations, with a category-sensitive EF1 extension under category constraints.',
    'proved',
    'human-ai',
    'Fair division and algorithmic game theory',
    '2026-08-06',
    'OpenAI Codex with GPT-5.6 Sol and Claude Fable 5',
    'Produced proofs and counterexamples from the authors'' research directions and proof-search prompts; OpenAI and Anthropic systems later assisted exposition.',
    'Benjamin Cookson, Nisarg Shah, and Paritosh Verma redirected the search when needed and verified and simplified every result.',
    'Author-verified public preprint.',
    'expert',
    'The category-constrained result establishes category-sensitive EF1 rather than general matroid EF1. General-matroid EF1 plus fractional Pareto optimality and efficient algorithms remain open.',
    0,
    '["fair division","EF1","fractional Pareto optimality","balanced allocations"]'
  ),
  (
    'pessimal-elections-lower-bound',
    'Pessimal elections for approximately dominating sets',
    'Elections were constructed that require order 1/epsilon^2 alternatives in an epsilon-approximately dominating set, matching the known upper bound up to constants.',
    'proved',
    'human-ai',
    'Computational social choice and combinatorics',
    '2026-08-07',
    'GPT-5.6 Sol Ultra',
    'Supplied two original proofs from the prior paper and open question, then filled in details after a human streamlining idea.',
    'Moses Charikar, Prasanna Ramakrishnan, and Kangning Wang supplied the target and context, developed the simplification, verified the result, and wrote their exposition.',
    'Author-verified public preprint.',
    'expert',
    'The result determines the tight asymptotic order, not the exact optimal constant. No independent specialist review of the preprint was located.',
    0,
    '["social choice","dominating sets","lower bound","elections"]'
  ),
  (
    'facial-distance-patterns-planar-graphs',
    'A tight bound for facial distance patterns in planar graphs',
    'The number of facial distance patterns was proved to be tightly O(k^2), yielding a nearly O(n^(8/5)) algorithm for diameter in unweighted undirected planar graphs.',
    'proved',
    'human-ai',
    'Graph algorithms',
    '2026-08-07',
    'GPT-5.6 Sol',
    'Found the telescoping sum-constraint proof from a single prompt.',
    'Viktor Fredslund-Hansen, Shay Mozes, and Oren Weimann verified the proof, developed its derivations and application, and wrote the paper.',
    'Author-verified public preprint.',
    'expert',
    'The algorithmic consequence is for unweighted undirected planar graphs and does not improve the weighted directed near-n^(5/3) bound. The preprint has not received external review located here.',
    0,
    '["planar graphs","distance patterns","diameter algorithm"]'
  ),
  (
    'anstee-sali-counterexample',
    'A counterexample to the Anstee–Sali conjecture',
    'A four-uniform family F_2 was constructed with X(F_2)=4 but forbidden-configuration growth at least of order m^(10/3), contradicting the conjectured order m^3.',
    'disproved',
    'human-ai',
    'Extremal set theory',
    '2026-08-07',
    'GPT-5.6 Sol',
    'Found the counterexample family.',
    'Pei Wu reviewed, revised, and verified the argument and accepted responsibility for it.',
    'Author-verified public preprint.',
    'expert',
    'This is a short version-one preprint with no external or formal validation located in this audit; its constants and construction details warrant especially careful specialist review.',
    0,
    '["Anstee-Sali","forbidden configurations","counterexample","extremal set theory"]'
  ),
  (
    'algebraic-graph-construction-rediscovery',
    'Neurosymbolic discovery of algebraic graph constructions',
    'A language-model agent with Sage tools exactly reconstructed 100 selected symmetric benchmark graphs and found an explicit algebraic description of the smallest known 16-vertex Bernhart–Kainen counterexample graph.',
    'discovered',
    'rediscovery',
    'Algebraic graph theory and neurosymbolic reasoning',
    '2026-08-08',
    'GPT-5.5 with Sage MCP and Claude Opus 4.7',
    'Proposed and exactly checked constructions with Sage; Claude Opus 4.7 served as a subjective canonicity judge.',
    'David Seka and Stefan Szeider designed the harness, benchmark, and verifier, evaluated results, and released prompts, transcripts, and data.',
    'Public preprint, exact isomorphism verifier, and archived prompts and data.',
    'published',
    'The 16-vertex graph and its counterexample status were already known by enumeration; the new contribution is an explicit description, not discovery of the counterexample. The symmetric benchmark is selected, and exact isomorphism does not validate subjective elegance.',
    0,
    '["rediscovery","graph constructions","SageMath","neurosymbolic","MCP"]'
  );
INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'Schubitopes are not Ehrhart positive', 'https://arxiv.org/abs/2608.00377', 1 FROM records WHERE slug='schubitopes-not-ehrhart-positive';
INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'The equality case of Ehrhart''s volume conjecture', 'https://arxiv.org/abs/2608.01040', 1 FROM records WHERE slug='ehrhart-volume-equality-case';
INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'Sparse supports of lattice eigenfunctions: quantitative growth and algebraic rigidity', 'https://arxiv.org/abs/2608.01673', 1 FROM records WHERE slug='sparse-lattice-eigenfunctions';
INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'A finite forbidden family with superlinear surplus and non-join extremal graphs', 'https://arxiv.org/abs/2608.02115', 1 FROM records WHERE slug='nonjoin-extremal-graphs-counterexample';
INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'Approximating two-terminal network reliability', 'https://arxiv.org/abs/2608.02523', 1 FROM records WHERE slug='two-terminal-reliability-fpras';
INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'Discrete Unique Continuation on Simplex', 'https://arxiv.org/abs/2608.02707', 1 FROM records WHERE slug='discrete-unique-continuation-simplex';
INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'Impossibility of Perfectly Complete Many-Round Key Agreement in the QROM', 'https://arxiv.org/abs/2608.03824', 1 FROM records WHERE slug='qrom-many-round-key-agreement-impossibility';
INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'All parallel chip-firing games with 2|E|-|V|<|sigma|<2|E| have period 2', 'https://arxiv.org/abs/2608.04153', 1 FROM records WHERE slug='parallel-chip-firing-period-two';
INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'A Counterexample to Fourier Alignment in Single-Neuron Modular Addition', 'https://arxiv.org/abs/2608.04451', 1 FROM records WHERE slug='single-neuron-fourier-alignment-counterexample';
INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'Approximating spin systems on planar graphs', 'https://arxiv.org/abs/2608.06172', 1 FROM records WHERE slug='planar-spin-systems-approximation';
INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'Fair and Efficient Balanced Allocations for Additive Valuations', 'https://arxiv.org/abs/2608.06325', 1 FROM records WHERE slug='balanced-allocations-ef1-fpo';
INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'Pessimal Elections for Approximately Dominating Sets', 'https://arxiv.org/abs/2608.06872', 1 FROM records WHERE slug='pessimal-elections-lower-bound';
INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'A Tight Bound for Facial Distance Patterns in Planar Graphs', 'https://arxiv.org/abs/2608.07187', 1 FROM records WHERE slug='facial-distance-patterns-planar-graphs';
INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'A Counterexample to the Anstee-Sali''s Conjecture', 'https://arxiv.org/abs/2608.07646', 1 FROM records WHERE slug='anstee-sali-counterexample';
INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'Neurosymbolic Discovery of Algebraic Graph Constructions', 'https://arxiv.org/abs/2608.08118', 1 FROM records WHERE slug='algebraic-graph-construction-rediscovery';
INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'project', 'Archived graph-construction prompts, transcripts, and data', 'https://doi.org/10.5281/zenodo.21850460', 1 FROM records WHERE slug='algebraic-graph-construction-rediscovery';

INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'ICC property (T) groups without W*-superrigidity', 'https://arxiv.org/abs/2608.02327', 0
FROM records WHERE slug='astra-connes-rigidity-counterexample';

UPDATE records
SET caveat = 'A preliminary proof by Shuoxing Zhou dated 27 July and this OpenAI result independently and concurrently disprove the same general rigidity conjecture using distinct constructions. Zhou''s selected Lean checks do not cover the full proof, and independent specialist review of either construction remains limited.'
WHERE slug='astra-connes-rigidity-counterexample';

INSERT INTO record_labs (record_id, lab_id)
SELECT records.id, labs.id FROM records CROSS JOIN labs
WHERE labs.slug='openai' AND records.slug IN (
  'schubitopes-not-ehrhart-positive',
  'ehrhart-volume-equality-case',
  'sparse-lattice-eigenfunctions',
  'nonjoin-extremal-graphs-counterexample',
  'two-terminal-reliability-fpras',
  'discrete-unique-continuation-simplex',
  'qrom-many-round-key-agreement-impossibility',
  'parallel-chip-firing-period-two',
  'single-neuron-fourier-alignment-counterexample',
  'planar-spin-systems-approximation',
  'balanced-allocations-ef1-fpo',
  'pessimal-elections-lower-bound',
  'facial-distance-patterns-planar-graphs',
  'anstee-sali-counterexample'
);

INSERT INTO record_labs (record_id, lab_id)
SELECT records.id, labs.id FROM records CROSS JOIN labs
WHERE labs.slug='anthropic' AND records.slug IN (
  'ehrhart-volume-equality-case',
  'two-terminal-reliability-fpras',
  'balanced-allocations-ef1-fpo',
  'algebraic-graph-construction-rediscovery'
);


INSERT INTO records
  (slug, title, summary, outcome, novelty, domain, event_date, ai_system, ai_role, human_role, verification, verification_tier, caveat, featured, tags_json)
VALUES
  (
    'halpern-pth-order-vi-complexity',
    'Halpern iteration achieves high-order oracle complexity for monotone variational inequalities',
    'An accelerated tensor method first achieved O(T^-(p-1)), followed by a Halpern-NPE method with nearly O(T^-p) residual convergence for monotone variational inequalities.',
    'proved',
    'human-ai',
    'Optimization and variational inequalities',
    '2026-08-09',
    'Apex with Claude Opus 4.6 and GPT-5.6 Sol',
    'Claude Opus 4.6 first obtained the T^-(p-1) proof; after the authors verified it and conjectured a stronger target, GPT-5.6 Sol obtained the nearly T^-p proof.',
    'The authors shortlisted and submitted problems, verified the arguments, conjectured the stronger rate, and simplified the initial triple-loop algorithm.',
    'Author-verified public preprint with the initial AI algorithm and conversation excerpt.',
    'expert',
    'Optimality for p at least two remains open. The stronger target followed a human conjecture after the first result, and the version-one preprint has no external specialist review located in this audit.',
    0,
    '["variational inequalities","Halpern iteration","high-order oracle complexity","Apex"]'
  ),
  (
    'critical-sk-overlap-distribution',
    'Overlap distribution of the critical Sherrington–Kirkpatrick model',
    'The critical overlap scale was identified as N^-1/3 and a quenched limiting random measure was described using reflected Airy_1 objects, including a limiting second moment and transfer from spherical to Ising SK.',
    'proved',
    'human-ai',
    'Probability and spin glasses',
    '2026-08-09',
    'GPT-5.6 Pro',
    'Supplied most arguments, identified the limiting objects, formulated the sphere-to-cube comparison theorem, and proposed the spherical-first transfer strategy.',
    'Hang Du and Brice Huang supplied their earlier comparison-principle framework, verified the arguments, and authored the paper.',
    'Author-verified public preprint.',
    'expert',
    'The model explored consequences of the authors'' prior framework rather than setting an autonomous research agenda. The result is for the critical beta=1 model, and no formal or external review was located.',
    0,
    '["Sherrington-Kirkpatrick","spin glasses","overlap distribution","Airy process"]'
  ),
  (
    'multi-agent-quantum-ldpc-codes',
    'Multi-agent discovery of practical quantum LDPC codes',
    'A multi-agent search produced exact low-density stabilizer codes up to length 400, including [[288,16,18]], [[288,18,18]], and [[234,28,18]], together with further exact and upper-bound candidates.',
    'discovered',
    'human-ai',
    'Quantum error correction',
    '2026-08-10',
    'Claude Code with Opus 4.8 and Sonnet 5 agents',
    'Researcher-council, curator, and worker agents proposed, reviewed, and evolved executable code generators.',
    'Dongheng Qian and Tianyi Li designed the framework, search space, evaluator, validation, and reporting and authored the study.',
    'Public preprint with selected exact MILP distance certificates described in the paper.',
    'expert',
    'The code and evidence bundles are promised only upon publication and were not public during this audit. Exact MILP-verified distances must be distinguished from candidates with only upper-bound witnesses; comparisons and decoder simulations use bounded corpora and noise settings.',
    0,
    '["quantum LDPC","quantum codes","multi-agent","Claude Code","MILP"]'
  ),
  (
    'bounded-noise-nonconvex-lower-bound',
    'A tight lower bound for smooth nonconvex stochastic optimization with bounded gradient noise',
    'A lower bound of order Delta L/epsilon^2 plus Delta L sigma^2/epsilon^4 was proved for the stated fresh-sample bounded-noise stochastic first-order oracle, matching the known upper bound.',
    'proved',
    'new-result',
    'Stochastic optimization',
    '2026-08-10',
    'OpenAI Codex with GPT-5.6 Sol Ultra',
    'Independently generated the proof in an approximately two-hour session.',
    'Jikai Jin selected and prompted the problem, checked the argument, and revised and polished the result.',
    'Author-verified public preprint.',
    'expert',
    'The theorem uses K=1 fresh samples in a fixed-law oracle; the oracle need not be the gradient of a sample loss or be continuous or conservative, and the stated parameter regime matters.',
    0,
    '["stochastic optimization","lower bound","bounded gradient noise","Codex"]'
  ),
  (
    'three-agent-balanced-fair-division',
    'Balanced fair division for three agents under general valuations and laminar constraints',
    'For three agents the paper proves balanced EF1_g^c under arbitrary real set valuations and balanced EF1 under monotone valuations, gives a nonmonotone counterexample, and proves a laminar-constraint EF2_g^c result.',
    'proved',
    'human-ai',
    'Fair division',
    '2026-08-10',
    'GPT-5.6',
    'Produced most of the proofs.',
    'Max Dupré la Tour verified and refined the proofs through further interaction and authored the paper.',
    'Author-verified public preprint.',
    'expert',
    'The results concern three agents. General nonmonotone EF1 remains open, the laminar theorem is EF2_g^c rather than EF1 and assumes a complete feasible allocation, and no polynomial-time algorithm is claimed.',
    0,
    '["fair division","EF1","EF2","laminar matroid"]'
  ),
  (
    'row-pathwidth-complete-binary-trees',
    'Row pathwidth of complete binary trees',
    'A lower bound floor((h+1)/16) was proved for the row pathwidth of the height-h complete binary tree, establishing asymptotically linear growth and resolving the cited 2022 problem.',
    'proved',
    'new-result',
    'Structural graph theory',
    '2026-08-10',
    'GPT-5.6 Sol Pro',
    'Found the proof.',
    'Jędrzej Hodor and Piotr Micek verified the proof and accepted responsibility for it.',
    'Author-verified public preprint.',
    'expert',
    'The result is asymptotic and the factor 1/16 is explicitly not optimized. This is a short author-checked preprint without independent specialist review located in the audit.',
    0,
    '["row pathwidth","binary trees","graph theory"]'
  ),
  (
    'stepsize-acceleration-lower-bound',
    'A lower bound for stepsize-based acceleration of gradient descent',
    'For every p greater than sqrt(2+sqrt(3)), smooth convex instances were constructed that sharply limit the last-iterate rate achievable by predetermined nonnegative gradient-descent stepsize schedules.',
    'proved',
    'human-ai',
    'Convex optimization',
    '2026-08-11',
    'GPT-5.6 Sol Pro and OpenAI Codex',
    'Supplied the main proof after receiving the target and high-level resisting-oracle strategy; Codex formalized the proof in Lean 4.',
    'Jianhao Ma and Yuxin Chen provided the research target and strategy and substantially reviewed, verified, and revised the result.',
    'Public preprint and Lean 4 formalization.',
    'formal',
    'The endpoint p=sqrt(2+sqrt(3)) is not proved. Schedules are predetermined, nonnegative, and horizon-aware; the instance may depend on the schedule and horizon, and the result concerns the last iterate rather than adaptive, signed, or best-iterate methods.',
    0,
    '["gradient descent","stepsize schedules","lower bound","convex optimization","Lean 4"]'
  ),
  (
    'grothendieck-new-bounds',
    'New lower and upper bounds for the Grothendieck constant',
    'The bounds 6pi/11 <= K_G <= pi/(2 log(1+sqrt(2))) - 3.47e-4 were proved, fixing the tenths digit as seven through an obstruction to asymptotically optimal Krivine schemes and a new limiting scheme.',
    'proved',
    'human-ai',
    'Functional analysis and approximation algorithms',
    '2026-08-11',
    'GPT-5.5 Pro, GPT-5.6 Sol, Claude Code with Opus, and Fable 5',
    'Produced the cubic-quintic construction and certificate and, after human redirection toward an obstruction, discovered and first proved the 6pi/11 lower bound; agents also supported experiments, code, and audits.',
    'The team supplied prior mathematics and about forty directives, recognized the upper-bound plateau, reframed the objective, revised the system proof, and independently verified every theorem.',
    'Two public preprints plus a public interval-arithmetic and proof-artifact repository.',
    'published',
    'The exact Grothendieck constant remains open. Stronger run outputs were machine-checked but not human-verified and are excluded from the theorem claim; an earlier unsupported upper-bound claim was withdrawn, and the public preprints have not yet been independently peer reviewed.',
    0,
    '["Grothendieck constant","Krivine schemes","functional analysis","long-horizon research"]'
  );

INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'Halpern Iteration Achieves High-Order Oracle Complexity for Monotone Variational Inequalities', 'https://arxiv.org/abs/2608.08463', 1 FROM records WHERE slug='halpern-pth-order-vi-complexity';
INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'Overlap distribution of the critical Sherrington-Kirkpatrick model', 'https://arxiv.org/abs/2608.08752', 1 FROM records WHERE slug='critical-sk-overlap-distribution';
INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'Multi-agent discovery of practical quantum LDPC codes', 'https://arxiv.org/abs/2608.08996', 1 FROM records WHERE slug='multi-agent-quantum-ldpc-codes';
INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'A Tight Lower Bound for Smooth Nonconvex Stochastic Optimization with Bounded Gradient Noise', 'https://arxiv.org/abs/2608.09004', 1 FROM records WHERE slug='bounded-noise-nonconvex-lower-bound';
INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'Balanced Fair Division for Three Agents under General Valuations and Laminar Constraints', 'https://arxiv.org/abs/2608.09437', 1 FROM records WHERE slug='three-agent-balanced-fair-division';
INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'Row pathwidth of complete binary trees', 'https://arxiv.org/abs/2608.09495', 1 FROM records WHERE slug='row-pathwidth-complete-binary-trees';
INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'A lower bound for stepsize-based acceleration of gradient descent', 'https://arxiv.org/abs/2608.10418', 1 FROM records WHERE slug='stepsize-acceleration-lower-bound';
INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'formal-proof', 'Lean formalization for the gradient-descent lower bound', 'https://github.com/jianhaoma/gd-lower-bound-lean', 1 FROM records WHERE slug='stepsize-acceleration-lower-bound';
INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'New Lower and Upper Bounds for the Grothendieck Constant', 'https://arxiv.org/abs/2608.11158', 1 FROM records WHERE slug='grothendieck-new-bounds';
INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'Long-Horizon AI Research for Grothendieck Constant: A Case Study', 'https://arxiv.org/abs/2608.11195', 1 FROM records WHERE slug='grothendieck-new-bounds';
INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'project', 'Grothendieck bounds code and interval-arithmetic certificates', 'https://github.com/trishullab/grothendieck-bounds', 1 FROM records WHERE slug='grothendieck-new-bounds';

INSERT INTO record_labs (record_id, lab_id)
SELECT records.id, labs.id FROM records CROSS JOIN labs
WHERE labs.slug='openai' AND records.slug IN (
  'halpern-pth-order-vi-complexity',
  'critical-sk-overlap-distribution',
  'bounded-noise-nonconvex-lower-bound',
  'three-agent-balanced-fair-division',
  'row-pathwidth-complete-binary-trees',
  'stepsize-acceleration-lower-bound',
  'grothendieck-new-bounds'
);

INSERT INTO record_labs (record_id, lab_id)
SELECT records.id, labs.id FROM records CROSS JOIN labs
WHERE labs.slug='anthropic' AND records.slug IN (
  'halpern-pth-order-vi-complexity',
  'multi-agent-quantum-ldpc-codes',
  'grothendieck-new-bounds'
);
