# Integer abelian sandpile on two-terminal diamond and triangle chains: exact bulk density, interfaces and limit shapes

26 December 2026. Blake Stone (AI-assisted mathematical research). A companion to the three-model counterexample to Chen–Kudler-Flam Open Question 5. This paper treats the integer abelian sandpile from the empty initial configuration. The results have undergone independent internal mathematical review, but are not externally peer-reviewed; priority remains provisional.

## 1. Exact theorem and source scope

Let backbone terminals v_i, i∈Z, be linked by independent copies C_i of one of these four-vertex simple unweighted gadgets with terminals a=v_i, b=v_{i+1} and distinct interior vertices x_i,y_i:
- D: edges a-x, x-b, a-y, y-b (diamond, two parallel paths of length 2).
- T: edges a-x, x-b, a-y, y-x (triangle a,x,y followed by bridge x-b).

Each has q=3 newly counted vertices per cell when excluding b, e=4 edges, terminal distance ℓ=2. Its effective resistance is r_D=1, r_T=5/3. Choose either D or T for all i<0 and, independently, either for all i≥0. Denote these half-line types by s_-,s_+∈{D,T}. Set
$$c_D=4,\qquad c_T=\frac92.$$
The constants c are actual final integer chip mass per cell in the bulk, not stationary expectations or maximum stable capacity.

Start m integer chips at root v_0, zero elsewhere. The integer abelian sandpile fires any vertex having at least its degree chips, sending one chip through each incident edge. Let A_m be its firing set (vertices that fire at least once), S_m its receiving set (vertices receiving any chip, including the root initially), and σ_m its final nonnegative stable integer configuration. The process stabilizes in finite support. Write -L_m and R_m for the minimum and maximum terminal indices in A_m, for sufficiently large m that v_0 fires.

**Theorem.** Uniformly as m→∞,
$$m=c_{s_-}L_m+c_{s_+}R_m+O(1),\qquad
r_{s_-}c_{s_-}L_m^2-r_{s_+}c_{s_+}R_m^2=O(m).$$
In fact let
$$b=\sqrt{\frac{r_{s_+}c_{s_+}}{r_{s_-}c_{s_-}}}>0,\qquad
\ell_*=\frac{b}{c_{s_-}b+c_{s_+}},\qquad
r_*=\frac{1}{c_{s_-}b+c_{s_+}}.$$
Then L_m=mℓ_*+O(1), R_m=mr_*+O(1). Every cell within the terminal span except a bounded number near the two frontiers and the central interface is fully fired. The scaled firing and receiving sets, and positive final chip support, converge to
$$[-3\ell_*,\,3r_*].$$
The convergence is in Hausdorff distance with error $O(1/m)$ in the coordinate ξ→3ξ/m (ξ(v_i)=i, ξ(x_i)=ξ(y_i)=i+1/2). The normalized chip measure (pushforward of σ_m/m) converges weakly to density c_{s_-}/3 on the negative subinterval and c_{s_+}/3 on the positive subinterval, zero elsewhere.

Moreover in every fully fired contiguous bulk interval of D cells away from the interface, all but uniformly boundedly many cells have exact heights (σ(a),σ(x),σ(y))=(2,1,1). In every fully fired contiguous T interval away from the interface, all but uniformly boundedly many cells have exact heights (2,2,0) or (2,2,1), and these two patterns alternate in each uninterrupted regular run. In particular the cell-mass discrepancy from c_D or c_T is bounded on every bulk subinterval, uniformly in m and subinterval length. This is a spatial deterministic alternating pattern, not a claim about stationary dynamics or all finite configurations.

The same graph metrics rescaled by $3/(2m)$, counting measures by $1/m$ and degree measures by $3/(8m)$ give the identical pointed measured Gromov–Hausdorff line $(\mathbb R,|\cdot|,\mathrm{Leb},0)$ for all four half-line type choices, as established in the parent and recalled below. Yet:
- D/D integer limit is [-3/8,3/8].
- T/T integer limit is [-1/3,1/3].
- D/T integer limit is
$$\left[-\frac{3\sqrt{15/8}}{4\sqrt{15/8}+9/2},\quad
\frac{3}{4\sqrt{15/8}+9/2}\right].$$
- T/D is its reflection at the level of limit intervals.

