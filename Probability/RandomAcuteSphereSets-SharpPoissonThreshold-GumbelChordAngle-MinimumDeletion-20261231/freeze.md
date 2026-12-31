# Sharp Poisson threshold for acute random point sets on high-dimensional spheres

31 December 2026. This concerns a different model from the extremal maximum cardinality of Euclidean acute sets (Erdős–Füredi, Harangi, Gerencsér–Harangi, et al.) and from Hall–Khan's deterministic-domain acute triangle optimization. Here points themselves are i.i.d. uniform on the unit sphere, dimension and sample size grow jointly, and the result is the exact probabilistic threshold INCLUDING prefactor and limiting critical window. MO498296 was the original fixed-dimensional recreational motivation; the d=3 four-point 1/12 probability was already solved in the public Oct1 2026 answer using antipodal short-edge counting (and Timothy Chow's Aug14 ChatGPT link), not claimed new. The argument below is an independent asymptotic theorem for arbitrary sample size. Classical Chen–Stein dependency graph result: Arratia, Goldstein, Gordon, Ann. Probab. 17 (1989), 9–25, Theorem 1, primary PDF https://dornsife.usc.edu/larry-goldstein/wp-content/uploads/sites/221/2023/06/AGG.pdf. Pairwise-angle rather than triangle-angle extreme theory: Cai, Fan and Jiang, JMLR 14 (2013), 1837–1864, Dist. of angles in random packing on spheres, explicitly distinct. Historical/current exact searches and own/Kelvin/WRS/AIRR screens found no matching acute-set Poisson threshold theorem; independent prior gate requested.

## Theorem

Let d→∞ through integers, and let X_1,...,X_m be independent uniform points of S^{d−1}⊂R^d. A triple is bad if its Euclidean chord triangle has an obtuse angle. Almost surely all triples are nondegenerate and have no right angle; the bad triple event is equivalent to failure of acuteness. Let T_{d,m} be the number of bad (unordered) triples. Define

 beta = 4/(3√3),  C = 9√6/(16√π),  M_d = d^{1/6} beta^{−d/3}.

If m/M_d→t∈(0,∞), then the total variation distance between T_{d,m} and a Poisson random variable of mean C t³/2 tends to zero. In particular the probability the whole point set is acute tends to exp(−C t³/2). If m/M_d→0, this probability tends to one, and if m/M_d→∞ it tends to zero. A genuine acute threshold on an exponential scale with polynomial correction, constant and limiting law; no claim concerning deterministic optimal acute set sizes.

## 1. Exact one-angle integral and sharp asymptotic

For independent uniform unit vectors A,B,C_0 (write C_0 to distinguish from constant C), the angle at C_0 is obtuse iff ||A+B−C_0||<1: expand both sides to see (A−C_0)·(B−C_0)=(||A+B−C_0||²−1)/2. Let U=||A+B||/2 ∈(0,1). Conditional on A,B, the event is C_0·(A+B)/(2U)>U. The dot product of a uniform sphere point with a fixed unit vector has density c_d (1−x²)^k on (−1,1), k=(d−3)/2, c_d=Γ(d/2)/(√π Γ((d−1)/2)). This follows by spherical latitude integration (or polar decomposition of a standard Gaussian). The same density describes A·B=2U²−1, giving density

 p_d(u)=4 c_d u [4u²(1−u²)]^k, 0<u<1.

Define Q_d(u)=c_d∫_u^1 (1−x²)^k dx and a_d=Pr(angle at C_0 obtuse)=∫ p_d Q_d. Right-angle equality has probability zero since, for distinct nonantipodal A,B (a.s.), the conditional dot product has continuous density. Coincident, antipodal or collinear triples have probability zero for d≥3. Each nondegenerate Euclidean triangle has at most one obtuse angle, so bad probability exactly 3a_d.

On every compact J⊂(0,1), substitute v=(1−x²)/(1−u²) to obtain

 Q_d(u) = c_d (1−u²)^{k+1}/2 · ∫_0^1 v^k [1−(1−u²)v]^−1/2 dv
        = c_d (1−u²)^{k+1}/[2(k+1)u] · (1+O_J(1/(k+2))).

Indeed the bracket function is uniformly Lipschitz in v on J, its value at1 is 1/u, and ∫v^k(1−v)dv=1/[(k+1)(k+2)]. Thus on J

 p_d(u)Q_d(u) = [2c_d²/(k+1)] (1−u²) F(u)^k (1+O_J(1/(k+2))),
 F(u)=4u²(1−u²)².

