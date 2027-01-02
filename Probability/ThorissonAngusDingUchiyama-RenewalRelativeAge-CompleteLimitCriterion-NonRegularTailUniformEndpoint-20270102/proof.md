# Renewal relative age: an exact limit-existence criterion and the general relative-stability endpoint

2 January 2027. Independently cold-reconstructed by multiple research lanes. All probabilities refer to ordinary renewals from a fixed or independent finite delay, not stationary infinite-mean renewal measures.

## 1. Statement and actual source scope

Let X_1,X_2,... be iid strictly positive finite-valued random variables, X with common distribution F, survival f(x)=P(X>x), and infinite mean. Set S_0=0, S_j=sum_{i=1}^j X_i. At real t≥0 set N(t)=max{j:S_j≤t}, A_t=t−S_N(t), B_t=S_{N(t)+1}−t, D_t=A_t+B_t=X_{N(t)+1}, and V_t=A_t/D_t. Thus V_t∈[0,1) even at renewals. Write m(x)=∫_0^x f(y)dy and ψ(s)=1−E exp(−sX), s>0.

**Theorem 1.** The following are equivalent:
(i) V_t has a weak limit as t→∞.
(ii) ψ is regularly varying at zero, with some exponent α∈[0,1].
(iii) Exactly one of the following happens:
- for α∈[0,1), f is regularly varying at infinity with exponent −α;
- for α=1, m is slowly varying at infinity.

In every case the unique limit has cdf u^α for 0<u<1; α=0 means the unit point mass at 0. In particular the uniform limit occurs **if and only if** m is slowly varying. These statements hold for arithmetic and nonarithmetic F and arbitrary independent a.s. finite nonnegative initial delay (define V=0 arbitrarily before the first renewal).

**Theorem 2.** In the α=1 infinite-mean case,
(V_t, m(A_t)/m(t), m(B_t)/m(t), m(D_t)/m(t)) converges jointly in law to (U,W,W,W), where U,W are independent Uniform[0,1]. Neither absolute continuity nor regular variation of f itself is required.

Historic source [T], Problem 1.1, asks whether the relative age still tends to the uniform law when recurrence is null and nonlattice; its preceding Theorem 1.1 is the finite-mean nonlattice result. The original proposal of uniformity for all null recurrent renewals is **already known false**, and not claimed as a new disproof. In particular, [AD], concluding remarks and abstract, give the law U^{1/α} precisely when f has regular variation of order −α for 0≤α≤1, including α=0, both lattice and nonlattice. Our extension concerns the necessary condition for any weak limit, the complete if-and-only-if classification, the broader α=1 endpoint allowing irregular f, the joint independent uniform scale at that endpoint, and the resulting full nonexistence of a nondegenerate proper scalar normalization in the uniform-relative-age class (Problem 1.2). [U], Corollary 2 and immediately following arithmetic clause, supplies the key local renewal theorem in the relatively stable case. We prove its precise convolution consequence, not a novel strong renewal theorem. Classical Karamata Tauberian theory and the monotone density theorem are also imported.

## 2. Exact Laplace transform and necessity

Let R(ds)=sum_{j≥0}P(S_j∈ds) denote the renewal measure, including δ_0. It is locally finite: for h,s>0 the exponential moment bound sum_j P(S_j≤h)≤e^{sh}/ψ(s). Its Laplace transform is 1/ψ(s) by the geometric series.

For 0<u≤1 let H_t(u)=P(V_t<u). Partition on the last renewal j. Conditional on S_j=z≤t the next increment is independent of S_j, and V_t<u together with j=N(t) is exactly X_{j+1}>(t−z)/u. This also holds at t=z, because X>0 and the event V_t=0<u. Thus

H_t(u)=∫_{[0,t]}f((t−z)/u)R(dz).                           (1)

At u=1, H_t(1)=1 exactly. The strict cdf convention, and the atom at zero of the renewal measure, avoid endpoint errors for discrete laws. Tonelli and the tail Laplace identity yield

s∫_0^∞e^{−st}H_t(u)dt
= [s∫_0^∞e^{−sx}f(x/u)dx]/ψ(s)
= ψ(su)/ψ(s).                                                (2)

