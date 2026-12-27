# The contact cost of rigidity with small bond extensions

*Working theorem and proof, 27 December 2026. Independent mathematical review and priority checks remain open.*

## Main result

Arrange $n$ labeled balls of diameter one in free three-dimensional space. Distinct centers must have separation at least one. Every pair at separation one is an original contact. Let $m$ count those unordered pairs and write $e=m-n$. Exact rigidity means no continuous motion from this configuration, keeping all contacts at unit length and avoiding overlaps, can change its shape.

During a **tolerance test**, allow every original contact to have length in $[1,1+\delta]$, keep the hard-core constraint for all pairs and consider all continuous motions starting at the given configuration. New contacts need not stick. Define $A(P,\delta)$ as the supremum over reachable configurations of the maximum center displacement after the best common translation and proper rotation. Thus the best alignment is chosen separately for each configuration. This is a kinematic model, with no claim about stiffness, energy, stress or thermal probabilities.

Fix a target $0<\rho\le (\sqrt2-1)/3$. Let $a$ count the initially noncontacting pairs at distance strictly below $1+3\rho$. For given $n,D,\delta$ consider exactly rigid clusters with original center diameter at most $D$ and $A(P,\delta)\le\rho$.

**Proposed theorem.** For sufficiently large $n$ (depending on $\rho$), $D\ge C n^{1/3}$ and $0\le\delta\le c\rho n^{-1/3}$ with suitable absolute positive constants, both minima obey
$$
\min_{a=0} e \quad\asymp\quad \min (e+a)
\quad\asymp\quad
\max\left\{\sqrt n,\ \frac{n}{D},\ \frac{n\sqrt\delta}{\rho}\right\}. \tag{1}
$$
Here $\asymp$ denotes two-sided bounds by absolute constant multiples. **Section 7 proves the same orders even if the clusters are allowed small true flexes and exact initial rigidity is dropped.** The first minimum requires a gap between contacts and other pairs. The second charges an additional unit for each near pair in lieu of that requirement. The lower bound for the last term in (1) on **contacts alone** has not been proved for arbitrarily small gaps.

At the other extreme $\delta>4\rho/(n^{1/3}-1)$ makes the movement requirement impossible, whatever the number of contacts. Indeed all centers can dilate uniformly by $1+\delta$. If the initial diameter is $d$, the displacement of some center after alignment is at least $\delta d/2$. Volume comparison in a ball of radius $d+1/2$ about one center gives $d\ge(n^{1/3}-1)/2$.

For example, with unrestricted diameter and fixed $\rho$, the contact excess for separated noncontacts has order $\sqrt n$ for $\delta\lesssim n^{-1}$, then order $n\sqrt\delta$ up to a small multiple of $n^{-1/3}$. If $\delta$ is a sufficiently small constant times $n^{-1/3}$, the latter exponent is $5/6$. The constant at the feasibility boundary is unresolved.

## 1. Long chains force motion

For $n\ge4$ exact rigidity implies connectivity and minimum contact degree at least two. A disconnected component could move, and a leaf could swivel, preserving all strict gaps for a short time. A degree-two vertex must have opposite neighbors. Otherwise it can swivel on their circle of intersection, changing a distance to a remaining center unless all remaining centers lie on the neighbors' axis. In that exceptional case the two extreme remaining centers must both touch the swiveling ball by minimum degree two. They are separated by at least $n-2\ge2$, excluding an off-axis common neighbor.

Suppress every degree-two vertex. The maximal chains are straight and cannot form a closed cycle. Every remaining branch has degree at least three. There are $b\le2e$ branches by summing degree minus two, hence $b+e\le3e$ links, each with endpoint distance equal to its original number of edges. This already gives $m\le3eD$.

