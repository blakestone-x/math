# The nine-dimensional monostable-simplex consequence of Papp–Regős–Domokos–Bozóki, with 719 compact exact tree certificates

Blake Stone — January 2, 2027

## Abstract

We make explicit an overlooked consequence of the dimension-free zero-sum vector obstruction proved by Papp, Regős, Domokos and Bozóki in 2023 [PRDB]: every nondegenerate homogeneous Euclidean nine-simplex has at least two stable facets. Despite their stronger theorem, the nine-dimensional simplex question was still explicitly listed as open in a December 2026 paper coauthored by Dawson. Thus the minimum dimension is already determined mathematically by the 2023 result and the classical ten-dimensional construction. We do not claim the first proof of the underlying nonexistence theorem. As an independent, compact verification we implement the rooted-tree symmetry reduction proposed but not executed in [PRDB, Section 3.2], replacing their (9!=362880) parent-array certificates by 719 rooted unordered tree representatives. Our new certificate file contains only 16,165 bytes of small nonnegative integer weights. Two independently implemented exact tree generators and positive-definiteness verifiers reproduce the obstruction, including weak inequalities at nonstable facets. A short integer witness also independently verifies the known positive ten-dimensional case.

## 1. Statement

For a nondegenerate \(d\)-simplex \(\Delta\subset\mathbb R^d\) of constant volume density, let \(G\) be its centroid. A facet \(F\) is called stable if the orthogonal projection of \(G\) on \(\operatorname{aff} F\) lies in \(\operatorname{relint}F\). This is the strict stable-facet definition used in the current formal open problem catalogue [LTS]. A simplex with exactly one stable facet is monostable.

**Theorem 1.** Every homogeneous nondegenerate \(d\)-simplex for \(1\le d\le9\) has at least two stable facets. In particular no homogeneous monostable nine-simplex exists.

Our exclusion permits a nonstable facet's centroid foot to lie on its boundary, rather than requiring it to be strictly outside. Thus no genericity assumption or perturbation of the hypothetical negative-example simplex is made.

**Theorem 2.** There is a homogeneous monostable simplex in dimension \(10\), and in every dimension \(d\ge10\).

The latter existence range is classical [D1, DK] and is not claimed as new. Section 5 gives an independently exact certificate for its first dimension. Together these statements show that the minimum dimension is exactly ten. This is an explicit consequence of earlier work, not a new priority claim for the underlying vector obstruction or the dimension threshold.

The original problem and the rolling criterion go back to work of Robert J. MacG. Dawson, beginning with [D1] in 1985. Earlier work excluded dimensions through eight, but left nine unresolved. The most recent primary statement we found is Almádi, Dawson and Domokos, arXiv:2612.20133v1 dated December 12, 2026, p. 2 [ADD], where the authors explicitly identify dimension nine as still open. However, [PRDB, Theorem 7, equations (1a,b), Corollary 6 and Sections 2.1–2.3] had already certified infeasibility of the stronger dimension-free vector problem in 2023. Indeed their weak parent inequalities and zero-sum constraints are exactly those arising from the simplex facets in Section 2 below. This directly proves Theorem 1, independently of our new certificate. It appears that this implication was not reflected in the later open-problem listing. We provide the short reduction and an independent smaller certificate, while assigning priority for the stronger theorem to [PRDB].

The three exact companion files are `certificate.json`, `verify.py` and `verify.js`. Their proofs use only standard-library arithmetic. Neither a numerical SDP run nor a package implementing semidefinite optimization is required for verification.

## 2. Facet criterion and rooted trees

We first record the elementary geometric reduction, including the strict versus non-strict distinction.

Translate the actual centroid to zero. Let \(p_0,\dots,p_d\) be the affinely independent vertices and \(\lambda_i:\mathbb R^d\to\mathbb R\) their affine barycentric coordinate functions. Thus \(\lambda_i(p_j)=\mathbf1_{i=j}\), \(\sum_i\lambda_i=1\), and \(\lambda_i(0)=1/(d+1)\), since the volume centroid is the mean of the vertices. Define vectors \(v_i\) by
\[
                     \lambda_i(x)=\frac{1-v_i\cdot x}{d+1}.
                                                               \tag{1}
\]
They are all nonzero and pairwise distinct by the barycentric coordinate identities, and
\[
                              \sum_{i=0}^d v_i=0.              \tag{2}
\]
The facet opposite \(p_i\) is specified by \(\lambda_i=0\), \(\lambda_j\ge0\) for \(j\ne i\). Its supporting hyperplane is \(v_i\cdot x=1\). The orthogonal foot of zero on this hyperplane is \(v_i/\|v_i\|^2\). Substituting into (1) shows that facet \(i\) is stable exactly when
\[
                   v_j\cdot v_i<\|v_i\|^2
                              \qquad\text{for every } j\ne i. \tag{3}
\]
This is the classical facet-vector projection criterion [D1, DF, DK], here obtained without invoking a reconstruction theorem for facet area vectors.

