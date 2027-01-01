# Spectral shortest paths: exact hypercube heat probes and failure of Cartesian-product closure

Research manuscript, 2027-01-01. Independently reconstructed proof; historic question and prior scope below.

## Abstract

Steinerberger's spectral shortest-path algorithm minimizes a Dirichlet Laplacian Rayleigh quotient with one prescribed zero, then follows successive neighbors with the smallest ground-state value. His open-problem list asks for graph families on which this greedy rule always gives shortest paths. A December 28 antecedent already established spectral exactness on all Cartesian products of weighted radial factors and on large distributive-lattice classes using monotone killed-semigroup coupling. We give a different sufficient mechanism, heat-kernel edge order with equality on horizontal edges, proving strict ground-state gradients on vertical edges. This recovers the known equitable-layer case by a short heat equation argument. We show that this latter condition is equivalent to uniform ground-state edge order on every hypercube product, by using one hypercube heat-kernel entry as an exponentially concentrated time probe. A corresponding exact characterization recovers equitable distance partitions from ground-state radiality in those products. Finally, even the product of two graphs on which the algorithm is always exact need not be exact: the four-vertex path, and even its two-connected doubled-path blow-up, times a sufficiently large hypercube has a starting point from which every greedy choice increases the distance to the target. The failure is strict and is proved analytically, not by a numerical counterexample.

## 1. Definitions and main statements

All graphs are finite, simple, connected, unweighted, and have at least two vertices unless stated otherwise. A rooted graph has a specified target o. Write d(x)=dist(x,o), L=D-A for its combinatorial Laplacian, and

	h(t,x)=(exp(-tL))_{x,o}, t>0.

The continuous-time heat kernel is strictly positive for t>0 on a connected graph. Call an edge xy vertical if its endpoints have distances differing by one, and horizontal if they have equal distance. Say the rooted graph has heat edge order if

	h(t,x)≥h(t,y) whenever xy is vertical and d(x)<d(y),
	h(t,x)=h(t,y) whenever xy is horizontal, for every t>0.       (1)

Weak inequalities in (1) are intentional. For a graph with G−o connected, the Dirichlet ground state φ is the unique positive (up to a positive multiplier) minimizer of f^T L f / ||f||² with f(o)=0. The algorithm takes any neighbor of smallest φ value, stopping at o.

Call the rooted distance partition Laplacian-equitable if, at each layer i, the number c_i of neighbors in layer i−1 and the number b_i of neighbors in layer i+1 are independent of the vertex in layer i. No uniform condition on within-layer degree is needed.

Theorem A (heat-order criterion; equitable-layer special case independently known in stronger weighted form [P]). Every Cartesian product of rooted graphs with heat edge order has heat edge order. If its target deletion is connected, its Dirichlet ground state strictly increases along vertical edges away from the target and is equal along horizontal edges. Consequently every greedy spectral choice decreases the true distance by one. Each Laplacian-equitable rooted graph has heat edge order. In particular, every Cartesian product of two or more nontrivial finite connected distance-regular graphs is spectrally exact for all choices of start and target.

Theorem B. Let G be any rooted graph and Q_D the D-dimensional hypercube with target 0. For every D≥1 consider the positive Dirichlet ground state φ_D of G square Q_D with target (o,0). The following are equivalent:

(i) G has heat edge order.

(ii) For every D≥1, along every base-coordinate vertical edge at fixed cube coordinate, φ_D strictly increases away from (o,0); along every base-coordinate horizontal edge at fixed cube coordinate, φ_D is equal.

Moreover, G is Laplacian-equitable if and only if, for every D≥1 and every fixed cube vertex z, φ_D(x,z)=φ_D(y,z) whenever d(x)=d(y). In both equivalences, it suffices in the converse to assume the stated property for an unbounded sequence of dimensions.

Theorem C. Let P4 have consecutively numbered vertices 1,2,3,4. For all sufficiently large D, there is a cube vertex z_D such that, for target (2,0) and start (2,z_D), every first greedy spectral step in P4 square Q_D increases the distance to the target. Each factor individually has the spectral shortest-path property for every target (in the componentwise convention for trees). Moreover both factors can be chosen two-connected, each with connected deletion at every target, by replacing P4 with the doubled-path blow-up described in Section 6.1. Thus exactness of greedy spectral routing is not closed under Cartesian products.

