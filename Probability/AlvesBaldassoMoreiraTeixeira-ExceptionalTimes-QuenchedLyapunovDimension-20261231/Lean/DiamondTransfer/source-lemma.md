# Exact ordinary-diamond quenched arm bounds (for the ABMT Q2 companion)

For the diamond seed consisting of two disjoint length-two paths, let p=(sqrt(5)−1)/2, b=p², c=p³, D=2p². The crossing map is f(x)=1−(1−x²)²; f'(p)=ζ=4p². For an individual edge e, use the source ABMT Eq7.8 per-edge transfer matrix M_e(t): three columns specify tail, head or both endpoints of e; three rows describe joining to only left terminal, only right terminal or both, by seed percolation with e deleted. For standard path orientations from a to b, the two distinct matrix types at p are

 L=[[p, 0, c],[0,b,0],[b,c,D]],
 R=[[b,0,0],[0,p,c],[c,b,D]].

Each arises twice in the four-edge seed. Reversing an edge orientation swaps the first two columns of its matrix; terminal rows stay unchanged. These matrices follow by enumerating the eight configurations of the three remaining edges: for edge a–u, the alternate two-edge terminal path conducts with probability p², and edge u–b independently conducts with probability p. In columns tail, head and their union, left-only probabilities are 1−p², 0, (1−p)(1−p²); right-only probabilities 0, p(1−p²), 0; both probabilities p², p³, p²+(1−p²)p. Using 1−p²=p and 1−p=p² gives the displayed L. Reflection exchanges terminal roles and standard oriented endpoint columns to obtain R.

For any nonnegative vector z, let ||z|| denote its l1 norm. Every column sum of L or R is either p or1. In each column the third-entry fraction of its column sum is at least b: these ratios are b, c/p=b, D for L; same multiset for R. A column permutation does not change this property. Thus every nonzero output y has y_3≥b||y||, regardless of the input. Any incoming z with z_3≥b||z|| satisfies
 ||M_e z|| ≥ p||z||+(1−p)z_3 ≥ [p+(1−p)b]||z|| = D||z||.
This uses that column3 sum is1 and the other sums at least p, and p+(1−p)p²=p+p⁴=2p². The initial vector e3=(0,0,1) has this property. In fact the output third-coordinate fraction is exactly b+(D−b) z_3/||y||, because the third-row entry in each singleton column is b times its column sum and that in the third column is D. Since ||y||≤||z||, this is at least b+b z_3/||z||. Thus the stronger invariant z_3≥p||z|| also holds from e3, using b+bp=p. Consequently if the address specifies any order of seed-edge types e1,...,en, the critical arm survival probability q_n=||M_en ... M_e1 e3|| is at least D^n, with no probabilistic assumption on addresses or orientation. In particular ζD=8p⁴=28−12sqrt(5)>1, since 27²=729>720=(12sqrt(5))². Thus the quenched decay exponent a_q=−lim n^-1 log q_n, whenever it exists, is strictly less than log ζ. 

## Product comparability, existence and finite-block bounds

For any consecutive product P of the matrices, max column sum of P equals ||P e3||. This follows by coupling endpoint-reachability experiments on identical external configurations: a root attached to both input endpoints reaches a superset of the global terminals of a root attached to either single endpoint, so its survival probability dominates, through any sequence of layers. Equivalently the mark-state support (a-only,b-only,both,dead) can be ordered by actual endpoint subset inclusion, and each transfer maps this via a deterministic isotone map prior to expectation. Dead is absorbing and omitted from M. Therefore ||P||_{1→1}=q(P)=||P e3||. For every product P, its row vector s=1^T P has the stronger property s_i≥b s_3 for i=1,2 (and s_i≤s_3 by monotonicity). This holds for the identity. Normalize s_3=1. After multiplication on the right by L, the new third coordinate is c s_1+D≤c+D=1; the two new singleton coordinates are p s_1+b≥pb+b≥b and b s_2+c≥b²+c=b. For R the roles interchange, and reversing edge orientation only swaps the two singleton columns, so the property holds in every case by induction. The new third coordinate is positive.

For products P,Q, we have the improved two-sided comparison
 D q(P) q(Q) ≤ q(PQ) ≤ q(P) q(Q).
Upper by operator norm; lower because s_i≥b s_3 and (Qe3)_3≥p||Qe3|| yield
 q(PQ)≥q(P)q(Q)[b+(1−b)p]=D q(P)q(Q).
Identity Q also qualifies. This is a uniform exact multiplicative constant D, improving the earlier b constant. For independent uniform seed-edge addresses, stationarity/ergodicity and Kingman's subadditive theorem yield deterministic λ=lim n^-1 log q_n, bounded below by log D. Alternatively for fixed block size N, the two inequalities and SLLN give almost-sure bounds (liminf,limsup) lying within the interval
 [(E log q_N + log D)/N, E log q_N/N].
Remainder blocks length<N change logarithm by bounded amount, because each transfer on the invariant cone has norm ratio at least D and at most1. Width |log D|/N tends to zero. Applying this for all N yields existence of the same deterministic λ and the finite-block brackets. In particular a_q=−λ<log ζ for all orientation choices. No numeric approximation needed.

## Strict gap from annealed exponent in standard path orientations

In the standard orientations the random M is L or R equiprobably. Their mean B=(L+R)/2 is positive/primitive (B²>0); its PF eigenvalue ρ=d_f/4 and its left PF vector w=(a,a,b_0)>0 have this exchange symmetry (uniqueness). For nonzero z in the invariant cone normalized by ||z||=1, let F_i(z)=w^T M_i z/(w^T z), i∈{L,R}. Both are positive, bounded away from zero and infinity on the invariant compact set C={z≥0,||z||=1,z_3≥b}. The weighted next-step growth given z has mean ρ, by the left Perron eigenvector identity, and therefore its mean log is at most log ρ.

