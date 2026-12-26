# Exact directed precision support of every inverse M Hadamard power t>1, including zeros and reducible matrices

Mathematical manuscript with corrected prior attribution, 26 December 2026. Two independent internal cold mathematical and source audits passed. This strengthens the separate symmetric block-clique theorem to every (not necessarily symmetric, irreducible, or strictly positive) real inverse nonsingular M matrix. No first-priority claim. Important: the eventual support characterization is already a consequence of Johnson–Smith 2007, located after preparing the symmetric proof; the distinct contribution is exact support for EVERY t>1 and directed edge persistence, using the derivative identity.

## Source and exact prior

Dellacherie, Martinez and San Martin, Hadamard functions of inverse M matrices, SIAM JMAA31 (2009) 289–315, DOI10.1137/060651082, https://arxiv.org/pdf/math/0601688 the discussion immediately preceding Theorem 2.3 asks for the relationship between the substochastic P in U^{-1}=I−P and Q(t) in (U^{∘t})^{-1}=I−Q(t). The known Chen theorem (LAA422 (2007) 477–481, DOI10.1016/j.laa.2006.11.005) permits all t>=1 for every inverse M. DMS additionally preserve potential/sub-Markov normalization. Our statement determines every off-diagonal support indicator of Q(t) in terms of P, including directed reducible kernels, exactly for all t>1. It does not determine numerical entries or diagonal holding/loss probabilities.

Crucial prior correction: Johnson–Smith, Path Product Matrices and Eventually Inverse M-matrices, SIAM JMAA29(2),370–376 (2007), DOI10.1137/050636048, author-uploaded complete primary text https://www.researchgate.net/publication/220656522_Path_Product_Matrices_and_Eventually_Inverse_Mmatrices . Their Theorem 1 proves every inverse M is purely strict path product (SPP); Lemma 1 proves any path product equality forces its cofactor to vanish under every positive Hadamard power. Theorem 4 proof on p375 considers each pair, and if all path-product inequalities for that pair are strict, its Eq(7), pp374–375, makes the cofactor strictly negative for all sufficiently large powers (the positive bracket tends to one). Thus for U inverse M, exact **eventual** support already follows from that paper, including the symmetric block-clique completion via the ordinary single-vertex separation identity. We explicitly attribute the eventual form and the determinant technique to them. The distinction below is immediate exact support at every t>1 and all-edge persistence, not an eventual theorem. Their normalized SPP diagonal scaling preserves all path-equality tests and inverse sign.

DMS2012 DOI10.1137/11082275X full text still unverified; ResearchGate publisher preview at https://www.researchgate.net/publication/265505710_Hadamard_Functions_that_Preserve_Inverse_M-Matrices exposes only first page. Their later monograph likewise not inspected in full. Other prior gates as in symmetric companion. Exact repo source IDs originally zero before this program; subsequent same-program symmetric component may already be public and is a dependency, not a separate independent source solve.

## Statement

Let U>=0 be an inverse nonsingular M matrix of order n, K(t)=(U^{∘t})^{-1} for t>=1. Let the directed precision graph G(t) have arrow i→j (i!=j) exactly when K_ij(t)<0. Then:

1. Every original arrow at t0>=1 persists for all later t>=t0.
2. For every t>1,
K_ij(t)<0 iff U_ij>0 and U_ij U_kk > U_ik U_kj for every k≠i,j.
Otherwise K_ij(t)=0.
3. Equivalently, G(t) has arrow i→j iff in the original directed graph G(1) there is a path from i to j and no single third vertex separates i from j in the directed sense (deleting that vertex destroys all i→j paths).
This includes direct arrows and does not require symmetric reachability. For n=2, the universal condition over k is empty, and direct inversion verifies the statement. For symmetric U, criterion 3 is precisely clique completion of all original biconnected blocks by the usual block decomposition/Menger theorem; this is the previous symmetric companion.

## Elementary support and Schur facts

A nonsingular M matrix K is sI−P with P>=0, s>rho(P), and its inverse is the nonnegative Neumann series. For i!=j its inverse entry is positive iff i reaches j in the directed graph of strictly negative off-diagonal K entries. In particular support of U^{∘t} is independent of t>0. A principal restriction of U is inverse M by the Schur complement of K, since principal K blocks are nonsingular M. The Schur complement of U at scalar U_kk equals (K_{V\{k}})^{-1}, again nonnegative, with its ij entry positive iff there is an i→j path avoiding k. Thus
U_ij−U_ik U_kj/U_kk>=0,
strict iff such a path exists. All U_kk positive. Diagonal U powers preserve both strict and equality path-product conditions. This proves 2↔3 and also forces absence of the arrow under every inverse-M power whenever the inequality is equality: K(t) restricted to vertices other than k is the inverse of that Schur complement, so zero entry in its inverse implies no direct arrow. If U_ij=0, no arrow can exist by reachability.

## Differential identity, no symmetry required

For t>=1 use the known power theorem. Set A=U^{∘t}, K=A^{-1}. The derivative identity is
K'=−t^{-1} K(A∘log A)K,
where the scalar function x log x is defined as zero at x=0. It follows entrywise because A'_{kl}=A_kl log U_kl=(1/t) A_kl log A_kl for U_kl>0; zero entries are identically zero, and then differentiate the inverse.

