# Every graph has a strictly convex one-subdivision drawing on a polynomial integer grid

Candidate proof, 27 December 2026. Independent mathematical and prior audit required. No public edits, no priority guarantee.

## Source and exact scope

Ignacio García-Marco and Kolja Knauer, Drawing graphs with vertices and edges in convex position, Computational Geometry 58 (2016), 25–33, DOI 10.1016/j.comgeo.2016.06.002, arXiv:1509.01981v2, https://arxiv.org/pdf/1509.01981. Direct PDF page 1 defines strictly convex point sets as every point being a convex hull vertex, and disallows coincidence among vertices, among edge midpoints or between either type. A drawing means straight-line segments, not necessarily crossing-free. Page 12 §2.3 Conjecture 2 explicitly proposes that every graph has a subdivision in G_s^s, allowing multiple subdivisions per original edge. The examples are subdivisions of K_{2,n} and K_{3,3} in Theorems 4 and 5. Published author copy https://www.ub.edu/comb/koljaknauer/paper_rev.pdf p12 same statement. We prove this for all finite simple graphs with exactly one new vertex per edge, simultaneously with an explicit polynomial-size integer grid.

Prior gate: targeted title, authors, exact conjecture, arXiv identifier and subdivision/strong convex dimension searches returned the original paper, its author-hosted copy, and the MathDB open problem entry https://mathdb.com/p/331332/subdivision-conjecture-for-strictly-convex-vertex-and-edge-m (still labeled open in retrieved entry; not itself proof of unresolved status). Searches including WRS, AIProofWatch, Hexagon, aiXiv and LeftToSolve/itsdavis did not locate an exact solution, but should not be treated as exhaustive direct registry clearance. Live repository code queries 1509.01981, García Marco Knauer returned empty; convex dimension and edge midpoint subdivision returned unrelated lattice and line-graph work on indexed main 4acd136c771a697edaa5dd1f43fc48ffab012d38; latest commit tool returned 731ef9e467b437e6c9ab7049ef7088fc0c011453. Prior results on large convex subsets of planar Minkowski sums and specific graph subdivisions are not claimed new here.

## Theorem

Let G=(V,E) be any finite simple graph with n vertices. Form S(G) by replacing every original edge ij with i–w_{ij}–j, where w_{ij} are pairwise different new vertices. Then S(G) admits a straight-line drawing in which its vertices are strictly convex and all its edge midpoints form a strictly convex set. Midpoints are pairwise distinct and distinct from all vertices. Coordinates can be chosen integers with absolute value O(n^18); specifically the construction below has rational coordinates with common denominator 4M² where M=100n³, followed by that uniform scaling. The bit length of each coordinate is O(log n). The same drawing of S(K_n) works for every n-vertex G by deleting unneeded subdivision vertices and edges.

For n≤1 the empty/singleton drawing suffices. For any edge-free graph use any n distinct points on a parabola; midpoints empty, condition vacuous. The formulas below also work for edge-free graphs with n≥2.

## Construction: one parabola for all midpoint incidences

Fix n≥2, label originals i=1,...,n, and set

M=100n³, A=1024M², t_i=1+(2n²i+i²)/M.

Then 1<t_i<11/10, and the t_i are distinct. All unordered sums t_i+t_j for 1≤i<j≤n are pairwise distinct and separated by at least 1/M. Indeed equality of sums implies

2n²(i+j−k−l)=−(i²+j²−k²−l²).

The absolute value on the right is strictly less than 2n², so i+j=k+l, i²+j²=k²+l². Then ij=kl and {i,j}={k,l}. The sum numerators are integers, yielding separation.

Place old vertex i at

P_i=(t_i,−A t_i²).

For original edge e=ij define

q_e=(t_i+t_j)/2, p_e=t_i t_j,
u_e=−(A+1)q_e,
Q_e=(u_e,u_e²−(A+1)p_e).

Place its unique subdivision vertex at Q_e. For either endpoint i of e, compute the sum coordinates

(P_i+Q_e)_x=t_i+u_e,
(P_i+Q_e)_y=−A t_i²+u_e²−(A+1)t_i t_j
              = (t_i+u_e)²,

because 2u_e=−(A+1)(t_i+t_j). Thus all S(G) edge midpoints have coordinates (x,2x²), x=(t_i+u_e)/2, on the same strictly convex parabola. Within one original edge the two midpoint abscissae differ since t_i≠t_j. Across different edges, |u_e−u_f|≥(A+1)/(2M)>1, while |t_i−t_j|<1/10, so the abscissae cannot coincide. Every point of the finite midpoint set is a unique minimizer of its tangent linear functional y−4x_0x. Hence midpoint strict convexity is proved exactly, without generic perturbation.

