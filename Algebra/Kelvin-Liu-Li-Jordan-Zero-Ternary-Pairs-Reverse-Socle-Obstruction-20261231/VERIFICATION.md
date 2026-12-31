# Verification

Two independent internal analytic audits (root and cold worker) passed the exact split-basic obstruction, all multiplier and extension formulas, and complete normalized reverse-Peirce decomposition. The two extension maps are explicitly different when the noncentral multiplier is nonzero; classification concerns existence, not automatically equality with the Jordan extension.

Exact F3 checker: run `node checker.js`. For each nonzero a, it computes the full kernel of Jordan multiplication by a, then imposes all scalar pair constraints for a kernel basis; bilinearity makes these exhaustive. Derivation dimensions are computed separately by basis-pair Leibniz constraints. Seven algebras passed:

| Algebra | Basis dim | Kernel basis pairs | Scalar equations | Solution dimension |
|---|---:|---:|---:|---:|
| Semisimple two |2|4|8|4|
| One arrow |3|22|66|5|
| Opposite arrows, J²=0 |4|96|384|10|
| Truncated chain |5|364|1820|8|
| Upper triangular T3 |6|1210|7260|8|
| Oriented 3-cycle, J²=0 |6|1290|7740|11|
| Reverse socle, J² nonzero |7|4316|30212|12|
| Total | |7302|47490| |

Cold reviewer independently replayed unchanged code and reproduced every count. These are corroborative finite cases, not a proof by extrapolation.

Mandatory prior: direct primary An–Li–He 2015 zJpd; Benkovič–Grašič 2022 Theorems3.1/3.3 and Lemmas3.5/3.6, and 2025 arXiv2501.19078 Theorem2.1/Proposition4.2/Corollary4.3 generalized Jordan structure, exact universal framework. Kong–Zhang triangular same-γ theorem; Li–van Wyk–Wei generalized matrix antiderivation and trivial Morita contexts, Benkovič–Širovnik Peirce singular decomposition; Li–Wei path and generalized one-point extensions; ordinary incidence derivation and cohomology prior. Universal reduction is not counted as separate original theorem.

The new scope is exact multivertex reverse-arrow/socle dimension and extension criterion in scalar-diagonal algebras with off-diagonal ideal, including examples with cycles. Source Liu–Li arXiv2612.47608v1 faithful triangular theorem is different in permitted diagonal rings and module faithfulness. No formal proof assistant or external review claimed; novelty remains provisional.
