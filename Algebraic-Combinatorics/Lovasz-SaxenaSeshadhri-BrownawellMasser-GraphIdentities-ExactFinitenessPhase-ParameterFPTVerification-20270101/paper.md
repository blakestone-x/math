# Finiteness and parameterized verification of graph identities

## Abstract

In his 1990 survey (published 1994), Lovász asks whether there are finitely many graph identities with a fixed number of terms, after canceling common edge factors. The unrestricted formulation has a decomposability obstruction even for simple graph terms. We show that for the natural nondegenerate formulation, excluding vanishing proper subsums, the answer is affirmative, with fewer than \(6k^2\) nonisolated vertices for a real \(k\)-term identity. Over characteristic zero the conclusion remains true for arbitrary parallel-edge multiplicities: the total degree after common-factor cancellation is \(O(k^6)\). Over any field there are finitely many nondegenerate simple-graph identities for fixed \(k\), with \(O(k^2\log k)\) nonisolated vertices, but in positive characteristic the analogous multigraph assertion fails already with three terms. The proof transfers a classical depth-three arithmetic circuit rank theorem and a polynomial \(abc\)-type theorem to the graphic arrangement. It also yields deterministic fixed-parameter tractable identity verification in the number of terms, even with binary encoded parallel-edge multiplicities in characteristic zero. This is a parameterized result, not unrestricted deterministic polynomial-time identity testing.

## 1. Source and definitions

For a labeled loopless directed graph or multigraph \(G\), put
\[
p_G(x)=\prod_{(u,v)\in E(G)}(x_u-x_v).
\]
As in Lovász [L, Section 2, printed p. 5], only the overall sign of the orientation matters. Equivalently, an oriented term on an ordered vertex set is specified by a sign \(\varepsilon\in\{-1,1\}\) and nonnegative integral undirected pair multiplicities \(m_{uv}\), giving
\[
T=\varepsilon\prod_{u<v}(x_u-x_v)^{m_{uv}}.
\]
When all multiplicities are zero the original graph polynomial has sign \(+1\), but allowing a formal negative constant makes the algebraic class closed under common-factor cancellation. This harmless enlargement is used in statements and tests. Terms corresponding to simple graphs have \(m_{uv}\in\{0,1\}\). We exclude loops, which would have zero polynomials identically, so each term is nonzero over every field.

A \(k\)-term identity over a field \(F\) is
\[
T_1+\cdots+T_k=0\quad\text{in }F[x_1,\ldots,x_n].
\tag{1}
\]
Terms are indexed even if some coincide, so a subsum is determined by a subset of indices. As in the immediate discussion in [L], we remove common edges: algebraically divide by
\[
D=\prod_{u<v}(x_u-x_v)^{\min_j m_{j,uv}},
\]
which is a nonzero polynomial. The resulting identity is called *reduced*. It is called *nondegenerate* if no nonempty proper subset of its indexed terms sums to zero. This condition is invariant under the common-factor division. We disregard isolated vertices common to all terms and regard identities up to simultaneous vertex relabeling. Without disregarding common isolated vertices even the simplest identity would have infinitely many labeled versions.

The literal question in [L, p. 5] asks whether the number of graph identities with a fixed number of terms is finite, following the discussion of the two three-term identities after common-edge cancellation. It does not explicitly impose nondegeneracy. We treat both interpretations. The same paragraph also asks whether a graph identity can be verified in polynomial time; our algorithm below gives a parameterized strengthening of fixed-term polynomial-time verification, without claiming a full answer for unbounded \(k\).

**Theorem 1 (finite core).** Fix \(k\ge2\).
   
(a) Over any field of characteristic zero, a reduced nondegenerate \(k\)-term identity of signed graph-polynomial terms uses fewer than \(6k^2\) vertices incident to at least one edge. If multiplicities are arbitrary, its terms are homogeneous of a common degree \(d\) satisfying
\[
d\le \binom{k-1}{2}\binom{6k^2}{2}
\tag{2}
\]
for \(k\ge3\); for \(k=2\) reduction leaves only constants.

(b) Over an arbitrary field, if the terms correspond to simple graphs, a reduced nondegenerate \(k\)-term identity uses fewer than
\[
64k^2\log_2(8k)
\tag{3}
\]
vertices incident to at least one edge.

In either class, for fixed \(k\) there are only finitely many reduced nondegenerate identities of signed terms up to simultaneous vertex relabeling and deletion of common isolated vertices. Bounds (2)–(3) are not asserted optimal.

