# Scalability posets do not determine factor-poset realizability: an exact counterexample and complete linear criterion

**Audit status (26 December 2026).** Two independent cold mathematical audits passed. Original frozen audited source SHA256: `e808fffedceb0e986e9446e21e5754dd47613491380f2f4b1f0db02cb3c71db4`. This editorial status update does not alter the mathematical proofs; no external peer review or settled novelty claimed.

26 December 2026. Internally audited mathematical result; external validation pending. The statements below concern finite real frames. No external priority or validation claim.

## 1. Sources and results

Alice Z.-Y. Chan, Martin S. Copenhaver, Sivaram K. Narayan, Logan Stokols and Allison Theobold, *On structural decompositions of finite frames*, Advances in Computational Mathematics 42 (2016), 721–756, DOI 10.1007/s10444-015-9440-1, arXiv:1411.6138, https://arxiv.org/pdf/1411.6138. Section 4, arXiv p25, Open Problem (Q) asks whether a given poset P containing the full index set I is the factor poset of some strictly scaled version of a given unit-norm frame F. Conjecture 3 proposes that whenever two unit-norm real frames F,G have the same scalability poset and G is tight, F can be strictly scaled to the factor poset of G. Source Definitions 1, 16 and 17 (pp2,22,24) specify ordinary spanning frame, scalability poset (nonnegative scalings permitted) and strict scaling respectively. We give a complete linear criterion for Q and disprove Conjecture 3 even in dimension two with 15 vectors.

Alice Chan, Rachel Domagalski, Yeon Hyang Kim, Sivaram K. Narayan, Hong Suh and Xingyu Zhang, *Minimal scalings and structural properties of scalable frames*, Operators and Matrices 11 (2017), 1057–1073, DOI 10.7153/oam-2017-11-73, https://files.ele-math.com/articles/oam-11-73.pdf. Printed p1071, Conjecture 4.14 first formulates existence of a scaling whose minimal tight factors are the support unions in the smallest orthogonal partition of a given inclusion-minimal cover by minimal scalings. The following paragraph claims equivalence to nonempty intersection of the relative interiors of convex hulls for all such covers; the preceding prose says this asserts a maximum strict-scaling factor poset containing all possible factor posets. These assertions are actually inequivalent. We affirm the literal first assertion by a generic positive scaling, and independently refute both the explicitly stated relative-interior intersection assertion and the greatest-factor-poset interpretation, using the same 15-vector construction as above.

The linear algebra, diagram-vector characterization, finite convex-hull avoidance and minimal-scaling polytope are elementary/classical; in particular the 2016 paper itself uses the scaling polytope and a finite subspace avoidance lemma in Theorem13 for the prime factor case. The 2017 paper develops the smallest orthogonal partition in Theorems 4.10–4.13. No originality is attributed to these standard tools. A current conventional and indexed specialist search by exact title/source ID, author, and the phrases “scalability poset”, “factor poset”, “maximal strict scaling”, and “Conjecture 4.14” on Dec26 found the original papers, author webpages and adjacent material, not an exact counterexample or complete criterion. Exact repository search 1411.6138 returned zero. The 2017 source is additional related primary prior. Comprehensive priority remains provisional.

## 2. Exact factor/scalability definitions and linear solvability criterion

Let F=(f_i)_{i∈I} be a unit-norm frame in R^d, d≥1, with finite nonempty I and m=|I|. For each i define the trace-zero symmetric matrix

$$
D_i=f_i f_i^T-\frac1d I_d.
$$

For J⊆I let the linear map L_J:R^I→Sym_0(R^d) be

$$
L_J(w)=\sum_{i\in J} w_i D_i.
$$

A strict scaling is w_i>0, normalized by Σ_i w_i=d when a Parseval frame is desired, producing vectors √w_i f_i. For nonempty J the subframe indexed by J is tight if and only if L_J(w)=0: the frame operator then equals (Σ_{i∈J}w_i)/d times identity, a strictly positive multiple because w_i>0. This is exactly the source convention. The empty subset belongs to the factor poset by convention. A nonempty subset J is scalable if and only if there are w_i≥0 on J, not all zero, with L_J(w)=0; normalization produces a Parseval scaling and guarantees spanning. Empty subset belongs to scalability poset by convention.

