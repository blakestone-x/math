# Global molecular spiders with the maximal span equal to the leg count: exact non-Gaussian functional limit for every L=S

**Review status:** Internally audited mathematics; original frozen source SHA256 `1d9aa7eec01de1896ebf5341d7f62ac288490953193b6069ae870cb20d318dfb`. No external peer review or settled priority.

26 December 2026. Companion to the two-leg audited proof (exact 15148B SHA5286bea1a0afc2ad104b4adc59db2016dc5aaefa21bd4fb40b4e31fa20bffd22). Primary source Antal–Krapivsky, *Molecular spiders with memory*, Phys. Rev. E 76, 021121 (2007), arXiv:0705.2596, §IV Eqs.45–49 and §V. The source derives the effective outward bias and predicts the range coefficient from a nonrigorous excited-walk substitution; it reports asymptotic Gaussian numerical observations and leaves rigorous law and diffusion coefficient open. We now establish the actual original model's exact limit throughout its first nontrivial global class S=L≥2, beyond the two-leg proof. This is not the arbitrary larger-span class. The known doubly perturbed Brownian theory (Chaumont–Doney 1997, Doney 1999) is credited; no priority claim for abstract perturbed-Brownian formulas. Conventional direct source-author/phrase searches found the original, the 2011 simulation follow-up and other spider models, not this actual general-class proof. Research priority and external specialist acceptance remain provisional.

## 1. Statement and parameters

Fix integer L≥2 and 0<r≤1. The L legs occupy distinct ordered integer sites x_1<...<x_L with x_L−x_1≤L. Each legal nearest-neighbor step is taken at rate r from a fresh site and at rate one from a product site; a fresh site becomes product on departure. Let X_t=L^{-1}Σx_i and let U_t,V_t be lower and upper ends of the contiguous explored interval. Start in any finite compatible contiguous explored interval including the legs, of width≥L, with all sites product except possibly one occupied extremal site. The same limits hold from the natural finite contiguous initially fresh packed configuration, as justified below.

Define
\[
\gamma=\frac{(L-1)(1-r)}{L[2+(L-1)r]},\qquad a=1-\gamma=\frac{L+1}{L}\frac{1+(L-1)r}{2+(L-1)r},\qquad \sigma^2=\frac2{L^2}.
\]
In particular 0≤γ<1/2. On every compact time interval,
\[
n^{-1/2}(X_{nt}-X_0)\Rightarrow Y_t=\sigma B_t+\gamma\max_{s\le t}Y_s+\gamma\min_{s\le t}Y_s,
\]
where B is standard Brownian motion and the continuous solution is unique by uniform-norm contraction. Position and range moments of every finite positive order converge after diffusive normalization. Its distribution is symmetric but nongaußian for every r<1. The actual visited-site number has mean
\[
 E(V_t-U_t+1)\sim \frac2L\frac{\Gamma(a)}{\Gamma(a+1/2)}\sqrt t,
\]
exactly the source Eq49 with its Eq48 a. Its asymptotic diffusion coefficient is
\[
 D_L(r)=\lim_{t\to\infty}\frac{\operatorname{Var}(X_t)}{2t}
 =\frac1{L^2}+\frac{2\gamma}{L^2} I(a),
\]
where
\[
 I(a)=\int_0^\infty \operatorname{sech}(v)^{2a}
 \left[v+\int_0^v\left(\frac{\tanh u}{\tanh v}\right)^{2a}du\right]dv.
\]
This is absolutely convergent, strictly enhanced over D_L(1)=1/L² for r<1, and strictly decreasing in r. No experimental performance claim.

## 2. Actual vacancy-state dynamics and corrected martingale

The span is either L−1 (packed) or L (exactly one internal vacancy). Write j=0 for packed, and j∈{1,...,L−1} when the vacancy lies between legs j and j+1. There are exactly two legal moves, one increasing center by 1/L and one decreasing it by 1/L. In a nonpacked state, the increase is the leg immediately left of the hole stepping right, and decrease the leg immediately right stepping left. In packed state these are the outermost right and left legs stepping outward respectively. Distinct feet cannot cross.

