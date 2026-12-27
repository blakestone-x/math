# Clique-packing dimension is linear, within four of the known upper bound

Two independent internal mathematical/source audits passed ([A](rank-audit-a.md), [B](rank-audit-b.md)); priority provisional. This is a major strengthening of the previous Fourier obstruction, answering the leading asymptotics of source Question 2 for cliques. No claim of determining all exact finite d0, nor general F or intermediate-density Tuza.

## 1. Exact source and result

P. Bennett, R. Cushman, A. Dudek, X. Pérez-Giménez, *Almost-perfect packings and Tuza's conjecture in the random geometric graph*, arXiv:2606.09736v1 (8 June 2026), https://arxiv.org/pdf/2606.09736. §6 p25 Question2 asks to determine or bound d0(F), the minimum dimension permitting almost-perfect edge-disjoint F-packing in a reasonable radius range. For cliques, source states lower Ω(log t/log log t) from Theorem6 and Remark19, and upper d0(K_t)≤t−1 from Theorem4/Corollary5 (regular equilateral t-clique embedding). The latter is fully prior. Source Theorem4 gives error δ-fixed, κ₂(F,d,δ)n^{-1/d}≤r≤κ₃(F,d,δ), so in the dense local regime r→0 and nr^d→∞ it gives P_n→1 in probability for t≤d+1 (for every fixed δ choose source constants, eventually satisfied). This is the precise regime defining our minimal dimension. Original informal wording is addressed inasmuch as its reasonable range includes this natural regime, not geometrically different large wrapped torus radii or fixed nonlocal cube radii.

Let X_1,...,X_n iid uniform in unit cube or flat unit torus in R^d and G(X,r_n) edges at Euclidean distance ≤r_n. Fix integers d≥1,t≥3, assume r_n→0 and n²r_n^d→∞. On the torus alternatively any r_n≤r_0<1/3 with n²r_n^d→∞ works. Let P_n be the maximum proportion of graph edges covered by edge-disjoint K_t copies (0 if no edges). Put
 C=(1+1/d)(1−1/t).
For t>d+1 (equivalently C>1), every ε>0 has probability→1 that
**P_n ≤ min{1, 4(d+1)(t−1)/[(d+2)²(t−d−1)]+ε}.** (1)
Hence almost-perfect packing in the stated regime requires, for every fixed d,t,
**t ≤ d+5+4/d.** (2)
For t≤d+1 the condition is automatic; (1) not applied there.

Define d_0^loc(K_t) as the minimum integer d permitting P_n→1 in the dense local regime r_n→0, nr_n^d→∞ (existence along at least one such sequence; our obstruction forbids all such sequences and source upper works on all). Then for t≥11, (2) implies d≥5 (d1,2,3,4 upper t respectively 10,9,9,10 as integers), hence d≥t−5. Combining with the source prior upper:
**t−5 ≤ d_0^loc(K_t) ≤ t−1 (t≥11), and d_0^loc(K_t)/t→1.** (3)
Thus in this precisely stated local interpretation the possible dimension interval has width at most four, and the first-order asymptotic is exact, rather than the previous logarithmic lower estimate. The same upper/lower sandwich applies to any source interpretation requiring almost-perfect packing throughout its displayed type of reasonable range. No claim of exact gap within these four dimensions.

All probability limits n→∞ take t,d fixed. Subsequent t,d large statements are consequences of those deterministic-limit constants, not uniform triangular-array probabilistic claims. For example if t_d/d→α>1 as d→∞, RHS of (1) is (4α/(α−1)+o(1))/d, so at least a proportion 1−O(1/d) remains uncovered after first taking n large in each fixed dimension. Also for t=d+c, fixed integer c≥6, the bound tends to 4/(c−1)<1, giving a positive uncovered fraction even for clique only finitely larger than ambient dimension.

## 2. Deterministic centered Gram moment inequality

For any t points x_1,...,x_t∈R^d, translate their mean to zero. Let G_ij=<x_i,x_j> be their centered Gram matrix, q_i=G_ii, Q=tr G. Then G is positive semidefinite, rank≤d, and every row sum vanishes. Define D_ij=||x_i−x_j||²=q_i+q_j−2G_ij, including D_ii=0. Direct expansion yields
 Σ_{i,j} D_ij=2tQ,
 Σ_{i,j} D_ij²=2tΣ_i q_i²+2Q²+4Σ_{i,j}G_ij².
The cross term −4Σ_{i,j}(q_i+q_j)G_ij vanishes because G1=0. Cauchy–Schwarz gives Σq_i²≥Q²/t, and rank and PSD imply tr G²≥Q²/d by Cauchy over nonzero eigenvalues (also true when G=0). Thus Σ D_ij²≥4(1+1/d)Q².

Use a,b for the means over unordered distinct edges of the squared and fourth-power Euclidean distances, respectively, i.e. a=Σ_{i≠j}D_ij/[t(t−1)]=2Q/(t−1), b=Σ_{i≠j}D_ij²/[t(t−1)]. Hence
**b ≥ (1+1/d)(1−1/t)a² = C a².** (4)
For t≤d+1 one can replace d by min(d,t−1) to recover b≥a², not needed here. Equation (4) holds for arbitrary t points, no diameter bound, repeated points allowed. For the local random geometric graph scale points by 1/r_n so all clique edge squared lengths in [0,1]. On cube this direct geometry applies. On torus r<1/3 choose anchor and minimal lifts of its incident clique differences (norm≤r), then any pair lifted difference norm≤2r and its true minimal representative norm≤r differ by an integer vector of norm≤3r<1, hence agree. Thus all pair lengths used in the same Gram matrix are precisely the graph edge distances. 

