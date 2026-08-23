INSERT INTO records
  (slug, title, summary, outcome, novelty, domain, event_date, ai_system, ai_role, human_role, verification, verification_tier, caveat, featured, tags_json)
VALUES
  (
    'borsuk-counterexample-dimension-63',
    'A 63-dimensional counterexample to Borsuk''s conjecture',
    'An exact 321-point construction in R^63 was shown to require at least 65 smaller-diameter parts, improving the recorded upper bound for a counterexample dimension from 64 to 63.',
    'discovered',
    'human-ai',
    'Discrete and computational geometry',
    '2026-05-26',
    'GPT-5.5 Pro',
    'Assisted in obtaining the construction and proof recorded in the public project.',
    'Max Grinsztajn developed and published the proof, exact Python verifier, DIMACS certificates, independent Sage verifier, and continuous verification workflow.',
    'Public proof report with exact verification, reproducible certificates, an independent Sage checker, and automated replays.',
    'published',
    'The project is a public research artifact rather than a located peer-reviewed paper, and its disclosure does not give a step-by-step human-model split. A later arXiv construction was withdrawn after this prior result was identified.',
    0,
    '["Borsuk conjecture","discrete geometry","exact verification","counterexample"]'
  ),
  (
    'latin-square-imbalance-bound',
    'A tight imbalance bound for Latin squares',
    'For Latin squares of order n congruent to 1 modulo 3, the universal lower bound I(L) >= 4n(n-1)/9 was proved; near-perfect permutations attain it for the computationally verified applicable orders through 52.',
    'proved',
    'human-ai',
    'Combinatorial design and formal mathematics',
    '2026-03-09',
    'Claude Opus 4.5 with symbolic and solver tools',
    'Found parity structure and hypotheses, helped construct proofs, and participated in a multi-model review workflow that exposed errors.',
    'Hai Xia, Carla P. Gomes, Bart Selman, and Stefan Szeider designed and steered the workflow; a human pivot reframed the target from zero to minimum positive imbalance, and the team independently checked the finite instances.',
    'The universal lower-bound theorem is formalized in Lean 4; constructions were independently and computationally checked for the stated finite range, with archived logs and artifacts.',
    'formal',
    'The universal lower bound is formal, but the source does not prove that near-perfect constructions exist for every order congruent to 1 modulo 3. Attainment is reported only for the applicable orders tested through 52. The event date is the first public version; version two added the August verification package.',
    0,
    '["Latin squares","imbalance","combinatorial design","Lean 4","neurosymbolic"]'
  ),
  (
    'liquid-drop-no-compromise',
    'No compromise in the liquid drop model',
    'For the three-dimensional Gamow liquid-drop functional, round balls were characterized as the unique minimizers through the explicit threshold V* near 3.51, with no minimizer above it and the minimal binding energy attained at ball volume 5/2.',
    'proved',
    'new-result',
    'Geometric analysis and mathematical physics',
    '2026-08-12',
    'ChatGPT 5.6 Pro',
    'Obtained the results and fundamental proof strategy over a series of chats without significant author assistance.',
    'Otis Chodosh and Matilde Gianocca checked and reworked the proof, wrote the article in their own words, and accepted responsibility for the result.',
    'Author-checked public preprint.',
    'expert',
    'The characterization is for the stated three-dimensional Gamow functional and normalization. The preprint is author-checked but has no formal artifact or independent specialist review located in this refresh.',
    0,
    '["liquid drop model","Gamow functional","minimizers","geometric analysis"]'
  ),
  (
    'finite-poset-gap-bounds',
    'Expected-rank gaps in finite posets',
    'The bound gap(P) <= 2 width(P)-1 was proved, while width-two and low selected-order-entropy constructions showed that expected-rank gaps can nevertheless be arbitrarily large in the stated senses.',
    'proved',
    'human-ai',
    'Order theory and combinatorics',
    '2026-08-13',
    'ChatGPT 5.6 Sol and OpenAI Codex',
    'Found the key ideas behind all three results and assisted preparation of the manuscript.',
    'Alireza Haqi selected, developed, checked, and presented the results; Jeff Kahn and Max Aires supplied one application described in the paper.',
    'Public preprint with complete author-presented proofs.',
    'expert',
    'This is one aggregate record for three connected expected-rank-gap results. No independent review or formal verification was located, and the unbounded examples do not contradict the width-dependent global bound.',
    0,
    '["finite posets","expected rank","width","entropy"]'
  ),
  (
    'broadcast-channel-markovity-counterexamples',
    'Counterexamples to the Markovity conjecture for two-receiver broadcast channels',
    'Two explicit strictly positive ternary-input broadcast channels were shown to achieve an objective value strictly above every Markov construction, refuting the stated Markovity conjecture for Marton''s inner-bound functional.',
    'disproved',
    'human-ai',
    'Information theory',
    '2026-08-13',
    'GPT-5.6 Sol',
    'Assisted the counterexample search and derivation.',
    'Yanxiao Liu and Mian Huang independently found the two examples and checked exact objectives; Chandra Nair suggested the AI-assisted attempt, and additional experts checked the first example.',
    'Author and expert checks with exact rational data and outward-rounded interval certificates in the public preprint.',
    'expert',
    'The result refutes a narrow structural conjecture for the specified two-receiver broadcast-channel functional. The source does not allocate the model''s contribution to exact proof steps, and no separate formal repository was located.',
    0,
    '["broadcast channels","Markovity","information theory","counterexample","interval arithmetic"]'
  ),
  (
    'compactness-clique-size',
    'Compactness and clique size',
    'For T1 spaces, finiteness of every clique was characterized by countable compactness; further implications and separations locate bounded clique size strictly below compactness under the stated hypotheses.',
    'proved',
    'human-ai',
    'General topology and graph theory',
    '2026-08-13',
    'Claude',
    'Located relevant literature and supplied the later sections, including the principal countable-compactness result and corollaries.',
    'David V. Feldman and Alexander Wilce supplied the earlier compactness arguments, checked and revised the model-generated material, and released the paper and Lean project.',
    'Lean 4 and Mathlib formalization of the claimed formal scope with no sorry declarations or extra axioms reported.',
    'formal',
    'The formalization does not cover every cited background result. Whether a countably compact example can have finite but unbounded cliques remains open.',
    0,
    '["compactness","cliques","T1 spaces","general topology","Lean 4"]'
  ),
  (
    'elliptic-equations-unbounded-variation',
    'Unbounded-variation solutions for uniformly elliptic equations in dimension three',
    'Smooth three-dimensional nondivergence-form equations with the fixed bound I <= A_m <= 2^81 I were constructed whose bounded solutions have unbounded L1 gradient, ruling out ellipticity-only interior W1,p and BV estimates for every p >= 1.',
    'disproved',
    'human-ai',
    'Partial differential equations',
    '2026-08-13',
    'ChatGPT 5.6 Sol',
    'Supplied the key strategies and main results over a series of research chats.',
    'Nam Q. Le, Qi Sun, and Hung V. Tran reworked, simplified, checked, and entirely rewrote the arguments and accepted responsibility for the paper.',
    'Author-checked public preprint.',
    'expert',
    'The explicit ellipticity constant is not claimed optimal. The negative result concerns nondivergence form in dimension three and the precise approximation and boundary-data setting in the paper.',
    0,
    '["elliptic equations","nondivergence form","BV estimates","counterexample"]'
  ),
  (
    'zeta-zeros-two-thirds-simple',
    'More than two thirds of zeta zeros are simple and on the critical line',
    'Unconditionally, at least two thirds of the nontrivial zeta zeros were proved simple and on the critical line and at least five sixths distinct, with improved Montgomery-Taylor-window constants and a primitive Dirichlet L-function extension.',
    'proved',
    'new-result',
    'Analytic number theory',
    '2026-08-13',
    'Claude',
    'Produced the core argument in an interactive research session after the target was posed and guided.',
    'Jarred Sumner posed and guided the work; Levent Alpöge and Ralph Furman independently checked, contextualized, and wrote the proof, and Eric Easley coordinated its formalization.',
    'Lean 4 and Mathlib formalization reports no sorry declarations and only standard axioms for the encoded result.',
    'formal',
    'The theorem does not prove the Riemann hypothesis or simplicity of all zeros. The formal repository strengthens verification of the encoded statement but is not independent journal review, and the exact Claude version is not disclosed.',
    0,
    '["Riemann zeta function","critical line","simple zeros","Lean 4","analytic number theory"]'
  ),
  (
    'toric-q-fano-alpha-spectrum',
    'The alpha spectrum of K-polystable toric Q-Fano varieties',
    'For n-dimensional K-polystable toric Q-Fano varieties, the ordinary alpha-invariant spectrum was determined exactly as the rational points in [1/(n+1), 1/2].',
    'proved',
    'human-ai',
    'Algebraic geometry and K-stability',
    '2026-08-14',
    'GPT-5.6 Sol',
    'Helped formulate the question, search literature, suggest the initial construction and examples, check arguments, and draft material.',
    'Xian Wu selected the final examples, supplied rigorous refinements and proofs, independently verified the result, and prepared the paper; Yuchen Liu also read it carefully.',
    'Author-verified public preprint with an additional expert reading.',
    'expert',
    'The spectrum statement is restricted to K-polystable toric Q-Fano varieties and the ordinary non-equivariant alpha invariant. No formal artifact or independent published review was located.',
    0,
    '["Q-Fano varieties","K-polystability","alpha invariant","toric geometry"]'
  ),
  (
    'three-block-admm-identity-counterexample',
    'A three-block ADMM identity-block counterexample',
    'Direct three-block ADMM was shown to fail even with an identity third constraint block and strongly convex first two blocks, via exact bounded nonconvergent rational orbits of periods 66 and 23 found through two model-assisted routes.',
    'disproved',
    'human-ai',
    'Optimization and numerical analysis',
    '2026-08-14',
    'Codex with GPT-5.6 Sol, Kimi Code, and Kimi K3',
    'The OpenAI route devised a reduction, searches, exact period-66 certificate, and relaxation analysis; the Kimi route independently produced a locally attracting period-23 certificate convertible to an all-identity instance.',
    'Kenan Xu and Xiangfeng Wang selected and guided the problem, built the harnesses, imposed exact promotion gates, replayed the arithmetic, audited quantifiers and literature, and wrote the paper.',
    'Public paper and repository with exact rational replays, KKT, branch, closure and minimality checks, certificate manifests, and a Lyapunov certificate.',
    'published',
    'The two routes are not a controlled comparison of models. A small problem-dependent dual step restores convergence only for the fixed instance; the paper does not establish a uniform positive relative step for the whole class.',
    0,
    '["ADMM","optimization","counterexample","exact rational certificate","periodic orbit"]'
  );

