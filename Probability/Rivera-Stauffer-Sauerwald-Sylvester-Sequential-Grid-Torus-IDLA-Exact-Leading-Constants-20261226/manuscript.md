# Exact leading constants for sequential IDLA dispersion on the square grid and torus

**Audit status (26 December 2026).** Two independent cold mathematical audits passed. Original frozen audited source SHA256: `29c27d8135414711e63bbb2a62b61d1f0497989ce2dbd6b44f0f8b28e5ea2864`. This editorial status update does not alter the mathematical proofs; no external peer review or settled novelty claimed.

26 December 2026. Mathematical candidate companion to the sharp-order result for Rivera–Stauffer–Sauerwald–Sylvester, *The dispersion time of random walks on finite graphs*, arXiv:1808.09219v2 https://arxiv.org/pdf/1808.09219v2, Section 7.2 Open Problem1. The source asks to determine two-dimensional grid/torus dispersion, predicts order n(log n)^2. Their Proposition5.12 lower order n log n and Theorem3.1 worst-hit upper order n(log n)^2 are credited. The preceding square-grid/torus sharp-order theorem (including parallel) is independently audited. Here we establish exact leading constants for **sequential** dispersion on both families, in probability and expectation. No exact parallel leading constant claimed. Direct conventional literature queries on exact source ID, title, leading constant, square torus/grid IDLA dispersion and later work returned source and adjacent general models, not this exact answer; priority provisional, not exhaustive. Classical potential-kernel/heat-kernel estimates, moment method, IDLA continuation comparison (Lawler–Bramson–Griffeath 1992), Rayleigh principle and reflection of nearest-neighbor paths are credited. We include estimates in full for constant normalization.

## Theorem

Let L→∞ through integers, n=L². On square torus C_L² start from any vertex; on square grid {0,...,L−1}² start from a corner. Launch n independent discrete-time simple random walks sequentially from the origin, stopping each at first vacant vertex, including initial origin particle which settles at time0. Let D_n be maximum number of steps in any walk. Then
  D_n/[n(log n)²] → 1/(4π) on the torus,
  D_n/[n(log n)²] → 1/π on the grid corner,
in probability, in mean, and hence in L¹. On the grid the upper mean bound holds uniformly over all origins, so the maximum expected sequential dispersion over origins satisfies t_seq/(n(log n)²)→1/π. On torus origins equivalent by translation. All logs natural.

For the continuous-time embedding where each incident edge has rate1 (not total rate1), the corresponding maximum T_n of individual elapsed times has limits 1/(16π) and 1/(4π), respectively, again probability and mean. The difference by factor4 on the grid is not assumed from bounded degrees; it is proved via folded torus and negligible invisible boundary jumps for long surviving paths. Exact leading coefficient remains unproved for the parallel model.

## 1. Uniform torus Green function with exact logarithmic coefficient

For the edge-rate-one continuous-time walk on C_M² with M≥3, vertex number N=M², symmetric generator Q, define G_M(x,y)=∫_0^∞[p_t(x,y)−1/N]dt. Translation reduces to x=0 and a representative z of y with each coordinate in [−M/2,M/2], Euclidean r=|z| (choose either representative at ties). Then uniformly in all such z,
  G_M(0,z)=(1/(2π)) log(M/(1+r))+O(1).                         (1)
In particular G_M≥−C uniformly, and the diagonal is (1/(2π))log M+O(1).

Proof. Infinite lattice walk at same edge rates has Fourier symbol
  λ(ξ)=4−2cos ξ1−2cos ξ2, ξ∈[−π,π]².
There are absolute constants with c|ξ|²≤λ(ξ)≤C|ξ|² and |λ(ξ)−|ξ|²|≤C|ξ|⁴. Its kernel is Fourier integral (2π)^−2∫exp(−tλ(ξ))exp(−iξ·z)dξ. Compare with Fourier transform of exp(−t|ξ|²) on R². Mean-value bound |e^−ta−e^−tb|≤t|a−b| e^(−t min(a,b)) and Gaussian tail outside [−π,π]² give, for t≥1,
  |p_t^∞(0,z)−(4πt)^−1 exp(−r²/(4t))|≤C t^−2