Here ∫ e^{−sx}f(x)dx=ψ(s)/s, by Tonelli on the positive random variable X.

For a finite independent delay T, when t≥T use the shifted ordinary renewal process; otherwise we set V=0 (any bounded convention would be harmless). Its transform in (2) becomes (1−E e^{−sT})+E e^{−sT} ψ(su)/ψ(s), so convergence of the transform is equivalent to that in (2) because E e^{−sT}→1. This proves necessity for the delayed process directly rather than assuming that deterministic-delay convergence can be inverted.

Suppose V_t converges weakly to a probability measure Q on [0,1]. At each continuity point u∈(0,1) of Q, H_t(u)→Q([0,u)). In (2) the change t=w/s and dominated convergence show that ψ(su)/ψ(s) tends to this same value. Since ψ is increasing, concave, and ψ(0)=0,
u≤ψ(su)/ψ(s)≤1 for 0<u<1.                               (3)
Thus the known limits are strictly positive.

Let C be the set of continuity points, whose complement in (0,1) is countable. For any a>0, select v>0 with v<1 and av<1 such that both v and av are in C (exclude two countable sets of choices). Apply the known ratios at s with v and av:
ψ(sav)/ψ(sv)=[ψ(sav)/ψ(s)]/[ψ(sv)/ψ(s)]
→Q([0,av))/Q([0,v)).
As sv ranges over all positive numbers tending to zero, the full ratio limit g(a)=lim_{r↓0}ψ(ar)/ψ(r) exists and is finite positive. It is nondecreasing in a and multiplicative, since the ratio at ab factorizes into that at a with argument bs and at b with argument s. A positive monotone multiplicative function on (0,∞) is a power g(a)=a^α: for instance log g(e^y) is a monotone additive function, hence linear by rational approximation. Inequality (3) forces 0≤α≤1. This is exactly regular variation at zero. At all cdf continuity points in (0,1) the limit agrees with u^α. Density of these points and right-continuity determine Q, including its endpoints: for α=0 it is δ_0; otherwise its cdf is continuous on [0,1], zero at zero and one at one. No other weak limit, in particular no δ_1, is possible.

This argument does not infer pointwise weak convergence solely from Abel averaging; it uses pointwise convergence only for necessity.

## 3. Translation to tails, ordinary and arithmetic sufficiency

Integration by parts as above gives ∫_0^∞e^{−sx} dm(x)=ψ(s)/s. The Karamata Tauberian theorem for nondecreasing m implies that ψ RV at zero of index α iff m RV at infinity of index 1−α (including exponent zero). More explicitly if ψ(s)∼s^α L(1/s), then m(t)∼t^{1−α}L(t)/Γ(2−α). Conversely that power asymptotic for m gives the same ψ relation. For α<1, m is an integral of nonincreasing f; the monotone density theorem gives f(t)∼(1−α)m(t)/t, so f RV with index −α. Conversely the ordinary Karamata integration theorem yields the relation for m from f RV −α, α<1. If α=1 the remaining condition is exactly slow variation of m. In particular, slow variation of f is not imposed in the α=1 case. Since mean is infinite, m→∞.

For α<1 use the exact classical [AD] theorem (all positive iid, no arithmetic restriction) for the deterministic-time weak limit. Alternatively (1), the ordinary infinite-mean Blackwell theorem, and the uniform convergence definition of f RV show this immediately: for all large x, f(x/u)/f(x) is uniformly close to u^α. The part x≤K in (1) is ≤R([t−K,t]), which goes to 0 in the infinite mean case for nonarithmetic F by the classical infinite-mean Blackwell theorem; in the arithmetic case the finite number of lattice point masses goes to zero by its arithmetic counterpart. Since the u=1 convolution is exactly 1, the claimed limit follows. This alternative also covers α=1 when f itself is RV.

For the full α=1 endpoint, we use [U] as follows. Its exact Corollary 2 (Eq. (10)) states that for a nonnegative X with m slowly varying, in the nonarithmetic case
m(z) R([z,z+h))→h for fixed h>0, z→∞.                     (4)
Its immediately following paragraph states the arithmetic analogue for h equal to a span multiple, with proof in the author's cited Appendix (B). We use only h=1 in the nonarithmetic case, and h equal to the arithmetic span in the arithmetic case. Since X≥0 and m→∞, the published relatively stable hypotheses are exactly met; no assumption that xf(x) varies slowly is needed. Equation (4) holds along the whole real axis as z→∞, not merely along a density-one set.

