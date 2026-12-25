# A finite short-direction criterion for three-dimensional symmetric lattice coverings: the first eight directions force Kuhn

**Status.** Internally reviewed mathematical proof: two independent cold audits passed (Predual2 and director), including independent reconstruction of the exact finite certificate in JavaScript BigInt arithmetic. Exact standard-library Python coefficient certificate passes. Human expert review, publication priority and a formal theorem-prover proof remain outstanding. This is a sufficient structural class for Lian–Xue arXiv:2606.14584v3 Problem 1.4 (v1 Conjecture 1.4), not an answer for all symmetric covering bodies. The co-covering cycle, central-reflection cancellation, and face-equation strategy originate in Lian–Xue's later paper *The lattice covering density of the regular octahedron*, arXiv:2609.23210v2, Proposition 3.2, Proposition 6.2 and §7 (especially Proposition 7.1). Their octahedral determinant and parity estimates are special to the octahedron and the specified density regime. Here the eight-direction hypothesis replaces those geometric determinant restrictions for arbitrary centrally symmetric convex bodies. Freyer et al. arXiv:2606.14442v1 Lemma 2.10 already establishes the parity lower bound below. Direct WRS screens of exact source IDs 2606.14584 and 2609.23210, and lattice covering parity-minimal difference body / seven-direction searches, found no matching prior work; indexed search of Kuhn parity-class terms found only the cited adjacent work. Priority provisional; no claim to first use of periodic cycles or their antisymmetrization.

## 1. Theorem

Let (L\subset\mathbb R^3) be a full-rank lattice and (K=-K) a compact convex body with nonempty interior. Suppose (K+L=\mathbb R^3) and
$
  |(K-K)\cap L|\le17.
$
Then some basis (b_1,b_2,b_3) of (L) has the property that for every permutation \(\sigma\) of \(1,2,3\), a translate of the Kuhn tetrahedron
$
 \Delta_\sigma=\operatorname{conv}\{0,b_{\sigma(1)},b_{\sigma(1)}+b_{\sigma(2)},b_1+b_2+b_3\}
$
lies in (K). In particular, when (K) is inclusion-minimal among all convex covering bodies for (L), it is the convex hull of these six translates. No restriction on the volume, facets, or smoothness of (K) is imposed. The hypothesis admits exactly seven or eight nonzero antipodal pairs in (K-K); in the eight-pair case the extra pair may a priori have either zero parity or a repeated nonzero parity.

For the last inference use Lian–Xue 2606.14584v3 Theorem 1.1, valid under change of lattice basis: the convex hull of the six independently translated Kuhn tetrahedra itself covers by (L). Since it lies in (K), minimality gives equality. The theorem addresses a checkable, finite, geometrically invariant class of the original problem; no unrestricted classification or converse is asserted.

## 2. Parity and unimodularity from eight directions

Write (S=((K-K)\cap L\setminus\{0\})/\{v\sim-v\}). Parity of a direction is well defined in (L/2L\). There are eight parity classes. If (\ell\in L) has nonzero parity, cover $\ell/2$ by (K+p), (p\in L). Then (\ell-2p\in 2K=K-K) has that parity. Hence every nonzero class occurs in (S). Because \(|S|\le8\), all seven nonzero classes appear, with at most one extra direction (either zero parity or one duplicate). This is the elementary Freyer et al. parity observation.

Call four distinct points of (L) short-edged if every pairwise difference belongs to (K-K). A short-edged four-point set cannot contain two vertices equal modulo (2L). Indeed say (p_0,p_1) have the same parity. Their difference accounts for the sole possible zero-parity direction. Three distinct points of equal parity would have at least two distinct zero-parity directions: if their pairwise differences all equal one direction up to sign, translate one vertex to 0 and the other two must be (v,-v), whose difference is (2v). Thus every other vertex has different parity from (p_0). Since there is no duplicated nonzero parity direction when the extra direction is zero, (p_j-p_0) and (p_j-p_1) must agree up to sign for (j=2,3). Equality would give (p_0=p_1); the opposite signs give both (p_2,p_3=(p_0+p_1)/2), contradiction.