Theorem B characterizes edge monotonicity, not mere shortest-path exactness. The latter can hold even when some nonchosen edge has bad order. Theorem A is a broad sufficient family, not an assertion that all spectrally exact graphs have an equitable partition.

## 2. The Dirichlet ground-state difference is an exponentially tilted heat difference

First, if G and H are nontrivial connected graphs then (G square H)−(o,p) is connected. Fix a∈G with a≠o. A point (x,y) with y≠p can move at fixed y to (a,y), then at first coordinate a to (a,p). A point (x,p) other than the target has x≠o, so can move in H to some fixed y≠p and use the preceding path. This proves connectedness, and works recursively for further factors.

For any connected graph X whose deletion of the target q is connected, write λ for the least Dirichlet eigenvalue and κ for the first nonzero eigenvalue of its full Laplacian. Positivity of the Dirichlet matrix's inverse, or the elementary Perron–Frobenius theorem after adding a sufficiently large scalar diagonal to its negative, gives a positive simple ground state φ outside q; set φ(q)=0. Also λ>0 since zero energy would force a constant on connected X. Cauchy interlacing gives λ≤κ. In fact λ<κ. For a κ-eigenvector f of the full Laplacian with f(q)≠0, the vector f−f(q)1 is admissible and has the same energy as f, but a strictly larger squared norm because f is orthogonal to constants. This gives strict inequality. Otherwise take a nonzero κ-eigenvector vanishing at q. If λ=κ, it is then a ground-state minimizer and thus is proportional to φ, which is impossible because it sums to zero while φ is positive outside q. This exhausts the cases.

The extended ground-state equation is

	Lφ=λφ−cδ_q, c=λΣ_x φ(x)>0.                                  (2)

Indeed away from q it is the eigen-equation, and summation determines the missing entry. In an orthonormal full Laplacian eigenbasis, the coefficient at an eigenvector f of eigenvalue μ>0 is −c f(q)/(μ−λ). The constant part is immaterial to differences. Integrating its exponential representation gives the exact identity

	φ(y)−φ(x)=c ∫_0^∞ e^{λt}[h(t,x)−h(t,y)]dt.                    (3)

The integral converges absolutely, since the constant parts cancel and every remaining heat mode decays at rate at least κ>λ. In particular, if the difference inside the brackets is nonnegative at every time and positive on an interval, the ordering of φ is strict.

For any rooted graph, h(t,x)=a_x t^{d(x)}+O(t^{d(x)+1}) as t↓0, where a_x is the number of shortest paths from o to x divided by d(x)!. This follows from the matrix exponential series: fewer than d(x) off-diagonal steps cannot reach x, and at exactly d(x) steps only shortest paths with off-diagonal coefficient +1 contribute. Therefore the heat difference on any vertical edge toward the root is strictly positive for sufficiently small t, whether or not (1) holds globally.

The heat kernel of a Cartesian product factors, because its Laplacian is L_G⊗I+I⊗L_H, with two commuting summands. Its distance to the rooted target is the sum of the coordinate distances. Each edge changes exactly one coordinate. Positivity of heat factors and (1) show that the product has (1), and the preceding short-time calculation and (3) give the ground-state inequalities of Theorem A. From every nontarget vertex there is at least one distance-decreasing neighbor. All such neighbors have smaller φ, any horizontal neighbor has equal φ, and any farther neighbor has larger φ. Thus every minimizing neighbor is closer. This proves the first assertion of Theorem A.

## 3. Equitable distance layers imply heat order

If the partition is Laplacian-equitable, the space of functions constant on each distance layer is L-invariant: the within-layer edges cancel and only c_i and b_i enter. Thus heat from o is radial; let h_i(t) denote its value at layer i, where i ranges from zero to diameter R of the rooted distance partition. Its exact equations are

	h_i'=c_i(h_{i-1}−h_i)+b_i(h_{i+1}−h_i),                (4)

with nonexistent endpoint terms omitted. Set g_i=h_{i-1}−h_i for 1≤i≤R. Subtracting (4) gives

	g_i'=c_{i-1}g_{i-1}−(b_{i-1}+c_i)g_i+b_i g_{i+1},     (5)

