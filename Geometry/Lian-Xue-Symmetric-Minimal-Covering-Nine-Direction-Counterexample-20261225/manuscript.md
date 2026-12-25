# A symmetric three-dimensional lattice covering body with no common Kuhn basis

**Internally reviewed mathematical proof, 25 December 2026.** Two independent cold audits (Predual2 and director) passed, including an independently reconstructed exact JavaScript integer checker and separate replay of the standard-library Python checker. This is not an externally peer-reviewed result or a formal theorem-prover proof. This is an exact counterexample to Conjectures 1.4, 6.1 and 6.3 of the original version (arXiv:2606.14584v1) of Lian–Xue's *Minimal Covering Bodies and a Minkowski-Type Criterion for Lattice Coverings*. The current v3 (13 September 2026) has replaced the universal claim with classification Problem 1.4; our result proves that the latter has a negative subclass, not a complete classification. The explicit body is centrally symmetric, convex, and covers by \(\mathbb Z^3\), yet contains no complete set of six translated Kuhn tetrahedra for any lattice basis. A separate general lemma proves it contains a centrally symmetric inclusion-minimal covering body in the ordinary, unrestricted sense. This gives the v1 Conjecture 1.4 counterexample without asserting the displayed polytope itself is minimal. The exact covering and no-basis finite certificates below use only integer arithmetic. Direct WRS catalog screens of both exact source identifiers 2606.14584 and 2609.23210 and the phrases `symmetric lattice covering no Kuhn`, `nine directions lattice covering`, and `Lian Xue symmetric minimal covering body counterexample` found zero matching papers. Conventional indexed checks found the adjacent original and later octahedral work credited here; no matching disproof found. Historical priority is provisional.

## 1. Main theorem and exact body

For a full-rank lattice basis \(B=(b_1,b_2,b_3)\), its Kuhn family is the six tetrahedra
\[
 \Delta_\sigma(B)=\operatorname{conv}
 \{0,b_{\sigma(1)},b_{\sigma(1)}+b_{\sigma(2)},b_1+b_2+b_3\},
 \qquad \sigma\in S_3.
\]
Theorem. In dimension three there exists an origin-symmetric compact convex covering body \(K\) for \(L=\mathbb Z^3\) such that for every lattice basis \(B\), at least one of these six tetrahedra has no translate in \(K\). Moreover
\[
 |(K-K)\cap\mathbb Z^3|=19.
\]
There is an origin-symmetric inclusion-minimal (among all compact convex covering bodies) subbody \(K_0\subset K\), which inherits the impossibility of a Kuhn representation.

Let \(T_i\) be the following four-point sets in the given lexicographic order, \(c_i\) the listed integer vectors, and \(q_i\) the signs.

| \(i\) | \(T_i\) | \(c_i\) | \(q_i\) |
|---|---|---|---:|
|1| \((0,0,0),(0,0,1),(0,1,-1),(1,0,0)\) | \((8,5,-1)\) | \(1\) |
|2| \((0,0,0),(0,1,-2),(0,1,-1),(1,0,-1)\) | \((5,10,-20)\) | \(-1\) |
|3| \((0,0,0),(0,1,-1),(0,1,0),(1,0,0)\) | \((5,11,-5)\) | \(1\) |
|4| \((0,0,0),(0,1,-1),(0,1,0),(1,1,-1)\) | \((5,14,-7)\) | \(-1\) |
|5| \((0,0,0),(0,1,-1),(1,0,-1),(1,1,-1)\) | \((10,9,-14)\) | \(1\) |

Set \(D=20\) and
\[
 V=\bigcup_{i=1}^5\{\pm(Dv-c_i):v\in T_i\},\qquad K=D^{-1}\operatorname{conv}V .
\]
In particular \(V\) has 40 distinct integer generator points, and \(K=-K\). Every \(T_i\) is a nondegenerate unimodular tetrahedron, so \(K\) is a compact convex body with nonempty interior. The \(T_i\) all lie in translates of \(K\) by construction. We show actual covering by a direct exact periodic chain certificate, and absence of a Kuhn family by two exact Farkas certificates.

## 2. A finite periodic chain certifies lattice coverage

We recall the classical degree argument underlying periodic oriented covering constructions. Xue's later arXiv:2611.40050v2 (6 December 2026), Theorem 1.1, already proves the general necessary-and-sufficient co-covering oriented-chain criterion in arbitrary dimension using common-point subdivision and nonzero degree. The necessary direction and earlier framework were developed in Lian–Xue arXiv:2609.23210v2 Proposition 3.2 and their Kuhn sufficient-covering proof. Here we supply an explicit new rational body and concrete image-chain certificate, with all image cells verified to lie in actual covering translates. No general chain criterion or converse is claimed as new.

