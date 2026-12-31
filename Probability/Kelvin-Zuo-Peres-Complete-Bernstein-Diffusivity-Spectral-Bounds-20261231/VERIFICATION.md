# Verification

Author exact local and finite-cycle checker:
- 60 exact local first-spectral-moment comparisons over dimensions 1..12 and five rational probabilities.
- 36 exact finite-cycle environment resolvent solves (cycle lengths 4,5,6, three rational probabilities, four refresh rates), integer Bareiss elimination followed by exact rational back-substitution. These verify the first two spectral moments and rational bounds on finite models.
- 24 all-p exact symbolic second-moment Walsh coefficient count comparisons across dimensions 1..24.
All pass. Run the included JS checker with a modern JavaScript runtime supporting BigInt. No downloaded data or floating-point inference is used. These finite checks do not replace the infinite-lattice analytic proof.

Independent internal review: core proof, operator form-domain and scaling, moment normalization, complete Bernstein representation, strict lower and upper bounds, subcritical centroid and weak compactness, critical two-sided spectral orders, second moment and finite coefficient recursion. Root and fresh mathematical reviews passed. The independent second-moment audit reconstructed the counting mechanism separately.

Prior attribution: Zuo–Peres arXiv:2612.47879v1 (Dec 30), Lemma 1.5, equations (2.1)–(2.3), Theorems 1.1 and 1.2; Peres–Stauffer–Steif arXiv:1308.6193; Gu et al. arXiv:2407.15162; classical Golden–Papanicolaou, Avellaneda–Majda, and Murphy et al. spectral transport representations; Schilling–Song–Vondracek complete Bernstein functions; Aizenman–Barsky and Menshikov subcritical percolation decay. Rolling-90-day and earlier primary searches did not identify an exact duplicate of the explicit refresh-rate formulas and consequences at selection. Novelty remains provisional. Registry and current canonical-main checks must be repeated before release; inaccessible search surfaces are not evidence of absence. No claim of exact critical asymptotic constant or nonreversible/gapless extension.
