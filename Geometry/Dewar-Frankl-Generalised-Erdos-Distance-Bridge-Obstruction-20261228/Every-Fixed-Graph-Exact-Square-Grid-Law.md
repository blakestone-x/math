# Every fixed connected graph on the square grid: exact bridge logarithm and the full bridgeless distance-tuple law

Independently internally audited theorem, with a separate alternative proof and two audit receipts. This is a substantial same-program companion, not a separate assertion that the original arbitrary-planar-set conjecture has been proved for bridgeless graphs.

**Primary source and prior.** S. Dewar, N. Frankl, D. Mansfield, A. Nixon, J. Passant and A. Warren, *Generalised Erdős distance theory on graphs*, arXiv:2505.06590, https://arxiv.org/html/2505.06590. The current HTML §5.1 lines1107–1112 gives for cycles of length 4 and ≥5 lower bounds with explicit logarithmic losses for arbitrary planar point sets, and expressly asks where their lower bounds should fit relative to the upper power. §6.4 lines1282–1305 discusses grid behavior and Conjecture6.6 for all connected minimum-degree-two graphs. Our separate bridge-counterexample companion Dewar-Frankl-Mansfield-Nixon-Passant-Warren-Generalised-Erdos-Distance-Conjecture6-6-Negative-AllBridgedGraphs-Exact-Logarithmic-Grid-Loss-RigidBlocks-Review-20261228.md (10876 B, dual independently audited) proves the universal square-grid upper bound and matching lower for rigid bridge-components. It is the immediate prior for this companion; we reproduce its short product argument for completeness. The new theorem establishes the exact grid law for **all** fixed connected graphs, including flexible bridgeless blocks such as every cycle, with a uniform pinned path energy estimate. The grid heuristic is therefore classified completely: precisely bridges produce logarithmic losses, each contributing exponent 1/2. Whether arbitrary planar sets attain at least the corresponding square-grid order, in particular whether bridgeless graphs satisfy the universal no-log lower bound, remains open here. Source Cor1.8 rigid case prior; arbitrary-planar configurations are not our target. Classical Landau–Ramanujan theorem, rational Pythagorean parametrization and Gaussian integer Euclidean-domain fact are prior, not new. Source-specific searches for exact cycle-grid no-log, bridgeless distance tuples, live repo broad query Dewar Frankl distance graph, and indexed specialist archive query arXiv source-ID found no exact existing all-grid theorem at freeze; current source still explicitly leaves cycle interval unclear. Priority provisional, no claim over source arbitrary-set results. Recent OpenAI September 2026 higher-dimensional Erdős distinct distances preprint is ordinary single-edge d≥3 and not this graph-tuple problem.

## 1. Main theorem

For a fixed finite connected simple graph G with v vertices and b bridges, let P_m={0,...,m−1}²⊂Z², n=m². Map a labeled vertex assignment p∈P_m^V to its vector (|p(u)−p(v)|²)_{uv∈E}, in fixed edge-coordinate order. Denote the image by D_G(P_m). Then
\[
|D_G(P_m)|=\Theta_G\left(n^{v-1}(\log n)^{-b/2}\right)\quad(m\to\infty).
\]
Same grid lower order for bridgeless G (b=0) already holds for injective assignments. In fact the proof gives the stronger energy estimate for every connected bridgeless graph:
\[
\#\{(p,q)\in (P_m^V)_{\mathrm{inj}}^2: f_G(p)=f_G(q)\}=O_G(n^{v+1}).
\]
No rigid or flex-genus hypothesis. A singleton has trivially n² energy and one empty measurement vector, included. For graphs with bridges, stated sharp order uses all assignments, as in original source P^V. One could separate blocks spatially to enforce injectivity, but that is not needed and not claimed here.

## 2. A pair-displacement relation and its path convolutions

For integer M≥2, define B_M=Z²∩[−M,M]² and
\[
\mathcal R_M=\{(u,w)\in B_M^2: |u|^2=|w|^2\}.
\]
For ℓ≥1 and A,B∈Z² define N_ℓ^M(A,B) as the ℓ-fold convolution of the indicator of R_M evaluated at (A,B): the number of ordered sequences of ℓ such pairs with first and second displacement sums A,B respectively. Let N_0^M(A,B)=1 if both zero and 0 otherwise. Counting all displacements even if intermediate vertices leave the original grid only enlarges energy and avoids any boundary condition. All estimates below uniform in the endpoint sums, with constants ℓ-dependent when indicated.

