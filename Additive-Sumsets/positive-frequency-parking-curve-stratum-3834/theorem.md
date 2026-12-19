# A positive-frequency parking-function stratum of projective monomial curves

19 December 2026 UTC. Independently cold audited. Fix \(k\ge5\) and set \(m=k-2\). At degree \(b\), sample uniformly from primitive mark sets
\[
 \{0,p_1,\ldots,p_m,b\},\qquad
 0<p_1<\cdots<p_m<b,\qquad \gcd(p_1,\ldots,p_m,b)=1.
\]
The associated curve in \(\mathbb P^{m+1}\) is parametrized by the degree-\(b\) monomials \(U^{b-j}V^j\) for the marked exponents \(j\). There is a positive lower limiting proportion, as \(b\to\infty\) along **all** integer degrees, for which the homogeneous coordinate ring is arithmetically Cohen–Macaulay with ordinary Betti numbers
\[
 \beta_i=i!\left\{\begin{matrix}m+1\\ i+1\end{matrix}\right\},
 \qquad 0\le i\le m;
\]
braces denote the Stirling number of the second kind. In particular there are \(2^m-1\) minimal defining equations and the Cohen–Macaulay type is \(m!\). Even the subclass with pairwise distinct degrees of its \(m!\) socle monomials after the endpoint reduction has positive lower limiting proportion. For five marks this gives Betti vector \((1,7,12,6)\), and a positive-frequency nonlevel subclass. A level ring here means one whose endpoint Artinian reduction has its socle in a single degree.

These are lower-frequency statements for an explicitly described open family, not exact densities for the Betti strata or a classification of all Cohen–Macaulay curves. They also hold in the uniform fixed-cardinality interval-sampling model.

## 1. A lattice chart and the endpoint reduction

Write \(p=(p_1,\ldots,p_m)\) and \(\Gamma=\{z\in\mathbb Z^m:p\cdot z=0\bmod b\}\). Suppose \(\Gamma\) admits an integer column basis \(A\) with positive diagonal, strictly negative off-diagonal entries, strictly positive row sums, and every column strictly positive under both costs
\[
 \ell(z)=p\cdot z,\qquad u(z)=(b\boldsymbol1-p)\cdot z.
\]
For each nonempty \(S\subset[m]\) put \(v_S=A\boldsymbol1_S\). The strict signs and row sums give \((v_S)_i>0\) on \(S\), and \((v_S)_i<0\) off \(S\). A vector \(y\) of nonnegative interior exponents is stable when no \(y-v_S\) is nonnegative. Reducing by \(v_S\) preserves the residue and strictly lowers both costs, so terminates. If two distinct stable points differ by \(Az\), orient them so \(M=\max_i z_i>0\), and put \(S=\{i:z_i=M\}\). For \(i\in S\), strict off-diagonal signs and \(z_j\le M-1\) off \(S\) give
\[
 (Az)_i\ge (A\boldsymbol1_S)_i+(M-1)\sum_j A_{ij}\ge (v_S)_i.
\]
Thus the point obtained by adding \(Az\) to the other stable point admits the \(S\) reduction, a contradiction. Each residue does have nonnegative representatives: the interior marks generate the finite residue group, and any additive monoid in that group is a subgroup. So each residue has exactly one stable point, minimizing both costs.

Let \(Z_0,Z_b\) be the endpoint variables and \(X_i\) the \(m\) interior variables. Since \(v_S\in\Gamma\), both \(\ell(v_S)/b,u(v_S)/b\) are positive integers. The binomial for the reduction is
\[
 X^{v_S^+}-X^{v_S^-}Z_0^{u(v_S)/b}Z_b^{\ell(v_S)/b},
\]
where \(v^+,v^-\) denote the nonnegative positive and negative parts. These binomials generate the toric ideal: all monomials of the same semigroup bidegree reduce to a unique common normal monomial, with interior exponent determined by the residue and endpoint powers then determined by the bidegree. More explicitly, the normal monomials \(X^y\) for stable \(y\) give a free basis over the endpoint polynomial ring \(\mathbb F[Z_0,Z_b]\). Distinct such interior exponents have distinct residues, and two endpoint-power choices for the same interior exponent have distinct bidegrees, so normalized monomials are linearly independent in the monomial parametrization. This proves regularity of the two linear endpoint variables as a sequence and gives the Cohen–Macaulay property (the free module has finite rank \(b\) over a two-variable polynomial ring).