with absent boundary terms omitted. Initially g_1=1 and all other g_i=0. The off-diagonal coefficients of the matrix in (5) are nonnegative, and c_{i-1}>0 for i≥2, since every vertex in positive layer has a predecessor. Add a sufficiently large scalar diagonal to make the matrix nonnegative. Its (i,1) entry in the exponential series is strictly positive for t>0 because of the path of successive subdiagonal entries. Undoing the scalar shift, g_i(t)>0 for every i and t>0. This proves (1), including strict vertical heat order.

In a distance-regular graph all distance partitions are equitable by definition (and the above condition only requires the cross-layer counts). This recovers the positive family in [P], with strict vertical ground-state gradients when the target deletion is connected. Examples go beyond distance-regular products: products of complete graphs of unequal size, or of cycles of different lengths, need not be distance-regular. For instance K_2 square K_3 has two types of layer-one vertices with different forward neighbor counts at every target, but is covered by the theorem.

There is also an exact converse from heat radiality. Suppose h(t,x) is constant on every distance layer for all t>0. Differentiation at zero shows L^jδ_o is radial for all j≥0. For j=0,…,R these vectors are linearly independent: their entries vanish beyond layer j and at layer j they equal (−1)^j times a positive shortest-path count. The radial subspace has dimension R+1, so these vectors are a basis. Since L maps each into the radial subspace, including the last one by the same derivative argument, the radial subspace is invariant. Apply L to each layer indicator: on layer i its values for the indicators of i−1 and i+1 are respectively −c_i(x) and −b_i(x). Hence these counts are constant in each layer, precisely the stated equitability.

## 4. Hypercube heat kernels as time probes

The heat kernel on K_2 from vertex zero is (1+e^{-2t})/2 at zero and (1−e^{-2t})/2 at one. Thus the heat on Q_D is radial, and at any vertex of Hamming weight r its value is

	K_{D,r}(t)=2^{-D}(1−e^{-2t})^r(1+e^{-2t})^{D-r}.       (6)

Let t_0>0 be any fixed time. Set s_0=e^{-2t_0}, a=(1−s_0)/2∈(0,1/2) and choose integers r_D with r_D/D→a, 1≤r_D<D for sufficiently large D. For a real b∈(0,1), put

	F_b(t)=b log(1−e^{-2t})+(1−b)log(1+e^{-2t}).

On writing s=e^{-2t}, this is a strictly concave function of s∈(0,1) whose derivative vanishes precisely at s=1−2b when b<1/2. Therefore F_a has its unique strict global maximum M at t_0. Moreover M>0, because F_a(∞)=0 and the derivative in s at zero is 1−2a>0. At t↓0 it tends to −∞. For any open neighborhood U of t_0 with compact closure in (0,∞), there is η>0 such that for all sufficiently large D

	sup_{t∉U} F_{r_D/D}(t)≤M−3η,

and on some closed interval I of positive length in U,

	inf_{t∈I} F_{r_D/D}(t)≥M−η.                           (7)

To see uniformity, on every compact t-interval away from zero the logarithms are bounded and continuous; near zero, b≥a/2 gives a uniform upper bound tending to −∞, while at infinity both logarithms tend uniformly to zero. Choose η sufficiently small before D. The same bounds (possibly decreasing η once) hold for F_{(r_D−1)/D}.

Let λ_D be the Dirichlet eigenvalue of G square Q_D at (o,0). The full graph has n2^D vertices for n=|V(G)| and target degree deg_G(o)+D. Testing the function equal to one everywhere except zero at the target gives

	0<λ_D≤(deg_G(o)+D)/(n2^D−1)→0.                       (8)

The full spectral gap is min(κ_G,2)>0, by the sum-of-eigenvalues formula for Cartesian Laplacians. In particular all sufficiently large D have λ_D≤min(κ_G,2)/2.

Here is the precise sign-probe assertion. Suppose A(t) is continuous for t>0, bounded on bounded intervals, and decays exponentially as t→∞ at some positive rate, uniformly independent of D. If A(t_0)>0, then

	∫_0^∞ e^{λ_D t} K_{D,r_D}(t) A(t)dt >0                 (9)

for all sufficiently large D. Indeed choose U around t_0 where A≥c_0>0, and I as in (7). The positive contribution on I is at least 2^{-D} exp(D(M−η))c_0|I| because λ_D≥0. The absolute contribution from the complement of U is at most 2^{-D} exp(D(M−3η)) times the integral of e^{λ_Dt}|A(t)|, bounded uniformly for large D by the decay hypothesis and λ_D→0. The remaining part in U is nonnegative. This proves (9); reversing A gives the corresponding negative sign.

