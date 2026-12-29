# Central radicals and residue-field differentials in finite-dimensional local algebras

**Status:** complete analytic theorem, passed two independent internal nonauthor reviews. Not externally refereed; priority provisional.

For a finite field extension K/F, a noncommutative finite-dimensional associative unital local F-algebra with central Jacobson radical and residue field K exists exactly when dim_K Ω_(K/F) ≥ 2. If it exists, the possible F-dimensions are precisely N[K:F] for N≥2, already realized with square-zero radical. Every K-linear alternating commutator form on Kähler differentials valued in a finite K-space is realizable by an explicit square-zero extension.

Globally, the same class of noncommutative centrally essential F-algebras (including nonlocal algebras) exists exactly for characteristic p>0 and [F:F^p]≥p². Its sharp minimum dimension is 2p². The characteristic-two dimension-eight example and low-dimensional obstruction from [Abyzov–Lyubimtsev–Tuganbaev 2612.43398v1](https://arxiv.org/abs/2612.43398) are prior; so are the survey's uniserial derivation methods, the Kähler differential and Hochschild cocycle tools, and the p-basis results. The theorem does not classify all extensions up to isomorphism or all centrally essential algebras with noncentral radical. A noncommutative division algebra with zero radical and no central-essentiality or commutative residue hypothesis is outside scope.

## Reproducibility
- manuscript.tex / manuscript.pdf: standalone proof.
- audit-1.md: independent analytical audit.
- audit-2.md: independent analytical and exact symbolic audit.
- audit-checker.js: run with Node. Six imperfect rational-function field models; 19,629 products, 1,617,801 associativity triples, 3,916 prescribed bracket checks, 15,713 central/radical checks. These are symbolic function-field calculations, not examples over finite fields. Both audits passed.

No finite test is substituted for the full universal proof. Prior literature and accessible research registries searched through December 29, 2026; no identical scoped result located, but not a certification of priority.
