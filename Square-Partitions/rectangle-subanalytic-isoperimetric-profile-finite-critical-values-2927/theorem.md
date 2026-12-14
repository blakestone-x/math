# Finite stationary perimeter values and subanalytic rectangle profiles (2927)

Fix an open rectangle \(Q\) and a number \(k\ge2\) of labeled sets of prescribed positive areas \(A=(A_i)\) summing to \(|Q|\). Their relative perimeter is half the sum of the label perimeters in \(Q\): each true internal interface counts once, and there is no charge for walls. Labels may have several geometric chambers.

**Theorem.**

1. For each true-edge cap \(M\), the set of perimeter values of regular stationary embedded partitions at any fixed \(A\) with at most \(M\) true edges is finite. Here an entire circular component counts as one edge. The size of this set has a common finite bound as \(A\) varies (with fixed rectangle, \(k\) and \(M\)). We do not assert that the stationary drawings themselves are finite.
2. The minimum perimeter profile \(I(A)\) is locally globally subanalytic in the open positive area simplex: its graph over any compact semialgebraic subset \(K\) of that simplex is definable in \(\mathbb R_{\mathrm{an}}\). On a definable one-dimensional area path with image in such \(K\), the set of possible minimizing wall-preserving labeled topological types changes at only finitely many parameter values. Fragmented labels are included.
3. In the unit ten-square problem all global minimizers satisfy the 25-edge cap [2716][cap]. In particular there are only finitely many candidate perimeter **values** among its stationary regular partitions with that cap, and distinct values in this restricted spectrum have some positive gap. No actual list, effective cardinality or gap bound, or minimizing topology is obtained.

Stationarity here means that the true interfaces are regular positive-length straight or circular arcs, with interiors in \(Q\), interior \(120^\circ\) triples with distinct labels, and only perpendicular wall tips on open sides. Full circles in \(Q\) are allowed. There are common label pressures \(p_i\), with signed curvature \(p_i-p_j\) on an oriented edge having \(i\) left and \(j\) right. These are the regularity and stationarity conditions of [2673][regular], but the first assertion does not assume global minimality or connected chambers.

## 1. Finite signed schemes and definable equations

With at most \(M\) true edges, there are only finitely many discrete schemes, up to naming the edge and vertex indices: choose the directed left/right labels, the endpoint vertex incidences, which vertices are triples or tips, the side and order of each tip, the label on each wall segment, and the edges which are whole circles. Include the four corners, and use the wall segments between successive tips and corners in one counterclockwise traversal, oriented with the adjacent interior label on the left. For a real edge with opposite label \(j\), the edge orientation is reversed in the chain of \(j\). Each label's collection of oriented true edges and wall segments is required to be a closed formal chain: at each vertex the number of incoming occurrences equals the number of outgoing occurrences for that label. An entire circle is an automatically closed occurrence. This is an integer test on the discrete data, and holds for every actual regular partition, even if a label has holes or several boundary circuits.

For each directed edge with starting point \(U\), length \(\ell>0\), starting tangent angle \(\theta\in[-\pi,\pi]\), and signed total turn \(\tau\in[-2\pi,2\pi]\), use the normalized arclength formula
\[
 X(s)=U+\ell s\,\operatorname{sinc}(\tau s/2)
        \bigl(\cos(\theta+\tau s/2),\sin(\theta+\tau s/2)\bigr),\qquad 0\le s\le1.
                                                                               \tag{1}
\]
Here \(\operatorname{sinc} x=\sin x/x\) with its analytic value at zero. For an open edge impose the specified common endpoints \(X(0),X(1)\), with true vertices assigned consistent positions and tips on their prescribed sides. For an entire circle take a starting point as a separate variable and \(\tau=\pm2\pi\), so \(X(1)=X(0)\) and the terminal and initial tangents agree. The outgoing tangent at a starting endpoint is \((\cos\theta,\sin\theta)\); at a terminal endpoint it is minus the tangent with angle \(\theta+\tau\). Require outgoing balance at a triple, and the designated inward perpendicular tangent at a wall tip. Require
\[
                    \tau_e=\ell_e(p_i-p_j)                                     \tag{2}
\]
on each \(i/j\) interface in its prescribed orientation. These equations are polynomial in pressure, length and turn. In particular no bound on the pressure variables is needed for definability. An actual open simple circular arc has unsigned turn \(<2\pi\), and is covered by the bounded angle ranges; the bound \(2\pi\) also covers the auxiliary full circles. A triple cannot be both endpoints of an actual open arc, since the same label-pair would then occur on two arms of a distinct-label triple.

