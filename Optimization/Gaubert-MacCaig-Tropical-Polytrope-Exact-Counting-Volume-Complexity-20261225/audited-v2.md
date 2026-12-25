# Exact counting and volume of tropical vertex polytopes and polytropes: an order-polytope reduction
Blake Stone, independent research with substantial AI assistance. December 25, 2026. Candidate, pending independent audits.

## Abstract
Gaubert and MacCaig's 2017 preprint (published 2019), Section 10 Questions 10.1 and 10.2, asks about #P-hardness of exact lattice-point counting and ordinary Euclidean volume for tropical polytopes given by tropical vertices and for polytropes. Both admit an elementary order-polytope reduction. We encode a finite poset's order polytope by a square binary tropical vertex matrix, even for full-dimensional polytropes with every listed generator necessary. Integer counting and factorial-normalized volume are #P-complete under polynomial-time Turing reductions, also for integral difference-inequality descriptions. This explicitly combines classical known results rather than claiming an independent invention of their mechanisms or verified priority.

## Source and definitions
Primary target: S. Gaubert and M. MacCaig, Approximating the volume of tropical polytopes is difficult, International Journal of Algebra and Computation 29(2), 357–389 (2019), DOI 10.1142/S0218196719500061, https://arxiv.org/pdf/1706.06467v1 . Section 10 Question 10.1 asks whether both exact integer counting and exact ordinary volume on tropical vertex lists are #P-hard. Question 10.2 asks the corresponding complexities for polytropes. Their Sections 5–7 establish NP-hardness/approximation barriers for tropical vertex input, Section 8 establishes #P-hardness for tropical inequality input; the separate final integer-image feasibility question is not addressed here.

Use the min-plus convention of the source. With x_0=0 normalize each finite generator column a_j to a_0j=0, and define for an integer matrix A=(a_ij) with d+1 rows and N columns
P_A={x in R^d: there are c_j≥0 with min_j c_j=0 and x_i=min_j(c_j+a_ij), 1≤i≤d}.
Allowing +∞ coefficients is equivalent to large finite ones because there are finitely many finite coordinates. Volume is ambient d-dimensional ordinary Lebesgue measure in the x_0=0 coordinate chart, not a lower-dimensional intrinsic volume. A polytrope is a tropical polytope that is also ordinarily convex.

## Theorem
For integer finite tropical generator matrices A, both functions
- A ↦ |P_A ∩ Z^d|;
- A ↦ d! vol_d(P_A)
are #P-complete under polynomial-time Turing reductions. Hardness holds even when A is a square (d+1)×(d+1) binary matrix with zero first row, P_A is a full-dimensional polytrope contained in [0,1]^d, and each listed column is a genuine tropical vertex. Hardness also holds when the polytrope is specified by ordinary integral difference inequalities instead. The same membership classification holds for rational inputs for integer counting, and for rational volume after multiplying by d!D^d where D clears denominators; rational volume is polynomial-time equivalent to the resulting normalized integer. This answers both clauses of source Q10.1 and the integral polytrope complexity in Q10.2 (with the indicated volume normalization).

## Explicit encoding
Let E be a finite poset on {1,…,d}, with order ≼. Its ordinary order polytope is
O(E)={x∈[0,1]^d : x_i≤x_j whenever i≼j}.
Let g_0=(1,…,1), and for j=1,…,d let (g_j)_i=0 if i≼j, 1 otherwise. Append homogeneous coordinate 0 to every column.

Each column is order-preserving: when i≼k, if k≼j then i≼j and both entries vanish, while otherwise the entry at k is 1. Also O(E) is min-plus tropically convex, since a pointwise minimum of shifted order-preserving functions is order-preserving, nonnegative (all normalized coefficients nonnegative), and at most 1 (one coefficient is zero). Therefore tconv(g_0,…,g_d)⊆O(E).

Conversely for x∈O(E), choose c_0=0 and c_j=x_j. At coordinate i, term j=i equals x_i. If i≼j then c_j+(g_j)_i=x_j≥x_i. Otherwise c_j+(g_j)_i=x_j+1≥1≥x_i. The term g_0 is also 1. Thus the minimum equals x_i at every coordinate and
tconv(g_0,…,g_d)=O(E).
The matrix is binary square with zero homogeneous row and computed in polynomial time (transitive closure suffices). The ordinary difference-inequality description is x_i−x_j≤0 for comparisons, x_i−x_0≤1 and x_0−x_i≤0. Every poset has a linear extension, providing distinct increasing coordinates strictly between 0 and 1, so the polytope is full-dimensional.