Once the explored interval has width≥L and at most one fresh foot, that foot is extremal, and this property is preserved: a discovery on the right occurs only from packed j=0, which changes to j=L−1; on this still-fresh right extremity, the left endpoint cannot reach a new left site before the fresh foot departs, because every current leftmost site is ≥V−L, and a left outward departure is possible only when packed, starting from V−(L−1). Reflection gives the other direction. All other departures from product sites remain product, and no fresh site can be left unoccupied without conversion.

Thus during a right-fresh episode, the states form a simple chain j=0,...,L−1. For 1≤j≤L−2 both changes to j−1 and j+1 occur at rate one, with center shifts +1/L and −1/L. From j=L−1 the step toward j−1 occurs at rate one, while the inward fresh foot departure at rate r shifts center −1/L, makes it packed and leaves no fresh foot. From j=0 the left outward step at rate one gives j=1 and center −1/L (not a discovery); right outward fresh departure at rate r discovers next right site, gives j=L−1 and center +1/L. For L=2 the interior set is empty and both boundary rules hold as stated.

Let D_t=(V_t−V_0)+(U_t−U_0) be signed discoveries. Put
\[
 b=(1-r)/L-r\gamma,\qquad
 g(j)=\gamma+(j-L+1)b
\]
on right-fresh states; use its negative on reflected left-fresh configurations, and g=0 with no fresh foot. The process
\[
 Z_t=(X_t-X_0)+(g_t-g_0)-\gamma D_t
\]
is an exact martingale. Indeed interior moves cancel because g is affine in j. At right-fresh j=L−1 its drift equals
\[
 (1/L-b)+r(-1/L-\gamma)=0 .
\]
At j=0 it equals
\[
 (-1/L+b)+r[1/L+(L-1)b-\gamma]=0;
\]
substitution reduces the second expression to r[(L−1)(1−r)/L−(2+(L−1)r)γ]. Reflection handles left. When no fresh foot, both center moves have rate one; new discoveries change g and γD by the same signed γ, ensuring zero drift. This is an exact correction for the original trajectory, with no coupling to an approximating excited walk.

All rates and jumps are bounded for fixed L,r. With no fresh foot the bracket density equals 2/L², since both corrected jumps equal ±1/L. Whenever there is a fresh foot the bracket density is bounded by a finite constant. At every discovery the center is within L of the newly occupied endpoint, and at all times inside explored endpoints; hence signed D_t differs from max(X_s−X_0)+min(X_s−X_0) by a uniformly bounded deterministic constant (depending on initial width and L). Therefore
\[
 X_t-X_0=Z_t+\gamma(\max_{s\le t}(X_s-X_0)+\min_{s\le t}(X_s-X_0))+O(1).
\]
The map on trajectories defined by the right hand side excluding O(1) is a contraction with constant 2γ<1 in uniform norm.

Let H_t be time spent with a fresh foot. A right or left fresh foot always has exactly one legal move, at rate r, and each of its departures consumes that fresh site, possibly simultaneously creating the next fresh site. Thus the counting compensator is r H_t; its number of events is bounded by total discoveries plus one. The uniform contraction and bounded-jump martingale BDG yield E sup_{s≤t}|X_s−X_0|^p=O_{L,r,p}(1+t^{p/2}) for every p≥2, using a rate-2 Poisson domination of jump count to bound optional quadratic variation moments (for small t add 1). Consequently E H_t=O(1+√t). The difference between bracket and (2/L²)t is bounded by constant H_t. This gives uniform convergence of normalized bracket on every compact macroscopic time interval in L¹, and scaled jumps tend uniformly to zero. Martingale FCLT and contraction continuity at continuous paths prove the result above; sup-norm moment bounds at higher orders prove uniform integrability and convergence of all finite positive moments of position and range. Any t→∞ can be written with n=floor t and time argument t/n→1.