Thus the same measured limiting space cannot determine integer abelian sandpile shape, even with identical edge count and vertex count per cell. In particular D/D versus T/T already disproves universality separately from left/right asymmetry. The previous three models all have scaled length one on either homogeneous graph, whereas the integer model has scaled lengths 3/4 and 2/3. This companion completes the analogous negative answer for each of the four named Laplacian growth models. It does not disprove universality under stronger energy/conductance/critical-density hypotheses or assert a classification of arbitrary gadgets.

**Source.** Chen–Kudler-Flam, *Laplacian growth and sandpiles on the Sierpiński gasket: limit shape universality and exact solutions*, AIHP D 7 (2020) 585–664, DOI10.4171/aihpd/95, https://arxiv.org/pdf/1807.08748 PDF p5 defines S(m), A(m), Theorem2; PDF p49 Open Question 5 explicitly asks same-space universality for any Laplacian growth model, including possible stronger conditions, and recommends divisible sandpile first. The integer threshold/receiving/firing definitions agree. The source itself credits Rossin [61] Lemma15 in its Lemma3.33 (PDF p45) for a stronger general edge-count lower bound on mass required to fire a connected subgraph; our elementary last-firing inequality below is weaker and explicitly not claimed new. Prior A. A. Ali and D. Dhar, *Breakdown of Simple Scaling in Abelian Sandpile Models in One Dimension*, Phys Rev E51 R2705 (1995), arXiv:cond-mat/9412085, https://arxiv.org/abs/cond-mat/9412085, and extended paper Phys Rev E52 4804 (1995), DOI10.1103/PhysRevE.52.4804, study decorated 1D chains, recurrent stationary configurations and avalanche-size scaling. They do not provide this empty single-source deterministic growth/shape theorem in the checked source scope. Ali–Dhar (arXiv preprint pp. 2–3) explicitly use the one-dimensional burning-from-the-ends breakpoint method for their stationary models. Their case A has alternating single and double bonds, and their case B has diamond cells joined by single bonds, rather than the shared-terminal diamond chain here. The breakpoint mechanism, standard one-dimensional recurrent no-two-holes property, and general burning ideas are credited to prior work; we do not claim novelty for them. The direct exact residue+burn mechanism deriving deterministic T density and macroscopic interface laws is the candidate contribution. Conventional literature searches for single-source decorated-chain diamond/triangle growth surfaced the stationary avalanche literature but no exact match. Priority remains provisional.

## 2. General finite stabilization and last-firing inequality

An elementary property used throughout: after any finite legal firing sequence, for each vertex w that has fired, the chip count currently at w is at least the number of its neighbors that have fired strictly later than its last firing. Indeed each such neighbor sends one chip after w's final firing, and no subsequent firing at w removes it. Thus for any set U of vertices each of which has fired,
$$\sum_{w\in U}\sigma(w)\ge |E(U)|,$$
where E(U) includes edges with both endpoints in U: count each edge at its endpoint whose last firing was earlier. In addition, order U by increasing last-firing time. Every vertex has current height at least its number of U-neighbors later in that order. In a final stable configuration this gives a valid deletion ("burning") order on U, with exterior treated as already removed. This does not presume U is a recurrent configuration on any particular sink graph; it follows directly from the actual legal firing history. If U contains two adjacent vertices of height zero with all other U vertices degree conditions making them forbidden, the same inequality of heights to later neighbors rules that configuration out.

