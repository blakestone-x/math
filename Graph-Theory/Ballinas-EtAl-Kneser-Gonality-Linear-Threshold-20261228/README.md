# Ordinary Kneser gonality and scramble number at n≥4k

**Status:** independently internally audited; external priority provisional. Exact sn=gon=binom(n−1,k) for every n≥4k; improves the source quadratic sufficient bound to explicit linear threshold (optimal order only). Hilton–Milner deficit plus doubled component set-pair count and connected uniform scramble. Source λ2 restricted-edge connectivity is prior Yu et al. 2023, not a new solution; exact f(k) remains open. [Proof](Proof.md) · [audit A](Audit-A.md) · [audit B](Audit-B.md).

## Stronger eventual ordinary threshold

[Proof](Eventual-Ratio.md) · [audit A](Eventual-Ratio-Audit-A.md) · [audit B](Eventual-Ratio-Audit-B.md). For every ε>0, all sufficiently large k and all n≥(2.37750313675…+ε)k have equality. Exact ratio root from d²/N, slice FKN and bipartite mixing; no optimality or finite exact cutoff claim.

## Generalized Kneser graphs

[Uniform theorem and Corollary 4.6 counterexample](Generalized.md) · [audit A](Generalized-Audit-A.md) · [audit B](Generalized-Audit-B.md). Exact star-value equality for n≥16(t+1)(k−t+1), optimal uniform threshold order. Literal source dense Cor4.6 fails at (11,5,3) by prior AK independence, actual 431 not 434. [Sharper regimes](Generalized-Sharp-Regimes.md) · [audit A](Generalized-Sharp-Audit-A.md) · [audit B](Generalized-Sharp-Audit-B.md): exact high-t cutoff and eventual fixed t≥3 cutoff either Wilson or Wilson+1; boundary n=Wilson not resolved generally. All classical AK/Dense/Spectral prior credited. Same program, not multiple named resolutions.

## Exact eventual Wilson threshold for each fixed t≥3

[Proof](Exact-Eventual-Wilson-Threshold.md) · [audit A](Wilson-Audit-A.md) · [audit B](Wilson-Audit-B.md) · [source editorial](EKL-Citation-Editorial.md). Sharp AK stability of Ellis–Keller–Lifshitz resolves the boundary n=Wilson for sufficiently large k at every fixed t≥3, closing the earlier two-possibility gap; all n>2k now classified for this eventual fixed-t regime. General variable-t exact threshold and t=2 remain open.

## Lean-checked finite generalized Corollary 4.6 counterexample

[33 actual declarations](Formal-Generalized-Finite-Counterexample/README.md), including N=462, regular degree281, independent31 and effective rank-one firing certificate degree431. Fresh kernel replay passed; AK exact upper and dense theorem remain prose.

## Integrated connected-scramble proof core in Lean

[84 actual declarations](Formal-Connected-Scramble-Core/README.md) fresh checked, including doubled component set-pairs and hitting/egg cut with explicit prior hypotheses. Full all-parameter gonality theorem remains analytical because classical intersection results and spectrum are prose dependencies.
