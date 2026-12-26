# Exact TL(0) Hamiltonian degree for every even order with two distinct odd primes: an integer signed-cut transfer count

Mathematical manuscript, 26 December 2026. Two independent internal cold mathematical audits passed; original research priority provisional. Not formally verified or externally peer reviewed. Exact frozen audit source SHA256: e380513bcfa8d2666097f72a99a4d4f6e345a8118b1fcf861f38d20115d567ea.

26 December 2026. Companion to the audited all-size TL(0) spectral bridge and odd-two-prime cographic zonotope formula. Two independent cold mathematical audits passed. Same source program. TrueTuring's prior n9 disproof of Poncini–Rasmussen Conjecture B.1, and its prediction of full equality classification, retain credit. No new first-disproof or separate named result claim. Source arXiv2206.14462 Appendix B.1 EqB.13. Prior Martin–Reiner, *Cyclotomic and simplicial matroids*, Israel J. Math. 150 (2005),229–240, arXiv:math/0402206 Theorem1, §2 Eq3, Remark6, §3 Cor9, establishes ordinary two-prime cographic matroid identification, direct-sum decomposition and Tutte enumerations; the prior-derived K factor and this underpinning are not claimed novel. Odd symmetry H factor is from the separate audited companion. The present result treats the new antisymmetric coefficient block by a genuinely integral transfer count, because the signed projection has actual holes.

## 1. Exact statement

Let n=M p q where p,q distinct odd primes and M=n/(pq)=2^a p^{b−1}q^{c−1} with a≥1,b,c≥1. Write s=(p−1)/2, t=(q−1)/2 (choose p<q without loss). For connected multigraph G with e edges, v vertices let
    C(G)=Σ_{B⊆E: (V,B) connected} 2^{e−|B|}
        =2^{e−v+1} T_G(1,3/2).
K_{p,q} is complete bipartite. H_{p,q} is the odd companion graph: one center, s left and t right vertices, each other vertex singly joined to center, and two parallel edges per left/right pair. Integers U_{s,t} defined by the following finite formula:
    A_s={−1,0,1}^s, V_s={−3,−2,...,3}^{2s}.
For v=(u_1,v_1,...,u_s,v_s)∈V_s define its signature
    S(v)={x∈A_s: there exists y∈{−1,0,1} with
           |u_i+x_i+y|≤1 and |v_i+x_i−y|≤1 every i}.
For every nonempty subset W⊆A_s let
    b_s(W)=#{v∈V_s: W⊆S(v)}.
Then
    U_{s,t}=Σ_{∅≠W⊆A_s} (−1)^{|W|+1} b_s(W)^t.             (1)
This is an explicit finite exponential sum in t with integer bases and coefficients depending only on s. In particular for p=3 (s=1),
    U_{1,t}=3·19^t−2·10^t.                                    (2)
For p=5 (s=2), exact finite signature enumeration gives
    U_{2,t}=9·211^t−12·100^t−8·54^t+16·50^t−4·46^t.            (3)
The latter coefficients verified by standalone exhaustive checker below. Both formulas include t≥1 as pure transfer identity, though p,q distinct primes imply t≠s.

**Theorem.** Exact minimal polynomial degree of h_0 in full unquotiented TL_n(0), for every such even n, is
    l^{(n)}_{0,0}=2 C(H_{p,q}) U_{s,t} [C(K_{p,q})]^(M/2−1).   (4)
This uses the parent theorem that E_n={Σ_{j=1}^{n/2−1} ε_j(2cos(π j/n)): ε_j∈ternary} gives degree 2|E_n| for even n, all energies carrying a size-two Jordan block. It makes no new spectral or diagram proof claim. The arithmetic factor U is exact (not an upper bound from real polyhedral projection). For fixed smaller prime p, its computation requires preprocessing depending only on p, then a finite exponential sum for arbitrarily large q, instead of enumerating exponentially many full cyclotomic ternary vectors. C(K),C(H) are the two ordinary graph counts from parent, themselves independent of M. No polynomial-time bound in both primes jointly asserted.

Examples:
  U_{1,2}=883, U_{1,3}=18577, U_{2,3}=72896323.
  n30 (p3,q5,M2): 2·691·883=1220306.
  n42 (p3,q7,M2): 2·15089·18577=560616706.
  n70 (p5,q7,M2): 2·60443971·72896323=8812286466837266.
  Increasing prime powers multiplies by C(K) to the appropriate integer power in (4). For instance n60 M4 has additional C(K3,5)=1360291 factor relative to n30. No first-disproof claim.

## 2. Exact residue splitting for even n

Write z=exp(π i/n), primitive 2n root. Since z^n=−1, the cos generators have the representation
    z^j+z^-j = z^j−z^(n−j), 1≤j<n/2.
Hence E_n equals values Σ_{e=0}^{n−1} T_e z^e with T_e∈{−1,0,1}, T_{n−e}=−T_e for nonzero e, and T_0=T_{n/2}=0. Conversely all such antisymmetric coefficient arrays correspond to unique ternary choices at j<n/2.