First
\[
|\mathcal R_M|=O(M^2\log(2M)).
\]
Indeed put d=u−w, s=u+w. Equal norm means d·s=0. If d=0 or s=0 there are O(M²) pairs. Otherwise choose a primitive nonzero integer a with d=l a, orient it by first nonzero coordinate positive, l a nonzero signed multiple. Orthogonality forces the integer s=k Ja for a nonzero integer k, where J(x,y)=(-y,x). This uses gcd(a_1,a_2)=1, and includes coordinate-axis directions. For dyadic r with r≤|a|_∞<2r, number of primitive a is at most O(r²); both |l|,|k|≤2M/r. Hence O(M²) pairs per dyadic shell up to O(M), sum O(M²log M). We ignore the parity restriction that (s±d)/2 be integer when obtaining an upper bound.

### 2.1 Two-pair endpoint bound

Write S_M(A,B)=N_2^M(A,B). The following are the key three bounds:
\[
S_M(0,0)=|\mathcal R_M|,\qquad
S_M(A,B)=O(M^2)\ \text{if } |A|=|B|>0,\qquad
S_M(A,B)=O(M^{3/2})\ \text{if } |A|\ne |B|.
\]
The zero identity follows by sign reversal of the second pair. For equal nonzero lengths put u,w for first displacements; second then A−u,B−w. The two norm equalities give |w|²=|u|² and B·w=A·u. For any u, w lies on a circle and a genuine line (B≠0), with at most two points including radius-zero cases. There are O(M²) u.

For unequal endpoint lengths put C=|A|²−|B|²≠0. The norm equations are equivalent to d·s=0 and
\[
(A-B)\cdot s+(A+B)\cdot d=C.
\]
Indeed |A−u|²=|B−w|² and |u|²=|w|² give 2A·u−2B·w=C, and substitute u=(s+d)/2,w=(s−d)/2. If d=0, equation for s is a genuine nonzero-coefficient linear equation (A−B≠0), with O(M) integer choices in its bounded box. Similarly s=0, since A+B≠0. If d,s both nonzero parametrize as above with d=l a, s=k Ja. On a dyadic shell r≤|a|∞<2r, both |l|,|k|≤2M/r. For fixed a, the equation
\[
k(A-B)\cdot Ja+l(A+B)\cdot a=C.
\]
has at least one nonzero coefficient (otherwise contradiction to C≠0). For every value of one of k,l the other is uniquely determined if its coefficient is nonzero, so at most O(1+M/r)=O(M/r) integer solutions (r≤2M). Number of a is O(r²), hence shell bound O(Mr). Alternatively fix k,l: the coefficient vector in a is k J^T(A−B)+l(A+B). The two displayed vectors are independent because their determinant equals up to sign (A−B)·(A+B)=C. Thus for nonzero pair k,l it is a genuine linear equation in two integer coordinates a inside [−2r,2r]², giving at most O(r) solutions by choosing the coordinate complementary to any nonzero coefficient. There are O((M/r)²) pairs k,l, hence a second bound O(M²/r). Take the better and sum dyadically: for r≤√M, sum O(Mr)=O(M^{3/2}); r>√M, sum O(M²/r)=O(M^{3/2}). All constants absolute, independent of the possibly large endpoint vectors (no division by a small coefficient involved). This elementary two-norm arithmetic estimate gives a strict polynomial saving relative to the equal-length bound.

### 2.2 Three-pair closed base

We next show N_3^M(0,0)=O(M⁴). A triple of closed first-side displacements and corresponding second-side displacements with equal lengths determines two congruent triangles, including degenerate triangles: for u1,u2 and w1,w2 the equal lengths of each vector and of their sums give identical Gram matrices; there exists a real orthogonal map carrying both u_i to w_i. If all u_i zero, all w_i zero, one possibility. Otherwise at least one nonzero integer vector u maps to integer w, so the corresponding orientation-preserving isometry is a rational rotation (its cosine and sine are dot/determinant divided by |u|²), or the orthogonal map is a rational rotation composed with fixed reflection of the integer lattice. Counting both possibilities and all rational rotations gives an upper bound even when the map is not uniquely determined.

For clarity the needed arithmetic is elementary. A rational rotation matrix has a reduced representation
\[
R=\frac1h\begin{pmatrix}a&-b\\b&a\end{pmatrix},
\quad a^2+b^2=h^2,\quad\gcd(a,b,h)=1,\quad h\ge1.
\]
If h>1, then gcd(a,h)=gcd(b,h)=1: any common prime divides both a and b by the Pythagorean relation, contrary to primitivity. Consequently the lattice L_R={u∈Z²:R u∈Z²} is given by a single congruence ax−by≡0 mod h; the second congruence follows by multiplying it by b and using a²+b²≡0 mod h with a invertible. Thus its lattice index is h. For h=1 it is the whole lattice. This lattice is invariant under the 90° rotation J, since R commutes with J. It is therefore an ideal of Z[i] under the identification (x,y)↔x+iy: closed under multiplication by integers and i, hence by Gaussian integers. The Gaussian integers are Euclidean for squared norm (round real and imaginary components to nearest integers for division), so L_R=γ Z[i] for a nonzero γ. The index equals |γ|²=h. Thus L_R is a square lattice with spacing √h, and any nonzero vector has Euclidean length at least √h. If a nonzero vector in B_M occurs, h≤2M². For such rotations, number of possible lattice vectors in B_M is O((1+M/√h)²)=O(M²/h) via disjoint disks of radius √h/3 or the lattice square cells. Composing with fixed reflection does not change counts.