Let $d$ be the true diameter, realized at branches since strict midpoints cannot maximize distance. Project the endpoints onto the diameter axis. The projections of the unit links must cover the whole diameter interval. Otherwise choose a cut in the uncovered part avoiding branch projections. Translate all branches to one side a small distance toward the other side along the axis. Every crossing link strictly shortens, since it crosses the cut with nonzero projection. Each such link contains at least two bonds. For a link of length $k$ align the first $k-2$ bonds along the new chord and tilt the last two unit bonds symmetrically to close the remaining gap. The tilt tends to zero at the starting position, with a continuous perpendicular direction chosen locally. Translate each noncrossing chain with its ends. All old noncontacts have strictly positive slack and stay separated for sufficiently small translations. The original diameter pair changes distance, contradicting rigidity. If $u$ is the number of unit links, then $u\ge d$, so
$$
n+e\le u+(3e-u)d\le(3e+1)d-d^2\le(3e+1)^2/4.
$$
In particular $e=\Omega(\sqrt n)$.

Mark both endpoints of every near pair counted by $a$, subdividing the suppressed chains at any newly marked interior vertices. There are at most $3e+2a$ segments. A longest one has $k\ge m/(3e+2a)$ edges. Give its $j$th vertex a perpendicular displacement
$$
t\min(j,k-j)\,v,\qquad j=0,\ldots,k,
$$
where $v$ is one fixed perpendicular unit vector. Increase $t$ from zero up to $\sqrt{2\delta+\delta^2}$ or until the maximum offset reaches $5\rho/2$, whichever comes first. Lengths of moving bonds lie in the allowed interval. Interior vertices have no other contacts. Distances within the segment cannot decrease, and each moving center started at least $1+3\rho$ from every outside nonneighbor.

An offset $h$ at a middle vertex forces a displacement at least $h/2$ after any rigid alignment. That vertex originally interpolated the endpoints affinely. After displacement its deviation from the same interpolation is $h$, bounded by the vertex error plus a convex combination of the endpoint errors. Robustness therefore requires
$$
\lfloor k/2\rfloor\sqrt{2\delta+\delta^2}\le2\rho.
$$
When $\sqrt\delta\le\rho$ this implies $e+a=\Omega(n\sqrt\delta/\rho)$. The smallness condition follows in the stated range for sufficiently large $n$. This completes the lower bounds.

## 2. The construction

Here is a quantitative lemma giving the upper bound. Its two scales separate the local shortening of a long row from the global motion of the frame.

**Frame lemma.** Choose $L=s^2$ with $s$ even, $L$ larger than an absolute constant and $L\le\sqrt n$. Put $M=\max\{L,n^{1/3}\}$. There is an exactly rigid cluster of precisely $n$ balls, with $a=0$, diameter $O(M)$, and $e=O(n/L)$, satisfying
$$
A(P,\delta)\le C_1(M\delta + L\sqrt\delta) \tag{2}
$$
whenever $L\sqrt\delta\le1$ and $(M/L)^2\delta\le c_1$, for absolute positive constants $C_1,c_1$.

Use unit basis vectors $a_1,a_2,a_3$ with all pairwise angles $60$ degrees and integer coordinates relative to them. The squared norm of $(x,y,z)$ is
$$
[x^2+y^2+z^2+(x+y+z)^2]/2.
$$
This is a positive integer away from zero. Exactly twelve lattice differences have length one and every noncontact is separated by at least $\sqrt2$.

At a lattice site $v$ put the two blocks, including all their vertices,
$$
T(v)=v+\{0,a_1,a_2,a_3\},\qquad
O(v)=\{v+a_i:1\le i\le3\}\ \cup\ \{v+a_i+a_j:i<j\}.
$$
The second expression denotes the union of the three translated basis points and the three translated pair sums. These blocks are a regular tetrahedron and a regular octahedron sharing a face. Moreover $O(v)$ and $T(v+a_i)$ share a face. Hence any connected set of sites using coordinate steps produces a rigid frame. Coincident vertices from different blocks are included just once.

**Dimensions.** When $n<L^3$ use one level interval $h=1$ and transverse side $R=s\lceil 3\sqrt{n}/L\rceil$. Otherwise use $q=\lceil2n^{1/3}/L\rceil$, $h=q$, $R=qL$. In both cases $s$ divides $R$, $R\ge s$, $R+hL=O(M)$ and $hR^2=\Theta(n/L)$.

