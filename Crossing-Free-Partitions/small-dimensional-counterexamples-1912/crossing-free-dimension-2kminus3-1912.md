# Isolated crossing-free partitions in dimension 2k−3 with k(k−1) points
22 Dec 2026. Strong dimension improvement of crossing-free-partitions-k4-k5-counterexamples-1905.md. Candidate theorem pending independent audit; root algebra already checked. Full disproof of k4,5 conjectures independent of this improvement. In particular k=4 has 12 points in R5, k=5 has 20 points in R7, both general position existence. General k≥6 original authors have smaller dimension R3, so our advance for those k is only explicit abstract construction.

## Theorem
For every k≥4, there is a set of k(k−1) points in R^{2k−3} in general position with an immovable k-partition (all parts of size k−1), and the fixed radial partition graph at the origin is disconnected. All claims hold equally before perturbation, with an explicit rational coordinates algorithm.

## Vandermonde slice
Let N=binom(k,2), D=binom(k−1,2), E=binom(k−2,2)≥1, l=D−E=k−2. Use antisymmetric coordinates x_ab=−x_ba with standard orientation a<b. Index all unordered pairs in lexicographic order by integers t_e=0,...,N−1. Let A be E×N with A_{a,e}=t_e^a for a=0,...,E−1 (0^0=1). Every E-column submatrix invertible Vandermonde. Ambient H=ker A has dimension N−E=2k−3. Identify it with Euclidean space linearly (delete any E pivot coords, or choose an orthonormal basis).

For class i we fix all incident coords x_ij=1 and let free index set J_i be D nonincident pairs. Choose rational center c_i∈H with these fixed incident coords by solving A_{P_i} c_{P_i}=−A x_incident for any E-element pivot subset P_i⊂J_i, setting other free coordinates zero. Direction space W_i comprises all vectors supported on J_i and in H, dim l.

There is a rational vector u_i∈W_i supported everywhere on J_i whose signs on those indices alternate in lex order: set u_{i,e}=1/∏_{f∈J_i\{e}}(t_e−t_f) for e∈J_i and zero on incident pairs. Lagrange interpolation of z^a in D nodes, comparing coefficient of z^{D−1}, shows Σ_e t_e^a u_{i,e}=0 for every a≤D−2, including a=0,...,E−1 as E≤D−1. Denominator sign alternates with index, and nonzero. Normalize each u_i by positive scale so min_{e∈J_i}|u_{i,e}|=1, and put U=max_i ||u_i||∞≥1.

Alternating signs along lexicographic edge order of complete graph on m=k−1≥3 labels imply tournament with neither winner nor loser. Indeed any vertex with ≥2 later labels has alternating signs on its own consecutive outgoing-index edges. Penultimate vertex's edge from antepenultimate and its own edge to last have indices differing by 2, hence same standard sign and opposite incident directions. Last vertex's two edges from last two predecessors have indices differing by 1, hence opposite incident directions. Thus every vertex has a win and loss; reversal too. This argument is on the induced ordered J_i (relative order lex unaffected by deletion). Consequently if all nonincident signs of a point equal signs u_i or −u_i, for every j≠i some m≠i,j has p_jm<0.

## Class simplices and bounded region
We choose quantitative constants in an order avoiding circularity. Let C=max_i ||c_i||∞. For every pair j,m define Q_{jm}=set of E edges avoiding both j,m and let Q^c be its complement. Let K=max_{j≠m} ||A_{Q_{jm}}^{-1} A_{Q^c}||_{∞→∞} (max absolute row sum). Finite rational. Define Q0=2(1+8U), Q=(1+K)Q0, M=Q+8U+C+1. These bounds will control forced q and r coordinates independent of large scaling.

