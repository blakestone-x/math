# Degenerate convection equation: all-exponent universal bounded-solvability and uniqueness phase diagram
Candidate mathematical research, December 27, 2026. AI-assisted, independent review required. No practical device or experiment claim.

## 1. Exact personal source, related paper and priority
Genival Francisco Fernandes da Silva Jr., Texas A&M University–San Antonio, maintains a personal research problem list at https://gdasilvajr.com/open.html linked from https://gdasilvajr.com/. **Problem 6** explicitly asks about the critical exponent θ=1 for
   −div(∇u/(1+|u|)^θ) = −div(|u|^γ E(x))+f(x) in Ω, u=0 on ∂Ω,
θ>0 and γ>0, in particular existence, uniqueness and boundedness at θ=1. The absolute-value even nonlinearity is literal on this personal page. His related paper, *An elliptic equation with power nonlinearity and degenerate coercivity*, Journal of Elliptic and Parabolic Equations (2025), DOI https://doi.org/10.1007/s41808-025-00341-8, direct arXiv:2409.13182v1 https://arxiv.org/pdf/2409.13182, Eq(1) uses a notation u^γ and more general coefficients; §1.1 summarizes regimes with 0<θ,γ<1, and the author page explicitly identifies θ=1 as the difficulty. We answer the personal page's exact scalar even-|u|^γ model. No assertion about interpreting a signed nonlinearity in the paper, no correction or refutation of its final published theorem, and no assumption of access to its final full PDF (publisher did not return it). The general all-θ phase diagram below is an extension of the personal question, not a claim that the author asked it literally.

**Mandatory close prior.** L. Boccardo, S. Buccheri, G. Rita Cirmi, *Elliptic problems with superlinear convection terms*, J. Differential Equations 406 (2024), 276–301, direct arXiv:2401.06642v1 https://arxiv.org/html/2401.06642v1. Their Eq(1.3) assumes locally Lipschitz h with h(0)=0 and superlinear growth; Theorem1.1 proves universal existence for an Osgood divergence condition with appropriate E,f summability, discusses classical linear-growth results at §1 and §1.1, comparison is Theorem2.2. Proposition1.4 gives a sharp radial separation-of-variables threshold for the transformed uniformly elliptic problem with singular radial E=−Kx/|x| and f proportional to 1/|x|. Our use of the Kirchhoff transform, at-most-linear existence, drift uniqueness, and radial blow-up mechanism is explicitly prior-derived; we do not claim first discovery of these general mechanisms. Here the sharp data-universal phase for the original even nonlinearity, smooth inward linear field/constant source nonexistence valid also for non-Lipschitz and nonradial weak solutions, continuum of bounded solutions for every 0<γ<1, the critical finite-energy singular example and exact additive full-parameter classification are the precise candidate additions/applications. Prior no-drift finite-range obstruction for θ>1 is classical and credited (e.g. Alvino–Boccardo–Ferone–Orsina–Trombetti, Annali di Matematica 182 (2003), 53–79, DOI10.1007/s10231-002-0056-y, cited in da Silva and related literature). Conventional exact author/ID and broad degenerate convection searches found these close priors, no exact smooth-data all-exponent personal-question resolution located. Live internal exact ID query 2409.13182 empty on initial check. Specialist registry completeness and first priority remain provisional.

## 2. Main theorem (bounded weak solutions)
Fix dimension d≥3, and allow Ω arbitrary bounded C^{1,1} domain of R^d; smooth balls suffice for all negative claims. (The proofs also work in dimensions 1,2 by the usual Sobolev variants, but no need for the source comparison.) Permit E∈L∞(Ω,R^d), f∈L∞(Ω); counterexamples use C∞ data. A bounded weak solution is u∈H_0^1(Ω)∩L∞(Ω) satisfying
   ∫Ω (1+|u|)^−θ ∇u·∇φ = ∫Ω |u|^γ E·∇φ + ∫Ω fφ