This is a finite dimensional rank/Frobenius lower bound, not claiming novelty for Cauchy–Schwarz or centered distance identities. The new connection is applying its inequality to the empirical edge-feature measure under every possible packing. The parent Fourier companion used positive-semidefiniteness of phase vectors in quite a different inequality, yielding only log-order dimension; here rank is critical.

## 3. Empirical first and second moments of squared edge lengths

For each graph edge e put D_e=(length(e)/r_n)^2∈[0,1]. Full-graph averages A_n=Σ_e D_e/m_n, B_n=Σ_e D_e²/m_n, where m_n=|E(G)|. We have jointly
 A_n→a_*=d/(d+2),  B_n→b_*=d/(d+4) in probability.      (5)
To verify, for each of g(z)=1,||z||²,||z||⁴ multiply g of normalized displacement by the edge indicator. Difference X_i−X_j has cube density ∏(1−|z_j|)_+ (before scaling); on scaling and restricting to radius r_n, density factor→1 uniformly on unit ball as r_n→0. For torus r_n<1/2 minimal displacement uniform in [-1/2,1/2)^d, exact uniform on radius ball. Thus each expectation is κ_d r_n^d times its unit-ball average (1+o(1)); for g nonconstant additive o(1) after normalization suffices. Unordered pairs on disjoint index sets independent. For pair with one shared index, condition on shared point; remaining events independent and edge probability ≤κ_d r_n^d, so joint expectation of bounded features ≤κ_d² r_n^{2d}, covariance absolute bounded by 2κ_d² r_n^{2d}. Hence variance of each sum is O(n²r_n^d+n³r_n^{2d}); relative-to-(n²r_n^d)² variance O((n²r_n^d)^{-1}+1/n)=o(1). Denominator m_n/(binom(n,2)κ_d r_n^d)→1; in particular nonempty whp. Unit-ball radial density d ρ^{d−1} on [0,1] has moments exactly d/(d+2),d/(d+4). This proves (5) and needs no adaptive feature or simultaneous frequencies.

## 4. Almost-perfect obstruction from averaging

For packing fraction p, packed-clique means a_i,b_i each obey (4), and all cliques have the same number of edges. Their packed-edge averages a_P,b_P therefore obey b_P≥C a_P² by Jensen, even if geometries vary. If P_n→1, boundedness of D_e,D_e² implies a_P−A_n and b_P−B_n→0 in probability for any optimal packing (if p=0 define arbitrarily, event negligible). Consequently b_*≥C a_*² must hold. Compute b_*/a_*²=(d+2)²/[d(d+4)]. Thus
 (d+1)(t−1)/t ≤ (d+2)²/(d+4),
equivalently t[(d+1)(d+4)−(d+2)²]≤(d+1)(d+4). The bracket is d>0; this is exactly (2). Then the integer arithmetic and source Corollary5 give (3).

## 5. Uniform fractional coverage bound (1)

A sharper optimized one-polynomial test handles any packing, not just asymptotically complete ones. Assume C>1. Fix z∈R with 0≤Cz≤1, and define q_z(D)=D²−2CzD. Averaging in a clique and using (4) gives
 mean_{clique} q_z(D)≥C a²−2Cza=C(a−z)²−Cz²≥−Cz².
For any unpacked edge, q_z(D)=(D−Cz)²−C²z²≥−C²z². This final inequality is universal in D, and equality is feasible within [0,1] by our chosen z condition. For ANY packing fraction p, including p=0, we get full edge mean
 B_n−2Cz A_n≥−p C z²−(1−p) C²z².
For z>0 rearrange:
 p≤[B_n−2Cz A_n+C²z²]/[C(C−1)z²].
Choose fixed z=b_*/(C a_*)>0. Then Cz=b_*/a_*=(d+2)/(d+4)<1. This is the minimizing z for the limiting RHS because quadratic in 1/z with positive leading coefficient; no adaptive choice. Plug (5) to conclude simultaneously over every packing
 p≤[C/(C−1)](1−a_*²/b_*)+o_P(1)
 = [C/(C−1)]·4/(d+2)²+o_P(1)
 = 4(d+1)(t−1)/[(d+2)²(t−d−1)]+o_P(1).
Combined with p≤1 this gives (1) in the stated high-probability form. The coefficient is exactly optimized within this chosen rank-quadratic inequality, not claimed optimal among all possible geometric tests or actual packing fractions. Rearranging when t>d+5+4/d gives a positive uncovered fraction, recovering (2).

Compare source Theorem6: when t enormously large relative to d, its exponential upper bound ρ_d≤√d(3/4)^{d/2} may be much stronger. Our new bound controls clique sizes already within an additive six of the embedding dimension and exhibits the linear threshold. The bounds are complementary, not a claim our formula uniformly dominates every prior estimate.

## 6. Priority and audit scope

Source-specific primary paper checked §6 p25 and Theorem4/Corollary5 p4, plus Theorem6/Remark19. Current exact code query 2606.09736 returned zero before freeze, live main 6ab47ad792722bdf7264d2f0b159e0be6a744755. Conventional searches exact title, Gram matrix, fourth moment, linear clique dimension, targeted Hexagon/certXiv yielded original paper only and unrelated geometry. No directly matching theorem found, but priority provisional. Geometry worker separately authored previous Fourier exact Bessel companion and confirmed no overlap with this new rank argument. Credit the parent Fourier note for same empirical bounded-feature method, source itself for edge count concentration and clique embedding upper, elementary Gram rank inequalities classical. 

Audit focus: all factors t vs t−1 in squared-distance moment, aggregate clique Jensen and unused-edge test sign, d/(d+2), d/(d+4) normalization, t≥11 integer lower, source δ-fixed upper implies all shrinking dense sequences, torus unwrap restriction and no joint scaling. This yields the leading asymptotic and constant-width uncertainty interval, not exact threshold for each finite t. 