(c) If repeated parallel edges are allowed and the characteristic is positive, there are infinitely many reduced nondegenerate three-term identities. If decomposable identities (vanishing proper subsums) are allowed, there are infinitely many reduced six-term identities already with simple graph terms over every field.

**Theorem 2 (parameterized verification).** For signed simple graph-polynomial terms over characteristic zero or a specified prime characteristic, identity testing is deterministic fixed-parameter tractable when parameterized by the number \(k\) of terms. Over characteristic zero the same holds for signed multigraph terms even with their nonnegative multiplicities encoded in binary. The bit running time is at most
\[
f(k)\,L^{O(1)}
\]
for an explicit computable function \(f\) and input length \(L\), including the binary characteristic in positive characteristic. No expansion in a large input multiplicity is necessary before a bounded-core check. Arbitrary-field statements of this type with signed coefficients reduce to calculations in the prime subfield. No unrestricted polynomial-time algorithm in both \(k\) and \(L\) is claimed.

## 2. Exact prior theorems employed

We use two existing results, not new proofs of those results.

First, Saxena–Seshadhri [SS, Theorem 5, p. 5 of arXiv:1002.0145v2] give a rank bound for a depth-three circuit consisting of \(k\) products of \(d\) homogeneous linear forms, each optionally multiplied by a nonzero scalar. Repeated linear factors are allowed (their Definition 7 uses a list/multiset). The circuit is simple when no nonconstant common factor divides all multiplication terms, and minimal when no nonempty proper subsum vanishes. If the polynomial computed by such a circuit is zero, then the rank \(r\) of all its linear forms over the base field satisfies
\[
r<3k^2\quad(F=\mathbb R),\qquad
r<3k^2\log_2(2d)\quad(\text{any field},\,d\ge1).
\tag{4}
\]
We will ensure equal degrees and both hypotheses before applying it. The rank theorem is a strong prior result for general linear forms, not restricted to graph differences.

Second, the polynomial form of the Brownawell–Masser theorem, sharpened by Vaserstein–Wheland [VW, Theorem 2.2(b)] states that over a characteristic-zero field, if nonzero univariate polynomials \(y_0,\ldots,y_m\) obey
\[
y_1+\cdots+y_m=y_0,\quad \gcd(y_1,\ldots,y_m)=1,
\]
are not all constants, and no nonempty subsum on the left vanishes, then
\[
\deg y_0\le\binom m2\big(\nu(y_0\cdots y_m)-1\big),
\tag{5}
\]
where \(\nu\) counts distinct zeros over an algebraic closure. Here \(m\ge2\). The cited theorem explicitly requires no vanishing subsums, rather than the stronger hypothesis of linear independence of all proper subsets. Its authors credit the antecedent Brownawell–Masser [BM, Theorem B] with \(\nu\) in place of \(\nu-1\). This distinction in hypotheses matters for our application: a graph identity can be nondegenerate as a sum of its prescribed signed terms without those terms being linearly independent in the stronger matroid-circuit sense.

## 3. Graphic rank and vertex bounds

A nondegenerate identity of homogeneous terms has equal term degrees. To see this, collect terms by their total degree in (1). Every such homogeneous component is zero. If there are two or more different degrees, one of the nonempty components is a vanishing proper subsum, a contradiction. Removing a common factor subtracts the same degree from all terms. Degree zero is a finite constant-only case, handled separately.

For positive degree in a reduced identity, all linear factors are differences \(x_u-x_v\), and distinct unordered pairs give nonproportional forms over every field, including characteristic two. Indeed their sets of nonzero coefficients are different. Since linear factors are prime in the polynomial ring and none divides all terms, reduction is exactly simplicity for the circuit in (4). Nondegeneracy is exactly minimality in (4). The graph terms thus satisfy all conditions of the cited rank theorem.

Let \(J\) be the union of their nonisolated undirected support graphs: it has one edge for each unordered pair used at least once in any term, regardless of multiplicity. Set \(N=|V(J)|\), and let \(c\) be the number of its connected components. Over any field the span of the linear forms of these edges has dimension
\[
r=N-c.
\tag{6}
\]
In a connected component on \(a\) vertices, the span is contained in the coefficient vectors whose sum on that component is zero, an \((a-1)\)-dimensional space. Conversely the differences of a fixed root and every other vertex belong to this span by summing oriented differences along paths, and those \(a-1\) differences are linearly independent by inspecting the coefficient of each nonroot vertex. Adding disjoint components proves (6). Each component has at least two vertices, so \(c\le N/2\) and hence \(N\le2r\).

