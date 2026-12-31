# Asymptotically sharp volume-scaled convex Hermite–Hadamard inequality and exact quasiconvex trace inequality

## Source, notation and result

Stefan Steinerberger, *Some Open Problems*, March 31, 2026, §25 pp27–28, https://faculty.washington.edu/steinerb/openproblems.pdf#page=28, asks for the optimal constants in two different inequalities when f is convex and its domain Ω⊂R^n is convex. The second is
  ∫_Ω f dx ≤ c̃_n |Ω|^{1/n} ∫_{∂Ω} f dH^{n−1}.          (HH)
The source assumes f is nonnegative on the boundary, including in its introductory formulation. It explicitly says that "even the growth/decay of these functions as a function of n is not clear when we restrict to convex functions." The earlier Lu–Steinerberger dimension-free result gives c̃_n≤1 in the broader subharmonic setting, not the sharp high-dimensional behavior for convex functions. Direct source arXiv:1905.03216, *A dimension-free Hermite-Hadamard inequality via gradient estimates for the torsion function*, actual Theorem1 states this constant 1 and asks about decay. The first, boundary-mean constant uses the different normalization |∂Ω|/|Ω|; its convex sharp n has already been obtained by Alper Ferudun, *Convex Near-Extremizers for the Multidimensional Hermite-Hadamard Inequality*, EulerSolve AIM-ANALYSIS-0032, 2026, https://eulersolve.org/papers/aim-analysis-0032/ DOI10.5281/zenodo.23403203 . We neither duplicate nor claim that result. This paper concerns the second normalization only.

Let K be a compact convex body with nonempty interior (Ω=int K), n≥2, ω_n=volume of the unit ball, q=n/(n−1). Let c̃_n be the best universal coefficient in (HH) over convex functions f continuous on K and nonnegative on ∂K. Equivalently the upper estimate below holds also for any finite convex function on K with measurable integrable nonnegative boundary values, without continuity at ∂K.

**Theorem A.** For all n≥2,
  1/(n ω_n^{1/n}) ≤ c̃_n ≤ 2^{1/n}/(n ω_n^{1/n}).
In particular
  lim_{n→∞} n ω_n^{1/n} c̃_n=1,
  c̃_n ~ 1/sqrt(2π e n).
Thus the volume-scaled convex constant decays as n^−1/2 with its leading sharp coefficient. The fixed-dimensional sharp convex constant is not determined by this squeeze.

**Theorem B.** In fact for every continuous nonnegative quasiconvex f on K (its sublevel sets are convex; no convexity of its graph is needed),
  ||f||_{L^q(Ω)} ≤ [2^{1/n}/(n ω_n^{1/n})] ∫_{∂K} f dH^{n−1}.    (1)
This coefficient is sharp in this quasiconvex class, and is also the exact best universal quasiconvex coefficient for (HH). For a finite convex f on K with measurable integrable nonnegative boundary values the same bound (1) holds for the positive part f_+; hence (HH) holds for the original signed f. We do not assert (1) with ||f|| replacing ||f_+|| for signed interior f.

The proof is a direct transfer of the classical exterior relative isoperimetric inequality for a convex obstacle. We claim no priority for that inequality itself. J. Choe, M. Ghomi and M. Ritoré, *The relative isoperimetric inequality outside convex domains in R^n*, Calc. Var. 29 (2007), 421–429, DOI10.1007/s00526-006-0027-z, https://newton.kias.re.kr/~choe/CGRrelative8.pdf, proves the sharp half-space comparison, including arbitrary nonsmooth convex obstacles. We verified its general formulation directly in N. Fusco and M. Morini, *Total positive curvature and the equality case in the relative isoperimetric inequality outside convex domains*, Calc. Var. 62 (2023), 102, DOI10.1007/s00526-023-02438-1, actual primary Theorem 1.1 Eq(1.1), p1 https://link.springer.com/content/pdf/10.1007/s00526-023-02438-1.pdf:
if C⊂R^n is closed convex with nonempty interior and E⊂R^n\C is measurable with finite perimeter and finite measure, then
  P(E; R^n\C) ≥ n(ω_n/2)^{1/n} |E|^{(n−1)/n}.            (2)