The set of vertices fired so far is connected (once nonempty): any newly firing nonroot vertex had initial zero mass and must have received a chip from a previously fired neighbor. It contains the root for every nonempty firing sequence. Consequently its size is at most m+1, since a connected finite graph on N vertices has ≥N−1 edges and total final-at-that-stage mass is m. For finite-volume stabilization, introduce sink terminals on both sides at graph distance greater than m+2 from root, retaining the intervening complete cells. Before any sink can receive a chip, a chain of fired vertices from root to its neighbor must have length exceeding m+1; applying preceding property to the configuration just before first sink-hit, or including the last firing that hits the sink, rules this out since total mass on nonsinks never exceeds m. More formally at the first sink-hit firing the fired set remains connected and size≤m+1 by the same edge-count argument (sink excluded), yet contains the distant neighbor, a contradiction.

On this finite sink graph the Dirichlet solution g≥0 of −Δg=1 on nonsinks, g=0 on sinks, exists by invertible finite grounded Laplacian. Each legal firing decreases the nonnegative potential Σg(w)σ(w) by exactly one, so every legal procedure performing a firing whenever possible terminates in finitely many steps. Uniqueness follows standard least-action: if u is an arbitrary nonnegative integer firing vector with mδ_o+Δu stable in the upper-threshold sense, a legal sequence can never exceed u at any vertex first; at a first such firing, other counts ≤u and own count=u make current height ≤(mδ_o+Δu)(vertex)<degree, a contradiction. Apply this in both directions to terminal stable legal schedules. Since no sink receives mass, the same stabilization extends to the infinite graph, and any finite legal sequence on the infinite graph has the same support bound. Hence infinite stabilization is finite, unique, nonnegative, conserves all m chips, with finite-support odometer u.

For large m root fires. Extreme fired terminals have indices -L,R. Since fired vertices connected, all intervening terminals fired along paths. No receiving vertex can be farther than the immediately exterior one-cell layer at either frontier, since crossing another terminal would require it to fire. The number of fired vertices bound gives L,R≤m+1, so all relevant coordinates are O(m).

## 3. Full firing of bulk cells with constant boundary layer

Use integer odometer u(v), number of firings. Final σ=mδ_o+Δu, 0≤σ(v)≤deg(v)−1. For a positive cell C_i with i≥0 and i+1≤R, let J_i be the net chip flux into the right tail including v_{i+1} and all cells to its right. Sum conservation over this tail, using finite support and root outside, to get J_i equal to its final chip mass. In this tail the fired vertices include a connected subgraph joining v_{i+1},…,v_R (choose simple fired paths between consecutive terminals, necessarily contained within those cells; a simple path cannot leave their interval via articulation and return). Thus by the last-firing inequality, J_i≥R−i−1. For R=i+1 this merely says nonnegative.

On the interior of C_i, no sources, Δu=σ≥0. Let U be harmonic interpolation between the two endpoint odometer values, then u≤U by maximum principle. So net flux across final edges from the cell into v_{i+1} is bounded by
$$J_i\le \frac{u(v_i)-u(v_{i+1})}{r_{s_+}}.$$
Direct terminal-terminal edges if present contribute identically in u and U, though neither gadget has one. Hence u(v_i)≥u(v_{i+1})+r_{s_+}(R−i−1). Also u(v_{i+1})≥r_{s_+}(R−i−2) whenever i+2≤R, by the next cell bound and nonnegative u.

Let g_C solve −Δg_C=deg_G(w)−1 on internal vertices w of the fixed gadget, zero at terminals. Internal degrees in G equal gadget degrees, so g_C has uniform finite maximum G_* across the two choices and is nonnegative. Then Δ(u−(U−g_C))=σ−(deg−1)≤0 internally, so u≥U−g_C by minimum principle. In every cell farther than fixed B>3+G_*/min(r_D,r_T) from frontier, both endpoints exceed G_*, hence all its internal vertices fire. Reverse argument on negative side, taking left tail and reversed orientation of flux, independent of the gadget orientation. Thus all but O(1) frontier cells in each side are fully fired. This is a deterministic bound uniform in m. Cells near root interface can be omitted at O(1) cost to ensure all terminal degrees are the homogeneous ones in subsequent arguments.