### Lemma 2.1 (periodic volume test)

Let \(A\subset\mathbb R^3\) be a closed \(L\)-periodic set, with \(L\) a full-rank lattice. Suppose there exists a finite oriented real affine tetrahedron chain, considered modulo common translations by \(L\), whose actual tetrahedra lie in \(A\), whose oriented boundary cancels, and whose total signed volume is nonzero. Then \(A=\mathbb R^3\).

Proof. Project the chain to the flat torus \(\mathbb R^3/L\); oriented affine integration on it is well defined and its boundary vanishes by cancellation. Its volume pairing with the torus constant volume form is its signed volume, nonzero by hypothesis. Suppose \(A\) misses a point. Working directly with oriented affine simplices, without a choice of singular-chain parametrizations, the smooth volume form can be replaced by a smooth top form of the same total integral supported in the open missed set, because their difference, of integral zero, is exact on the flat torus. Exact forms integrate to zero on a closed chain by Stokes; but the latter top form integrates to zero on this chain since its support is disjoint from the chain, a contradiction. Exactness follows directly from Fourier expansion in lattice coordinates: every nonconstant Fourier mode of a top form has a periodic primitive found by dividing by a nonzero frequency component, and smoothness permits summing the rapidly decaying Fourier coefficients. Degenerate tetrahedra cause no issue in the pullback-integral version of Stokes. This proves the test. \(\square\)

For clarity we verify an actual periodic image chain, rather than relying solely on the existence of a closed co-covering nerve chain and invoking an abstract nerve theorem.

### Lemma 2.2 (construction and exact coverage of K)

Orient a finite ordered point set by its given vertex order; use lexicographic order as canonical orientation after common lattice translation (translation preserves lexicographic order). Let \(\iota\) mean origin reflection, including the orientation induced by reflecting the ordered vertices. Define the formal periodic lattice chain
\[
 z=\sum_{i=1}^5 q_i\big([T_i]-\iota[T_i]\big).
\]
For four vertices, reflection reverses lexicographic order by six inversions, even sign; thus the reflected coefficient is just \(-q_i\) in restored canonical orientation. The exact finite checker verifies that all triangular face coefficients cancel and the signed determinant sum is \(-6\). These two checks alone do not yet assert that the tetrahedra of lattice centers lie inside the proposed covering union. They are instead used to construct the following image chain.

For every nonempty face class \(F\) arising from the ten tetrahedra of \(z\), choose one scaled common-intersection point \(a(F)\) of the translates \(D K+Dv\), \(v\in F\), with the translation rule \(a(F+\ell)=a(F)+D\ell\). Such choices exist: for a face of \(T_i\) use \(c_i\); for a face of \(-T_i\) use \(-c_i\); the common point minus \(Dv\) is a generator of \(DK\) because \(K=-K\). To choose deterministically among several containing tetrahedron classes, use their first occurrence in the stated list interleaving each original with its reflected class. A face class is normalized by subtracting its lexicographically least vertex, and its representative chosen point is normalized by subtracting the corresponding \(D\)-multiple. This precisely specifies a consistent choice across shared faces and common translations; finite face sets have no nonzero translational stabilizers.

For each oriented lattice tetrahedron \(t=(v_0,v_1,v_2,v_3)\) in \(z\), and each permutation \(\pi\) of the four vertices, take the affine tetrahedron whose ordered vertices are
\[
 a(\{v_{\pi(0)}\}),\ 
 a(\{v_{\pi(0)},v_{\pi(1)}\}),\
 a(\{v_{\pi(0)},v_{\pi(1)},v_{\pi(2)}\}),\
 a(t).
\]
Multiply its coefficient by the sign of \(\pi\). This is the image of the usual oriented barycentric subdivision, with barycenter of a face sent to the chosen common point. All four vertices belong to \(D K+Dv_{\pi(0)}\), since the nested faces all contain \(v_{\pi(0)}\). Therefore the entire affine tetrahedron belongs to that translate by convexity. The checker verifies the stronger statement that *each* of those four vertices minus \(D v_{\pi(0)}\) belongs to the integer generating set \(V\), not merely to its convex hull.

Now sum the \(10\cdot24=240\) image tetrahedra with signs; canonicalize each oriented simplex modulo translations by \(D\mathbb Z^3\), not arbitrary integer translations. The image has 64 nonzero oriented translation classes (one may be degenerate with distinct vertices); repeated-vertex terms are zero. The exact integer certificate verifies that all image-chain oriented boundary triangle coefficients cancel and that the signed determinant sum is
\[
 -6D^3=-48000.
\]
Thus its signed volume is \(-D^3\), nonzero. Every image tetrahedron lies in \(D K+D\mathbb Z^3\), which is closed (local finiteness of translates of the compact body). Lemma 2.1 now gives full coverage. Dividing by \(D\) proves \(K+\mathbb Z^3=\mathbb R^3\).