Here P denotes the De Giorgi relative perimeter; no regularity of ∂C is required. Their new result Theorem1.2 identifies equality even for nonsmooth obstacles, not used below.

## 1. The superlevel set is an exterior isoperimetric competitor

First let f be continuous nonnegative quasiconvex on K. For t>0 put
  C_t={x∈K:f(x)≤t},   E_t={x∈Ω:f(x)>t}.
The set C_t is compact convex, possibly empty, and
  E_t=Ω\C_t.
If t>min_K f and C_t is nonempty, it has nonempty interior: choose a point of strict sublevel (possibly on ∂K), then continuity and density of Ω in K give a strict-sublevel interior point, surrounded by an interior ball of strict sublevel. If t=min f, that single level can be omitted from layer-cake integrals. If t<min_K f, C_t is empty and E_t=Ω. If C_t=K, E_t=∅ and all desired bounds trivial.

When C_t has nonempty interior, K and C_t are convex bodies of finite perimeter. Their difference is a finite-perimeter set (e.g. products/differences of bounded BV indicators). More importantly, on the open set R^n\C_t, the indicator of E_t agrees pointwise with that of Ω, so locality of distributional variation gives
  P(E_t;R^n\C_t)=P(Ω;R^n\C_t)
      =H^{n−1}(∂K\C_t)
      =H^{n−1}({x∈∂K:f(x)>t}).                         (3)
The second equality uses the fact that a full-dimensional compact convex body has Lipschitz boundary and its perimeter measure is surface (Hausdorff) measure on that boundary. In (3) no level-set regularity, transverse intersections, or cancellation of coincident boundary pieces is asserted or needed. All pieces inside/on the closed obstacle are excluded by the relative perimeter.

Apply (2) to E_t; if C_t is empty, ordinary Euclidean isoperimetry gives the same inequality with the stronger coefficient nω_n^{1/n}. Thus for almost every t>0,
  |E_t|^{(n−1)/n} ≤ [2^{1/n}/(nω_n^{1/n})] H^{n−1}(∂K∩{f>t}).    (4)
This is the core estimate; it is not the weaker absolute-perimeter comparison with factor 2.

For the extension to a finite convex f on K with boundary values possibly discontinuous, replace it first by h=max(f,0), which is convex and equals f on the boundary. It is continuous on Ω because a finite convex function is locally Lipschitz on a nonempty open convex domain. Let m=inf_Ω h. For t>m, choose y∈Ω with h(y)<t, and set
  C_t=closure({x∈Ω:h(x)≤t}) in R^n.
The set under the closure is convex, with nonempty interior by interior continuity at y. In Ω its closure is exactly itself, also by continuity. Thus C_t is a compact convex body contained in K, E_t=Ω\C_t is precisely the interior superlevel, and the first two identities in (3) hold. If x∈∂K with h(x)≤t, every point (1−s)x+sy with 0<s≤1 belongs to Ω (because y is interior) and has h<t by convexity. Taking s→0 gives x∈C_t. Therefore ∂K\C_t⊂{h>t} on the boundary, sufficient for (4). If t<m, E_t=Ω and every boundary value h(x) is ≥m: along the segment toward any interior y the convexity inequality forces m≤h(x) upon letting s↓0. Ordinary isoperimetry again gives (4). The one level t=m is omitted. No continuity at the boundary, or density/trace approximation of f, has been used. This proves (4) in the stated possibly discontinuous convex scope.

## 2. Layer-cake trace bound and sharp asymptotic

