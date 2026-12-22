# Sharp variable-unit-column threshold and exact nonreal-root asymptotics
Independent cold audit and strengthening of Dreamer note 2026-12-22 17:18 UTC.  or contact.

## Theorems
Let m≥2 and let c=(c_1,...,c_{m+1}) be positive integral column margins with at least one nonunit entry. Let s be their number of unit entries, so 0≤s≤m, and set row margins (1,1,sum c−2). The full-support transportation polytope is 2m-dimensional with Ehrhart numerator H_{m,s}(z)=B_m(z)−sz, B_m(z)=sum_{j=0}^m binom(m,j)^2 z^j. All following analytic conclusions hold for real s∈[0,m] as well.

Define τ_m as the minimum over bounded negative lobes I of F_m(y)=B_m(−y) of max_{y∈I}(−F_m(y)/y). Then H_{m,s} is real-rooted exactly when s≤τ_m, including equality and counting multiplicities. The number N_m(s) of nonreal zeros counted with multiplicity equals twice the number of bounded negative lobes having maximum <s. The greatest permitted integer s is min(m,floor τ_m).

Put C=e^(5/4)(4/5)^(5/4)/sqrt(pi)=1.4898949556859653... . The sharp threshold has quantitative asymptotic
τ_m=C m^(3/4)(1+O(1/m)).
Thus before integer rounding the residual is O(m^−1/4). This improves Dreamer's o(1) relative error. Constants in O are absolute.

Further, set g(t)=e^t/(sqrt(pi)t^(5/4)), t>0.
(i) If s_m/m^(3/4)→a<C, eventual real-rootedness. If a=C, N_m(s_m)=o(sqrt m). If C<a<∞ and t_-<5/4<t_+ are the two roots g(t)=a, then
N_m(s_m)/sqrt m → (2/pi)(sqrt(t_+)−sqrt(t_-)).
(ii) If b_m=log(s_m/m^(3/4))→∞ (necessarily b_m≤(1/4)log m under s_m≤m), then
N_m(s_m) ∼ (2/pi) sqrt(m b_m).
In particular for original Stone/Davis family s=m, N_m(m)∼ sqrt(m log m)/pi. For s_m∼c m^α, 3/4<α≤1 (within s≤m), the constant is 2 sqrt(α−3/4)/pi times sqrt(m log m). This upgrades Davis's established Ω(sqrt(m log m)) lower bound to exact asymptotic and gives the full transition regime.

## Direct polytope identification (known coefficient formula)
Choose two weak compositions of integer dilation k into m+1 entries. Full-support dimension 2m follows since the positive table with entries r_i c_j/sum c exists and third row is determined. Nonunit columns impose no restriction; a unit column fails if its two entries exceed k. Two failures impossible because combined total 2k. For any specified failed column, the 2m other entries are arbitrary nonnegative integers summing ≤k−1, so count binom(k+2m−1,2m) (zero for k=0). Thus L(k)=binom(k+m,m)^2−s binom(k+2m−1,2m). The classical Euler hypergeometric transformation, or the sorted two-list BA-descent count in Davis's proof, yields sum binom(k+m,m)^2 z^k=B_m(z)/(1−z)^(2m+1); the second series is z/(1−z)^(2m+1).

## Exact real-root counting
Rodrigues gives F_m(y)=(1+y)^m P_m((1−y)/(1+y)), where Legendre polynomial P_m has m simple roots in (−1,1). Hence F_m has m simple positive roots r_1<...<r_m, alternating signs, starting positive. All H coefficients positive for 0≤s≤m,m≥2 so no nonnegative roots. For s>0 every real root −y lies on negative lobe of F, and satisfies R(y):=−F(y)/y=s. On a bounded negative lobe,
(log R)''=1/y²−sum_j 1/(y−r_j)²<0,
because 0<y−r_1<y. R→0 at either endpoint, so has unique interior maximum; below it exactly two intersections, at equality one double zero (R''<0 there), above none. If m odd, final unbounded negative lobe has log derivative sum_j 1/(y−r_j)−1/y>0 and R increases from 0 to ∞ (m≥3), contributing exactly one simple root. No other roots. Total lobe capacity m, proving exact claims. s=0 direct. This is the exact-count strengthening of Davis's capacity argument.