### All columns are genuine tropical vertices
To express g_0 via the other columns, some coefficient of a column g_j (j≥1) must vanish. At coordinate j this gives value at most 0, contradiction. For j≥1, attaining value 0 at coordinate j in a representation of g_j requires a column g_k at coefficient 0 with j≼k. If k≠j then k⋠j, so at coordinate k the represented value should be 1 but is at most (g_k)_k=0, contradiction. Therefore every g_j has a forced occurrence at coefficient 0 in any representing combination of the given columns. This proves irredundancy. It also proves tropical extremality directly: expand any representation of g_j by points of the hull into a combination of columns. A forced occurrence of g_j at total coefficient 0 means its inner and outer coefficients are both 0. The corresponding point is coordinatewise ≤g_j, but by the outer minimum with coefficient 0 it is also coordinatewise ≥g_j. Thus the point equals g_j, as required for extremality.

## Counting hardness
Integer points of O(E) are 0/1 vectors. Their 1-sets are order filters; complement identifies filters with ideals and taking maximal elements identifies ideals with antichains. Thus
|P_A∩Z^d| = # antichains of E.
Provan and Ball (1983) prove counting antichains #P-complete. Height-two posets suffice: any bipartite graph yields a poset by imposing its edge comparisons from one part to the other. Its independent sets are exactly the antichains, and complement identifies these with vertex covers, whose counting in bipartite graphs is #P-complete in the same paper.

Each permutation π gives the standard unit-cube staircase simplex
0≤x_{π(1)}≤…≤x_{π(d)}≤1,
of ordinary volume 1/d!. These partition the cube, with disjoint interiors, and precisely the simplices of linear extensions have interiors in O(E). Consequently Stanley's classical identity gives
d! vol_d(P_A)=e(E),
the number of linear extensions. Brightwell and Winkler (1991) proved e(E) is #P-complete under polynomial-time Turing reductions. The height-two restriction also remains hard by Dittmer and Pak (2020). Computing d! takes polynomial bit length, so exact ordinary rational volume and this normalized integer are polynomial-time equivalent on the inputs. The reductions use tropical vertex lists, NOT the generally exponentially long ordinary vertex list, and apply to ordinary integral difference-inequality input with the displayed constraints.

## Membership for all integer tropical matrices
For a proposed x set x_0=0 and
b_j(x)=max_{0≤i≤d}(x_i−a_ij).
Then
x∈P_A iff x_i=min_j(b_j(x)+a_ij) for all 0≤i≤d.  (1)
Indeed b_j(x)+a_ij≥x_i by definition. If c_j represent x then c_j≥b_j(x), so the minima at b_j give ≤x_i and thus equality. Conversely these equalities give coefficients, with coordinate 0 forcing min_j b_j=0. This is the elementary min-plus residuation test.

The normalized coefficients are nonnegative and one vanishes. Consequently every coordinate is bounded by L_i=min_j a_ij and U_i=max_j a_ij. The bounds have polynomial bit length. A nondeterministic counting machine guesses a unique fixed-length binary offset encoding every integer coordinate from L_i (rejecting out-of-range encodings), evaluates (1), and accepts exactly once per point. This proves #P membership; rational input uses ceil/floor coordinate bounds and exact rational arithmetic.

For volume, partition the integer bounding box into unit cubes z+[0,1]^d indexed by integers L_i≤z_i<U_i, then each cube into d! staircase simplices with open interiors
0<x_{π(1)}−z_{π(1)}<…<x_{π(d)}−z_{π(d)}<1. (2)
Their boundaries are null and each simplex has volume 1/d!.

