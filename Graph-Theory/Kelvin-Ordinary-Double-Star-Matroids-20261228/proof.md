# Ordinary double-star matroids: maximality, finite-host rank and a minimum-host percolation correction

**Status:** Internally independently audited research manuscript, 29 December 2026 UTC. Priority remains provisional. No external referee acceptance or formal Lean verification is asserted.

## Abstract

Let D(a,b) be the ordinary double star with adjacent centers of degrees a and b, where 2≤a≤b, and p=a+b vertices. We determine the maximum rank of a D(a,b)-matroid on E(K_n), and the corresponding weak saturation number, for every n≥p+1: both equal p−2+binom(a−2,2). The same formula holds at n=p when b=a+1. For a≥4 in these ranges, the uniform rank-(p−2) matroid is maximal under weak order but is not the unique maximal matroid. The proof constructs a higher-rank representable matroid by adjoining generic rows to a symmetric-product representation, and proves a matching rank bound via a clique seed whose vertices may overlap the double star. For a≤3 we give the complete minimum-host classification: either the uniform matroid is greatest, or a specific rank-(p−1) sparse paving matroid is greatest. We also give the exact self-percolation criterion for ordinary double stars, correcting specific minimum-host exceptions to Theorem 9 of Vasquez's arXiv:2609.01851v1. We distinguish these finite-host statements from earlier asymptotic weak-saturation formulas. The high-degree minimum-host cases with equal center degrees or degree difference at least two remain only partially determined.

## 1. Definitions and prior work

All graphs are finite and simple. A copy is a subgraph, not necessarily induced. The tree D(a,b), 2≤a≤b, has adjacent centers u,v of degrees b,a, respectively; their private leaf sets A,B have sizes b−1,a−1 and are disjoint. Put
p=a+b, k=p−1, r=p−2, and R=r+binom(a−2,2).
We assume n≥p throughout.

Following Jackson and Tanigawa [1], a D-matroid on E(K_n) is one in which every edge set of a copy of D is a circuit. Under weak order M≤N precisely when every independent set of M is independent in N. A greatest element dominates every element; a maximal element need not be greatest.

A seed F⊆E(K_n) weakly saturates K_n with respect to D if the remaining edges can be added one at a time, each addition completing a previously absent copy of D. The minimum seed size is wsat(n,D). In edge-bootstrap percolation an edge is infected whenever it completes a copy of D whose other edges are already infected. The order-independent infected closure equals the closure obtained by repeatedly adding all eligible edges. The term self-percolation here refers to starting with the edge set of one copy of D (and n−p isolated vertices). In every D-matroid, if a missing edge completes a copy whose other edges lie in a set's matroid closure, the edge lies in that closure. Thus a weakly saturating seed spans every D-matroid and its cardinality bounds the rank.

The double-star weak-saturation formula R for n≥2p is classical, given in Faudree, Gould and Jacobson [2, Theorem 20(4)], with an initially vertex-disjoint clique in its construction. The newer caterpillar results in Chen, Liu and Yang [3, Theorem 1.3 and Corollary 3.5] also give the eventual weak-saturation value. Our claims below are finite-host refinements, exact low-degree classifications, explicit nonuniqueness for ordinary adjacent-center double stars of high degree, and a precisely scoped correction of a recent self-percolation statement. We do not claim the first counterexample to the general tree-matroid uniqueness question; see Jackson and Tanigawa's later preprint [4] for star examples.

## 2. Main results

**Theorem 1 (self-percolation).** A copy of D(a,b) on n≥p vertices self-percolates if and only if one of the following holds:
- a=2;
- a=3 and n≥p+1;
- a=3, b=4 and n=p.

In the positive cases, at most three parallel infection steps after the initial configuration suffice.

**Theorem 2 (complete low-degree matroid classification).** Suppose a≤3.
- In precisely the self-percolating cases of Theorem 1, the rank-r uniform matroid U_r on E(K_n) is the greatest D-matroid and wsat(n,D)=r.
- In the remaining cases, namely a=3, n=p and b=3 or b≥5, the greatest D-matroid is the rank-k sparse paving matroid whose bases are all k-edge subsets except copies of D(a,b). Here wsat(n,D)=k.

