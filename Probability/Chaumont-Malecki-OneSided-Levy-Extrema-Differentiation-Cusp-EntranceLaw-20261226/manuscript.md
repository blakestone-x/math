# Differentiating spectrally one-sided Lévy extrema, a smooth-transition cusp obstruction, and the time-domain entrance law

**Post-audit status (December 26, 2026):** Mathematical proof completed two independent cold checks, [geometry-audit.md](geometry-audit.md) and [independent-audit.md](independent-audit.md). Pre-status proof SHA-256 239f860f285176fb50b7e0398d2865cefc5a613e19ac46355630109644afab28. Candidate wording below describes prior audit status and is superseded for internal mathematical review only. External verification and first-priority status remain outstanding. [Priority review](priority-screen.md).

Candidate, 26 December 2026. Primary source Loïc Chaumont and Jacek Małecki, *Short proofs in extrema of spectrally one sided Lévy processes*, Electron. Commun. Probab. 23 (2018), paper 55, DOI 10.1214/18-ECP163, arXiv:1804.06371v2 https://arxiv.org/html/1804.06371v2. Section 3 after Eq(3.9) explicitly asks for conditions permitting differentiation of the extremum tails (3.6), (3.7), (3.9). The final paragraph following Eq(3.14) asks for an expression of the entrance density q*_t(x) in terms of the ordinary transition density p_t(x). We establish broad sufficient conditions and a counterexample to unrestricted pointwise differentiation under the source's absolute-continuity assumptions, and derive a general time-domain entrance-law formula in weak measure sense (continuous pointwise density under the sufficient conditions). These answer two related source gaps, not a claim of a necessary-and-sufficient regularity criterion or an all-point formula for arbitrary rough transitions.

The source's tail identities, Kendall identity and joint excursion factorization are prior; we use them directly. Classical scale-function/resolvent fluctuation identities already encode the Laplace-domain entrance law (see Kuznetsov–Kyprianou–Rivero, *The theory of scale functions for spectrally negative Lévy processes*, 2012, arXiv:1104.1280; no claim of novelty for Wiener–Hopf or scale-function transforms). The same authors' later *The Entrance Law of the Excursion Measure of the Reflected Process for Some Classes of Lévy Processes*, Acta Appl. Math. 169 (2020), 59–77, author PDF https://chaumont.pages.math.cnrs.fr/rpdfiles/cm3.pdf, develops Laplace integral laws for symmetric subclasses and stable cases; explicitly excludes spectrally one-sided processes from its final stable theorem, citing the 2018 joint law. Conventional exact author/title/entrance law/differentiation and indexed specialist source checks retrieved these related sources, not an exact overlap with the time-domain formula and cusp. Live repository queried 1804.06371 and author-topic at selection/freeze, no match. Prior coverage provisional, no settled originality or external acceptance claim.

## 1. Source conventions and a factor correction

Let X be a real spectrally positive Lévy process starting at 0, not a subordinator (source §3(i)). Assume each X_t has an absolutely continuous law p_t(x) dx (source §3(ii)). Write M_t=sup_{0≤s≤t}X_s and I_t=−inf_{0≤s≤t}X_s, both nonnegative. Let ψ(u)=−log E exp(iu X_1), Reψ≥0; let κ_X(z)=log E exp(z X_1) for real z where finite, always finite for z≤0 because jumps nonnegative. The downward first passage process T_x=inf{s:X_s=−x} is a possibly killed subordinator indexed by x≥0. Write its exponent Φ(λ), so E[e^{−λ T_x};T_x<∞]=e^{−xΦ(λ)} (Φ is the largest inverse root of θ↦κ_X(−θ) at λ≥0). Let (k,d,Π) be its killing, drift and Lévy measure:
 Φ(λ)=k+dλ+∫_{(0,∞)}(1−e^{−λr})Π(dr), ∫(1∧r)Π(dr)<∞.