**Plates and beams.** At heights $0,L,\ldots,hL$ install every site in the square $0\le x,y\le R$. At each transverse pair of multiples of $s$, install the full vertical line of sites from $0$ to $hL$. The sites include the blocks just defined. These plates and beams alone suffice when $h=1$.

For $h>1$, view the domain as $q^3$ coordinate cubes of side $L$. Add staircases of sites to brace all face diagonals with direction $a_1-a_3$ or $a_2-a_3$ in this grid. For example, to join $(i+L,j,k)$ to $(i,j,k+L)$ with $i,j,k$ multiples of $L$, repeat the steps $-a_1,+a_3$ exactly $L$ times. The sites at each second step lie along a straight chain of unit contacts in direction $a_3-a_1$. The intermediate sites give the face-glued support. The horizontal diagonals in direction $a_1-a_2$ are already present in the plates.

The site count is at most a constant times
$$
(h+1)(R+1)^2+(hL+1)(R/s+1)^2 + \mathbf{1}_{h>1}q^2(q+1)L.
$$
Omit the final term in the one-interval case. This is $O(hR^2)=O(n/L)$ since $s^2=L$. Each site contributes at most seven balls. Thus the frame fits when $L$ is large enough.

**Rows and exact size.** In each level interval starting at $z_0$, choose even $x,y$ in $[0,R]$, neither a multiple of $s$. A vertical row from $(x,y,z_0+1)$ to $(x,y,z_0+L)$ has both ends in the frame. Its $L-2$ interior vertices are fresh. All spine and staircase blocks have at least one transverse coordinate congruent to 0 or 1 modulo $s$ and the plates extend upward only one step. Different rows have no interior-to-interior contacts, by the norm formula. A row is rigid once its endpoints are fixed by equality in the triangle inequality.

The total capacity in new sites is $hR^2(1/2-1/s)^2(L-2)$, which exceeds $n$ for sufficiently large $s$ since $hR^2L\ge8n$. Use as many complete rows as fit, then add fewer than $L$ padding sites $(i+1,j+1,-1)$ with distinct $(i,j)\in[0,R-1]^2$. Each completes a tetrahedron on $(i+1,j,0),(i,j+1,0),(i+1,j+1,0)$. There are enough choices because $R^2\ge L$. All contacts except those incident to frame or padding vertices are internal to rows and number at most the number of row interiors. The degree bound twelve and $L\le\sqrt n$ give $e=O(n/L)$. Coordinate spans bound the diameter by $2R+hL+4=O(M)$.

## 3. Quantitative stability of the frame

All estimates hold at every time along any admissible motion. Hidden constants in this section depend only on the fixed local shapes. Write $f(p)$ for the current position of the vertex initially at $p$.

**A local estimate.** For a tetrahedron or regular octahedron with original side length $b$, changing its edge lengths by at most $b\eta$ along a continuous path from the reference, for sufficiently small $\eta$, leaves its vertices within $O(b\eta)$ of a common proper rigid motion. To see this, scale to unit size. The derivative of the edge-length map is injective modulo rigid motions. This is elementary for a tetrahedron by the Gram matrix of its three edges from one vertex. For an octahedron take vertices $\pm e_i$ in orthonormal coordinates, with velocities $A_i\pm B_i$. Equate the four coefficients in the sign variables in
$$
(\sigma e_i-\tau e_j)\cdot(A_i-A_j+\sigma B_i-\tau B_j)=0
\quad(i\ne j,\ \sigma,\tau\in\{-1,1\}).
$$
The linear coefficients force all $A_i$ equal. The other coefficients force $e_i\cdot B_i+e_j\cdot B_j=0$ and $e_i\cdot B_j+e_j\cdot B_i=0$. Thus the diagonal entries vanish and the matrix with columns $B_i$ is skew. The inverse function theorem after fixing a triangular face as a coordinate gauge gives the claimed local estimate. More explicitly, fix the first vertex at the origin, a second on a positive axis and a third in a chosen half-plane. On the boundary of a sufficiently small closed neighborhood in this gauge, the largest edge error has a positive minimum. A continuous path with smaller error cannot exit this neighborhood. This handles possible distant realizations.

