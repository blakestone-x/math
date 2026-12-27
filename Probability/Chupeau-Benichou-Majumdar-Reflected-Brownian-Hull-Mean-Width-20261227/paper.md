# Mean width of reflected Brownian convex hulls: strict interior global minimum in every dimension at least two

AI-assisted manuscript dated 27 December 2026. Two independent internal mathematical/source audits passed; priority provisional.

## 1. Source and scope
M. Chupeau, O. Bénichou, S. N. Majumdar, “Mean perimeter of the convex hull of a random walk in a semi-infinite medium,” Phys. Rev. E 92, 022145 (2015), DOI10.1103/PhysRevE.92.022145, arXiv:1506.01561v1, https://arxiv.org/pdf/1506.01561. Their earlier Rapid Communication Phys. Rev. E91, 050104(R), DOI10.1103/PhysRevE.91.050104, arXiv:1412.2649, https://arxiv.org/pdf/1412.2649, proves nonmonotone mean perimeter in dimension2, including directional spans in nonaxial directions. Its conclusion explicitly asks persistence beyond dimension2 and separately leaves mean area in dimension2 open. The detailed article printed p14 final discussion specifically conjectures nonmonotonicity of the mean *surface area* of the three-dimensional hull, not just mean width. Do not claim that latter conjecture is answered here. Printed p4 Eq(26) of the detailed paper gives the exact expected directional maximum starting from the reflecting wall. Printed p10 Eq(99) gives a much sharper planar small-distance expansion (including a logarithm), already known and credited. We provide a separate direct probabilistic sign proof not requiring the angular-uniform validity of that expansion, and extend the natural first-intrinsic-volume observable to every fixed dimension. Only the planar case identifies mean width with perimeter up to a constant.

The source uses Brownian diffusivity D and time T; take standard Brownian motion (D=1/2) and T=1 without loss by isotropic Brownian scaling. Searches for 1506.01561, reflecting-wall Brownian hull higher-dimension mean width and three-dimensional surface-area minimum recovered the two original papers, related confined and reset hull studies, no exact all-dimensional mean-width result. Exact live repo file query 1506.01561 zero at discovery. This negative search is provisional, not a priority certificate.

## 2. Main theorem
Let d≥2. Let W^⊤ be standard (d−1)-dimensional Brownian motion and B independent standard real Brownian motion, both started at 0. Reflect the normal coordinate at 0, starting at distance a≥0, by the usual Skorokhod solution
[
 R_a(t)=a+B_t-\min(0,a+m_t),\qquad m_t=\min_{0\le s\le t}B_s.
]
Set K_a=conv{(W^⊤_t,R_a(t)):0≤t≤1}, and define the expected mean width by
[
 w_d(a)=E\int_{S^{d-1}}[h_{K_a}(u)+h_{K_a}(-u)]\,d\sigma(u),
]
where σ is the normalized rotation-invariant surface measure. Then w_d is continuous, and for all sufficiently small positive a,
[
 w_d(a)<w_d(0)<\lim_{a\to\infty}w_d(a)=2\sqrt{2/\pi}.
]
In particular the global minimum is attained in (0,∞), never at a=0 or at infinity. All minimizers lie in a compact subset of (0,∞) for fixed d. More quantitatively, for each ε∈(0,1/2) there exist constants c_{d,ε}>0 and a_{d,ε}>0 such that
[
 w_d(0)-w_d(a)\ge c_{d,ε}a^{3/2+ε},\qquad 0<a<a_{d,ε}.
]
This lower bound is not an asserted sharp asymptotic; it is consistent with the source's sharper known planar logarithmic expression. For any fixed directional angle strictly between parallel and perpendicular, the analogous paired directional expected width also decreases for sufficiently small a (earlier planar result via projection, with alternate proof below).