uniformly in z, since ∫t|ξ|⁴e^−ct|ξ|²dξ≤Ct^−2. For all t≥0, sup_z p_t^∞(0,z)≤C/(1+t), by Fourier absolute bound for t≥1 and probability bound otherwise.

Also a uniform spatial tail bound is
  p_t^∞(0,w)≤C/(1+t) exp{−c min(|w|²/t,|w|)}, t>0.          (2)
Indeed convolution at t/2, either displacement of the first half or displacement of second half is at least |w|/2. Bound one kernel by its sup and sum other over tail, using symmetry. For a single coordinate at time s, mgf exp(2s(cosh u−1))≤exp(Cs u²) for |u|≤1, so Chernoff with u=min(1,r/(Cs)) bounds either signed tail by exp(−c min(r²/s,r)); union two coordinates yields (2), adjusting constants at small r.

Periodization gives p_t^M(0,z)=Σ_{m∈Z²}p_t^∞(0,z+Mm), since reduction mod M of the infinite walk is precisely the torus walk. For m≠0, distance |z+Mm|≥c M|m| (each nonzero coordinate satisfies |z_i+Mm_i|≥M|m_i|/2). Integrating (2) over (0,M²), split at t=M|m|. The first part bounded by C log(1+M²)e^−cM|m|; in remaining part, use 1/(1+t)≤1/t and substitute u=M²|m|²/t to bound by C∫_{|m|²}^∞ e^−cu du/u≤C'e^−c'|m|². Sum over nonzero m gives O(1) independent M. The torus spectral expansion tail for t≥M² satisfies
  |p_t^M(0,z)−1/N|≤M^−2 Σ_{j≠0} exp(−ct|j|²/M²)≤CM^−2 exp(−ct/M²);
all frequencies are folded integer pairs in [−M/2,M/2]², and λ≥c|j|²/M². Integrating tail yields O(1). The subtracted 1/N integral up to M² is exactly1. Therefore
  G_M(0,z)=∫_0^{M²}p_t^∞(0,z)dt+O(1)
           =(1/(4π))∫_1^{M²}e^−r²/(4t)dt/t +O(1).
For R=max(1,r²), the integral differs from log(M²/R) by O(1): from t≥R, difference of exponential from1≤r²/(4t), integrable after dt/t; from t≤R use u=r²/(4t), bounded integral from u≥1/4; if r<1 there is no first part. Since r≤M/√2, R≤M², and log R=2log(1+r)+O(1), this proves (1) with precise coefficient.

## 2. Uniform mean hitting time of arbitrary nonempty k-point set

Let S⊂C_M², |S|=k, x arbitrary and τ_S first hitting (0 for x∈S). Let u(x)=k^−1 Σ_{y∈S}G_M(x,y). Off S, Qu=1/N. Finite connected walk hits S with finite mean (uniform positive chance to follow some bounded-length route in bounded time, geometric iterations). Stopped Dynkin formula, bounded u and dominated convergence as truncation time tends∞, yields
  E_x τ_S=N(E_x u(X_τS)−u(x)).
By (1), min_x u(x)≥−C. Uniformly for any x, if y_i are the k points ordered by increasing distance r_i to x, planar lattice ball counting yields i≤C(1+r_i)², hence log(1+r_i)≥(1/2)log i−C and k^−1Σ log(1+r_i)≥(1/2)log k−C (sum log i≥∫_1^k log x dx). Therefore
  E_x τ_S≤N[(1/(4π))log(N/k)+C].                          (3)
No assumption on geometry or connectedness of the set S.

