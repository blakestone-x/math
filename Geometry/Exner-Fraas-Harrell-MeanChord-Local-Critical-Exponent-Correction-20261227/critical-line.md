# Critical mean-chord exponent: a second exact phase transition at sin²(πu/L)=15/19

Two independent internal mathematical/source audits passed, December 27, 2026; no accepted erratum or first-priority assertion. Same program as the preceding all-separation correction, not another named count.

Source: Pavel Exner, Martin Fraas, Evans Harrell, *On the critical exponent in an isoperimetric inequality for chords*, Phys. Lett. A 368 (2007),1–6, DOI10.1016/j.physleta.2007.03.067, arXiv:math-ph/0703020v1 https://arxiv.org/pdf/math-ph/0703020. Physical p6 Theorem2 Eq7 states the original threshold and Remark3(1) explicitly leaves equality to higher derivatives. Author slides https://people.fjfi.cvut.cz/exnerpav/Talks/bucharest07p.pdf and 2019 upload https://archive.ymsc.tsinghua.edu.cn/pacm_paperurl/20191020133149671879731 corroborate. Full publisher typesetting not inspected. Direct prior Dietze–Kachmar–Lotoreichik J Spectral Theory14(2024),1537–1562, https://ems.press/content/serial-article-files/48797 Prop5.6/Rmk5.7 independently proves antipodal central radial threshold 3 for centroid moments but explicitly leaves p=3 degenerate. Their global Conj1.4 not solved here. Previous frozen all-separation companion exact 8802B SHA49bc4ecf0e87400b4a53b4d0fa5c1e3409c2f7d2d3f6986bd927958df217d203 proves corrected strict local threshold 3 csc²(πu/L) away from equality, crediting source trigonometric sign comparison and independent Chebyshev positivity. This companion depends on that exact frequency sign theorem.

## Theorem: complete local classification, including critical line

For length L>0 and arc separation 0<u≤L/2, let J_p=(1/L)∫_0^L |Γ(t+u)−Γ(t)|^p dt for closed planar unit-speed loops. Set x=sin²(πu/L), p*=3/x. Modulo rigid motions and shift of arclength origin, in uniform tangent topology:
* 0<p<p*: circle is a strict local maximizer, quadratic angular L² deficit (preceding theorem).
* p>p*: circle is a saddle (preceding theorem).
* p=p*: circle is a strict local maximizer if x>15/19, and a saddle if 0<x≤15/19.

The equality-line saddle directions are smooth strictly convex centrally symmetric curves arbitrarily close in every smooth norm. In the maximum regime, arbitrary sufficiently tangent-uniform near closed loops are allowed, not just symmetric perturbations. Deficit controls fourth power of second-harmonic amplitude and squared L² norm of remaining angular modes. No global optimum or higher-dimensional claim. At antipodal x=1,p=3 we obtain local maximality, not global DKL inequality.

## 1. Setup, closure, quadratic gap and uniform error

Scale L=2π, a=u/2, x=sin²a. Write Γ′=e^{it}e^{ih(t)}, real periodic h, mean zero by rotation, small essential ||h||∞. Exact closure E e^{it}e^{ih}=0, E normalized integral. Set H=H_a convolution
H g(t)=(2 sin a)^−1∫_{−a}^a e^{iv}g(t+v)dv,
F(h)=J_p/(2 sin a)^p=E |H(e^{ih})|^p, H1=1. Multipliers c_m=sin((m+1)a)/((m+1)sin a), removable c_−1=a/sin a. Bounded L¹,L²,L∞. Exact quadratic term from preceding proof:
Q(h)=(p/2)∑_{n≥1}|h_n|²T_n(p),
T_n(p)=c_n²+c_−n²−2+((p−2)/2)(c_n−c_−n)².
At p=3/x, T2=0, T_n<0 for all n≥3, T_n→−2. Full Chebyshev sign proof in frozen dependency. T1 finite, controlled by closure below. F′(0)=0 on all mean-zero or arbitrary real h since linear term p Re i E Hh=0.

Shift arclength combined with compensating rotation to make second harmonic real nonnegative. Write h=ε f+r, f=cos2t, ε≥0, r orthogonal to both second harmonic basis elements, mean zero. In particular ε≤2||h||∞, ||r||∞≤3||h||∞. Pure εf exactly closes (period π gives antipodal tangent shift). Subtract its closure from closure of h, use pointwise
e^{iεf}(e^{ir}−1)−ir=O((|ε|+||r||∞)|r|).
Thus |r_1|≤Cδ||r||₂, δ=||h||∞, by reality and E e^{it}r=r_−1. This refined bound is essential in the degenerate case.