## 3. Skorokhod order and uniform upper bound for positive-direction gains
Use the same B,W^⊤ for every a. Since m_t≤0,
[
 R_a(t)-R_0(t)=(a+m_t)_+\in[0,a].
]
It vanishes from τ_a=inf{t:B_t=−a} onward. For directions u=(u_⊤,u_d), write c=|u_⊤|, s=u_d, c²+s²=1. If c>0 let W=u_⊤·W^⊤/c, a standard real Brownian motion independent of B; if c=0 select any independent standard tangential coordinate, which is multiplied by zero. Put h_a(u)=sup_{0≤t≤1}(cW_t+sR_a(t)). Comparing pathwise, h_a≤h_0 for s≤0 and h_a≥h_0 for s≥0, with |h_a−h_0|≤a|s|≤a.

We claim uniformly in s≥0 and c²+s²=1,
[
 0\le E[h_a(u)-h_0(u)]\le C a^2(1+\log(1/a)),\qquad 0<a<1/2.
]
On τ_a>1/2, the change is bounded by a; the reflection principle gives P(τ_a>1/2)≤Ca. On τ_a≤1/2, if h_a>h_0 then the maximum defining h_a must occur before τ_a (both trajectories coincide thereafter). In particular its pre-τ maximum M_pre is at least the subsequent maximum over [τ_a,τ_a+1/2]. Conditional on the stopped two-dimensional Brownian filtration, the post-τ increments (W',B') are independent standard BMs. Both reflected normal paths restart from zero there, and R_a(τ_a+t)=B'_t−min_{r≤t}B'_r≥B'_t. As s≥0, the post-τ projected maximum dominates cW_{τ_a}+sup_{t≤1/2}(cW'_t+sB'_t). The latter supremum minus cW_{τ_a} is distributed as |N(0,1/2)|, independently of the past, for every c²+s²=1. Its CDF is bounded by C x_+.

For t≤τ_a, R_a(t)=a+B_t; thus M_pre−cW_{τ_a}≤a+2sup_{t≤τ_a}|W_t|+sup_{t≤τ_a}|B_t|. The Markov conditional probability bound for a strict increase, times a, gives
[
 E(h_a-h_0)\le a P(τ_a>1/2)+Ca E[a+2\sup_{t\le τ_a\wedge1/2}|W_t|+\sup_{t\le τ_a\wedge1/2}|B_t|].
]
All constants uniform in direction, including vertical. For W, independence of τ_a (which depends only on B) gives E sup_{t≤τ_a∧1/2}|W_t|≤C E sqrt(τ_a∧1/2); integrate tail P(τ_a>r²)≤min(1,Ca/r) over 0≤r≤1/√2 to get O(a(1+log(1/a))). For B, negative displacement before τ_a is at most a, and gambler's ruin gives P(sup_{t≤τ_a} B_t≥x)=a/(a+x) for x>0 (stop BM on hitting either −a or x). On the deterministic truncated horizon the reflection bound also gives P(sup_{t≤1/2}B_t≥x)≤2exp(−x²). Integrating the minimum of these two bounds, split at a and 1/a; the first interval contributes ≤a, the middle ≤Ca log(1/a), the last Gaussian tail o(a). This proves the claimed bound.

## 4. Quantitative lower bound on negative-direction losses
Pick fixed slope interval 2≤k_1<k_2<∞ (k_1 may later be large), and take directions s<0 with k=−s/c∈[k_1,k_2]. Then h_a(u)=c sup(W−kR_a), c≥1/√(1+k_2²). We show uniformly over this entire interval, for small a,
[
 E[h_0(u)-h_a(u)]\ge C(k_1,k_2) a^{1+β},\qquad
 β=\frac{\pi}{\pi+2\arctan k_1}\in(1/2,1).
]

**Initial tube event.** In scaled time t/a² and displacement/a, choose deterministic continuous piecewise linear paths w,b on [0,3]. Path w is 0 at t=0, rises linearly to 1 at t=1/2, falls linearly to 0 at t=1, stays 0 through t=3. Path b is 0 through t=1 and then drops linearly to −2 at t=3. Choose δ>0 small enough that δ≤1/100, 2k_2δ≤1/10 and 1+δ−k_1(1−δ)≤0. Define E_a to require τ_a∈(a²,3a²) and |W_t/a−w(t/a²)|≤δ, |B_t/a−b(t/a²)|≤δ for all t≤τ_a. These are **stopped**, F_{τ_a}-measurable conditions. The event that the entire scaled path on [0,3] is in the strict δ-tube of (w,b) implies E_a. Brownian scaling and positivity of every open sup-norm neighborhood of a continuous piecewise linear path starting at 0 give P(E_a)≥p_δ>0 independently of a and direction. This last standard support fact can also be proved by Gaussian densities at finitely many mesh endpoints and independent Brownian bridges staying within a small tube around linear interpolation. The full tube is used only to lower bound the probability of E_a, not as our conditioning event; there is no illicit independence of increments beyond τ_a.

