# Exact power-Wasserstein mean-kernel phase and all univariate deformations of three SPD geometries

Candidate for independent cold review, no external acceptance or public edits.

## 1. Source and result
Yann Thanwerdas and Xavier Pennec, "The geometry of mixed-Euclidean metrics on symmetric positive definite matrices", Differential Geometry and its Applications 81 (2022) 101867, DOI 10.1016/j.difgeo.2022.101867, arXiv:2111.02990v1, https://arxiv.org/pdf/2111.02990 . Printed p8, after Theorem 3.1, conjectures that for a unique threshold p0 in (2.610,2.611), power-Wasserstein is mean kernel exactly for p≤1 or p≥p0. Their theorem and Appendix A establish p≤1 and exclude 1<p≤2, but the remaining numerical phase is conjectural. The same discussion asks general necessary and sufficient conditions for deformed-Euclidean, deformed-affine, and deformed-Wasserstein metrics.

For every matrix dimension n≥2 their power-Wasserstein conjecture holds, with p0 characterized by a unique solution pair (p0,r0) to
  G_p(r)=0, ∂_r G_p(r)=0, 2.610<p<2.611, 0<r<1,
where
  G_p(r)=p(1−r)(1+3r^p)−2(1−r^{2p}).
All inequalities and the rational bracket are proved exactly, not inferred from numerical plots. The proof is dimension independent.

Moreover for any smooth scalar f with nonzero derivative everywhere on (0,∞), the induced univariate pullback to the SPD cone (with positive-valued f for affine and Wasserstein, real-valued f allowed for Euclidean), even if merely diffeomorphic onto its image and not onto the target, is a mean kernel metric exactly as follows when n≥2:
* Euclidean: f(x)=a x^r+b, ar≠0, or f(x)=a log x+b, a≠0. All such powers are admissible.
* Affine-invariant: f(x)=a x^r, a>0, 0<|r|≤2.
* Bures–Wasserstein: f(x)=a x^p, a>0, p≠0, p≤1 or p≥p0. The normalized p=0 log-Euclidean limit is included separately as in the source, not an actual positive-valued BW deformation.
The first two classifications are explicitly prior-derived (Hiai–Petz 0809.4974 Theorems 2.1, 3.3 and Eq(3.1); real symmetric restriction and decreasing transformations follow identically). The new exact threshold and rigidity for arbitrary deformed-Wasserstein maps close the third family. The scalar matrix dimension one is exceptional and is addressed at the end for precision.

Priority gate: exact repository code ID 2111.02990 and broad phrase Thanwerdas Pennec power Wasserstein returned zero, as did repo commit query Thanwerdas (live code index at 4ac3db..., current main reported 4eed64d3). Direct primary source and published metadata verified. Current conventional exact threshold terms "power-Wasserstein" "2.611", "Thanwerdas Pennec mean kernel metrics 2.61", "deformed-Wasserstein mean kernel necessary sufficient", and specialist indexed IDs in LeftToSolve, Trureturing, AIProofWatch returned original paper and adjacent kernel metric sources, no identical modern result. No absolute priority guarantee. Hiai–Petz direct primary https://arxiv.org/pdf/0809.4974 Theorem2.1 pp8–10 already gives Euclidean pullback power/log form, Theorem3.3 pp14–15 gives affine pullback rigidity and parameter restriction. These parts should not be original named solve counts. Source p≤1 sufficient phase is likewise credited exactly. No claims on operator-monotone matrix means (the source uses scalar monotonicity), mixed-power curvature, or statistical performance.

## 2. Kernel and reduction
For a kernel metric the squared norm at diagonal eigenvalue matrix D is Σ_{ij} X_ij²/φ(d_i,d_j), with smooth positive symmetric φ. A mean kernel metric has φ=a m^θ for a>0 and a symmetric positively homogeneous scalar mean m (degree one, monotone in each coordinate, min≤m≤max). The diagonal fixes φ(x,x)=a x^θ. For n≥2 the kernel is uniquely determined by diagonal matrices and off-diagonal tangent tests. For θ≠0, symmetry, homogeneity degree θ, and coordinatewise monotonicity of φ^{1/θ} suffice: normalized m(x,x)=x and monotonicity imply its internal bounds. For θ=0, φ must be constant.

The BW kernel is 2(x+y). Divided differences in source Lemma2.1 imply that the pullback by x↦x^p, scaled by 1/p² as in source §3.3, has kernel
  φ_p(x,y)=2 p² (x^p+y^p) ((x−y)/(x^p−y^p))²