Put v=z^M, primitive 2pq root, and w=−v, primitive pq root (pq odd). The field Q(v)=Q(w), and [Q(z):Q(w)]=φ(2n)/φ(pq)=M, because M=2^a p^{b−1}q^{c−1}, a≥1. As z^M=v, the M powers 1,z,...,z^(M−1) form a field-extension basis. Group indices e=r+Mk with r∈{0,...,M−1}, k=0,...,pq−1. The r-component of energy is
    z^r Σ_k T_{r+Mk} v^k = z^r Σ_k X_k w^k,
    X_k=(−1)^k T_{r+Mk}.
The r-residue and M−r-residue contributions for r neither 0 nor M/2 are complex conjugates determined by one another: paired exponent n−e gives T_{n−e}z^(n−e)=(−T_e)(−z^-e)=T_e z^-e. Each representative r=1,...,M/2−1 allows arbitrary unrestricted ternary pq-tuple X_k, since neither zero endpoints nor self-pairing occur. As the field decomposition is direct, the number of possible values per pair is precisely C(K_{p,q}) by the ordinary companion (cographic quotient of unrestricted coefficient sums). Distinct pairs independent, and global equality iff each component agrees.

At r=0, k maps under exponent reflection e→n−e to pq−k, and sign reflection of T gives X_{pq−k}=X_k because pq odd. Also X_0=0. Thus the r=0 component is exactly the symmetric central block of odd companion, with count C(H_{p,q}). No zero cosine label enters.

At r=M/2, reflection e=M/2+Mk→n−e=M/2+M(pq−1−k). The new X_k is now antisymmetric under k→pq−1−k (parity of pq−1 even). Its sole fixed point k0=(pq−1)/2 is exactly e=n/2 and coefficient zero. Relabel j=k−k0 modulo pq, giving independent antisymmetric coefficients Y_j=−Y_{−j}, Y_0=0, and value
    z^(M/2) w^k0 Σ_j Y_j w^j.
The prefactor is nonzero, so does not change number of values. This last count is U_{s,t}, established next. All residue choices independent except within each stated pair by construction. Hence |E_n|=C(H) C(K)^(M/2−1) U, and the parent even Jordan factor2 gives (4). This includes M=2, where there are no ordinary paired residues.

## 3. The antisymmetric signed-cut quotient, parity obstruction

Use primitive p,q roots α=w^q, β=w^p, and CRT index e↔(i,j) such that w^e=α^i β^j. Inversion acts (i,j)↦(−i,−j). As in Martin–Reiner and parent odd companion, rational coefficient map Σ t_{ij}α^iβ^j has kernel exactly t_{ij}=R_i+C_j: row and column translates vanish by primitive-root sums, dimension p+q−1 equals pq−φ(pq), proving exact equality. For antisymmetric arrays t_{−i,−j}=−t_{ij}, averaging a representation against its reflected negative gives R_i=(R_i−R_{−i})/2 (and similarly C), so they can be taken odd individually with R_0=C_0=0. Conversely any odd potentials give antisymmetric kernel. This holds over Q; integral differences force actual integer R_i,C_j by axis values t_{i0},t_{0j}. No additional parity factors from duplicated entries.

Choose one representative i=1,...,s of each nonzero ±i mod p, j=1,...,t for q. Independent coefficient coordinates are:
  x_i = t_{i,0} on row axes,
  y_j = t_{0,j} on column axes,
  a_{ij}=t_{i,j}, b_{ij}=t_{i,−j},
all in ternary; opposite entries forced negative. The kernel action adds arbitrary row/column potentials to x,y and respective sums R_i+C_j and R_i−C_j to a,b. Therefore exact quotient invariant coordinates are
    u_{ij}=a_{ij}−x_i−y_j,
    v_{ij}=b_{ij}−x_i+y_j.                                    (5)
Equality of these residuals iff difference is kernel: subtract axes, all coordinates match, and conversely. Every residual integral in [-3,3]; actual allowed residual arrays are exactly those admitting a choice of ternary x∈A_s,y∈A_t with
    |u_{ij}+x_i+y_j|≤1, |v_{ij}+x_i−y_j|≤1  every i,j.         (6)
Then a,b defined by these integral values are automatically ternary. Thus the quotient is a signed cut with one unary coordinate anchoring each vertex and paired sum/difference edges between every left/right pair. This gives an exact integer characterization, avoiding a false unimodularity assumption.

In fact the real projected cube [-1,1]^{s+t+2st} has lattice points not hit by ternary vertices. Example s=1,t=2 and residual columns (u,v)=(0,−1),(2,1). Real axis x=y_1=y_2=−1/2 makes a_11=−1,b_11=−1,a_12=1,b_12=1, all valid. But for ternary x, none works:
x=−1: first column a bound requires y_1≥0, b bound requires y_1≤−1.
x=0: second a bound requires y_2≤−1, b bound requires y_2≥0.
x=1: second a bound requires y_2≤−2.
The quotient lattice is the entire Z^{2st} since arbitrary integer residuals realized by setting axes zero and arbitrary integer a,b. Thus this integer residual truly is a hole in projection of the ternary cube, not a parity artifact from wrong lattice normalization. In contrast to unsigned-cut floor rounding, signed sum inequalities may fail under floor/nearest rounding; real signed zonotope Ehrhart or arithmetic Tutte numbers alone do not give this count. This explicit obstruction is why we instead use exact discrete states.

