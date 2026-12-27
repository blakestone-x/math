# Exact large-volume tails and all-dimensional affine maximum normalization for Poisson–Delaunay simplices

Additional prior context: Xia–Aïssa, arXiv:1805.01023, Theorem 1, Eqs. (2)–(3), already give all-dimensional ordinary Delaunay simplex volume PDFs and CDFs in Meijer G form. We specialize established laws to explicit sharp tail coefficients and affine maximum normalization, including weighted and conditional deficit laws, and do not claim a new exact volume distribution.

Internally audited prior-derived companion, 2026-12-27. All fixed ambient dimensions d≥2. Two independent mathematical/source audits passed ([A](audit-a.md), [B](audit-b.md)); priority provisional. Uses Otto's prior quantitative Poisson approximation and Gusakova–Thäle's prior exact all-real moments; new target is explicit second-order normalization (including loglog coefficient and constant) and conditional radial/angular deficit law, not a new Poisson approximation theorem.

## Source

Moritz Otto, Poisson approximation of Poisson-driven point processes and extreme values in stochastic geometry, Bernoulli 31 (2025), 30–54, arXiv:2005.10116, direct PDF §5 Theorem 5.1 (physical p.18) proves quantitative TV Poisson approximation for large Delaunay simplex circumcenters above implicit quantile thresholds under regular-extremizer condition. Example 5.2(a) physical p.19 gives the explicit area Gumbel centering log(3γ) in d=2 via a prior Bessel-function tail, and verifies regular-simplex stability in all dimensions for volume. Our result extends that *explicit volume normalizer* to every fixed d. The underlying Poisson limit at quantile thresholds and d=2 maximum itself are not new.

Anna Gusakova and Christoph Thäle, The volume of simplices in high-dimensional Poisson–Delaunay tessellations, Annales Henri Lebesgue 4 (2021), 121–153, arXiv:1909.05589, direct PDF Thm2.3 (physical p.6), Cor2.4 (p.7), Thm2.5 and spherical moment formula S(n,n,s) (pp.7–8), establish scale/shape factorization and exact all-real volume moments for every fixed volume bias μ>-2. The sphere formula follows from earlier beta simplex integrals (their reference 26 Prop2.8), and integer moments previously known. Here take the large moment order at *fixed* d, then do an elementary Mellin-to-Laplace comparison and Gamma mixture. No claim of a new moment formula or high-dimensional CLT.

## Main results

Let κ=κ_d unit-ball volume, σ surface area measure on S^{d-1}, and
\[
 v_d=\frac{(d+1)^{(d+1)/2}}{d!\,d^{d/2}},\quad
 a_d=\frac{(d-1)(d+2)}4,\quad
 A_d=\frac{d(d-1)}2,\quad
 b_d=d-1-a_d=-\frac{(d-1)(d-2)}4.
\]
Here v_d is the maximal volume of a simplex inscribed in the unit sphere. Define
\[
 C_d^{\rm sph}=
 \frac{2^{d+1+a_d}\pi^{d(d+1)/2}}
 {\sqrt{2\pi}\prod_{i=1}^d\Gamma(i/2)}
 \left(\frac{d+1}{d}\right)^{A_d-1/2},
 \qquad
 K_d=\frac{v_d C_d^{\rm sph}}{d(d+1)\kappa_d^d}.
\tag{1}
\]
All constants are positive and explicit.

For fixed intensity γ>0 and volume-bias index μ>-2, let Z_{μ,γ} be the Gusakova–Thäle typical Poisson–Delaunay simplex, biased by volume^{μ+1}; μ=−1 is the ordinary typical simplex, μ=0 volume-weighted. Let V=|Z_{μ,γ}|, R its circumradius and H=V/(v_d R^d)∈(0,1] its relative unit-radius volume (a pure shape functional). Define
\[
 T=\frac{\gamma\kappa_d}{v_d}V,\quad
 S_d(s)=\int_{(S^{d-1})^{d+1}}|\operatorname{conv}(u_0,\ldots,u_d)|^s\,d\sigma^{d+1}(u),
 \quad
 D_{d,\mu}=\frac{v_d^{\mu+2}C_d^{\rm sph}}{S_d(\mu+2)}.
\]
Then
\[
 \boxed{P(T>t)\sim
 \frac{D_{d,\mu}}{\Gamma(d+\mu+1)}\,t^{d+\mu-a_d}e^{-t}}
 \quad(t\to\infty).
\tag{2}
\]
Every constant on right is explicit via (1) and formula (5) below.

