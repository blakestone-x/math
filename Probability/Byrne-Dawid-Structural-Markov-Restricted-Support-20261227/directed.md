# Directed Markov-equivalence-class companion: four-class counterexample and exact rank criterion
Two independent internal mathematical/source audits passed, 27 December 2026. No external acceptance or first-negative claim.

## Source
Byrne–Dawid *Structural Markov graph laws for Bayesian model uncertainty*, Annals of Statistics43 (2015),1647–1681 DOI10.1214/15-AOS1319, arXiv:1403.5689v4 https://arxiv.org/pdf/1403.5689. The full-support Theorem5.10, Eq(5.4), characterizes structurally Markov laws on all directed acyclic graph Markov equivalence classes (“dagoids”) by a d-clique exponential formula. Section6.1 physical p30 conjectures extension to every structurally meta Markov subset, alongside analogous undirected question. This companion answers the directed clause under unrestricted choice of fixed support F and finite real exponential parameter normalized on F. It does not conflate directed classes with ordered DAGs or perfect DAGs.

Material earlier prior: Ben-Chong Li, *Support condition for equivalent characterization of graph laws* (Chinese), Scientia Sinica Mathematica52 (2022),467–474, doi10.1360/SCM-2020-0076, online Sept2020, https://files.sciengine.com/pdfs/1674-7216/A4791A37C2D94465A1D9696C8B380147.pdf. Example3.2 physical p6 (printed p. 471) already claims a negative answer for directed support conjecture, via positivity of a class D′ outside fixed support inferred from positive probabilities on two support members. This does not give an actual within-support nonexponential law under restricted normalization: uniform weights on any F are representable with parameter0. Credit Li’s earlier claimed negative and sufficient closure condition, not an accepted correction or first answer. The new explicit counterexample below uses a product identity on four actual support classes, unaffected by choice of ambient convention. Prior undirected companion exact12032B and independent cold reviewed; same source program, not separate broad first claim.

## 1. Directed definitions
A dagoid D is a Markov equivalence class of DAGs, characterized by skeleton and unshielded colliders (source Theorem A.1, also d-clique vector uniqueness Theorem5.8). A subset A is ancestral for D if some representative has no arrow into A from V\A. The induced class D_A is well-defined among those representatives (Prop5.1); the remainder D_{V|A} is the class after replacing arrows wholly within A by a complete DAG on A (Def5.4, Lemma5.2), retaining arrows not wholly in A. Every independent induced/remainder pair on the full ancestry event determines exactly one class via ancestral insertion (Theorem5.3 and preceding paragraph). Source Def5.5 requires conditional independence of the two classes given A ancestral; Proposition5.4 is equivalent odds-ratio formula. Empty conditioning events impose nothing.

The d-clique vector (Def5.6 Eq5.2) is
t(D)=δ_∅+Σ_v[δ_{pa(v)∪{v}}−δ_{pa(v)}],
independent of representative by Theorem5.8. Its invertible Möbius transform is d-completeness c (Eq5.3), with c_∅=1. Source Theorem5.9 states the additive decomposition
t(D)=[t(D_A)]_0+t(D_{V|A})−δ_A,
where the induced statistic is extended by zeros to coordinates of V. This is exact by splitting the sum over v∈A and outside, noting a complete DAG on A telescopes to δ_A−δ_∅.

## 2. Concrete four-class support
Take V={0,1,2,3}, representatives
G0: 1→0←2, 3 isolated.
G1: 1→0←2, 0→3.
H0: 0→1, 2→1, 3→1.
H1: 0→1, 2→1, 3→1, 0→3.
Write same symbols for their dagoids. Distinct skeletons make four distinct classes. G0/G1/H0 each have a single representative: G0's collider forces both arrows; in G1 reversing 03 would create new unshielded collider(s) at0, so also forced. H0 has all three incoming arrows forced by unshielded colliders at1. In H1, 2 is not adjacent to either 0 or3, so colliders 0→1←2 and 3→1←2 force all three arrows into1; orientation of the edge03 may be reversed without changing skeleton or any unshielded collider. Both H1 orientations are DAGs, and these are precisely all representatives.

Let F={G0,G1,H0,H1}, with unnormalized weights (1,2,1,1). We show any positive weights on F yield structural Markov law.

For every proper A⊊V, three cases.
* If the ancestry event meets both a G and an H, then 0∈A would force1,2∈A (in either G), and 1∈A forces0,2,3∈A (in either H). Therefore neither0 nor1 lies in A, as otherwise A=V. Thus A⊆{2,3}, and since no support representative has edge23, the induced class is always the sparse class on A.
* If the ancestry event lies within {G0,G1}, either singleton event is deterministic or both occur. If both and 0,3∈A, ancestor closure in G1 would force1,2∈A, impossible for proper A. The sole differing edge03 is not wholly in A, so the induced classes coincide.
* If event lies within {H0,H1}, either singleton is deterministic or both occur. If 0,3 are not both in A, the induced classes coincide because the sole extra skeleton edge is not wholly inside A; arrows into1 fixed, and choice of 03 orientation has no effect on induced subgraph. If both lie in A, choose H1 representative 0→3 (either orientation works for ancestry since both in A); H0 and H1 agree on all arrows not wholly in A. Completing A replaces both sets of within-A edges by the same complete DAG, hence their remainders coincide.