There are O(H) rational rotations with denominator h≤H. Indeed primitive Pythagorean triples are parametrized, up to bounded sign and order choices, by a=m²−n², b=2mn,h=m²+n² with coprime integers m,n of opposite parity; for h≤H there are O(H) integer pairs (m,n), plus the finitely many axial rotations. This is the standard primitive Pythagorean parametrization (also follows from reduced rational slope of line from (−1,0) to a rational point on unit circle). As a consequence
\[
\sum_{\text{rational rotations }R} h(R)^{-2}<\infty
\]
by dyadic counting O(H) times H^-2. For each orthogonal map possible in a nonzero triangle, choose first two u_i vectors in L_R∩B_M (or its reflected lattice). The remaining vector is fixed by closure, all w_i are determined, and restrictions that remaining vectors stay in boxes can only decrease count. Thus at most O(M⁴/h²) triple pairs per map. Sum, include all-zero case, get O(M⁴). This proof includes collinear, coincident, and zero-edge triangles; no genericity assumption.

### 2.3 Full pinned path estimate

For every fixed ℓ≥3, uniformly all A,B,
\[
N_\ell^M(A,B)=O_\ell(M^{2\ell-2}).
\]
For ℓ=2 the same holds except at A=B=0, where the logarithmic factor above is needed. Proof by induction. Split sequence into first ℓ−2 pairs and last two; let residual sums A'=A−Σu_i,B'=B−Σw_i. Terms with unequal residual lengths contribute at most O(M^{3/2})|R_M|^{ℓ−2}=O_ell(M^{2ℓ−5/2}(log M)^{ℓ−2})=O_ell(M^{2ℓ−2}); fixed ℓ allows absorbing log into the available half-power. Terms with equal positive residual length contribute at most O(M²) times N_{ℓ−1}^{2M}(A,B): their prefixes can be appended by the single residual pair (A',B'), which is in R_{2M} whenever the term is nonzero since two final displacements in B_M sum to a vector in B_{2M}. Earlier pairs also in this larger box. This embedding is injective on prefixes and fixes appended residual. Zero residual contribution exactly |R_M| N_{ℓ−2}^M(A,B).

For base ℓ=3, A=B=0 was just proved separately; for A,B not both zero use N_2^{2M}(A,B)=O(M²), and N_1^M≤1, so equal-positive terms O(M⁴), zero terms O(M²log M). For ℓ=4, previous full ℓ=3 bound gives equal-positive contribution O(M⁶); N_2^M(A,B)≤O(M²log M) uniformly including zero endpoints, so zero contribution O(M⁴log² M)=O(M⁶). For ℓ≥5, induction on ℓ−1 and ℓ−2 gives O(M^{2ℓ−2}) and O(M^{2ℓ−4}log M), respectively. All arguments valid for any pair of endpoints including zero in exactly one side. This completes the uniform estimate. The principal new input is the strict M^{3/2} unequal-length two-pair bound, allowing full logarithm absorption at every fixed convolution order.

## 3. Every bridgeless graph has sharp grid energy

Let G finite connected bridgeless and v≥2; each edge lies in a cycle, so a cycle of length k≥3 exists (simple graph). First take such a cycle as starting subgraph. At any intermediate stage with visited vertex set W≠V, choose a connected component U of G−W. It has at least one edge to W by connectivity, and at least two distinct edges, since a unique edge would be a bridge separating U. Choose two distinct U-W edges, with endpoints in U connected by a simple path within U (path length zero if the endpoints coincide). Their union is an ear with endpoints in W, all internal vertices in U and mutually distinct. If its W endpoints are distinct, this is an open simple path of length ℓ≥2. If they coincide, simplicity of graph means U endpoints distinct (otherwise both edges identical), so ear is a simple cycle of length ℓ≥3 meeting old graph in precisely its starting/ending vertex. This adds at least one new vertex; iterate finitely until all vertices visited. The selected edge union is a spanning subgraph of G. Ignore any additional constraints from omitted edges for upper bounding energy; no graph-theoretic 2-vertex-connectivity is assumed.

