# Stronger upper bounds on the extremal planar cover coefficient, by sparse periodic decoration

Internally audited companion to the [DPRZ periodic/pillowcase theorem](README.md), 28 December 2026. Two independent mathematical cold reviews plus director reconstruction passed. Same program; no additional named question or optimal-lower claim.

Source: Dembo–Peres–Rosen–Zeitouni, Ann Math 160 (2004), 433–464, §9 item3, printed p462, https://annals.math.princeton.edu/wp-content/uploads/annals-v160-n2-p02.pdf. Its candidate universal asymptotic lower constant C_d=d tan(pi/d)/(4pi), specifically d=3,4,6, is disproved by the parent. Mendonça Phys Rev E 84, 022103 (2011), https://arxiv.org/abs/1106.4227, numerical predecessor, is credited. Parent theorem itself derives periodic Green/cover constants using DPRZ exact square cover law and Zhai arXiv1407.7617 cover/GFF concentration; no generalized GFF priority claim. Repo and indexed prior gate in parent (source IDs and names exact zero, numerical prior found); this is a mathematical strengthening, not exhaustive priority certification.

Define c_d^* as the infimum over sequences of finite simple connected planar graphs with |V|→∞ and maximum degree exactly d of liminf tau(G)/[|V|(log |V|)^2], where tau is worst-start expected discrete-time cover. Then
```
 c_3^* ≤ sqrt(3)/(2pi),
 c_d^* ≤ 1/(2pi) for d=4,5,
 c_d^* ≤ 1/(2pi sqrt(3)) for all d≥6.
```
In particular c_d^*≤(2/d) C_d for d=3,4,6, an upper bound on the infimum at half or less of the source proposed degree-four or degree-six coefficient and 2/3 for degree three. (For d=4 the ratio=1/2 and d=6=1/3.) No equality or lower bound for c_d^* is claimed. In fact there are single graph sequences with normalized cover times converging to these displayed upper constants in probability and every fixed positive moment uniformly over starting states.

## 1. Original periodic base and inversion

Use the usual square and triangular planar embedded lattices, on even q×q periodic tori, with one vertex per cell and edge directions e1,e2 for square, e1,e2,e1−e2 for triangular (in appropriate equilateral Euclidean basis). Inversion x↦−x preserves their geometric embeddings. Every unoriented edge orbit has size two: an edge from x to x+a could be fixed only if 2x=−a, impossible at even q because each a has a nonzero odd coordinate. Quotient has no loops by same parity. It is simple: two incident edges from a representative x could have the same quotient endpoints only if their other endpoints x+a,x+b have the same inversion class. For distinct directions a,b, this entails 2x=−a−b. If a,b are not opposite, their nonzero residues mod2 are distinct among e1,e2,e1−e2, so impossible. If opposite, x fixed and the edges themselves form one orbit. These checks also apply to square. Parent pillowcase argument gives planar quotient. Effective corrected conductance matrix K equals I for square, [[2,−1],[−1,2]] for triangular; determinant 1 and 3 respectively, computed by summing directional squares.

Honeycomb use two vertices A_x,B_x with edges A_x−B_x,A_x−B_{x+e1},A_x−B_{x+e2}. Embed via equilateral lattice translations and offset of the two types (standard honeycomb geometry); choose relative type positions ±t about each cell center, which is always possible by recentering the coordinate origins. Half-turn x↦−x+s on the cell origin, with s=(1,1), exchanges A_x↔B_{−x+s}. This is a geometric point reflection composed with a lattice translation on the periodic torus. Since q even, for any z∈{0,e1,e2}, 2x=s−z impossible, so no fixed unoriented edges or quotient loops. A quotient vertex has a unique A_x representative, and an original edge A_x−B_{x+z} maps to unordered pair {x,−x+s−z}. If two such pairs equal, either the A labels coincide and thus offsets coincide, or the A labels interchange and the offsets coincide (their common sum is s−z); in the latter case edges are inverted partners. Thus quotient simple. Inversion of the geometric torus, shifted center or not, has four branch points and sphere quotient. K=I−11^T/3 by minimizing u²+(theta1+u)²+(theta2+u)², det=1/3.

All these base graphs connected, embedded, with degree r=3,4,6 respectively.

## 2. Sparse edge subdivision in a large fixed supercell