INSERT INTO records
  (slug, title, summary, outcome, novelty, domain, event_date, ai_system, ai_role, human_role, verification, verification_tier, caveat, featured, tags_json)
VALUES
  (
    'lingam-sharp-minimax-sample-bounds',
    'Sharp minimax sample bounds for bivariate LiNGAM causal direction',
    'A sharp local minimax sample law of order log(1/delta)/(d_beta^2 + beta^2 nu^2) was proved for determining causal direction in the stated bivariate linear non-Gaussian model.',
    'proved',
    'new-result',
    'Causal inference and statistics',
    '2026-08-16',
    'GPT-5.6 Sol in Codex Ultra',
    'Independently generated the proof in about two hours from the supplied research prompt.',
    'Jikai Jin posed the problem, checked the proof, revised its arguments, and polished the manuscript.',
    'Author-checked public preprint.',
    'expert',
    'This is a bivariate local minimax law under the paper''s sub-Gaussian, scale, coefficient, and non-Gaussianity conditions. No external or formal verification was located.',
    0,
    '["LiNGAM","causal direction","minimax bounds","sample complexity"]'
  ),
  (
    'positive-holomorphic-curvature-volume-rigidity',
    'Volume comparison and rigidity for positive holomorphic sectional curvature',
    'A compact connected Kahler manifold with holomorphic sectional curvature at least 2 was proved to have volume at most normalized complex projective space of the same dimension, with equality exactly in the biholomorphically isometric case.',
    'proved',
    'new-result',
    'Complex differential geometry',
    '2026-08-16',
    'ChatGPT 5.6 Sol Pro',
    'Produced all proofs presented in the paper, including the sharp volume comparison and associated mean-RC results.',
    'Ved Datar and Harish Seshadri checked the proofs, wrote the exposition, and accepted responsibility for the work.',
    'Author-verified public preprint.',
    'expert',
    'Compactness, the Kahler condition, and the curvature normalization are essential to the headline. The paper does not settle the general rigidity question under the new mean-RC condition alone.',
    0,
    '["Kahler geometry","holomorphic sectional curvature","volume comparison","rigidity"]'
  ),
  (
    'far-binary-symmetric-character-gapp',
    'Binary symmetric-group characters are many-one GapP-complete',
    'The Ikenmeyer-Pak-Panova conjecture was proved: computing binary symmetric-group characters is many-one GapP-complete, even for partitions with two rows.',
    'proved',
    'new-result',
    'Algebraic combinatorics and complexity theory',
    '2026-08-17',
    'GPT-5.5 xhigh within the FAR multi-model pipeline',
    'Attempted the literature-extracted open problem after gpt-oss and Gemini systems labeled, extracted, checked, and triaged candidates.',
    'Zeyu Zheng, Shengtong Zhang, Jeremy Avigad, Prasad Tetali, and Sean Welleck designed the pipeline and performed manual mathematical and novelty review; the public artifact specifically credits Shengtong Zhang with this attempt.',
    'One of three FAR artifacts labeled as having no precedent found and manually checked by an author or domain expert.',
    'expert',
    'The claim is a recent expert-checked preprint result, not a formal proof or completed peer review. The FAR study manually reviewed 15 of 77 selected artifacts and does not validate all 598 automated potential resolutions.',
    0,
    '["GapP","symmetric-group characters","complexity theory","FAR"]'
  ),
  (
    'far-triangle-free-independent-set-counterexample',
    'A counterexample to an average-independent-set conjecture for triangle-free graphs',
    'The family C5 Cartesian-product K_(m,m) gives limiting ratio 24/13 below 2, refuting the stated Davies-Jenssen-Perkins-Roberts conjecture; a circulant variant gives 32/19 and a related fixed-degree assertion also fails.',
    'disproved',
    'new-result',
    'Extremal and probabilistic graph theory',
    '2026-08-17',
    'GPT-5.5 xhigh within the FAR multi-model pipeline',
    'Produced the counterexample artifact after the pipeline extracted and filtered the open problem.',
    'Zeyu Zheng, Shengtong Zhang, Jeremy Avigad, Prasad Tetali, and Sean Welleck designed the workflow and manually checked and literature-audited the surfaced result.',
    'One of three FAR artifacts labeled as having no precedent found and manually checked by an author or domain expert.',
    'expert',
    'The counterexamples address the exact average-independent-set and related minimum-degree statements described in the source, not every conjecture in the originating paper. No formal or independent peer review was located.',
    0,
    '["triangle-free graphs","independent sets","counterexample","FAR"]'
  ),
  (
    'far-erdos-straus-density-one',
    'A density-one result for an Erdős-Straus divisibility question',
    'For every fixed integer n at least 2, the divisor-density quantity d*(n) defined in the source was proved equal to 1, answering the associated Erdős-Straus density question.',
    'proved',
    'new-result',
    'Number theory',
    '2026-08-17',
    'GPT-5.5 xhigh within the FAR multi-model pipeline',
    'Produced the proof artifact after the pipeline extracted and filtered the open problem.',
    'Zeyu Zheng, Shengtong Zhang, Jeremy Avigad, Prasad Tetali, and Sean Welleck designed the workflow and manually checked and literature-audited the surfaced result.',
    'One of three FAR artifacts labeled as having no precedent found and manually checked by an author or domain expert.',
    'expert',
    'This density statement does not solve the classical Erdos-Straus unit-fraction conjecture. It is a recent expert-checked preprint result without formal proof or completed peer review.',
    0,
    '["Erdős-Straus","divisor density","number theory","FAR"]'
  ),
  (
    'bb84-unclonable-encryption-reduction',
    'Unclonable encryption from BB84 states via simultaneous Goldreich-Levin',
    'A simultaneous Goldreich-Levin reduction for two entangled parties was proved, upgrading search security to indistinguishability and yielding a simple BB84-state unclonable-encryption construction.',
    'proved',
    'new-result',
    'Quantum cryptography',
    '2026-08-18',
    'GPT-5.6 Ultra',
    'Found a correct direct proof and then the simultaneous Goldreich-Levin reduction after a small number of targeted prompts.',
    'Andrea Coladangelo, Qipeng Liu, and Ziyi Xie supplied the problem and recent literature, developed the conceptual explanation, checked the mathematics, and wrote the paper.',
    'Author-verified public preprint.',
    'expert',
    'The general reduction is information-theoretic under its stated conditions, and the corollary parameters are not claimed tight. The paper does not establish an efficient reduction in every formulation.',
    0,
    '["unclonable encryption","BB84","Goldreich-Levin","quantum cryptography"]'
  ),
  (
    'quotient-submodule-equidistribution-cases',
    'Proved cases of quotient-submodule equidistribution',
    'An equidistribution conjecture for quotient-closed and submodule-closed subcategories was formulated and proved for the five smallest and largest sizes, algebras with at most nine indecomposables, Nakayama and radical-square-zero algebras, and representation-directed algebras.',
    'proved',
    'human-ai',
    'Representation theory and formal mathematics',
    '2026-08-18',
    'Claude Fable 5 and GPT-5.4, GPT-5.5, and GPT-5.6 Sol',
    'The models developed terminology, found and refuted early conjectures, proposed the final conjecture and initial cases, proved major cases, repaired gaps, and built computational and formal artifacts.',
    'Haruhisa Enomoto chose the direction, supplied tools and pivots, rejected failed paths, audited the work line by line, organized the proof, and accepted responsibility.',
    'A public Lean 4 and Mathlib formalization covers nearly all reported results, with supporting Rust and Python scripts; formalization exposed and helped repair earlier gaps.',
    'formal',
    'The universal equidistribution statement remains a conjecture outside the proved classes. The record therefore names the proved cases rather than presenting the main conjecture as solved.',
    0,
    '["representation theory","equidistribution","Lean 4","quotient-closed","submodule-closed"]'
  ),
  (
    'sato-weak-f-equivalence-counterexamples',
    'Counterexamples to Sato''s weak F-equivalence conjecture',
    'Sato''s weak F-equivalence conjecture was disproved in every dimension at least three; a Gorenstein refinement was proposed and proved in dimensions at most three and for the constructed family.',
    'disproved',
    'human-ai',
    'Algebraic geometry and singularity theory',
    '2026-08-18',
    'GPT-5.6 Sol',
    'Found the key three-dimensional construction and assisted the proof of the refined three-dimensional statement.',
    'Avik Chakravarty, Daeboem Choi, and Shengjing Xu extended the construction to all dimensions, formulated the refinement, independently verified and revised the arguments, and accepted responsibility.',
    'Author-verified public preprint.',
    'expert',
    'The original conjecture is false, but the Gorenstein refinement remains open in general. The preprint has no formal artifact or independent specialist review located in this refresh.',
    0,
    '["F-equivalence","Gorenstein","counterexample","algebraic geometry"]'
  ),
  (
    'linear-centered-coloring-separation',
    'A superlinear separation between linear and centered colorings',
    'A graph family with centered chromatic number at least (1/2-o(1)) times the square of its linear chromatic number divided by its logarithm was constructed, refuting the conjectured linear-factor bound.',
    'disproved',
    'new-result',
    'Structural graph theory',
    '2026-08-19',
    'GPT-5.6 Sol Pro',
    'Found the graph construction underlying the separation.',
    'Jędrzej Hodor and Piotr Micek checked the construction and arguments, wrote the proof, and accepted responsibility for the result.',
    'Author-checked public preprint.',
    'expert',
    'The lower bound is near-tight for chordal graphs under the paper''s comparison, but it does not close the global upper-bound gap. No formal or independent review was located.',
    0,
    '["centered coloring","linear coloring","graph theory","separation"]'
  ),
  (
    'nonlocal-search-to-decision-f2',
    'Non-local search-to-decision over F2',
    'For two parties with a shared secret and identical challenge over F2, parity-prediction success was bounded by min(1, 1/2 + 5 p_search^(1/22)), giving an information-theoretic non-local search-to-decision reduction.',
    'proved',
    'human-ai',
    'Theoretical computer science and cryptography',
    '2026-08-19',
    'ChatGPT 5.6 Sol Pro and Codex Ultra',
    'Developed proof and exposition candidates that were iteratively revised with the author.',
    'Prabhanjan Ananth framed the problem, treated model outputs as candidates, independently checked and revised the proof, and accepted responsibility for every claim.',
    'Author-verified public preprint.',
    'expert',
    'The reduction is information-theoretic and does not provide an efficient extractor. Model-proposed efficient and larger-field extensions are explicitly not claimed by the paper.',
    0,
    '["search-to-decision","non-local games","F2","cryptography"]'
  );

INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'project', 'Borsuk 63 counterexample project and exact verifier', 'https://github.com/maaxgrin/borsuk-63-counterexample', 1 FROM records WHERE slug='borsuk-counterexample-dimension-63';
INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'problem', 'Borsuk problem tracker entry', 'https://teorth.github.io/optimizationproblems/constants/28a.html', 0 FROM records WHERE slug='borsuk-counterexample-dimension-63';

INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'Agentic Neurosymbolic Collaboration for Mathematical Discovery', 'https://arxiv.org/abs/2603.08322v2', 1 FROM records WHERE slug='latin-square-imbalance-bound';
INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'formal-proof', 'Supplementary logs, checks, and Lean artifact', 'https://doi.org/10.5281/zenodo.20530914', 1 FROM records WHERE slug='latin-square-imbalance-bound';

INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'No compromise in the liquid drop model', 'https://arxiv.org/abs/2608.11517', 1 FROM records WHERE slug='liquid-drop-no-compromise';
INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'On the Gap of Finite Posets', 'https://arxiv.org/abs/2608.12678', 1 FROM records WHERE slug='finite-poset-gap-bounds';
INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'Counterexamples to the Markovity Conjecture for the Two-Receiver Broadcast Channel', 'https://arxiv.org/abs/2608.13170', 1 FROM records WHERE slug='broadcast-channel-markovity-counterexamples';

INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'A Note on Compactness and Clique Size', 'https://arxiv.org/abs/2608.13320', 1 FROM records WHERE slug='compactness-clique-size';
INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'formal-proof', 'Compactness and clique-size Lean project', 'https://github.com/DavidVFeldman/compactness-clique-size', 1 FROM records WHERE slug='compactness-clique-size';

INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'Unbounded variation solutions for uniformly elliptic equations in nondivergence form in dimension three', 'https://arxiv.org/abs/2608.13380', 1 FROM records WHERE slug='elliptic-equations-unbounded-variation';

INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'More than two thirds of the zeros of the Riemann zeta function are simple and on the critical line', 'https://arxiv.org/abs/2608.13637', 1 FROM records WHERE slug='zeta-zeros-two-thirds-simple';
INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'formal-proof', 'Zeta 2/3 Lean formalization', 'https://github.com/anthropics/zeta-23-lean/tree/v1.0', 1 FROM records WHERE slug='zeta-zeros-two-thirds-simple';

INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'The alpha spectrum of K-polystable toric Q-Fano varieties', 'https://arxiv.org/abs/2608.14115', 1 FROM records WHERE slug='toric-q-fano-alpha-spectrum';

INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'AI-Assisted Discovery and Construction of a Counterexample to Three-Block ADMM', 'https://arxiv.org/abs/2608.14396', 1 FROM records WHERE slug='three-block-admm-identity-counterexample';
INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'project', 'Identity-slack ADMM cycle certificates', 'https://github.com/ConanXu-math/identity-slack-admm-cycle-certificate', 1 FROM records WHERE slug='three-block-admm-identity-counterexample';

INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'Sharp Minimax Bounds for Bivariate LiNGAM', 'https://arxiv.org/abs/2608.15840', 1 FROM records WHERE slug='lingam-sharp-minimax-sample-bounds';
INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'Volume comparison and rigidity for positive holomorphic sectional curvature', 'https://arxiv.org/abs/2608.15850', 1 FROM records WHERE slug='positive-holomorphic-curvature-volume-rigidity';

INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'The Problem Is the Problem: Towards Scalable Mathematical Discovery', 'https://arxiv.org/abs/2608.16977', 1 FROM records WHERE slug IN ('far-binary-symmetric-character-gapp','far-triangle-free-independent-set-counterexample','far-erdos-straus-density-one');
INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'project', 'FAR public artifacts and code', 'https://github.com/zeyu-zheng/FAR', 1 FROM records WHERE slug IN ('far-binary-symmetric-character-gapp','far-triangle-free-independent-set-counterexample','far-erdos-straus-density-one');
INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'project', 'ProbXiv GapP artifact', 'https://probxiv.com/problems/positivity-of-the-symmetric-group-characters-is-as-hard-as-the', 1 FROM records WHERE slug='far-binary-symmetric-character-gapp';
INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'project', 'ProbXiv triangle-free graph artifact', 'https://probxiv.com/problems/on-the-average-size-of-independent-sets-in-triangle-free-graphs-2', 1 FROM records WHERE slug='far-triangle-free-independent-set-counterexample';

INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'Unclonable encryption from BB84 states: a simultaneous Goldreich-Levin reduction', 'https://arxiv.org/abs/2608.17629', 1 FROM records WHERE slug='bb84-unclonable-encryption-reduction';

INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'An equidistribution conjecture for quotient-closed and submodule-closed subcategories', 'https://arxiv.org/abs/2608.18024', 1 FROM records WHERE slug='quotient-submodule-equidistribution-cases';
INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'formal-proof', 'Quotient-submodule equidistribution Lean project', 'https://github.com/haruhisa-enomoto/quotient-submodule-equidistribution', 1 FROM records WHERE slug='quotient-submodule-equidistribution-cases';

INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'Counterexamples to Sato''s Weak F-Equivalence Conjecture and a Gorenstein Refinement', 'https://arxiv.org/abs/2608.18054', 1 FROM records WHERE slug='sato-weak-f-equivalence-counterexamples';
INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'Superlinear Separation Between Linear and Centered Colorings', 'https://arxiv.org/abs/2608.18620', 1 FROM records WHERE slug='linear-centered-coloring-separation';
INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'Non-Local Search-to-Decision over F2', 'https://arxiv.org/abs/2608.19091', 1 FROM records WHERE slug='nonlocal-search-to-decision-f2';

INSERT INTO labs (slug, name, kind)
VALUES ('moonshot-ai', 'Moonshot AI', 'company');

INSERT INTO record_labs (record_id, lab_id)
SELECT records.id, labs.id
FROM records CROSS JOIN labs
WHERE labs.slug = 'openai'
  AND records.slug IN (
    'borsuk-counterexample-dimension-63',
    'liquid-drop-no-compromise',
    'finite-poset-gap-bounds',
    'broadcast-channel-markovity-counterexamples',
    'elliptic-equations-unbounded-variation',
    'toric-q-fano-alpha-spectrum',
    'three-block-admm-identity-counterexample',
    'lingam-sharp-minimax-sample-bounds',
    'positive-holomorphic-curvature-volume-rigidity',
    'far-binary-symmetric-character-gapp',
    'far-triangle-free-independent-set-counterexample',
    'far-erdos-straus-density-one',
    'bb84-unclonable-encryption-reduction',
    'quotient-submodule-equidistribution-cases',
    'sato-weak-f-equivalence-counterexamples',
    'linear-centered-coloring-separation',
    'nonlocal-search-to-decision-f2'
  );

INSERT INTO record_labs (record_id, lab_id)
SELECT records.id, labs.id
FROM records CROSS JOIN labs
WHERE labs.slug = 'anthropic'
  AND records.slug IN (
    'latin-square-imbalance-bound',
    'compactness-clique-size',
    'zeta-zeros-two-thirds-simple',
    'quotient-submodule-equidistribution-cases'
  );

INSERT INTO record_labs (record_id, lab_id)
SELECT records.id, labs.id
FROM records CROSS JOIN labs
WHERE labs.slug = 'google-deepmind'
  AND records.slug IN (
    'far-binary-symmetric-character-gapp',
    'far-triangle-free-independent-set-counterexample',
    'far-erdos-straus-density-one'
  );

INSERT INTO record_labs (record_id, lab_id)
SELECT records.id, labs.id
FROM records CROSS JOIN labs
WHERE labs.slug = 'moonshot-ai'
  AND records.slug = 'three-block-admm-identity-counterexample';

INSERT INTO records
  (slug, title, summary, outcome, novelty, domain, event_date, ai_system, ai_role, human_role, verification, verification_tier, caveat, featured, tags_json)