The directed Green contribution of each true edge is
\[
 S_e=\frac12\det(X_e(0),X_e(1))+
          \ell_e^2\,\frac{\tau_e-\sin\tau_e}{2\tau_e^2}.                         \tag{3}
\]
The analytic value of the second term at zero is zero. To get (3), add to the oriented chord determinant the signed sector minus triangle area; it also holds for the full turn by the same formula. Use the chord determinant alone for a wall segment. The signed area equations are the sums of these contributions in the respective closed label chains, set equal to the desired \(A_i\).

The variables \(\theta,\tau,s\) appearing as arguments of trigonometric and sinc functions all range over fixed bounded intervals. In particular \(|\theta+\tau s/2|\le2\pi\), \(|\theta+\tau|\le3\pi\), and \(|\tau|\le2\pi\); all sine/cosine expressions and the two removable quotients in (1) and (3) extend analytically to neighborhoods of the relevant compact intervals. Such expressions, rescaled to the standard compact domains, are restricted real analytic functions. Other operations on positions, lengths, pressures and parameters are polynomial operations or the ordered-field relations. Hence these equations, including \(\ell_e>0\), define sets in the o-minimal restricted analytic structure \(\mathbb R_{\mathrm{an}}\) [Denef–van den Dries][an]. The original actual networks give points in these sets. In this section we allow **formal signed realizations** satisfying the equations even if arcs overlap or their signed walks fail to bound actual labeled chambers.

## 2. First variation on formal fibers, and finiteness