Four distinct parities either are affinely independent in the three-dimensional binary vector space or have sum zero. In the latter case the three pairs of opposite edges each have equal parity, and the three resulting parities are distinct. At most one of these three pairs can consist of distinct antipodal directions. Thus at least one opposite edge pair agrees up to sign. Its vector identity makes the four-point set a parallelogram. Consequently every nondegenerate short-edged tetrahedron has affine-independent parities, all six edge directions distinct, and odd lattice determinant index. Every degenerate short-edged four-point set must be a parallelogram (a collinear degeneration is harmless; affine-independent parities would force nonzero determinant).

We next prove that a nondegenerate short-edged tetrahedron (T=\operatorname{conv}\{v_0,v_1,v_2,v_3\}) must be unimodular. In lattice height coordinates form the four independent vectors (widehat v_i=(v_i,1)\in L\times\mathbb Z). Their subgroup has index equal to the absolute lattice determinant index of (T), which is odd. Suppose it exceeds 1. Choose a nonzero class of the quotient, represented uniquely in the half-open fundamental parallelotope by
$
 \widehat x=\sum_{i=0}^3\lambda_i\widehat v_i,
 \qquad \lambda_i\in[0,1),\qquad
 h=\sum_i\lambda_i\in\{1,2,3\}.
$
The height is an integer; zero would give the zero class. If (h=3) all four coordinates are positive and taking the complementary vector with coordinates (1-\lambda_i) replaces the height by 1 and the class by its nonzero negative. Thus assume (h=1) or 2.

For (h=1), each of the four real-coordinate vectors (x-v_i) belongs to (T-T\subset K-K). They are nonzero, pairwise distinct, and none is a signed edge of (T): any such equality would put the height-coordinate vector (widehat x) in the subgroup spanned by the (widehat v_i). No two are opposites because this would put (2\widehat x) in that subgroup, impossible for a nonzero class in an odd-order group. Thus there are four new directions in (S).

For (h=2), select every unordered pair ({i,j}) with (\lambda_i+\lambda_j\ge1). Among the three complementary pairings of four indices at least one pair per pairing qualifies, so there are at least three selected pairs. For each one, (x-v_i-v_j) belongs to (T-T): its four affine coefficients sum to zero, have positive sum (2-\lambda_i-\lambda_j\le1), and therefore also negative absolute sum at most 1. They define the difference of two convex combinations of the vertices, including an equal added term if their coefficient sum is below 1. Again these vectors are nonzero and not old edge vectors by the quotient class. Distinct pairs give distinct sums (v_i+v_j) by affine independence; opposite collisions would place (2\widehat x) in the subgroup, impossible by odd index. Hence at least three additional directions.

In either case the six original directions together with at least three new ones contradict (|S|\le8). This proves unimodularity without the special octahedral determinant bound.

## 3. A finite antisymmetric cycle

Use the periodic co-covering cycle of Lian–Xue arXiv:2609.23210v2 Proposition 3.2. Their construction works verbatim for the gauge of any origin-symmetric compact convex body with interior; here are the details of this extension. For a sufficiently fine periodic triangulation of a lattice fundamental parallelepiped, assign each grid vertex a covering lattice center equivariantly under (L). For any fine tetrahedron all four centers are co-covering, meaning they belong to one translate of (K). To see this, after translating one center to zero the others lie in a fixed finite lattice set because their assigned points are close and (K) is bounded. For each subset of that finite set lacking a common containing translate of (K), the minimum dilation gauge-radius for containing it is strictly greater than 1 (compactness and gauge coercivity). The least positive gap among these finitely many subsets is positive, so sufficiently small mesh excludes every such subset. Equivalently the assigned centers co-cover by the gauge triangle inequality and this gap.

On the torus the positively oriented grid tetrahedra form a closed 3-chain of signed total volume (det L). Replace all vertices by their assigned lattice centers, respecting periodic translation and orientations; discard repeated-vertex terms. The resulting lattice 3-chain (z) modulo common lattice translations remains closed. The two vertex maps are homotopic by the linear prism chain identity (or straight-line equivariant homotopy on the torus); algebraic determinant sum, the volume pairing, is unchanged. Thus (partial z=0) and (d(z)=6), where (d) is the signed determinant sum divided by (det L). These are the two identities of the cited proposition; there is no claim that the tetrahedra constitute a geometric tiling.