After setting the endpoints to zero, the Artinian quotient is \(\mathbb F[X_1,\ldots,X_m]/J\), where \(J=(X^{v_S^+}:\varnothing\ne S\subset[m])\). These threshold monomials are pairwise incomparable under divisibility: nonnested sets have nonnested supports, and for \(S\subsetneq T\) every coordinate on \(S\) has strictly lower threshold in \(T\) while \(T\) itself has extra coordinates. This is exactly the parking-function ideal of a saturated directed graph: the multiplicity of the edge \(i\to j\) for distinct nonroot vertices is \(-A_{ij}\), and from \(i\) to the root it is \(\sum_j A_{ij}\). The outdegree from \(i\in S\) to the complement of \(S\) is \((v_S)_i\); choose positive edges out of the root if including those in the definition.

## 2. The known chain resolution and its use here

The monomial ideals just identified are the strictly monotone ideals treated by [Postnikov–Shapiro, Corollaries 6.4, 6.8, 6.9 and Example 7.1](https://math.mit.edu/~apost/papers/monomial_journal.pdf). For clarity, their chain resolution in this case has a short direct verification. Its vertices are the nonempty subsets of \([m]\), faces the inclusion chains, and face labels least common multiples of vertex labels. In a fixed multidegree the allowed subsets are those with label dividing that monomial. They are closed under unions: each coordinate's threshold can only decrease on enlarging an allowed set that contains it. If nonempty, the allowed poset therefore has a greatest element, so its order complex is a cone. The associated labeled simplicial complex is a resolution because the augmented chain complex in every nonzero allowed multidegree is exact (and the augmentation is zero when no vertex is allowed). It is minimal: in a chain, deleting a vertex changes the label on a coordinate first introduced at that vertex. All earlier vertices have exponent zero there, and all later ones have smaller exponent by strict negativity; if there is no later vertex, the exponent instead becomes zero.

For the quotient, the basis in homological degree \(i\ge1\) consists of chains of \(i\) nonempty subsets. Each such chain gives an ordered partition of \([m+1]\) into \(i+1\) nonempty blocks, with the extra element \(m+1\) in the last block (the complement of the last subset, plus \(m+1\)). Their number is \(i!\left\{\begin{smallmatrix}m+1\\i+1\end{smallmatrix}\right\}\). The degree shifts are the ordinary degrees of the chain labels. These ranks and shifts are also those of the original coordinate ring over \(\mathbb F[Z_0,X_1,\ldots,X_m,Z_b]\): a minimal free resolution remains exact after tensoring by the quotient of the polynomial ring by the two endpoint variables, since higher Tor vanishes by the Koszul complex of the endpoint sequence, which is regular on the coordinate ring. The resulting resolution remains minimal since homogeneous differential entries originally have positive degree. This asserts equality of Betti ranks and shifts, not that the original differential is literally the monomial differential.

## 3. Socle degrees and nonlevel curves

The socle monomials are the maximal stable vectors. Any stable vector can be bounded componentwise by one of the following vectors indexed by a removal permutation \(\pi\) of the sites. At each step on the remaining set \(S\), stability gives some \(i\in S\) with \(y_i<(v_S)_i\). Remove it and assign that coordinate the maximum value \((v_S)_i-1\). Conversely each permutation vector is stable: for a test set \(T\), take its earliest removed site; the remaining set at that step contains \(T\), so its threshold there is no greater than the one for \(T\). Two distinct permutation vectors are incomparable. At the first differing removal, each order removes one of the two competing sites earlier than the other order does, and earlier removal gives a strictly smaller exponent at that site. Thus all \(m!\) are maximal. Their degrees are
\[
 d_\pi=\operatorname{tr}A-m+\sum_{i\text{ before }j\text{ in }\pi} A_{ij}.
\]
Their maximum is the regularity of the coordinate ring, since quotienting by the two linear regular elements preserves regularity and the quotient is Artinian. The top Betti shifts are \(d_\pi+m\), also seen by using the successive suffixes of a removal permutation as a chain. Swapping adjacent \(i,j\) changes the degree by \(A_{ij}-A_{ji}\) up to sign. Therefore all socle degrees coincide if and only if the off-diagonal part of \(A\) is symmetric. Each equality between distinct permutation degrees lies on a proper linear hyperplane in the matrix entries.

## 4. Positive frequency at each large degree

Set \(w=p/b\). The normalized congruence lattices \(L=b^{-1/m}\Gamma\) jointly equidistribute with \(w\) in Haar probability on unimodular lattices and uniform measure on the torus, under primitive sampling at every integer \(b\to\infty\). Apply [El-Baz–Huang–Lee, Theorem 1.1](https://arxiv.org/abs/1811.04019) in internal dimension \(m\ge3\), an effective form of [Einsiedler–Mozes–Shah–Shapira](https://arxiv.org/abs/1305.2678). Explicitly the affine-lattice projection to its first \(m\) coordinates is \(b^{1/m}\mathbb Z^m+b^{1/m-1}\mathbb Zp\) (view \(p\) as a vector in that coordinate space), whose dual is \(b^{-1/m}\Gamma\). The projection forgetting the affine part pushes the normalized measure to unimodular Haar measure; dualizing preserves it. This is the projection of [3830](../four-mark-cohen-macaulay-density-3830/theorem.md) in the higher-dimensional version of the equidistribution theorem. Condition on the strict ordered weight simplex, which has positive measure and null boundary.

The basis conditions in Section 1 are strict and open in determinant-one matrices and weights (use \(w\) and \(\boldsymbol1-w\) in place of \(p\) and \(b\boldsymbol1-p\)). They define an open set of lattice-weight pairs: the basis-to-lattice quotient map is open. They are nonempty, including with all \(d_\pi\) different: choose strictly negative off-diagonal entries in a small open box, avoid the finitely many nontrivial permutation-degree equality hyperplanes, choose all diagonal entries sufficiently large to make the row sums and both weighted column costs positive near a fixed ordered weight vector, and rescale by the positive determinant to make it one. Scaling preserves the signs and the unequal degrees (the common \(-m\) cancels). Thus the set contains a patch of positive limiting probability. Weak convergence gives a positive lower limiting probability for it. Its sampled scaled bases are exactly scalar multiples of integer bases of \(\Gamma\), so the deterministic arguments apply. No continuity of generator counts outside the patch is needed. For uniform interval sampling, each normalized primitive tuple of span \(b\) has the same number of lifts (independent of its interior marks); bounded primitive spans have vanishing probability. The lower-frequency estimate therefore passes to the interval model, just as in 3830.

## Exact five-mark examples

* For \(\{0,93,134,141,190\}\), take diagonal \((5,6,7)\) and all off-diagonal entries \(-1\). The determinant is 190; the two vectors of normalized column costs are \((1,3,4)\) and \((2,1,1)\). There are 190 stable representatives. The six socle vectors are \((2,4,6),(2,5,5),(3,3,6),(3,5,4),(4,3,5),(4,4,4)\), all of degree 12.
* For \(\{0,91,99,100,219\}\), use rows \((7,-3,-2),(-1,8,-1),(-1,-3,5)\). The determinant is 219 and the normalized column costs are \((2,1,1)\) and \((3,1,1)\). The six socle degrees are \(9,10,11,12,13,14\), giving a nonlevel example with distinct top shifts. In each example, divisibility of the column costs and the primitive index \(b\) certify that the displayed columns form the full congruence lattice.

Run **node check-parking-curves.cjs** to recover both sets of stable residues by a direct independent traversal of 2,935,910 interior count vectors, and verify the socle degrees, Betti shifts and chain minimality for both examples. Traversal only needs total length below \(b\): any longer walk has two equal partial residues and removing the loop strictly lowers both positive costs.

## Attribution and scope

The chip-firing reduction language and unique superstable representatives are established antecedents (see [Guzmán–Klivans](https://arxiv.org/abs/1403.1635)); the parking-ideal Betti formula in Section 2 is known, not claimed here as a new formula for parking ideals. The application above identifies a concrete open family of congruence lattices giving these invariants for homogeneous **projective monomial curves**, and proves its positive lower frequency in the fixed-degree ensemble. See also the homogenized Apéry work of [Gimenez–González-Sánchez](https://arxiv.org/abs/2304.10989). A targeted search did not identify this asymptotic application. No priority claim or external peer review.