A stronger joint conditional limit gives the radial inefficiency at large volume:
\[
 \left(T-t,\ t(H^{-1}-1)\ \middle|\ T>t\right)
 \ \Rightarrow\ (\mathsf E,\mathsf G),
\tag{3}
\]
where \mathsf E∼Exp(1), \mathsf G∼Gamma(a_d, rate 1) independent. One may replace t(H^{-1}-1) by t(1−H) in (3). Also γκ R^d−t conditionally converges to \mathsf E+\mathsf G, the Gamma(a_d+1, rate1) law. This is a single shape-deficit statistic and not a full angular shape process statement.

For a compact W⊂R^d with Lebesgue volume1, let M_γ be the maximum d-volume of Delaunay simplices with circumsphere center in W in the stationary PPP of intensity γ. Set M=0 for no such cell. Then
\[
 \boxed{\frac{\gamma\kappa_d}{v_d}M_\gamma
       -\log\gamma-b_d\log\log\gamma-\log K_d
       \ \Rightarrow\ \mathrm{Gumbel}.}
\tag{4}
\]
For any fixed real mark level z, Delaunay circumcenters with the affine normalized size above z converge as a spatial point process on W to a PPP of intensity e^{-z} times Lebesgue, in fact TV under Otto theorem and vanishing threshold mismatch. No assertion here of the full joint marked process across all levels or a rate of convergence for (4). For W of arbitrary positive compact-set volume, limiting CDF exp(−|W|e^{-z}), or center by adding log|W|. Equivalent fixed intensity1 expanding-volume observation follows by scaling. Raw ratio M_γ/[v_d log γ/(γκ)]→1 in every finite positive moment and in L^p for p>0. No centered-moment convergence claim.

## 1. Prior spherical moment formula and its fixed-d large-order asymptotic

For d≥2, the exact spherical moment formula in Gusakova–Thäle 1909.05589 direct p.8 (before Eq.(4)) is
\[
 S_d(s)=
 \frac{2^{d+1}\pi^{d(d+1)/2}\,
 \Gamma(A_d+(d+1)s/2)}
 {(d!)^s\,\Gamma(A_d+ds/2)\,
 \Gamma(d/2+s/2)^{d+1}}
 \prod_{i=1}^d \frac{\Gamma(i/2+s/2)}{\Gamma(i/2)}
 \qquad(s\ge0).
\tag{5}
\]
σ here is spherical surface area measure, not probability, as confirmed by substituting s=0: S_d(0)=(dκ)^{d+1}. This distinction is important for the constant in (4).

Recall the elementary maximal volume identity: assemble columns (1, sqrt(d)u_i) as a square (d+1)×(d+1) matrix. Its determinant absolute value equals d^{d/2} d! Δ(u), where Δ=volume. Each column has length sqrt(d+1); Hadamard gives Δ≤v_d with equality exactly when u_i·u_j=−1/d for i≠j, i.e., regular simplex. The known regular-simplex extremizer and stability needed for Otto are already prior.