Every facet whose vector has maximum norm is stable: Cauchy–Schwarz bounds all the products in (3) by \(\|v_i\|^2\), and equality would imply \(v_j=v_i\), which is impossible. In particular a stable facet always exists.

Suppose that the simplex were monostable, with stable root indexed by 0 after relabeling. For every \(i\ne0\) choose an index \(p(i)\ne i\) for which
\[
                              v_i\cdot v_{p(i)}\ge\|v_i\|^2.   \tag{4}
\]
Such an index exists by failure of (3), even if failure occurs only by equality. Cauchy–Schwarz and distinctness of the vectors show that \(\|v_{p(i)}\|>\|v_i\|\). Indeed if \(\|v_{p(i)}\|\le\|v_i\|\), every inequality in the Cauchy–Schwarz bound for (4) would have to be an equality, forcing \(v_{p(i)}=v_i\).

Following the parent edges therefore gives a strict increase in norm, and there can be no directed cycles. Since every vertex other than the unique stable facet has a parent, each chain must end at root 0. There are \(d+1\) vertices and \(d\) parent edges, so this connected graph is a tree directed towards its root. Distinct choices of a parent for a nonstable facet do not matter: any such choice supplies a rooted tree and the inequalities (4).

The resulting vector obstruction is slightly stronger than what is needed for geometry. It will also cover smaller dimensions.

## 3. Positive quadratic-form certificates

For a rooted tree on ten vertices, label the root 0 and each other vertex \(i=1,\ldots,9\). Let \(p(i)\) be its parent. The following finite assertion is the rooted-tree form of the dimension-free obstruction proved in [PRDB]. Our independent verification uses their suggested unlabeled-tree symmetry reduction.

**Certificate lemma.** For every rooted tree on ten vertices there exist nonnegative integers \(w_1,\dots,w_9\) such that the real quadratic form
\[
             \sum_{i=1}^9 w_i(x_i^2-x_i x_{p(i)})             \tag{5}
\]
is positive definite on the zero-sum subspace
\(\{(x_0,\dots,x_9)\in\mathbb R^{10}:\sum x_i=0\}\).

Here the notion of positive definiteness is the strict one: the value is positive for every nonzero point of that subspace. The same quadratic certificate principle already appears in [PRDB, Lemma 8 and Corollary 9]; their exact integer certificates covered every increasing-label parent array. They explicitly noted in Section 3.2 that the number of cases could be reduced to the number of rooted trees but retained the full labeled enumeration for ease of verification. Our new certificate data and two exhaustive unlabeled-tree verifiers are given in Section 4.

Assume, to obtain a contradiction, that ten vectors \(v_0,\dots,v_9\), not all zero, in any Euclidean space satisfy (2) and (4) for such a rooted tree. For each Euclidean coordinate, the list of that coordinate across the ten vectors lies in the zero-sum subspace by (2). The value of (5) is consequently nonnegative, and strictly positive for any coordinate in which at least one vector is nonzero. Summing over the Euclidean coordinates gives
\[
       0<\sum_{i=1}^9 w_i(\|v_i\|^2-v_i\cdot v_{p(i)})\le0,
\]
the last inequality being (4) and the nonnegativity of the weights. This is impossible.

Thus Theorem 1 follows for \(d=9\) by Section 2. For \(1\le d<9\), append zero vectors at new leaves, each with parent the original stable root, until the tree has ten vertices. The original nonzero vector list still has zero sum, and (4) holds for each appended leaf with equality \(0=0\). This again contradicts the certificate lemma. Hence the same finite certificates prove all lower dimensions independently of their previously known exclusions.

## 4. Complete exact verification

### 4.1. Exhaustive rooted-tree enumeration

The validity of the finite search does not depend on enumerating labeled graphs, numerical feasibility tests, or their software.

A canonical word for a rooted unordered tree is a pair of parentheses containing the canonical words of the child trees in lexicographically nondecreasing order. The singleton is `()`. A rooted tree is uniquely determined up to rooted isomorphism by the multiset of its child rooted trees. Induction on the number of vertices therefore proves:

* Every rooted unordered tree has a canonical word.
* Two such trees have the same word exactly when they are rooted-isomorphic.
* The canonical words with \(m\) vertices are precisely the pair of parentheses with a nondecreasing multiset of child words of total size \(m-1\).

The JavaScript checker generates the words by that recursive multiset construction. The Python checker uses a genuinely different generator: starting with the singleton, attach one new leaf anywhere in each tree of the previous size and canonicalize the unordered child tuples. Every nontrivial rooted tree has a non-root leaf; deleting it proves inductively that the leaf-insertion generator exhausts all trees. The sorted tuples deduplicate rooted isomorphism classes by the same child-multiset property. Only after constructing the tuple trees does this second checker form and sort the canonical words.

Both generators return exactly the counts
\[
\begin{array}{c|rrrrrrrrrr}
m&1&2&3&4&5&6&7&8&9&10\\ \hline
\#&1&1&2&4&9&20&48&115&286&719 .
\end{array}
\]
They agree on the indexing of the 719 ten-vertex trees: ascending lexicographic order of canonical words with the standard character order \((\) before \()\). Within each word, label vertices in preorder by matching opening parentheses from left to right; the root is 0 and the parent of each later opening parenthesis is the current stack top.

The certificate file is a JSON array of 719 lists of nine nonnegative integers, one for each canonical word in that order. Relabeling a given rooted tree does not alter the positive-definiteness property of (5), since it merely permutes coordinates and preserves their sum. Thus one representative per rooted isomorphism class suffices.

### 4.2. Integer matrix for the zero-sum subspace

Use the rational coordinate isomorphism \(y_i=x_i\) for \(1\le i\le9\), \(x_0=-\sum_{i=1}^9y_i\), from \(\mathbb R^9\) to the zero-sum subspace. The integer symmetric \(9\)-by-\(9\) matrix \(C\) is defined by the polynomial identity
\[
          y^{\mathsf T}C y=2\sum_{i=1}^9
                                 w_i(x_i^2-x_ix_{p(i)}).      \tag{6}
\]
For each \(i\), start with a diagonal contribution \(2w_i\) at \(i,i\). If \(p(i)\ne0\), add \(-w_i\) to each of entries \(i,p(i)\) and \(p(i),i\). If \(p(i)=0\), add \(w_i\) to each entry in row \(i\) and each entry in column \(i\), including both occurrences of the diagonal. In the latter case this contributes \(2w_i y_i\sum_jy_j=-2w_ix_ix_0\), as required. These updates reconstruct (6) exactly.

By Sylvester's criterion, \(C\) is positive definite exactly when all its leading principal determinants are positive. The JavaScript checker uses the standard fraction-free Bareiss elimination, with no pivoting needed since it checks strict positivity of every leading pivot. Its initial divisor is one; after each update, the prior pivot is the divisor, and the checker verifies exact integer division. The successive diagonal pivots are the leading principal determinants (the determinantal condensation identity). Thus every successful run proves positive definiteness using only BigInt operations.

The Python checker instead performs ordinary exact rational Schur-complement elimination. Every positive diagonal pivot, followed by the symmetric Schur complement, preserves the characterization of positive definiteness by completing the square. The checker asserts strict positivity at each of the nine stages and computes the determinant as the product of the rational pivots, which must be an integer for the original integer matrix.

### 4.3. Results and reproducibility

Both independent checkers, run against the same certificate, return
\[
\begin{array}{ll}
\text{Number of exact positive-definite matrix certificates}&719,\\
\text{Minimum final determinant among all certificates}&4,\\
\text{Maximum integer weight among all certificates}&113 .
\end{array}
\]
The results are exact, not rounded eigenvalues. For all 719 trees every tested leading principal determinant is a strictly positive integer. Therefore the certificate lemma is proved.

To reproduce, place the three companion files in the same directory and run either or both commands:
~~~sh
python3 verify.py certificate.json
node verify.js certificate.json
~~~
The Python program imports only the standard-library `fractions`, `functools`, `json` and `sys` modules. The JavaScript program imports only the Node.js file-system module and uses BigInt for matrix arithmetic. Neither verifier attempts to discover a certificate. The complete, small integer certificate is the input, so the exact proof is independent of the method by which the integer weights were originally found. For transparency, the search for the weights used a numerical spectral optimization of a convex semidefinite dual, then rounded to nonnegative integer weights and discarded the numerical test. Strict positive definiteness was checked exactly on the rounded weights. All conclusions above follow from the exact files alone.

This is a finite computer-assisted alternative proof with a small independently checkable integer certificate, not a Lean-kernel formalization. The previously published [PRDB] proof already established the same stronger vector obstruction by a larger exact certificate enumeration. No external theorem is asserted to have been machine-formalized by the verifiers.