## 4. Transfer formula and complexity

For fixed residual array column j let V_j=(u_{ij},v_{ij})_{i=1}^s∈V_s. Condition (6) is exactly that some common row state x∈A_s belongs to S(V_j) for every j. Column states y_j can be chosen separately once x fixed. Thus residual array is attainable iff intersection of its t column signatures is nonempty. Every sequence of attainable residual columns describes one quotient class, no extra multiplicity for possible witnesses x or y.

For x∈A_s denote event (combinatorial subset of V_s^t) E_x that x belongs to every column signature. We count the union of these finite sets. For nonempty W⊆A_s, their intersection has exactly b_s(W)^t elements because columns are independent choices from the set of vectors whose signatures include W. Ordinary inclusion-exclusion is precisely (1); no probabilities or limiting approximations.

One efficient explicit preprocessing: enumerate all 7^{2s} vectors v, compute S(v) by testing at most 3^{s+1} row/column combinations with s inequalities, and histogram h_s(S)=#vectors of exact signature S, ignoring empty. A usual superset zeta transform over the 3^s row-state subsets computes all b_s(W)=Σ_{S⊇W}h_s(S), in O(3^s 2^{3^s}) integer additions; each counted column vector size bounded by 7^{2s}. Consolidate (1) by integer base q0=b_s(W): coefficient d_s(q0)=Σ_{W nonempty:b_s(W)=q0}(−1)^{|W|+1}. Then U=Σ_{q0≥1} d_s(q0) q0^t; q0=0 irrelevant for t≥1. Number of bases≤7^{2s}, evaluation uses integer exponentiation. This is a finite closed exponential-sum expression in larger-prime parameter t, with preprocessing independent of t; not merely re-enumeration of all ternary pq energies. It becomes costly when s grows; no uniform polynomial-time claim. A direct alternative is intersection-state transition matrix: current allowable row-state set W starts A_s, each column signature S with multiplicity h_s(S), update W→W∩S, discard empty. Number after t transitions is U. This nonnegative dynamic program avoids cancellation and has ≤2^{3^s} states. Symmetry U_s,t=U_t,s follows directly from exchanging axes and swapping/negating the second residual coordinate in (5) (u unchanged transposed, v negated transposed). Thus can always select smaller prime for preprocessing.

For s=1 the possible nonempty exact signatures on rows (−1,0,1) have multiplicities:
  {−1}:9, {0}:2, {1}:9,
  {−1,0}:7, {0,1}:7, {−1,1}:0,
  {−1,0,1}:3.
This table can be verified manually: at any fixed x, three y choices shift a 3×3 square by one along an anti-diagonal, union count 27−4−4−1+1=19. For adjacent x overlap count10, opposite extremes overlap3, triple overlap3 (or inspect 7×7 integer residual grid). Subset inclusion-exclusion then gives 3·19^t−2·10^t−3^t+3^t=(2).

For s=2, enumerate 7^4=2401 possible vectors, 9 row states, and 511 nonempty subsets; the consolidated coefficients from exact transform are:
    base 211 : coefficient 9
    base 100 : coefficient −12
    base 54  : coefficient −8
    base 50  : coefficient 16
    base 46  : coefficient −4
all other nonzero bases canceled. This is formula (3), certified by the reproducible standalone integer code below. For example t=2 gives U_2,2=288897 (algebraic transfer, not a distinct-prime case); t=3 gives 72896323. t=4 gives 16653140697 (again general transfer). t=1 matches U_1,2=883 by symmetry.

## 5. Replay and priority

The separately attached JS checker uses exact small integer counts for preprocessing s=1,2 and BigInt for exponentiation, with both signature superset transform and nonnegative intersection DP available; no floating spectral rounding. Independently, polynomial reduction modulo Φ_15 and Φ_21 of the explicit antisymmetric sums Σ_{j=1}^{(pq−1)/2} ε_j(w^j−w^-j), performed with integral vectors, gives 883 and 18577 respectively (direct full arithmetic replay), matching transfer U_1,2 and U_1,3. The unsigned graph counts independently cold audited in parent (H35=691,H37=15089,H57=60443971; K35=1360291). Separate signed transfer checker frozen alongside and actual execution performed; see parent handoff for exact file/hash. All displayed counts are integer.

Direct primary source arXiv2206.14462 EqB.13 (degree conjecture already refuted by TrueTuring), direct Martin–Reiner arXivmath/0402206 Thm1 plus §3 (ordinary cyclotomic matroid and Tutte prior) were inspected. Conventional exact searches for Poncini–Rasmussen even ternary signed graph/cyclotomic degree factors returned related but different cyclotomic adjacency-matrix signed graph literature, not this exact anti coefficient quotient formula. Worldwide priority remains provisional, as does all companion work. No separate named solve, no novel ordinary graph matroid claim, no arbitrary signed-zonotope hole theorem (only explicit counterexample and exact integer count for this family), no formula for ≥3 distinct odd primes. No public edits.
