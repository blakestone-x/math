# Additive Euclidean approximation on the fixed nearest-neighbour cubic lattice

Blake Stone — January 1, 2027

## Abstract

We prove a structural transfer theorem in dimensions \(d\ge3\): whenever \(\mathbb R^d\) is at finite Gromov–Hausdorff distance from a uniform weighted graph, one can choose the graph topology to be exactly the ordinary nearest-neighbor integer lattice. Its positive edge weights are bounded above and away from zero, and its distances differ from Euclidean distances by a single additive constant on all lattice vertices. The proof is a uniformly local three-dimensional routing argument, not an assertion that a general coarse graph map is a straight geometric embedding. A positive-length degree-three gadget preserves the source graph distances up to a constant; finitely many local route patterns are then realized in a common lattice refinement. An expensive weight on unused lattice edges prevents accumulation of additive shortcut errors. Applying the transfer theorem to the preceding Euclidean three-space graph construction gives an affirmative additive fixed-topology cubic-grid analogue of the Squishy Grid Problem. The planar fixed-topology problem is not solved by this argument.

## 1. Statements

Let \(\operatorname{Grid}_d\) have vertex set \(\mathbb Z^d\) and edges exactly between points whose difference is a standard signed coordinate vector. Write \(d_w\) for its shortest-path metric when its edges are assigned positive weights \(w\).