Fix i!=j with K_ij=0 and A_ij>0. Put p_k=−K_ik/K_ii for k!=i, q_l=−K_lj/K_jj for l!=j (and p_i=q_j=0). Thus p_j=q_i=0. From KA=AK=I,
A_ij=sum_k p_k A_kj=sum_l q_l A_il=sum_{kl}p_k q_l A_kl.
The secondary identities A_kj=sum_l q_l A_kl on support p, and A_il=sum_k p_k A_kl on support q, are valid since p_j=q_i=0. Consequently
w_kl=p_k q_l A_kl/A_ij
is a probability distribution with marginals w_k=p_k A_kj/A_ij, w_l=q_l A_il/A_ij. It may have zeros: sums with wkl=0 contribute zero, and if wkl>0 both marginals and all needed A entries are positive. The expansion of the matrix product, dividing by K_ii K_jj A_ij, is
log A_ij − sum_k w_k log A_kj − sum_l w_l log A_il + sum_kl w_kl log A_kl
with zero products interpreted as zero. For wkl>0, log(wkl/(w_k w_l))=log A_ij−log A_kj−log A_il+log A_kl, so the expansion is the mutual information I(w), nonnegative. Thus at such a missing edge
K'_ij=−(K_ii K_jj A_ij/t) I(w)<=0.
This identity holds when evaluating the vector field at any nonsingular M matrix K with missing ij and positive inverse entry A_ij; an assumed power family is not needed for its algebra. The argument uses row i and column j independently, so no symmetry assumption.

## No finite edge extinction, including changing zero patterns

Suppose K_ij(t0)<0 for some t0>=1. Then A_ij(t0)>0 by the path Neumann criterion, so A_ij(t)>0 for every t>=1. If the edge first vanishes at a finite t*>t0, define K^0(t) by replacing only entry ij by zero near t*. It remains Z and close to K(t*), and is still nonsingular M: take x=K(t*)^{-1}1>0, then K^0(t)x>0 by continuity and the standard Z characterization. Its inverse is nonnegative.

Crucial zero-pattern point: at t*, even though ij absent, A_ij(t*)>0, so G(t*) has a directed path i→j consisting of edges other than ij. By continuity the finitely many strict edges of this path remain strict in a neighborhood. Therefore removing ij from G(t) in that neighborhood does not change any reachability relation: every use of the removed edge in a path can be replaced by that alternate path, yielding a directed walk and hence reachability. By the Neumann criterion K^0(t)^{-1} and K(t)^{-1} have exactly the same nonnegative support. This argument works for reducible matrices and does not assume dense positivity.

Define vector field F(K,t)=−K[(K^{-1})∘log(K^{-1})]K/t with the zero-log convention. On pairs K(t),K^0(t) near t*, this field is uniformly locally Lipschitz in K. For precision, choose for each entry of the inverse a smooth scalar function equal to x log x in a positive neighborhood of the corresponding positive entry of A(t*), or identically zero in a neighborhood of zero if that entry is zero. Both inverse matrices agree on zero pattern and positive entries stay uniformly away from zero by continuity. Evaluating the corresponding smooth extension on each equals the original field exactly. Matrix inversion is smooth near nonsingular K(t*), and t stays bounded away from zero; uniform local Lipschitz follows. No derivative at x=0 is asserted for the original scalar x log x.

At K^0(t), the derivative identity algebra for the field applies since its ij inverse entry is positive; hence F_ij(K^0(t),t)<=0. Therefore
K'_ij(t)=F_ij(K(t),t)<=C |K_ij(t)|
for t sufficiently close to t*, since K and K^0 differ only by that entry. On the left of t*, m(t)=−K_ij(t)>0, m'(t)>=−Cm(t). Grönwall implies m cannot reach zero at t*. This contradiction proves edge persistence.

## All t>1 from eventual strictness and analyticity

For each pair satisfying criterion 2, the source Johnson–Smith Theorem 4 proof Eq(7) gives negative cofactor for all sufficiently large t after normalizing U by positive diagonal left/right factors; restore signs by diagonal multiplication, so K_ij(t)<0 eventually. In case n=2 direct inversion suffices. This eventual strictness is prior, not our claim.

The scalar function t↦K_ij(t) is real analytic on (1,infty): each U_t entry either a fixed zero or exponential in t, and denominator det U_t never vanishes there by Chen. If K_ij(t1)=0 at any t1>1, persistence implies K_ij(t)=0 for every 1<t<t1 (a negative earlier value cannot vanish); inverse M ensures there are no positive earlier values. By the identity theorem for real analytic functions on a connected interval, K_ij is identically zero on (1,infty). This contradicts the known eventual strictness. Thus exactly every t>1 has K_ij(t)<0 for criterion 2. All other entries vanish by the Schur/reachability observations. This completes the proof for general U.

## Attribution correction for already prepared symmetric work

Suggested public correction: "Johnson and Smith (SIAM JMAA 29 (2007), 370–376), Lemma 1 and the proof of Theorem 4, already imply the eventual precision-support pattern from path-product equalities. For symmetric inverse M matrices this translates to eventual clique completion of the original biconnected blocks. The specific contribution here is the exact equality for *every* real exponent t>1, not merely sufficiently large t, via a mutual-information derivative and non-extinction of existing edges." The new directed extension uses that same non-extinction plus analytic continuation and their exact eventual result. The graph-class critical exponent theorem (all graphs, small blocks only) is a distinct separate statement, but the n<=3 SPP iff inverse M is already Johnson–Smith prior and can also replace the elementary 3x3 proof; no new claim for the 3x3 result alone. The finite Taylor criterion for all subunit powers explicitly uses a determinant expansion also classical in Johnson–Smith eventual proof, with the opposite limit t down to zero and finite Vandermonde control; no claim of a new determinant technique.

Independent reviewers should check endpoint 1 vs >1, reducible zeros, p/q zero-mass entropy algebra and smooth fixed-support extension. Source priority beyond identified exact 2007 eventual overlap remains provisional.