For square grid side L, use torus C_{2L}², fold each coordinate r∈{0,...,2L−1} by f(r)=r for r<L and 2L−1−r otherwise. Lifted torus walk projected by f in each coordinate is exactly CT grid walk with rate1 along each visible incident edge: all preimages in a given fiber have identical rates to each neighboring fiber, and endpoint transitions crossing reflection seams stay in same fiber and are invisible. This can be seen directly from the generator acting on functions of f, or from independent exponential clocks. Each grid point has four distinct preimages and k-set preimage has4k, lifted N=4n. Hitting times of the set and preimage agree pathwise. Thus
  E_x τ_S(grid)≤n[(1/π)log(n/k)+C].                         (4)
The constants in (3),(4) are absolute. Write a=1/(4π) for torus and a=1/π for grid. Both say uniform worst hitting mean M(k)≤n[a log(n/k)+C], choose positive C fixed large enough.

## 3. Sharp upper tail and expectation for sequential elapsed times

A continuous-time Markov chain with uniform hitting mean ≤m satisfies E_x τ^j≤j!m^j for each integer j≥1: induction from τ^j=j∫_0^τ(τ−s)^{j−1}ds, condition on X_s and still alive, and bound future (j−1)-moment via strong Markov. Tonelli handles nonnegative integral; Eτ≤m starts induction. Thus, for any b∈(0,1),
  P_x(τ≥t)≤(1−b)^−1 exp(−bt/m).
Apply conditional on each sequential particle's previous occupied set, having exactly k vacant points, k decreasing from n to1. Its future path independent of previous particles, so (3),(4) provide upper tail with m_k=n[a log(n/k)+C]. No independence among actual durations needed for union bound:
  P(T_n≥t)≤(1−b)^−1 Σ_{k=1}^n exp(−bt/m_k).               (5)

Let c>a/4, select b<1 so bc/a>1/4. Put t0=c n(log n)². For α=log k/log n∈[0,1], exponent in (5) equals
  bt0/m_k=(bc/a) log n / (1−α+C/(a log n)).
Choose δ>0 small enough that bc/a>1/4+2δ. Uniform α∈[0,1], for sufficiently large n,
  (α+δ)(1−α+C/(a log n))≤1/4+δ+o(1)<bc/a.
Thus each term in (5) ≤ n^−(α+δ)=n^−δ/k. Sum ≤n^−δ(1+log n), giving probability→0 uniformly in origins. For t≥t0 factor further exp(−b(t−t0)/m_1) out of the sum; m_1=O(n log n). Integrating tail yields E T_n ≤t0+O(n log n)n^−δ(1+log n)=t0+o(n log²n). Let c↓a/4 to obtain limsup mean≤a/4 and upper probability bound. The balancing α(1−α)≤1/4 is the precise source of the constant, not a rough hitting-time-to-cover-time factor.

## 4. Sharper vacancy localization near antipode

We reproduce the lower localization mechanism of the audited order theorem with adjustable R. Use original graph side L, n=L², origin o=(0,0), a0 opposite corner (L−1,L−1) grid or selected antipodal point (floor(L/2),floor(L/2)) torus. A is the farthest one-dimensional positions (one path/even cycle point, two adjacent odd cycle points). The original-graph Green G satisfies
  |G(x,y)|≤C log n,  G(o,v)−G(o,a0)≥c dist(v,A²)²/n.         (6)
