# Integer-sampled and continuous fractional Brownian wedge survival have exactly the same logarithmic exponent
Internally independently audited companion; external priority provisional. Parent exact continuous existence and narrow-angle disproof are distinct and unchanged. This establishes equality of rates, not equality of finite-time survival probabilities or prefactors.

## 1. Source and theorem
Jeon–Chechkin–Metzler, EPL94 (2011) 20008, arXiv:1102.3633v1 https://arxiv.org/html/1102.3633, Eq18a conjectured survival exponent; their §5 Eq19 specifically simulates Gaussian noise increment sums at integer indices n, initial point on bisector, stopping when sampled point escapes wedge. Parent Jeon-Chechkin-Metzler-FractionalBrownian-Wedge-Eq18-Conjecture-Disproof-AllNonBrownian-Hurst-Exact-NarrowAngle-Order-Stationary-Cone-Persistence-Existence-Review-20261228.md (14874B) proves exact continuous logarithmic rate existence for all convex angles and starting points, and sharp narrow-angle order, while only liminf/limsup order for integer sampling. Here we upgrade to full equality for that actual sampled process. No source claim that discrete exponent equality was itself a separate conjecture. Current direct source/title and specialty prior gate as parent; additional conventional searches for fractional Brownian motion wedge discrete-time continuous persistence exponent returned general persistence results and source, not this wedge equality proof. Standard Gaussian modulus bounds, exponential tilt and GCI/association credited; no novelty on these tools or absolute priority assertion.

For independent standard fBM coordinates B_x,B_y, fixed H∈(0,1), convex opening Θ∈(0,π), a=tan(Θ/2)>0, and any p=(r,s) with |s|<ar, define
 S_cont(T)=P(p+B(t) in open wedge W_a for all t∈[0,T]),
 S_int(T)=P(p+B(j) in W_a for each integer 0≤j≤floor T).
Then
   lim_{T→∞} [−log S_int(T)]/log T
   = lim_{T→∞} [−log S_cont(T)]/log T
   = θ_H(a). (1)
In particular the exact source integer-time covariance model has the same narrow-angle persistence order and same contradiction for H≠1/2 as the parent continuous model. No claim for a discretized approximation which changes the Gaussian covariance law.

## 2. Logarithmic stationary process and uniform local modulus
Use parent independent stationary Lamperti coordinates X(u)=e^{−Hu}B_x(e^u), Y(u)=e^{−Hu}B_y(e^u), unit variance and continuous paths. Parent Q_a(L)=P(|Y(u)|≤a X(u) all u∈[0,L]) in the closed cone, which automatically includes X≥0. It proved exact positive finite θ=lim_{L→∞} −log Q_a(L)/L=lim −log S_cont(T)/log T. Their covariance ρ_H(u) is nonnegative, even, exponentially decaying, hence integrable, and continuous with ρ_H(0)=1.

For 0≤v−u=h≤1, stationarity reduces increment law to X(h)−X(0). This equals e^{−Hh}[B_x(e^h)−B_x(1)] + (e^{−Hh}−1)B_x(1). Variance≤twice sum separate variances ≤C_H h^{2H} by stationary fBM increment variance and h²≤h^{2H}. Thus for any fixed log interval [u,u+h] with h≤1, any η>0 and η² h^−2H sufficiently large, we have the uniform modulus tail
 P(sup_{v∈[u,u+h]} |X(v)−X(u)|>η) ≤ C_H exp(−c_H η² h^−2H), (2)