For natural packed initialization, finitely many initial fresh feet may be present. Wait until 2L successive positive-center moves have occurred. At every step there is exactly one positive legal move and its conditional probability is ≥r/2 for r≤1; the waiting number of discrete jumps has a geometric tail in blocks of 2L. Rates total≥2r, so waiting continuous time has an exponential tail by conditioning on the jump path and domination of holding times. Each L successive positive moves translates the entire configuration one lattice unit (cycle the single vacancy from right to left through packed state), hence every preexisting occupied fresh site has been departed and converted. The explored width is then at least L, and there is at most one fresh endpoint: only right discoveries can occur along the run, each new right discovery consumes the previous fresh endpoint. Any prior left freshness has been consumed as well. The waiting time, accumulated center motion and explored width have finite moments of all orders (bounded by jump count plus initial constants). Applying the exact martingale from this stopping time gives the same conclusion: either condition on the finite random stopped state, or use the uniform bracket and moment estimates with initial constant bounded by the pre-stop jump count, negligible after scaling. The finite initial path disappears in the functional limit. This argument also handles finite compatible contiguous initially visited sites with multiple fresh occupied sites but no unoccupied fresh interior sites.

## 3. Range and nongaußian law: analytic consequences for arbitrary σ

The two-leg companion derives these identities for the doubly perturbed Brownian equation, with arbitrary positive σ; we record the dependence explicitly to avoid a normalization ambiguity. Let M_t,m_t be extrema of Y, R_t=M_t−m_t, C_t=(M_t+m_t)/2. For q>0 put k=√(2q)/σ and τ_w=inf{t:R_t≥w}. The interior eigenfunction
\[
 F(x,m,M)=\cosh(k(x-C))\cosh(kR/2)^{1-2\gamma}
\]
has (σ²/2)F_xx=qF and boundary derivatives F_M+γF_x=0 at x=M, F_m+γF_x=0 at x=m. The extrema Stieltjes increments occur only on these respective boundaries. Ito's formula and stopped discount martingale from zero, with terminal range w and position at endpoint, give E e^{-qτ_w}=sech(kw/2)^{2a}. First hitting times finite a.s. by q↓0. At independent exponential time E_q the range survival is this transform; integrating gives E R_{E_q}=√π Γ(a)/(k Γ(a+1/2)). Brownian selfsimilarity of the fixed-point equation and E√E_q=√π/(2√q) give E R_1=√2σ Γ(a)/Γ(a+1/2), proving Eq49 after substitution σ=√2/L.

For γ>0 the symmetric Y_1 cannot be normal. Indeed Ito cosine at independent Exp(1) gives
\[
(1+\sigma^2\xi^2/2)E\cos(\xi Y_E)=1-2\gamma+2\gamma E\cos(\xi M_E).
\]
There is no atom at M_E=0: scaling and the Brownian germ zero-one law reduce this to showing positive maximum with positive probability, which follows from the uniform-norm fixed-point map on a Wiener tube around a positive linear path. Thus the rightmost characteristic cosine has Cesaro high-frequency mean zero. Normal variance v for Y_1 would imply E cos(ξY_E)=(1+vξ²/2)^−1, forcing an actual high-frequency cosine limit zero and hence v=σ²/(1−2γ). At first hit x>0 of Y, its Brownian input is at least (1−γ)x, so the reflection-principle upper tail gives v≤σ²/(1−γ)²; contradiction for positive γ. Nondegeneracy follows by fixed-point map and Wiener support. This is the exact source's Gaussian-limit disproof for all L=S (fixed r<1), not a statement about arbitrary span.

## 4. Exact variance, signs, and monotonicity