The coefficients of signed graph terms, and of their subsums, are integers. Over any characteristic-zero field, vanishing is equivalent to vanishing over \(\mathbb R\), by the injective maps from \(\mathbb Z\) into these fields. Thus both identity and nondegeneracy transfer to \(\mathbb R\). Its rank bound in (4), together with (6), yields \(N<6k^2\), including in the repeated-factor case. For \(k=2\), the two nonzero signed graph products must be scalar opposites (also valid in characteristic two when the signs coincide there). Unique factorization implies equal multiplicities, so the reduced terms are constants.

For simple graph terms over any field, the common degree obeys \(d\le\binom N2\). For \(d>0\) we have \(N\ge2\), and the second inequality in (4) yields
\[
N<6k^2\log_2(2d)\le12k^2\log_2 N.
\tag{7}
\]
For an explicit solution, set \(B_k=64k^2\log_2(8k)\), and \(L_k=\log_2(8k)\ge4\). Then
\[
\log_2 B_k=6+2\log_2 k+\log_2 L_k=2L_k+\log_2 L_k\le3L_k.
\]
Thus \(12k^2\log_2 B_k\le36k^2 L_k<B_k\). The function \(t/\log_2 t\) is strictly increasing for \(t>e\), so (7) forces \(N<B_k\). This proves (3).

## 4. Multiplicity bound by generic univariate specialization

Fix a reduced nondegenerate signed identity of \(k\ge3\) terms in characteristic zero, with common positive degree \(d\), \(N<6k^2\) nonisolated vertices, and \(s\) distinct unordered pairs occurring somewhere. Thus \(s\le\binom N2\). We may work over the rationals or reals because the signed coefficients are integral.

Choose rational numbers \(a_1,\ldots,a_N\) pairwise distinct. We specialize \(x_i=a_i t+b_i\), with rational \(b_i\) satisfying the following finite set of open polynomial conditions.

* Distinct edge forms have distinct roots in \(t\). For any two distinct unordered pairs \(u<v\), \(w<z\), equality of their roots would require
\[
(a_w-a_z)(b_u-b_v)-(a_u-a_v)(b_w-b_z)=0.
\]
This is a nonzero linear polynomial in the \(b_i\), since the two difference vectors have different supports and the coefficients \(a_w-a_z,a_u-a_v\) are nonzero. We avoid all such equations.

* Every nonempty proper subsum of the original identity is nonzero at \(x=b\). This avoids the zero set of a nonzero multivariate polynomial for each subset by nondegeneracy.

The product of all the finitely many nonzero condition polynomials is nonzero in the rational polynomial ring. Since \(\mathbb Q\) is infinite, it does not vanish at every rational vector \(b\). This proves existence of the required specialization. No algorithm for finding a short such vector is needed here; the specialization is used only to prove a combinatorial size bound.

Write \(f_j(t)=T_j(a_1t+b_1,\ldots,a_Nt+b_N)\). These are nonzero polynomials with degree \(d\) (each edge factor retains degree one), satisfying \(\sum_j f_j=0\). Every proper subsum is nonzero because it is nonzero at \(t=0\). Their common gcd is constant: each root corresponds to one unique unordered pair, and its minimum multiplicity among the terms is zero by reduction. There are exactly \(s\) distinct roots in their product.

Set \(y_0=-f_k\), \(y_j=f_j\) for \(1\le j<k\), and \(m=k-1\) in (5). The gcd condition there holds because any factor dividing all \(f_1,\ldots,f_{k-1}\) also divides \(f_k=-\sum_{j<k}f_j\). No nonempty subsum on the left can vanish, by nondegeneracy. Since \(d>0\) the polynomials are not all constants. The cited polynomial theorem now gives
\[
d\le\binom{k-1}2(s-1)\le\binom{k-1}2\binom{6k^2}2.
\]
In particular the bound is independent of the original multiplicities and of the original graph vertex count.

There are finitely many choices of \(N<6k^2\) up to relabeling. On a labeled set of this bounded size there are finitely many choices of the signs and exponent arrays with the above total-degree bound. This proves the required finiteness for multigraph terms in characteristic zero. For simple graph terms in arbitrary characteristic, (3) gives finiteness immediately because each multiplicity is zero or one. The statements count signed terms, not arbitrary scalar coefficients from an infinite field.

## 5. Sharp qualitative failures without the stated hypotheses