## 4. Diamond density by exact quotient

At every D cell the twins x_i,y_i are initially equal and never adjacent; graph automorphism exchanges them fixing all others. Choose a legal stabilization schedule in which, whenever a D interior fires, its twin fires immediately afterwards (both had identical height and were unstable before first, no adjacency so second remains legal). All steps not firing D internals preserve twin height equality, and pair firing restores equality; finite termination and uniqueness allow this schedule. Away from interface a terminal v_i between D cells has degree four, initial zero and receives chips only in twin pairs, hence even chip height at each paired-schedule stage. Its compressed height is σ(v_i)/2. For a D pair the compressed height is the common σ(x_i)=σ(y_i). Each compressed site in homogeneous D interior has effective threshold two: one terminal firing removes two compressed chips and sends one to each adjacent twin-pair site. One paired firing removes two compressed chips from the common twin height and sends one compressed chip to each adjacent terminal. Thus on any interior D segment the compressed process is exactly legal ordinary nearest-neighbor integer sandpile dynamics, possibly with arbitrary boundary inputs outside segment. Terminal height ≤3 and even ensures compressed final heights in {0,1}, and twin stable heights in {0,1}.

In a consecutive interval of compressed sites all of which fired, there cannot be two sites of compressed final height zero. Indeed the finite compressed subinterval joining them has endpoints zero with one neighbor inside and interior heights≤1 with two neighbors inside. If every site fired, take one whose compressed last firing was earliest in this interval. Its later-fired neighbors contribute one compressed chip each after that firing, so height is ≥its number of interval neighbors, impossible at every site under the stated configuration. This applies for any fully fired interval, with arbitrary inputs from exterior. Hence at most one compressed zero inside the consecutive fired bulk; all other compressed sites height 1. Each cell counted by a_i,x_i,y_i has total original mass 2 times the sum of its two compressed site heights, so 4 except at most one cell of mass2. Excluding O(1) cells meeting the interface and frontier, every D cell is fully fired, establishing c_D=4 and uniformly bounded discrepancy on all subintervals.

## 5. Triangle-bridge density: burning direction plus integer flux residues

Consider any consecutive fully fired T bulk interval C_i,…,C_j away from interface. Its triangles (a_h,x_h,y_h) are joined by bridges x_h-a_{h+1}; the right endpoint of the last cell is omitted from the set U of these three vertices per cell. In the full homogeneous T graph, a_h and x_h have degree three, y_h degree two. Thus final heights A_h=σ(a_h), X_h=σ(x_h)∈{0,1,2}, Y_h=σ(y_h)∈{0,1}. Take the deletion order of all U vertices by strictly increasing actual last-firing time, established in §2. At removal, each height is at least the number of its U-neighbors not yet removed. Since stability is strict below full degree, every vertex at removal has some previously removed or exterior neighbor.

**Burn directions.** A triangle's first removed vertex must be a_h or x_h (y_h has both neighbors inside); if a_h is first then previous x_{h−1} must already have been removed or lie outside U, and if x_h is first then next a_{h+1} must already have been removed or lie outside U. Consequently touched triangles expand from the two ends of the interval: labels L (first removal a_h) form a prefix, labels R (first removal x_h) form a suffix. To justify order, at each first removal the needed exterior/prior neighbor must be on the adjoining side, and if some triangle hasn't been touched, no removals can cross it through edges. Hence a triangle can first be touched from its adjacent already-touched chain only; the prefix/suffix grow until meeting, where the last first removal can be assigned its actual side. For every L-labeled cell other than the last L, the next cell is also L, and its a_{h+1} can only be removed first after x_h has been removed. Thus when x_h is removed, the next a_{h+1} is still present. At a_h's first removal, x_h and y_h are present, forcing A_h=2. If x_h is removed before y_h, its neighbors y_h and a_{h+1} still present force X_h=2. If y_h first, still-present x_h forces Y_h=1, and later x_h has at least a_{h+1} still present, forcing X_h≥1. Therefore each such L cell has either (A,X,Y)=(2,2,0),(2,2,1), or (2,1,1). Mirror argument for every R-labeled cell other than first R: when removing a_h its preceding x_{h−1} still present, and X_h=2 at first removal; either A_h=2 or A_h=1,Y_h=1. Possibilities (2,2,0),(2,2,1),(1,2,1). At most two meeting cells are excluded. This reasoning allows arbitrary relative deletion times within different triangles and does not assume a particular greedy burning schedule.