**Theorem 3 (finite-host exact maximum rank and nonuniqueness).** Suppose n≥p+1, or n=p and b=a+1. Then the maximum D-matroid rank and wsat(n,D) both equal R. If a≥4, U_r is maximal but there exists a distinct maximal D-matroid of rank R>r. In particular there is no greatest D-matroid in these high-degree ranges.

**Proposition 4 (remaining minimum-host cases).** Suppose a≥4, n=p, and b=a or b≥a+2. Then U_r is not maximal, the rank-k sparse paving matroid of Theorem 2 is a D-matroid, and
R≤maximum D-matroid rank≤wsat(p,D)≤R+1.
We leave the exact maximum rank, weak saturation number, and uniqueness or nonuniqueness of maximal D-matroids in these cases unresolved. In particular the existence of a rank-k sparse paving matroid does not establish that it is maximal.

**Proposition 5 (explicit valuation gap).** Suppose a≥4 in the host-size ranges of Theorem 3. Let val_D be the proper-sequence valuation of Jackson–Tanigawa [1, equation (1)]. There exist two edge sets F,G for which
val_D(F∩G)+val_D(F∪G)−val_D(F)−val_D(G)≥a−3>0.
Thus val_D fails submodularity. This supplies the nonuniqueness/non-submodularity side of their Conjecture 1.3 in this family, not a counterexample to that equivalence.

## 3. Closure and percolation

Write F_uv for all edges incident to u or v. First suppose n≥p+1, and start a copy C with these centers. Every edge from u or v to an outside vertex is infected by replacing a private leaf with that outside vertex in C. In particular, fix an outside spare vertex w. To infect ux for x∈B, use the D-copy obtained by replacing vx with vw and then replacing one private u-leaf with x. The only not-yet-known edge of this copy is ux. Interchanging the roles of the two centers proves the corresponding statement for each vy with y∈A. Hence the infection closure of C contains F_uv, and in any D-matroid rank(F_uv)=r: it contains C, and all its edges lie in the rank-r closure of C. This requires no assumption of symmetry of the matroid.

At n=p there is no spare vertex. Nevertheless there are two useful alternatives.
- If a=2, let x be the sole leaf of v. Replace uv by ux, obtaining another D(a,b) copy with high center u and low center x. Thus ux infects and u becomes universal.
- If b=a+1, replacing uy by vy for y∈A exchanges the two center degrees and gives a copy of D(a,b); all edges from v to A infect. For x∈B and fixed y∈A, exchange the two leaves by deleting vx,uy and inserting ux,vy. Since vy is known, ux infects. Consequently F_uv is infected and has matroid rank r. This argument works for every a≥2 when b=a+1, including a=3,b=4.

If a=2 and u is universal, any absent edge xy has an infection witness with high center u, low center x, and sole low private leaf y. The b−1 high private leaves can be chosen outside u,x,y since n≥b+2. All edges except xy are already known.

If a=3 and F_uv is infected, any absent edge xy has both endpoints outside u,v. Choose high center u, low center x, low private leaves v,y, and b−1 high private leaves outside these four vertices. This is possible because n≥b+3. Again only xy needs to be infected.

These moves prove the positive self-percolation assertions. For n≥p+1, the first two steps infect F_uv and a third step suffices when a≤3. At n=p,a=2, the universal high center is obtained in one step and the rest in another; at a=3,b=4 the two steps for F_uv followed by one peripheral infection step suffice. These are upper bounds on parallel infection steps after the starting configuration, not necessarily exact stabilization times.

For the negative cases, first suppose a≥4. The graph F_uv is a proper closed supergraph of C: every missing edge joins two peripheral vertices, and after inserting that edge both of its endpoints have degree at most three. Every edge of D(a,b) has at least one endpoint of degree at least a≥4 in the copy, so the inserted edge cannot complete a copy. Monotonicity of infection now rules out self-percolation from C.

Finally suppose a=3,n=p,b=3 or b≥5. Every copy spans all vertices. If two distinct copies differed by only one edge replacement, no leaf could become a center, or vice versa, since the degree of each vertex changes by at most one. Center identities are therefore preserved. The center roles cannot interchange when b≥5, because their degrees differ by at least two; when b=3 the degrees agree. So every vertex retains its degree. But deleting one simple edge and adding a distinct simple edge cannot preserve all vertex degrees: the degree-change indicator of the deleted edge's endpoints would have to equal that of the added edge's endpoints. This is impossible. Therefore no first infection from C is possible. This proves Theorem 1.

