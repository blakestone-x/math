# Exact finite linear-programming characterization of all odd-branching tree domination, signed AND PSD

Major strengthening of exact odd-branching SDP and free-tree class-sum Gram theorem. Applies to sources of arbitrary maximum degree provided every branching degree is odd, and arbitrary connected tree targets. Full vector/matrix PSD optimization is unnecessary: a finite rational LP of Cauchy--Schwarz log inequalities decides the comparison exactly. Polynomial-time constructibility and solvability in input graph vertex counts via ordinary rational LP and tree isomorphism, as detailed below.

## Setup and algorithm

Given finite connected positive-edge source H and target J, first handle identity. If H has only degrees 1,2,odd>=3, exact rank-one degree rigidity implies any dominated J also has this degree class with equal normalized count of every odd branching degree; reject otherwise. Require E=e(H)>=m=e(J) by size gate. Require source positive in appropriate host restriction (explicit combinatorial criterion: signed paired vertex centroid; PSD additionally identical rooted halves across centroid edge). Nonpositive sources are strict-minimal in the respective domains. These are exact necessary gates, previously audited.

For the remaining pair, root both H,J at leaves and form the finite common list I of distinct proper rooted descendant types. For each type i of order w_i=|V(i)| define O_i as adding a new parent leaf to i. Define C_ij as adjoining a new root with children i,j, equivalently identifying the new parent leaves of O_i,O_j into a degree2 vertex. Define K_ij as joining the roots of i,j across one edge. All denote underlying UNROOTED tree isomorphism classes; identify all repeated classes in the dictionary. Add the constant index 0 (no edges). The candidate graphs H,J occur as O_i. Edge counts are e(O_i)=w_i, e(C_ij)=w_i+w_j, e(K_ij)=w_i+w_j−1.

Use one real LP variable x_T for every distinct free-tree class in this dictionary (K classes omitted from signed case unless coinciding). Set x_0=0. Impose
2 x_(O_i) <= x_(C_ii),
2 x_(C_ij) <= x_(C_ii)+x_(C_jj) for every distinct i,j.
For PSD host restriction ALSO impose
2 x_(K_ij) <= x_(K_ii)+x_(K_jj) for every distinct i,j.
All equalities of dictionary classes are implemented by sharing their variable. Let a=E/m.

Theorem. H dominates J in the chosen domain if and only if the above LP constraints imply x_H−a x_J>=0. Equivalently (since constraints homogeneous), ordinary rational LP feasibility of the additional inequality x_H−a x_J<=−1 is infeasible.

## 1. Sufficiency from actual kernel densities

For any signed symmetric U, actual rooted outputs z_i satisfy t(O_i,U)=<1,z_i>, t(C_ij,U)=<z_i,z_j>, and t(C_ii,U)=||z_i||²>=0. Thus squared absolute Cauchy--Schwarz gives all vertex inequalities on taking logs of nonzero absolute densities. For PSD operator restriction, additionally t(K_ij,U)=<F_i,U F_j> is a PSD pairing matrix, so squared absolute Cauchy--Schwarz gives the edge inequalities. The constant moment is1. Hence x_T=log |t(T,U)| for all nonzero dictionary densities is a feasible LP point. If the implication holds, |t(H,U)|>=|t(J,U)|^a, yielding actual cross-power comparison since source positive.

Possible zero densities cause no issue. For each fixed U, perturb U by epsilon times constant kernel1 with epsilon>0 tending to0. This preserves PSD when relevant. Each dictionary density is a polynomial in epsilon with leading coefficient1 at degree e(T) (constant separately1), so is nonzero for all sufficiently small positive epsilon outside finitely many roots. Take such sequence; continuity gives absolute comparison also for zero cases. QED sufficiency.

## 2. Necessity via strict exponent direction and free-tree class-sum Gram dual

Suppose comparison holds. By exact all-size two-tangent theorem, the +1 linear inequality t(H)−a t(J)+a−1>=0 is universal. Use the exact odd-branching FREE-TREE CLASS-SUM GRAM formulation [class-sum-Gram.md](class-sum-Gram.md): there exist PSD matrix A indexed by {0}∪I and optionally PSD M indexed I such that class sums of
A_00, entries 2A_0i on O_i, A_ii on C_ii, 2A_ij on C_ij,
and in PSD domain M_ii on K_ii, 2M_ij on K_ij,
agree exactly with coefficient vector of constant a−1, H coefficient +1, J coefficient −a (all other classes zero, merging isomorphic ones). This is necessary from local dual; importantly it implies the linear inequality at ANY numerical dictionary assignment y_T for which
G^V(y)_{00}=y_0, G^V_{0i}=y_(O_i), G^V_{ij}=y_(C_ij)
is PSD, and in PSD case also
G^E(y)_{ij}=y_(K_ij)
is PSD. Indeed L(y)=tr(A G^V(y))+tr(M G^E(y))>=0 by the exact class-sum equalities. No assumption such y arises from an actual kernel is needed.