**Theorem A (fixed-topology transfer in dimension at least three).** Let \(d\ge3\). Suppose there exists a connected graph \(G\) of uniformly bounded degree and positive edge lengths bounded above and away from zero, and an additive approximation map \(\iota:V(G)\to\mathbb R^d\) with coarsely dense image and a constant \(C\) such that
\[
      |d_G(v,w)-|\iota(v)-\iota(w)||\le C
               \quad(v,w\in V(G)). \tag{1}
\]
Then there are constants \(0<\delta\le B<\infty\), \(C'<\infty\), and a weight function on \(\operatorname{Grid}_d\) with every weight in \([\delta,B]\), such that
\[
      |d_w(x,y)-|x-y||\le C'
                       \quad(x,y\in\mathbb Z^d). \tag{2}
\]
The converse is immediate since the grid itself is uniform and its vertices are a Euclidean net. Consequently the two existence questions are equivalent for each dimension \(d\ge3\).

**Theorem B (the cubic grid).** For \(d=3\), such a weight function exists. This follows from Theorem A and the companion theorem answering the Burago–Ivanov R³ question by a uniform abstract weighted graph.

The graph metric in (1) and (2) is on vertices. The geometric edge realization is at bounded distance from its vertex set and makes no difference to the finite-Gromov–Hausdorff-distance premise. We do not assert that the weights equal the geometric lengths of the drawn segments, nor that the planar (\(d=2\)) transfer holds. Routing without unwanted intersections uses \(d\ge3\).

## 2. A positive-length degree-three replacement

We prepare the source graph for realization inside a nearest-neighbor lattice without relying on zero-weight identifications. Let its original maximum degree be \(D_0<\infty\) and its edge lengths lie in \([\delta_0,B_0]\), \(\delta_0>0\). Loops can be dropped, and among multiple edges with the same pair of endpoints keep a shortest one. The degree bound ensures there is a minimum among the finitely many such edges; these operations leave the vertex metric unchanged. Thus assume the source graph is simple.

Choose an integer \(h\ge1\) with \(2^h\ge\max(1,D_0-1)\), put
\[
      e=\delta_0/(20h),\qquad c=3he,\qquad L=2he+c=\delta_0/4.
 \tag{3}
\]
At a vertex \(v\) of degree \(s\), replace it by the following finite graph. For each incident edge \(i\in\{1,\ldots,s\}\), take a disjoint full binary tree of height \(h\) rooted at a port \(p_i\); the tree's edges all have length \(e\). In tree \(i\) label a distinct leaf for each other index \(j\ne i\), which is possible by the choice of \(h\). For every unordered pair \(i,j\), join the leaf in tree \(i\) labelled \(j\) to the leaf in tree \(j\) labelled \(i\) by a connector edge of length \(c\). Unused leaves are simply dangling. The graph is connected (if \(s=1\) the only tree suffices). Every two different ports in that gadget have distance exactly \(L\): the path using their single connector has length \(2he+c=L\), while any path using at least two connectors has length at least \(2c>L\). A path connecting the distinct trees must use a connector, and if it uses precisely one it must be their designated connector and traverse the tree-to-leaf distances \(he\) at both ends. This proves exact equality. The gadget has uniformly bounded cardinality and diameter because \(D_0,h,e,c\) are fixed constants.

Each old edge joins its designated ports in the two new endpoint gadgets, with new length equal to its old length minus \(L\). This length is at least \(3\delta_0/4>0\). The resulting graph \(G'\) is connected, has maximum degree three (each port has its two binary-tree children and its one external edge; internal tree vertices have degree three; used leaves have degree two), and all its edge lengths still lie in a fixed positive compact interval.

Pick one reference port in each gadget. We check additive preservation of distances between these reference ports. A path of \(N\ge1\) original edges without immediate backtracking gives a path between the corresponding reference ports with length at most
\[
        \sum_{i=1}^N(\ell_i-L)+(N-1)L+2L
        =\sum_{i=1}^N\ell_i+L .
\]
The intervening distinct ports cost exactly \(L\); the two endpoint reference-port corrections are at most \(L\) each. This gives \(d_{G'}(p_v,p_w)\le d_G(v,w)+L\) using an original shortest path. Such paths exist because graphs with bounded degree and a positive lower edge-length bound have only finitely many vertices within each bounded path-metric ball.

Conversely consider a shortest path in the replaced graph between the reference ports of distinct original vertices \(v,w\). It is a simple path since all edge lengths are positive, and its sequence of \(N\ge1\) external edges projects to a walk from \(v\) to \(w\) in the original graph. Consecutive external edges cannot be the same original edge with reversed direction: that would repeat their corresponding port, contradicting simplicity. Therefore at every intermediate gadget the two ports are distinct and its intervening path costs at least \(L\). The endpoint corrections cost nonnegative amounts, so the modified path has length at least
\[
       \sum_{i=1}^N(\ell_i-L)+(N-1)L
             \ge d_G(v,w)-L .
\]
Hence reference-port distances differ from the old graph distances by at most \(L\). For equal original vertices the comparison is trivial. Arbitrary new vertices lie within a uniformly bounded gadget diameter of their reference port. Mapping all gadget vertices to the old image \(\iota(v)\) proves for \(G'\) the same property (1), with a possibly larger additive constant and still coarsely dense image. Denote its map by \(\iota'\), its additive error by \(C_1\), and its positive upper and lower edge-length bounds by \(B_1,\delta_1\).

This explicit gadget avoids the unjustified assumption that splitting a high-degree vertex into a positive-length tree automatically preserves all additive distances. Its pairwise port distances are deliberately exact, and their cost is removed from each old external edge.

## 3. Bounded-range local combinatorics

The graph \(G'\) and map \(\iota'\) have two uniform finiteness properties. First, the image displacement of an edge is at most \(B_1+C_1\) by (1). Second, the number of graph vertices with images in any unit cube is uniformly bounded: relative to any one such vertex all others have graph distance at most \(\sqrt d+C_1\). A graph of bounded degree and minimum edge length \(\delta_1\) has uniformly bounded vertex counts in path-metric balls of this fixed radius (count paths of at most \(\lfloor(\sqrt d+C_1)/\delta_1\rfloor\) edges). Denote a common cube bound by \(J\).

Partition \(\mathbb R^d\) into half-open integer unit cubes, labelled by their lower corner \(z\in\mathbb Z^d\), so every image point has exactly one assigned home cube. In each cube label its at most \(J\) graph vertices by distinct labels in \(\{1,\ldots,J\}\). Home cubes of the endpoints of an edge have index distance in the max norm at most some fixed integer \(A\), because their image displacement is bounded.

Orient each graph edge arbitrarily for the purpose of routing (the final edge remains undirected). Its coarse cube route moves from its initial home cube to its final home cube by changing the first coordinate monotonically, then the second, and so on through dimension \(d\). It visits at most \(dA+1\) cubes, never repeats a cube, and consecutive visited cubes share a face. An edge with both endpoints in the same cube has the one-cube route. Every cube visited by any route is within max-norm index distance \(A\) of that route's initial cube. As there are at most \(J\) vertices per cube, each degree at most three, there are at most
\[
                  3J(2A+1)^d
\]
routes visiting any given cube. The same bound suffices for the number of routes crossing any one of its faces. These constants are uniform over the entire infinite collection, without any periodicity assumption.

Let \(Q=3J(2A+1)^d\), increased if necessary by one. On each unit cube face reserve \(Q\) different rational port positions in its relative interior. Choose these positions in the same tangential coordinates for the corresponding faces of adjacent cubes, so the positions agree exactly on their common face under the translations. For example choose any fixed ordered rational list of \(Q\) points of the face's open \((d-1)\)-cube, with the standardized increasing order of the coordinate axes excluding the face-normal axis. For each common face assign its crossing routes distinct port numbers, using the same choice from the two neighboring cubes. There are also \(J\) distinct reserved rational interior vertex positions in each cube, one per possible local vertex label.

An edge route now determines within each visited cube one connection between two reserved terminals (vertex positions or face ports). A transit cube's connection joins its two face ports; at its first or last cube it joins an interior vertex position to a face port; a route staying in one cube joins its two interior vertex positions. Every face port has at most one local connection in each cube; at each occupied interior vertex position the number of local connections is at most three. Multiple connections at the same interior terminal are exactly the connections for incident source edges. The number of possible local incidence patterns involving this fixed finite collection of terminals and degree bounds is finite. The individual graph is infinite, but there are NOT infinitely many combinatorial local routing problems.

## 4. Uniform disjoint routing of every local pattern on one lattice refinement

We prove the elementary geometric routing assertion used here.

**Routing lemma.** In an integer unit \(d\)-cube, \(d\ge3\), fix finitely many rational terminal positions in the interior and in the relative interiors of its faces, where any desired interior terminal has at most three incident connections and any boundary terminal at most one. For any of the finitely many incidence patterns of these connections (with distinct endpoints for an edge), the connections can be realized by paths on one COMMON sufficiently fine cubic lattice refinement, inside the cube. Distinct paths share no vertex or edge except an intentionally shared interior terminal, and boundary terminals are the only boundary points used. The common refinement can be chosen to work for all the patterns, preserving all terminal coordinates. Each path has a uniformly bounded number of fine-grid edges.

**Proof.** First give a rational polygonal routing in the continuous cube for each pattern. Reserve short disjoint rational coordinate-line stubs from each boundary terminal in its inward normal direction. The boundary points lie in the relative interiors of faces, so collars sufficiently short avoid all other stubs and terminals. At each occupied interior terminal with at most three incident connections, reserve short stubs along distinct coordinate directions, for example positive directions of the first three axes as necessary. Since the finitely many terminal positions are distinct, these can be chosen disjoint except for the shared endpoint at their own terminal and disjoint from the boundary collars. Their interior tips are all distinct. Assign each connection its corresponding two stub tips.

Connect these tip pairs one at a time by polygonal arcs within the open cube. Suppose a pair of tips is \(x,y\). Take an intermediate rational point \(z\) in the open cube and use the two segments \([x,z]\), \([z,y]\). Choose \(z\) to avoid the finite union of proper affine subspaces described next. Each previously drawn connection consists of finitely many segments; the reserved stubs form another finite set of obstacle segments. For a fixed obstacle segment not containing \(x\), the set of all \(z\) for which \([x,z]\) meets it is contained in the affine span of \(x\) and that obstacle segment, of dimension at most two. If the obstacle contains \(x\) (the stub ending there), intersection at \(x\) is intended, and the set of \(z\) causing a further intersection is contained in its affine line, again proper. The same argument applies to segments starting from \(y\). Avoid also the line through \(x,y\) and any other reserved tip points (the latter can be treated as singleton obstacles). Since \(d\ge3\), a finite union of affine subspaces of dimension at most two (and of lines) has empty interior and cannot prevent the choice of a rational point in the open cube. Then the two connecting segments avoid all obstacles except the intended endpoints, and meet each other only at \(z\) because they are noncollinear. The open cube is convex, so the connecting segments remain inside it. This yields a rational polygonal route between the two terminal positions, including their own stubs. Proceeding through the finite pattern constructs all required routes. The central polygonal arcs (between stub tips) are disjoint compact sets, avoid all other reserved stubs, and have positive distance from the cube boundary. Distinct stubs are disjoint except at their intentionally common interior terminal.

We next pass to a fine cubic grid. Any straight segment between two mesh vertices admits a monotone staircase grid path lying within \(O_d(\text{mesh spacing})\) of the segment: follow the order in which the linear segment crosses coordinate grid values, making the corresponding signed coordinate step, breaking simultaneous events arbitrarily. At every path vertex the coordinatewise distance to the relevant segment point is at most one mesh unit, since it differs only by rounding each currently moving coordinate to an adjacent grid value. Its edges have the same uniform neighborhood bound up to another mesh unit. Applying this construction to each segment of a polygonal arc yields a possibly non-simple grid walk within that neighborhood; loops can be erased without moving any vertices or changing endpoints. The reserved axis-aligned stubs themselves are realized exactly when their rational endpoints are mesh vertices.

For a fixed pattern, choose the mesh with all rational polygonal vertices on it and small enough that the digitized central arcs avoid one another and every OTHER connection's stubs, and remain strictly inside the cube. This is possible by the positive distances of the finitely many disjoint compact sets above. Near its own stub tip an approximate central route could overlap its own stub, but concatenating the stub and route and erasing loops within that connection yields a simple path with the prescribed terminal endpoints. It does not create any unwanted intersection with other connections, since its own stubs were disjoint from those connections except at intended interior terminals. In particular neighboring stubs at a common vertex remain disjoint off that terminal, and all boundary collars reach only their prescribed port.

Finally there are finitely many incidence patterns. Take a common denominator of all their finitely many rational polygonal vertices (including terminal positions and stubs). Refine that integer denominator sufficiently that the mesh spacing satisfies the finitely many separation requirements just obtained. Use the appropriate digitized pattern in each cube. Every path is simple in a finite unit-cube grid of this fixed refinement, so its number of grid edges is bounded by a common finite integer. This proves the routing lemma. \(\square\)

The lemma applies in every home or transit cube with the terminals and incidence patterns of Section 3. Use the same global mesh \(M^{-1}\mathbb Z^d\), where the positive integer \(M\) is the common denominator/refinement furnished there. Translate each local routing to the corresponding integer cube. On a shared face, the matching reserved port has precisely the two local path pieces for the same edge (one from each side). No other part of a route touches the face; stubs point inward into their own cube. Thus the paths concatenate correctly across faces. Distinct abstract graph edges produce disjoint grid paths except for shared original designated vertex positions. Each abstract edge visits at most \(dA+1\) cubes, never repeats a cube, and its local pieces are simple and meet only at their successive matching face ports. Consequently it is represented by one simple grid path of uniformly bounded number of edges.

The union of these grid routes is a graph \(\widetilde G\) on the refined lattice, a subdivision of \(G'\): there are exactly the intended vertex intersections, and no crossing shortcuts between different abstract edges. This is a topological subdivision constructed explicitly by the routing lemma, not a presumed straight embedding of the original weighted graph.

## 5. Weight the routed core without changing its metric

For each abstract edge of \(G'\) of length \(\ell\), suppose its routed path has \(N_\ell\) grid edges. Give each of those grid edges weight \(\ell/N_\ell\). Because the paths with positive numbers of edges have a common finite bound \(N_\ell\le N_0\), and the abstract lengths lie in \([\delta_1,B_1]\), all these weights lie in
\[
                   [\delta_1/N_0,\ B_1].
\]
They are strictly positive. No assignment conflicts occur, since distinct routed edges share no grid edge. The subdivision's distances between designated graph vertices are EXACTLY the old \(G'\) distances: an abstract walk becomes a routed walk of equal length, and any routed path between designated vertices traverses entire abstract edges once intermediate degree-two nonterminal vertices are suppressed (a positive-length immediate reversal can be removed). This proves the equality in both directions.

Each designated grid position lies within \(\sqrt d\) of its original \(G'\) image, since it lies in the assigned unit home cube. Thus these vertices remain coarsely dense and satisfy an additive approximation of the form (1) in their actual Euclidean grid positions, with error increased by at most \(2\sqrt d\).

Every subdivision vertex is also within a uniformly bounded distance of some designated endpoint both metrically and geometrically. Its routed distance to that endpoint is at most the abstract upper edge-length bound \(B_1\). Geometrically its visited cube is within max-norm index distance \(A\) of the initial home cube, hence within a fixed Euclidean distance of the designated endpoint (two unit-cube diameters plus \(\sqrt d A\) certainly suffice). Consequently triangle inequalities transfer the additive distortion bound to ALL core vertices. There exists a fixed \(C_2<\infty\) such that
\[
     |d_{\widetilde G}(p,q)-|p-q||\le C_2
                   \qquad(p,q\in V(\widetilde G)).
 \tag{4}
\]
The core vertex set is coarsely dense in \(\mathbb R^d\), already because of its designated vertices. All steps in this comparison use actual vertex positions on the refined grid; arbitrary geometric edge curvatures or extrinsic lengths no longer enter.

## 6. Fill the fixed nearest-neighbor topology without new shortcuts

Take now the ENTIRE nearest-neighbor graph on \(M^{-1}\mathbb Z^d\). Preserve the weights just assigned to the routed-core edges. Give every other nearest-neighbor edge one common large positive weight
\[
                     B_2\ge M^{-1}+C_2+1.
\]
The graph is now exactly the fixed ordinary nearest-neighbor mesh topology, with all weights bounded above and below by fixed positive constants.

We prove its lower additive distortion even though unused edges introduce arbitrarily many new routes. Any path in the filled graph can be split into maximal segments of core edges and intervening segments of unused edges. For every core-edge segment, both endpoints are core vertices, and (4) bounds its cost below by their geometric distance minus \(C_2\). An intervening segment of \(m\ge1\) unused edges has cost \(mB_2\); its geometric endpoint distance is at most \(m/M\), so its cost is at least that geometric distance plus \(C_2\). Initial and final unused segments, if any, have at least their geometric endpoint distance as well. If there are \(s\ge1\) core portions, there are at least \(s-1\) intervening unused portions. Summing the bounds and applying the Euclidean triangle inequality proves that the full cost is at least the geometric distance between the original endpoints minus \(C_2\), independently of the number of portions. If the path uses no core edge at all, its cost is at least geometric distance directly. Taking the infimum proves the required global lower bound for every grid pair. In particular the expensive edges do not allow small local deficits in (4) to accumulate into a large shortcut.

For the upper bound take arbitrary grid points \(x,y\). Core coarse density supplies core vertices \(p,q\) within a fixed Euclidean distance \(R_0\) of them. A nearest-neighbor mesh path from \(x\) to \(p\) uses exactly \(M\|x-p\|_1\) edges in the full mesh topology, hence at most \(M\sqrt d R_0\); its cost is bounded by a fixed constant because all filled weights are bounded above. The same holds from \(q\) to \(y\). Between \(p,q\) use the routed core metric (4), of length at most \(|p-q|+C_2\). The resulting full path cost is at most \(|x-y|\) plus another fixed constant, since \(|p-q|\le |x-y|+2R_0\). Thus the filled grid distance approximates Euclidean distance additively for all lattice vertices.

Finally multiply all coordinates and all graph edge weights by \(M\). The resulting vertex set is exactly \(\mathbb Z^d\), its edge topology is exactly the nearest-neighbor topology with coordinate step one, weights remain bounded above and away from zero, and the additive distortion bound scales by the same fixed factor \(M\). This is (2), proving Theorem A. Theorem B follows from the companion R³ graph theorem.

## 7. Primary question and scope

Dmitri Burago and Sergei Ivanov, *Uniform approximation of metrics by graphs*, Proc. Amer. Math. Soc. **143** (2015), 1241–1256, DOI 10.1090/s0002-9939-2014-12299-4, https://arxiv.org/html/1210.2435v2 . The original problem concerns arbitrary bounded-degree, positively weighted graphs, with additive Euclidean discrepancy; their Theorem 1 proves the planar case for a non-nearest-neighbor abstract weighted graph. The accompanying discussion mentions reducing degrees and rearranging vertices onto an integer lattice, but does not impose the fixed nearest-neighbor topology. The present explicit positive-length port gadget and finite-pattern routing prove that stronger topology transfer in every \(d\ge3\) assuming an initial additive graph approximation.

Burago–Chen–Lu–Qiu, *Some open problems of geometric origin*, Groups Geom. Dyn. **20** (2026), 1245–1270, DOI 10.4171/GGD/1020, Section 3, explicit Question (1), https://ems.press/content/serial-article-files/54803 , asks the three-dimensional additive graph problem. The companion R³ theorem, Blake Stone, *A uniform graph at finite Gromov–Hausdorff distance from Euclidean three-space*, https://github.com/blakestone-x/math/blob/ba9a0b67f8dd5fd707006b0a29520f1e0d56bde1/Geometry/BuragoIvanov-UniformGraphApproximation-EuclideanThreeSpace-CurvedKinkDiscrepancy-20270101/paper.md , answers it; the present result is its distinct fixed-topology consequence. The transfer itself is independent of that companion and applies to any initial graph satisfying (1).

Zixi Cai, Kuowen Chen, Shengquan Du, Arnold Filtser, Seth Pettie and Daniel Skora, *The Squishy Grid Problem*, SoCG 2026, DOI 10.4230/LIPIcs.SoCG.2026.27, https://drops.dagstuhl.de/storage/00lipics/lipics-vol367-socg2026/html/LIPIcs.SoCG.2026.27/LIPIcs.SoCG.2026.27.html . This actual primary paper asks the fixed nearest-neighbor PLANAR integer grid question, and distinguishes multiplicative convergence, subpolynomial additive error and constant additive error in Section 1. It credits Burago–Ivanov's additive planar graph with a different, nonplanar topology. The cubic theorem above achieves the strongest constant-additive regime for the dimension-three analogue with positive uniformly bounded weights, but the routing uses \(d\ge3\) in an essential way and does not answer their planar fixed-grid question. We do not address the random independent-edge model.

The proof uses only standard elementary graph-metric and general-position ideas in the routing; the claimed transfer is the exact preservation of bounded degree, positive bounded edge weights and an additive metric error under the FIXED cubic topology. No efficiency bound, numerical optimal error constant, or higher-dimensional Euclidean approximation theorem beyond the conditional transfer is asserted.

The planar fixed-topology constant-additive problem, explicitly distinguished in the SoCG source and its Section 5 Conjecture 13, remains outside this theorem.