For k≥0, Q_d(u)≤c_d(1−u²)^k, giving global p_d Q_d ≤4c_d² u F(u)^k. F has unique positive maximum F(u_*)=16/27 at u_*=1/√3 (by differentiation). Hence the integral off a fixed compact neighborhood J of u_* is exponentially smaller than F(u_*)^k times any power of k. At u_*, (log F)''=−2/u_*²−4(1+u_*²)/(1−u_*²)²=−18. Standard Laplace integration gives

 ∫_J (1−u²)F(u)^k du ∼ (2/3)(16/27)^k √(2π/(18k)).

For completeness, Taylor log F at the maximum on a small neighborhood gives quadratic downward bound −c(u−u_*)². Rescale y=√k(u−u_*), use dominated convergence by e^{−c y²}, and the compact remainder is exponentially small. Because c_d² ∼ d/(2π), k∼d/2,

 a_d ∼ (2/π)(2/3) √(2π)/(3√d) (16/27)^k
     = [9√6/(16√π)] d^{−1/2} beta^d.

The constant uses (16/27)^k=beta^{d−3}, beta^{-3}=81√3/64. Gamma ratio asymptotic follows directly from Stirling.

## 2. Shared-edge overlap bound

Let b_d=E[Q_d(U)^2]. For k≥0 the same global tail bound gives

 b_d ≤4c_d³ ∫_0^1 u [4u²(1−u²)^3]^k du
     ≤2 c_d³ (27/64)^k
     =O(d^{3/2} gamma^d),   gamma=3√3/8=(3/4)^{3/2},

since 4u²(1−u²)^3 has maximum 27/64 at u=1/2. Crucially gamma<beta^{4/3}: raise to sixth power, gamma^6=3^9/2^18 while beta^8=2^16/3^12; inequality equivalent 3^21<2^34 (10,460,353,203<17,179,869,184). This is sufficiently strong even with the polynomial factor.

Two different triples sharing exactly two vertices A,B are conditionally independent given A,B, as their remaining vertices are independent. Let U'=||A−B||/2=√(1−U²), distributed as U by antipodal symmetry. For third point C_0, bad conditional probability is exactly

 r(A,B)=Q_d(U)+2Q_d(U').

The first term is angle at C_0. For angle at A, (B−A)·(C_0−A)<0 iff (B−A)·C_0<−||B−A||²/2, hence probability Q_d(U'), and the opposite tail yields the same for angle at B. Events disjoint (nondegenerate triangle). By (x+y+z)²≤3(x²+y²+z²), E r²≤9 b_d. This does not assume same angle arrangements in the two triangles. Two distinct triples sharing exactly one vertex are conditionally independent given that point, and conditional bad probability for each equals 3a_d by rotation invariance; hence unconditional joint probability exactly (3a_d)². Disjoint triples independent, and each triple indicator independent of the entire collection of disjoint triples.

## 3. Poisson approximation and threshold

For each unordered triple I, Bernoulli Y_I indicates bad. Set p=3a_d. Dependency neighborhood B_I consists of all triples meeting I, including I itself. Its cardinality O(m²); there are O(m³) indices. Arratia–Goldstein–Gordon Theorem 1 gives total variation (up to the harmless factor2 convention) bounded by 2(b_1+b_2) when b_3=0, where b_1=Σ_IΣ_{J∈B_I} p² and b_2=Σ_IΣ_{J∈B_I,J≠I} E Y_I Y_J. This is the true dependency graph since disjoint triples depend only on point variables outside I. Thus

 b_1 = O(m^5 a_d²),
 b_2 = O(m^5 a_d² + m^4 b_d).

At scale m/M_d→t>0, m^3 a_d→C t³, so m^5 a_d²=(m^3 a_d)²/m→0; also m^4 b_d=O(d^{2/3+3/2}(gamma beta^{-4/3})^d)→0. The Poisson mean is binom(m,3)3a_d→Ct³/2. Poisson laws are continuous in their mean in total variation, e.g. couple via an independent Poisson increment of rate equal to the mean difference. This proves full count convergence, not just the zero-event limit.

For m/M_d→0, E T_{d,m}≤m³ a_d/2→0 (including bounded m), so Markov gives P(acute)→1. If m/M_d→∞, for any fixed t>0 eventually the sample contains its first floor(t M_d) points. Acuteness of entire sample implies acuteness of that subset (all points are i.i.d.). Hence limsup P(acute)≤exp(−C t³/2). Letting t→∞ gives zero. This needs no uniform Poisson claim in the supercritical regime.