We claim
\[
 \boxed{S_d(s)\sim v_d^s C_d^{\rm sph}\,s^{-a_d}}
 \quad(s\to\infty).
\tag{6}
\]
To verify the constant without a Hessian computation, use Stirling for fixed a>0,b real:
\[
 \Gamma(as+b)=
 \sqrt{2\pi}\,e^{-as}(as)^{as+b-1/2}(1+O_{a,b}(s^{-1})).
\]
In (5) the signed linear slopes sum ((d+1)/2)−d/2−(d+1)/2+d/2=0, so e^{−as} and s^{as} factors cancel. Here there are d+1 equal-slope factors from denominator \Gamma(d/2+s/2)^{d+1}, and d from numerator product. The exponential base remaining is
\[
 \frac{((d+1)/2)^{(d+1)/2}}{d!\,(d/2)^{d/2}(1/2)^{1/2}}
 =v_d.
\]
The signed powers b−1/2 from the two A_d-shifted terms cancel. From the equal slope 1/2 terms the sum is
\[
 -(d+1)(d/2-1/2)+\sum_{i=1}^d(i/2-1/2)
 =-(d-1)(d+2)/4=-a_d.
\]
Their corresponding slope factors give (1/2)^{-a_d}=2^{a_d}; the A_d pair contributes ((d+1)/d)^{A_d-1/2}. The count of Gamma square-root prefactors is 1−1−(d+1)+d=−1, giving (2π)^−1/2. Multiplying the fixed constants yields exactly C_d^{sph} in (1). In fact the relative error in (6) is O_d(1/s); we only need asymptotic equivalence.

## 2. Shape Laplace and Gamma scale tilt, all weighted laws

Gusakova–Thäle Thm2.3/Cor2.4 give the exact independent radius/shape model. If N=d+\mu+1>0, then \mathsf R=γκ R^d∼Gamma(N,1). Independently the ordered angular tuple u has law with density Δ(u)^{\mu+2}/S_d(\mu+2) with respect to σ^{d+1}. One may order vertices by an independent uniform permutation; all observables here are symmetric. Thus H=Δ(u)/v_d, and T=\mathsf R H. In particular for s≥0,
\[
 E[H^s]=v_d^{-s}\frac{S_d(s+\mu+2)}{S_d(\mu+2)}
 \sim D_{d,\mu}\,s^{-a_d}.
\tag{7}
\]
Under this shape law positive volume a.s. follows since product sphere area has degeneracies of measure zero, and regular maxima are null. Fixed μ>-2 ensures the angular weight nonnegative and integrable, and N>0.

Put Y=H^{-1}-1≥0. We obtain
\[
 E[e^{-tY}]\sim D_{d,\mu}\,t^{-a_d}.
\tag{8}
\]
An elementary proof avoids an imported Tauberian theorem. Since H=(1+Y)^{-1}, (7) is E[(1+Y)^{-s}]∼D s^-a. For any fixed δ>0, on Y≤δ one has log(1+Y)≤Y≤(1+δ)log(1+Y). Therefore
\[
 (1+Y)^{-(1+\delta)t}\le e^{-tY}\le(1+Y)^{-t}
 \quad(Y\le\delta).
\]
The excluded Y>δ contributions to all three expectations are exponentially small as t→∞ (bounded by e^{-tδ} or (1+δ)^{-t}). Multiply by t^{a_d} and apply (7), obtaining bounds between D(1+δ)^{-a_d} and D; send δ↓0. This proves (8). The same reasoning shows for every fixed r>0 and any fixed real p,
\[
 E[(1+Y)^p e^{-r tY}]\sim D_{d,\mu}(rt)^{-a_d}.
\tag{9}
\]
Indeed near 0 the multiplier tends uniformly to1 as δ↓0, and on Y>δ its absolute value after exponential damping is bounded by O(e^{−r tδ/2}) for large t (since a fixed power is dominated by e^{r tY/2}). For fixed r and bounded extra shifts in the exponential, same conclusion, either sandwich or absorb shifts into r±ε. 

