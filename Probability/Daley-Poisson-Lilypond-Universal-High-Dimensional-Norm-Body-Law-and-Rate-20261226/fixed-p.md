# The high-dimensional lilypond limit is universal for every fixed ℓp ball, including aligned cubes

**Verification update, 26 December 2026:** two separate independent internal mathematical audits of this exact proof passed. Original frozen source SHA256 `4f319fbeb21626ad5d81cfc775915581d7085cfd54181ce3e49808141366f444`; editorial status/credit update only, theorem/proof unchanged. External acceptance and priority provisional.

**Source and prior update:** Daley, 2003 Oberwolfach Report 03/52, printed p.5 ([report](https://publications.mfo.de/bitstream/handle/mfo/2799/Report_03_52.pdf?isAllowed=y&sequence=1#page=5)) explicitly asks whether the standardized grain-volume limit exists as dimension grows and asks about aligned cubes. The theorem addresses that high-dimensional question, not fixed-d cube formulas. Last–Ebert arXiv:1303.2092 proves general convex-grain existence/uniqueness; Cotar–Volkov (2004), DOI10.1239/aap/1086957574 studies lilypond on a regular tree, distinct from the weighted PWIT limit. Classical BLL and growth existence credited.

December 26, 2026. Mathematical candidate. Companion to the Euclidean high-dimensional lilypond theorem. D. J. Daley, “Germ-grain models from the lilypond growth protocol,” Mathematisches Forschungsinstitut Oberwolfach Report No. 52/2003, Applied Probability, Nov. 30–Dec. 6, 2003, printed p. 5, directly asks whether standardized typical-grain volume has a large-dimensional limit and immediately asks about similarly oriented cubes. Primary https://oa.tib.eu/renate/server/api/core/bitstreams/596cd4ed-072a-4c39-a5f6-7038da1c1bce/content#page=5 . We answer the large-dimensional question also for aligned cubes and, more generally, every fixed ℓp ball. The latter is a distinct universal conclusion; we do not interpret Daley as necessarily asking only an asymptotic cube question, and do not claim a fixed-dimensional cube solution. Last–Ebert, “On a class of growth-maximal hard-core processes,” arXiv:1303.2092, establishes general convex-grain growth existence/uniqueness and limit theory under its assumptions; we credit this prior. Barthe–Guedon–Mendelson–Naor, arXiv:math/0503650, gives classical independent-coordinate representations of ℓp balls. Direct literature checks for high-dimensional lilypond aligned cubes, ℓp balls, growth-maximal model cavity law returned those related works and no matching limit theorem. Priority provisional. The independent generalized Gaussian overlap argument was suggested by the geometry reviewer; the aligned-cube convolution proof was independently obtained in the cold audit of the Euclidean manuscript.

## Theorem

Fix p∈[1,∞], independent of d. At intensity one in R^d, let all germs of the stationary Poisson lilypond process grow simultaneously at unit speed as homothetic copies of the unit ℓp ball, with grain radius frozen permanently on first contact. Denote κ_{p,d}=Leb(B_p^d), R_{p,d} the radius at the Palm germ, and U_{p,d}=κ_{p,d}(2R_{p,d})^d. For p=∞ these are axis-aligned cubes, with κ_{∞,d}=2^d. Then for every fixed p,

  U_{p,d} ⇒ U,   E U_{p,d}^r → E U^r   (every r>0),

where the law U is independent of p and uniquely given by

  P(U>x²)=exp(−xH(x)),   H'(x)=exp(−xH(x)),   H(0)=0.

The coverage fraction θ_{p,d} satisfies 2^d θ_{p,d}→C=2∫_0^∞ x exp(−xH(x)) dx≈1.98090967459 (numerical, not a certified enclosure). In particular, for actual grain volume V_{p,d}=κ_{p,d}R_{p,d}^d, V_{p,d}/E V_{p,d}⇒U/C, including all positive moments. No result for p varying with d, differently oriented cubes or lattice germ processes.

## 1. A sufficient geometric condition

For a norm ball B_d of volume κ_d let X_1^d,X_2^d,... be independent uniform points in B_d. Assume

  for all fixed integers k≥2,   P(||X_1^d+⋯+X_k^d||_d≤1)→0.             (G)

Because B_d is centrally symmetric, all fixed choices of signs on the sum have the same law. We first show that (G) suffices for the complete high-dimensional theorem, then establish (G) for every fixed ℓp.

The threshold graph at normalized cap u>0 has edges of norm length≤a_d=(u/κ_d)^{1/d}, exact weight s=κ_d ||x−y||_d^d. Homogeneity gives a constant ball volume u and a uniform mark on [0,u] for independent uniform offspring in each threshold ball. Place the independent Pois(u) Galton–Watson tree spatially by independent uniform increments a_d X_i^d along its edges. Conditional on the finite genealogical tree, all edge increments remain iid. Two nonadjacent vertices of the spatial tree differ by a signed sum of k≥2 such vectors, so the probability of an unwanted chord tends to zero by (G).

For any pair of distinct tree centers x,y, conditional on their positions the overlap volume of the two threshold balls equals

  u·P(x+a_d X'∈y+a_d B_d | x,y),

with X' independent uniform B_d. After averaging the independently embedded positions, the overlap volume expectation is u times the probability in (G) for k+1 vectors, where k≥1 is the graph distance between x,y. Thus it tends to zero for every pair.

The actual Palm threshold neighborhood is explored by breadth first search, exposing independent unit Poisson points only in previously unqueried regions. Couple the newly exposed cloud to the independent-tree full ball cloud by discarding candidate offspring in the union of previously queried balls. At every stage the candidate cloud is independent of all past conditional on its center. For fixed depth j, process at most M vertices; truncate also if more than M total vertices have been discovered. Given the independent tree genealogy of first M centers, pairwise position laws are as above (the genealogy, including offspring counts and exploration order, can be sampled independently of all spatial marks). A discarded candidate event is bounded by the sum of expected overlap volumes over prior processed balls, using the conditional Poisson mean before revealing current offspring count. More formally enumerate possible ordered center pairs among at most M centers exposed by an untruncated independent tree. At the stage of processing current center its own offspring count is not yet sampled, and overlaps depend only on earlier positions; if a prospective uncapped stage is absent, its contribution is zero. The bound is M²u times the maximum of the finitely many probabilities in (G) for 2≤k≤2j+1 (or 2M if depth unbounded and M capped). Discarding any genealogical restriction after the conditional mean bound only enlarges the error. Nonparent extra edges between all discovered vertices, including boundary leaves, are bounded by M² times the maximum corresponding chord probability. The finite-depth independent branching tree size is tight uniformly in d, because offspring law Pois(u) is independent of d. First d→∞ then M→∞ proves exact normalized marked local convergence to PWIT truncated at u. This argument uses averaged overlap, not any deterministic bound on arbitrary centers.

Every remaining step of the Euclidean theorem is a norm-ball argument, as detailed next. Two homothetic grains with the same symmetric convex unit ball touch when the norm distance between centers is the sum of radii: the Minkowski sum of concentric scaling factors is exactly (r+s)B. All contacts therefore satisfy the same scalar inequalities as Euclidean balls, including simultaneous growth and first stops. Positive normalized edge weights are strictly ordered along disagreement paths for two capped solutions, because a contact with a no-larger radius neighbor in the smaller solution forces that neighbor radius strictly smaller in the opposite solution. The alternating smaller values strictly decrease, so no vertex repeats. Such paths of length j have expected count ≤u^j/j! by Mecke and the exact change to independent volume-coordinate increments. The no-infinite-descending-path property justifies almost-sure capped growth also without invoking general convex-grain existence. Specifically finite balls of increasing graph depth have stabilized root before every fixed cap whenever no descending path of adequate length exists; the same argument at all countably many Poisson vertices and positive rational caps gives consistent global capped radii obeying nonoverlap and first-contact rules. Consistency of different caps follows from finite growth and stabilization.

For finite trees, delete the root in each child branch. If s is the edge weight and v the capped child radius volume without root, collision with a root that keeps growing occurs at normalized radius s when v≥s, and (2s^(1/d)−v^(1/d))^d otherwise. Earliest collision across children, capped at u, gives the actual root radius. The limiting rule max(s,s²/v) follows for positive s,v, including convergent input sequences, by expanding exponentials and logs; capped finite-tree recursion is thus continuous in the limit. Descending-path truncation on PWIT has the same factorial error and is consistent for all caps. By local convergence, root capped laws converge; independent marked child subtrees give

  P(U>u)=exp(−∫_0^u P(U>s²/u)ds).

There is no atom at u>0 since hitting exactly u requires a continuously distributed mark equal to u or √(uV), with its cavity V independent of the mark, and there are finitely many marks ≤u. The ODE follows by s=√u y. Local Lipschitz uniqueness, derivative between 0 and 1, and H(1)>0 give global unique solution and exponential tail in √u, so cap convergence proves uncapped distributional convergence.

Uniform moments are also independent of the norm. For u large set 0<γ<1/2, R=u^γ and w=u^(2γ−1). A point in shell w≤s≤R with no other point within weight w must have radius-volume≥w (half the nearest-neighbor gap lower bound). If root U_{p,d}>u then nonoverlap plus arithmetic–geometric mean would imply its norm distance to this point has normalized weight>√(uw)=R, contradiction. Therefore all shell points must have a witness neighbor of weight≤w (root cannot be witness except on a null boundary). Shell count Poisson(R−w) is ≥R/2 except probability e^(−cR). Mark K distinct bad shell points and one witness for each. For each of finitely many patterns on K marked points and m distinct extra witnesses (m≤K), every component has at least two vertices and a marked vertex. Pick a spanning forest with c components; the factorial Mecke integral is at most R^c w^(K+m−c), by integrating marked roots in shell and all other vertices in edge balls. There are at least K/2 forest edges. Divide by the ≥(R/4)^K ordered marked tuples on the event all shell points bad and shell count≥R/2. Thus P(U_{p,d}>u)≤e^(−cR)+C_K w^(K/2), every fixed K, uniformly in d. This gives all positive real moment convergence. Coverage identity θ=κ_d E R_d^d follows from Palm Campbell formula and disjoint interiors. This verifies the complete theorem under (G).

## 2. Every fixed finite p satisfies (G)

Let Z be symmetric with density proportional to exp(−|z|^p) on R, and m=E|Z|^p∈(0,∞). Use iid arrays Z_{ij}, i=1,...,k and j=1,...,d. Independent uniform ℓp-ball vectors have representation

  X_i^d = T_i^(1/d) (Z_{i1},...,Z_{id})/(Σ_j |Z_{ij}|^p)^(1/p),

where T_i are independent Uniform(0,1), independent of all Z. Indeed the joint coordinate density of the Z vector is a function solely of its norm; radial polar integration of Lebesgue measure gives independent cone direction and radius, and a uniform ball radius has distribution T^(1/d). This is a classical representation, credited above.

By strong LLN, (d^−1Σ_j |Z_{ij}|^p)^(1/p)→m^(1/p), while T_i^(1/d)→1 almost surely under the natural coupling. The ℓp triangle inequality bounds the difference between Σ_i X_i^d and (dm)^−1/p Σ_i (Z_{i1},...,Z_{id}) by the sum over i of the individual norm discrepancies, each tending to zero. Another LLN therefore gives

  ||Σ_i X_i^d||_p → [E|Z_1+⋯+Z_k|^p / m]^(1/p)     a.s.

For p>1 strict convexity of |x|^p and independent mean-zero nondegenerate Z_2 show E|Z_1+Z_2|^p>E|Z_1|^p. For p=1 and each finite x, x+Z_2 has positive probability of both signs because Z_2 has full real support. Thus E|x+Z_2|>|x|, with expectation over x=Z_1. For every p≥1 adding further independent mean-zero summands cannot decrease the expectation by Jensen. Hence the limit is strictly >1 for all k≥2, proving (G). This covers p=1 including its nonsmooth polytope geometry; no strict convexity of the ball itself is required.

## 3. Aligned cubes

When p=∞, every X_i^d has independent coordinates uniform [−1,1]. Let S_k be the sum of k such independent scalar variables. Then

  P(||Σ_i X_i^d||∞≤1) = P(|S_k|≤1)^d.

For each k≥2, P(S_k>1)>0, since every summand can lie in (3/4,1). Therefore this expression tends to zero exponentially. This simplest direct argument verifies (G), no convolution comparison required. Indeed the cube overlap averages from Section 1 also decay exponentially for every fixed pair distance. A uniform bound ≤(3/4)^d for k≥2 is available by the peakedness of symmetric unimodal convolutions, but not needed. Cubes thus have exactly the same limiting normalized radius-volume law, covered-volume constant, and mean-standardized Palm grain-volume law as spheres. These conclusions are high-dimensional only.