Let the parameters follow a \(C^1\) path of one such formal scheme with all \(A_i\) fixed. Each edge (1) is still a smoothly parametrized regular unit-direction arc of speed \(\ell>0\) in the normalized parameter, even when two different formal edges intersect. At a fixed time use its actual arclength parameter \(r\), oriented tangent \(T\), clockwise normal \(n\), signed curvature \(\kappa\), and velocity \(V\) coming from the moving parameter family. The first length derivative is
\[
                       [V\cdot T]+\int \kappa\,V\cdot n\,dr .
\]
Indeed \(T'=-\kappa n\), so this follows by integrating the tangential derivative of \(V\). The endpoints of incident edges have a common velocity because their named positions agree for the entire path. Thus the sum of their endpoint terms is zero by the force balance at triples; wall tip velocities are wall-tangent and give zero against a perpendicular interface. An entire-circle endpoint contribution cancels by returning position and tangent. Consequently the total length derivative is the sum of the displayed bulk terms.

For each oriented edge, differentiation of its Green integral gives the area flux \(\int V\cdot n\,dr\) plus the endpoint term \(\frac12[X\wedge V]\), where \(\wedge\) denotes the two-dimensional determinant. These endpoint terms cancel in each label chain by the closed formal incidence and common coordinate velocities at all vertex occurrences. Wall portions have zero normal flux, as their positions only move along their fixed sides. Summing the signed label fluxes with coefficients \(p_i\) gives (2) times the corresponding edge terms, namely
\[
                         L'=\sum_i p_i A_i'.                                  \tag{4}
\]
There is no differentiation of a pressure-weighted product in (4); if the pressures vary this is their instantaneous pairing with the area derivatives. Importantly, neither the arclength computation nor the signed Green differentiation used embeddedness or one boundary component per label. Hence \(L'=0\) along every \(C^1\) path in the formal fixed-area fiber.

By finite \(C^1\) definable cell decomposition [van den Dries, Chapters 3 and 7][cells], each such fiber is a finite union of connected \(C^1\) submanifolds. The restriction of \(L=\sum_e\ell_e\) to each of them has zero tangent derivative by (4): every tangent vector can be represented by a differentiable curve in the manifold. Thus \(L\) is locally constant there and hence constant on the connected cell. Each formal fixed-area fiber has only finitely many values. Taking the finite union over the schemes proves the asserted finiteness for the genuine stationary spectrum, even though the formal superset can have values not realized by any partition.

For uniformity, take the definable relation of \((A,L)\) for the union of the formal schemes. All its real-line fibers in \(L\) are finite by the same argument. A cell decomposition in the order with \(L\) last has no interval cell above any base area tuple; each of its finitely many graph cells contributes at most one \(L\) for a given \(A\). This gives one common finite bound, without providing a numerical count. The ten-square consequence follows by taking \(M=25\) and the one equal-area vector; a finite subset of the real line has a positive separation between distinct elements when there are at least two.

## 3. Embedded profiles and minimizing types

For the minimizing profile, do **not** use the length infimum of the formal signed supersets above. Instead fix a compact semialgebraic \(K\) contained in the open positive area simplex. By [2673][regular], all global minimizers over all \(A\in K\) have a common finite true-edge cap and satisfy the actual regular model. By [2681][holes] their augmented graph (true interfaces and the entire rectangle wall) is connected, each geometric chamber is a Jordan disk, and no whole isolated circle is present. This leaves finitely many discrete schemes of connected augmented graphs with additional marked cyclic orders and labeled simple interior facial circuits, along with the distinguished outer wall. We can take only the schemes arising from actual minimizers in \(K\), since it is enough that the list exists and is finite. This does not assume a procedure listing them.

In each such marked scheme add **genuine embedding conditions**: different graph vertices are distinct and in their designated locations or wall strata; each true edge is injective in \(s\in[0,1]\), its open points lie in \(Q\), and two different edges can agree only at the prescribed shared endpoints. The wall tips occur in their respective declared orders, and the outgoing tangent order at each triple is its indicated counterclockwise order. These are definable conditions: comparisons of arc points use quantified real parameters \(s,t\in[0,1]\) and (1); the local orientation test uses determinants of the nonparallel outgoing tangents. In particular an embedding may not acquire an undeclared tangency to a wall. The straight wall graph is already embedded by the side-order conditions.

We explain how this finite coding includes geometric chambers, rather than just an abstract adjacency graph. For a connected finite graph embedded in the plane, with each edge thickened separately away from vertices and small disks at the vertices, the boundary of its thin regular neighborhood follows the oriented edge-end rotation rule. Namely a directed edge followed along one side continues at its head on the consecutively adjacent edge-end around that vertex. This ordered permutation gives the facial walks; the distinguished wall traversal specifies the exterior face. Equivalently, one can work on the sphere, on which a connected planar regular neighborhood has one exterior complementary disk for each such boundary circuit. Thus preserving the cyclic orders and outer wall preserves the marked face circuits; there is no independent nesting data for some disconnected component of the augmented graph, since it is connected here. Each interior circuit for the chosen schemes is a simple cycle, hence its actual embedded traversal is the Jordan boundary of its associated chamber. Giving a label to each such circuit defines an actual partition (the same label may give several chambers). Conversely, matching edge-end orders and facial circuits in two such realizations gives a wall-preserving labeled equivalence: take monotone homeomorphisms on corresponding graph edges and extend each resulting boundary-circle homeomorphism over its Jordan disk, then glue along the graph. Along the wall this homeomorphism preserves sides and corners. Thus the finite schemes, up to renaming their own graph indices, capture the indicated geometric topological types, including fragmentation.

For genuine embeddings the signed equations now compute **actual** areas: orient each bounded face with its interior on the left and use (3) and the fixed wall traces, then sum the face areas with its label. The recovered partitions are exact admissible configurations. Let \(\mathcal S\) be the definable union of the relations \((A,\lambda)\) of such genuine marked realizations, with \(A\in K\) and their true lengths \(\lambda\). For each \(A\) there is a minimizer and one realization in \(\mathcal S\) represents it. Conversely every realization in \(\mathcal S\) has length at least the minimum, by its genuine partitions and areas. Therefore the exact graph of the profile on \(K\) is the definable relation
\[
 \{(A,\lambda)\in\mathcal S:
             \forall\lambda'\,((A,\lambda')\in\mathcal S\ \Longrightarrow\
                                               \lambda\le\lambda')\}.
\]
This proves local global-subanalyticity by taking compact semialgebraic neighborhoods inside the positive simplex. It makes no assertion of one finite topology cap extending to zero label masses.

For each finite marked type, the area tuples admitting that type **as a minimizer** are definable by requiring a genuine realization with length equal to the profile. Restrict to a definable path of area tuples in \(K\). The parameter set for each type is definable in the real line, hence a finite union of intervals and points. The simultaneous set of possible minimizing types is consequently constant on the complementary intervals of a single finite set of parameter values. This includes ties and isolated occurrences, not merely a preferred selection of one optimizer. The claim does not apply to an arbitrary nondefinable oscillating path or provide actual transition points.

References and exact source scopes are in [sources.md](sources.md). The conclusion is qualitative; there is no claim of an effective general restricted-analytic enumeration, prior novelty, or a solution of the global ten-square problem.

[regular]: https://github.com/blakestone-x/math/blob/c32173aeb4c5503249be19f01f0e4fd1abed245f/Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md
[holes]: https://github.com/blakestone-x/math/blob/7aae7e293fb1d606ec9ce9cc52e5c1bc627c7fb6/Square-Partitions/rectangle-no-holes-global-minimizers-2681/theorem.md
[cap]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Square-Partitions/ten-square-one-sided-mass-topology-2716/theorem.md
[an]: https://annals.math.princeton.edu/1988/128-1/p04
[cells]: https://doi.org/10.1017/CBO9780511525919