Equality in Jensen occurs iff F_L=F_R. Their difference is a positive constant times (z1−z2)/(w^T z): coefficient a(p−b)+b_0(b−c)>0. If z1=z2, the L output has first-minus-second difference (p−b)z1+c z3>0 since z3≥b. Its normalized state remains in C. Thus even at a state with zero first-step Jensen loss, at least one of the next states gives positive loss at the second step. The expected total log loss relative to 2 log ρ over two independent successive transfers is a continuous strictly positive function of z∈C, hence has a uniform positive minimum Δ. Conditioning on successive two-step blocks gives E log(w^T P_{2n}e3/w^T e3) ≤ 2n log ρ−nΔ. Weighted and unweighted norms have ratios between fixed positive constants, so differ by O(1) in logarithms. The almost-sure deterministic product exponent from block comparability plus dominated convergence (per-step logs bounded) then yields λ≤logρ−Δ/2. Hence a_q>−log(d_f/4) for standard path orientations. This is a strict inequality, not a closed form for a_q. In particular if the sharp quenched dimension law 1−a_q/logζ is proved by the two-time estimates, it is strictly smaller than the earlier universal annealed upper bound.

## Certified numerical enclosure for standard orientations

Conditional on the sharp dimension formula dim_H T=1+λ/logζ from the dynamical companion (where λ is the negative Lyapunov growth rate), the exact finite-block brackets and annealed upper give

  0.818288971678561 ≤ dim_H T ≤ 0.835306483813716 .

This interval is specific to the standard path orientations, where each iid step is L or R with probability 1/2. The uniform strict-regime existence inequality above applies to arbitrary choices of the four attachment orientations; their exact exponent need not be represented by the same numerical bracket.

The accompanying certify.cpp uses only signed 128-bit integers (compiler g++ on Linux). Reproduce with:
  g++ -std=c++17 -O3 certify.cpp -o certify
  ./certify 26
It enumerates 2^25=33,554,432 words, rather than 2^26, by the exact L↔R complement symmetry: conjugation by the matrix swapping singleton statuses exchanges L and R and preserves e3 and the l1 norm, so each word has the same q as its complement. Fixing the first letter L selects exactly one representative of each pair. Each equal-weight representative contributes its log q to the average.

Every interval endpoint is a scaled integer with common positive scale S=10^15. The exact p is enclosed between adjacent scaled integers Plo,Phi, verified by (2 Plo+S)^2<5S²<(2 Phi+S)^2. Matrix entries b,c,D are produced by nonnegative interval multiplication rounded outward, and state vectors are propagated by outward floor/ceiling of the entire integer dot product divided by S. Consequently each final sum q is rigorously enclosed.

For an endpoint Q>0 representing q=Q/S, multiply Q by powers of two until Z/S∈[1,2]. Then log(Q/S)=log(Z/S)−k log 2. Compute log(Z/S) via 2 atanh(t) with t=(Z−S)/(Z+S)∈[0,1/3]. Use t's exact outward enclosure and sum the first 16 terms 2Σ_{j=0}^{15} t^{2j+1}/(2j+1), all interval operations outward. The actual positive tail satisfies
  2Σ_{j≥16} t^{2j+1}/(2j+1) ≤ 3*(1/3)^33/33 < 1/S,
where the final strict comparison is checked with integers. Add one scaled integer to the upper endpoint. Obtain log2 the same way, and use outward interval subtraction. The DFS sums lower and upper log endpoints separately as exact integers. For n=26 the output enclosed E log q_n between log_sum_lo/(2^25 S) and log_sum_hi/(2^25 S). The deterministic finite-block bracket implies
  λ_lo=(log_sum_lo/2^25 + log_D_lo)/(26 S),
  λ_hi=log_sum_hi/(26·2^25 S).
With 0<zeta_lo≤S logζ≤zeta_hi, and both λ bounds negative, the dimension lower uses λ_lo/(zeta_lo/S) and upper uses λ_hi/(zeta_hi/S), rounded outward at scale S by exact integer division. This gives the raw interval [0.818288971678561,0.842722807331695].

The upper bound can be tightened independently by Jensen/annealed growth or by the previous universal annealed dimension upper bound. For B=(L+R)/2, the positive vector v=(r,r,1) with rational r=0.27286544 and rational Rho=0.93257215 satisfies Bv≤Rho v: the two relevant component assertions are (r+c)/2≤Rho r and p r+D≤Rho (use b+c=p exactly, p+b=1). The code verifies them using upper interval endpoints as integer inequalities, so the Perron eigenvalue ρ≤Rho. Jensen (or the known annealed bound) implies dim_H T≤1+logρ/logζ≤1+log(Rho)/logζ. The log routine gives outward bound 0.835306483813716, the tighter upper used above.

Overflow is excluded: all state entries and matrix coefficients are asserted at most 2S, so a three-term dot product is at most 12S². Each log-series product is at most 4S²; each log endpoint after scaling is at most 100S in magnitude since a positive integer Q needs at most 50 doublings. At most 2^25 logarithms are accumulated. All these and all fixed Collatz products are far smaller than the signed 128-bit maximum 2^127−1. The only larger products, multiplying the accumulated log bounds by S for the final rational division, have explicit pre-multiplication assertions bounding each magnitude by 10^38<2^127. No floating-point computations are used.

## Scope

The above is an exact deterministic transfer lemma and Lyapunov calculation, not by itself a dynamical lower-bound theorem. Source §7.8 matrices and §12 Q2 credited; the companion dynamical proof must establish two-time estimates, energy and actual infinite-root connectivity. Kingman (or elementary iid block brackets) and Jensen are standard. No novelty claim on generic matrix-product methods.