## Uniform Legendre energy
Set M=m+1/2, θ=2 arctan sqrt(y), U(θ)=sqrt(sin θ)P_m(cos θ), Q(θ)=M²+1/(4 sin²θ). The Legendre ODE implies U''+QU=0. Define E=U²+U'²/Q>0. Differentiation yields E'=−Q' U'²/Q². For 0<θ≤pi/2, Q'≤0 and 0≤(log E)'≤−(log Q)'. Integrate to get
E_mid Q_mid/Q(θ)≤E(θ)≤E_mid.
By parity this holds also θ≥pi/2. Here E_mid=2/(pi m)(1+O(1/m)): for m even 2k, P_m(0)=(-1)^k binom(2k,k)/4^k, U'=0; for m odd 2k+1, U=0 and U'=−P'_m(0)=−m P_{m−1}(0), divide square by Q_mid. Stirling proves both with stated error.

All zeros lie in [1/(2m),pi−1/(2m)]. Indeed |P_m(x)|≤1 for |x|≤1 (e.g. Legendre integral representation or DLMF 18.14). Integrating ((1−x²)P')'=−m(m+1)P from x to 1 gives |P'(x)|≤m(m+1)/(1+x). On x≥cos(1/(2m))>0, |1−P(x)|≤m(m+1)(1−x)<1. Use reflection for other edge. Thus Q(θ)≤C0 M² on all bounded lobes. Each such lobe contains an extremum of U (Rolle), at which |U|=sqrt E≥c/sqrt m. At every θ, |U|≤sqrt E_mid.

Write t=my. Identity R= (1+y)^(m+1/2)|U|/(sqrt 2 y^(5/4)) on negative lobes. At the selected extremum in each bounded negative lobe,
R/m^(3/4) ≥ c' (1+t/m)^(m+1/2)/t^(5/4).
This lower bound diverges uniformly as t→0 or t→∞, since (1+t/m)^m≥1 and ≥binom(m,2)(t/m)^2≥t²/4. On each fixed compact t interval inside (0,∞), Q/Q_mid=1+O(1/m) uniformly because sin²θ=4t/m/(1+t/m)^2. Consequently selected extrema obey
R/m^(3/4)=g(t)(1+O(1/m)),
and on the whole compact interval R/m^(3/4)≤g(t)(1+O(1/m)).
These estimates are uniform, using (1+t/m)^(m+1/2)=e^t(1+O(1/m)).

## Angular zero count (elementary Prüfer)
On any interval where A²≤Q≤D², positive A,D, consecutive zeros have spacing ≥pi/D and ≤pi/A when the entire gap lies in that interval. More directly the continuously unwrapped phase for (U', a U), with a>0, obeys phase'=a cos² phase +(Q/a)sin² phase. This follows by differentiating atan2(aU,U'); the vector never vanishes by uniqueness of ODE. Zeros are phases in pi Z, hence counts in any interval are between A length/pi−2 and D length/pi+2, by choosing a=A,D respectively. Q≥M² globally, so any interval longer than pi/M contains a zero. On t∈[1,T], T=O(log m), Q=M²+O(m) uniformly, giving number of zeros
(M/pi)(θ(T)−θ(1))(1+O(1/m))+O(1).
For fixed 0<A<B<∞ the same holds on [A,B]. Before t=1 there are O(sqrt m) zeros because θ(1)=O(m^−1/2) and Q≤C0 M² after first zero. Negative bounded lobes alternate, with counts half the number of zeros up to O(1), whether counting contained or touching intervals.

## Sharp threshold proof
g has unique global minimum at t0=5/4 because (log g)'=1−5/(4t) and grows at both ends. In angular window centered at θ(t0) of half-width 4pi/M, there are at least four successive zeros, hence a complete bounded negative lobe. This entire window has t=t0+O(1/sqrt m), since dt/dθ=m sqrt(y)(1+y)=O(sqrt m) near θ(t0). Taylor at the nondegenerate minimum gives g(t)=C(1+O(1/m)) on this lobe. The compact upper bound on R proves τ_m≤C m^(3/4)(1+O(1/m)).
Conversely choose a lobe attaining τ_m, and pick its U extremum; the uniform global lower bound and just-established bounded normalized τ force t into a fixed compact independent of m. Compact lower bound gives R≥m^(3/4) C(1−O(1/m)), so τ≥same. This proves full quantitative threshold.

## Full transition and high-perturbation asymptotics
For s/m^(3/4)→a finite, any missing negative lobe must have its chosen U extremum in a fixed compact by global bound. On that compact its extremum satisfies g(t)≤a+o(1). Conversely every negative lobe contained in a compact interval where g(t)<a by fixed positive margin is missing, by upper bound. Except at most two endpoint lobes, these conditions squeeze missing lobes between the counts wholly contained in {g<a−ε} and touching {g≤a+ε}. For a<C eventual none; for a=C squeezing around t0 gives o(sqrt m). For a>C the interval counts use θ(T)=2 sqrt(T/m)+O(m^−3/2) uniformly on fixed compact, giving number of zeros/ sqrt m → (2/pi)(sqrt upper−sqrt lower). Twice negative lobe count equals zero count up to O(1). Let ε→0 by continuity of inverse g on either side of minimum. 

If b=log(s/m^(3/4))→∞, b≤(1/4)log m. Fix ε∈(0,1). Every complete negative lobe in 1≤t≤(1−ε)b is missing: global upper bound on |U| gives normalized R≤C'(1+t/m)^(m+1/2)t^−5/4 ≤C' exp((1−ε)b+o(1))<e^b. On the other hand no missing lobe can have its selected U extremum t≥(1+ε)b. The uniform lower bound there exceeds e^b: function h_m(t)=(1+t/m)^(m+1/2)t^−5/4 is increasing for t≥2,m≥3, by log derivative (m+1/2)/(m+t)−5/(4t), and at t=(1+ε)b its value is exp((1+ε)b+o(1))/[(1+ε)b]^(5/4). Thus all missing lobes lie before upper t cutoff apart from one crossing lobe. Initial region t<1 has O(sqrt m)=o(sqrt(mb)) zeros, and interval [1,(1±ε)b] has asymptotic count (2/pi)sqrt(m(1±ε)b) by Prüfer and θ(t)=2 sqrt(t/m)(1+O(t/m)). Twice negative lobe count equals zero count up to O(1). Squeeze and let ε→0. This proves exact nonreal count, including the original s=m case.

## Prior art and scope
Primary checks 2026-12-22:
* Guan–Jin arXiv:2201.12531v1, Theorem 53, https://arxiv.org/html/2201.12531v1#S5 contains the exact deleted-matching interior polynomial, including all q; by projection to the two one-hot rows and integral vertices this is our edge polytope. Thus coefficient formula is not novel.
* Davis/OpenAI Codex https://itsdavis.com/solved-conjectures/results/alexandersson-transportation/proof/ gives same witness count, Legendre transform, Sturm growth, strict lobe concavity/capacity, and Ω(sqrt(m log m)) nonreal-count lower bound at s=m; formalization page linked there. Credit explicitly.
* Original author's primary public issue https://github.com/PerAlexandersson/RealRooted/issues/2627 Nov 27 reports independent DP recovery of Blake's 12-case witness and ten real roots; not independent general-threshold proof or journal review. Blake's Nov 26/27 and Davis parallel work overlap; no sole priority.
* Legendre norm DLMF https://dlmf.nist.gov/18.14; the energy calculation and Prüfer bounds above are supplied, not assumed.
* Targeted searches for variable-unit-column 3/4 threshold and Legendre perturbation exact nonreal-count asymptotic found only earlier counterexample sources, no matching newer threshold/count; novelty remains provisional, not priority guarantee.

Significance: this completely classifies the real-rootedness transition asymptotically across a large, natural class of arbitrary positive margins with two unit rows, quantifying tolerance of thin columns; s=m witness becomes a precise root-count asymptotic. It does not settle remaining two-row box slice or central 3-by-n gamma-interlacing questions.

## Stronger uniform O(1) root-count error (follow-up)
All asymptotic count statements above in fact follow from a single quantitative estimate with absolute O(1) error, valid uniformly in 0≤s≤m. Set a=s/m^(3/4). If a<C, N_m(s)=O(1); if a≥C and t_± are the two roots of g(t)=a (coincident at a=C), then
N_m(s)=(2/pi)sqrt(m)(sqrt(t_+)−sqrt(t_-))+O(1).
Even for growing a up to m^(1/4), the error remains bounded independently of m,a. The exact threshold still determines whether the near-critical O(1) count vanishes.

Proof: let x=sqrt(t), Λ(x)=log g(x²)=x²−(5/2)log x−(1/2)log pi, x0=sqrt(5/4). Λ''=2+5/(2x²)≥2 and Λ'(x0)=0. On domain D_m=[m^(-1/8),sqrt(log m)], both the upper amplitude estimate for all negative-lobe points and lower estimate for selected U extrema hold in log form with additive error bounded by
E_m(x)=C1(1+x^4+x^(-2))/m.
Indeed log Q/Q_mid=O(1/(m x²)) uniformly there, mid energy error O(1/m), and (m+1/2)log(1+x²/m)−x²=O((x²+x^4)/m). The lower bound is only needed at U extrema. Any missing lobe has its U extremum in D_m, in fact far from its ends: global lower bound forces t≥c m^(-1/5) and t≤(1/2)log m for all sufficiently large m, the latter by monotonicity of h_m(t) above and h_m((1/2)log m)≫m^(1/4). If a≥C, both x_±=sqrt(t_±) also lie far from ends of D_m, directly from g and a≤m^(1/4); these statements remain true after any fixed O(1/sqrt m) expansion.

Fix a large absolute K and d=K/sqrt m. For x∈D_m outside [x_-−d,x_++d], Λ(x)>log a+E_m(x); and for x inside [x_-+d,x_+−d] (if nonempty), Λ(x)<log a−E_m(x). Here is a uniform justification independent of a. Compare Λ(x) to its value at the root on the same side of x0, integrating its derivative over a length d segment from x toward that root (outward for inside, inward for outside; in either case the segment stays on that side). If x lies in [x0/2,2x0], E_m(x)=O(1/m); convexity Λ''≥2 and derivative zero at x0 give an absolute difference ≥d², even for d-close-to-minimum roots. This remains true if the root is farther outside that compact interval. Choose K² larger than this compact error constant. If x<x0/2, d=o(x) uniformly on D_m; the absolute derivative along the segment is ≥c/x, and E_m(x)/(d/x)≤C/(K sqrt m x)=o(1). If x>2x0, derivative ≥c x and E_m(x)/(dx)≤C(1+log^(3/2)m)/(K sqrt m)=o(1). These comparisons prove the inequalities (at x=x0 either root may be chosen, and integration still gives ≥d²). Thus every missing lobe has its extremum in the expanded interval, and every negative lobe entirely within the shrunken interval is missing. If shrink is empty, its unexpanded width ≤2d so upper count is already O(1). If a<C, the same lower amplitude estimate forces Λ(x)<Λ(x0)+E_m(x) at any selected missing extremum. Outside [x0/2,2x0] the fixed positive gap from Λ(x0) exceeds uniformly o(1) error on D_m; inside, strong convexity gives |x−x0|≤C2/sqrt m. Thus the missing extrema are in a single O(1/sqrt m) interval.

Finally, on D_m the angular coefficient Q=M²(1+O(m^(-3/4))) and the maximum angular length is O(sqrt(log m/m)). The Prüfer bounds therefore give the zero count on any subinterval [u,v]⊂D_m equal to (M/pi)(2atan(v/sqrt m)−2atan(u/sqrt m))+O(1), since the relative Q error times maximum count tends to zero. Uniformly this equals (2/pi)sqrt m(v−u)+O(1); the arctan cubic error times M is O(log^(3/2)m/sqrt m). Expanding or shrinking by d changes this count by O(1); twice number of negative lobes contained or touching differs from zero count by O(1), including at most one straddling each endpoint. This proves the stated uniform estimate, including a<C. It sharpens the original s=m to a full asymptotic computed by a single scalar equation: let b=(1/4)log m; t_+=b+(5/4)log b+(1/2)log pi+o(1), t_-=exp(−4b/5−(2/5)log pi)(1+o(1)); using exact solutions in the formula gives bounded absolute error. No assertion of exact integer rounding for N_m(s).