VALUES
  (
    'sop2-equals-sop3',
    'SOP2 equals SOP3',
    'The classes of first-order theories with SOP2 and SOP3 were proved to coincide, answering a 2004 question of Džamonja and Shelah and collapsing this part of the strict-order-property hierarchy.',
    'proved',
    'human-ai',
    'Model theory',
    '2026-08-13',
    'ChatGPT 5.6',
    'Found the proof from the stated model-theory problem.',
    'Artem Chernikov simplified and streamlined the argument, wrote the proof, checked it, and accepted responsibility; Itay Kaplan and Scott Mutchnik commented on a preliminary version.',
    'Author-verified public preprint with expert comments on a preliminary version.',
    'expert',
    'The theorem identifies SOP2 and SOP3; it does not collapse the higher SOP_n hierarchy. The source does not isolate the model''s exact key step, and no formal or peer-reviewed version was located.',
    0,
    '["model theory","SOP2","SOP3","classification theory"]'
  ),
  (
    'lp-subspace-embedding-lower-bound',
    'A near-optimal lower bound for lp subspace embeddings',
    'For constant p in [1,2) that is not even and dimension d at least a p-dependent multiple of log(1/epsilon), the target dimension was lower-bounded by d/epsilon^2 up to logarithmic factors.',
    'proved',
    'human-ai',
    'Theoretical computer science and functional analysis',
    '2026-08-14',
    'ChatGPT 5.6 Sol',
    'Originated the matrix-valued-sign hard-instance idea used in the proof.',
    'Yi Li substantially revised and completed the argument, verified it, wrote the paper, and accepted responsibility.',
    'Author-verified public preprint.',
    'expert',
    'Even p is excluded, the p greater than 2 target remains open in the stated discussion, and logarithmic factors separate the lower bound from exact optimality.',
    0,
    '["subspace embeddings","lower bounds","lp spaces","streaming algorithms"]'
  ),
  (
    'positive-primitive-form-products',
    'Positivity of products of positive primitive forms',
    'Products of positive primitive forms were proved positive when the first symplectic factor has real dimension at most six; counterexamples were constructed in every complex dimension at least 30, together with an exact all-dimension criterion.',
    'proved',
    'human-ai',
    'Symplectic and complex geometry',
    '2026-08-14',
    'ChatGPT 5.6',
    'Generated the main proof content for the positive range, counterexamples, and criterion.',
    'Yuhang Liu checked every argument, organized and wrote the manuscript, and accepted responsibility for the results.',
    'Author-verified public preprint.',
    'expert',
    'The result leaves real dimensions 8 through 58 unresolved, and the counterexample construction is not claimed dimension-minimal. The conclusion concerns the precise primitive-form positivity question in the paper.',
    0,
    '["primitive forms","positivity","symplectic geometry","counterexample"]'
  ),
  (
    'demailly-chudnovsky-finite-points',
    'Demailly''s inequality for arbitrary finite point sets',
    'Demailly''s inequality, and therefore Chudnovsky''s conjecture, was proved for every finite set of points in projective n-space over an algebraically closed field of characteristic zero without a general-position or cardinality restriction.',
    'proved',
    'human-ai',
    'Commutative algebra and algebraic geometry',
    '2026-08-17',
    'ChatGPT 5.6 Sol',
    'Suggested the positive-characteristic and Frobenius-specialization strategy and outlined the key initial theorem.',
    'Tài Huy Hà and Aniketh Sivakumar generalized and completed the argument, independently checked it, wrote the proof, and accepted responsibility.',
    'Author-verified public preprint.',
    'expert',
    'The theorem is stated over algebraically closed characteristic-zero fields and for finite point sets. It is a recent author-checked preprint without formalization or independent peer review located here.',
    0,
    '["Demailly inequality","Chudnovsky conjecture","Waldschmidt constant","projective space"]'
  ),
  (
    'rademacher-fourth-moment-geometry',
    'Fourth-moment geometry of Rademacher sums',
    'The paper proves Jakimiuk''s first conjecture for real p at least four and gives counterexamples for 2<p<4, resolves the stated BMNO flat-point conjecture for p at least five, derives fixed-fourth-mass envelopes, and proves Jakimiuk''s second conjecture with a dimension-free p=3 bound.',
    'proved',
    'human-ai',
    'Probability and functional analysis',
    '2026-08-18',
    'ChatGPT 5.6 Sol',
    'Substantially assisted discovery and initial proofs of the sharp Gaussian-stability and finite-dimensional results.',
    'Peigan Gao and Jian Qian checked and revised the arguments, supplied extensions and final proofs, wrote the paper, and accepted responsibility.',
    'Author-verified public preprint.',
    'expert',
    'The record combines several tightly related fourth-moment results but does not assert an exact p=3 constant or conclusions in parameter intervals the paper leaves uncovered.',
    0,
    '["Rademacher sums","fourth moment","Gaussian stability","Lp spaces"]'
  );

INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'SOP2 = SOP3', 'https://arxiv.org/abs/2608.13291', 1 FROM records WHERE slug='sop2-equals-sop3';
INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'A Near-Optimal Lower Bound for lp-Subspace Embeddings', 'https://arxiv.org/abs/2608.14201', 1 FROM records WHERE slug='lp-subspace-embedding-lower-bound';
INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'On the Positivity of the Products of Positive Primitive Forms', 'https://arxiv.org/abs/2608.14862', 1 FROM records WHERE slug='positive-primitive-form-products';
INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'Polynomial interpolation and the Waldschmidt constant of points in projective space', 'https://arxiv.org/abs/2608.16040', 1 FROM records WHERE slug='demailly-chudnovsky-finite-points';
INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'Fourth-Moment Geometry of Rademacher Sums', 'https://arxiv.org/abs/2608.17802', 1 FROM records WHERE slug='rademacher-fourth-moment-geometry';