On E_a, at t=a²/2 we have W≥(1−δ)a, |B|≤δa and m≥−δa, so R_0≤2δa and W−kR_0≥(1−δ−2k_2δ)a≥0.8a. Before t=a² we have R_a=a+B≥(1−δ)a and W≤(1+δ)a, hence W−kR_a≤0 by choice of k_1,δ. From a² to τ_a, W≤δa and R_a≥0, hence pre-τ maximum of W−kR_a is ≤δa. Also |W_{τ_a}|≤δa.

**A classical wedge survival lower bound, with proof.** Let D be a planar open wedge of opening α∈(π,2π), centered along the negative x-axis, and β=π/α. Standard planar Brownian motion started on the bisector at distance r from the tip satisfies P(survives in D at least one time unit)≥c r^β for 0<r<r_0. To prove the needed lower bound without invoking a delicate uniform kernel expansion, intersect D with the unit disk, using polar angle φ∈(0,α). Take nonzero smooth f≥0 supported in a closed central angular subinterval of (0,α), with f≤1. The bounded harmonic Dirichlet solution with data f on the circular arc and zero on the straight sides is
[
 u(r,φ)=\sum_{n\ge1}c_n r^{nβ}\sin(nβφ),
 \qquad c_n=\frac2α\int_0^α f(θ)\sin(nβθ)dθ.
]
The expansion has the asserted boundary values by the usual sine-series Fourier theorem (f is smooth and zero near endpoints) and is harmonic termwise on compact subwedges; continuous at the tip with 0 value. The coefficients bounded uniformly, first c_1>0. At φ=α/2, u(r,α/2)=c_1r^β+O(r^{2β}), so u≥c r^β. Optional stopping the bounded harmonic function at first exit from the bounded sector, or the usual harmonic-measure representation, identifies u≤probability of exiting on that central circular arc; exit is a.s. finite (bounded domain). Every point of the compact central arc is a uniform positive distance from the complement of the wedge, so the probability that a Brownian increment path over time one stays within a fixed ball of that distance is bounded below by a positive constant p independent of the arc point. By strong Markov at sector exit: if the arc exit time already exceeds one, the BM has survived until one; otherwise it has conditional probability at least p of surviving an additional full unit. Hence P(survival≥1)≥p u≥c r^β. This proves the precise lower bound required; no uniformity in α approaching 2π is needed.

**Post-τ event.** Conditional on E_a and stopped past, the common reflected normal path after τ_a restarts at wall, with law |B'| as a process (the standard reflected BM identity), independently of its tangential increment W'. Impose the event
[
  W_{τ_a}+W'_t-k_1|B'_t|<a/2\quad\text{for every }0\le t\le1 .
]
Its probability conditionally on the past is the survival probability of ordinary planar Brownian motion in the complement of the closed right-facing cone {x≥k_1|y|}, translated to put tip at x=a/2. This open wedge has opening α=2π−2arctan(1/k_1)=π+2arctan k_1 and bisector the negative x-axis. Initial radius is r=a/2−W_{τ_a}∈[(1/2−δ)a,(1/2+δ)a]. The preceding bound gives conditional probability ≥C a^β uniformly on E_a. Since k≥k_1, this same path event enforces W−kR_a<a/2 after τ_a for all k in the prescribed interval. We used a full unit even though only the first 1−τ_a is needed. Take a small enough that 3a²<1.