For each i, choose one free coordinate h0 (can choose a nonpivot coordinate) with u_i,h0≠0. Choose rational basis w_{i,h}, h=1,...,l−1, of W_i∩{x_h0=0}; in particular take nonpivot free coordinate basis vectors with their pivot coordinates determined by A null equations, omitting h0. Put w_* =−Σ_h w_h. Choose positive rational R so large that for every x∈W_i with ||x||∞≤M, the expansion x−(x_h0/u_i,h0)u_i=Σ_h β_h w_h has Σ_h|β_h|/R≤1/100 and each |β_h|/R≤1/(100l). Such R exists from bounded linear coordinate maps; with nonpivot basis from above β_h=x_h−x_h0 u_h/u_h0, so |β_h|≤M(1+U), and R≥100l M(1+U) suffices. Set all class vertex deviations R w_h and R w_*.
Let W=max_i max(||w_h||∞,||w_*||∞). Choose B ≥ max(8, 10M, 2(C+RW)), rational (increase strictly if desired; B>0). Then define the class P_i of l+1=k−1 points
c_i+B u_i,
c_i−B u_i+R w_h for each h=1,...,l−1,
c_i−B u_i+R w_*.
Directions all in W_i, incident coords fixed. Nonincident magnitudes ≥B−(C+RW)≥B/2>0; all signs exactly u_i or −u_i as desired, and full vector norm ≤ B U+C+R W ≤2 B U. All hulls C_i=conv(P_i) disjoint by shared incident coordinate x_ij=±1. The negative vertices form affine simplex of dim l−1 in hyperplane h0 fixed; positive outside, whole C_i dimension l.

Cube lemma: for x∈W_i with ||x||∞≤M, write α=x_h0/(B u_i,h0) with |α|≤M/B≤1/10; z=x−α B u_i=Σ_h β_h w_h as above. Put s0=(1−α)/2. Barycentric coefficients for c_i+x:
λ+=(1+α)/2,
λ_*=(s0−Σ_h β_h/R)/l,
λ_h=λ_*+β_h/R.
They sum to1 and reconstruct c_i+x as direct substitution, since coefficient on B u is λ+−s0=α and deviation coefficients λ_h−λ_*=β_h/R. Strict positivity: λ+>.4, λ_*≥(.45−.01)/l=.44/l, λ_h≥.43/l. Hence bounded region c_i+W_i∩{||x||∞≤M} lies in relint C_i.

## Blocking moves
For any p∈P_i and j≠i, take m≠i,j with p_jm=−s<0 guaranteed by alternating tournament; s≥B/2. Set t=2/(s+1), so t≤4/B≤1/2 and t||p||∞≤8U. Prescribe q_jv=1 for v≠j, q_mv=(1−t p_mv)/(1−t) for v≠m,j. These are all coordinates incident to j or m; bound max≤Q0. Determine the remaining E coordinates (those avoiding both j,m) uniquely by solving Aq=0; their norm ≤KQ0, so full q norm≤Q. This q belongs to class affine hull of C_j, and ||q−c_j||∞≤Q+C<M, so q∈relint C_j. Let r=tp+(1−t)q∈H. Then r_mv=1 for v≠m,j directly, r_mj=ts−(1−t)=1. Hence r in class m affine hull, with ||r−c_m||∞≤8U+Q+C<M, thus r∈relint C_m. This rational witness blocks move to j by untouched third class m. Every move blocked. Generic hook partition distinct as in main proof.

## Stability
W_j∩W_m is supported on E edges avoiding both j,m and in kerA, so zero (Vandermonde invertible). Thus dim(W_j+W_m)=2l=2k−4=N−E−1. Both subspaces vanish on coordinate jm; sum equals H∩{x_jm=0} because vector p−q∈H with nonzero jm coordinate shows this hyperplane has exactly codim1 in H. Adding p−q spans H. As r lies in the relative interiors of enlarged hull and C_m, weak separator impossible; strict stable crossing persists. Finitely many moves, disjointness strict, perturb in H to GP. Original incident separators through origin radial. No collinear rays across classes: proportional factor must −1 by shared coordinate, but nonincident magnitude ≥B/2>1 incompatible with other's incident coords. Within a class factor1 forces equality. Choose two site directions from same class plus k−2 distinct other sites; perturb site vectors to avoid ties, preserving own-site assignments. This gives different radial Voronoi partition at origin, proving fixed radial graph disconnected. Separate rays and origin coordinate separation survive small GP perturb.

## Exact verifier
crossing-free-dimension-2kminus3-verifier-1912.js implements the above using normalized BigInt fractions, t_e indices, first E free pivot coordinates, explicit R,B ceilings, and exact moment/barycentric/crossing checks. Replay PASS:
k4 ambient5,12 points,36 moves, R=432000, B=864006;
k5 ambient7,20 points,80 moves, R=1718963700, B=285347974476;
k6 ambient9,30 points,150 moves, R=568978304108000, B=5592867069946958968.
Verification complements, not required for analytic proof. No minimum dimension or point-count claims. Exact primary source Gómez-Galicia et al. arXiv:2612.34065v1 §6. This improves k5 dimensions over 1906 and gives same k4. Root and ST/Move audits requested.