INSERT INTO record_labs (record_id, lab_id)
SELECT records.id, labs.id
FROM records CROSS JOIN labs
WHERE labs.slug = 'openai'
  AND records.slug IN (
    'sop2-equals-sop3',
    'lp-subspace-embedding-lower-bound',
    'positive-primitive-form-products',
    'demailly-chudnovsky-finite-points',
    'rademacher-fourth-moment-geometry'
  );

INSERT INTO records
  (slug, title, summary, outcome, novelty, domain, event_date, ai_system, ai_role, human_role, verification, verification_tier, caveat, featured, tags_json)
VALUES (
  'five-zeilberger-combinatorics-challenges',
  'Solutions to five enumerative and algorithmic combinatorics challenges',
  'Five Zeilberger-group challenges were resolved: an exact 10 by 42 Chomp classification with structural theorems, holonomicity of two restricted-permutation families, a solid-standard-Young-tableau recurrence with new forms, an exact 8,367-digit five-dimensional Geode coefficient, and two cone-walk conjectures via a local-limit theorem.',
  'proved',
  'human-ai',
  'Enumerative and algorithmic combinatorics',
  '2026-08-19',
  'Claude',
  'Generated mathematical ideas, proofs, verification and computation code, and initial manuscript drafts across the five challenge tracks.',
  'Jaideep Sai Padhi selected the problems and stopping points, ran every computation, imposed adversarial and independent checks, detected and repaired numerous model errors, adjudicated claims, and accepted sole authorship and responsibility.',
  'Author-checked version-two preprint with exact arithmetic, reproducible scripts, independent implementations, acceptance controls, and multiple computational routes for quantitative claims.',
  'expert',
  'This aggregate record includes only the five challenges claimed solved in version two. The a_(2,2) and cone-exponent tracks remain partial; several prose arguments are not formalized, and exact machine checks have stated finite ranges. The author says an unsupervised model workflow would have produced a substantially incorrect document.',
  0,
  '["enumerative combinatorics","Chomp","holonomic sequences","Young tableaux","cone walks"]'
);

INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'Solutions to Five Challenge Problems in Enumerative and Algorithmic Combinatorics', 'https://arxiv.org/abs/2608.11290', 1 FROM records WHERE slug='five-zeilberger-combinatorics-challenges';
INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'project', 'Zeilberger challenges verification repository', 'https://github.com/jaideepsaipadhi/zeilberger-challenges', 1 FROM records WHERE slug='five-zeilberger-combinatorics-challenges';

INSERT INTO record_labs (record_id, lab_id)
SELECT records.id, labs.id
FROM records CROSS JOIN labs
WHERE labs.slug = 'anthropic'
  AND records.slug = 'five-zeilberger-combinatorics-challenges';

INSERT INTO records
  (slug, title, summary, outcome, novelty, domain, event_date, ai_system, ai_role, human_role, verification, verification_tier, caveat, featured, tags_json)
VALUES (
  'seisevo-seismic-reconstruction-algorithms',
  'Agent-evolved seismic reconstruction algorithms',
  'Program evolution produced two standalone white-box operators: Evo-POCS, which improved average reconstruction SNR by 3.49 dB over classical POCS across 30 to 70 percent missing data, and Evo-MSSA, which improved by more than 7 dB over classical MSSA and more than 3 dB over ODRR in the tested settings.',
  'discovered',
  'human-ai',
  'Scientific computing and inverse problems',
  '2026-08-18',
  'SeisEvo with the EvE multi-agent framework; underlying language model undisclosed',
  'Agents proposed and revised executable reconstruction operators within a bounded editable surface while programmatic legality gates and execution scores selected candidates.',
  'Yingjie Xu, Siwei Yu, and Jianwei Ma chose the classical seeds, editable components, objectives, physical and anti-leakage constraints, and search budgets, then performed held-out validation and mathematical interpretation.',
  'Public preprint with explicit operator formulations and held-out synthetic and field-data evaluations.',
  'published',
  'The evidence is empirical benchmark performance, not universal optimality or peer review. Only one search trajectory was run per case; SNR and SSIM require complete references in an offline setting, and the underlying language model is not disclosed.',
  0,
  '["seismic reconstruction","program evolution","inverse problems","POCS","MSSA"]'
);

INSERT INTO sources (record_id, kind, title, url, is_primary)
SELECT id, 'paper', 'SeisEvo: Evolution of Seismic Data Reconstruction Algorithms by Agents', 'https://arxiv.org/abs/2608.18272', 1 FROM records WHERE slug='seisevo-seismic-reconstruction-algorithms';

INSERT INTO labs (slug, name, kind)
VALUES ('seisevo-team', 'SeisEvo team', 'academic');

INSERT INTO record_labs (record_id, lab_id)
SELECT records.id, labs.id
FROM records CROSS JOIN labs
WHERE labs.slug = 'seisevo-team'
  AND records.slug = 'seisevo-seismic-reconstruction-algorithms';