for all φ∈H_0^1(Ω). The data-universal existence and uniqueness assertions are independent:
1. Every such Ω,E,f admits at least one bounded weak solution if and only if θ+γ≤1.
2. Every such Ω,E,f admits at most one bounded weak solution if and only if γ≥1.
These are quantifiers over all indicated data, not a claim of no solutions when θ+γ>1 or many solutions for every datum when γ<1. Since θ,γ>0, neither universal existence nor uniqueness automatically implies the other.
3. At critical θ=1, for every γ>0 there are smooth E and smooth constant positive f in a ball with no bounded weak solution. At every 0<γ<1 there are smooth data with uncountably many bounded C¹ weak solutions (even f=0). For γ≥1 at most one bounded weak solution. In dimensions d≥7, critical θ=γ=1 also has a smooth-data example with an unbounded finite-energy weak solution and no bounded weak solution.
4. For inward radial data Ω=B_R, E=−κx, f=A>0, κ>0, and every θ>0, γ≥1, there is an exact integral threshold for existence of the unique bounded weak solution, given below. For divergence-free E arbitrary and 0<θ≤1 every bounded datum f does admit a bounded weak solution for all γ>0.
These settle the critical source question in the sense precisely qualified here: no universal existence/uniqueness/boundedness, and a complete all-exponent universal bounded-data phase diagram. We do not classify all possible unbounded distributional solutions for arbitrary f,E.

## 3. Transform and at most one for γ≥1
Define the increasing odd function
   Hθ(u)=∫_0^u (1+|z|)^−θ dz.
For u≥0 it equals ((1+u)^{1−θ}−1)/(1−θ) if θ≠1, and log(1+u) if θ=1. Its range is (−Bθ,Bθ) with Bθ=∞ for θ≤1 and Bθ=1/(θ−1) for θ>1. Put w=Hθ(u), Uθ=Hθ^-1, g(w)=|Uθ(w)|^γ on that range. For a bounded u∈H0¹, w∈H0¹∩L∞ and its essential range stays in a compact subinterval of the range of Hθ. The chain rule gives ∇w=(1+|u|)^−θ∇u; conversely any bounded w with range in such a compact subinterval has u=Uθ(w)∈H0¹∩L∞ by a Lipschitz extension of Uθ on this subinterval. Both zero traces are preserved. Thus the weak equations are exactly equivalent to
   −Δw = −div(g(w) E)+f, w∈H0¹, range as stated.                  (T)
No pointwise differentiability or positivity assumption is needed.

For γ≥1 the function g is locally Lipschitz on (−Bθ,Bθ), including at0. If w1,w2 arise from two bounded solutions, their ranges together lie in a compact interval where this Lipschitz bound holds. Set z=w1−w2. The difference equation has weak form
   ∫∇z·∇φ=∫ E(g(w1)−g(w2))·∇φ.
Take φ=T_ε(z)=max(−ε,min(z,ε)). Since ∇z=0 a.e. on {z=0}, Young or Cauchy–Schwarz and Lipschitz constant C give
   ∫|∇T_ε(z)|² ≤ C² ε² ∫_{0<|z|<ε} |E|².
The right ratio after division by ε² tends to0 by dominated convergence (even E∈L² suffices here). Poincaré and T_ε(z)/ε→sgn(z) in L² show z=0. This elementary bounded drift uniqueness is classical, and in particular it proves the homogeneous linear divergence-drift equation −Δz+div(Bz)=0 with bounded B has no nonzero H0¹ solution, without any sign condition on div B. It does not assert existence for γ≥1.

## 4. Universal existence below and on θ+γ=1: all bounded data
If θ+γ≤1, necessarily θ<1. On all R,
   g(w)=[(1+(1−θ)|w|)^{1/(1−θ)}−1]^γ
has at most linear growth: |g(w)|≤C(1+|w|), because γ/(1−θ)≤1 and g continuous. The point w=0 need not be locally Lipschitz; indeed γ<1 in this regime. We prove existence without requiring its derivative or smallness of E and f.

For m≥1 put g_m(w)=g(T_m(w)), continuous bounded for each m and uniformly at most linear in |w|. Solve
   −Δw_m=−div(E g_m(w_m))+f, w_m∈H0¹.
Existence for each m follows by Schauder: the map on L²(Ω) sending v to unique Dirichlet Poisson solution −Δw=−div(Eg_m(v))+f is continuous (bounded continuous nonlinearity, subsequence dominated convergence and energy estimate), compact by a uniform H0¹ bound for that fixed m (Rellich), and sends a sufficiently large L² closed ball to itself. This is the standard truncated problem argument. Moreover w_m∈W^{1,p}(Ω) for any finite p by the classical global Dirichlet W^{1,p} estimate for Poisson with divergence L^p vector source and bounded scalar source on a bounded C^{1,1} domain. In particular each w_m has a bounded continuous representative with zero trace. This elliptic regularity is classical, not new; no rough-domain W^{1,p} estimate is invoked.