same Y. An elementary derivation avoids relying on unspecified global continuity constants: mesh dyadic increments at levels k≥0 (step h2^−k), at most 2^k increments, each variance≤C_H(h2^−k)^{2H}. Require all level k increments bounded by η c_0 2^{−Hk/2}, c_0 small fixed so sum≤η. Every binary path from left endpoint to dyadic point uses ≤1 increment per level, and by continuity whole interval sup increment≤η. Gaussian tail union bound over levels ≤Σ_k 2^{k+1} exp(−c_H η² h^−2H 2^{Hk})≤C_H exp(−c_H'η² h^−2H) when η² h^−2H≥1, by convergence of doubly exponentially decaying remainder (adjust constants for bounded first argument). No independence assumption. Estimate simultaneous X,Y by union.

## 3. Late integer sampling controls a slightly shifted continuous cone
Fix 0<ε<1, η>0. For large T let m=ceil T^ε, n=floor T. Restrict to integer test times j=m,...,n, and log interval I=[log m,log n] of length L=(1−ε)log T+o(log T). Mesh u_j=log j has gaps log(1+1/j)≤1/m≤T^−ε. Apply (2) on each gap to X,Y, relative to its left endpoint, and union over ≤T gaps. Probability of any modulus failure is ≤2 C_H T exp(−c_H η² T^{2Hε}), which decays faster than every fixed power T^−K for fixed ε,η. Call complement good.

Survival at the integer samples implies
 |Y(u_j)+s j^−H|<a[X(u_j)+r j^−H]
so |Y(u_j)|≤a X(u_j)+(ar+|s|)m^−H. On good modulus, each u∈I is within its gap's bound η in both X and Y from left sample. Hence
 |Y(u)|≤a X(u)+(1+a)η+(ar+|s|)m^−H≤a[X(u)+b]
for large T, with b=(a+2)η/a. Endpoints included. Closed-cone shifted event follows, even if X negative anywhere before adding b. Thus by stationarity
 S_int(T) ≤ P(|Y(u)|≤a[X(u)+b] all 0≤u≤L) + o(T^−K) (3)
for every fixed K. Do not multiply by guessed independence; this is a direct containment outside superpolynomial modulus exceptional set.

## 4. Uniform small constant shift over a long stationary block
Let c_H=∫_{−1}^1 ρ_H(v)dv>0. Define the centered Gaussian variable
 Z_L=(b/c_H)∫_{−1}^{L+1} X(v)dv.
Continuous paths and bounded covariance guarantee the (ordinary pathwise, also L²) integral. The process is defined on all real u by positive physical times. Its variance obeys
 Var Z_L ≤(b/c_H)^2 (L+2) ∫_R |ρ_H(v)|dv ≤C_H b²(L+2). (4)
For u∈[0,L], [u−1,u+1]⊂[−1,L+1], so nonnegative covariance implies h_L(u)=Cov(X(u),Z_L)≥b. Exponential tilting by D_L=exp(Z_L−Var Z_L/2) gives jointly Gaussian mean shift X→X+h_L and does not affect Y (independent). This follows finite-dimensional Gaussian exponential moment generating identities; path event by continuity and dense grids. Since h_L≥b, cone membership event for X+b is contained in that for X+h_L, and for every q>1 Hölder gives
 P(shift b cone on [0,L]) ≤ E[D_L 1_{unshifted cone}]
 ≤ exp[(q−1)Var Z_L/2] Q_a(L)^{1−1/q}
 ≤ exp[C_H(q−1)b²(L+2)] Q_a(L)^{1−1/q}. (5)
This is a controlled shift with cost O(b² L), not an unchecked claim that stationary persistence rate is continuous under arbitrary level offsets.

## 5. Exact conclusion
Since θ finite positive, choose q>1 and b small enough that (1−1/q)θ−C_H(q−1)b²>0. Substituting (5) into (3), using parent log Q_a(L)=−θ L+o(L), L/logT→1−ε and negligible superpolynomial term, yields
 liminf_{T→∞} −log S_int(T)/log T ≥ (1−ε)[(1−1/q)θ−C_H(q−1)b²].
For each fixed ε,q take η↓0 (so b↓0), then q→∞ and ε↓0. Obtain liminf≥θ. Conversely continuous survival entails all integer sample tests, so S_int≥S_cont, and parent continuous exponent gives limsup≤θ. This proves equality (1). The proof treats arbitrary fixed interior start and finite angle; constants for small shifts may depend on a and H but the sequential limits are for fixed a,H. No interchange with a→0 needed.

The same proof can handle a deterministic observation schedule whose log mesh after T^ε shrinks polynomially in T, if a polynomial-size log submesh is used; this is not needed for the exact source integer sampling and no extra schedule theorem is asserted here. No claim on equality of discrete and continuous first-passage densities, finite-time bias, reentrant angles, or numerical experiments. Two independent mathematical and source audits passed.