# Global uniform comparison and prelimit threshold for multilayer percolation

**Status:** internally independently audited, external priority provisional. On every finite or countably infinite bounded-degree graph, a pathwise iid bond-percolation sandwich uniform in graph size with explicit rate; for p_c in (0,1) this yields actual prelimit critical threshold convergence. [Main proof](Proof.md) · [audit A](Audit-A.md) · [audit B](Audit-B.md). A locally finite planar bipartite unbounded-degree diamond chain with any prescribed iid bond threshold p0 in (0,1) instead has multilayer q_c=1 at every finite M≥K: [scope companion](Diamond-Chain.md) · [audit A](Diamond-Audit-A.md) · [audit B](Diamond-Audit-B.md). The finite-graph iid Poisson limit is prior Jiang et al. and unaffected; not a new solution count for that conjecture.

## Finite-layer universal upper bound: explicit disproof

[Proof](FiniteM-UpperBound-Counterexample.md) · [audit A](FiniteM-Audit-A.md) · [audit B](FiniteM-Audit-B.md). For every prescribed finite M, a bounded-degree quasi-transitive diamond-decorated cubic tree and a random simple cubic-base finite sequence have iid bond threshold p_c=√(1−2^{-1/k}) but actual multilayer q_c≥1−2^{-1/M}, violating both stated universal upper bounds with explicit k=4096 M². This is a direct all-fixed-M counterexample to source Remark5/arbitrary-graph conjecture; the original Fig9 key-site mechanism and implicit M=1 obstruction are explicitly credited. Does not contradict the finite iid limit or bounded-degree M→∞ theorem for each fixed graph. No all-M failure on one fixed bounded-degree graph or claim about stronger conditional site-bond bound.

## Exact finite-layer thresholds on every locally finite tree

[Proof](Tree-Perron-Capacity.md) · [audit A](Tree-Perron-Audit-A.md) · [audit B](Tree-Perron-Audit-B.md). For arbitrary finite M≥K the Perron eigenvalue of the overlap mark kernel gives the exact iid bond survival equivalence, including critical equality and unbounded degree trees. Sharp second-order threshold expansion for every fixed K. Classical capacity methods, source K=1 leading asymptotic and finite-type kernel prior credited. This is a model-specific strengthening, not a new solution of the already-known leading limit.

## Refined conditional site-bond upper bound also fails

[Proof](Refined-SiteBond-Upper-Counterexample.md) · [audit A](Refined-SiteBond-Audit-A.md) · [audit B](Refined-SiteBond-Audit-B.md). Explicit rational M=2, k=16, q=3/10 finite-degree witness has the source §IV.A iid site-bond comparator strictly supercritical, actual multilayer process subcritical; genuine cubic-base finite giant contrast. Every fixed M≥2 admits such a strict counterexample with exact asymptotic exponential separation of threshold excesses. This is a distinct conjecture from Remark5; M=1 conditional mapping is exact. Prior status provisional.

## Lean-checked finite path and capacity core

[Actual finite mark kernel and event comparison](Formal-Finite-Perron-Capacity/README.md). Fresh root kernel replay passed 49 declarations. This formalizes the finite path-weight, first-hit and energy inequalities with their explicit hypotheses, not the full infinite-tree threshold or spectral asymptotics.

## Lean-verified exact rational refined-bound witness

[Actual M=2, k=16, q=3/10 mark enumeration and comparator/path inequalities](Formal-Rational-Diamond-Witness/README.md). Fresh root replay passed 46 declarations; infinite tree/GCC and all-M family arguments remain analytical.
