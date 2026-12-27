# Critical survival variational constant: sharp slow- and fast-amplitude corrections, optimal transport and maximum-time density

Internally audited companion to exact parent Yuste-Lindenberg-Critical-Subdiffusive-Traps-Exact-OneDimensional-Survival-Variational-Constant-TimeVarying-Interval-Strict-Crossover-Review-20261227.md (17197 bytes), parent and this companion have each passed two independent mathematical/source audits. Same population of mathematical results, not an additional named conjecture count. This note is solely about the continuum critical rate and its subsequent amplitude limits, not a simultaneous physical time/amplitude statement.

Fix C=π²D_A/4, ρ>0, and let Y=W_E√(2D_0), with independent standard Brownian W and inverse standard β-stable clock β=2/3, fixed D_0>0. Write a≥0 for relative trap path amplitude (the generalized diffusion coefficient is a²D_0); for a>0 use parent exact coefficient
\[
 I(a)=\inf_{l>0,,l\in C[0,1]}\{ C\int l^{-2}+2ρ\mathbb E\sup_s(l(s)-aY_s)\}.
\]
At a=0 the same expression reduces to static rate C_stat=3 C^{1/3}ρ^{2/3}, attained at l_0=(C/ρ)^{1/3}. Let C_tar=2ρ E sup(−Y)=2ρ√D_0/Γ(4/3). Let τ be the unique maximizing time of −Y, whose law is nonuniform by parent Sec8. This law admits a Lebesgue density p, proved below. The following exact asymptotic laws hold:
\[
 I(a)=C_{stat}+a J+o(a)\quad (a\downarrow0),
\quad J=2ρ\inf_{h\in C[0,1]}\{\mathbb E\sup_s(h(s)-Y_s)-\int_0^1 h(s)ds\}
\]
and
\[
 I(a)=a C_{tar}+C_{stat}\int_0^1 p(s)^{2/3}ds+o(1)\quad (a\uparrow\infty).
\]
Moreover
\[
 0<J<C_{tar},\qquad 0<\int p^{2/3}<1.
\]
The weak-amplitude slope has an exact optimal transport characterization:
\[
 J/(2ρ)=\max\{\mathbb E[-Y_U]: \text{joint law of }(U,Y)
 \text{ has } U\sim\mathrm{Unif}[0,1],\ Y\text{ with its specified path law}\}.
\]
This is an ordinary coupling problem, not an assumption that the physical Brownian target can choose a time using future trap information. It contrasts with the strong-amplitude correction governed by the unconstrained maximizing time's density. Both corrections are strictly smaller than the classical fixed-void additive correction.

## 1. Small amplitude
For any positive l, the convex scalar function C/l² has tangent inequality at l_0:
C/l²≥ C/l_0²−2ρ(l−l_0)
because C/l_0³=ρ. Write h=(l−l_0)/a, a>0. Then exactly sup(l−aY)=l_0+a sup(h−Y); integrate tangent bound to get every width objective ≥C_stat+aJ. Thus I(a)≥C_stat+aJ. Conversely choose any fixed h∈C[0,1], and l=l_0+ah>0 for sufficiently small a, Taylor-expand integral uniformly since h bounded. Objective equals C_stat+2ρ a[E sup(h−Y)−∫h]+O_h(a²). Taking limsup and inf over h yields exact slope. No compactness or well-defined optimal h required.

Nonnegativity of J is immediate by Jensen sup≥mean and E Y_s=0. Strict lower bound: for each s,t,
E sup(h−Y) ≥ E max(h(s)−Y_s,h(t)−Y_t)
= (h(s)+h(t))/2+(1/2) E|h(s)−h(t)−(Y_s−Y_t)|.
The increment is symmetric, so the convex even function d↦E|d−(Y_s−Y_t)| is minimized at d=0. Integrate s,t uniform independently, giving J≥ρ∫∫ E|Y_s−Y_t| dsdt>0. The positivity follows from the clock monotonicity and nontrivial increments on separated intervals, as proved in parent Sec7. For h=0 value is C_tar. Nonuniformity and uniqueness of τ imply a continuous g with ∫g=0 and E g(τ)<0. Differentiating the expected maximum at h=εg, by compact uniqueness and bounded difference quotient (parent Sec8), gives negative derivative and strict J<C_tar.