**Theorem 1 (complete criterion for 2016 Q).** For a prescribed family P⊆2^I with ∅,I∈P, put

$$
W_P=\bigcap_{J\in P}\ker L_J .
$$

There is a strict scaling with factor poset exactly P if and only if
1. W_P contains a vector positive in every coordinate;
2. for every J∉P, the linear map L_J restricted to W_P is not identically zero.

Necessity is immediate from a witnessing scaling. For sufficiency, W_P∩(0,∞)^I is nonempty and relatively open in the vector space W_P. For every excluded J, W_P∩ker L_J is a proper linear subspace by condition 2. A finite union of proper linear subspaces cannot contain a nonempty relatively open subset. For example, choose a nonzero linear functional vanishing on each respective subspace, and take the product; this is a nonzero polynomial on W_P and cannot vanish on an open subset. Hence there is positive w∈W_P avoiding every excluded kernel. It gives precisely P; I∈P and normalization by d/Σw_i make it a strict Parseval scaling without changing any zero sum. This also covers d=1: D_i=0 for all i, and the only possible poset is all subsets.

For exact rational data f_i f_i^T, the criterion is a finite exact procedure: compute a rational basis for W_P by elimination, check feasibility of w∈W_P, w_i≥1 (equivalent to strict positivity by scaling a minimum coordinate), and for each excluded J check rank/nonvanishing of L_J on that basis. A rational feasible positive vector avoiding every forbidden kernel exists by density of rational vectors in the rational vector space. Alternatively choose a rational positive feasible point and perturb along rational directions, avoiding finitely many roots of linear functionals. This procedure may enumerate exponentially many subsets of I; no polynomial-time claim is made for implicitly specified posets. The same condition holds for fixed exact real algebraic data via real algebraic linear arithmetic. It answers the requested existence decision rather than asserting that the scalability poset alone suffices.

## 3. Two-dimensional counterexample to 2016 Conjecture 3

For a complex number z=e^{iθ} of modulus one, select the real unit vector f(z)=(cos(θ/2),sin(θ/2)); the arbitrary choice of θ modulo 2π only changes the sign of f(z), which does not change its outer product or either poset. Then

$$
2D(f(z))=\begin{pmatrix}\Re z&\Im z\\\Im z&-\Re z\end{pmatrix}.
$$

Thus zero weighted diagram sum in C is exactly tightness of the corresponding weighted vectors.

Let I=Z/3Z × Z/5Z, ω=e^{2πi/3}, ζ=e^{2πi/5}. Set

$$
z_{ab}=\omega^a\zeta^b,\qquad
\widehat z_{ab}=\begin{cases}e^{i\delta}&(a,b)=(0,0),\\
z_{ab}&\text{otherwise},\end{cases}
$$

where δ=π/30. Define G=(f(z_ab)) and F=(f(\widehat z_ab)). Since coprime 3,5 yield all fifteenth roots, the unperturbed diagram set is a regular 15-gon. All distinct diagrams in G are nonparallel (neither equal nor antipodal), and the least distance of any distinct angle difference from a multiple of π is π/15. This is because the differences are 2πj/15, 1≤j≤14, and 15 is odd. Moving the angle at (0,0) by δ<π/15 therefore preserves the sign of every determinant of two distinct diagrams; all remain nonparallel. Both frames span R² because, for example, two distinct nonparallel diagram vectors give distinct vector lines.

**Lemma 2.** If two labeled sets of unit circle vectors have no parallel pairs and the same signs of every ordered pair determinant, they have exactly the same subsets whose convex hull contains the origin.

Proof. By Carathéodory in R² any subset whose convex hull contains zero has a witness of cardinality at most three. A singleton cannot contain zero; a pair cannot contain zero because no antipodal pair. A triangle containing zero necessarily contains it strictly in its interior: otherwise zero lies on an edge and its endpoints must be antipodal. For a triple u,v,w the identity

$$
\det(v,w)u+\det(w,u)v+\det(u,v)w=0
$$