with diagonal limits, φ_p(x,x)=4 x^{2−p}. At p=0 the normalized limit is 4((x−y)/(log x−log y))², the squared logarithmic mean up to scale, hence prior log-Euclidean. Positive constant factors do not affect mean-kernel property.

For 0<p≤1, the source prior proof uses the decreasing divided difference of the concave power and increasing x^p+y^p; hence kernel increasing and θ>0. For 1<p<2, θ>0 but φ_p(x,1)=2p²(1−2x+o(x)) as x↓0, so monotonicity fails. At p=2 degree zero φ_2=8(x²+y²)/(x+y)² nonconstant, so impossible. Negative p is covered by source theorem (an independent short proof appears below).

For p>2 θ=2−p<0; both φ partial derivatives must be nonpositive, equivalently both logarithmic partial derivatives in log x, log y. Put x=e^{s+t}, y=e^{s−t}. Then up to constant,
  log φ_p = (2−p)s + log cosh(pt)+2 log |sinh t/sinh(pt)|.
For t>0 the t derivative is
  H_p(t)=p tanh(pt)+2 coth t−2p coth(pt).
Logarithmic coordinate derivatives of φ are (2−p±H_p(t))/2. Symmetry treats t<0, continuity t=0. Thus for p>2 the exact criterion is
  2−p ≤ H_p(t) ≤ p−2  for all t>0.                                 (1)

## 3. One bound is automatic
For every p≥2 and t>0 put r=e^{-2t}, q=r^p. Then
  H_p(t)−(2−p)=4r/(1−r)−2p q(3+q)/(1−q²).
This is nonnegative iff
  (1−q)/(p(1−r)r^{p−1}) ≥ (3+q)/(2(1+q)).
The left side is (1−r)^{-1} ∫_r^1 (u/r)^{p−1}du, hence ≥1+(p−1)(1−r)/(2r) by Bernoulli since p−1≥1. Write z=−log r>0. Since (1−r)/r=e^z−1≥z and p−1≥p/2, we have
  (p−1)(1−r)/r ≥ pz/2 ≥ tanh(pz/2) = (1−q)/(1+q).
The right side equals 1+(1−q)/(2(1+q)), proving the lower bound, in fact strict for t>0. Thus only upper in (1) matters.
Algebraically H_p(t)≤p−2 iff
  4/(1−r) ≤ 2p(1+3r^p)/(1−r^{2p}),
equivalently G_p(r)≥0. No denominator changes sign on the domain.

For completeness when p<0 write k=|p|. The same t derivative is H_k, degree θ=2+k. Mean criterion is |H_k|≤2+k. For k≥1, monotonicity of s coth s gives k coth(kt)≥coth t, so H_k≤k. For k≥2 the proved lower bound H_k≥2−k is stronger than required. For k≤2, use coth u≤1+1/u and coth t≥1/t to get H_k≥−2k≥−(2+k). For k<1, use k coth(kt)≥1/t and coth t−1/t≤1 to get upper H_k≤k+2. Therefore source's negative phase holds independently, including p=−2. All hyperbolic inequalities follow e^{2u}−1≥2u and tanh u≤u; s coth s increasing because sinh s cosh s>s.

## 4. Threshold exists and is unique
For fixed r=e^{-2t} define
  R_r(p)=p(1−r)(1+3r^p)/(1−r^{2p}).
For p>0 this equals (1−r)p g(pt)/2 with
  g(s)=2 coth s−tanh s+1.
It is strictly increasing in p. Indeed, write A(s)=coth s−s csch²s, then
  g(s)+s g'(s)=1+2 A(s)−tanh s−s sech²s.
A positive increasing: derivative 2 csch²s(s coth s−1)>0, and its small-s limit is zero. If 0<s<1/2, tanh s+s sech²s<2s<1, so displayed derivative positive. If s≥1/2, then s sech²s≤s/(1+s²)≤1/2 (cosh²s=1+sinh²s≥1+s²). Also
  A(1/2)=(sinh1−1)/(cosh1−1)>1/4,
since sinh1−1≥1/6 and cosh1−1<2/3 by positive series (tail after 1/24 has successive ratio at most 1/30). Hence 1−tanh s+2A(s)−s sech²s>0 again. This proves strict monotonicity globally. Since G_p(r)=(1−r^{2p})(R_r(p)−2), every individual admissibility inequality is an upper interval in p. Intersect over r∈(0,1) to obtain a closed upper interval when nonempty. The rational sign certificates below show 2.610 not admissible and 2.611 admissible; strict endpoint improvement proved below gives p0 strictly between.