The Gamma tail for shape N and rate1 satisfies
\[
 P(\mathsf R>s)=\frac{s^{N-1}e^{-s}}{\Gamma(N)}(1+O_N(s^{-1}))
\]
uniformly for s≥t as t→∞. For completeness, substitution u=s+w into the Gamma tail integral gives ∫_0∞e^{-w}(1+w/s)^{N-1}dw, equal 1+O_N(1/s) by mean value and integrable domination for s≥1. Conditioning on H and taking s=t(1+Y), which is always ≥t, gives
\[
 P(T>t)
 =\frac{t^{N-1}e^{-t}}{\Gamma(N)}
 E[(1+Y)^{N-1}e^{-tY}](1+O_N(t^{-1})).
\]
Use (9) with r=1,p=N−1; this is exactly (2). Uniformity in γ is immediate after the scale T, whose law is independent of γ. No uniformity as μ,d vary is claimed.

For conditional law (3), for h≥0 and s≥0 apply the same computation:
\[
 \frac{E[e^{-s tY}\,1_{\{T>t+h\}}]}{P(T>t)}
 \longrightarrow e^{-h}(1+s)^{-a_d}.
\tag{10}
\]
Indeed replace threshold t by t+h inside the Gamma tail and damping coefficient by (1+s)t+h, use (9) and t+h∼t; outside prefactor tends e^{-h}. At h=0 this is Laplace-transform convergence of tY conditional on T>t to Gamma(a_d,1); at s=0 exponential overshoot. The two coordinates are tight by marginal convergence (Laplace continuity theorem for nonnegative random variables). Equation (10) identifies each subsequential joint limit: at every h≥0 the first marginal has no atom, and Laplace transforms in second coordinate determine the finite measure obtained by restricting first coordinate to (h,∞); their factorization gives independence on generating rectangles. Thus (3). Since tY tight and Y≥0, Y→0 conditionally and \(t(1-H)=tY/(1+Y)\) differs from tY by o_P(1). Also \mathsf R=T(1+Y), hence \mathsf R−t=(T−t)+(T/t)(tY)→\mathsf E+\mathsf G because T/t→1 conditionally. This proves the additional joint statements. Weighted typical biases influence the tail amplitude and polynomial power, but not the limiting volume-deficit gamma shape a_d at a large threshold.

## 3. Conversion from ordinary typical-cell tail to spatial intensity