holds by two-dimensional coordinate expansion. All three determinants are nonzero, and the rank-two 2×3 matrix has one-dimensional kernel. Hence the triple contains zero if and only if the three listed determinants have the same sign, so that the kernel has a positive vector. This property is preserved. Taking the union of all witnessing triples proves the lemma. ∎

By the diagram identity and Lemma 2, F,G have exactly the same scalability poset, including subsets allowing some zero coefficients. Indeed feasibility of a nonzero nonnegative weighted zero diagram sum is exactly inclusion of the origin in the convex hull, by normalization. This also implies equality of the stricter family where all subset coefficients must be positive: any witnessing triangle is strictly interior, so small positive weights can be given to all other vectors and the triangle weights adjusted continuously (its 3×3 affine matrix is invertible). In particular both entire frames admit strictly positive scalings.

Unperturbed G is tight because

$$
\sum_{a=0}^{2}\sum_{b=0}^{4}z_{ab}
=(1+\omega+\omega^2)(1+\zeta+\cdots+\zeta^4)=0.
$$

Every column C_b={(0,b),(1,b),(2,b)} and every row R_a={(a,0),...,(a,4)} belongs to its factor poset, for the same root-of-unity sums.

**Theorem 3.** No strict scaling of F has all these columns and rows tight. Thus no strict scaling of F has the same factor poset as G, refuting 2016 Conjecture 3.

Proof. Suppose positive weights w_ab give these tight factors. For b≠0 the column equation, divided by ζ^b, is

$$
w_{0b}+\omega w_{1b}+\omega^2 w_{2b}=0.
$$

Its imaginary and real parts imply w_{0b}=w_{1b}=w_{2b}=:s_b. For the two unperturbed rows a=1,2, divide each zero sum by ω^a to obtain

$$
w_{a0}+\sum_{b=1}^4s_b\zeta^b=0.
$$

Subtracting gives w_{10}=w_{20}=:u>0. But the column b=0 identity becomes

$$
w_{00}e^{i\delta}+u(\omega+\omega^2)=0,
\qquad
w_{00}e^{i\delta}=u.
$$

This is impossible since w_{00}>0 and sin δ≠0. ∎

No approximation or numerical zero test is used. The argument works unchanged for every nonzero perturbation |δ|<π/15. It gives a continuous open-angle family of exact obstructions with the same two labeled scalability posets. The family is two-dimensional and does not imply a minimal number of vectors.

## 4. The literal 2017 Conjecture 4.14 and its purported equivalent

We use precisely the 2017 convention: scaling vectors v∈R^I have nonnegative entries, Σ v_i f_i f_i^T=I_d. A minimal scaling v has support U={i:v_i>0} with no nonempty proper scalable subset. Equivalently these are vertices of the scaling polytope, as in the source. Let v_j, j∈J, be any finite family of minimal scalings whose supports cover I. In the source J is inclusion-minimal as a cover, but the proof does not need this additional assumption. The overlap graph on J joins two indices if their supports intersect. Its components give exactly the smallest orthogonal partition of the vectors v_j: since each v_j is nonnegative, orthogonality of two is equivalent to disjoint supports, and no connected component can be split into mutually orthogonal subfamilies. Write U_1,...,U_q for the corresponding support unions; they form a disjoint partition of I.

**Theorem 4 (affirmative literal first assertion).** For every such cover, there is a strict scaling whose factor poset consists exactly of unions of the U_l. Its empty cover (minimal nonempty tight factor sets) is exactly {U_1,...,U_q}.

Proof. For α in the open simplex α_j>0, Σ α_j=1 put c(α)=Σ α_j v_j. This is a strict Parseval scaling because the supports cover I. For a subset S its tightness is the vanishing of the affine-linear map

$$
\alpha\longmapsto L_S(c(\alpha))=\sum_{j\in J}\alpha_j L_S(v_j).
$$

It is identically zero on the simplex if and only if every coefficient L_S(v_j) vanishes, by continuity at each vertex of the simplex. For a minimal scaling v_j with support U, this vanishing means either S∩U=∅ or S∩U=U: if S∩U is nonempty proper and weighted sum of the trace-zero diagrams vanishes, then its positive weights give a nonzero tight subframe, contradicting minimality of the support. Conversely either empty intersection or all support gives zero. Therefore identically zero maps correspond precisely to sets selecting each support in full or excluding it; intersecting supports must have the same selection, and since they cover I this is precisely the family of unions of the U_l. For each other subset S its zero locus is a proper affine subspace of the simplex affine hull. Finite avoidance gives a point in the open simplex outside all such loci. At that point the factor poset is exactly the claimed family, proving the assertion. In the singleton-cover case the simplex is just one point; the same conclusion follows directly from minimality. ∎