We prove every feasible LP exponent x can be approximated, in the relevant strict inequality sense, by exponents whose corresponding positive y generate BOTH required PSD Gram matrices. Define a fixed strict direction s_T on each free class by
s_T=e(T)^2 if T is PSD-positive, and e(T)^2−1/2 otherwise;
s_0=0.
PSD-positive tree classification is complete ([../PSD-complete-fixed-order-cone-4454/positivity.md](../PSD-complete-fixed-order-cone-4454/positivity.md)). The definition is on underlying free classes, so respects all dictionary identifications.

For any vertex Gram diagonal C_ii (two identical rooted halves at the newly adjoined degree2 centroid), the tree is PSD-positive. For any edge Gram diagonal K_ii (two identical rooted halves across their centroid edge), also PSD-positive. For distinct i,j with different weights w_i,w_j,
average(s_Cii,s_Cjj)−s_Cij >= (w_i−w_j)^2>0,
and likewise average(s_Kii,s_Kjj)−s_Kij >= (w_i−w_j)^2>0 (subtracting one from all edge-count sums does not change this difference of squares). For equal weights w_i=w_j but distinct rooted types, C_ij has unique centroid at its new degree2 root with nonisomorphic branches, so NOT PSD-positive. Similarly K_ij has unique balanced centroid edge with nonisomorphic rooted halves, so NOT PSD-positive. Both strict gaps then exactly 1/2. For constant/leaf pair O_i,
average(s_0,s_Cii)−s_Oi >= (w_i)^2>0 by w_i>=1.
Thus s is strictly feasible in every off-diagonal CS inequality, simultaneously in BOTH domains.

Now if LP fails implication, choose feasible x with x_H−a x_J<0. Add tiny positive multiple of s preserving the negative gap, making every CS exponent inequality strict. Next shift every x_T by b e(T) with real b chosen so x_J=0. This preserves all exponent CS differences exactly: e(C_ij)=average(e(C_ii),e(C_jj)), ditto K, and e(O_i)=e(C_ii)/2. Constant exponent remains0. It also preserves objective difference x_H−a x_J because a=E/m. Hence still strict and now x_H<0, x_J=0.

Define positive numerical assignment y_T=t^(x_T), t→+infinity, so y_0=1. Diagonal entries of both required Gram matrices are positive. Normalize a matrix by its diagonal square roots; every off-diagonal entry equals
t^(x_off−(x_diag1+x_diag2)/2) -> 0
by strict constraints, and all diagonal entries are1. Fixed finite matrices therefore converge after normalization to identity and are SPD for all sufficiently large t (e.g. strict diagonal dominance). Thus class-sum PSD certificate implies linear tangent at these y. But y_J=1, y_H→0, so its left side y_H−a y_J+a−1=y_H−1<0 eventually, contradiction. Therefore the LP implication holds necessarily. QED.

## 3. Algorithmic complexity and scope

The initial gates are polynomial-time on explicit trees: ordinary/marked rooted tree isomorphism, edge and normalized degree counts (integer cross products), centroid and identical rooted branch/half checks. The common proper descendant type list has at most |V(H)|+|V(J)|−2 entries; enumerate and canonicalize rooted subtrees in polynomial time. The dictionary has O(|I|²) free trees, each with at most the sum of two input subtree orders plus one. Unrooted tree canonization polynomial (center rooting, sorted child codes). The LP has O(|I|²) variables and constraints, rational coefficients with polynomial bit length (a=E/m; all other coefficients 0,1,2). Consequently standard exact rational linear-programming feasibility decides the comparison in polynomial time in explicit input tree size. This is a complete tractability result for the whole odd-branching-degree source class, valid in both signed and PSD restrictions, with arbitrary target trees rejected by degree gate when outside class. It improves on the exact SDP and polynomial-quantifier certificates, and does not depend on arbitrary panel-tensor equivalence (hence applies to PSD panels even without such equivalence).

The LP criterion uses only Cauchy--Schwarz constraints for vertex and edge gluing; their completeness follows from the strict exponent direction plus the exact Gram certificate necessity. It does NOT claim every actual feasible Gram matrix is realized by a graph kernel; the proof needs only that any simultaneous numerical PSD Gram assignment obeys the class-sum linear certificate. Nor is it asserted for sources with even branching degrees >=4, where the quadratic local dual need not hold. Novelty provisional; independent cold reconstruction and targeted primary prior-art gate passed. External review remains outstanding.