The source Eq(2.12) (Kendall) implies ∫₀∞e^{−λs}(x/s)p_s(−x)ds=e^{−xΦ(λ)} in the usual density version. Its Eq(3.9) is
 P(I_t>x)=∫₀^t (x/s)p_s(−x)ds.                                      (1)
Equation (3.7) is
 P(M_t>x)=P(X_t>x)+∫₀^t w_t(r)p_r(x)dr,
 w_t(r)=E[X_{t−r}^-]/(t−r).                                        (2)
The source Eq(3.6) literally omits the factor x in the integral. Integrating its Eq(3.2) over z≥−x and adding the terminal tail gives the corrected identity
 P(I_t>x)=P(X_t<−x)+∫₀^t P(X_{t−s}>0)(x/s)p_s(−x)ds.               (3)
This is an algebraic factor correction at the verified v2 source, no claim of an accepted erratum. Equations (1),(2) suffice below.

## 2. Broad sufficient conditions and the exact differentiated formulas

Assume additionally a positive high-frequency power lower bound

 Reψ(u)≥c |u|^α for |u|≥U, some c>0, α>0.                           (H)

All transition densities then have smooth Fourier-inversion versions in x for t>0 and are jointly smooth for t>0: the Fourier integrand differentiated in x and t remains integrable locally in t because |ψ(u)|≤C(1+u²) by the Lévy–Khintchine formula. For the supremum density assume also

 ∫_{|u|≥U} |u|/(1+Reψ(u))² du<∞.                                   (J)

In particular (H) with α>1 implies (J), covering a nonzero Gaussian coefficient and numerous pure-jump stable-like models. Condition (J) allows some critical growth beyond a pure power α>1.

