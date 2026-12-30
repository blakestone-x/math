# Non-Borel distribution measures of binary subshifts

**Result.** A negative answer to Question 1 of Diego Sanhueza and Maria José Pacifico, [arXiv:2612.45717v1](https://arxiv.org/abs/2612.45717v1), December 29, 2026. Their question asks whether the set of measures arising as subsequential empirical limits of individual orbits is always Borel.

For every analytic set A in [1/4,1/2], a binary two-sided subshift (also an onto one-sided version) has invariant simplex with exactly three ergodic vertices: the two constant Dirac measures and the invariant law of the alternating two-cycle. Its generated measures are exactly those three vertices; its distribution-measure set is precisely the union of the segments from the third vertex to the points on the opposite edge parametrized by A, together with the three vertices. Hence the distribution set can be non-Borel, and when Borel it can have arbitrarily high Borel rank.

The mechanism is an explicit ternary sparse-run code with a homogeneous escape buffer before every stage. It controls all limits of shifted words, including divergent Baire-space witness coordinates. A length-two block code then transfers the whole invariant simplex and distribution cone to a binary alphabet. The two-sided system is a homeomorphism.

**Scope and prior.** Sanhueza–Pacifico Theorem E and Lemma 8.1 already give arbitrary analytic generated sets and growing periodic sparse-run constructions, respectively. Proposition 4.1 already proves that the distribution-measure set is analytic. The distinct contribution is the exact distribution-measure cone and the non-Borel counterexample while generated measures remain finite. No claim is made about their separate Question 2 (dense ergodic measures), or external acceptance. The source remains v1 on direct arXiv check; rolling 90-day and older equivalent terminology searches found no matching answer, provisionally.

**Verification.** [Full proof PDF](paper.pdf) · [TeX](paper.tex) · [Verification](VERIFICATION.md). Two independent internal nonauthor analytic audits passed all scopes, including binary and two-sided/onto one-sided transfer. No computational experiment is required.