We will also need the variant in which A(t)=B(t)−C(t)(1+e^{-2t})/(1−e^{-2t}), with B,C bounded near zero, continuous for t>0, and A exponentially decaying at infinity. If A(t_0)>0, the same assertion (9) holds. The only new problem is a possible O(1/t) divergence near zero. Choose U as before and choose t_* between zero and inf U. On [t_*,∞) the previous argument applies. On (0,t_*), bound the integrand's two terms separately using

	K_{D,r_D}(t)(1+e^{-2t})/(1−e^{-2t})=K_{D,r_D-1}(t).

Both kernels satisfy (7) on this interval, and B,C are bounded on it. Their integrated contribution is therefore at most a constant times 2^{-D} exp(D(M−3η)). This completes the variant without an assumed uniform integrable bound at time zero.

## 5. Exact hypercube-probe characterizations

Let x,y be two vertices of G, and at fixed z of weight r_D compare φ_D(x,z), φ_D(y,z). By (3) and product factorization,

	φ_D(y,z)−φ_D(x,z)
	  =c_D∫_0^∞ e^{λ_D t}K_{D,r_D}(t)[h(t,x)−h(t,y)]dt,    (10)

where c_D>0. The base heat difference is bounded and decays exponentially at infinity because the constant mode cancels. Thus (9) says that every strictly signed base heat difference at any fixed positive time can be detected by the sign of the Dirichlet difference on sufficiently large cubes at a suitable fixed z.

If (i) in Theorem B holds, Q_D is equitable, so the forward implication to (ii) follows from Theorem A. Conversely, failure of vertical weak inequality at some positive time gives a negative difference in (10) at some z for all sufficiently large D. Failure of horizontal equality gives a strictly signed difference the same way. Both contradict (ii), even along any unbounded sequence of dimensions. This proves the first equivalence.

For the second, equitability implies heat radiality by Section 3, and (10) gives the desired equalities for any pair x,y in one layer, not only adjacent vertices. Conversely any failure of heat radiality at some time and some same-layer pair is detected by (9) and (10), contradicting equality on the cubes. Therefore the heat is radial at every time, and the last paragraph of Section 3 recovers equitability.

These results do not require G−o connected, because each probe graph G square Q_D has connected target deletion. Thus the characterization includes rooted factors, such as trees with cut targets, for which the single-factor Dirichlet ground state may require componentwise treatment.

## 6. A strict Cartesian-product counterexample to greedy exactness

Consider the four-vertex path P4 and root o=2. Its eigenvalues are 0, 2−√2, 2, 2+√2. A normalized eigenvector of the first nonzero eigenvalue ρ=2−√2 has coordinates

	v(j)=2^{-1/2}cos(π(j−1/2)/4), j=1,2,3,4.

These formulas follow by direct substitution into the path Laplacian, including the degree-one endpoints (or by the elementary cosine diagonalization of a path). In particular v(1)>v(2)>0. In the path heat from 2, this gives

	h(t,1)−h(t,2)
	  =v(2)[v(1)−v(2)]e^{-ρt}+O(e^{-2t}).                 (11)

Both h(t,1) and h(t,2) tend to 1/4. Since 0<ρ<2, for some sufficiently large fixed t_0 (indeed all large t_0),

	h(t_0,1)>h(t_0,2)(1+e^{-2t_0})/(1−e^{-2t_0}).          (12)

Choose r_D/D→(1−e^{-2t_0})/2 and a cube vertex z_D of that weight. In product P4 square Q_D, let φ_D be the Dirichlet ground state for target (2,0). Start at w=(2,z_D), whose true distance is r_D. Its distance-decreasing neighbors are exactly (2,z_D−e_i) where the ith cube coordinate of z_D equals one; here the subtraction changes just that coordinate. All have the same heat entry by (6).

Compare any such closer neighbor with the base-coordinate neighbor (1,z_D), whose true distance is r_D+1. Formula (3) gives exactly

	φ_D(2,z_D−e_i)−φ_D(1,z_D)
	  =c_D ∫_0^∞ e^{λ_Dt}K_{D,r_D}(t)
	       [h(t,1)−h(t,2)(1+e^{-2t})/(1−e^{-2t})]dt.      (13)