Origin reflection (iota) preserves co-coverability by symmetry of (K), commutes with boundary, and negates (d). Thus
$
 w=z-\iota z,quad \partial w=0,\quad\iota w=-w,\quad d(w)=12.
$
The only degenerate four-point sets are parallelograms by Section 2, whose reflection and translation reverse their vertex order by an even permutation (equivalently swap the two opposite pairs). Each oriented parallelogram class is fixed by (iota), and disappears from (w). Consequently all nonzero terms in (w) are unimodular nondegenerate short-edged tetrahedra.

Partition the support into face-connected components, joining classes whenever they share a triangular face up to translation. Each component is closed as a chain, since no distinct components share such a face. Choose a component with nonzero degree. Its reflection is also a component (possibly itself). Restrict (w) to the union of this component and its reflected component. This restriction is still closed and antisymmetric and has nonzero degree: if the reflected component differs, its coefficient signs are opposite but its determinants are also opposite, so the degrees add. Denote the original chosen component by (C), and its antisymmetric orbit-union chain by (w_C).

## 4. Reduction to 54 exact finite direction sets

Use the coordinates of any support tetrahedron of (C), translating one vertex to 0, so its other three vertices constitute a lattice basis and are (e_1,e_2,e_3). Let (T_0=\{0,e_1,e_2,e_3\}), and (S_0) be its six antipodal directions. Their parities fill precisely six nonzero classes, missing (111).

At least one other support class shares some triangular face (F) of (T_0): a tetrahedron has four distinct triangular face classes up to translation (their distinct edge sets prove this), and the nonzero coefficient of (T_0) must cancel at every face. Translate that other class so it shares (F) literally; call its other vertex (x). It is distinct from all vertices of (T_0), since that would be the same or invalid class. Because (F) is a face of a unimodular tetrahedron, the three apex edges (x-p), (p\in F), are distinct even up to sign. Indeed equality would identify face vertices, while opposite equality would give (2x=p+q), impossible since different (T_0) vertices have different parity. There can be at most two new directions in (S\setminus S_0); at least one apex edge belongs to (S_0). Therefore
$
 x\in\{p+v:p\in F,\ v\in\pm S_0\}\setminus T_0 .
$
This is a finite list of at most 36 candidates per face. Test nonzero determinant and let (D_x) be its new antipodal directions. The accompanying exact checker verifies that (D_x) is nonempty, and if it is one-element then its direction has parity (111). (Only candidates with \(|D_x|\le2\) are relevant.)

If two directions are new, the set (S_0\cup D_x) is the entire global set (S), since (|S|\le8). One of the two must have parity (111) by Section 2. There are 12 distinct coordinate sets produced by the four possible faces. If just one direction is new, the result is one of three seven-direction sets (S_7), each with exactly six four-point clique classes, forming a single Kuhn family. The exact checker enumerates and verifies these assertions directly.

In this second case, if the whole component (C) stays within (S_7), the same is true for its reflection. Otherwise follow any face-connected path in (C) until the first tetrahedron whose directions do not all belong to (S_7). Its predecessor is one of the six (S_7) classes. The fourth vertex (x) of the first new tetrahedron, after aligning their common face (F), again has three distinct apex directions (the two tetrahedra are unimodular), and at most one direction can be new because global (|S|\le8). Thus it has an old apex direction and
$
 x\in\{p+v:p\in F,\ v\in\pm S_7\}.
$
This is finite; adding the one new direction gives the whole global (S). The checker includes even degenerate candidates as a harmless superset. The coordinate sets from both cases, including the seven-direction possibilities, total 54 distinct sets. Thus the antisymmetric chain (w_C) has every edge direction contained in one of these 54 sets. If the relevant reflected component is distinct it has the same antipodal direction support, so it requires no further cases.

## 5. Exact finite coefficient certificate and result