Fix any large even integer L≥4, group the original cell lattice into L×L supercells; then take n×n tori of supercells (original side q=Ln even), n→∞. Pick one original edge and its inversion image and all translates by L Z² as a selected set E_s. This set is invariant under the chosen inversion; at most two edge types in each supercell, at least one, and each is subdivided exactly once by inserting its geometric midpoint. Inversion remains a fixed-per-label permutation with bounded integer shifts on the supercell labels. Every new edge orbit has size two: a fixed subedge would imply that its original edge is invariant, since the subdivision mapping preserves its two original endpoints as a set; original edge orbits were free. The quotient graph of the subdivided graph is precisely the graph obtained by subdividing the corresponding selected edges of the already simple quotient. Indeed edge orbits have size two, so a midpoint orbit corresponds to exactly one original quotient edge; the two quotient subedges have distinct old endpoints. It is connected, simple and embedded on sphere. Subdivision preserves original degrees, midpoints degree2.

The effective matrix K_L of the subdivided **supercell**, defined as in the parent, satisfies
```
 K−C L^−2 I ≤ K_L ≤ K                       (Loewner order),          (1)
```
where K is the original 2×2 matrix (the cell side coordinate convention matters). Proof: for a supercell tilt theta, consider original per-cell tilt theta/L and its original minimizing correction. Writing coordinates x=L z+r, r∈{0,...,L−1}², the potential theta·z + theta·r/L + h_a(theta/L) has the desired supercell gradient. Edge increments a_e on every oriented original edge are O(|theta|/L) because h_a linear. The optimal original currents j_e=c_e a_e (choose one orientation per unoriented edge type, including cross-supercell edges), are divergence-free at every vertex by the Euler–Lagrange condition on the cell correction h. Therefore they are divergence-free also on the enlarged periodic L×L cell, and these candidate increments satisfy the enlarged cell minimization exactly by stationarity of a convex quadratic. Energy is L² (theta/L)^T K(theta/L)=theta^T K theta. Thus regrouping alone leaves K unchanged in dimension two. The same conclusion can be obtained by averaging translations.

Now eliminate each new midpoint in the energy minimization: on a selected unit edge, the two unit series resistances give conductance 1/2; others stay 1. Upper K_L≤K follows by testing original minimizer. For lower, let b_e be arbitrary admissible supercell increments, with same supercell twist theta. Divergence-free j ensures Σ_e j_e (b_e−a_e)=0: difference is a periodic correction gradient. By completing squares,
```
 Σ_e c'_e b_e² ≥ 2 Σ_e j_e b_e − Σ_e j_e²/c'_e
              = Σ_e a_e² − Σ_{e in E_s} j_e²
              ≥ theta^T K theta − C |theta|²/L².
```
Here c_e=1 and c'_e=1/2 on selected edges; there are at most two such unoriented edges per supercell, including crossing edges counted once. Minimize over b. This proves (1), K_L→K and det K_L→det K>0. No homogenization estimate is imported.

## 3. Make edge/vertex ratio tend to one

For fixed L, the periodic subdivided base and its quotient satisfy the parent theorem. To every selected midpoint orbit attach one pendant path of length H≥1, with H new vertices and H new unit edges. For a requested degree d≥r, d≥3, instead attach d−2 disjoint paths at each midpoint, one of length H and all the others of length one. Then midpoint degree exactly d, every original vertex degree at most r≤d, and all new vertices have degree≤2. Graph remains simple, connected and planar. (For d=3 this is just one path.) Each attachment family contains H+d−3 new vertices and same number of new edges. There is a positive density of midpoint orbits for every fixed L as n→∞, so for fixed L the limiting edge/vertex ratio rho(L,H) tends to 1 as H→∞.

Parent theorem shows for each fixed pair L,H, the normalized cover limit, uniformly in the start and all positive moments, is
```
 c(L,H) = rho(L,H)/(2pi sqrt(det K_L)).
```
The bounded attachment condition is satisfied since H,d fixed while n→∞; **do not interchange the limits inside the parent theorem**. For fixed L let H→∞ at the level of constants, then let L→∞ using (1), obtaining infimum bound 1/(2pi sqrt(det K)). Choose honeycomb when d=3, square for d=4,5, triangle for d≥6. This yields displayed bounds. In particular the source constants for r=3,4,6 were e/k times this bound, with e/k=r/2.

If a single graph sequence is desired, choose L_j→∞ even and H_j large enough that |rho(L_j,H_j)−1|≤1/j. Each parameter pair fixed, choose n_j so large that number of vertices increases to infinity, and the normalized cover variable differs from c(L_j,H_j) by at most 1/j with probability≥1−1/j uniformly in starting vertex. Also require the first j integer moments differ from the corresponding limit moment by ≤1/j (each is allowed by the fixed-parameter theorem). Diagonal j→∞ yields probability convergence and convergence of all integer moments uniformly; all positive real moments follow by UI from a larger integer moment. This is a legitimate nonquantitative diagonal existence sequence, not a simultaneous rate claim.

The exact upper constants are not proposed as necessarily optimal; finding matching universal lower bounds for arbitrary planar graph sequences is a separate question. All novelty is provisional and subject to direct specialist priority and cold review.