Let β_d denote the ordinary Delaunay cell-center intensity at unit PPP intensity, so it equals γβ_d at intensity γ, as in Otto Eq.(5.2)–(5.4). By Mecke and the spherical Blaschke–Petkantschin formula (Otto Eq.(5.8) physical p.19 uses probability σ_0), its exact value in our area-measure notation is
\[
 \boxed{\beta_d=\frac{\Gamma(d)S_d(1)}
             {d(d+1)\kappa_d^d}.}
\tag{11}
\]
To check, the Euclidean tuple integral decomposes into center z, radius r, angular variables u with Jacobian d! r^{d^2−1} Δ(u) relative to dσ^{d+1}dr dz (equivalent to Otto's d!(dκ)^{d+1} for probability σ_0). Ordered-tuple count divided by (d+1)!, void of r-ball contributes e^{−γκ r^d}, and Mecke contributes γ^{d+1}. With center in unit-volume W and no size threshold, integral of r^{d^2−1}e^{−γκ r^d} is Γ(d)/(d(γκ)^d). Hence intensity γ times (11). This derivation uses no assumption that a circumcenter lies inside its simplex, all centers counted as specified by Otto.

For the ordinary typical simplex μ=−1, N=d, (2) gives
\[
 P\left(\frac{\gamma\kappa}{v_d}V>t\right)
 \sim \frac{v_d C_d^{\rm sph}}{S_d(1)\Gamma(d)}
       t^{b_d}e^{-t}.
\]
Multiplying by γβ_d yields
\[
 \gamma\beta_d P(T>t)\sim\gamma K_d\, t^{b_d}e^{-t},
\tag{12}
\]
where S_d(1),Γ(d) cancel exactly. This is the reason the maximum centering constant has the compact expression (1).

For d=2, S_2(1)=12π² from (5), β_2=2, v_2=3sqrt(3)/4, a_2=1, b_2=0. Formula (1) gives C_2^{sph}=8sqrt(3)π² and K_2=3. Thus the ordinary typical-cell tail is (3/2)e^{-t}, and cell-center spatial expected exceedance intensity is 3γ e^{-t}. Exactly Otto's d=2 final center log(3γ), including its factor 3, is recovered. His Example 5.2(a) intermediate display states γP→c at threshold log(3γ/c), but the resulting literal γP limit is c/2 by his own Bessel tail and β_2=2; the quantile intensity required in Eq.(5.3) is γβ_2P→c, so the final d=2 maximum formula is correct. This normalization clarification is not claimed as an accepted erratum.

## 4. Apply Otto's prior quantile approximation to the explicit affine levels

Define
\[
 b_\gamma=\log\gamma+b_d\log\log\gamma+\log K_d.
\]
For fixed z, put t=b_γ+z. Then t∼logγ and (12) gives γβ_d P(T>t)→e^{-z}. Otto Theorem5.1 with Σ=volume applies because the extremal simplices are regular and the requisite positive stability is verified explicitly in his Example5.2(a) via prior volume inequality (indeed quadratic deficit stability). Thus Delaunay circumcenters above the exact *implicit* quantile with target c=e^{-z} in fixed compact W converge in total variation of point processes to the PPP intensity c in W. 

The explicit threshold in (4) has expectation tending to c|W| by (12). The exact quantile threshold has expectation equal to c|W| by Otto Eq.(5.3)–(5.4). Both threshold processes can be constructed on the same PPP, and one is contained in the other because thresholds are deterministic and ordered. The expected number of differing points is precisely the absolute difference of the two total means, tending to zero. Hence their laws in TV differ by o(1) under this coupling. This transfers the prior quantile Poisson limit to the explicit affine levels for every fixed z; in particular probability no exceedance tends exp(−|W|e^{-z}), proving (4). We do not infer a full jointly marked PPP merely from these separate single-level limits.

For raw moments, let T_max=γκ M_γ/v_d. The Gumbel convergence gives T_max/logγ→1 in probability. Union/first moment bound P(T_max>x logγ)≤γβ_d|W|P(T>x logγ), and (2) implies P(T>s)≤C e^{-s/2} for sufficiently large s. Thus for x≥4 and γ large this bound is ≤C' γ^{1-x/2}, uniformly exponential in x. Uniform integrability of all positive powers follows, so raw ratio moments and L^p distances converge for every finite p>0 as stated. No centered-moment convergence is inferred from the prior TV bound, whose constants may depend on quantile level.

## 5. Prior and claim scope

* Exact primary Otto §5 Theorem 5.1/Example5.2(a) already has all-d *implicit quantile* maximum Poisson, explicit d2 log3γ Gumbel. This manuscript is the explicit all-d normalizer and marginal/conditional fixed-d sharp tail derived using exact moment formulas, not a claim to reprove or first discover his maximum distribution principle.
* Gusakova–Thäle arXiv1909.05589 Thm2.3–2.5 and S(d,d,s) formula, plus preceding random beta-simplex moment literature (their cited [26]), are essential prior. We use them directly; no new exact moment formula. The fixed-d large-order Mellin asymptotic and large-threshold tails/deficit are distinct from their d→∞ log-volume CLT and weighted-moment results. For d2 ordinary exact tail and Gumbel were already known; we recover their constants.
* The published related β-Delaunay tail results (ALEA 19 (2022), 23–50, Theorem3.5) give logarithmic large-volume asymptotics for their β models, distinct from the sharp polynomial+constant here. No claim of priority over all β-Delaunay literature; our theorem is classical Poisson–Delaunay only.
* Current conventional targeted queries on all-dimensional largest Delaunay simplex volume Gumbel, loglog correction, exact large-volume tails surfaced chiefly Otto, high-dimensional typical volume and older large-shape theorems, not all-fixed-d constants. Live repo exact Otto arXiv2005.10116 returned zero before writing; fresh broad title and exact arithmetic source checks still required. No external acceptance or novelty certification. This is the Delaunay volume program distinct from the Voronoi intrinsic-volume/diameter affine laws; Dirichlet-Voronoi flower and facets are not used here.