Fix ε∈(0,1/2) and 0<u≤1. For arbitrary b=b(t) with b→∞ and b≤εt, write
I_t(u,b)=∫_{[t−b,t]} f((t−z)/u)R(dz).
We establish the uniform additive approximation
I_t(u,b)=u m(b/u)/m(t)+o(1)                                (5)
for any such b. In fact for fixed h as in (4), partition the age x=t−z into consecutive half-open intervals of length h, including the two possible incomplete intervals, and use monotonicity of f(x/u). In the whole region z≥(1−ε)t−h, slow variation uniformly gives m(z)/m(t)→1 (the uniform convergence theorem on a compact set of z/t∈(0,∞)). The SRT (4) then gives full-bin mass h(1+o(1))/m(t) uniformly, regardless of t's position in its lattice cell (each half-open interval of length the span contains exactly one lattice point). A partially included endpoint interval or an atom at a bin endpoint contributes at most O(h/m(t)), because it is dominated by a full interval of length 2h. The upper/lower Riemann sums differ from ∫_0^b f(x/u)dx by at most 3h f(0), by monotonicity. For either choice of endpoints the full-bin multiplicative error is o(1) times this integral divided by m(t), which is bounded: m(b/u)≤m(t/u), with m(t/u)/m(t)→1 for fixed u. Consequently the additive remainder tends to zero independently of such b. Finally the integral equals u m(b/u), proving (5).

With b=εt, slow variation gives I_t(1,εt)→1. Since H_t(1)=1 and f((t−z)/u)≤f(t−z), the omitted region from (1) for any fixed u≤1 is bounded above by 1−I_t(1,εt)=o(1). On the included region, (5) and slow variation give I_t(u,εt)→u. Therefore H_t(u)→u for 0<u<1, with no arithmetic or tail smoothness assumption. This supplies the pointwise sufficiency not furnished by the transform.

For an arbitrary finite independent initial delay T, conditional on T=d finite, V_t has the shifted ordinary law for t≥d. The ordinary law's weak convergence and bounded convergence give the same weak limit. The theorem is proved in both directions.

## 4. Joint independent cumulative-tail scale at the uniform endpoint

Still assume m→∞ is slowly varying. It is continuous and strictly increasing because X has unbounded support (infinite mean precludes bounded support), f(x)>0 for every finite x, and m(0)=0. Fix v∈(0,1). There is a unique b_t(v) with m(b_t(v))=v m(t). It tends to infinity. Also b_t(v)/t→0: for each fixed ε>0, m(εt)/m(t)→1>v, hence b_t(v)<εt eventually. So (5) applies, and slow variation implies m(b_t(v)/u)/m(b_t(v))→1. Equation (1), with restricted last renewal region, is precisely
P(V_t<u, m(A_t)/m(t)≤v)=I_t(u,b_t(v))→uv.
This includes the possible atom at A_t=b_t(v) as already controlled in (5). Since u,v∈(0,1) and both variables lie in [0,1], the joint cdf determines convergence to independent uniforms U,W. This also implies A_t→∞ in probability (for fixed K, m(K)/m(t)→0 and use any small fixed v bound).

On the event δ≤V_t≤1−δ for fixed δ∈(0,1/2), the ratios D_t/A_t=1/V_t and B_t/A_t=(1−V_t)/V_t lie in a compact subset of (0,∞). By uniform slow variation, as A_t→∞ these imply
m(D_t)/m(A_t)→1 and m(B_t)/m(A_t)→1
in probability on that event. Multiply by the bounded m(A_t)/m(t)≤1. The excluded event has limiting probability 2δ by the just-proved uniform limit, so taking δ↓0 gives the two differences from m(A_t)/m(t) tending to zero in probability. Slutsky's theorem proves the stated quadruple limit. For a finite initial independent delay d, the scaling denominator is m(t)/m(t−d)→1 by slow variation uniformly near factor one, and the same conditional weak limit and bounded test function convergence prove the delayed version. Thus the relative fraction is asymptotically independent of the common cumulative-tail scale of age, residual and cycle length.