F is smooth on a small L∞ ball because Z(h)=H e^{ih} stays uniformly away from zero; z↦|z|^p smooth there. Derivatives D^jZ[h](v_1,...,v_j)=i^j H(e^{ih}v_1...v_j). In D²F[h](v,w), one term uses pointwise Hessian of |Z|^p applied to iH(e^{ih}v), iH(e^{ih}w), the other gradient paired with −H(e^{ih}vw). Difference from D²F[0] bounded by Cδ||v||₂||w||₂: pointwise coefficient differences O(δ), H((e^{ih}−1)v) bounded in L² by Cδ||v||₂, products vw measured in L¹ by Cauchy–Schwarz. Similarly D^jF on small ball bounded by C||v||₂ times product of L∞ norms of other directions when there is one L² direction. This follows by differentiating composition: one factor contains v, bounded in L², all others bounded uniformly by L∞ and convolution. Fixed a,p, finite derivative order.

Consequently Taylor in r around εf gives
F(h)=F(εf)+DF(εf)[r]+Q(r)+O(δ||r||₂²).
The expansion of DF(εf)[r] at zero has remainder O(ε³||r||₂), constant term zero and ε term D²F(0)[f,r]=0 (Fourier orthogonality and null f). Only cubic interaction of two f's with one r remains. This avoids an unrefined fourth-order remainder O(δ³||h||₂²), insufficient for critical coercivity.

## 2. Exact quartic coefficients

Put p=3/x, α=p/2, θ=2t, f=cosθ, k=sin2θ. Define
A=c_2=1−4x/3, B=c_4=1−4x+16x²/5, c_−2=1, c_−4=A;
U=(A+1)/2,V=(A−1)/2,C=(B+A)/4,D=(B−A)/4.
Then Hf=U cosθ+iV sinθ, H(f²)=1/2+C cos2θ+iD sin2θ, Hk=2C sin2θ−2iD cos2θ. Set K0=(U²+V²−1)/2, K2=−D.

For any fixed real b the normalized quartic expansion is
F(εf+bε²k)=1+ε⁴(J+Mb+Q4 b²)+O(ε⁵),
J=−1/2+3x/10+11x²/225,
M=−4+28x/5−488x²/225,
Q4=−16x/5+64x²/25=−16x(5−4x)/25<0.

Algebra details: Write W=|H e^{iεf}|²−1=∑_{j≥1}ε^j W_j, F=E(1+W)^α. W1=−2V sinθ, W2=K0+K2 cos2θ. The sinθ coefficient of W3 is m3=3V/4−(VC+UD)/2, from W3=(1/3)Im H(f³)+Im(Hf conj H(f²)) and f³=(3cosθ+cos3θ)/4. Multiplication gives E W4=3/32+(C²+D²)/8−(U²+V²)/8, using E f⁴=3/8 and E Hf conj H(f³)=(3/4)E|Hf|². Hence
J=α[3/32+(C²+D²)/8−(U²+V²)/8]
 +α(α−1)/2[−2V m3+K0²+K2²/2]
 +α(α−1)(α−2)/2[2V²K0−V²K2]
 +α(α−1)(α−2)(α−3)V⁴/4.
Linear, quadratic in ε vanish by first variation and T2=0; cubic mean vanishes under θ→θ+π, f→−f.

Linear b coefficient comes from cubic functional term with two f and one k. Express W1(h)=−2Im Hh, W2(h)=|Hh|²−Re H(h²), W3(h)=Im H(h³)/3+Im(Hh conj H(h²)). The cross coefficient from E W3 is UV−2CD: Im mean Hk conj H(f²)=−2CD, 2 Im mean Hf conj H(fk)=UV, E Im H(f²k)=0. In E W1 W2 cross, E W1(f) times polarization (cross coefficient) of W2 gives −V[2(UC+VD)−U], while E W1(k) W2(f)=2D K2. Finally E W1(f)² W1(k)=−4V²D. Therefore
M=α(UV−2CD)
 +α(α−1){−V[2(UC+VD)−U]+2D K2}
 −2α(α−1)(α−2)V²D.
The quadratic b coefficient Q4=(p/8)T4(p) with c4=B,c−4=A. Substituting α=3/(2x) in these three expressions yields rational polynomials above.

For general r, cubic Taylor interaction two f and one r can only use angular Fourier frequencies 0,±4 (translation-invariant integrated functional, frequencies sum zero). This follows first for trigonometric modes and extends to arbitrary r by L² continuity of derivative in r as above. Constant absent by mean-zero. Cos4 coupling vanishes: under symmetry h(t)↦−h(π/2−t), f fixed, cos4 changes sign, sin4 fixed. Indeed H kernel K(−v)=conj K(v) and time reflection/sign change conjugates output, preserving integrated modulus. Thus cubic linear in r precisely ε² M b, b=2E[r sin4t], now actual remainder amplitude (not scaled by ε²). By Section1,
F(h)−1=J ε⁴+M ε² b+Q(r)+O(ε⁵+ε³||r||₂+δ||r||₂²).
Let r_perp=r−b sin4t. By Fourier orthogonality Q(r)=Q4 b²+Q(r_perp); T_n n≥3 uniformly negative, n2,n0 absent. Refined closure controls possible first-mode term, yielding Q(r_perp)≤−c||r_perp||₂²+Cδ²||r||₂². This controls all higher modes, also noncentral loops.