This certificate is a finite verification of actual geometric inclusion and degree, not a grid-based approximation, not a claim that these tetrahedra form a disjoint tiling, and not a dynamical or numerical heuristic. \(\square\)

## 3. Exact short-direction and Kuhn exclusion certificate

For the centrally symmetric polytope \(K\), every edge vector of any translate of a lattice tetrahedron contained in \(K\) must belong to \(K-K=2K\). Compute the nonzero antipodal directions of \((K-K)\cap L\) by selecting the lexicographically smaller of each \(v,-v\). The exact list is
\[
 S=\{(-1,-1,1),(-1,0,0),(-1,0,1),(-1,1,-1),(-1,1,0),
       (0,-1,0),(0,-1,1),(0,-1,2),(0,0,-1)\}.
\]
Here is an exhaustive arithmetic verification. For every three distinct noncollinear generator points \(u,v,w\in V\), form the integer normal \((v-u)\times(w-u)\). If the three points give a supporting plane (every generator lies on the same side), orient the normal \(n\) toward the exterior and write the inequality \(n\cdot y\le h\); divide by the positive gcd of its integer coefficients. The checker obtains 40 distinct valid supporting inequalities on \(20K\). Only validity of the inequalities is needed, not a separate assertion that they are an irredundant complete facet description. Bounds from the coordinate maxima of \(V\) restrict all possible integer nonzero points of \(2K\) to a finite box (coordinates of absolute value at most \(1,1,2\)). Testing the 40 valid inequalities at \(10v\) gives at most the displayed nine antipodal pairs. Conversely every displayed pair occurs as an edge difference of some one of \(T_1,\ldots,T_5\); these tetrahedra have containing translates in \(K\). Thus every listed pair is actually in \(2K\), and the list is exact.

If \(K\) contains translates of all six Kuhn tetrahedra for some basis \(B\), each of the three basis directions must belong to \(\pm S\). Enumerate every unordered three-element subset of this 18-element signed set, retain exactly those of determinant \(\pm1\), and form all six ordered-step Kuhn tetrahedra. Test that every edge of each belongs to \(\pm S\), and normalize all tetrahedral vertex sets by common lattice translation. This is an exhaustive finite necessary screen (sorting the basis loses no family because all orderings are included). There are exactly **three** distinct six-tetrahedron families surviving the screen. Every one contains at least one of the following two normalized tetrahedron shapes:
\[
 U_1=\{(0,0,0),(0,0,1),(1,-1,1),(1,0,0)\},\quad
 U_2=\{(0,0,0),(0,0,1),(0,1,0),(1,0,0)\}.
\]
The checker verifies these assertions by integer enumeration, without a numerical LP solver.

Neither \(U_1\) nor \(U_2\) has any containing translate in \(K\). To prove this, if \(U+t\subset K\), every valid inequality \(n\cdot y\le h\) on \(DK\) gives
\[
 n\cdot(Dt)\le h-D\max_{v\in U}n\cdot v .
\]
For \(U_1\), take four valid supporting rows from the integer hull test above and their positive integer weights:

| row \((n,h)\) | weight | right side |
|---|---:|---:|
| \((-341,-185,-215,4155)\) | 49379 | 4155 |
| \((2,11,10,139)\) | 2021605 | -61 |
| \((13,20,-5,380)\) | 721833 | 120 |
| \((41,-331,-72,3925)\) | 83200 | -2075 |

The weighted sum of the three translation coefficients is the zero vector, while the weighted sum of the right sides is \(-4168200\). Thus the four inequalities imply \(0\le-4168200\), impossible. For \(U_2\) the analogous certificate is:

| row \((n,h)\) | weight | right side |
|---|---:|---:|
| \((-179,-335,-305,3645)\) | 163 | 3645 |
| \((-17,155,40,1805)\) | 396 | -1295 |
| \((0,-1,5,110)\) | 6775 | 10 |
| \((1,0,0,15)\) | 35909 | -5 |

Here the translation vector coefficient again cancels, while the weighted right side is \(-30480\). All eight supporting rows are independently verified against every integer generator, and all weights, maxima and sums are exact. These are explicit Farkas infeasibility certificates, valid over the real numbers for arbitrary translations.