The same no-one-edge-replacement argument applies for every a≥3 at n=p when b=a or b≥a+2.

## 4. Low-degree greatest matroids

In the self-percolating cases a full copy of D, of matroid rank r, spans all edges in every D-matroid. Thus every such matroid has rank r. The uniform matroid U_r is itself a D-matroid (every (r+1)-set is a circuit) and dominates all rank-r matroids on this ground set. The seed C minus any single edge first completes C and thereafter saturates, so wsat≤r. Conversely a spanning seed has at least r edges in U_r. This proves the first part of Theorem 2.

Now consider a=3,n=p,b=3 or b≥5. Distinct D edge sets intersect in at most k−2 by the degree argument. Define a proposed basis family to be all k-element subsets of E(K_n) that are not D-copies. It is nonempty because the full star on n vertices is not D. To verify basis exchange, fix bases P,Q and e∈P∖Q. If Q∖P has just one element f, then P−e+f=Q is allowed. Otherwise at least two choices f exist and their candidate bases share the (k−1)-set P−e. At most one can be a forbidden D-copy, so an allowed replacement exists. Also every (k−1)-set has at least two external extension choices and at most one forbidden extension. Thus every (k−1)-set is independent, and each forbidden k-set is a circuit. This proves that the basis family defines a rank-k sparse paving D-matroid.

To bound all other D-matroid ranks, start C plus the extra edge ux for fixed x∈B; this set has rank at most r+1=k. For every y∈A, use the double star obtained by exchanging private leaves x,y: remove vx,uy and insert ux,vy. Since ux is known, vy lies in closure. For each x'∈B repeat the same exchange with a fixed y∈A to obtain ux'. Now F_uv is contained in the closure, and the a=3 peripheral infection argument spans all edges. Thus every D-matroid has rank at most k. Every independent k-set in any D-matroid is not a D-copy, so it is an allowed basis of the sparse paving matroid; every smaller set is independent there. Hence the constructed matroid is greatest. The seed (C minus any edge) plus ux has size k and weakly saturates, while this rank-k witness gives the reverse bound. This proves Theorem 2.

The sparse paving construction and the argument filling F_uv from C+ux both apply unchanged for all a≥3,n=p,b=a or b≥a+2; in particular that construction dominates U_r strictly when a≥4. This proves the corresponding parts of Proposition 4.

## 5. A higher-rank representable matroid

Suppose a≥4 and put d=a−1≥3 and t=r−(2d−1)=b−a+1≥1. Let the base field be any field K and use the rational-function extension generated by algebraically independent indeterminates t_i (one for each vertex) and z_{ij,h} (one for each edge and each 1≤h≤t). Over this extension choose the linear form
l_i = X_1+t_i X_2+…+t_i^{d−1} X_d.
Every d distinct such forms are independent by the Vandermonde determinant. Use the coordinates of the homogeneous quadratic polynomial l_i l_j as the column of edge ij. Append the t additional coordinates z_{ij,1},…,z_{ij,t} to that edge column.

We record a generic-row fact. For any m-column submatrix of old rank s, appending t rows of independent indeterminates produces rank min(m,s+t). The upper bound is immediate. For the lower bound, select s independent old rows. A basis of their row span can be extended by coordinate unit rows to dimension min(m,s+t). Specializing the new rows to those coordinate rows witnesses a nonzero minor polynomial. The same rank formula consequently holds simultaneously for all column subsets over the rational-function extension. This argument is valid in all characteristics and does not assert that every fixed finite base field itself admits a suitable specialization.

Let V denote the d-dimensional space of degree-one forms. In a double star with centers u,v, columns incident to u span l_u V, and those incident to v span l_v V, because both centers have at least d distinct neighbors. The same holds after deleting any one edge of the double star: even when the central edge is removed, each center retains at least d neighbors. These subspaces have dimension d and intersect exactly in the line spanned by l_u l_v. Indeed l_u,l_v are independent degree-one polynomials, hence relatively prime, so a quadratic polynomial divisible by both is a scalar multiple of their product. It follows that the old rank of every full D-copy and of every singleton-deleted D-copy equals 2d−1.