For torus diagonal form follows from (1), and for grid fold larger torus: kernel p^grid_t(x,y)=Σ_{f(w)=y}p^{2L}_t(lift x,w), so subtracting stationary gives sum of 4 Green terms and O(log n). For gap, both graph kernels factor two coordinate kernels. The one-dimensional heat kernel h_t(j) from endpoint/zero decreases in path or folded cycle distance: consecutive differences solve linear cooperative ODE, interiors second difference, path end diagonal −2, cycle near endpoint −3, far even−3/odd−2; nonnegative initial differences persist by matrix exponential. Thus antipodal product minimal for all times. For t∈[C0 L²,(C0+1)L²], first Fourier cosine mode dominates the difference h_t(j)−h_t(a_coordinate). Path eigenvalues λ_r=2(1−cos(π r/L)) with eigenvectors (2/L)^1/2 cos(π r(x+1/2)/L), r≥1, and constant mode L^−1/2. Cycle modes folded λ_r=2(1−cos(2π r/L)), Fourier conjugate pairs and Nyquist single. First coefficient≥1/L; others absolute ≤2/L. Chebyshev derivative |T_r'|≤r² on [-1,1] bounds higher cosine differences by r² times first cosine gap, and λ_r−λ_1≥c(r²−1)/L². Choose fixed C0 large so Σ_{r≥2}2r²e^(−cC0(r²−1))<1/2; h_t(j)−h_t(a_coordinate)≥c/L times first cosine gap≥c dist(j,A)²/L³ by sine-product identity on [0,π]. All coordinate kernels≥c/L via constant-mode dominance at such t. Product difference≥c dist(v,A²)²/L⁴, integrate interval L² and nonnegative other times, proving (6). This holds including odd cycles, for which A has both farthest vertices.

Set k=⌊√n⌋=L, run n−k particles in killed IDLA where hitting a0 discards particle instead of settling. Ordinary aggregate contains killed aggregate by same full paths induction: if killed settles at a vertex not already ordinary-occupied, its earlier path was in killed aggregate hence ordinary, so settles there; other cases preserve inclusion. Killed Green off a0:
  G^a(x,v)=G(x,v)−G(x,a0)−G(a0,v)+G(a0,a0),
  P_x(τ_v<τ_a0)=G^a(x,v)/G^a(v,v), 0<G^a(v,v)≤C log n,
by Dirichlet generator equation and strong Markov. Fix v≠a0. Preassign independent full continuations from each vertex to a0, use a vertex's continuation once if it becomes newly occupied in killed process. Strong Markov and deferred exposure imply assembled origin walks to a0 independent, all with ordinary origin-start law. Let M_v count those n−k full walks hitting v before a0, J_v count all n preassigned vertex walks hitting v before a0. Both sums are internally independent Bernoulli (not mutually independent). On v still vacant no stopping segment hits v, so M_v≤J_v. Zero column sums give
  (EM_v−EJ_v)G^a(v,v)
  =(n−k)G^a(o,v)−Σ_x G^a(x,v)
  =n[G(o,v)−G(o,a0)]−k G^a(o,v).
Now choose R=n^(1/4+ε) for arbitrary fixed 0<ε<1/4. When dist(v,A²)≥R, (6) lower bounds numerator by c n^(1/2+2ε)−C√n log n≥c' n^(1/2+2ε), hence expectation gap≥c'' n^(1/2+2ε)/log n. Split midpoint and apply Hoeffding separately, probability M_v≤J_v ≤2 exp(−c n^(4ε)/(log n)²), uniform in v. Union over n shows with probability→1 all ordinary vacancies after n−k particles lie in B, the coordinate-distance square about selected a0 of radius R+2. Odd-cycle A offset≤1. Ordinary localization event measurable with first n−k full paths; later paths independent. This improves R=n^(3/8) to every fixed exponent above 1/4.

## 5. Sharp leading Rayleigh upper bound for killed principal rate

For square torus side M, kill at any square of radius R+O(1) about a torus point (or half-integer center); R→∞, R≪M/log M. Let inner radial cutoff r0=ceil(√2(R+C))+2 large enough to contain killed square, outer radius S=floor(M/log M), so S≪M/2 and r0<S. Euclidean torus distance r from chosen center with short representatives. Test
  f=0 if r≤r0; f=log(r/r0)/log(S/r0) if r0<r<S; f=1 if r≥S.