When two blocks share a triangular face, their fitted rotations differ by $O(\eta)$, since the rotations agree to this accuracy on two independent unit directions and hence on their cross product. Along a path of $r$ blocks, rotation drift is $O(r\eta)$. After fitting the first block, positions at the far end have error $O(br^2\eta)$ by summing the increments along the path. The same bounds apply to any union reachable in $r$ steps. In particular, a patch of diameter $O(r)$ in block steps has a common rigid approximation of error $O(r^2\delta)$ at the fine scale $b=1$.

**An axial estimate.** Suppose $k$ unit contacts in a straight line have support in a fine block patch of radius $O(k)$, with consecutive edges belonging to blocks at bounded step distance. Use the first block rotation for alignment. Each deformed edge differs from its original direction by $O(k\delta)$, and its length is between one and $1+\delta$. For its displacement vector $w$ and the aligned unit direction $u$, the identity $2u\cdot w=|w|^2+1-|w-u|^2$ gives a projection at least $1-O(k^2\delta^2)$. Consequently the chord length lies between $k-O(k^3\delta^2)$ and $k(1+\delta)$. All the braced straight lines used here satisfy the support requirement. For a diagonal staircase the endpoints of each diagonal step belong to the tetrahedron at the intermediate site.

**Global alignment of the frame.** For $h=1$ any two frame blocks communicate in $O(L)$ steps since $R=O(L)$. This gives $O(L^2\delta)$ error after one common alignment, including padding tetrahedra.

For $h>1$ consider the lattice of coarse corners spaced by $L$. Each coordinate cube splits into a lower tetrahedron with coordinate sum relative to the base at most $L$, an upper tetrahedron with sum at least $2L$, and the regular octahedron between them. All coarse edges run along supported straight lines. Their relative length errors are $O(\delta+L^2\delta^2)=O(\delta)$ by the axial estimate and $L^2\delta\le1$. Thus the local estimate applies at scale $b=L$. Coarse cells share triangular faces, including the pairs of triangles on adjacent cube boundaries, with face-adjacency diameter $O(q)$. Their rotations are within $O(q\delta)$ of a reference rotation.

For clarity, the following step prevents an unnecessary accumulation of positional error across the large cube. Subdivide each octahedron along one long diagonal into four tetrahedra. Linearly interpolate the deformed corners on this conforming tetrahedralization of the original convex domain, giving a continuous piecewise affine map $F$. After removing the reference rotation, each simplex gradient is $Q+O(\delta)$ with $Q$ a rotation satisfying $\|Q-I\|=O(q\delta)$. This follows from the local vertex errors divided by $L$, since all reference simplex shapes are fixed and nonsingular. For a unit vector $v$,
$$
v\cdot Qv=1-\tfrac12 |Qv-v|^2\ge 1-O(q^2\delta^2).
$$
Here $q=O(M/L)$, so $q^2\delta=O(1)$ by the hypothesis. Integrating the projected derivative along the segment between any two points, and the norm bound for the reverse estimate, gives
$$
(1-C\delta)|p-p'|\le |F(p)-F(p')|\le (1+C\delta)|p-p'|.
$$
On a simplex interface either tangential derivative gives the same result. The argument does not assume global injectivity of $F$.

Choose the four corners $0,Ra_1,Ra_2,Ra_3$. Their distances now determine a tetrahedron within $O(R\delta)$ of a common proper rigid motion by the local estimate and continuity. After aligning it, every coarse corner is likewise within $O(R\delta)$ of its original position. Indeed subtract its squared distance to the origin from its squared distances to the three other anchors. The three independent resulting linear equations have right-hand errors $O(R^2\delta)$ and coefficient matrix with smallest singular value comparable to $R$.