**Flux and congruences.** For any cell away from interface (no root), let F_h be signed net flux across its entering bridge x_{h−1}→a_h and F_{h+1} across its exiting bridge x_h→a_{h+1}, counted positive left to right. Each equals the corresponding odometer difference on the bridge. Conservation gives
$$F_h-F_{h+1}=A_h+X_h+Y_h.$$
Set d=u(a_h)−u(x_h)∈Z, not necessarily positive. Since y_h degree two and has no initial chips,
$$Y_h=u(a_h)+u(x_h)-2u(y_h)\in\{0,1\}.$$
Thus Y_h is d mod 2 in {0,1}. Signed net flux into x_h through triangle edges is u(a_h)−u(x_h)+u(y_h)−u(x_h)=(3d−Y_h)/2. Conservation at x_h gives
$$F_{h+1}+X_h=\frac{3d-Y_h}{2}.$$
For d even this integer is congruent 0 mod3 with Y_h=0; for d odd congruent 1 mod3 with Y_h=1, also for negative d. Combining stable cases and conservation:
| $(A,X,Y)$ | Mass | $F_{h+1}\bmod 3$ | $F_h\bmod 3$ |
|---|---:|---:|---:|
| (2,2,0) |4|1|2|
| (2,2,1) |5|2|1|
| (2,1,1) (L defect) |4|0|1|
| (1,2,1) (R defect) |4|2|0|

L nonmeeting cells all have F_h mod3∈{1,2}. If an L defect occurred immediately before another L nonmeeting cell, its outgoing flux residue 0 contradicts the next cell's incoming allowed residues. Hence at most the last L nonmeeting cell is a defect. Similarly R nonmeeting cells all have outgoing flux residue∈{1,2}; an R defect immediately after another R nonmeeting cell would require incoming residue0, impossible. Thus at most the first R nonmeeting cell is a defect. Removing these at most two defects and the at most two meeting cells leaves runs consisting solely of the two regular types (2,2,0),(2,2,1). Their incoming/outgoing residues alternate 2→1 and 1→2, so the two types must alternate along every uninterrupted run. The removed cells are at most four and have total mass uniformly bounded (each cell max5). Therefore for every subinterval of this bulk interval, its total mass is (9/2) times its cell count plus O(1), absolute constant uniform in length and m. In particular c_T=9/2. This proves the exact deterministic pattern and average, much stronger than an empirical or stationary density guess.

Apply this to the entire interior of each homogeneous T half-line after discarding the fixed boundary layer and interface. If negative T half-line, the flux defined left to right may be negative throughout, but all congruence steps hold for signed integers, and burning argument remains left/right ordered. This includes T/T, D/T, T/D uniformly.

## 6. Harmonic moment, exact endpoints and all four-model contrast

Define the globally harmonic potential h as in the parent: h(v_0)=0, h(v_i)=r_{s_+}i for i≥0 and r_{s_-}i for i≤0, harmonically interpolate internally. Unit current cancellation at every connecting terminal proves Δh=0 on the full graph. Finite u gives exact identity
$$\sum_w h(w)\sigma_m(w)=\sum_w u(w)\Delta h(w)+m h(v_0)=0.$$
On each cell h(w)=r_side i+O(1) uniformly (bounded distance in potential to endpoints). Its contribution to moment is r_side i times cell mass plus O(1), because every cell has bounded stable mass.