We need an m-independent bound, especially at the exact linear-growth endpoint. Decompose
   g_m(w_m)=d_m(x) w_m + r_m(x),
where d_m=g_m(w_m)/w_m on {|w_m|≥1}, d_m=0 otherwise, and r_m=g_m(w_m) on {|w_m|<1}, zero otherwise. Then ∥d_m∥∞+∥r_m∥∞≤C independent of m. Suppose L_m=∥w_m∥∞→∞ along a subsequence. Normalize z_m=w_m/L_m. Its equation is
   −Δz_m = −div(E d_m z_m)−L_m^-1 div(E r_m)+L_m^-1 f.
All vector right coefficients uniformly bounded since ∥z_m∥∞=1. The same Poisson W^{1,p} bound with p>d gives uniform W^{1,p} norm. By compact embedding into C^0 of closure, after a subsequence z_m converges uniformly to z with ∥z∥∞=1 and zero trace, and weakly in W^{1,p}. Extract d_m weak-* in L∞ to a bounded d. Products E d_m z_m converge weakly in L² to E d z, because z_m→z uniformly and E bounded. Passing to the weak equation gives −Δz+div(E d z)=0. The homogeneous uniqueness just proved by Tε (with the bounded vector E d) gives z=0, contradiction. Hence ∥w_m∥∞≤C uniformly.

For any integer m larger than this bound, w_m solves the untruncated equation. Hθ is onto R here, so bounded w_m has bounded inverse u=Uθ(w_m)∈H0¹. This proves universal existence including θ+γ=1, without field smallness, divergence condition or positivity. The argument actually works for any continuous at-most-linear transformed convection g; that general background is prior, here applied to the original precise exponents.