## 5. Exact numerical bracket by analytic zero count and rational arithmetic
We avoid relying on a dense numerical sampling. For p>2,
  G_p(r)=(p−2)−p r+3p r^p−3p r^{p+1}+2r^{2p},
  G'_p(r)=−p+3p² r^{p−1}−3p(p+1)r^p+4p r^{2p−1}.
The latter has four monomials of distinct real exponents, hence at most three positive zeros counted with multiplicity. Elementary proof: set r=e^t, exponential polynomial with m terms. Divide by the lowest exponential, differentiate, getting m−1 terms; Rolle yields at most m−1 zeros inductively, counting repeated roots. This proof also excludes infinitely many zeros. At r=1, G_p(1)=G'_p(1)=0 and G''_p(1)=2p(p−2)>0; r=1 is a simple zero of G'_p.

Set p=2611/1000. Exact rational checks give signs
  G'_p(493516/10^6)<0,   G'_p(493518/10^6)>0,
  G'_p(757150/10^6)>0,   G'_p(757160/10^6)<0.
Thus the zero-count theorem gives exactly two simple critical points in (0,1): a local minimum in first bracket, local maximum in second. There are no other positive critical points apart from r=1. The endpoints have G_p(0)=p−2>0 and G_p(1)=0 (limit). At the midpoint h=493517/10^6, exact G_p(h)>1/10000. Also on all (0,1),
  |G'_p(r)| ≤ p+3p²+3p(p+1)+4p < 64
at this rational p. Therefore the local minimum differs from G_p(h) by <64/10^6 and is strictly positive (1/10000>64/10^6). Consequently G_{2.611}(r)>0 for every 0<r<1. At p=2610/1000, the single exact check G_p(493100/10^6)<0 proves nonadmissibility.

All six function/derivative signs use exact BigInt rational intervals, separate certifier
check.js
2119 UTF-8 bytes SHA256 389be19b43564370395975c9fba465598e4afe571efc4201c125597fa6db39a7. It was replayed in JS and all predicates passed. For p=P/Q with Q=1000 and r=A/B rational, bound z=r^p by rational numbers L/10^12≤z<U/10^12 with U=L+1 via integer bisection: test L^Q B^P≤A^P 10^{12Q}<U^Q B^P. Then substitute this exact z interval, its square, and rational r into G and G′, using monotone interval arithmetic (G′ uses z/r,z,z²/r). All checks are integer comparisons, including derivative global bound and positive minimum margin. No dependence on floating point, transcendentals, or root solver.

To strengthen endpoint upper to p0<2.611, use uniform positivity near r=0 and r=1 for p in any compact subinterval of (2,∞) containing 2.611 in its interior. Near 0, G_p(r)→p−2 uniformly by its explicit formula. Near1, G=G′=0 and G″(1)=2p(p−2)>0 uniformly on compact p range, continuity of G″ for r bounded away0 then gives G≥c(1−r)^2. On remaining compact r-range G_{2.611}>0 has a strictly positive minimum; continuity provides uniform positivity also for some p<2.611. Likewise the strict negative witness at p=2.610 persists for some p>2.610. Thus closed admissible interval is exactly [p0,∞) with strict bracket.

At p0 there must be a zero strictly inside (0,1): otherwise uniform near endpoints and compact interior as above permit slightly smaller p. Any such zero is local minimum and at least double, while r=1 always double. G_p has five distinct monomials, hence at most four positive zeros counted with multiplicity. Thus there is exactly one interior zero r0 and it is exactly double. This also proves uniqueness of the solution pair in the stated p interval: for p>p0 every fixed r has strictly increased R_r and G_p(r)>0; for p<p0 some r has G_p(r)<0 and there must be at least two distinct internal zeros by endpoint positivity, so an additional double root or higher multiplicity impossible by four-zero bound (including endpoint double). More specifically a putative double root in (0,1) cannot be one of those sign-changing zeros unless multiplicity≥3, again too many; it cannot be separate either. Thus only p0 has interior G=G′=0. This supplies exact variational/algebraic threshold characterization without claiming closed-form decimal.

## 6. General scalar deformation classification, with exact prior split