After appending t rows the rank of the full copy equals (2d−1)+t=r, and every singleton deletion, of size exactly r, has rank r. Every proper subset is therefore independent and the full copy is a circuit. The represented matroid is a D-matroid.

The rank on all edge columns before the row lift is d(d+1)/2. To see this, select d basis vertex forms and one extra vertex form. All coefficients of the extra form in that basis are nonzero, since otherwise some d vertex forms would be dependent. Products between distinct basis forms give mixed monomials. Products of each basis form with the extra form give, modulo the mixed monomials, a nonzero multiple of that basis form's square. All quadratic monomials are therefore spanned. This proof avoids division by 2, so applies in characteristic two.

There are enough columns for the generic lift to attain all d(d+1)/2+t dimensions: n≥p≥2d+2 and t=b−a+1≤n−2d−1, hence binom(n,2)>d(d+1)/2+t. The resulting rank is
d(d+1)/2+t = r+(d−1)(d−2)/2 = R.
Thus all n≥p with a≥4 admit this rank-R representable D-matroid. It need not itself be maximal. The separate rank upper bound in the next section will identify it as maximum rank in the specified ranges.

## 6. Exact rank bound and weak saturation

Suppose n≥p+1, or n=p and b=a+1. Section 3 gives rank(F_uv)=r. Let J⊂V(K_n)∖{u,v} have a−2 vertices and adjoin the clique edges E(K_J) to F_uv. This increases rank by at most binom(a−2,2).

For a≥3, consider w∈J and x outside {u,v}∪J. The edge wx completes a double star with high center u, low center w, and low private leaves v, all vertices of J∖{w}, and x. The number of low private leaves is 1+(a−3)+1=a−1. Choose the b−1 high private leaves from the remaining vertices, possible since n≥p. Every other edge is either incident to u, or joins w to v or another vertex of J, and is already present. Hence each vertex of J becomes universal. If a=2, J is empty and this step is unnecessary.

There are now a universal vertices u,v and J. Any missing edge xy joins vertices outside this universal set. Use high center u, low center x, low private leaves y together with a−2 of the other universal vertices, and choose b−1 high private leaves disjoint from these centers and low leaves. Again n≥p suffices and the only missing edge is xy. Hence the union of F_uv and E(K_J) spans all edges in every D-matroid. The rank bound is R.

For weak saturation start instead with C minus one edge, together with E(K_J). This is a seed of exactly r+binom(a−2,2) edges, because every edge of C is incident to u or v, whereas neither center is in J. The clique may use already occupied leaf vertices, but its edges are disjoint from those of C. Complete C, then F_uv, then the universal-vertex construction just given. Therefore wsat≤R. For a≥4 the representable matroid of Section 5 has rank R; for a≤3 U_r has rank R=r. Every saturating seed spans these witnesses, so wsat≥R. This establishes the maximum-rank and weak-saturation equalities of Theorem 3.

At n=p with b=a or b≥a+2 and a≥4, use C plus ux (x∈B) to fill F_uv by the leaf-exchange construction in Section 4, then adjoin E(K_J). This gives the rank upper bound R+1. Likewise (C minus one edge) plus ux plus E(K_J) is an R+1 seed: the extra ux is distinct from the clique edges because u∉J. The rank-R tensor witness remains valid. This proves the inequalities of Proposition 4.

## 7. Maximality and valuation

Suppose n≥p+1 or n=p,b=a+1, and let M be a D-matroid dominating U_r. Each pair-star F_uv has rank r by Section 3. For distinct v,w, the intersection F_uv∩F_uw contains the entire star at u, of size n−1≥r; it therefore contains an independent r-set in M. Thus the two pair-stars have the same rank-r closure. All unordered pairs of vertices can be linked by a sequence of pairs sharing one vertex. The closures of all pair-stars are consequently equal. Their union is all E(K_n), so M has rank r. Since every r-set is independent in M, M=U_r. This proves maximality of U_r.

When a≥4, Section 5 provides a distinct D-matroid of rank R>r. In the finite weak-order poset it has a maximal extension; by Section 6 its rank is still R. Thus at least two distinct maximal elements exist, one of rank r and one of rank R. We do not assert that these are the only maximal elements, nor that the specific represented matroid is maximal under weak order. Theorem 3 follows.