## 5. Thorisson Problem 1.2: impossibility of any proper scalar normalization at the uniform endpoint

The actual author preprint [T], p.2, Problem 1.2 asks for a nondecreasing normalizing function φ yielding a proper nondegenerate weak limit of D_t/φ(t), in particular φ(t)=m(t). Problem 1.3 asks for independence between that normalized limit and the uniform relative age if both preceding questions have affirmative answers. The α=1 case of Theorem 2 implies a much stronger negative conclusion to Problem 1.2:

**Theorem 3.** For every infinite-mean renewal law with uniform limiting relative age, and for *every* deterministic positive function φ (not necessarily monotone), the probability
P(a≤D_t/φ(t)≤b)→0 for all 0<a<b<∞.                       (6)
Thus no proper nondegenerate finite weak limit of D_t/φ(t) is possible. If m(φ(t))/m(t)→r∈[0,∞], the extended-real weak limit is exactly (min(r,1))δ_0+(1−min(r,1))δ_∞, where ∞ is allowed as a point of the compactified half-line [0,∞]. Conversely, existence of an extended-real limit is equivalent to convergence of min(1,m(φ(t))/m(t)). In particular D_t/m(t)→∞ in probability. The independent nonlinear pair in Theorem 2 replaces the unavailable linear joint limit hypothesized in Problem 1.3.

Proof. By Theorem 1, uniform relative age in the infinite-mean class implies slow variation of the unbounded m. Let Z_t=m(D_t)/m(t)→W uniformly distributed in law by Theorem 2. For any sequences t_i→∞ along which φ(t_i) is bounded, D_t→∞ in probability (since Z_t has a continuous uniform limit and m(t)→∞), so for each fixed x>0, P(D_t/φ(t)≤x)→0 and m(φ(t))/m(t)→0. For sequences where φ(t_i)→∞ and r_i=m(φ(t_i))/m(t) tends to r∈[0,∞], slow variation gives
m(xφ(t_i))/m(t_i) = (1+o(1))r_i
for each fixed x>0, including the interpretation when r=∞. Strict monotonicity of m makes
P(D_t/φ(t)≤x)=P(Z_t≤m(xφ(t))/m(t)).
Weak convergence to the continuous Uniform cdf permits moving finite thresholds by monotone sandwich, and threshold tending to ∞ by tightness. Therefore along the sequence the right side tends to min(r,1), independent of x. For an arbitrary sequence t_i, choose further subsequences with φ bounded or tending to ∞ and r_i converging in [0,∞]; this proves the global approximation, for each fixed x>0,
P(D_t/φ(t)≤x)−min(1,m(φ(t))/m(t))→0.                     (7)
Applying (7) at b and at any fixed a'∈(0,a) proves (6). The compactified distribution statement follows from its cdf at all finite x>0, which are continuity points of the asserted {0,∞} mixture. Conversely any compactified weak limit must be supported on {0,∞} by (6), and evaluating its cdf at x=1 in (7) forces convergence of the specified capped ratio. A proper distribution with no mass in (0,∞) must equal δ_0; this rules out any nondegenerate proper normalization.

For the specific choice φ(t)=m(t), note that m(y)/y→0 because it is the average of f over [0,y] and f(y)→0. Since m(t)→∞, we have m(m(t))/m(t)→0. Thus (7) gives divergence of D_t/m(t) to ∞, as claimed.

This proves the negative answer to Problem 1.2 in precisely the entire class where Problem 1.1's uniformity has an affirmative answer. In particular it proves the general wording of Problem 1.2 false (the continuous nonlattice examples below are available). It does not rule out a proper scalar normalization in other regimes, e.g. the classical Dynkin–Lamperti case 0<α<1 at scale t, and does not assert first priority for isolated negative examples. The source's Problem 1.3 conditional positive premises cannot be simultaneous in the infinite-mean setting; its natural replacement is the joint independence of Theorem 2. The finite-mean stationary-size-bias regime is separate.

### 5.1. Complete scalar-scale comparison in the other regular-variation regimes

