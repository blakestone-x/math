# Noninterval forced-wave existence speeds: inverse-designed stable high-speed branch and sharp obstruction at lower speeds

Internally audited;  Primary source J. Bouhours and G. Nadin, *A variational approach to reaction-diffusion equations with forced speed in dimension 1*, DCDS35 (2015), 1843–1872, DOI10.3934/dcds.2015.35.1843, direct final abstract https://www.aimsciences.org/article/doi/10.3934/dcds.2015.35.1843 and latest arXiv1310.3689v2 https://arxiv.org/pdf/1310.3689. Theorem1.1 p4 proves positive forced waves all speeds in (0,c_lower), no wave for c>c_upper, and Conjecture1 p5 explicitly asks equality, based on numerics in §5.1. Its lower proof uses negative global energy (Propositions2.5/2.7), upper proof KPP envelope (Prop2.8). The conjecture in intended model implies nonempty wave-speed set is exactly an initial interval up to possible endpoint. We construct a smooth reaction with actual absence at a positive intermediate interval and existence of a locally exponentially stable wave at a higher speed, as well as low-speed existence, thereby genuinely falsifying that noninterval-free interpretation, not just showing a proof-method gap.

Important literal-source qualification: (1.3) arXiv says f(z,s)≤0 for s∈R\(0,M), but (1.4) f(z,s)≤−δs for 0<s<M at |z|>R, with (1.2) C¹ in s and f(z,0)=0, are incompatible for negative s (right derivative≤−δ, then f(z,s)>0 for sufficiently small negative s). The nonvacuous population-model interpretation is the restriction to s≥0, exactly the range used for upper clipping, maximum bounds, and positivity. Our theorem targets those intended hypotheses, provides smooth full-real extension, and explicitly does not claim a counterexample to vacuous literal all-real sign hypotheses. Final published abstract exact conjecture verified; full final PDF not directly recovered in this search, equation numbering arXiv v2. Conventional searches for Bouhours–Nadin critical speed conjecture and explicit counterexamples, registry queries (WRS, LTS, certXiv, Hexagon, TrueTuring, AIProofWatch indexed), live math exact arXiv ID no identified matching result. Later survey *Recent developments on spatial propagation for diffusion equations in shifting environments* cites the source two thresholds without resolving this general question; known KPP threshold Berestycki–Rossi and Bouhours–Giletti one favorable half-line monostable models are distinct assumptions. Priority provisional. Weighted energy and KPP spectral threshold machinery standard and credited. No ecological empirical claim.

## 1 The theorem