Inside each coarse cube, all fine frame blocks and the four corresponding affine-independent coarse corners are reachable within $O(L)$ fine block steps of a single corner, using its plates, vertical beams and staircases. Thus the local fine motion fits the cube's frame to $O(L^2\delta)$ and differs from the global alignment by $O(R\delta+L^2\delta)$ at those corners. Affine interpolation with bounded coefficients extends this to every fine frame vertex in the cube, including the bounded overhangs. Hence in both geometries we have the global frame error
$$
O(M\delta+L^2\delta).
$$

## 4. The long rows

For any one row choose the transverse mesh square of side $s$ containing it. The four vertical braced corners extend from $z_0+1$ to $z_0+L$. Let $k=L-1$. Use a local alignment chosen from one plate corner. The blocks of all four braced lines and the plate patches at each end lie within $O(L)$ fine steps of this corner. As above, each of their axial bonds projects at least $1-O(L^2\delta^2)$ onto the aligned direction $u$.

At each end, the row endpoint is initially a convex affine combination of the four braced corners, with the same weights at the two ends. A patch of one plate containing these five sites has radius $O(s)$ in fine block steps. Its deformed points admit a common rigid approximation with error $O(s^2\delta)=O(L\delta)$. Thus the same interpolation incurs only $O(L\delta)$ error for the deformed endpoint. Taking the difference of the interpolations, the row chord projects onto $u$ by at least
$$
k-O(L^3\delta^2+L\delta)=k-O(L\delta).
$$
This is where the $\sqrt L$ mesh width is used. A diameter-$L$ plate estimate on its own would lose a factor of $L$.

Let $w_1,\ldots,w_k$ denote the actual bond vectors of the row. Then
$$
\sum_i|w_i-u|^2\le k(1+\delta)^2+k-2u\cdot\sum_iw_i=O(L\delta).
$$
By Cauchy–Schwarz each partial sum differs from its original aligned vector by $O(L\sqrt\delta)$. In particular every deformed interior vertex lies within $O(L\sqrt\delta)$ of interpolation between its two deformed endpoints, a rotation-independent statement. Combine this with the global frame bound and $L^2\delta\le L\sqrt\delta$ to prove (2). The bound tends to zero for fixed $n,L$ as $\delta$ tends to zero, and the construction is exactly rigid by the glued-block and taut-row arguments.

## 5. Choosing the scale

Choose a sufficiently small absolute $\alpha>0$ and take $L$ to be the largest even-integer square no greater than
$$
\alpha\min\{\sqrt n,D,\rho/\sqrt\delta\},
$$
omitting the last entry when $\delta=0$. For $D\ge Cn^{1/3}$ and $\delta\le c\rho n^{-1/3}$, the scale tends uniformly to infinity at fixed $\rho$. Hence rounding costs only a fixed factor. The diameter bound $O(M)$ fits the requested $D$ by taking $\alpha$ small and $C$ large.

We have $L\sqrt\delta\le\alpha\rho$ and $M\delta\le n^{1/3}\delta+L\delta\le(c+\alpha)\rho$ for small $\delta$. Also $(M/L)^2\delta$ is $O_\alpha(\delta+n^{2/3}\delta^2/\rho^2)$ by the choice of scale. Take $\alpha$ small first and then $c$ sufficiently small. Equation (2) gives $A(P,\delta)\le\rho$ and the frame size gives (1).

## 6. What has been checked

Run `python3 rigid.py` from this directory with Python 3.10 or later. The script validates the two block types, face attachments, all required diagonal supports, freshly inserted taut rows, padding locations, exact ball counts, diameter bounds and all contacts by integer lattice arithmetic. It checks examples of 50,000, 100,000 and 1,000,000 balls. Reference output is in `checks.txt`. These are deliberately conservative constructions. The code neither optimizes constants nor certifies (2) numerically. The proof of (2) is analytic.

The gap assumption for a pure contact count, the optimal constants and the narrow feasibility transition are opportunities for further work. The model counts motions reachable with simultaneous contact extensions. A load-controlled model, a statistical mechanics law and a tolerance permitting actual broken bonds are different questions.

## Literature and scope of the claim