Let f be smooth diffeomorphism onto its image, f′ never zero. For the three base metrics their pulled-back kernels are respectively
  φ_E(x,y)=1/f[x,y]^2,
  φ_A(x,y)=f(x)f(y)/f[x,y]^2,
  φ_W(x,y)=2(f(x)+f(y))/f[x,y]^2,
where f[x,y]=(f(x)−f(y))/(x−y), with f′ on the diagonal. Affine and BW require positive f. These follow directly from source Formulas (4),(7)–(9) with scalar factors immaterial. For n≥2, homogeneity φ(cx,cy)=c^θ φ(x,y), diagonal φ(x,x)=a x^θ necessary.

Euclidean: diagonal 1/f′²=a x^θ forces f′=C x^{-θ/2} with nonzero constant C (derivative sign fixed), hence affine in x^r, r=1−θ/2≠0, or affine in log x when r=0. Conversely all these metrics are the power-Euclidean/log-Euclidean family up to scale; their mean-kernel property for all powers is Hiai–Petz Theorem2.1 already. No novelty for this branch. f may map onto an arbitrary interval in R.

Affine-invariant: f²/f′²=a x^θ forces log f = b+c x^r for r=1−θ/2≠0 or b+c log x when r=0 (c≠0). In the former case for x≠y,
  φ_A(x,y)=(x−y)²/[4 sinh²(c(x^r−y^r)/2)].
If scaled homogeneity θ=2−2r held, we would require sinh²(c s^r (x^r−y^r)/2)/s^{2r} constant for s>0; impossible because sinh z/z strictly grows with |z|, with x^r−y^r≠0. Thus r=0 in this paragraph, giving f=a x^c. Hiai–Petz Eq(3.1) and Thm3.3 give exact admissibility 0<|c|≤2 (sign irrelevant to metric up to constant by inversion). Their theorem already essentially includes this rigidity for positive maps into target and up to metric scalar; cite as prior. The present homogeneity proof is an elementary reconstruction handling both signs. The normalized exponent zero is the separate log-Euclidean limit.

BW: diagonal 4f/f′²=a_0 x^θ forces (√f)′=C x^{-θ/2}, C nonzero, so √f=b+c x^r with r=1−θ/2≠0, or b+c log x when r=0. Positivity on all x>0 excludes log case; since x^r ranges over all positive numbers, c>0 and b≥0. With X=x^r,Y=y^r, for x≠y the BW kernel becomes
  φ_W(x,y)= [ (x−y)²/(c²(X−Y)²) ] [1+c²(X−Y)²/(2b+c(X+Y))²].
The first factor scales precisely with degree θ=2−2r. The bracket must be scale invariant if φ is homogeneous. For b>0 and X≠Y it is strictly changing as x,y simultaneously rescaled, because u/(2b+c(X+Y)u) strictly increases in u>0 and u=s^r ranges over all positive values. Therefore b=0 necessarily, f=c² x^{2r}. Conversely p=2r≠0 and the metric is a positive multiple of power-Wasserstein p; all cases classified by Sections2–5. This rigidity is valid even for deformations onto proper positive intervals, as allowed by source's "diffeomorphism onto image" convention (see Appendix A proof of Thm4.2). The log-Euclidean limit is included by source nomenclature but not realized as positive-valued f. This completes general deformed-Wasserstein question, and together with prior Euclidean/affine answers the entire stated three-family problem. No need to assume global surjectivity in the argument.

For n=1 only diagonal values matter; every scalar monomial kernel K(x,x)=a x^θ is realizable by a symmetric scalar mean representation (e.g. arithmetic mean raised to θ), so the diagonal ODE alone is necessary and sufficient. Euclidean same as above, affine log f=b+c log x or b+c x^r with c≠0 and r≠0 as appropriate, BW √f=b+c x^r with b≥0,c>0,r≠0. Consequently every scalar power-Wasserstein p (including p=2) is mean kernel in the sense of the metric admitting some mean kernel representation; the source's canonical two-variable formula still has the n≥2 threshold. The source conjecture concerns the actual bivariate kernel, so scalar exception is explicit rather than advertised as a source counterexample.

## 7. Scope
Power conjecture resolved affirmatively and general deformed-BW classification derived; other two families Hiai–Petz prior. This is one source program. The result concerns scalar symmetric homogeneous means and Riemannian kernel metrics, not operator monotone means, quantum channel monotonicity, curvature sign, or optimization effectiveness. Independent cold audits and exact checker replay required before dissemination; no Lean/external expert claim.