For completeness calculate the moment from the original perturbation. At first attainment of range w let S_w=+1 for upper endpoint and −1 for lower. For 0<u<v, consider between τ_u and τ_v the q-harmonic interpolation of boundary values h_±(w):
\[
F=h_-(w)\frac{\sinh(k(M-x))}{\sinh(kw)}
 +h_+(w)\frac{\sinh(k(x-m))}{\sinh(kw)}.
\]
At upper endpoint, F_M+γF_x=h_+'−a k coth(kw)h_++a k csch(kw)h_−; symmetric lower derivative for −dm. Antisymmetric h_+=−h_−=[sinh(kw/2)/sinh(kv/2)]^{2a} satisfies both. Stopped discounted martingale and Markov property of Brownian input yield conditional E[e^{-qτ_v}S_v|F_{τ_u}]=e^{-qτ_u}S_u[sinh(ku/2)/sinh(kv/2)]^{2a}. In particular the discounted sign correlation is
\[
 E(e^{-qτ_v}S_vS_u)=\operatorname{sech}(kv/2)^{2a}
 \left(\tanh(ku/2)/\tanh(kv/2)\right)^{2a}.
\]
The range-coordinate center is C(w)=1/2∫_0^w S_u du, since extrema measures push forward to partition Lebesgue range measure (plateau levels countable; upper and lower support disjoint for positive range). Integrate C(w)^2 using dC²=C S_w dw; condition on the full path to replace the independent exp-clock indicator R_E≥v by e^{-qτ_v}. Combined with E R_E²=2∫_0^∞v sech(kv/2)^{2a}dv and M²+m²=R²/2+2C², this gives
\[
E(M_{E_q}^2+m_{E_q}^2)=\int_0^\infty\operatorname{sech}(kv/2)^{2a}
 \left[v+\int_0^v(\tanh(ku/2)/\tanh(kv/2))^{2a}du\right]dv.
\]
The integrands are absolutely bounded by the range second moment. Substitute z=kv/2 (two powers of 2/k); at q=1 obtain E(M_1²+m_1²)=2σ² I(a), by selfsimilarity E E_1=1. Ito Y² yields E Y_1²=σ²+γ E(M_1²+m_1²)=σ²(1+2γ I(a)), with martingale term integrable by fixed-point moment bounds. The diffusion coefficient is half this and convergence of actual second and first moments follows Section2. Since I(a)>0 and is strictly decreasing in a>0 (pointwise powers of sech and tanh ratios in (0,1)), D is strictly increasing in γ≥0; γ is strictly decreasing in r for L≥2. This proves actual slowdown enhances diffusion monotonically, not just a fitted estimate.

The range coefficient likewise decreases strictly in r: a=1−γ increases and Γ(a)/Γ(a+1/2) strictly decreases (beta integral). The source also claims a increases in L, which need not hold at small r, although the stated monotonicity of the *range coefficient* does hold. To check it directly, write a_L=(1+1/L)f_L with f_L=[1+(L−1)r]/[2+(L−1)r] increasing in L and ≤1. Thus a_{L+1}−a_L≥−1/[L(L+1)]. Since a_L>1/2, the derivative magnitude of log Γ(a)/Γ(a+1/2) is ≤ψ(1)−ψ(1/2)=2 log2, by the decreasing trigamma series. Consequently
\[
 \log(A_{L+1}/A_L)\le -\log(1+1/L)+\frac{2\log2}{L(L+1)}<0
\]
for L≥2, using log(1+1/L)≥1/(L+1) and L>2 log2. This verifies the source's range monotonicity in L without relying on its intermediate monotonicity assertion. Fixed r required as t→∞.

## 5. Scope

The completed result is the full source's global class S=L≥2, including all of its stated range coefficients and exact trajectory-level diffusion law. The larger-span S>L and arbitrary constraints remain open here. r=0 excluded; no model with changing L or r jointly with time, no plane, no exact finite-time Gaussian or accepted external correction, no physical device validation. Literature attribution to perturbed Brownian theory and original effective bias is explicit. The actual finite-state martingale, not the known abstract Brownian theorem, is the new mechanism under investigation.