Its squared counting norm is ≥M²−O(S²)=M²(1−o(1)). Edge-rate1 Dirichlet form is exactly sum over unordered nearest-neighbor edges (no 1/2 factor after ordering).
We claim
  Σ_{edges}(f(x)−f(y))² ≤ [2π+o(1)]/log(S/r0).              (7)
Only edges touching annulus r0−1≤r≤S+1 contribute (no wrapping ambiguity around center because outer small). Orient each edge along positive coordinate e_i, count once. Clipping log radial to [0,log(S/r0)] is 1-Lipschitz. For representative x in shell,
  log|x+e_i|−log|x|=x_i/|x|²+O(|x|^−2),
by Taylor with Hessian O(r^−2), uniformly all directions away from0. Squaring ≤x_i²/r⁴+O(r^−3); summing i=1,2 gives r^−2+O(r^−3). Lattice sum of r^−2 over shell equals 2π log(S/r0)+O(1/r0) by comparison with integral over unit square cells: gradient error O(r^−3) summed O(1/r0) via shell counting, boundary annuli of O(1) thickness have integral O(1/r0). This works also centered at half-integer shift. Division by log(S/r0)² gives (7). Thus principal killed λ≤(2π+o(1))/(M² log(S/r0)).

For original torus M=L and B from §4, log(S/r0)=(1/4−ε)log n+o(log n), so
  λ_B(torus)≤[2π+o(1)]/[n(1/4−ε)log n].                 (8)
For original grid, lift to side M=2L torus as in §2. Preimage of B at opposite grid corner is a single square centered at (L−1/2,L−1/2), radius R+O(1) (each folded coordinate near L−1 lifts to two adjacent intervals covering both sides of reflection seam). The radial test above about this half-integer center is invariant under BOTH folding reflections, so is pullback of a grid function vanishing on B. Squared norm of pullback is exactly4 times grid norm; edge energy likewise4 times grid energy (each visible grid edge has four preimages; invisible torus seam edges have zero mapped difference). Hence Rayleigh ratio unchanged and (7) on lifted torus proves
  λ_B(grid)≤[2π+o(1)]/[4n(1/4−ε)log n].                (9)
The principal killed Rayleigh lower test direction is an upper bound on λ sufficient for survival; no exact capacity lower estimate assumed.

## 6. Sharp lower probability for elapsed-time dispersion

For D=V\B, killed generator −Q_D has positive smallest eigenvalue λ, nonnegative eigenfunction φ with max1 (absolute value decreases energy; positive λ finite graph with nonempty kill set). Therefore some maximizer x has P_x(τ_B>t)≥E_x[φ(X_t);τ_B>t]=exp(−λt). The origin o maximizes survival of B: each coordinate distance from a0 is nearest-neighbor continuous-time birth–death on finite path of distances (on odd torus invisible max-distance transition leaves it unchanged), and o starts at maximal distance in each coordinate. Ordered coupling run two distance chains independently until meeting then synchronously; nearest-neighbor jumps cannot cross before meeting, no simultaneous jumps a.s. Couple coordinates separately, and B is coordinate down-set, so P_o(τ_B>t)≥P_x(τ_B>t)≥exp(−λt). No connectedness of complement necessary.

For a fixed c<a/4 (a from §2), choose ε>0 sufficiently small that
  c·2π/(d0(1/4−ε)) <1/2,
where d0=1 for original torus and d0=4 for grid. This is equivalent to c<d0/(16π) when ε→0, exactly c<a/4. Put t=c n(log n)². From (8),(9), for some fixed γ<1/2, all sufficiently large n,
  P_o(τ_B>t)≥n^−γ.
Conditional on localization (§4), any of the last k=L=√n particles must hit B before settling, because occupancy only grows. Their complete independent origin trajectories therefore give
  P(T_n<t | localization)≤(1−n^−γ)^k→0.
