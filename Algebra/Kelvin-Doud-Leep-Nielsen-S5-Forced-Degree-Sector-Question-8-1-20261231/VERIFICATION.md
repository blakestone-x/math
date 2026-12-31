# Verification and provenance

## Scope

The independently audited theorem proves the all-field, separable degree inclusion 6·2^a·3^j (a≥0,j≥4) and 6·2^a. The exact source question (arXiv:2612.48911v1 §8 Q8.1) asks if an S5-extension can coexist with the absence of degree 6·3^5=1458. This gives a negative answer, not a complete characterization of all degree sets or a result for Question 8.2.

## Primary source and prior mechanisms

Doud–Leep–Nielsen, *Degree sets for fields with small extensions*, arXiv:2612.48911v1 (30 December 2026), https://arxiv.org/pdf/2612.48911v1:
Theorem 3.4 (Whaples with Wenzel correction), Lemma 4.12 (Pinnock), Corollary 4.13, Lemma 5.1, Theorem 5.2, Lemma 6.1 and its proof, Propositions 2.7/3.3, Lemma 7.5 (A5 sector), Lemma 7.8 lines 1072–1083 (two-identical-constituent central lifting), and the source's own §8 note about the universal Frattini cover. All credited directly. Exterior-square irreducibility is proved independently, without needing the source's Magma simple-module classifications.

C. Quadrelli, *Bloch-Kato pro-p groups and locally powerful groups*, Forum Math. 26 (2014), 793–814, Theorems 4.4 (Symonds–Weigel injective cup iff powerful) and 4.6 (analytic Bloch–Kato cannot contain closed nonabelian free pro-p), https://arxiv.org/abs/1211.4504. C. Quadrelli & T. S. Weigel, *Profinite groups with a cyclotomic p-orientation*, Doc. Math. 25 (2020), 1881–1916, https://ems.press/journals/dm/articles/8965719 ; PDF https://ems.press/content/serial-article-files/26568?nt=1 ; Theorems 1.1 (norm residue/cyclotomic orientation), 1.3 (actual θ-abelian alternative), Proposition 4.6 and Corollary 4.7 (maximal oriented virtual pro-p quotient inherits properties), Section 4.2 (p-perfect kernel). These exact primary statements were independently checked; no elementary type conjecture is assumed.

W. Gaschütz, *Über modulare Darstellungen endlicher Gruppen, die von freien Gruppen induziert werden*, Math. Z. 60 (1954), 274–286; M. Yamin, *Relative relation modules of finite groups*, Proc. Edinburgh Math. Soc. 34 (1991),433–442, §2/Proposition 2.8, DOI 10.1017/S0013091500005204; Semmen/Fried universal Frattini cover theory. No claim that the relation-module construction itself is new.

Rolling 90-day checks (2026-10-01 to 2026-12-31) plus older primary searches for exact source, extension degree 1458, S5 Frattini/field-degree spectra, Bloch-Kato and relation modules found source and prior machinery but no exact all-field resolution. Exact source-ID, category, index and private archive gates before research cleared at repository head 63b1e976. Search is not conclusive proof of priority, and external acceptance is not claimed.

## Analytical verification

Initial restricted A/B theorems passed independent formal and fresh reviews. Strengthened dimension-two and two-copy central lifts were separately reviewed, and the final all-field proof passed independent cold analytical reviews by both fresh and formal. The formal reviewer also independently derived the relation-module quotient of the actual free pro-three group as an alternative to the finite embedding lift. The complete raw author proof is frozen in the corresponding q81-full-via-cyclotomic-bloch-kato-residual note; the final paper includes the corrected self-contained GL_d(3) exterior-square argument, the cyclotomic sign and exact signed invariant computation, and avoids citing an unproved conjecture. Internal proof reviews are complete; external peer review has not occurred.

## Exact finite computation

The check.py script verifies the affine F20 and signed F20×C2 orbit counts and relative Frattini invariant dimensions (9 and 3), C4 plane (2), exterior-square C5- and D5-fixed counts, determinant invariance, dot form nondegeneracy and its twisted equivariance. The universal proof uses no floating-point computation or finite-experiment inference. It uses the exact finite checker only as supplemental confirmation.

Exact execution after cloud reconnection: PASS F20 orbit sizes 1,5,5,10,10,10,20,20 with invariant dimensions 0,1,1,2,2,2,4,4; W invariants 9. PASS signed F20×C2 orbit sizes 1,10,10,20,20,20 with invariant dimensions 0,1,1,2,2,2; W invariants 3. PASS C4 plane orbit sizes 1,4,4, W invariants 2. PASS exterior-square fixed vector counts C5=9, D5=1. PASS determinant, nondegenerate dot form, invariant and twisted pairing. The coordinator independently replayed the exact checker from the final source with identical output; the final TeX was compiled and rendered for release. The primary Quadrelli–Weigel Theorem 1.3 and Corollary 4.7, and DLN v1 Question 8.1, were also independently rechecked by the coordinator.