Every candidate family thus has a tetrahedral member which cannot be translated into \(K\). This completes the no-Kuhn proof. Importantly it excludes all bases of \(\mathbb Z^3\) and all real translations, not just a bounded basis search chosen heuristically.

## 4. Symmetric ordinary-minimal subbody lemma

The explicit displayed \(K\) need not itself be inclusion-minimal. The following general observation resolves the distinction between minimal under symmetric subbodies and minimal among all convex subbodies.

Lemma. In every dimension \(d\ge2\), every origin-symmetric convex compact body covering by a full-rank lattice \(L\) contains an origin-symmetric body that is inclusion-minimal among all convex compact covering bodies for \(L\).

Proof. Within origin-symmetric compact convex covering subbodies of the given body, a decreasing chain has an origin-symmetric compact convex covering intersection. Indeed for each fixed \(x\), only finitely many points in \(x+L\) belong to the ambient compact body. The subsets of these representing points in the decreasing chain are nonempty, nested finite sets, whose intersection is nonempty. The intersection covers every \(x\). It has nonempty interior, because a convex compact set of lower dimension has measure zero and its countably many lattice translates could not cover space. The usual Zorn argument (cf. Codenotti–Freyer–Krivokuća arXiv:2606.14442, Proposition 2.1 for ordinary minimal bodies) therefore supplies a minimal origin-symmetric subbody \(P\) in the symmetric class.

Suppose \(P\) contains a proper compact convex covering subbody \(Q\). There is an exposed point \(v\) of \(P\) outside \(Q\): by Straszewicz and the convex-hull representation by extreme points, a compact convex body is the closed convex hull of its exposed points. Let the nonzero linear functional \(f\) expose \(v\) uniquely, with \(f(v)=h>0\). Symmetry gives \(-v\) the unique minimizer, \(f(-v)=-h\). Since \(v\notin Q\) and \(Q\) is compact, \(\max_Q f<h\). For all sufficiently small \(\eta>0\), deleting the open cap \(C_+=\{x\in P:f(x)>h-\eta\}\) leaves a body covering by \(L\) because it contains \(Q\). By symmetry deleting \(C_-=-C_+\) individually also preserves coverage.

We claim that a sufficiently small *simultaneous* deletion preserves it as well. The caps shrink to \(v\) and \(-v\) respectively (compactness and uniqueness of the maximizer/minimizer). Hence by discreteness of \(L\), choose \(\eta\) small enough that the only possible lattice difference between a point \(p\in C_+\) and a point \(r\in C_-\) is \(2v\), and no such difference is possible if \(2v\notin L\). If \(2v\in L\) and \(p-r=2v\), the linear functional difference \(f(p)-f(r)=2h\) forces \(p=v\) and \(r=-v\).

In that exceptional case the coset \(v+L\) has a representative \(w\in P\) other than \(v\) and \(-v\). To see this take a nonzero vector \(u\) with \(f(u)=0\) (dimension at least two), and sequence \(v+u/n\). These points belong neither to \(P\) nor to \(P+2v\): they are on the two relevant supporting hyperplanes but not equal to their singleton contact points. Since \(P\) covers, for each point choose a covering translate different from these two. Only finitely many translates can contain a point in this bounded sequence. Pass to a subsequence with a fixed different translate \(P+\ell\); closure gives \(v-\ell=w\in P\) with \(\ell\ne0,2v\). Therefore \(w\ne v,-v\). Shrink the caps further to retain this third representative.

If simultaneous cap deletion left any point uncovered, all its representatives in \(P\) would lie in the union of the two caps. As each cap deletion by itself covers, there must be one representative in each cap. The difference condition just proved restricts that possibility to the exceptional coset \(v+L\); but its third representative \(w\) was retained. Contradiction. Thus
\[
 P\cap\{x: -h+\eta\le f(x)\le h-\eta\}
\]
is a proper compact convex origin-symmetric covering subbody, contradicting minimality in the symmetric class. This proves minimality among all convex covering subbodies, as required. The argument makes no polytopality assumption on \(P\). \(\square\)

Apply the lemma to the explicit \(K\), giving \(K_0\). Existence of a full containing Kuhn family is hereditary upward under inclusion. Since \(K\) lacks one, so does \(K_0\). In particular \(K_0\) cannot be the convex hull of six translated Kuhn simplices for any unimodular basis. This proves the theorem.

The separately internally reviewed eight-direction sufficient theorem (both independent audits passed) implies the minimal symmetric counterexample \(K_0\) also has exactly nine antipodal short directions: any symmetric covering subbody has at least seven by lattice parity and at most nine by containment, while seven or eight force a Kuhn family. Thus the explicit cardinality-19 example makes the bound 17 sharp for both general and minimal symmetric covering bodies. The present counterexample proof does not depend on the companion theorem; the sharpness conclusion combines both independently reviewed proofs.