The original Gaubert–MacCaig Proposition 2.1 (following Develin–Sturmfels) describes type cells by these coordinate-difference inequalities. Here the direct residuation test gives the same sign criterion without constructing the cell complex. The signs of x_i−x_k−ell for all integer ell and all i,k∈{0,…,d} are constant in any such interior: for i,k≥1 their fractional parts have fixed strict ordering (or i=k); when one index is 0, a fractional part lies strictly between 0 and 1. The condition (1) is equivalent to
for every i there exists j such that for every k, x_k−x_i≤a_kj−a_ij. (3)
Every right-hand side is integral. Hence tropical hull membership is constant on the whole interior (2). Its centroid assigns fractional coordinate r/(d+1) to position π(r); testing there decides whether the entire open simplex contributes volume. Therefore
d! vol_d(P_A)=# {(z,π): centroid of simplex (2) satisfies (1)}.
A nondeterministic machine guesses z in unique fixed-length binary offsets (rejecting out-of-range encodings), and a permutation by fixed-length binary indices (rejecting repeats and out-of-range indices). It computes the centroid and tests (1) with exact rational arithmetic, accepting once per counted simplex. All lengths and computations are polynomial in the input size. Collapsed coordinate bounds or lower-dimensional sets have zero d-dimensional volume, consistent with zero counted simplices. This proves normalized volume #P membership.

For rational entries, form a positive common denominator D (the product suffices, with polynomial binary length). Scaling all generators and coefficients by D commutes with minima, giving P_{DA}=D P_A and factorial-normalized integer d!D^d vol_d(P_A). This integer lies in #P. Unnormalized rational volume and this integer are polynomial-time equivalent given the input because the factor has polynomial bit length. This does not define a rational-valued function as literally a #P function.

## Difference-inequality descriptions
For a rational nonempty bounded polytope given by x_i−x_j≤c_ij with x_0=0, polynomial-time ordinary LP yields polynomial-bit coordinate bounds (shortest paths in the difference graph also suffice). Integer membership is a direct test of all inequalities. For integral right sides the signs of differences are constant over unit staircase simplex interiors as above, giving identical normalized volume membership. Empty sets have zero contribution. For rational RHS use common denominator scaling in the volume case. This covers ordinary difference inequalities for polytropes without exponential conversion to classical vertices.

## Prior art and limits
The classical order-polytope identities are due to Stanley, and the count-hardness results to Provan–Ball and Brightwell–Winkler; height-two linear extension hardness is Dittmer–Pak. Joswig–Kulas already establish that a d-dimensional polytrope is a tropical simplex, and de la Puente studies Kleene-star/alcoved polytopes. Brandenburg–Elia–Zhang explicitly list order polytopes as polytropes in arXiv2006.01920 and their 2023 publication, citing earlier volume hardness background; that identification is prior, not a claim of this work. Gaubert–MacCaig themselves cite the alcoved-polytope literature. This work is a transparent synthesis of known mathematics answering their source's precise vertex-input questions; no first-priority claim or novel underlying #P-hardness mechanism is made. A general tropical volume approximation barrier does not follow from this ordinarily convex hard family. The source's existing approximation hardness and general rational integer-image feasibility question are separate.

References:
- Gaubert–MacCaig, arXiv:1706.06467v1, DOI 10.1142/S0218196719500061, source §10.
- Stanley, Two poset polytopes, Discrete Comput Geom 1 (1986), 9–23, https://math.mit.edu/~rstan/pubs/pubfiles/66.pdf .
- Provan–Ball, The complexity of counting cuts and of computing the probability that a graph is connected, SIAM J Comput 12 (1983), 777–788, https://doi.org/10.1137/0212053 .
- Brightwell–Winkler, Counting linear extensions, Order 8 (1991), 225–242, https://www.math.ucdavis.edu/~deloera/MISC/LA-BIBLIO/trunk/BrightwellGraham/brightwelllinext.pdf .
- Dittmer–Pak, Counting Linear Extensions of Restricted Posets, Electron J Combin 27(4) (2020) P4.48, https://arxiv.org/abs/1802.06312 .
- Joswig–Kulas, Tropical and Ordinary Convexity Combined, Adv Geom 10(2) (2010), 333–352, https://arxiv.org/abs/0801.4835 .
- de la Puente, On tropical Kleene star matrices and alcoved polytopes, Kybernetika 49(6) (2013), 897–910.
- Brandenburg–Elia–Zhang, Multivariate volume, Ehrhart, and h*-polynomials of polytropes, J Symbolic Comput 114 (2023), 209–230, https://arxiv.org/abs/2006.01920 , https://doi.org/10.1016/j.jsc.2022.04.011 .