For Proposition 5 recall that a proper sequence (D_1,…,D_s) of D-copies requires each copy after the first to contain an edge absent from the union of preceding copies. Define
val_D(F)=min_{proper sequences} (|F∪⋃_i D_i|−s).
By [1, Lemma 1.1], this bounds the rank of F in every D-matroid from above. The empty sequence is allowed.

The construction of F_uv from an initial copy C in Section 3 uses one new D-copy for each newly infected edge in F_uv. Choose these additions sequentially, discarding any already-known edges. This is a proper sequence of length 1+|F_uv|−k=|F_uv|−r with union F_uv. Therefore val_D(F_uv)≤r; equality follows from the uniform matroid. Set F=F_uv and G=F_uw for distinct u,v,w. Their intersection contains the u-star, so val_D(F∩G)≥r. Their union is precisely all edges incident to u,v,w. In the tensor representation of Section 5, the old span of this union consists of l_u V+l_v V+l_w V. The three center forms are independent since d≥3. After a linear change of variables its basis consists of quadratic monomials divisible by at least one of the first three variables. There are d(d+1)/2−(d−3)(d−2)/2=3d−3 such monomials; each center-star spans its product subspace using at least d independent neighboring forms. The union contains 3n−6 edges, enough for all 3d−3+t lifted dimensions (use n≥2d+2 and t≤n−2d−1). Hence val_D(F∪G)≥3d−3+t. Since r=2d−1+t,
val_D(F∩G)+val_D(F∪G)−val_D(F)−val_D(G)≥d−2=a−3>0,
as claimed.

## 8. Correction of Vasquez's self-percolation statement

In Vasquez [5, §2.1.5, Theorem 9, v1], S(s,t) means the graph obtained from K_{1,s} and K_{1,t} by joining their centers. Thus S(s,t)=D(s+1,t+1). The stated theorem excludes S(1,1) and S(1,2), and otherwise asserts that self-percolation to K_{s+t+2+q} occurs iff s≤2 and q>0. The q=0 proof states that no edge can be infected from the initial configuration. The center reassignment and role exchange in Section 3 give direct nonexcluded counterexamples:
- S(1,t) at q=0 for every t≥3: replacing the central edge with the edge to the old low center's sole leaf provides a new copy, then the universal high center finishes infection.
- S(2,3) at q=0: transferring one high-center private leaf to the low center exchanges their degrees, followed by the two-leaf exchange and peripheral-edge completion.

For high-degree minimum hosts b=a+1, the blanket no-first-infection step is also incorrect, although the final nonpercolation conclusion remains true by the closed pair-star argument. The positive extra-vertex cases and negative high-degree cases in the original theorem are retained. The complete corrected criterion, including the two excluded small cases, is Theorem 1. We give upper bounds of three parallel infection steps after the initial state; counting the starting configuration as a round may shift the displayed count by one.

This comparison concerns arXiv:2609.01851v1 as inspected on 29 December 2026, not any later revision. We make no claim about the author's intentions or external acceptance of this correction.

## 9. Verification record and scope

The proofs above are deductive. Internal independent audits and exact finite calculations served as error checks, not substitutes for the general arguments.

- The high-degree author checked every labeled D-copy and singleton deletion for (a,b,n)=(4,4,9),(4,5,10) in GF(1000003) with explicit appended rows: 30,240 copies and 236,880 deletions, zero discrepancies; represented global ranks 7 and 8 as predicted.
- A separate cold audit reconstructed the uniform maximality, central-edge deletion, generic row lift, global rank and valuation proof before reading the author argument. Independently checked old tensor ranks over GF(256), including characteristic two, for all copies of the same two cases and the first 2,000 copies at (5,5,11): 32,240 copies and 254,880 singleton deletions, zero discrepancies. This does not assert a generic-row specialization exists over GF(256).
- The low-degree author used exact BigInt edge masks for 26 parameter triples, including each a=2,b=2..8 and a=3,b=3..8 at n=p,p+1. Infection closures and (k−1)-subset collision tests all matched the classification. For minimum a=3 and b=3,4,5,6,7,8, distinct copy counts were 90,420,840,1512,2520,3960; only b=4 percolated from the original copy.
- Two independent low-degree/maximum-rank audits reconstructed the closure and sparse-paving proofs, checked the original Vasquez statement, and independently exercised eight and nine parameter triples, respectively, in separate closure checks. The second audit included high-degree minimum hosts with b=a+1 and unclassified equal/gap≥2 cases, and distinguished failure of a particular R-seed from a proof that every R-seed fails.