## 5. Exact positive case in dimension ten and higher

For completeness we can verify the classical dimension-ten construction without depending on floating trigonometric evaluations. The following integer planar vectors are inspired by the exponential double Conway spiral of Dawson [D1] and the numerical angles in Domokos–Kovács [DK, Table 1, line 6]. Take a root \(r=(0,1140284)\), and two reflected chains \(b_i^\pm=(\pm x_i,z_i)\), \(1\le i\le5\), where
\[
\begin{array}{r|r|r}
i&x_i&z_i\\\hline
1&406202&212114\\
2&325372&-84747\\
3&210222&-200956\\
4&120384&-242500\\
5&59588&-254053
\end{array}
\]
The eleven vectors have sum zero exactly, since \(1140284+2\sum z_i=0\), and the first coordinates cancel by reflection. Use \(r\) as the parent of \(b_1^\pm\) and \(b_{i-1}^\pm\) as the parent of \(b_i^\pm\) for \(2\le i\le5\). Direct integer multiplication gives each chain's five successive parent margins
\[
\begin{split}
 b_i^\pm\cdot b_{p(i)}^\pm-\|b_i^\pm\|^2
 \in\{31877786576,\ 1141739593,\ 854167496,\ 
                             740637792,\ 687637739\},
\end{split}
\]
listed in order from the root. Each is strictly positive. The root squared norm is 1,300,247,600,656, and the largest squared norm among the ten branch vectors is 209,992,413,800, so the root is also strictly largest in norm.

Their planar Gram matrix \(G_0\) is positive semidefinite and annihilates the all-ones vector. Let
\[
                  G=G_0+I_{11}-\frac1{11}{\bf1}{\bf1}^{\mathsf T}.
\]
The added matrix is the orthogonal projection onto the ten-dimensional zero-sum subspace; \(G\) is positive definite on that subspace and zero on its orthogonal complement. For every parent edge the margin \(G_{i,p(i)}-G_{ii}\) is its above integer margin minus exactly one, still strictly positive. Hence \(G\) is the Gram matrix of eleven real vectors in \(\mathbb R^{10}\) of rank ten with sum zero and all the strict parent inequalities. The vector realization follows, for example, by diagonalizing the real symmetric positive semidefinite matrix. Its Gram kernel is exactly the span of the all-ones vector, so any ten of these eleven vectors are linearly independent.

For any such \(d+1\) vectors in \(\mathbb R^d\) of rank \(d\) with sum zero, the supporting halfspaces \(v_i\cdot x\le1\) bound a nondegenerate simplex with centroid zero. To see this directly, for each \(i\) solve the independent \(d\) equations \(v_j\cdot x_i=1\) for \(j\ne i\). By zero sum the remaining product is \(v_i\cdot x_i=-d\). These \(d+1\) points are affinely independent, as evaluating their affine combination against each \(v_j\) gives all coefficients zero whenever their affine-weight sum is zero. They lie in the specified halfspaces. Conversely any point of those halfspaces has nonnegative weights \((1-v_i\cdot x)/(d+1)\) summing to one, and evaluating against the spanning vectors proves it is exactly the corresponding convex combination of the \(x_i\). This identifies the simplex. Its centroid is zero because evaluating the sum of the \(x_i\) against each \(v_j\) gives \(-d+d=0\). The facet criterion is (3). Each nonroot has a strict parent margin and is therefore nonstable. At least one stable facet always exists, so the root is the unique stable facet.

For larger dimensions start with the same planar root and chains, append \(m\) new leaves each with planar vector \(a r\), and replace the root by \((1-ma)r\). The sum is still zero. For each fixed \(m\ge1\), choosing sufficiently small positive rational \(a\) preserves all original strict parent margins and gives the appended leaves the positive margins \(a(1-(m+1)a)\|r\|^2\). Add a sufficiently small positive multiple of the zero-sum projection to their planar Gram matrix in dimension \(11+m\), preserving all strict margins and giving rank \(10+m\). The same simplex argument applies. Thus the known upper range \(d\ge10\) is independently verified.

## 6. Literature and exact scope