We record the corresponding endpoint α=0 obstruction and the classical interior comparison, without claiming an unrestricted scalar-scale classification for F with no limiting relative age.

If f is slowly varying (α=0), Karamata's theorem for R gives
f(t)R([0,t])→1.                                             (8)
Indeed ∫e^{−st}R(dt)=1/ψ(s)∼1/f(1/s) by §3, and the power-zero Laplace–Stieltjes Tauberian theorem applies to nondecreasing R([0,t]). The last-renewal partition now gives the exact identity
P(D_t>d)=f(d)R([0,t]),   d≥t,                              (9)
because in that range X>d already implies X>t−z for every z≤t. In particular D_t/t→∞ in probability: for d=xt with any x≥1, (8),(9) and slow variation give probability tending to one.

One obtains a nonlinear normalized law f(D_t)/f(t)⇒Uniform[0,1] without continuity of f. To verify this, for v∈(0,1) let b_t=inf{x≥t:f(x)≤v f(t)}. The monotone right-continuous f tends to zero, so this inverse is finite, tends to infinity, and obeys f(b_t)≤v f(t)≤f(b_t−). Slow variation implies f(x−)/f(x)→1: for any fixed c∈(0,1), f(x−)≤f(cx), hence sandwich the ratio between one and f(cx)/f(x)→1. Thus f(b_t)/f(t)→v and f(b_t−)/f(t)→v. Moreover b_t/t→∞, since for any fixed C≥1 the tail at Ct asymptotically equals f(t)>v f(t), so b_t>Ct eventually. The event f(D_t)≤v f(t) is exactly D_t≥b_t. For large t, b_t>t; the analogue of (9) with ≥ uses the left tail f(b_t−), since X≥b_t>t−z. Therefore
P(f(D_t)/f(t)≤v)=f(b_t−)R([0,t])→v.
The strict and nonstrict versions differ by at most the relative jump, which tends to zero. This proves the claimed nonlinear law (and V_t→0 in probability from Theorem 1).

For arbitrary deterministic φ>0, we claim at every fixed x>0 that
P(D_t/φ(t)≤x)−[1−min(1,f(φ(t))/f(t))]→0.                (10)
On subsequences where φ is bounded, D_t/t→∞ and f(φ) stays bounded below by a positive constant, giving both terms tending to zero. On subsequences where φ→∞, take further subsequences with ratio f(φ)/f(t)→r in [0,∞]; by slow variation f(xφ)/f(t)→r in the extended sense. If xφ≥t, the exact identity (9) gives the claimed limit, necessarily r≤1 in this case. If xφ<t, the probability is at most P(D_t≤t)→0, and necessarily r≥1 because f(xφ)≥f(t). These two alternatives along further subsequences prove (10). As in §5, every sequence of φ-values has further bounded or diverging subsequences. Consequently all proper nondegenerate scalar scaling limits are also impossible at α=0, and convergence of the capped tail ratio min(1,f(φ)/f(t)) is equivalent to an extended-real limit, a {0,∞} mixture with mass at ∞ equal to that capped limit. For φ=m(t)≤t, divergence to ∞ also follows directly from D_t/t→∞.

For finite independent delay, all α=0 nonlinear and D_t/t statements extend by conditioning as in §3: f(t−d)/f(t)→1 at every fixed d; the normalized f(D_t)/f(t) limit therefore persists. For (10), on the subsequence xφ≥t, conditional on delay d≤t, (9) instead uses R([0,t−d]), and f(xφ)/f(t) is bounded by one. Since R(t−d)/R(t)→1 for every fixed d by (8) and slow variation, the dominated convergence theorem applies with R(t−d)/R(t)≤1; the delay-after-t event vanishes. On the other subsequence xφ<t the D_t/t divergence suffices. Thus the scalar obstruction includes the full delayed model.