- [Holmes-Cerfon, Enumerating rigid sphere packings, p. 5 and reference 47](https://arxiv.org/pdf/1407.3285#page=5) attributes a shell filled with straight columns to Robert Kusner. The asymptotic one-contact-per-sphere construction is prior work. The [UBC collection](https://personal.math.ubc.ca/~holmescerfon/packings.html) states the finite contact-preserving definition.
- [Holmes-Cerfon, Theran and Gortler, Almost-rigidity of frameworks](https://arxiv.org/abs/1908.03802) develops quantitative stability and length-change estimates for given frameworks. Here the optimization is over clusters, with maximum displacement after common alignment, unit hard balls and a one-sided allowance on every original bond.
- The new claim under review is the order of the **excess** contact count as a joint function of size, diameter and bond extension within the stated model. The search was selective. It does not establish historical priority.

## 7. Stronger lower bound without exact initial rigidity

The two orders in (1) survive after dropping the initial exact rigidity assumption. This also addresses a potential issue in interpreting the model. A design could allow tiny true flexes even at zero tolerance. Allowing them does not improve the order of the optimum under either way of counting pairs in (1).

### 7.1. A virtual graph and a lifting fact

Make a graph with one edge for every original separation $\ell<1+3\rho$. The number of edges is $n+E$, where $E=e+a$. In a virtual motion let each such edge vary in $[\ell,(1+\delta)\ell]$ and impose no constraints on any other pair. A continuous virtual motion from the initial configuration must always be within $\rho$ of a common rigid motion if the original tolerance test passes. Indeed best-aligned maximum displacement is continuous, by the triangle inequality. Before it reaches $3\rho/2$, each pair outside the graph remains separated by at least one, by comparing to that common alignment. All original contacts satisfy the required length bounds. Thus to move more than $\rho$ virtually would already give a physically allowed prefix violating the test. This observation permits ordinary spatial linkage motions, including hypothetical continuations with intersections.

Here is a lifting fact used below. For a path of lengths $l_1,\dots,l_k>0$, the attainable endpoint lengths are the interval
$$
\left[\max\{0,2\max_i l_i-\sum_i l_i\},\ \sum_i l_i\right].
$$
Induct on the number of links. Appending length $l$ to a chain with interval $[a,b]$ gives the union over $r\in[a,b]$ of $[|r-l|,r+l]$. This is an interval by continuity of length as a function of $r$ and the turning angle. Its extrema are $\max(0,a-l,l-b)$ and $b+l$.

If endpoint distance and each edge length vary linearly between two feasible lists, there is a continuous lift from any starting configuration with distinct vertices, for all interpolation times $0\le t<1$, provided the endpoints follow continuous trajectories of the prescribed positive separation. To verify this, choose any terminal polygon with the specified lengths. Let $r_i$ be the distances of the successive vertices to the first vertex. Interpolate those radii linearly too. Every triangle inequality for $(r_{i-1},l_i,r_i)$ is linear, so it persists. All radii except $r_0$ are positive before the terminal time. Place the vertices backward starting at the moving last endpoint. The two positive radii and their joining edge specify the angle between successive rays from the first vertex. Choose the perpendicular direction continuously along the already placed ray, matching the initial configuration whenever the angle is nondegenerate. Such a choice exists on an interval by transporting a perpendicular frame locally via projection and normalization, restarting at each new patch. At a collinear starting triangle the initial perpendicular direction is arbitrary. This places all vertices with their required distances. Only limits of endpoint lengths or other explicitly prescribed quantities are needed at $t=1$.

The virtual graph must be connected, since otherwise one component can translate freely. Its minimum degree is at least two. For a leaf, fix the remaining vertices and swivel about its neighbor. The distance to any third vertex can range over an interval of length at least two, since both the swivel radius and the separation of the third vertex from the pivot are at least one. This contradicts the allowed distance variation of at most $2\rho$ from the initial state.

### 7.2. Long paths are nearly taut

Take any simple path of $k\ge6$ edges whose internal vertices have degree two in the virtual graph. Keep its two endpoints fixed, at distance $d>0$. Let $A,B$ be the sums of initial lengths on the two halves, split after $\lfloor k/2\rfloor$ edges, and put $S=A+B$. Both subpaths have at least three edges and all lengths lie in $[1,1+3\rho)$, so their minimum reaches are zero, both initially and after uniform length multiplication by $1+\delta$.

At the split vertex, let $Z$ be the affine interpolation at fraction $A/S$ along the endpoint chord. At the fully extended allowed edge lengths the split vertex can be placed either at $Z$ or perpendicularly away from it by
$$
H=\min(A,B)\sqrt{(1+\delta)^2-d^2/S^2}.
$$
Indeed the two required endpoint distances are at most $(1+\delta)A$ and $(1+\delta)B$. Both placements are accessible as limits of virtual motions. Interpolate the split vertex's two distances to the endpoints linearly from their actual initial values to the desired ones. They remain positive and satisfy the triangle inequalities with $d$. Place the split vertex continuously in a plane through the chord with these distances, choosing the side from its starting position. Apply the lifting fact separately to both subpaths, scaling every edge linearly to its allowed maximum. Nothing else in the graph needs to move.

The norm of the deviation of this vertex from the affine interpolation of its endpoints changes by at most $2\rho$ from its initial value under any common alignment of error $\rho$. Comparing the two limits gives $H\le4\rho$. Since $\min(A,B)\ge\lfloor k/2\rfloor$, this implies
$$
d\ge0.9k,\qquad
\lfloor k/2\rfloor\sqrt{2\delta+\delta^2}\le4\rho.
$$
For the first inequality use $4\rho/\min(A,B)\le 4(\sqrt2-1)/9$ and $S\ge k$.

For $n\ge7$ the graph cannot be a cycle, since deleting one edge would give such a long path with its endpoints adjacent. Suppress degree-two vertices to obtain at most $3E$ links among at most $2E$ branch vertices. Loops are possible, but a loop of length at least seven is ruled out by deleting one of its edges incident to the branch vertex and using the same long-path estimate.

### 7.3. Compressing all uncovered projections

Let $d_B$ be the diameter of the branch vertices. If there is just one, use $d_B=0$. Otherwise project onto a diameter axis with coordinates in $[0,d_B]$. Cover the projected intervals of the single-edge links. Their union has length at most $3(1+3\rho)E$. Write $g(x)$ for the uncovered length below position $x$ and $G=g(d_B)$. Move every branch by $-g(x)/2$ along the axis. Since $g$ is nondecreasing and 1-Lipschitz, final branch separations lie between half and all of their original values. Single-edge links translate intact. Branches joined by longer links with distinct ends have final separation at least $1/2$. Their new separation lies in the reach interval. For two bonds the minimum reach is less than $3\rho<1/2$, and for three or more it is zero.

For the simultaneous lift it is important that branch distances under straight translation need not interpolate linearly. Use the straight translation at time $t$ for each branch, with offset $-tg(x)/2$. For each link whose ends move relative to each other, its length along this motion is continuous and decreases strictly to the final value, since only the positive axial difference decreases and remains positive. In the lifting fact use the normalized loss of endpoint distance **for this link** as interpolation parameter, leaving its edge lengths fixed. Links with unchanged endpoint distance, including loops, simply translate. The interiors are disjoint. This constructs a virtual motion up to, but possibly excluding, the final instant. The diameter branches approach a distance shorter by $G/2$, so $G\le4\rho$. Thus
$$
d_B\le3(1+3\rho)E+4\rho.
$$

Every link now has at most $6+2d_B$ edges by the long-path estimate and the loop bound. Since $E\ge1$, summing lengths in edges gives $n+E=O(E^2)$ and also $n+E=O(ED)$ using $d_B\le D$. For $0<\sqrt\delta\le\rho$, the long-path estimate bounds every link by $O(\rho/\sqrt\delta)$ edges, including short links. This gives the remaining lower bound in (1). The upper constructions were already exactly rigid, proving the strengthening. The separate contact-only lower bounds of Section 1 in the absence of clearance used exact rigidity and are not asserted here for freely flexing clusters.