In characteristic \(p>0\), the triangle linear identity
\[
(x_1-x_2)+(x_2-x_3)+(x_3-x_1)=0
\]
has the Frobenius powers
\[
(x_1-x_2)^{p^j}+(x_2-x_3)^{p^j}+(x_3-x_1)^{p^j}=0 \qquad (j\ge0).
\tag{8}
\]
Each has exactly three signed graph terms, representing repeated parallel oriented edges. No linear factor occurs in all three terms, and no nonempty proper subsum vanishes: the one-term sums are nonzero and a two-term sum equals the negative of the third. They have distinct degrees as \(j\) varies, hence give infinitely many reduced nondegenerate multigraph identities. This proves the positive-characteristic failure in Theorem 1(c).

For the necessity of nondegeneracy, use two disjoint triples of vertices \(a,b,c\) and \(u,v,w\). Take a matching \(M_\ell\) of \(\ell\) edges on new vertices and another matching \(N_\ell\) of \(\ell\) edges on disjoint new vertices, all disjoint from both triples. Multiply the first triangle identity on \(a,b,c\) by \(p_{M_\ell}\), and the second triangle identity on \(u,v,w\) by \(p_{N_\ell}\), and add the six terms. Each is a simple graph polynomial, and each has degree \(\ell+1\). No common edge occurs in all six terms because the two three-term identities have disjoint support. All six terms have different edge sets. They involve \(4\ell+6\) nonisolated vertices, so they are distinct up to simultaneous relabeling as \(\ell\) varies. Each three-term group is a vanishing proper subsum, explaining exactly why the positive theorem cannot apply. This example also avoids the still simpler obstruction made by inserting canceling opposite pairs.

Consequently the literal finiteness question with all graph identities admitted has negative answer, whereas the nondegenerate or irreducible version is affirmative with common-factor reduction in characteristic zero. Allowing multigraphs does not change that affirmative answer in characteristic zero, but does create the sharp positive-characteristic obstruction.

## 6. Fixed-parameter tractable verification

Represent each signed term as a finite sparse list of unordered vertex pairs and their multiplicities, together with its sign; for simple graphs multiplicities are one. A list may omit zero multiplicities. The algorithm is deterministic and uses only exact integer or modular arithmetic, as applicable.

Let \(k\) be the total number of terms, with no promise that the given sum is zero or nondegenerate.

For every nonempty subset \(I\) of indices, with \(r=|I|\), perform the following finite test.

1. Divide its terms by their common factor by taking the coordinatewise minimum multiplicity on all pairs and subtracting it. The support of a reduced term is thus known directly from the input. For binary multiplicities these are ordinary binary integer operations, polynomial in input length; the potentially large powers need not be computed. Discard common isolated vertices and renumber the remaining vertices.

2. If the reduced terms have different homogeneous degrees, do not mark this subset; it could not be a nondegenerate vanishing sum. If \(r=1\), do not mark it. If all the reduced terms are constants, add their signs and mark exactly if their signed sum is zero in the relevant prime field. Handle \(r=2\) by comparing exponent arrays and signs (or by the same constant test if common-factor reduction leaves only constants), as justified by unique factorization.

3. For \(r\ge3\) and positive degree, in characteristic zero discard the subset if the reduced active vertex count is at least \(6r^2\) or the common degree exceeds the right side of (2) with \(r\) substituted for \(k\). For simple graphs in arbitrary characteristic discard the subset if the active vertex count is at least \(64r^2\log_2(8r)\); in implementation one may use the integer upper bound \(64r^2\lceil\log_2(8r)\rceil\). These discards exclude no nondegenerate vanishing sum by Theorem 1. A discarded subset is not asserted nonzero: it might be decomposable.

4. For all remaining bounded cores explicitly expand each reduced polynomial into monomials and add them; mark the subset precisely if its reduced sum is zero. Its original sum is zero if and only if its reduced sum is zero, since the canceled common factor was nonzero. This is exact polynomial arithmetic. Crucially, the nonisolated vertex count and degrees now depend only on \(r\le k\), so no large binary exponent is expanded outside this bounded region.

Every marked subset has zero sum, and every nondegenerate zero subset is marked. The full input sum is zero if and only if its indices can be partitioned into marked subsets. The sufficient direction is immediate by adding their zero sums. Conversely a zero sum of nonzero indexed terms has an inclusion-minimal nonempty zero subsum. Remove it and repeat on the remaining indices, which also sum to zero, until all indices are exhausted. Each selected subset is nondegenerate and marked. This argument does not require testing decomposable identities directly in a large unbounded core.