Now count pairs of injective vertex assignments p,q on G with identical squared lengths on selected edges. Fix starting vertex of first cycle, choose its two positions independently in P_m (n² choices). The displacements on that cycle, independently oriented around cycle in p and q, are in B_m, equal norm on corresponding edges and separately sum to zero. Number ≤N_k^m(0,0)=O(m^{2k−2})=O(n^{k−1}). Positions determined by anchor and displacements; requiring each position in P_m and injectivity only reduces count. For each next ear of length ℓ, both endpoints in each current assignment are already fixed. If distinct endpoints, injectivity gives A and B (endpoint minus start position) both nonzero. For ℓ=2 use positive/equal or unequal S bound, which is O(m²), since zero-zero case excluded. For ℓ≥3 use uniform full convolution. A closed cyclic ear has both endpoint sums zero, length≥3, so full convolution applies there too. In all cases number of extensions of the pair is ≤O_ℓ(m^{2ℓ−2})=O_ℓ(n^{ℓ−1}), exactly one factor n for each new vertex. Multiplying over all ears yields energy
\[
O_G(n^2 n^{k-1} n^{v-k})=O_G(n^{v+1}).
\]
For v fixed, number of injective assignments is n(n−1)...(n−v+1)∼n^v. Cauchy–Schwarz applied to their measurement-vector fiber sizes gives image cardinality at least (number assignments)^2/energy=Ω_G(n^{v−1}). Upper O_G(n^{v−1}) for any connected graph follows by anchoring one vertex at zero and counting at most (2m−1)^{2(v−1)} relative integer coordinates (translation invariance). This proves exact square-grid order for all bridgeless graphs, including all cycles. Singleton trivial as stated.

## 4. Full graph classification, including every bridge component

Let G connected and delete b bridges, giving b+1 components H_i each bridgeless (or singleton). Justification: any nonbridge edge belongs to a cycle, all edges of that cycle nonbridges, so deleting bridges cannot turn remaining nonbridge into bridge. Contracted component graph is a tree, as a cycle or parallel two-edge loop alternative would contradict original bridge status. For each H_i with v_i vertices, internal label cardinality on P_m=Θ_G(n^{v_i−1}) by §3 or singleton, though for upper only anchor count is needed. Each bridge label is 0 or a positive sum of two squares up to 2(m−1)². Landau–Ramanujan counts S(X)~K X/√log X for positive such integers; hence total image ≤product of internal upper and (1+S(...))^b =O(n^{v−1}(log n)^(-b/2)), since Σ(v_i−1)=v−b−1.

For lower, as previous bridge manuscript, take ℓ=floor(m/[10(b+2)])≥2 for large m. Independently choose each component label from D_{H_i}(P_ℓ), representative assignment, and each bridge squared length a positive sum of two squares L≤(ℓ−1)². Root component tree, each child anchor is its incoming bridge endpoint, root anchor arbitrary. Subtract each representative anchor so all component displacements have infinity norm ≤ℓ−1. Place root anchor at floor((m−1)/2) in each coordinate. Recursively place child anchor at already placed parent outgoing endpoint plus some integer vector of squared norm L (infinity norm ≤ℓ−1), translate child relative representative accordingly. Tree condition ensures no other prescribed incoming position. Total deviation from root center ≤(2b+1)(ℓ−1)<m/5, all positions in P_m for large m. Different choices of labeled internal lengths or bridge labels differ in at least one coordinate of the realized total vector. Possible inter-component coincidences allowed by original P^V domain. Thus exact lower product ≥(∏ |D_{H_i}(P_ℓ)|) S((ℓ−1)²)^b. By §3 on all bridgeless components and ℓ fixed fraction m, this is Ω(n^{v−1}(log n)^(-b/2)). This completes main theorem, removes entirely the rigid-block restriction from the previous result and shows bridge count is the exact entire square-grid logarithmic exponent.

## 5. Small exact integer diagnostic (not proof dependency)

Exhaustive JS enumeration of R_M and S_M pair sums for M=1,2,3,4, including zero displacement, confirms the formulas S(0,0)=|R| and exact closed triangle/quad counts. The sequences for |R| are 33,129,289,513; N3(0,0) are 289,2593,10753,29569; N4(0,0) are 7009,200833,1465185,5947905. Maximum S on unequal-length endpoint pairs is 12,28,44,60; maximum S on equal nonzero endpoints is 10,36,78,136. These are finite sanity checks only; asymptotic theorem follows from §§2–4.

Conclusion: a full sharp graph-by-graph square-grid classification resolves the grid-model ambiguity stated in source §5.1–6.4. For literal Conj6.6 negative answer remains previous bridge result; this companion proves exact grid necessity and sufficiency of bridge-freeness for no logarithmic loss, not the arbitrary-planar-set sufficiency conjecture. No external review, novelty certification or formal proof claim.