**Theorem A.** Under (H), I_t has a smooth density on (0,∞), for every t>0, given by
 f_{I_t}(x)=∫₀^t [x p'_s(−x)−p_s(−x)] ds/s.                         (4)
Under (H)+(J), M_t has a continuous density on (0,∞), for every t>0, given by
 f_{M_t}(x)=p_t(x)−∫₀^t w_t(r)p'_r(x)dr.                            (5)
All integrals converge absolutely uniformly on compact subsets of x>0; pointwise differentiation of (3) is also justified, and the source joint laws (3.2),(3.3) may be differentiated on the open interiors x>0,z>−x and x>max(0,z), respectively. The possible atom at M_t=0 for bounded-variation processes is not included in the density.

### Proof: shifted Fourier smoothing and local integrability

Write ν for the Lévy measure on (0,∞). For δ>0, split X=Y+J_δ, where J_δ is independent positive compound Poisson of jumps >δ and Y has bounded positive jumps at most δ. The exponent real part of Y satisfies Reψ_Y≥Reψ−2ν((δ,∞)), hence the same high-frequency power lower bound with perhaps changed constants. The normal drift in Y is arbitrary finite. For real θ, exponential tilting of Y at time r,
 q_{r,θ}(x)=e^{θx−rκ_Y(θ)}p_r^Y(x),
 is the transition density of a Lévy process with same Gaussian coefficient and measure e^{θv}ν(dv) on v≤δ. Thus its exponent real part is ≥Reψ_Y for θ≥0, and ≥e^{−|θ|δ}Reψ_Y for θ≤0. Fourier inversion yields for every integer j≥0, with constants independent of θ and 0<r≤1,
 ||∂_x^j q_{r,θ}||∞≤C_j (r e^{−|θ|δ})^{−(j+1)/α}
for θ≤0; for θ≥0 replace r e^{−|θ|δ} by r. Indeed integrate |u|^j exp(−c r e^{−|θ|δ}|u|^α) outside fixed U; finite low frequencies contribute a constant.

Fix a compact interval x∈[η,B]⊂(0,∞) and an arbitrary derivative order j and M>0. For positive x and the no-large-jump process Y, take θ=K log(1/r), K large enough that Kη>(j+1)/α+M+2. Then choose δ>0 sufficiently small that Kδ<1/2. By Taylor's formula in the Lévy–Khintchine exponent,
 κ_Y(θ)≤C_δ(|θ|+θ² e^{δ|θ|})
for θ≥0. Consequently rκ_Y(θ)=o(1). Differentiating p_r^Y=e^{−θx+rκ_Y}q_{r,θ} produces at most a polynomial log(1/r)^j loss and gives uniformly
 sup_{x∈[η,B]}|∂_x^j p_r^Y(x)|=O(r^M).                          (6)
No uniformity in δ as δ→0 is claimed.

For the negative side, perform negative tilt on full X, θ=−K log(1/r). Since jumps are positive, this tilt exists; κ_X(−v)≤C(v+v²) for v≥1, from bounded small-jump second moment and the nonpositive contribution of jumps >1. Real tilted exponent ≥e^{−|θ|δ}(Reψ−2ν((δ,∞))), by keeping only jumps ≤δ and Gaussian coefficient. Thus the Fourier derivative bound is C_j r^{−(1+Kδ)(j+1)/α}. Choose δ with δ(j+1)/α<η/2, and K large with Kη/2>(j+1)/α+M+2. The negative-side density factor e^{−θ(-x)}=r^{Kx} gives
 sup_{x∈[η,B]}|∂_x^j p_r(−x)|=O(r^M).                            (7)
Again polynomial logarithms absorbed by strict exponent margin.

This proves arbitrary differentiation under the integral in (1), using ordinary Fourier smoothness for r bounded below. The source (3) time factor P(X_{t−s}>0) bounded by1 causes no additional issue.

For the supremum derivative, return to X=Y+J_δ with δ chosen as in (6) for j=1. Condition on whether J_δ(r) vanishes. On no jump use (6). On its complement (probability O_δ(r)), convolution with a subprobability measure bounds derivative by
 O_δ(r) ||p_r^{Yprime}||∞≤C_δ r∫_{mathbb R}|u|e^{−rReψ(u)}du,   (8)
where the bounded difference in exponents gives a harmless e^{C_δ r}. The right side is time-integrable for r∈(0,1) by Tonelli and (J), since ∫₀^1 r e^{-r A}dr≤C/(1+A)². In particular if (H) holds with α>1, it is O(r^{1−2/α}). Uniformly on compact positive x, p'_r(x) is therefore time-integrable at 0.

At the other time endpoint, w_t(r)≤C[(t−r)^−1/2+1]: split off jumps >1, which only increase X, and the remaining finite-second-moment Lévy process has negative expectation part bounded by C(s+√s) at s=t−r. Thus w_t integrable near r=t, while p'_r uniformly bounded in x as r stays bounded away0. Near r=0 w_t bounded by same estimate. The uniform derivative bounds justify differentiating (2) by dominated convergence, proving (5) with continuous right side. For the joint laws (3.2),(3.3), at the s=0 endpoint the negative argument is uniformly bounded away0 on compact interior subsets in (x,z), so (7) controls all negative-density derivatives and s^-1 factor; at s=t the positive argument is uniformly away0, and (6),(8) control positive derivative. The undifferentiated positive density is time-integrable too, by the same reasoning with |u| replaced by 1 in (8), using (J) outside |u|≥1 and bounded low frequencies. This justifies the claimed joint differentiation. ∎

## 3. Smooth marginal counterexample: the positive supremum tail has an actual cusp

Fix α∈(2/3,1), c,a,ℓ>0. Let S be a positive α-stable subordinator with E e^{−vS_t}=e^{−t v^α}, and independent N Poisson of rate ℓ. Put
 X_t=S_t−ct+aN_t.

This is spectrally positive of bounded variation, downward drift −c, not a subordinator. Its transition densities are C∞ for every t>0 because Reψ(u)≥cos(πα/2)|u|^α. Nevertheless for every fixed t>0, the survival function P(M_t>x) is not differentiable at x=a; the difference between its right and left derivative there equals
 ℓ E[X_t^-]/(t c²)>0.                                             (9)
Thus smooth marginal densities alone do not justify the unrestricted pointwise differentiation asked in the source.

**Proof.** The exponent is
 ψ(u)=ψ₀(u)+ℓ(1−e^{iau}), ψ₀(u)=icu+(-iu)^α,
 principal complex power. Let W(r)=w_t(r) on 0<r<t and zero otherwise, and G(x)=∫₀^t w_t(r)p_r(x)dr as an L¹ function on R. Here 0≤w_t≤c since X_s≥−cs. The function W is smooth near r=0 from the right: for s near fixed t, E X_s^- is ∫_{-2ct}^0(-x)p_s(x)dx (shrink neighborhood of t if needed) and all time derivatives under the integral valid by exponential Fourier decay. Write W(r)=w₀+w₁r+O(r²) near 0, w₀=E X_t^-/t>0. Strict positivity because N_t=0 has positive probability and P(S_t<ct)>0; otherwise its Laplace transform e^{-tv^α}≤e^{-ctv} for all v>0, impossible at large v.

Use Fourier convention hat G(u)=∫e^{iux}G(x)dx. Fubini gives hat G(u)=∫₀∞W(r)e^{-rψ(u)}dr. Subtract W_approx(r)=w₀e^{-r}+(w₀+w₁)r e^{-r}. The difference O(r²) near0 and integrable bounded tail yields
 hat G(u)= w₀/(1+ψ(u))+(w₀+w₁)/(1+ψ(u))² + R(u),
 R(u)=O(|u|^{-3α}) as |u|→∞.
The bound uses ∫₀∞r² e^{-r C |u|^α}dr=O(|u|^{-3α}), with exponentially small away-zero contribution. R bounded on finite frequencies. Since 3α>2, both R and uR integrable, its inverse Fourier transform is C¹.

Set Q(u)=1+ℓ+ψ₀(u); 1+ψ=Q−ℓe^{iau}. For large |u|, |Q| and |Q−ℓe^{iau}|≥c'|u| because α<1 and c>0. Resolvent expansion gives
 (1+ψ)^−1 = Q^−1+ℓe^{iau} Q^−2+O(|u|^-3),
 (1+ψ)^−2 = Q^−2+O(|u|^-3).
All differences are bounded on compact frequencies (real parts of these denominators at least1). Also
 Q^−2−(1+ℓ+icu)^−2=O(|u|^{α−3}),
by difference-of-squares and |ψ₀−icu|=|u|^α. Every remainder has integrable Fourier transform and integrable first Fourier multiplier u times it, since α<1. It follows that, modulo a C¹ function, near x=a
 G = w₀ F^{-1}(Q^−1)+(w₀+w₁)F^{-1}(Q^−2)
       +ℓw₀ F^{-1}[e^{iau}(1+ℓ+icu)^−2].

The first two inverse transforms are smooth away x=0. Self-contained justification: use a C∞ high-frequency cutoff supported |u|≥1, and note that ∂_u^m (Q^−j)=O(|u|^{-j-m}) for each j=1,2 and integer m≥0, by explicit derivatives of (-iu)^α on both half-lines and reciprocal differentiation. The compact-frequency complement is integrable with every power multiplier and hence smooth in x. On high frequencies, the inverse transform of (−iu)^k Q^−j cut off is distributionally smooth for x≠0 by repeated integration by parts: take m>k+1, making its mth frequency derivative absolutely integrable, and divide by (ix)^m. Each fixed k therefore has a continuous derivative representative on x≠0; this yields C∞ there. This argument also applies if the uncut resolvent inverse is initially interpreted only as a tempered distribution.

For the shifted last term the inverse is elementary:
 F^{-1}[(1+ℓ+icu)^−2](y)=(-y)c^{-2} e^{(1+ℓ)y/c} 1{y<0},
obtained by integrating the exponential density's time gamma convolution. The factor e^{iau} shifts y=x−a. This continuous function has left derivative −1/c² and right derivative0 at y=0. Thus near x=a, G is equal almost everywhere to a continuous function with one-sided derivatives whose right-minus-left equals ℓw₀/c². The terminal tail P(X_t>x) is smooth. By (2) the maximum tail agrees almost everywhere with that continuous representative, and right continuity of a survival function P(M_t>x) implies equality everywhere on the neighborhood. Its derivatives therefore differ as (9). ∎

The example obeys source hypotheses (i),(ii); bounded variation permits an atom at 0, but the obstruction is at strictly positive a. We claim nonexistence of the classical derivative at that point, not failure of absolute continuity of the positive supremum distribution, nor a universal obstruction under (H)+(J).

## 4. Exact entrance law as a time-domain first-passage operator

Use the source normalization q_t(x)= (x/t)p_t(−x) for x>0, Eq(3.11), and q*_t(dx) for the entrance measure of excursions of X reflected at its infimum, Eq(3.13). For every t>0 the latter is finite and absolutely continuous under the source assumptions (as source states citing Chaumont 2013).

**Theorem B.** For every X satisfying only source hypotheses (i),(ii), each g∈C_c∞((0,∞)) extended by zero to R, and every t>0, put F_g(t)=E g(X_t). Then
 ∫ g(x)q*_t(dx)
 = F_{g'}(t)+k F_g(t)+d (d/dt)F_g(t)
   +∫_{(0,∞)} [F_g(t)−1{r<t}F_g(t−r)]Π(dr).                     (10)

Here (k,d,Π) is the actual downward first-passage subordinator triplet defined above. In particular all terms are given by the ordinary marginal laws p_t and the first-passage exponent Φ determined by the original Lévy exponent. The Lévy measure Π can alternatively be recovered from Kendall:
 Π(dr)=lim_{x↓0} p_r(−x) dr/r in the vague/distributional sense on r>0, as x^{-1} Law(T_x) on finite r>0 tends vaguely to the Lévy measure. No assertion of a pointwise limit of p_r(-x) without regularity is needed.

If (H) holds with α>1 (a sufficient condition for (J)), there is a continuous density version on t>0,x>0:
 q*_t(x)=−p'_t(x)+k p_t(x)+d ∂_t p_t(x)
       +∫_{(0,∞)}[p_t(x)−1{r<t}p_{t−r}(x)]Π(dr).               (11)
For x>0 the density p_0(x) in the integrand is interpreted as zero. Formula (11) is a time-domain expression, not solely an implicit joint-density convolution. For rough marginal laws, (10) is the exact weak formula; no claim that (11) is pointwise everywhere.

**Proof.** Fix λ>0, write u_λ(x)=∫₀∞e^{-λt}p_t(x)dt and v_λ(dx)=∫₀∞e^{-λt}q*_t(dx)dt as locally finite measures. Local finiteness follows also from the excursion lifetime measure: ∫₀∞e^{-λt}n*(ζ>t)dt finite by the defining inverse-local-time subordinator Lévy integrability. By Kendall,
 ∫₀∞e^{-λs}q_s(w)ds=e^{-wΦ(λ)} for w>0.
The source joint excursion Eq(3.13) says that on x>max(0,z), the law of (M_t,X_t) is
 ∫₀^t q*_s(dx) q_{t−s}(x−z) ds dz.
Taking its time Laplace transform gives e^{−(x−z)Φ(λ)} v_λ(dx) dz by Tonelli, using the known q Laplace transform. The Laplace transform of the source's joint survival Eq(3.3), on the same interior, is u_λ(x)e^{−(x−z)Φ(λ)} by the same convolution. The joint law is the negative derivative in x of its survival distribution at fixed z (distributional derivative, no regularity assumption). Hence on the interior
 e^{−(x−z)Φ}v_λ(dx)dz = −D_x[u_λ(x)e^{−(x−z)Φ}]dz.
Multiplying by the smooth positive reciprocal and using the product rule for distributions gives
 v_λ(dx)=Φ(λ)u_λ(x)dx−D_xu_λ.                                  (12)
To justify eliminating z, test against any compact x-support in (0,∞) and a fixed smooth z test of integral1 supported strictly below its minimum, after multiplication by the reciprocal. This remains entirely inside the open region. Since v_λ has a density by source marginal AC, the equation even implies u_λ∈W^{1,1}_loc(0,∞). This also recovers the classical one-sided fluctuation resolvent identity; the important next step is an actual time formula.

For g as in the theorem, pairing (12) yields
 ∫₀∞e^{-λt} q*_t(g)dt=Φ(λ)∫₀∞e^{-λt}F_g(t)dt
                          +∫₀∞e^{-λt}F_{g'}(t)dt.
The Lévy semigroup generator on C_c∞(R) is the Lévy–Khintchine integro-differential operator with bounded continuous value Lg, by Taylor at small jumps and bounded g for big jumps. Dynkin's formula and stochastic continuity give F_g continuously differentiable with bounded derivative E[Lg(X_t)], hence globally bounded Lipschitz; F_g(0)=g(0)=0. Extend it by zero to negative times while preserving Lipschitz continuity. The integral ΔF=∫[F_g(t)−F_g(t−r)]Π(dr), with that extension, is absolutely convergent and continuous in t: integrand bounded by C min(r,1), and Lévy measure integrates that bound. Fubini in its Laplace transform is justified by same bound times e^{-λt}, giving ∫(1−e^{-λr})Π(dr) times the transform of F_g. Integration by parts gives transform of F'_g equal λ times transform F_g, initial value zero. This proves that the right side of (10) has the transform of q*_t(g). Uniqueness for locally integrable time functions with these transforms yields equality almost everywhere.

Upgrade to every t>0: entrance law semigroup property implies q*_{t+h}(g)=∫ q*_t(dx) E_x[g(X_h);h<τ_0^-] with process killed on leaving positive half-line, where x>0, τ_0^- first hit of nonpositive half-line. The inner expression tends g(x) as h↓0 by right-continuity of paths starting at x>0. q*_t finite and g bounded, so q*_t(g) is right-continuous in t. Right side of (10) continuous in t>0 by prior estimates; a.e. equality between these functions then yields all t>0. This proves exact source-scope weak formula.

For the pointwise version, (H) with α>1 implies smoothing estimates above and, using j=0 in (6) and big-jump convolution, uniformly on compact x>0
 p_r(x)=O(r^{1−1/α})+O(r^M)→0 as r↓0.
Thus p_r(x) extended by zero at r≤0 is jointly continuous for x in any positive compact interval. Near a fixed t>0, |p_t(x)−p_{t−r}(x)|≤Cr for small r by bounded time derivative uniformly on compact t,x. Away from r=0, Π finite and the extended p is bounded on compact times/positive x, even near t−r=0 by the small-time estimate. Dominated convergence proves continuity of the integral in (11) jointly in t,x and uniform absolute integrability over test support. The term F_{g'} in (10) equals −∫g p'_t by integration by parts, and differentiation of F_g under x integral follows smooth time Fourier estimates. Pairing (11) with arbitrary g and applying (10) identifies it as a density of q*_t for each t. Since q*_t a positive measure, this continuous version is nonnegative on x>0. ∎

## 5. Scope and limitations

The exact entrance-law formula is weak for all absolutely continuous marginal laws in the original source, strong pointwise in the broad high-frequency α>1 class. The negative-extremum density is smooth for any positive power lower bound, the positive density continuous under additional Fourier integrability. The counterexample uses α∈(2/3,1) and a fixed positive jump atom; it proves pointwise differentiation can fail at a positive x even though every ordinary marginal density is C∞. It does not determine the sharp class of all laws for which differentiation works. The prior source extremal tails, reflected excursion identity, Wiener–Hopf/scale-function resolvent framework are credited, and the later 2019/2020 authors' entrance-law paper is explicitly distinguished. No first-priority claim, no external submissions, no general two-sided jump extension.