For 0<α<1, the classical joint Dynkin–Lamperti theorem gives (A_t/t,D_t/t)⇒(A,D), with density
(α sin(πα)/π)(1−a)^{α−1} y^{−α−1} 1{0<a<1, y>a} da dy.    (11)
Here the index α is the tail index, not the complementary age-index convention used by some sources. For example [B], Theorem 1.13, prints this joint density for age and residual in the subordinator version; the standard renewal version is [R] Theorem 8.6.3. The same formula follows immediately from the renewal measure scaling f(t)R(t dz)⇒(sinπα/π) z^{α−1}dz on compact subsets of z>0, the scaled mark measure F(t dy)/f(t)⇒α y^{-α−1}dy on compact subsets of y>0, and the last-renewal partition with z=1−a and y>a. To justify this via locally supported continuous tests, boundaries z=0,1 and y=a have zero mass for the displayed limiting density; integrating that density over 0<a<1, y>a gives (sinπα/π)∫_0^1(1−a)^{α−1}a^{-α}da=1 by the beta integral. Thus the vague convergence on the interior has full mass, giving weak convergence of the probability laws. This is included only as a classical comparison. Independent finite delay is harmless by conditioning and normalization t−d∼t.

The marginal density of D obtained by integrating (11) is
(sinπα/π)y^{−α−1}[1−(1−y)_+^α], y>0.
It is strictly positive on (0,∞) with full mass and no atoms. Any deterministic positive φ gives a proper nondegenerate limit for D_t/φ(t) iff φ(t)/t→c∈(0,∞), in which case the limit is D/c. Indeed along further subsequences with scale ratio tending to 0 or ∞, the weak limit of the positive D_t/t law forces divergence to ∞ or collapse to zero; along subsequences with distinct finite positive c, the resulting distinct scaled distributions are different by strict monotonicity of the cdf. If a proper nondegenerate full limit exists, these exhaust all possible subsequential scale ratios and force a unique positive finite c; conversely Slutsky proves sufficiency.

In the classical interior regime V_t⇒A/D, with cdf u^α; this variable is not independent of D. For any 0<u<1, the events V>u and D>1/u cannot occur jointly, since A≤1, whereas each has positive probability by Theorem 1 and the density of D. Thus only the nonlinear endpoint description §4 gives the analogue of the uniform independent pair within infinite-mean laws whose relative age converges.

These scalar-scale comparisons address all the regimes of Theorem 1. They do not claim to classify a normalization of total life alone when relative-age convergence is absent.

## 6. Explicit non-regular tail and nonconvergent example

For 0<a<1/√2 take survival f(x)=1 for 0≤x<1 and f(x)=(1+a sin(log x))/x for x≥1. This is a genuine continuous survival function: it agrees at x=1, positive, tends to zero, and for x>1 its derivative is [−1+a cos(log x)−a sin(log x)]/x²<0. Its truncated mean is
m(t)=1+log t+a(1−cos(log t)), t≥1,
so m∼log t→∞ and is slowly varying. Yet f is not regularly varying. For λ=e^π and sequences t=e^{2πj+π/2} and t=e^{2πj+3π/2}, its ratio f(λt)/f(t) takes two distinct values e^{-π}(1∓a)/(1±a). The uniform weak limit and joint independent scale nevertheless hold. In this example m(A_t)/m(t) differs from log(1+A_t)/log t by o(1) uniformly for A_t≤t, so two independent uniforms describe relative position and logarithmic age; the analogous normalized log lengths follow from tightness and the ratio bounds of §4.

