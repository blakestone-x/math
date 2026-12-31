# A monotone-envelope proof of the disk extremum in the ball-convex Sylvester problem

Source: A. Bakó-Szabó, F. Besau, F. Fodor, Sylvester’s four point problem for ball-convex bodies, arXiv:2608.29975v1 (August 30 2026), p32 Conjecture 7.3: the disc uniquely maximizes the probability that the radius-R ball hull of four iid uniform points has four vertices among r-ball-convex planar bodies of the same positive area, for R≥r>0. Their reduction (7.6)–(7.10), threshold Lemma 7.5 and sufficient condition (7.13) in Proposition 7.6 are credited. We prove the conjecture on the entire range using those results and a certified scalar inequality.

## 1. Exact reduction

By dilation take R=1, A=area(K)>0, L_K=|X_1-X_2|/2 for iid uniform points, and let D=ρ B², ρ=sqrt(A/π), be the equal-area disc. For a half-distance t write h=sqrt(1−t²), γ=arcsin(t). Source (1.3), (7.6):
V(t)=2(γ−th), H(t)=72thγ−84t²+20t⁴+12γ², 0≤t≤1.
V is the area of the radius-one ball segment with endpoints distance 2t apart. Put Ψ_A(t)=6AV(t)+H(t). Source (7.7) gives
1−p^1_{4,4}(K)=4 E area(conv(X_1,X_2,X_3))/A+ E Ψ_A(L_K)/A².
The same formula holds for D. By Groemer (1974), the first expectation is at least the corresponding disc value.

An r-ball-convex body for r≤1 is one-ball-convex; the radius-one ball segment between any two of its points is contained in K (source following Lemma 5.1(iii)). K is contained in a radius-r ball, hence A≤π. At A=π this forces a unit disc by equality of areas under containment for compact convex bodies. Assume A∈(0,π).

Let ℓ be the unique number in (0,1) satisfying V(ℓ)=A, since V(0)=0, V(1)=π and V'(t)=4t²/sqrt(1−t²)>0. The diameter pair gives V(diam(K)/2)≤A, hence L_K≤ℓ. Then ρ<ℓ: V(t)/t² increases strictly, since
V(t)=∫_0^t4s²/sqrt(1−s²) ds <4t³/(3sqrt(1−t²)),
so tV'(t)−2V(t)>0 and V(t)/t²<π for t<1. In particular V(ρ)<A.

By source (7.9)–(7.10), Lemma 7.5,
Ψ'_A(t)=24t²/h [A−A_min(t)], A_min(t)=(8/3)th−(2/t²−3)V(t),
where A_min strictly increases from 0 to π and A_min(t)≤πt³. Thus Ψ_A strictly increases up to its unique interior maximum, then strictly decreases, and increases strictly through ρ (A_min(ρ)≤πρ³<πρ²=A).

## 2. Scalar inequality

We prove
E(t)=6V(t)(V(t)−V(s))+H(t)−H(s)>0, 0<t<1, s=sqrt(V(t)/π). (L)
Equivalently Ψ_A(ℓ)>Ψ_A(ρ). Treat small and large A analytically, remaining middle by exact integer interval certificate.

Use v=V(t) and B(v)=A_min(t)−V(t)=(8/3)th−2h²V(t)/t². Two bounds:
B(v)≤(2/5)v, B(v)≤(2/3)(π−v). (B)

For the first, equivalently (1−4t²/5)V(t)≥(4/3)t³h. The difference F(t) vanishes at zero and
F'(t)=−(8/5)t V(t)+(32/15)t⁴/h>0
by the integral upper bound on V above. For the second, B(v)≤(8/3)th and π−v=2(arccos(t)+th)≥4th, since for angle u=arccos(t), u≥sin(u)cos(u).

Put u=V(ρ), A=V(ℓ). Dividing derivative formula by V'(t) gives dΨ_A/dv=6(A−v−B(v)). Thus
(Ψ_A(ℓ)−Ψ_A(ρ))/6=∫_u^A(A−v−B(v))dv. (I)

If A≤π/2, ρ≤1/sqrt(2). By monotonicity V(t)/t²,
u/A≤V(1/sqrt(2))/(π/2)=1−2/π<3/7
(the last follows from π<7/2). The first bound (B) gives (I) at least
(A−u)/2 [(A−u)−(2/5)(A+u)]>0.

If A≥19π/20 with A<π, the second bound (B) gives (I) at least
(A−u)(5A−u−4π)/6.
Set y=π−A∈(0,π/20]. Then ρ²≥19/20 and
π−u=2(arccos ρ+ρ sqrt(y/π))≥4ρ sqrt(y/π)>5y.
Indeed the strict squared inequality follows from 16ρ²≥16·19/20>25π²/20≥25π y, using π<22/7. Hence 5A−u−4π>0.