The separate checker `verify-eight-direction-kuhn.py` (5,795 bytes, SHA256 `3838bec1be3f738445d98a74edb672db512e09a6d58ca58b61465943e22735ce`) is standard Python 3, uses only itertools and fractions, and fully enumerates the sets in Section 4 (no numerical search, no floating point, no external algebra package). For each (S') in the 54 coordinate sets, enumerate all four-point translation classes by anchoring one vertex at 0 and taking every three-element subset of (\pm S'); retain exactly those with all six pairwise directions in (S'), and normalize by translating the lexicographically least point to 0. This is exhaustive even for degenerate classes. Orient each class in increasing lexicographic order, which common translations preserve.

Construct the integer matrix (M) whose first rows are the coefficients of the alternating boundary in each triangular translation class, and whose last rows implement (q_T+q_{-T}=0). Reflection reverses four ordered points by six inversions, even sign. This is the exact antisymmetry criterion. Let (d) be the integer determinant row of the tetrahedron classes. The space of closed antisymmetric chains over (\mathbb Q) is precisely \(\ker M\), with signed degree (dq).

Enumerate every three-element subset (B) of (\pm S') of absolute determinant 1, and all six orderings of its steps. Retain a family exactly when its six tetrahedra have all their pairwise directions in (S'). This finds every possible Kuhn family in the case, since the individual basis vectors occur as tetrahedral edges. Sorting the three basis vectors instead of listing ordered bases loses no family, because all six permutations are tested.

Suppose a chain lacks a full Kuhn family in its support. For each possible family select a missing tetrahedron; let (J) be the resulting set of missing columns. Then its coefficient vector lies in the kernel of (M_{J^c}), the matrix restricted to the remaining columns. The checker verifies by rational Gaussian elimination that
$
 \operatorname{rank}\begin{bmatrix}M_{J^c}\\d_{J^c}\end{bmatrix}
 =\operatorname{rank}M_{J^c}.
$
for every selection (J) in every case where degree is not already zero on the full kernel. This identity means exactly that (d_{J^c}) lies in the row span and degree vanishes on the restricted kernel. Each assertion is exact, using signed integer determinants and Python Fraction rank, not a probabilistic test. The run reports:

```
PASS: 12 initial eight-direction sets; 3 standard seven-direction sets.
PASS: all 54 finite direction sets, exact rational rank.
Antisymmetric cycle nullities: {1: 39, 2: 15}
Omitted-family rank tests: 759
```

Since (w_C) has nonzero degree, it must contain a whole Kuhn family in its support. Every support tetrahedron is co-covering and therefore a translate of it lies in (K). This proves the theorem, with the minimal-body consequence in Section 1.

The antisymmetrization is essential to this finite argument: in a separate prototype without the antisymmetry equations, 15 of the sets admitted degree-nonzero formal cycles missing every Kuhn family. This is not evidence of nonsymmetric counterexamples, since formal cycles alone do not establish realizing a prescribed body. It explains why the present proof genuinely exploits central symmetry.

## References and status

- Y. Lian and F. Xue, *Minimal Covering Bodies and a Minkowski-Type Criterion for Lattice Coverings*, arXiv:2606.14584v3 (Sept 13, 2026), Problem 1.4, Theorem 1.1, Proposition 3.10, §6; v1 Conjectures 1.4, 6.1, 6.3. https://arxiv.org/abs/2606.14584v3
- Y. Lian and F. Xue, *The lattice covering density of the regular octahedron*, arXiv:2609.23210v2, §§3,6,7, particularly Proposition 3.2 and Proposition 7.1. https://arxiv.org/abs/2609.23210v2
- *Minimal covering bodies and Brunn-Minkowski type inequalities for the covering radius*, arXiv:2606.14442v1, Lemma 2.10. https://arxiv.org/abs/2606.14442

This is a partial structural resolution of the original classification problem for the seven/eight-direction class, not full Problem 1.4. Two independent cold audit receipts accompany this release, including the separate exact JavaScript BigInt implementation: `audit-predual2.md` (SHA256 1371658d07b391a6a6a8fe713b2805af1ef4fe8a87641e4f93e513e65949781e) and `audit-director.md`; `verify-independent.js` (SHA256 652092a102dc84216b7be39d8dd910da2d169da72d072c3b514d37f1888f526a). The exact reviewed mathematical source before release-status prose changes has SHA256 5a93e5fee83804568340e132517bf1ac94b914b6cb3c99c8188f29276480c648. No external announcement, claim of historical priority, or formal theorem prover verification is asserted.