This proves the first literal quantified assertion of Conjecture 4.14 at printed p1071. It does not prove the different greatest-factor-poset assertion or the claimed equivalent simultaneous intersection property.

**Theorem 5 (negative greatest and simultaneous intersection assertions).** The perturbed F of Section 3 has no strict scaling whose factor poset contains the factor posets of every strict scaling. Moreover two inclusion-minimal covers by minimal scaling supports have disjoint relative-interior convex hulls (in fact disjoint strict-positive parts).

Proof. Every column of F is strictly scalable by Lemma 2, since the unperturbed columns have strictly interior origin. Every row is strictly scalable by the same lemma (or by strictly interior origin of regular pentagon and continuous perturbation). Since the columns form a partition, combine their positive scalings, normalizing to a strict Parseval scaling c_C of the whole frame in which every column is tight. Likewise combine independent positive row scalings to obtain c_R with every row tight. A greatest factor poset for strict scalings must contain all factors of both c_C and c_R, hence all columns and rows, impossible by Theorem 3. Note "greatest" is distinct from merely inclusion-maximal, which always exists among a finite set of possible posets.

For the explicit relative-interior intersection statement, choose column cover J_C consisting of the five column minimal scalings. Each column is a minimal support: it is a strictly scalable triple and contains neither an antipodal pair nor a scalable singleton. Column supports are disjoint, so this cover is inclusion-minimal.

For each row R take its positive Parseval scaling, and express it as a convex combination of row minimal scalings. This uses the elementary scaling-polytope decomposition, or the following direct proof: given a nonminimal scaling with support U, take a minimal one u supported in a proper subset of U; subtract t u at the first t>0 where some remaining coordinate becomes zero, then renormalize the remainder. Since both have total mass d, t≤1 and if t=1 then the remainder is zero, contrary to positive mass of U outside supp(u). Induction on support size gives a finite convex combination of minimal scalings. A minimal scaling in a row is also minimal for the full frame because minimality only concerns proper subsets of that support. Thus the row is covered by supports of its minimal scalings. Select an inclusion-minimal finite subcover within each row and take their disjoint-row union J_R. As each row subcover was inclusion-minimal and no support crosses a row, J_R is an inclusion-minimal cover of I.

A point of the relative interior of conv{v_j:j∈J_C} has a representation using all positive coefficients; similarly for J_R. For completeness, for a finite set of vectors the barycenter of all of them is relatively interior, because a supporting affine hyperplane containing the barycenter must contain every vector. For any relatively interior x, extend slightly beyond x in the direction away from that barycenter staying inside the convex hull, and write x as a positive mixture of the barycenter and that extended point. Thus all coefficients can be made positive. Since covers span all coordinates in their supports, these points are strict scalings. Every point in the column-cover hull gives zero diagram sum separately on each column, and every point in the row-cover hull gives zero separately on each row. Their relative interiors cannot meet, by Theorem 3. The stronger assertion for the strict-positive parts follows by the same argument without representation positivity. ∎

This gives a negative answer to the explicitly stated relative-interior intersection assertion after 2017 Conj4.14, and to the prose interpretation demanding one factor poset containing every possible one. Together with Theorem 4 it establishes that the asserted equivalence is invalid. It does not reject the literal first existence statement; it proves that one.

## 5. Status

Complete candidate statements: linear existence characterization of 2016 Q in all finite dimensions, negative 2016 Conj3, affirmative first literal 2017 Conj4.14 and negative stated equivalent/greatest interpretations. These are closely related rather than unrelated proof counts. The underlying scalability poset records combinatorial positive dependencies, while simultaneous tight subframes impose metric ratios of a single common scaling; the 15-cycle witness isolates this distinction exactly. The results are not machine formalized or externally accepted. Current literature screen remains provisional.