For reproducibility, the finite checks enumerate distinct vertex centers and disjoint private-leaf subsets, deduplicating edge masks for ordinary copies. An infection iteration replaces a mask F by F union all single missing bits of D masks; stop when unchanged. Collision tests compare all singleton-deleted D masks for equality across distinct copies. Tensor checks form monomial coefficients l_i[r]l_j[s]+l_i[s]l_j[r] for r<s and l_i[r]l_j[r] for r=s, then use exact field Gaussian elimination. Prime-field appended rows in the author's tests were generated in ascending edge order via the 32-bit recurrence s←1664525s+1013904223 mod 2^32, initial s=62341, then reduced mod 1000003. Characteristic-two audit used GF(256) polynomial arithmetic modulo x^8+x^4+x^3+x+1, verified nonzero inverses, and Vandermonde parameters 1,…,n as distinct field elements. These receipts report executed checks, not new independent referee acceptance.

**Limitations and next research.** High-degree minimal hosts with b=a or b≥a+2 remain unresolved within the one-unit interval R≤rank_max≤wsat≤R+1. It is open in this work whether the sparse paving example is maximal, whether maximal elements are unique, and which additional circuit structures arise at higher ranks. The generic field representation proves existence over a suitable extension of any characteristic, not over every prescribed finite field. No priority claim for the finite-host results or correction has been established by an exhaustive literature review. No formal machine-checked proof or external review is claimed.

## References

[1] B. Jackson and S.-i. Tanigawa, *Maximal matroids in weak order posets*, arXiv:2102.09901v2, 2021; journal J. Combin. Theory Ser. B 165 (2024), 20–46. https://arxiv.org/abs/2102.09901. See §1, Lemmas 1.1–1.2, Conjecture 1.3, §3.

[2] R. J. Faudree, R. J. Gould and M. S. Jacobson, *Weak saturation numbers for sparse graphs*, Discuss. Math. Graph Theory 33 (2013), 677–693, Theorem 20(4). https://www.math.emory.edu/~rg/P158Y13.pdf.

[3] W. Chen, X.-C. Liu and X. Yang, *A note on weak saturation number of trees*, arXiv:2502.15626v2, 1 April 2026, Theorem 1.3 and Corollary 3.5. https://arxiv.org/html/2502.15626v2.

[4] B. Jackson and S.-i. Tanigawa, *Symmetric tensor matroids, dual rigidity matroids, and the maximality conjecture*, arXiv:2503.14780v1, Theorem 2.12 and Appendix Theorem A.11. https://arxiv.org/html/2503.14780v1. Cited for prior star-family nonuniqueness/uniqueness examples; not asserting an original general tree counterexample.

[5] R. Vasquez, *Minimum weakly saturated graphs and bootstrap percolation in general host graphs*, arXiv:2609.01851v1, 1 September 2026, §2.1.5 Theorem 9. https://arxiv.org/html/2609.01851v1.


## Additional prior-art review
The later paper by Liwski and Mohammadi, [Minimal matroids in dependency posets, Example 6.5](https://arxiv.org/html/2502.00799v1), already refutes the unrestricted valuation conjecture; our explicit family is not a new general disproof. Symmetric tensor representations trace to earlier work credited in [4]. The general cyclic-copy weak saturation rank framework of [Terekhov and Zhukovskii](https://arxiv.org/html/2405.17857v2) includes our circuit-copy witness, so the same finite-host equality holds for that weaker condition: every weakly saturating seed spans, and our rank-R witness is cyclic on each copy. Prior claims are attributed; exact finite-host threshold, ordinary adjacent-center scope, and the correction to the stated public arXiv v1 are the precise contributions. A same-title 2025 dissertation is currently embargoed and was not consulted. No claim of comprehensive priority or external acceptance.

## Executable reproducibility sample
Run `node verify.mjs` (no dependencies). It enumerates ordinary copies exactly as BigInt edge masks in ten small parameter triples, confirms the predicted self-percolation status, and checks the finite-size saturation seeds. `verification.json` is the actual output of the same function in the JavaScript runtime; it does not certify arbitrary n or a field-specialization claim. The proofs supply the general statements.