Unconditional probability→0. Since c<a/4 arbitrary, gives sharp lower probability and liminf mean≥a/4 by nonnegativity. Combined §3 yields convergence in probability and mean for CT maximum, at coefficient d0/(16π).

## 7. Embedded discrete step counts and exact factor4

For any actual embedded paths of the n sequential particles, their step counts ℓ_i determine settlement independent of holding times. Conditional expected elapsed times satisfy E[T_i|paths]=Σ_{j<ℓ_i}1/deg(x_j)≥ℓ_i/4 (degree≤4). Therefore E[T_n|paths]≥max_i E[T_i|paths]≥D_n/4; E D_n≤4 E T_n. This gives sharp upper mean bound uniformly over origins. For sharp upper probability bound, for fixed c>a/4 and fixed ζ>0, if D_n≥(1+ζ)4t with t=c n log²n, choose an embedded path of maximal length (measurably by smallest index ties). Its independent holding durations stochastically dominate Γ(⌈(1+ζ)4t⌉,4), whose probability≤t is exp(−c_ζ t) by Chernoff. Hence P(D_n≥(1+ζ)4t)≤P(T_n>t)+e^(−c_ζ t)→0. Rounding does not change the bound.

For the lower probability, use the independent full paths of the last k=L particles in §6. For torus represent each by rate4 Poisson jump count J(t); P(J(t)<(1−ζ)4t)≤e^−c_ζ t. For grid use the lifted full torus walk side2L; actual visible jump count J_vis(t)=J(t)−I(t), where I counts seam edges invisible under the folding. J(t) rate4 Poisson. We bound I without conditioning on survival. In each coordinate, intensity of invisible jumps is ≤indicator of raw coordinate in four seam endpoints {0,L−1,L,2L−1}. The 1D torus coordinate transition kernel has uniform sup≤C[(1+s)^−1/2+1/L] by Fourier spectral sum bound (for s≥1, Σ exp(−cs j²/L²)≤C(1+L/√s); for s<1 use probability≤1). Thus EI(t)≤C∫_0^t[(1+s)^−1/2+1/L]ds≤C(√t+t/L). For t≥L², √t≤t/L, hence P(I(t)>ζt)≤C/(ζL)=O(n^−1/2). Combining with Poisson tail, for any fixed ζ>0,
  P(J_vis(t)<(1−ζ)4t)≤e^−c_ζ t + C_ζ/L
(adjust thresholds, e.g. total count≥4t−2ζt, invisible≤2ζt). Torus same with invisible0.
Given c<a/4 choose γ<1/2 as §6, and t=c n log²n. For each independent full origin path, not necessarily independent survival and count:
  P(τ_B>t and at least (1−ζ)4t visible steps by t)
  ≥n^−γ−e^−c_ζ t−C_ζ n^−1/2 ≥ (1/2)n^−γ
eventually. The last k trajectories are mutually independent and independent of localization; thus with conditional probability→1 at least one meets both events, cannot have settled before t, and has taken ≥(1−ζ)4t actual discrete steps. This proves lower probability, let ζ↓0 and c↑a/4. Together upper gives convergence in probability of D_n/(n log²n) to a. Nonnegativity gives liminf mean≥a from lower probability, conditional comparison upper mean≤4 E T_n/(n log²n)→a. Convergence in mean plus probability to constant gives L¹ (use E|X−a|=EX+a−2E min(X,a), bounded min converges). Same for CT. Grid corner lower and uniform upper mean yield exact worst-origin expectation; torus all starts equal. This completes the theorem.

## Scope

Only sequential exact leading coefficients (and corresponding CT per-edge model). Prior source stochastic domination transfers these exact lower constants to liminf parallel in expectation/high probability, but no matching parallel upper coefficient here. The preceding separate square-family order theorem proves parallel order. No leading constant for rectangle aspect-ratio limits, general graphs, or all interior grid origins. Classical estimates and source conjectured order explicitly credited; independent mathematical audit and prior review required.