On the intersection of E_a with this post-τ event, h_0≥0.8ac and h_a≤0.5ac. Thus pathwise difference is at least 0.3a/√(1+k_2²). In all other cases h_0−h_a≥0 by Skorokhod order. Multiply this lower bound by p_δ C a^β to obtain the desired expectation estimate. For an individual fixed slope k∈(0,∞) below 2 the same proof works by replacing the tangential spike height 1 by k/2, taking δ sufficiently small relative to k, and using lower/upper thresholds k a/4 and k a/3 (or any two positive thresholds between the pre-reflected small bound and the pure spike). Its β=π/(π+2arctan k)<1. Paired with the uniform upward estimate this proves the directional statement as well.

## 5. Integration and far-wall strictly higher limit
By symmetry of normalized sphere measure, w_d(a)=2∫ E h_a(u)dσ(u). The negative-direction band with slopes in [k_1,k_2] has strictly positive σ-measure for every fixed d≥2, and all other negative directions contribute nonpositive changes. The entire positive hemisphere contributes at most C a²(1+log(1/a)). Thus
[
 w_d(a)-w_d(0)\le C a²(1+\log(1/a))-c(d,k_1,k_2)a^{1+β}.
]
As β<1, this is strictly negative for sufficiently small a. For any ε∈(0,1/2), choose finite k_1 large enough that β<1/2+ε and e.g. k_2=k_1+1. After reducing a_0 if necessary the first term is at most half of the second, and a^{1+β}≥a^{3/2+ε} for a<1. This yields the quantitative theorem. Constants may depend on d,ε (no dimension-uniform or uniform angle assertion as k_1→∞).

It remains to show w_d(0) below its far-wall limit. A tangential direction plus normal tilt θ∈[0,π/2] projects onto a two-dimensional standard Brownian motion reflected at a horizontal wall. The source's exact Eq(26), for diffusivity D and scaled t, gives in our standard BM normalization
[
 E h_0(\theta)=\sqrt{2\pi}\frac{\cosθ}{\pi-2θ},
 \qquad -\pi/2<θ<\pi/2
]
with endpoint values by continuity. Pairing opposite directions gives relative to the full-space directional mean width 2√(2/π) the ratio
[
 r(θ)=\frac{\pi^2\cosθ}{\pi^2-4θ^2},
 \qquad 0\le θ<\pi/2,
]
with perpendicular limit π/4<1. For 0<θ<π/2, cosθ<1−4θ²/π². To verify, g(θ)=1−4θ²/π²−cosθ has g(0)=g(π/2)=0, g'(0)=0, and g''(θ)=cosθ−8/π² strictly decreasing from positive to negative with a single root. Hence g' first strictly increases then strictly decreases, and must be negative somewhere since g returns to zero. It therefore crosses zero exactly once in the interior after its maximum, so g>0 in the interior. Thus paired wall directional mean width is strictly below the free value except at the exactly tangential angle θ=0. In every fixed d≥2 the directions with nonzero normal coordinate have full sphere measure, so integration gives w_d(0)<2√(2/π).

For large a, translate K_a by −a e_d (width invariant). Then R_a(t)−a=B_t−min(0,a+m_t) equals B_t on [0,1] eventually for each Brownian realization as a→∞. The entire centered path is bounded in norm by sup|W^⊤|+2sup|B|, integrable. Dominated convergence gives limiting free mean width 2 E sup standard BM=2√(2/π). For finite a the identity R_a=B+max(a,−m_t) is 1-Lipschitz in a uniformly on t, so h_a and widths are continuous (indeed width difference at most 2|a−a'|). Therefore, since w_d(a_*)<w_d(0)<w_d(∞) for a small positive a_*, there is a compact interval contained in (0,∞) containing every global minimizer; continuity gives attainment. No uniqueness or full monotonic intervals are claimed.

This establishes nonmonotonicity for the mean width (first intrinsic volume) of a reflected hull in all dimensions. It does not establish a corresponding statement for higher intrinsic volumes, area or surface area, or an exact sharp asymptotic beyond the known planar result. The proof's useful main feature is a stopped path coupling plus elementary wedge hitting lower bound, avoiding reliance on a uniform angular expansion near a singular direction.