## 5. Original source, versioning, and priority

Lian–Xue arXiv:2606.14584v1 (June 2026), Conjecture 1.4, asserts a Kuhn representation up to unimodular transformation for every origin-symmetric ordinary-minimal \(\mathbb Z^3\)-covering body. Our \(K_0\) is such a body with no containing Kuhn family and answers that statement negatively. Their Conjecture 6.1 asserts a common-basis six-Kuhn necessary-and-sufficient covering criterion in the symmetric 3D setting, and Conjecture 6.3 asserts its equivalent finite intersection criterion for arbitrary dilation of the symmetric body. The displayed \(K\), with scale \(\lambda=1\), covers but has no common Kuhn basis, directly refuting both necessary directions. The sufficient direction remains true and is not challenged.

In their latest v3 (13 September 2026), the universal statement has been weakened to Problem 1.4, asking for a characterization of those centrally symmetric minimal covering bodies which admit such a representation. Our example proves this class is genuinely proper. We do not claim a complete characterization, nor do we assert that a currently stated universal conjecture survives unchanged in v3.

The later Lian–Xue arXiv:2609.23210v2 (the octahedral covering paper) develops co-covering periodic chains (Proposition 3.2), central reflection cancellation (Proposition 6.2 and §7), and the six-Kuhn consequence in the near-optimal octahedral regime. Their topological and chain mechanisms are acknowledged. Xue arXiv:2611.40050v2 Theorem 1.1, which gives the full general oriented-chain rank criterion, is also expressly credited; the explicit no-Kuhn body and sharp short-direction obstruction are the claims here. The present explicit symmetric general-polytope counterexample uses nine antipodal directions; it does not contradict the octahedral density result or an assertion about parallelohedra, and is a separate answer to the earlier proposed general classification. Codenotti–Freyer–Krivokuća arXiv:2606.14442 already give Zorn existence for ordinary-minimal covering subbodies (Proposition 2.1); the original Lian–Xue v3 Lemma 3.2 also uses exposed caps locally; our simultaneous opposite-cap argument is the additional step to ensure symmetric minimization is ordinary-minimal as required by the v1 conjecture.

References:
- Y. Lian, F. Xue, *Minimal Covering Bodies and a Minkowski-Type Criterion for Lattice Coverings*, https://arxiv.org/abs/2606.14584v1 and https://arxiv.org/abs/2606.14584v3.
- Y. Lian, F. Xue, *The lattice covering density of the regular octahedron*, https://arxiv.org/abs/2609.23210v2.
- F. Xue, *A criterion for lattice coverings and the lattice covering density of a tetrahedron*, arXiv:2611.40050v2, Theorem 1.1. https://arxiv.org/abs/2611.40050v2
- G. Codenotti, A. Freyer, K. Krivokuća, *Minimal covering bodies and Brunn-Minkowski type inequalities for the covering radius*, https://arxiv.org/abs/2606.14442.
- Straszewicz's exposed-point theorem, standard in convex geometry (e.g. Schneider, *Convex Bodies: The Brunn–Minkowski Theory*, second expanded edition, Theorem 1.4.7, cited by the original Lian–Xue paper).

The exact mathematical source before this release-status update is SHA256 3509c5d249aed579d718d2eaa50d352a86643d782c35f2ce3a2901bedb896381. The accompanying receipts `audit-predual2.md` and `audit-director.md` document the independent cold reviews. Publication priority searches are necessarily provisional. No Lean formalization or external peer acceptance is asserted.

## 6. Reproduction

The accompanying standard-library Python checker is `verify-symmetric-nine-directions.py` (6572 bytes, SHA256 `c1710bf670c60294333a6a6ef41a8742e6da7c2667aa77613a7e0cf57b9dbc27`). It uses only itertools, collections and gcd; all computations are integer-exact, including oriented periodic image-chain cancellation, signed volume, inclusion of every image vertex in a generator-translated body, supporting rows, exhaustive lattice direction/basis/family enumeration, and the two Farkas certificates. Run:

    python3 verify-symmetric-nine-directions.py

Observed output:

    PASS actual covering certificate: 240 small cells, 64 nonzero image classes, closed periodic chain. Signed volume = -1.
    PASS 19 total lattice points in K-K, 3 possible Kuhn families, all excluded by exact Farkas certificates.

No floating-point optimizer or hull solver is required for this proof certificate. The manuscript explains why the integer checks imply the complete real-geometric coverage and infeasibility statements.