The bracket is positive at t_0 by (12). It satisfies the variant of (9): both heat entries are bounded near zero; at infinity the bracket equals the heat difference plus an O(e^{-2t}) term and so decays exponentially. Thus (13) is strictly positive for every sufficiently large D. There is a farther neighbor with φ strictly smaller than all closer neighbors. The product is bipartite, so every neighbor of w is either closer or farther; consequently every greedy first step must be farther. The starting point is nonterminal since r_D≥1.

The cube factor alone is spectrally exact, by Section 3 and its connected target deletion for D≥2 (D=1 is immediate). The tree factor alone has exact componentwise spectral paths by Steinerberger's original theorem. For clarity, this convention cannot mean taking a nonnegative global minimizer with arbitrary zero components when target deletion disconnects a tree; instead take the connected component containing the start together with the target, as in the original tree result or use positive componentwise Dirichlet minimizers. The product counterexample itself has no such ambiguity because its target deletion is connected. More generally, the explicit failure of P4 heat order on the edge 1–2 is enough to produce ground-state order failure on cube probes via Theorem B; the extra estimate (12) is what proves actual greedy nonoptimality, rather than mere bad order.

### 6.1. Both factors can be two-connected and individually exact without caveats

Let B be the graph obtained from P4 by replacing each vertex i with an independent pair B_i of vertices, and each path edge by all four edges between its two pairs. This graph is bipartite and two-connected: deleting any one vertex leaves every pair nonempty, so the chain of complete bipartite connections remains connected.

It is spectrally exact for every target q, as the following elementary argument shows. Suppose q belongs to B_i. Its positive Dirichlet ground state is constant on each other pair B_j, because the twin swap in B_j fixes q and the positive ground-state eigenspace is simple. Write f_j>0 for this common value. Every vertex in a pair consecutive to B_i has q as a neighbor, hence its unique minimum is q. The other vertex of B_i has only neighbors at distance one from q and hence every possible choice is correct. For any right-hand pair B_k with k≥i+2, summing the Dirichlet eigen-equations for the common pair values on the contiguous tail B_k,…,B_4 gives

	λΣ_{j=k}^4 f_j=2(f_k−f_{k-1})>0.                    (14)

Indeed the equation at each such j has exactly two edges to each existing adjacent pair, so all internal differences cancel and the endpoint has no outer edge. In particular the common values strictly increase each step on this tail away from B_i, and each vertex in B_k has its minimum among neighbors in B_{k-1}, which is one step closer. To cover the possible comparison with B_{k+1}, use (14) also for k+1 if it exists. A reflected calculation covers the left-hand tail. These cases exhaust B. Thus B is individually spectrally exact at every root with no disconnected-target qualification.

The full Laplacian on B splits orthogonally into functions constant on every pair, and the four antisymmetric one-pair subspaces. On the constant-on-pairs subspace it acts as 2L_{P4}, via normalized pair coordinates. On each antisymmetric one-pair subspace it acts as the degree of that pair (2 at the endpoint pairs, 4 at the inner pairs), since all external contributions vanish. Hence its smallest positive eigenvalue is

	ρ_B=2(2−√2)<2,

simple, with normalized eigenvector v_B(i,a)=v(i)/√2, for a=0,1 and v from (11). Take q=(2,0) a particular vertex of B_2 and p=(1,0) a neighbor in B_1. Then

	h_B(t,p)−h_B(t,q)
	  =v_B(q)[v_B(p)−v_B(q)]e^{-ρ_B t}+O(e^{-2t}),

with strictly positive coefficient. Both entries now tend to 1/8. As ρ_B<2, estimate (12) holds with this p,q and these heat entries, for sufficiently large fixed t_0. Repeat (13) on B square Q_D with target (q,0) and start (q,z_D). Every closer neighbor again changes one nonzero cube coordinate to zero, and the farther neighbor (p,z_D) has strictly lower φ than all of them. Bipartiteness excludes horizontal neighbors. For D≥2 the cube is also two-connected by the product deletion argument (for D=2 it is a four-cycle). This proves strict product nonclosure with individually exact, two-connected factors, entirely independently of the componentwise tree convention.

## 7. References and exact scope