## 3. Off-transition equality line

Optimized quartic for trial r=bε²k is J−M²/(4Q4); sign opposite 4JQ4−M² since Q4<0. Direct polynomial algebra,
4JQ4−M²=(16/2025)P(x),
P(x)=−2025+6480x−7299x²+3384x³−532x⁴.
P(15/19)=0 exactly. Write y=1−x:
P(1−y)=8+94y−339y²−1256y³−532y⁴.
Divide by y>0 to get 8/y+94−339y−1256y²−532y³ strictly decreasing; unique positive root. Thus P<0 for 0<x<15/19, >0 for 15/19<x≤1 (P(0)=−2025,P(1)=8).

For x<15/19 choose b=−M/(2Q4), h=εf+bε²k exactly period π, hence closed, with strictly positive quartic. Any sufficiently high even mode h=ε cos nt gives negative second-order term T_n<0. Both smooth central curves have strictly increasing tangent angle for sufficiently small ε and total turning2π, hence strictly convex embedded. Saddle even in that subclass.

For x>15/19, Q4<0 and determinant 4JQ4−M²>0 imply quadratic form in real variables (ε²,b) strictly negative definite. Thus Jε⁴+Mε²b+Q4 b²≤−c(ε⁴+b²). Combining with Section2, F−1≤−c′(ε⁴+||r||₂²)+O(ε⁵+ε³||r||₂+δ||r||₂²+δ²||r||₂²). Since ε≤2δ and ε³||r||₂≤ε(ε⁴+||r||₂²)/2, absorb all errors at small δ. This is true local strict maximality controlling quartic and squared remainder, equality only h=0, without symmetry or smoothness assumptions.

## 4. Exact sixth-order witness at x=15/19

Here p=19/5, α=19/10, quartic optimum b=−1/2 vanishes. Use explicit smooth closed tangent perturbation
h=ε cos2t−(ε²/2)sin4t−(ε³/3)cos6t.
Period π gives exact closure for all ε, small ε strictly convex embedded. Exactly
F(h)=1+(8376/6385729)ε⁶+O(ε⁷)>1
for small nonzero ε. Details of finite rational computation, no numerical approximation:

Let z=e^{2it} and formal coefficient variable e. In Q(i)[z,z^−1][e]/(e^7),
ih=i e(z+z^−1)/2−e²(z²−z^−2)/4−i e³(z³+z^−3)/6.
For coefficient z^m the convolution H multiplies by rational
c_{2m}=∑_{j=0}^k (−1)^j binom(2k+1,2j+1)(1−x)^(k−j)x^j/(2k+1),
k=m if m≥0, k=−m−1 if m<0. This is sine binomial expansion, using both argument and denominator sign changes for negative m. Define Z=H[∑_{j=0}^6 (ih)^j/j!], W=Z conj(Z)−1, conjugation i→−i,z→z^−1,e fixed. The degree≤6 coefficients of F equal constant z-term of ∑_{j=0}^6 binom(19/10,j)W^j. W has no e⁰ term; analytic expansions valid near h=0 and all finite-order terms exact, truncation O(ε⁷) uniformly for these fixed trigonometric directions. Constant z-term equals normalized integral. Resulting coefficients in powers e⁰ through e⁶ are
1,0,0,0,0,0,8376/6385729.
This finite recurrence is reproducible exact rational proof: term indexed by degree and Fourier mode, multiply by coefficient convolution, compute powers sequentially. Companion checker Exner-Fraas-Harrell-Critical-SixthOrder-Exact-Rational-Fourier-Checker-20261227.js exact2308B SHA-256 309d100fe2cc53480fb6b12f5da48bbd3a1989696c7ba7403fe735aa66a9a1cc uses BigInt reduced fractions only, no dependency, asserts all seven coefficients. No floating-point calculations of coefficients. Here explicit increasing witness suffices, not a general sixth-order coercivity argument. Negative direction high even harmonic proves saddle at x=15/19.

## 5. Scope and priority

All-separation corrected threshold dependency, source trigonometric sign comparison and DKL central radial prior credited. This solves omitted equality local question with additional transition exactly sin²(πu/L)=15/19. No claim about actual global threshold or global maximum. Direct searches for corrected mean-chord critical exponent, higher variations, 15/19, 19/5 yield original source, author lecture remark and DKL prior, not exact current phase. Earlier live repo exact source ID/title query as part of same program no competitor critical-line proof found. Specialty registry completeness unverified, no public edits.