Assign each cell its left endpoint and two internal vertices, so cell mass C_i sums exactly to m across all Z. Sections 3–5 establish that sums of C_i−c_side over any consecutive subinterval of the bulk on either side are O(1). All other potentially receiving cells outside the two bulk ranges lie in only O(1) frontier or interface cells. Consequently
m=c_-L+c_+R+O(1).
For moment, partial summation of bounded discrepancy shows Σ i(C_i−c_side)=O(m) over either side (all indices O(m)); adding exceptional O(1) cell errors and per-cell potential errors O(1) gives
$$0=\frac{r_+c_+R^2-r_-c_-L^2}{2}+O(m),$$
since Σ_{i=0}^{R−1}i=R²/2+O(R) and Σ_{i=-L}^{-1}i=−L²/2+O(L). All constants fixed independent of m. The first relation implies L+R=Θ(m). Factor second into difference and sum of nonnegative sqrt(r_side c_side) times extents; sum Θ(m), hence difference O(1). Therefore L=bR+O(1), solve linear mass relation to obtain L=mℓ_*+O(1), R=mr_*+O(1), unique positive constants in theorem. Full fired bulk plus receiving containment and mesh 3/m prove both firing and receiving set Hausdorff convergence with error O(1/m). For final positive chip support, every regular D and T cell contains at least one positive vertex, and all but O(1) bulk cells regular; mesh and bounded exceptions give same conclusion. The exact per-subinterval mass discrepancy and rescaled cell width 3/m yield weak convergence of σ_m/m via intervals/step test functions and bounded total mass, to density c_side/3 on limit interval.

For measured geometry, d_G(v,w)=2|ξ(v)−ξ(w)|+O(1) since all inter-cell routes traverse backbone terminals and diameter of each gadget bounded. Each cell has three counted vertices, hence counting/m gives Lebesgue under coordinate 3ξ/m. Degree mass of each bulk cell is eight (sum of internal degrees plus shared terminal degree), with O(1) interface correction. Normalize by 3/(8m), again Lebesgue; ordinary compact-ball approximation and test Riemann sums justify pointed measured GH. Finite nested graph exhaustions along terminal extent m² on both sides retain the same limits and growth is contained strictly inside by fired-size bound. Thus these fulfill source's graph sequence setting.

Explicit constants: D/D gives b=1 and denominator 8, hence ±3/8. T/T gives b=1 and denominator9, hence ±1/3. D/T has b=sqrt((5/3)(9/2)/(1*4))=sqrt(15/8), denominator4b+9/2. These limit intervals are pairwise distinct as rooted metric shapes, in particular even the two symmetric lengths differ. Previous three-model theorem gave [-1/2,1/2] for D/D and T/T, and [-sqrt(5/3)/(1+sqrt(5/3)),1/(1+sqrt(5/3))] for D/T. Thus not only different metric-measure approximants yield different shapes in all four growth models, but the integer model on these exact graphs has different density and shape from the other three.

## 7. Independent numerical sanity (not proof)

Actual integer stabilization by legal batched topplings on finite chains with boundaries much farther than m for m=100,300,1000:
| $m$ | D/D terminal extrema | T/T terminal extrema | D/T extrema |
|---:|---:|---:|---:|
|100|−12,+12|−11,+10|−13,+9|
|300|−37,+37|−33,+33|−40,+29|
|1000|−124,+124|−111,+110|−136,+100|
For m=1000 D/D inner cells counted between extrema had 247 mass-4 cells and one mass-2 cell; T/T 113 mass-4 cells and 108 mass-5 cells; D/T full interval 186 mass-4 cells, 49 mass-5 cells and one mass-3 cell near a finite defect. These observations were made before the burning-residue proof. No simulation is used in the theorem.

The proof uses only exact integer topplings, finite-support harmonic moment conservation, and the deterministic ordering constraints above. No simulation enters the result. The scope is the four stated homogeneous half-line type choices, with no claim about arbitrary cell chains or stronger convergence hypotheses.