[D1] R. J. MacG. Dawson, *Monostatic simplexes*, American Mathematical Monthly 92 (1985), 541–546, DOI [10.2307/2323158](https://doi.org/10.2307/2323158). The ten-dimensional positive result and the classical facet-vector criterion are credited.

[D2] R. Dawson, W. Finbow and P. Mak, *Monostatic simplexes II*, Geometriae Dedicata 70 (1998), 209–219, DOI [10.1023/A:1004941706441](https://doi.org/10.1023/A:1004941706441). Exclusion of dimension seven.

[D3] R. Dawson and W. Finbow, *Monostatic simplexes III*, Geometriae Dedicata 84 (2001), 101–113, DOI [10.1023/A:1010339220243](https://doi.org/10.1023/A:1010339220243). Exclusion through dimension eight.

[DF] R. Dawson and W. Finbow, *A computational approach to stability problems* (1999), [author-uploaded text](https://www.researchgate.net/publication/2448844_A_Computational_Approach_to_Stability_Problems). The rooted rolling-tree viewpoint and projection criterion have classical antecedents in this work, not claimed here as new.

[DK] G. Domokos and F. Kovács, *Conway's spiral and a discrete Gömböc with 21 point masses*, arXiv:2103.13727, [primary PDF](https://arxiv.org/pdf/2103.13727), Sections 2.2–3.1 and Table 1 line 6. The known positive dimension-ten construction, based on the planar double Conway spiral and out-of-plane perturbation, is reproduced by our independently exact integer version in Section 5.

[PRDB] D. Papp, K. Regős, G. Domokos and S. Bozóki, *The smallest mono-unstable convex polyhedron with point masses has 8 faces and 11 vertices*, European Journal of Operational Research 310 (2023), 511–517; arXiv:2302.04252v2, [primary PDF](https://arxiv.org/pdf/2302.04252v2), especially Theorem 7 and equations (1a,b), Corollary 6, Sections 2.1–2.3 and 3.2. This is the exact stronger prior. Printed manuscript pp. 7–11 certify the absence of nonzero solutions of precisely the weak zero-sum parent-vector system for at most ten vertices, in every ambient dimension. Section 2.3 records independently verified integer certificates for all \(9!\) increasing-label arrays and gives their [public certificate repository](https://github.com/dpapp-github/mono-unstable). Section 3.2 proposes reduction to rooted trees but retains all cases to simplify verification. Their results also explicitly settle the related uniform vertex-point-mass problem, so no new 0-skeleton threshold is claimed here. The simplex consequence follows immediately by [D1]'s facet-vector criterion, or the elementary barycentric derivation in Section 2. Our independent certificate is a compact implementation of their proposed symmetry reduction; we credit [PRDB] for the underlying theorem and the certificate approach.

[ADD] G. Almádi, R. J. MacG. Dawson and G. Domokos, *Weighting convex bodies*, arXiv:2612.20133v1, December 12, 2026, [primary PDF](https://arxiv.org/pdf/2612.20133v1), printed p. 2. The actual source was directly inspected and explicitly states that the naturally monostable nine-dimensional simplex case is still open.

[LTS] [Is there a monostable homogeneous simplex in dimension nine?](https://lefttosolve.com/physics/p/monostable-homogeneous-simplex-dimension-nine), current catalogue statement and the strict relative-interior definition. No formal submission is claimed.

Priority correction and audit receipt: initial exact-name screens found the direct December 2026 Dawson listing but missed the 2023 stronger zero-sum vector theorem in the point-mass polytope literature. The broader follow-on screen found [PRDB]; we directly inspected its actual Theorem 7, weak parent inequalities, proof, dimension-free Section 2.2, the original integer certificate implementation in Section 2.3 and the proposed rooted-tree reduction in Section 3.2. The resulting implication to the nine-simplex problem is exact. Accordingly this manuscript claims no first proof of the underlying theorem or first threshold result; its value is to make the overlooked consequence explicit and make an independent 719-tree verification available. The direct old-source and recent-source wording, and [PRDB]'s exact priority, are all retained. No new uniform point-mass 0-skeleton theorem is claimed.

Final independent mathematics audit receipt: the Director and all three independent research peers reconstructed the geometric reduction, the zero-leaf padding, and the exact quadratic certificate. The Director replayed both supplied exact programs; the combinatorial reviewer independently replayed all 719 BigInt positive-definiteness checks; the discovery reviewer independently implemented leaf insertion and leading-minor elimination; the prior reviewer independently enumerated all 362,880 increasing-label parent arrays, deduplicated to 719 canonical rooted trees, and checked exact positive-definiteness by a distinct matrix construction and Bareiss elimination. All agree on 719 positive-definite matrices, minimum determinant 4 and maximum weight 113. The Director and peers independently cold audited the full mathematical proof, including the rank perturbation and extension to all higher dimensions; the integer margins and balance equation in Section 5 were independently replayed. This is an exact finite certificate-backed alternative mathematical proof and internal independent verification; external peer review and Lean formalization are not claimed.