At A=V the remainder is the complete class, deterministic. At A=∅ the induced class is deterministic. Thus every nonempty event has one deterministic factor; every positive law on F is structural Markov. Moreover each event's realized pairs constitute a Cartesian product; F is a structurally meta Markov subset (the directed analog of closure under insertion). No assumption that A must be ancestral in every member of a class was made: H1 explicitly uses existence of representative, and above implications only use arrows forced in all representatives.

## 3. Within-support exponential obstruction
For both G0→G1 and H0→H1 use displayed orientation of optional edge03. In each representative vertex3 changes parent set from ∅ to {0}; other parent sets unchanged. Exactly by Def5.6,
t(G1)−t(G0)=t(H1)−t(H0)=δ_{03}−δ_0−δ_3+δ_∅.
Hence t(G1)+t(H0)=t(G0)+t(H1). Every restricted d-clique exponential law p(D)∝exp(ω·t(D)) on F must satisfy
p(G1)p(H0)=p(G0)p(H1).
Actual weights yield 2/25 versus1/25. This violates the required within-support identity, not merely an outside-support positivity argument. All four probabilities strictly positive. Thus the literal directed §6.1 conjecture is false as well as undirected.

The statistic matrix has rank exactly3: invertible Möbius transform gives completeness matrix, whose constant, skeleton edge03 and skeleton edge12 coordinates are respectively (1,1,1,1), (0,1,0,1), (0,0,1,1); these independent columns and the parallelogram relation give rank3. The complete family of positive exponential laws on F is exactly the product-identity surface (dimension2); structural Markov family is all positive weights (dimension3).

## 4. Exact general directed support criterion
For any nonempty set F of dagoids, call it meta if for each ancestor set A the realized induced/remainder pairs form a Cartesian product. For meta F, define T_F row D=t(D) and R_F with swap rows e_D+e_E−e_{D_A⋉E_{V|A}}−e_{E_A⋉D_{V|A}} for each pair D,E with A ancestral. The following gives an exact if-and-only-if test, as for undirected companion:
* F can support a structural Markov law of exact support F iff it is meta (necessity from independence; sufficiency from uniform law on each rectangular fiber, whose pair parametrization is injective).
* On meta F, the log weights of positive structural Markov laws are precisely ker R_F, modulo constants. This follows by taking logarithms of all multiplicative 2×2 minors of positive Cartesian event arrays, or directly Proposition5.4. Every kernel vector normalizes by subtracting one constant.
* Restricted d-clique exponential laws are im T_F modulo constants; constant is in im T_F by Proposition5.5(i). Theorem5.9 implies R_F T_F=0 by cancellation of the additive induced/remainder statistics and δ_A. Therefore every structural Markov law on F is exponential iff rank R_F+rank T_F=|F|. Structural family dimension |F|−rank R_F−1, exponential dimension rank T_F−1.
This is an exact rational rank criterion for explicitly listed supports, not an efficient compact representation claim, and follows from source odds ratio plus additive-vector identity. No new general full-support graphical model theorem claimed.

## 5. Reproducible finite checker
Accompanying `Byrne-Dawid-Dagoid-FourClass-Exact-Checker-20261227.js` uses exact integer parent masks, enumerates all 3^6 skeleton/orientation configurations, rejects cycles, builds equivalence classes by exact d-clique vector (source Theorem5.8), then enumerates actual ancestral sets across all representatives. For each remainder, complete A in increasing-label acyclic order; checks invariance across representatives and exact Cartesian event sizes with at least one factor singleton. Checks within-support parallelogram identity, weights, rank witness. No numerical probabilities or random search. Expected 543 DAGs,185 classes, support multiplicities1,1,1,2; exact table A masks0..15 gives (event size, induced size, remainder size):
(4,1,4),(2,1,2),(2,1,2),(0,0,0),(4,1,4),(2,1,2),(2,1,2),(2,1,2),(3,1,3),(2,2,1),(1,1,1),(0,0,0),(3,1,3),(2,2,1),(1,1,1),(4,4,1).
This finite check supplements the above human proof; independent worker also reproduced this table and vector relation.

## Priority gate
Direct 1403.5689v4 full primary, Li direct Chinese journal PDF Example3.2, source author's Cambridge thesis §5.4–5.5 and journal statements consulted. Live exact source-ID public math repo search zero before freeze. Conventional exact searches for restricted-support dagoid structural Markov counterexample and rank criterion returned Byrne–Dawid and Li, not an exact four-class witness. Recent specialist/proof registry coverage incomplete. No first priority or accepted erratum claim; does not change source full-support Theorem5.10.