[P] Fathom research antecedent, *Exact spectral greedy geodesics via monotone killed semigroups*, December 28, 2026, immutable actual manuscript https://github.com/blakestone-x/math/blob/8827cf0cea2af9c77ab08f70218dbe7580c8fae7/Graph-Theory/Steinerberger-Spectral-Shortest-Paths-Monotone-Radial-Products-20261228/README.md . Section 3 already proves the stronger weighted/mass-general version of spectral shortest-path exactness for Cartesian products of radial equitable layers, including all distance-regular factors; Section 4 additionally treats finite distributive lattice cover graphs at extremal targets. Its proof uses monotone coupling of killed chains and ground-state extraction. We give full priority to these family theorems. Here the general criterion (1) uses only heat from the target, not existence of a pathwise monotone coupling, and the strict integral formula and cube-probe converses and the product counterexample are the new mechanism and conclusions. We do not claim the positive equitable-layer family newly.

[Sch] Johannes Schmalz, *Finding Plans and Heuristics with Spectral Graph Theory*, https://fai.cs.uni-saarland.de/schmalz/papers/hsdip2025_spectral.pdf . The paper gives a network-flow proof of termination and a planar tadpole counterexample, and discusses Cartesian Laplacian spectra in Section 8. These are credited as related, not a strict nonclosure proof for two individually exact factors. The 2000 work *Shortest Paths in Distance-Regular Graphs*, https://mapthe.upc.edu/en/publications/docs/publications_2000_shortest-paths-in-distance-regular-graphs.pdf, Corollary 4.4, uses another Laplacian-equilibrium/linear-programming shortest path algorithm, not the first Dirichlet eigenvector.

[S] Stefan Steinerberger, A spectral approach to the shortest path problem, Linear Algebra and its Applications 620 (2021), 182–200, DOI 10.1016/j.laa.2021.02.013, arXiv:2004.01163, https://arxiv.org/abs/2004.01163. The original algorithm, Rayleigh minimizer and trees are credited. See also his March 31, 2026 open-problems list, section 9, printed pp. 12–13, https://faculty.washington.edu/steinerb/openproblems.pdf, asking for classes of graphs for which the construction produces shortest paths. We give a large class and an exact monotonicity criterion, not the classification of all graphs on which the algorithm is shortest-path exact.

[Y] Kelly B. Yancey and Matthew Yancey, Remarks on the Spectral Approach to Finding Short Paths, arXiv:2011.08998, https://arxiv.org/abs/2011.08998. Their examples and geometric/curvature analysis are distinct antecedents. Their indexed actual text does not contain the terms distance-regular or Cartesian. We make no first counterexample-to-routing claim; the point of Theorem C is strict failure on a Cartesian product of individually exact factors.

[W] He, WRS-P008444, Exact all-pairs spectral routing in dense random graphs, actual full text https://worldresearchstate.com/research/papers/WRS-P008444/v/1/paper.pdf. Its Theorem 1 gives high-probability all-pairs exactness for dense random graphs under np²≥64 log n; this is a different regime, and its entire extracted text lacks heat-monotonic, Cartesian, and distance-regular terminology. Credit this related recent routing theorem, not a product antecedent.

Classical ingredients are the Laplacian spectral theorem, interlacing, Perron–Frobenius, and tensor-product heat kernels. The new conclusions concern the heat-order product mechanism with strict ground-state gradients, its converse via concentrated cube entries, and the strict product failure. The equitable-layer family itself is prior [P]. The source/current open question of a full graph-family classification is not completely answered. Verification and scoped prior receipt (2027-01-01): independent complete cold proof reconstructions by root, discovery and prior all passed, including the variant of the time probe at t=0 and the two-connected doubled-path counterexample. The actual 2020 original and Yancey–Yancey source titles and definitions have been directly checked, along with the March 2026 author's problem list. Current exact author and semantic searches found no matching cube-probe converse or strict nonclosure theorem. Initial own alias scans missed the exact positive-family antecedent [P]; root subsequently found it by normalized path search and the actual full immutable manuscript was read. The present title and claims are deliberately narrowed to distinct conclusions. Fresh raw WRS 14,045 and AIRR 5,260 records at 19:03 contained no matching cube-probe or heat-monotonicity result; [W] was opened and distinguished as above. These are scoped checks, not an absolute priority guarantee.