## 5. Smooth inward radial obstruction, no nonradial regularity needed
Take Ω=B_R⊂R^d, E(x)=−κx and f(x)=A>0 constant. If bounded solution exists, transform to w as in §3. Let m(r) be spherical average over the sphere of radius r and j(r) the corresponding average of g(w). For H0¹ w the radial average is H0¹ radial with weak derivative equal to average radial derivative a.e.; this follows by spherical averaging smooth approximants in H0¹ (rotations preserve energy) and passage to limit. Likewise j bounded and measurable, and g(w)≥0. Testing (T) with smooth radial functions and using polar coordinates gives
   ∫_0^R [m'(r)+κr j(r)] φ'(r) r^{d−1} dr
         = A ∫_0^R φ(r) r^{d−1}dr .
Thus r^{d−1}(m'+κrj)=−Ar^d/d+C in distributions on (0,R). The flux integration constant C is zero. Indeed if C≠0 then m'(r)=Cr^{1−d}+O(r) near0, using bounded j, and this is incompatible with m radial H¹ for d≥2 (energy ∫_0^δ r^{1−d}dr diverges). Alternatively test across0 directly to exclude a point source. The zero boundary trace gives m(R)=0. We obtain a.e.
   m'(r)=−r[κ j(r)+A/d].
In particular m nonnegative and increasing inward. Use s=(R²−r²)/2∈[0,S], S=R²/2; write m(s) for the same mean. On intervals away from r=0 it is absolutely continuous, with
   dm/ds=κ j(s)+A/d, m(0)=0.                                  (R)
Its essential boundedness follows from bounded w, and the derivative is bounded because j bounded, so m extends absolutely continuously over the full closed s interval. This argument handles all sign-changing or nonradial possible solutions automatically; no maximum principle assumption about w is needed.

If θ=1, g(w)=(e^{|w|}−1)^γ. For every γ>0 there are c,C>0 with g(w)≥c e^{γ w}−C for all real w (for w≥log2 use e^w−1≥e^w/2, and absorb the compact/negative ranges into C). Jensen gives j(s)≥c e^{γ m(s)}−C. Set B=A/d−κ C>0 by choosing smooth constant A large. Equation (R) implies m'≥κ c e^{γm}+B. Therefore
   ∫_0^{m(S)} [κ c e^{γt}+B]^−1 dt ≥ S .
But the full integral from0 to∞ equals [log(1+B/(κc))]/(γ B), tending0 as B→∞. For sufficiently large A this contradicts S>0. This disproves universal bounded existence at critical θ=1 for every γ>0, including γ<1 with no local Lipschitz at0.

If 0<θ<1 but θ+γ>1, p=γ/(1−θ)>1. The explicit inverse formula gives g(w)≥c (w_+)^p−C on R for positive constants; this follows from its positive-side power growth and bounded compact adjustment. The function (w_+)^p is convex, and m≥0. Jensen now gives j≥c m^p−C. Choose A so B=A/d−κ C>0, yielding m'≥κ c m^p+B. Full separation integral
   ∫_0^∞ [κ c t^p+B]^−1 dt
      = (κc)^−1/p B^{1/p−1}∫_0^∞ (1+t^p)^−1 dt
is finite and tends0 as B→∞. Same contradiction. Thus negative data exist throughout that regime.

If θ>1, take E=0 and f=A constant positive on the ball. Bounded u would give w with |w|<Bθ and solve −Δw=A, w=0. Its unique H0¹ solution is w=A(R²−|x|²)/(2d); for A sufficiently large it exceeds Bθ on an open set, impossible. This last obstruction is classical. Combining these three cases with §4 proves the exact universal existence boundary for every θ,γ>0.

## 6. Exact radial threshold for γ≥1 and every θ>0
On B_R for the same E=−κx and A>0, define
   T_* = ∫_0^{Bθ} [κ g(t)+A/d]^−1 dt,
where the upper limit is ∞ if θ≤1. For γ≥1, g on its symmetric range is convex: Uθ(w) for w≥0 is increasing convex (because Hθ is increasing concave on u≥0), and composition with nondecreasing convex power γ≥1 plus even extension preserves convexity. Jensen gives j≥g(m). Thus by (R),
   ∫_0^{m(S)} [κ g(t)+A/d]^−1 dt ≥ S.
Since bounded u forces m(S) to be strictly below Bθ when finite, and finite when infinite, any bounded solution requires T_*>S (strict, because the integrand is positive on the remaining interval). Conversely if T_*>S, the strictly increasing scalar primitive J(y)=∫_0^y[κg(t)+A/d]^-1dt has inverse on [0,S]. Define radial
   w(x)=J^-1((R²−|x|²)/2),   u=Uθ(w).
The range stays compact inside Hθ's range, w and u are bounded C¹ (gradient vanishes at center and boundary trace zero). Their flux satisfies ∇w=−x[κg(w)+A/d], so ∇w−Eg(w)=−(A/d)x exactly and −div this =A. It is an exact weak solution, unique among all bounded solutions by §3. This proves precise threshold T_*>S for every γ≥1 and θ>0, including equality obstruction and not merely large-data nonexistence. It is closely related to the earlier Boccardo–Buccheri–Cirmi transformed radial ODE prior, here smooth data and original parameters. No uniqueness claim for non-Lipschitz γ<1 positive-source regime.

## 7. Uncountably many bounded solutions for 0<γ<1, every θ>0
Use the same smooth inward E=−κx, but A=f=0. Since Hθ'(0)=1, on the positive side g(w)~w^γ as w↓0. Therefore
   J_0(y)=∫_0^y [κg(t)]^-1 dt
is finite, continuous strictly increasing for every sufficiently small y>0 with y<Bθ. Fix such y_0 and choose a waiting time s_0∈[0,S) satisfying S−s_0<J_0(y_0). There is a full interval of such s_0 arbitrarily close to S. On s∈[0,S] set
   W_{s0}(s)=0 for s≤s_0,
   W_{s0}(s)=J_0^-1(s−s_0) for s>s_0.
It is C¹ at the join: the right derivative κg(W)→0 as W→0, and the left derivative is zero. Elsewhere W'=κg(W), including on the waiting interval because g(0)=0. Put w(x)=W_{s0}((R²−|x|²)/2) and u=Uθ(w). These are C¹ on the closed ball, bounded, zero on boundary and with compact transformed range. Strict waiting-time differences give distinct nonzero u, in addition to zero solution. Exact flux ∇w=−κx g(w)=Eg(w), so the weak equation with f=0 holds identically without any interface or center singularity. Hence uncountably many bounded weak solutions for each γ<1, arbitrary θ>0, on every ball with smooth inward E. Combined with §3 this establishes the sharp universal **at most one** criterion, not a universal well-posedness assertion.

## 8. Critical θ=γ=1: explicit smooth-data unbounded finite-energy solution
Let d≥7, take R>0, κ=2/R², E(x)=−κ x and A=f=κ d. Put
   u(x)=R²/|x|²−1, 0<|x|<R.
Then u≥0, unbounded at0, zero at boundary; since u~r^-2 and ∇u~r^-3, the H¹ integrals are finite exactly in dimensions d>6 for gradient, and cutoff approximation at0 plus boundary trace verifies u∈H0¹. More explicitly cutting off u in r<ε introduces gradient L² cost O(ε^{d−6})→0, and approximating smooth zero-trace away from0 is standard. Both fluxes in the original weak formulation lie in L² (∇u/(1+u)~1/r, E u~1/r). Pointwise away from0,
   ∇log(1+u)−Eu = −2x/|x|² +(2/R²)x(R²/|x|²−1)=−κ x.
Thus the difference flux is the smooth vector field −κx a.e. and its negative divergence is exactly A, with no hidden point mass. This proves full H0¹ weak solution with smooth data. In the preceding exact threshold formula for θ=γ=1, g(t)=e^t−1, A/d=κ, so T_*=∫_0∞ (κ e^t)^−1dt=1/κ=R²/2=S. Therefore **no bounded weak solution** exists for these same data. The example shows that weak finite-energy solutions at critical θ need not be bounded, not merely nonexistence of a bounded class. No claim about d≤6 unbounded solution existence or uniqueness among unbounded functions.

## 9. Divergence-free rescue at θ≤1
For any E∈L∞ with div E=0 distributionally, bounded f, and 0<θ≤1, g is continuous on all R. Solve transformed truncated equations with bounded g_m as in §4 (Schauder and classical elliptic estimate). Let v=(w_m−k)_+, k≥0. Convection testing cancels exactly:
  ∫ E g_m(w_m)·∇v = ∫ E·∇ G_{m,k}(w_m)=0,
where G_{m,k}(s)=∫_0^s g_m(t)1_{t>k}dt is Lipschitz and G_{m,k}(0)=0, so composed function belongs to H0¹. Density extends div-free pairing to this test. Similarly for the negative tail. Consequently ∫|∇v|²≤∥f∥∞∫v. For d≥3 Sobolev with q=2d/(d−2)>2 gives
  ∥v∥_q≤C∥f∥∞ |{w_m>k}|^{1−1/q}.
For h>k this implies
  |{w_m>h}| ≤ [C∥f∥∞/(h−k)]^q |{w_m>k}|^{q−1}.
The classical elementary Stampacchia level iteration yields uniform L∞ upper bound, since q−1>1 and initial set measure≤|Ω|. Explicitly choose h_j=K(1−2^-j), then the recursion on measures is y_{j+1}≤(C∥f∥∞2^{j+1}/K)^q y_j^{q−1}; choosing K sufficiently large in terms of |Ω|,q,∥f∥∞ forces y_j→0 by induction geometric. Negative tail same. Thus select m beyond uniform bound, solve untruncated w, invert Hθ. No sign/size restriction on f beyond boundedness and no assumption E tangential to boundary (test has zero trace). If γ≥1 also uniqueness from §3. This rescue is a classical cancellation mechanism, not a claim of first general div-free existence theorem.

## 10. Scope and review checklist
Review exact personal source #6 and 2016–25 related prior with even/non-even distinction. Check Hθ chain rules and finite range, bounded divergence-drift uniqueness via scaled truncation, Schauder plus uniform compactness at linear growth, radial mean weak derivation eliminating flux constant, Jensen lower bounds without radial/nonnegative assumptions, exact radial threshold for convex g, sublinear zero-flux waiting family, explicit finite-energy unbounded critical example, and divergence-free cancellation. The results are about scalar bounded weak solutions with bounded data on C1,1 domains; smooth counterexamples refute any unconditional bounded solution claim in a broader class but do not settle distributional existence for arbitrary rough data. No unsupported priority/accepted erratum; two independent audits needed.