## All vertices simultaneously extreme: two separated convex chains

Old vertex abscissae lie in (1,1.1); new vertex abscissae in (−1.1(A+1),−(A+1)). All are distinct. Let S(P,Q) denote the ordinary slope between two points of different abscissa.

First, between old vertices P_i,P_j, the slope is −A(t_i+t_j), strictly between −2.2A and −2A. Consecutive slopes strictly decrease in increasing t_i order, by strict concavity of the downward opening parabola.

Second, between two subdivision vertices,

S(Q_e,Q_f)=u_e+u_f−(A+1)(p_f−p_e)/(u_f−u_e).

Since 1<p_e<1.21 and |u_f−u_e|≥(A+1)/(2M), the final term has absolute value <2M. Thus all these slopes lie strictly between −2.3A and −1.9A (by the explicit A and n≥2). If u_e<u_f<u_g are consecutive among the subdivision vertices, the difference

S(Q_f,Q_g)−S(Q_e,Q_f) ≥ u_g−u_e−4M
                             ≥ (A+1)/M−4M >0

because the two intervening gaps are each at least (A+1)/(2M). Hence the subdivision chain is strictly convex upward, despite its edge-dependent lower-order correction.

Third, for any old and new vertex the slope is

S(Q_e,P_i) = u_e + [−A t_i²+(A+1)p_e−u_e t_i]/(t_i−u_e).

The absolute value of the bracket quotient is <4: the numerator is at most 1.21(3A+2) in absolute value, and denominator >A+1; the ratio is <3.63. Consequently every cross-cluster slope lies strictly between −1.2A and −0.9A, using the explicit A. In particular every cross slope is strictly greater than every within-cluster slope.

The support-functional consequence proves strict convexity:
- For any subdivision vertex Q_e in its increasing-abscissa chain, choose a real slope s strictly between its preceding and succeeding consecutive slopes. At the first vertex omit the lower restriction and at the last vertex omit the upper restriction and instead choose s below all cross slopes. If the subdivision chain consists of a single vertex simply choose s=−1.5A. Because consecutive slopes increase and other chord slopes are weighted averages thereof, Q_e is the unique minimizer of y−sx among subdivision vertices. Choose s below all cross slopes, which is always possible since the within-cluster slope interval ends below −1.9A and the cross slope interval starts above −1.2A. Every P_i is to the right, and S(Q_e,P_i)>s, so P_i has strictly greater y−sx. Hence Q_e is a unique minimizer globally.
- For any old vertex P_i in its increasing-abscissa strictly concave chain, choose s strictly between its succeeding and preceding consecutive slopes. At the last point omit the lower restriction; at the first omit the upper restriction and instead require s below all cross slopes. Once again choose below all cross slopes, possible because all old slopes are <−1.9A. Then P_i uniquely maximizes y−sx among old vertices. For every Q_e to the left, S(Q_e,P_i)>s implies (y−sx)(P_i)>(y−sx)(Q_e). Hence P_i uniquely maximizes globally. The same reasoning works for n=2; singleton original cluster is already handled.

It follows every vertex is exposed by some linear functional, hence is a strict convex hull vertex. Any edge midpoint lies strictly inside the segment between its two distinct endpoints and cannot coincide with any exposed vertex, including an unrelated vertex. No further noncoincidence checks are needed. As this is a graph drawing with allowed crossings, there is no noncrossing condition to verify.

## Coordinate bounds and consequences

Each t_i has denominator M, each u_e denominator 2M, and each ordinate of P_i or Q_e denominator dividing 4M². Multiplying every point by 4M² gives integer coordinates. Since t_i,p_e,q_e are uniformly bounded, |u_e|=O(A) and every ordinate O(A²), so the absolute integer-coordinate bound is O(M² A²)=O(M⁶)=O(n^18), with absolute implicit constant. Each vertex arithmetic operation has O(log n)-bit inputs and outputs. The construction is explicit and polynomial time in the graph input size (including all n vertices). Midpoints on the same translated/scaled parabola persist after uniform scaling. No claim that the grid exponent 18 is optimal.

All proof conditions hold for S(K_n). Since the class is closed under subgraphs, deletion of any collection of subdivision vertices and their incident edges leaves a drawing of S(G), preserving strict convexity of both point sets. In particular the class has arbitrarily large complete graph minors, as contracting one of each pair of subdivided edges recovers K_n. This does not say G itself has such a drawing; the original source has counterexamples. It does not prove the separate 2-degeneracy or leaf-addition questions, and it concerns simple finite graphs, not loops or parallel edges under possible alternative drawing definitions.

Conclusion: the named multiply-subdivision conjecture follows from a uniform single-subdivision construction and a polynomial integer-grid realization. Priority remains provisional pending independent direct source and mathematical review.