# Singular p-parabolic final-point regularity: exact integral criterion for monotone widened critical cusps

**Review status:** Independent internal mathematical audits passed; original frozen source SHA256 `25020e164cb4660c6964241dd26a67d3cfa0f3df5b661672a3ae88759cce6d8b`. No external review or settled priority.

Internally audited theorem, 26 December 2026. Source Björn–Björn–Gianazza (BBG), arXiv:1509.02279v2 https://arxiv.org/pdf/1509.02279v2, Theorem1.1(c) and following paragraph explicitly leave q=1/p undecided for 1<p<2, all n≥1. Source Definition3.2/ Theorem3.3 gives barrier-family equivalence for all p>1, and Theorem2.3 gives comparison up to any terminal time ignoring boundary at that time. Earlier Björn–Björn–Gianazza–Parviainen arXiv:1310.6845, §7 Eq7.1 discusses a single-barrier construction in a different geometry but states insufficient to get a family; their Proposition7.1 handles smaller power cusps. BBG Proposition1.2 is traditional barrier for IRREGULAR q<1/p, not critical cusp. We use their local weak supersolution and comparison results, not their failed family construction.

Important prior: Avelin–Parviainen, arXiv:2610.26466v1 https://arxiv.org/pdf/2610.26466v1, October 2026, establishes general intrinsic Wiener characterization for n≥2 and p>2n/(n+1), p≠2. Its Proposition8.4 explicitly proves critical power regularity for supercritical singular p. Their general criterion gives a route to the broader monotone width criterion in this same parameter range: on each dyadic time window the intrinsic radius relative to cusp width is proportional to q^{-(2−p)/p}/R(log 1/|t|); their two-sided comparison in Prop8.4 yields intrinsic increments of order R^{-p/(2−p)} when width varies comparably on that window, as under the hypotheses below. Accordingly make NO first-result claim in their covered regime; our all-p, all-n elementary construction furnishes an alternative and covers n=1 and n≥2 with p≤2n/(n+1), outside their stated scope. Their soda-can arXiv:2610.06497 studies opposite spatial geometry. Conventional exact-term/source searches did not locate this full constructive criterion all p; priority provisional.

## 1. Theorem