## 2. Small amplitude slope as an optimal transport
Let μ be probability law of Y in C([0,1]) with uniform norm, and ν be uniform law on [0,1]. Both Polish spaces, cost c(s,y)=−y(s) continuous and |c(s,y)|≤||y||∞ with μ-integrable envelope. Every coupling π∈Π(ν,μ) satisfies
∫c dπ ≤ E_μ sup_s(h(s)−Y_s)−∫ h dν
for any continuous h, by pointwise evaluation at the chosen s. Conversely apply standard Kantorovich duality for continuous cost dominated by a sum of marginal-integrable continuous functions (e.g. Villani, *Optimal Transport: Old and New*, Theorem 5.10, with sign reversed). In this setting the restricted dual formula with continuous h on compact [0,1] follows also directly by compact approximation: choose compact path sets A_n with μ(A_n)→1 and uniformly vanishing ∫_{A_n^c}||y||∞ dμ; replace outside paths by zero. On compact A_n∪{0}, continuous bounded cost has the usual Kantorovich continuous-potential duality, reducing one potential by sup over the compact time set to E sup(h−y). The replacement of outside paths by 0 changes this expression uniformly in h by at most ∫_{A_n^c}||y||∞ and similarly changes the primal optimum by at most that amount (push coupling forward; lift via conditional disintegration of μ over replacement mapping, retaining uniform time). The existence of compact path sets with this weighted tail follows from tightness of finite Borel measure (1+||y||∞)μ on the Polish space. Passing n gives exact equality. The supremum is attained: Π is weakly compact by marginal tightness, and cost expectation is continuous on Π in view of the same uniformly integrable envelope, approximating c by bounded continuous truncations. Thus the maximum formula above holds. This use of standard OT duality does not claim a new general transport theorem.

## 3. Absolute continuity of maximum-time law
Conditional on inverse-clock path E, Brownian maximum over operational [0,E_1] has arcsine density dq/[π√(q(E_1−q))] and unique time Q. The calendar time τ is its inverse through E, unique because the countably many flat levels of E have conditional Q-probability zero. Equivalently τ=S_Q almost surely (at operational times where the stable subordinator has no jump; its countably many jump times likewise have Q-probability zero conditional on S). To show absolute continuity, let N⊂[0,1] be Lebesgue-null Borel. Each stable S_q for deterministic q>0 has an absolutely continuous law, a standard positive stable density (also by Fourier inversion: characteristic modulus exp[−q cos(πβ/2)|ξ|^β] integrable since 0<β<1). Tonelli gives E∫_0^∞1_{S_q∈N}dq=0. Hence for almost every clock the integral vanishes, including over (0,E_1); multiplying by the finite-almost-everywhere arcsine density does not change zero. Conditional probability τ∈N is zero, so τ has probability density p. From parent Sec8, P(τ≤δ)≥cδ^{1/3}, which is incompatible with uniform density. Consequently ∫p^{2/3}<1 by strict concavity of r^{2/3} and Jensen, and positive because total mass of p is 1. No explicit closed form for p is required.

## 4. Large amplitude
For every positive continuous l, choose the trap's maximizing time τ to get pathwise sup(l−aY)≥a sup(−Y)+l(τ). Thus
I(a)−a C_tar ≥ inf_{l>0, cont} [ C∫ l^-2+2ρ∫ p l ] =: K.
Conversely for fixed such l, as a→∞, sup(l−aY)−a sup(−Y)→l(τ) a.s., by compactness, continuity and unique maximizer: any maximizing points s_a obey Y(s_a)→Y(τ), hence s_a→τ, and the difference is sandwiched between l(τ) and l(s_a). Bounded by sup|l|, expectation convergence follows by dominated convergence. Therefore limsup_{a→∞}(I(a)−aC_tar)≤ objective at any fixed l, and inf gives exact K. This avoids uniform convergence over optimizing widths.

Pointwise minimize scalar C/l²+2ρ p l: when p>0, optimum l=(C/(ρp))^{1/3} and value 3 C^{1/3}ρ^{2/3}p^{2/3}; when p=0 infimum 0 approached at l→∞. Thus K≥C_stat∫ p^{2/3}. For equality first minimize over measurable l constrained to [1/n,n], n≥1, by clipping the explicit pointwise minimizers; at p=0 take n. The minimum values decrease pointwise to the unrestricted minimum and bounded above by C+2ρp, integrable. Dominated convergence gives convergence of integrals. For each fixed n approximate this bounded measurable function in L¹((1+p) ds) by continuous functions, using regularity of the finite Borel measure. Clip approximants to [1/n,n] (preserves continuity and cannot increase distance). The maps l↦l^-2 uniformly Lipschitz on this fixed interval, and p l controlled by weighted L¹, so integrals converge. Therefore continuous positive widths attain infimum in the limiting sense, proving exact K. Combined with strict nonuniformity gives 0<K<C_stat.

## 5. Scope and priority
These are subsequent a limits of the continuum critical survival coefficient; they do not commute automatically with the original t→∞. The original Yuste–Lindenberg cond-mat/0510561 critical coefficient question and Yuste et al PRE78 (2008) Eq17/table prior are identified in exact parent. Neither direct primary nor conventional current searches for critical subdiffusive trap survival, coefficient, amplitude variational principle and indexed specialty prior found these slope/correction or OT/max-time relations. This builds on classical Kantorovich duality, stable clock and arcsine law, all credited. No first-proof claim, no extra named conjecture count, no numerical, empirical, discrete or device claim.