Fix κ,δ>0 and c0>sqrtκ. For any compact nonempty interval K⊂(sqrtκ,c0), there is a smooth f:R×[0,∞)→R, uniformly globally Lipschitz in u, such that
 - f(x,0)=0; f(x,u)<0 for u≥2;
 - f(x,u)≤−δu for x outside a bounded set, u≥0;
 - there is a nonnegative compactly supported smooth trial w with E0[w]<0;
 - the weighted energy Ec[u]=∫ e^{cx}(u'^2/2−F(x,u))dx, F=∫_0^u f(x,s)ds, is nonnegative for every nonnegative u∈H¹_c when c≥2sqrtκ;
 - a positive decaying stationary profile U exists at c=c0, solving −U''−c0U'=f(x,U), and is exponentially locally attracting in L∞ for the comoving parabolic evolution;
 - for every c∈K no positive decaying stationary profile exists;
 - positive decaying profiles exist for every sufficiently small c>0.

Choose c0>2sqrtκ and K a nonempty interval strictly between sqrtκ,c0. The wave-speed set is not an initial interval. The gap between the method's maximal negative-energy speed and a true stable-wave existence speed can be arbitrarily large relative to sqrtκ by increasing c0. The high stable wave's basin includes admissible compactly supported smooth initial states. No assertion about entire complementary speed set or number of intervals.

## 2 Baseline and designed high-speed profile

Choose smooth a(x) with −δ≤a≤κ/4, a=−δ on x≤2 and outside a bounded interval, and a=κ/4 on a sufficiently long plateau [L,L+W]⊂(3,∞). Choose W enough that some nonzero smooth compactly supported trial φ≥0 on plateau satisfies ∫φ'^2 < (κ/4)∫φ² (scale a fixed bump over W). Let B(u) be smooth, B≥0, zero on 0≤u≤1 and strictly > (κ/4)u on u≥2, with uniformly bounded derivative (e.g. B=(κ/4+1)u times smooth cutoff from0 to1 on [1,2]). Baseline f0(x,u)=a(x)u−B(u) for u≥0. It satisfies all bound/sign properties except E0 check below, and f0≤(κ/4)u.

Let ω=√(c0²/4+δ). Solve v''=(c0²/4−a(x))v backwards from the decaying exponential v=e^{−ωx} beyond the plateau; coefficient strictly positive by c0²>κ≥4a. Then v>0,v'<0 everywhere: on any interval backwards where v>0, v''>0, thus its derivative backwards is more negative and v grows, so cannot reach zero at any finite point. Linear ODE smooth/global. The right decaying baseline solution is U_R=e^{−c0x/2}v, positive, with logarithmic derivative r_R=−c0/2+v'/v<−c0/2<0. Satisfies −U_R''−c0 U_R'=a U_R.

Define r_+(c)=(-c+√(c²+4δ))/2>0, strictly decreasing for c>0. Choose smooth cutoff ζ(x) equal0 on x≤0, equal1 on x≥1, 0≤ζ≤1. Let r(x)=(1−ζ)r_+(c0)+ζ r_R(x). Define U(x)=C exp(∫_0^x r(s)ds). It is smooth positive, decays exponentially at both ends (left e^{r_+x}; right constant multiple of U_R), choose C>0 so sup U≤1/2. Let q(x)=−r'(x)−r(x)²−c0r(x), smooth bounded. On x≤0, q=−δ=a; on x≥1 q=a by right baseline equation. Hence q−a supported in [0,1], the high-forcing patch. Throughout that patch, r(x)≤r_+(c0). This logarithmic slope inequality is decisive.

## 3 Smooth narrow-amplitude spike and low/high stable waves

Fix χ∈C_c∞((−1,1)) nonnegative, χ(0)=1, χ'(0)=0, χ≤1. For 0<η<1/4 define

 fη(x,u)=a(x)u−B(u)
   + (q(x)−a(x))U(x) χ((u−U(x))/(η U(x)))
   + (−δ−a(x))(u−U(x)) χ((u−U(x))/(η U(x))).             (1)

The first correction high spike supported in x∈[0,1], the second slope correction in bounded support of a+δ entirely to its right; all terms smooth since U>0, and U has positive lower bound on fixed compact correction supports. For each fixed η derivatives in u globally bounded, although bound may diverge as η↓0. The values obey uniform |fη(x,u)|≤C u for all u≥0, all η<1/4, because on spike support u≥(1−η)U, |u−U|≤η U. Both spikes confined to u≤(1+η)/2<1. Therefore fη=f0 for u≥1, strictly negative for u≥2, and outside bounded spatial set equals −δu−B(u)≤−δu; at 0 both corrections absent. Full-real smooth extension by odd reflection at 0 (all perturbations vanish near 0 uniformly in x; baseline linear near0), giving fη(x,−u)=−fη(x,u). It deliberately does not satisfy impossible literal negative-state sign discussed above.

The primitive of both corrections has absolute bound C η U², since support u-width≤2ηU, heights ≤C U uniformly. If primitive nonzero, u≥(1−η)U so correction primitive ≤C'η u². Thus Fη(x,u)≤κu²/8+C'ηu²≤κu²/2 for η sufficiently small. Weighted Poincare identity, v=e^{cx/2}u,
 ∫e^{cx}u'^2=∫(v'^2+c²v²/4)≥(c²/4)∫e^{cx}u²,
 so E_c≥(c²/8−κ/2)∫e^{cx}u²≥0 if c≥2sqrtκ. At c=0 take w=tφ where t>0 so small that w<1 and w<(1−η)U throughout plateau support; possible uniformly η≤1/4 since compact support and positive U. Then fη(x,w)=a w and Fη(x,w)=a w²/2 (all amplitudes below spike). Hence E0[w]=t²/2(∫φ'^2−(κ/4)∫φ²)<0. Same fixed compact trial gives Ec[w]<0 for all sufficiently small positive c.

Existence at small c follows source variational proof with intended sign assumptions; independently: use odd extension so energy even, clip |u| to 2 to lower energy. Since fη≤−δu outside compact and uniform bounds inside for 0≤u≤2, minimizing sequence bounded in H¹_c by E≥C||u||²_H¹_c−C'. Weighted conjugation gives weak H¹ compactness, strong local L². Inside compact F converges, outside −F≥0 Fatou, gradient lower semicontinuity. Nonnegative minimizer nonzero since inf<0. Even unrestricted functional differentiable on H¹_c by globally Lipschitz fη and f(0)=0; Euler–Lagrange and smoothness yield stationary solution. Nonzero nonnegative solution strictly positive by ODE uniqueness at a zero (derivative0). It decays: on tails −u''−cu'+δu≤0, compare with exponentials of the negative/positive roots using boundedness 2 and finite interval endpoint barriers then send endpoint infinity, as in §4; gives exponential rates. This verifies the source-required profile class directly.

At c0, fη(x,U)=qU=−U''−c0 U' by χ(0)=1 and U≤1/2, B=0. Moreover ∂_u fη(x,U)=a+(−δ−a)=−δ exactly, since χ'(0)=0. For fixed η, uniformly in x there exists ε0>0 such that ∂_u fη(x,u)≤−δ/2 whenever |u−U(x)|≤ε0: compact spatial support continuity on compact, outside corrections a=−δ and U≤1/2, ensure |u|≤1 gives linear −δu. Use smooth odd extension for negative u. Then U±ε exp(−δt/2) for ε≤ε0 are super/subsolutions of u_t=u''+c0u'+fη(x,u); derivative sign from mean-value theorem, spatial derivative constants cancel. Global comparison for bounded classical/mild solutions yields ||u(t)−U||∞≤ε e^{−δt/2}. Compactly supported smooth approximation of U uniformly within ε0 gives nonnegative physical initial states in basin. Thus high-speed profile not merely an unstable stationary branch.

## 4 Uniform absence of actual waves at all c∈K by first essential contact

Assume contrary that no sufficiently small η yields absence uniformly on K. Then η_n↓0, c_n∈K with c_n→c1∈K after subsequence, and positive decaying profiles u_n of
 −u_n''−c_nu_n'=f_{η_n}(x,u_n).
Global maximum principle yields 0<u_n≤2 since fη<0 at u≥2 and profiles decay; a positive maximum >2 contradicts equation. A uniform spatial R contains plateau and both corrections. For |x|>R, fη≤−δu, so comparison for −d²/dx²−c_n d/dx+δ with exponential root solutions gives
 u_n(x)≤2 e^{r_-(c_n)(x−R)} for x≥R,
 u_n(x)≤2 e^{r_+(c_n)(x+R)} for x≤−R,
 r_-(c)=(-c−√(c²+4δ))/2<0.
On half-lines compare at finite outer endpoints adding the opposite-root exponential with endpoint value 2, and send endpoint to infinity; this also works for merely bounded nonnegative functions. Bounds uniform c∈K, and each u_n weighted H¹_{c_n}: tails eventually <1 so there exact linear f0=−δu, derivative proportional to u; on compact smooth.

Uniform |fη|≤C u and u≤2 imply uniform C¹,¹ local bounds by integrating (e^{cx}u')'=−e^{cx}f; explicitly mean-value derivative from u(x+1)−u(x) bounded, then integrate with bounded c,f to get derivative at any nearby x. ODE gives bounded second derivative. Arzelà–Ascoli diagonal gives u_n→u uniformly with first derivative on compact, u≥0, exponential bounds with c1 by limit. If high amplitude spike never nonzero, equation has f0 plus slope correction only; slope correction magnitude≤Cη_n u, so multiplying by e^{c_n x}u_n and integrating gives
 (c_n²/4)∫e^{c_nx}u_n²≤∫e^{c_nx}u_n'^2
 =∫e^{c_nx}u_nf_{η_n}(x,u_n)
 ≤(κ/4+Cη_n)∫e^{c_nx}u_n²,
 contradiction for n large since min K>sqrtκ. Thus every sufficiently late u_n meets nonzero high spike at x_n∈[0,1], with u_n(x_n)≥(1−η_n)min_[0,1]U>0. So u nonzero.

Let h_n(x)=(q−a)U χ((u_n−U)/(η_n U)), supported [0,1], uniformly bounded. Extract weak-* L∞ limit h. The slope correction goes to0 uniformly (bounded by Cη_n u_n). Passing to distributional equation using local uniform convergence yields
 −u''−c1 u'=f0(x,u)+h(x).
On set E^c={x:u(x)≠U(x)} inside [0,1], h_n(x)→0 for each x, hence h=0 there a.e. by dominated convergence tested against arbitrary L¹ functions. If h=0 identically then u baseline nonzero decaying, whose weighted identity above without η gives impossible since c1>sqrtκ. To justify weighted H¹ for u, exponential tail bounds imply eventually u<1, then exact linear ODE tail and derivative estimates; inside compact C¹. Thus h nonzero.

Let x*=essential infimum of {x∈[0,1]:h(x)≠0}; compact support and nonzero means this set has positive measure. Before x*, h=0 a.e., so u solves baseline and a=−δ there. There is a sequence x_l>x* converging to x*, with h(x_l)≠0 and u(x_l)=U(x_l), since every right neighborhood has positive measure of essential support and equality fails only on null set. Hence u(x*)=U(x*)>0 and u'(x*)=U'(x*) by C¹ difference quotient along distinct x_l. On (−∞,x*) the profile solves u''+c1u'=δu+B(u)≥0, decays at −∞. For sufficiently negative x, u<1, so exact linear solution u=Ae^{r_+(c1)x} (growing forbidden mode coefficient zero by boundedness), A>0 by ODE uniqueness and u(x*)>0. Therefore u'>0 there; since (e^{c1 x}u')'≥0 on preceding half-line, u increasing throughout x<x*. Consequently u(x)≤u(x*)=U(x*)≤1/2 for all preceding x, B(u)=0, and the exact linear solution holds all the way to x*. We obtain
 u'(x*)/u(x*)=r_+(c1)>r_+(c0)≥U'(x*)/U(x*),
 strictly by c1<c0 and construction on high patch. Contradiction to derivative match. This is a first-essential-contact argument, not a potentially transverse first isolated intersection. The weak-* forcing may survive only on a positive measure contact set, forcing tangency at its leftmost essential point. Compactness in c proves a single sufficiently small fixed η excludes every speed in K simultaneously.

Choose η small enough for all previous estimates. The same fη then has low-speed and high c0 stable waves but none on intermediate interval K. This contradicts the intended Conjecture1 that one threshold separates all lower existence from all higher absence. Also demonstrates arbitrary variational negative-energy gap, but actual nonexistence at intermediate speed is the essential new result, not a method-bound claim. No need to locate endpoints of other branches.

## 5 Qualification and scope

All results for smooth scalar spatially heterogeneous reaction satisfying intended nonnegative-population hypotheses (1.1)–(1.5). Full-real literal negative-s sign incompatible as noted and not claimed. Inverse design may have steep derivatives depending on η, but each selected fixed smooth f has a finite global Lipschitz bound, source does not require it uniform over all possible f. The stable high branch uses narrow amplitude feedback and a separate mild favorable low patch, no claim for spatially homogeneous reaction, KPP sublinearity, monotone habitat profiles, or actual ecological systems. No first-priority guarantee; independent audits requested.