For nonnegative measurable f on Ω, we use the layer-cake representation f(x)=∫_0^∞ 1_{E_t}(x)dt and Minkowski's integral inequality in L^q, q=n/(n−1)>1. If necessary truncate the t integral at finite T and use monotone convergence. With (4),
  ||f||_q ≤ ∫_0^∞ ||1_{E_t}||_q dt
          = ∫_0^∞ |E_t|^{(n−1)/n} dt
          ≤ [2^{1/n}/(nω_n^{1/n})] ∫_0^∞ H^{n−1}(∂K∩{f>t}) dt
          = [2^{1/n}/(nω_n^{1/n})] ∫_{∂K} f dH^{n−1}.
Tonelli gives the last equality, and if the boundary integral is infinite the upper bound is interpreted as trivial. This proves (1), for h=f_+ in the signed-interior case.

Hölder with the constant one function on Ω now gives
  ∫_Ω f ≤ ∫_Ω f_+ ≤ |Ω|^{1/n} ||f_+||_q
        ≤ [2^{1/n}/(nω_n^{1/n})] |Ω|^{1/n} ∫_{∂K} f,
using f_+=f on ∂K for signed convex f. For nonnegative quasiconvex f the same formula holds directly.

The lower convex bound is attained by choosing the convex function f≡1 on the unit ball. Since |B_n|=ω_n and P(B_n)=nω_n, its (HH) ratio is ω_n/[ω_n^{1/n} nω_n]=1/(nω_n^{1/n}). Thus the ratio of upper and lower universal convex bounds is at most 2^{1/n}=1+O(n^−1), proving the exact asymptotic factor nω_n^{1/n}c̃_n→1. Stirling gives ω_n^{1/n}~sqrt(2πe/n), hence c̃_n~(2πe n)^−1/2. This is a sharp leading asymptotic constant, not only a growth exponent.

## 3. Sharpness in the larger quasiconvex class

Take K={x:|x|≤1, x_n≥0}, the closed unit half ball, and take the continuous nonnegative function
  f_η(x)=min(1,x_n/η),   0<η<1.
It is quasiconvex because its sublevels for 0≤t<1 are intersections of K with the halfspaces x_n≤η t, and at t≥1 the sublevel is all K. It is not convex (the ramp flattens), which is why this exact extremizing family is not a proof of the exact fixed-dimensional convex constant.

As η↓0 it tends to 1 almost everywhere in Ω, and tends to 1 on the hemispherical part of ∂K except the equator, while identically zero on the flat base. By dominated convergence, writing V=|K|=ω_n/2 and S=nω_n/2, we have
  ∫_Ω f_η → V,   ||f_η||_{L^q(Ω)}→V^{(n−1)/n},   ∫_{∂K} f_η→S.
Both ratios
  ||f_η||_q/(∫∂K f_η)
  and (∫_Ω f_η)/(|K|^{1/n}∫∂K f_η)
therefore tend to V^{(n−1)/n}/S=2^{1/n}/(nω_n^{1/n}). The upper bounds above are exact suprema in the continuous quasiconvex class, including all dimensions. The construction does not assert finite-η equality.

## 4. Priority and scope

This proves the asymptotically sharp leading coefficient in the second normalization of Steinerberger §25 (growth/decay clause). It does not determine the exact second convex coefficient at fixed n. It also proves a stronger Sobolev trace estimate and its exact sharp constant for the larger continuous quasiconvex class. The first normalized boundary-mean problem is distinct and prior EulerSolve AIM-ANALYSIS-0032 resolves the convex case; no claim over it. The sharp exterior isoperimetric theorem is explicitly classical input; the transfer here is applying it at each convex sublevel and integrating. Independent current/historical check is required for this transfer and exact quasiconvex trace result. Initial own exact 1808.07794,1905.03216,AIM-ANALYSIS-0032 zero; raw WRS and AIRR no relevant title/source hits. Search found the prior subharmonic constant 1, exact first normalized coefficient, classical exterior isoperimetric theorem, and interval/quasiconvex variants, but no exact second convex asymptotic match. 