For a genuinely absent weak limit, replace the above tail by f(x)=x^{-β}(1+a sin(log x)) for x≥1, where 0<β<1 and 0<a<β/√(1+β²), and f=1 on [0,1). The derivative test again makes it a genuine survival, and the same two ratios show it is not regularly varying. Furthermore m(t) is bounded above and below by multiples of t^{1−β} for large t. It cannot be slowly varying (a positive slow function is o(t^c) for every c>0, a standard consequence of the uniform convergence theorem or Potter's bounds). Thus the two disjoint alternatives of Theorem 1 fail. Relative age has no full weak limit. This is not merely a counterexample to the uniform law.

## 7. Finite mean comparison (zero delay, ancillary)

For E X=µ<∞ and nonarithmetic F, the classical key renewal theorem on the directly Riemann integrable decreasing kernel f(x/u), applied to (1), gives H_t(u)→(1/µ)∫_0^∞f(x/u)dx=u. For arithmetic F of maximal span d, at t=nd we have P(V_t=0)=R{nd}→d/µ by the finite-mean arithmetic renewal theorem. Necessity §2 still applies, and ψ(s)/s→µ, hence any full weak limit would have to be Uniform[0,1]. Its mass at 0 is zero, contradicting the preceding positive mass by the closed-set Portmanteau inequality. Thus no full real-time weak limit for zero-delay arithmetic finite-mean renewals, even though Abel averaging is uniform. This shows why the pointwise bridge cannot be omitted. A nonzero random lattice phase can change this finite-mean conclusion; no broader finite-mean delay classification is asserted.

## 8. References and scope receipt

[T] Hermann Thorisson, *Some Open Probability Problems* (author preprint, title of published paper differs), §1, Theorem 1.1 and Problem 1.1, exact primary https://cms.dm.uba.ar/depto/public/Some%20Open%20Problems-preprint.pdf ; published *Open problems in renewal, coupling and Palm theory* (2011), DOI 10.1007/s11134-011-9241-2. The preprint defines strictly positive recurrence times, arbitrary finite independent delay, the age/total life ratio and nonlattice assumption. Actual p.2 Problems 1.2–1.3 ask respectively for a deterministic scalar normalization of total life, particularly m(t), and the associated independent joint limit.

[AD] John Angus and Yujia Ding, *On the ratio of current age to total life for null recurrent renewal processes*, Statistics & Probability Letters 162 (July 2020), 108745, DOI 10.1016/j.spl.2020.108745, https://www.sciencedirect.com/science/article/abs/pii/S0167715220300481 . Actual publisher abstract, introduction and concluding remarks explicitly give exactly the regularly varying survival case α∈[0,1] and both lattice types. We do not attribute their theorem to ourselves and claim no first negative resolution of the historic uniformity question.

[U] Kohei Uchiyama, *A renewal theorem for relatively stable variables*, Bulletin of the London Mathematical Society (2020), DOI 10.1112/blms.12393, https://arxiv.org/pdf/1911.10889 , exact printed Corollary 2, Eq. (10), p.4, and the paragraph below on arithmetic spans. The primary abstract explicitly says that the m-slow hypothesis is weaker than the previous xf(x)-slow requirement. This is a substantive imported theorem, not a Tauberian averaging shortcut.

[B] Jean Bertoin, *Subordinators: examples and applications*, St-Flour lecture notes, Theorem 1.13, https://www.maphysto.dk/oldpages/events/LevyBranch2000/notes/bertoin.pdf . Classical stable age/residual density (the complementary index convention is converted in (11)).

[R] N. H. Bingham, C. M. Goldie and J. L. Teugels, *Regular Variation*, Cambridge University Press (1987), §1.7 and §8.6, standard Karamata Laplace–Stieltjes theorem, monotone density theorem and renewal theory. Classical finite/infinite-mean Blackwell and arithmetic renewal theorems also used in the ancillary discussion.

Adjacent actual recent result: Peter Kevei, *The Dynkin--Lamperti problem*, arXiv:2611.37249v1 (27 November 2026), https://arxiv.org/abs/2611.37249 , proves a converse to the product limit f(t)R([0,t])→sin(πα)/(πα) for 0<α<1. This is a distinct criterion; our converse concerns the relative-age distribution and includes both boundary indices. No first converse claim about the renewal product is made.

Current prior screening: exact live searches by Thorisson/Angus/Ding/Uchiyama, relative-age/ratio age to total life, converse/necessary regular variation, truncated-mean slowly varying, and joint normalized age returned the cited works and a 2024 RWTH thesis §4.6 that explicitly repeats the sufficient regularly varying tail case and discusses random-time transfer. We found no exact complete criterion or broader endpoint joint result in these targeted results. Fresh WRS 14,045 and AIRR 5,383 raw title/abstract scans for Thorisson/relative-age/renewal total-life found no matching theorem. Current complete own Probability subtree at ced033d73719c65c5c58f34a0aa0e31f78146653 found only the unrelated Thorisson setwise stationarity work. These are limited screening receipts, not a claim of exhaustive priority. Two independent reviews reconstructed the integrated full theorem, including endpoint scale and joint-law arguments, and the director independently reconstructed the core theorem. No gap was found; this is not external peer review.