For remaining π/2≤A≤19π/20 it suffices to verify (L) on t∈[9/10,9999/10000], because the certificate proves V(9/10)<π/2 and V(9999/10000)>19π/20 and V increases.

## 3. Exact interval certificate

Companion certificate.py (SHA256 af37063a95a2b8deb4f47d975e648a2b7574cb7fed4e2fd8ef15e05d1affc5b1) uses only integer arithmetic and rational fractions. No floating-point inputs or tests. Run python certificate.py. The 234 accepted closed intervals partition the compact interval (disjoint interiors); maximum depth15. Least output lower numerator 395719217797671739882133470 relative to S=10^30, strictly positive.

Interval (l,h) denotes [l/S,h/S]. Rational constants enclosed by floor/ceiling. Addition/subtraction exact; multiplication evaluates four endpoint products and divides by S with outward floor/ceil; division with positive denominator likewise uses exact rational endpoint quotients. Square root uses floor integer square root of lS and ceil integer square root of hS. All are inclusion-preserving. Squaring as interval multiplication is valid even if less tight crossing zero.

Machin identity π=16 atan(1/5)−4 atan(1/239) and alternating 50-term Taylor series with next positive term as remainder bound enclose π. For arcsin small x, positive Taylor series sum_{k≥0} c_k x^{2k+1}, c_0=1, c_{k+1}/c_k=(2k+1)²/[2(k+1)(2k+3)], gives c_k≤1 and on [0,4/5] tail after k=99 bounded by (4/5)^201/(1−(4/5)^2). All evaluations use interval operations and exact upward bound on this tail; code asserts domain [0,4/5] every call. For middle t, use γ(t)=π/2−arcsin(sqrt(1−t²)), same at s. Monotonic V encloses A=V(t) via interval bounds at endpoints, then s=sqrt(A/π). Code evaluates E via interval operations. Each accepted interval has strictly positive lower bound; each unresolved interval bisected into two closed halves covering parent. Depth assertion prevents dropping any unresolved interval. Finite successful execution proves (L) on compact interval, together with analytic endpoints everywhere.

## 4. Monotone envelope closes conjecture

Define Φ_A(t)=Ψ_A(min(t,ρ)) on [0,1]. Continuous nondecreasing, Ψ_A strictly increasing up to ρ. Strict unimodality and Ψ_A(ℓ)>Ψ_A(ρ) imply every t∈(ρ,ℓ] satisfies Ψ_A(t)>Ψ_A(ρ) (minimum on [ρ,ℓ] at an endpoint, uniquely at ρ). Thus Ψ_A≥Φ_A on [0,ℓ], strictly above ρ. Also L_D≤ρ, where equality holds.

Pfiefer's distance rearrangement (1990 Thm2, source §7.1 and Prop7.6) implies E Φ_A(L_K)≥E Φ_A(L_D). Strictly increasing kernel version suffices: apply to Φ_A(t)+εt and let ε↓0, since t≤1. Thus E Ψ_A(L_K)≥E Ψ_A(L_D). If K not a disc, diam(K)>2ρ by isodiametric inequality and equality characterization for convex bodies. Then P(L_K>ρ)>0: open neighborhoods of diameter endpoints with all mutual distances >2ρ by continuity; these intersect K in positive Lebesgue measure since small homothetic copies of an interior ball approaching each endpoint lie there. Independence yields positive probability. Because L_K≤ℓ, first comparison E Ψ_A(L_K)≥E Φ_A(L_K) strict on that event, hence strict expectation. Combining with Groemer and source (7.7) proves strict p^1_{4,4}(K)<p^1_{4,4}(D) for every non-disc. Disc equality. Dilation restores R≥r>0 and all admissible positive areas.

## 5. Scope and sources

Resolves uniquely maximizing disc assertion in Bakó-Szabó–Besau–Fodor Conjecture 7.3, not separate ball-segment minimization conjecture or Q8.3 stochastic domination. Source sufficient monotonicity regime Prop7.6 credited; new ingredient capping kernel at equal-disc support radius, certified endpoint comparison even where original kernel fails monotonicity. Uses classical Groemer, Pfiefer and isodiametric inequality, not new rearrangement results.

Primary: https://arxiv.org/abs/2608.29975 (v1 actual PDF pp28,32–34), source refs [Gro74] H. Groemer, On the mean value of the volume of a random polytope in a convex set; [Pfi90] R. E. Pfiefer, Maximum and minimum sets for some geometric mean values. Current original author listings Fodor and Besau show August preprint/fall seminar; no follow-up exact solution in targeted title/conjecture searches. Own exact ID zero; WRS14,045 and AIRR5,021 raw source/title/semantic zero; independent priority gate requested.