Let 1<p<2, n≥1, put k=p/(2−p), h=p/(p−1). For L≥L_0≥1 let R(L)>0 be C¹ and nondecreasing. Assume eventually
\[
 0\le b(L):=\frac{R'(L)}{R(L)}\le b_0<\frac1p.
\]
Consider \(\tau=-t,\ L=\log(1/\tau)\), and
\[
 \Theta_R=\{(x,t): -e^{-L_0}<t<0,\quad |x|<\tau^{1/p}R(L)\}.
\]
The origin is a regular boundary point for \(u_t-\Delta_pu=0\) in the upper/lower Perron sense if and only if
\[
 \int_{L_0}^\infty R(L)^{-k}\,dL=\infty. \tag{1}
\]
Localizing to a larger L_0 if needed is harmless by source Prop3.5 (locality). Notice cusp radius tends to zero exponentially, by R(L)≤R(L_0) exp(b_0(L−L_0)). The *sufficient* direction also holds without b_0 bound when R is positive nondecreasing C¹ and cusp radius tends to zero. Necessity stated only under the displayed upper logarithmic derivative bound, ensuring the spatial radius shrinks at a uniformly positive rate in log time.

Consequently for every real a, K>0, n≥1 and 1<p<2, domain \(|x|< K\tau^{1/p}(\log1/\tau)^a\) near zero is regular precisely when
\[
 a\le \frac{2-p}{p}.
\]
Equality included, all K. For a<0 the cusp is locally contained in the critical power cusp, and monotonicity/restriction applies. For a≥0 the criterion follows directly since b=a/L eventually lies below any fixed b_0<1/p. Further, at a=(2−p)/p, with radius multiplied by \((\log\log1/\tau)^d\), regular iff \(d\le(2-p)/p\), since the width is eventually increasing and integral is \(\int dL/[L(\log L)^{dk}]\). More general iterated logarithm thresholds follow directly by elementary integral comparison, not a claim for nonmonotone widths.

## 2. Sufficiency: explicit positive strong barrier family

Set \(z=|x|^h\tau^{-h/p}\), so on the domain \(0\le z<R(L)^h\). Choose constant \(\kappa_0>0\) so small that
\[
 \frac{h\kappa_0}{p}\le\frac n4(h\kappa_0)^{p-1}.
\]
Possible because p−1<1. Let \(\kappa(L)=\kappa_0 R(L)^{-h/(2-p)}\), and \(d(L)=R(L)^{-k}\). Then
\[
 \kappa(L)R(L)^h=\kappa_0 d(L),\qquad
 (h\kappa(L))^{p-1}=(h\kappa_0)^{p-1}d(L).
\]
Fix \(c=(n/4)(h\kappa_0)^{p-1}>0\). For all sufficiently large integers M so that \(M\ge 2\kappa_0 d(L_0)\) and M≥1, define
\[
 H_M(L)=\exp\left[-\frac{c}{M}\int_{L_0}^L d(u)\,du\right],\quad
 w_M=H_M(L)(M-\kappa(L)z).
\]
Then M/2 H_M≤w_M≤M H_M and H_M≤1. Under (1), H_M→0, uniformly in x for every fixed M. At fixed x, \(\tau \partial_t L=1,\ \tau\partial_t z=(h/p)z\), so
\[
 \tau(w_M)_t/H_M=
 -\frac cM d(L)(M-\kappa z) -\big(\kappa'+(h/p)\kappa\big)z
 \ge -c\,d(L)-(h/p)\kappa_0 d(L),
\]
using κ'≤0 and positivity. Spatially, \(w_M=M H_M-D|x|^h\) where D=H_M κ τ^{-h/p}. Since (h−1)(p−1)=1, the p-flux is exactly the continuous vector field \(- (hD)^{p-1}x\) including x=0. Thus
\[
 -\tau\Delta_p w_M/H_M
 = n(h\kappa_0)^{p-1}d(L)\,H_M^{p-2}
 \ge n(h\kappa_0)^{p-1}d(L).
\]
Together the residual is strictly positive by choice of κ_0,c. On every compact interior cylinder flux and time derivative are ordinary continuous functions and locally bounded; weak supersolution follows by integration by parts. Standard comparison for continuous weak supersolutions with continuous weak solutions, valid for all p>1 (arXiv1310.6845 Lemma2.7), implies p-superparabolicity using source definition. This avoids unjustified pointwise singular formula at ∇w=0 or use of any supercritical Harnack result.

Since radius→0, every compact portion of boundary a positive distance from tip has L bounded above (otherwise t→0 and x→0). On that part \(H_M\to1\) uniformly as M→infinity and w_M≥M H_M/2, so for each j the barrier boundary threshold j holds away from 1/j-tip neighborhood for some M. Continuity at the tip is uniform for each fixed M since H_M→0. These are all three source Definition3.2 conditions. Indeed a strong family too: define \(d_0(x,t)=\exp[-c\int_{L_0}^{L}d]\) and extend by zero at tip, positive elsewhere; H_M≥d_0 for M≥1 and w_M≥(M/2)d_0. Then (d),(e) also hold. Source Theorem3.3 yields regularity.

## 3. Necessity: exact exponent via singular boundary profile

Assume now I=integral in (1) is finite and b(L)≤b_0<1/p. Choose any m>h (real works); choose theta>0 so that
\[
 (\theta+1)(2-p)>1.
\]
For scalar \(s\in[0,1)\), set \(f(s)=(1-s^m)^{-\theta}-1\). Let \(F(y)=f(|y|)\) on unit ball. This profile starts at zero, increases to +infinity at boundary, and has gradient vanishing at center. It is smooth away from center, locally C¹ including center. The p-flux is locally C¹ including center, because \(f'(s)\sim\theta m s^{m-1}\), and \((m-1)(p-1)>1\). In particular for s>0,
\[
 \Delta_p F= (p-1)(f')^{p-2}f''+(n-1)(f')^{p-1}/s,
\]
which tends to zero at center; identity extends as ordinary divergence there. At s→1, f' is asymptotic to a positive constant times \((1-s)^{-\theta-1}\) and f'' to a positive constant times \((1-s)^{-\theta-2}\). Consequently
\[
 \Delta_p F=O((1-s)^{-(\theta+1)(p-1)-1}).
\]
The exponent \(e=(\theta+1)(p-1)+1\) is strictly LESS than θ+1 by the chosen inequality. Thus uniformly over b∈[0,b_0],
\[
 k b f(s)-(1/p-b)s f'(s)+\Delta_p F(s)
\]
is bounded above on [0,1): on compact interior s intervals all terms are bounded, at s=0 continuous extension exists, and at s→1 the negative term has a coefficient bounded away from zero times \((1-s)^{-\theta-1}\), strictly dominates the diffusion exponent e and the growth of f itself of order \((1-s)^{-\theta}\). Let C>0 be a constant larger than this uniform supremum and at least one. No dimension-dependent sign assumption for the diffusion coefficient is needed.

Choose L_1≥L_0 so far out that \(C\int_{L_1}^\infty R^{-k}<1/4\). Set
\[
 A(L)=\frac12+C\int_L^\infty R(u)^{-k}\,du,\qquad
 v(x,t)=A(L)-R(L)^{-k} f(s),\quad s=\frac{|x|}{\tau^{1/p}R(L)}.
\]
Then 1/2≤A≤3/4 and A'=-C R^{-k}. At fixed x, \(\tau\partial_t s=(1/p-b)s\), \((R^{-k})'=-kbR^{-k}\). The scaling identity \(k(p-1)+p=k\) yields
\[
 \tau(v_t-\Delta_p v)=R^{-k}
 \left[-C+k b f(s)-(1/p-b)s f'(s)+\Delta_p F(s)\right]\le0.
\]
This is exact, including center by continuity of the flux divergence and time derivative. Hence v is continuous weak subsolution locally, and p-subparabolic by the same comparison result, bounded above by 3/4.

On truncated cusp \(\Theta_{R,1}\) with \(-e^{-L_1}<t<0\), at each lateral point with t<0, v→−infinity since s→1 and R(L)>0 finite. At the initial base t_b=−e^{-L_1}, prescribe boundary data \(g(x,t_b)=\max(v(x,t_b),0)\) for |x| strictly smaller than base radius, extend by 0 at edge; this is continuous since v tends to −infinity. On all lateral boundary and at (0,0) set g=0. Boundary g is continuous, bounded; the base is separated in time from tip. The only approach to any noninitial boundary point with t=0 is the tip since radius→0.

For every upper Perron class function u with boundary data g, u is p-superparabolic, bounded below, and \(\liminf u\ge g\) at each boundary point. At ALL boundary points of time <0, \(\limsup v\le g\le\liminf u\ne-\infty\). Source BBG Theorem2.3 (parabolic comparison principle) explicitly compares a p-subparabolic bounded-above function and a p-superparabolic bounded-below function on a bounded open set whenever these inequalities hold at boundary times strictly before the chosen terminal T; conclusion holds at all interior times <T. Apply with T=0. There is NO requirement at the final point. Therefore v≤u on the entire truncated cusp, regardless of tip value of v. Taking inf over upper class u gives upper Perron \(\overline H g\ge v\). Along x=0, v(0,t)=A(L)→1/2 whereas g(0,0)=0. This contradicts regularity in the exact source Definition3.1. By locality the original domain is irregular. This avoids the invalid argument of putting v into the lower Perron class despite its tip mismatch; we compare directly with every upper class using the after-time-excluded theorem.

Thus (1) is necessary and sufficient under the specified width hypotheses. In particular the exact logarithmic threshold follows, including all singular p and dimensions where the modern Wiener characterization does not apply.

## 4. Scope

No use of resolutivity or arbitrary weak-solution regularity, no claim p=2 or p>2, no claim on nonmonotone/faster-changing widths. The regular half generalizes to any monotone width with vanishing physical radius; the necessary half uses a strict uniform margin in log derivative. Original power classification combines critical case R constant here with source Theorem1.1(c) for q≠1/p, all p,n. The earlier critical-only note is a special case. Avelin–Parviainen prior covers their supercritical range and their general theorem offers the same integral comparison there; the novelty candidate is explicit family/subsolution with no supercritical assumption and broad exact criterion in remaining range. No external review, priority verification or public edits.