The partition-existence check is an ordinary subset dynamic program: \(\mathrm{OK}(\varnothing)=1\), and for nonempty \(I\), set \(\mathrm{OK}(I)=1\) exactly if some marked \(J\subseteq I\) containing the least index of \(I\) has \(\mathrm{OK}(I\setminus J)=1\). Processing in order of subset size makes the recurrence well defined. A direct implementation uses at most \(3^k\) subset iterations.

For the bit complexity, normalizing sparse supports and subtracting common multiplicities are polynomial-time in the bit length of the original encoding per subset. Degrees are computed by summing the binary multiplicities and comparing against the parameter-only bound before expansion. For the cores that survive there are at most \(N_k=O(k^2\log k)\) variables and \(D_k=O(k^6)\) degree, using either theorem as appropriate and taking the larger degree bound. Sequential multiplication by the individual boundedly many edge differences, with a dictionary of monomial coefficient arrays, is exact and involves at most \((D_k+1)^{N_k}\) monomials at any stage. Each coefficient of an integer expansion has absolute value at most \(2^{D_k}\), by expanding each linear factor into its two summands; adding at most \(k\) terms gives bit length \(O(D_k+\log(k+1))\). For prime characteristic \(p\) one may either reduce these integers modulo \(p\) or work throughout modulo \(p\), with arithmetic cost polynomial in \(\log p\). In characteristic zero the coefficient integers need no modular test. All costs are bounded by a computable function of \(k\) times a fixed polynomial in the original input bit length. In particular this holds with binary encoded exponents of arbitrary size in characteristic zero. The algorithm requires no expansion of the original degree when it exceeds the theorem's bounded-core threshold.

This proves Theorem 2. The distinction from the classic general depth-three circuit identity algorithms is that the finite-core reduction uses the special graphic rank relation (6), and, for binary-encoded multiplicity, the independent univariate polynomial degree bound. The result does not imply a polynomial-time deterministic test when the number of terms is unrestricted. The general Lovász verification question in this latter interpretation is left open here.

## References

[L] L. Lovász, *Stable sets and polynomials*, Discrete Mathematics 124 (1994), 137–153. Actual author's June 1990 manuscript, Section 2, printed p. 5: https://lovasz.web.elte.hu//morepapers/malta#page=5 . The graph identities question is stated following Corollary 2.5, Figure 1, the observation about canceling common edges in three-term identities, and just before the question of verification complexity.

[SS] N. Saxena and C. Seshadhri, *From Sylvester–Gallai configurations to rank bounds: Improved black-box identity test for depth-3 circuits*, arXiv:1002.0145v2, https://arxiv.org/pdf/1002.0145#page=5 . Actual Theorem 5 gives precisely the two rank bounds used in (4), and Definition 7 permits repeated factors and gives the simple/minimal definitions. No priority claim is made for their general rank theorem, its associated polynomial identity algorithms, or the earlier real rank-bound work they credit.

[BM] W. D. Brownawell and D. W. Masser, *Vanishing sums in function fields*, Mathematical Proceedings of the Cambridge Philosophical Society 100 (1986), 427–434, https://doi.org/10.1017/S0305004100066184 . Theorem B is the no-vanishing-subsums antecedent to [VW, Theorem 2.2(b)].

[VW] L. N. Vaserstein and E. R. Wheland, *Vanishing Polynomial Sums*, Communications in Algebra 31 (2003), 751–772, https://doi.org/10.1081/AGB-120017341 . Actual author-uploaded full text https://www.researchgate.net/publication/243045965_Vanishing_Polynomial_Sums , Theorem 2.2(b), gives (5) including the no-vanishing-subsums hypothesis, and explicitly credits [BM, Theorem B] for the first proof of the slightly weaker version. This is our direct polynomial-degree input.

**Audit status.** Actual primary source [L] and [SS] and actual [VW] full text opened directly, with stated hypotheses checked. Current targeted searches on the exact graph identity finiteness question, depth-three rank, and graph-calculus verification retrieved the historical question and general circuit/diophantine antecedents, but no matching graphic finite core or parameterized verification theorem. Independent root, discovery and prior cold audits all HARD on the exact 22,959-byte mathematical draft. Fresh own recursive tree eb5c316 and live 18:57 UTC raw WRS 14,045/AIRR 5,252 records found no exact matching theorem (only unrelated S-unit and matroid intersection entries). Current exact targeted search retrieved the historical question and general structural antecedents only; scope GREEN, not a claim of absolute priority.
