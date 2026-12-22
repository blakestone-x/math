# Unconditional polynomial stationary sine-shape rate

Dec22. Extends [the positive-initial-projection smoothing theorem](../4366-quantitative-shape-smoothing/theorem.md). The following removes the unquantified exceptional-start issue for the ordinary macroscopic profile, not the thin rare Palm law or next-order speed.

## Result

For the stationary shape law of either critical integer-lattice twin, define L=log₂ N, l=log₂ L, κ=π²/2, W=sum 2^x, h=log₂[W/(NL²)] and G(f)=sum (2^x/W) f((x-h)/L). Let g(f)=(π/2)∫_0^1 sin(πu) f(u)du. For |f|≤1, Lip f≤1 on R, uniformly,
 E|G(f)-g(f)|=O(L^{-3/8} sqrt(ln L)),
 |E G(f)-g(f)|=O(L^{-6/13} ln L).
In particular this gives a genuinely unconditional quantitative macroscopic sine law. It is still not an o(1/L) angular rate, and not a rare-conditioned background rate.

The only new input besides the compact-start killed smoothing proof is the earlier 4285 bounded-width speed theorem. Since θ=1, jumps ±ln2 and K=(ln2)^2κ in that theorem, in physical natural logarithm mass units v_N=−κ/L²+O(l/L³). For T=floor(bL²), fixed b>0, exact stationarity gives E log(W_T/W_0)=v_N T=−κb+O(l/L). E R≤1 for R=W_T/W_0, because selected raw mass is supermartingale. Thus E log_+R≤1 and E|log R|=O_b(1).

## 1. Padded eigenfunction and deterministic lower bound

Let P=L^{1/2}. For each W take integer b(W)=floor(log₂ W−L−P), H(W)=ceil(log₂ W+P), D(W)=H−b=L+2P+O(1). Let φ_W(x)=sin[π(x−b)/D] on (b,H) and zero outside. Define J(C)=sum(2^x/W)φ_W(x) for cloud C. For every cloud, x≤log₂ W. Weighted mass of x<log₂ W−L−P/4 is ≤N2^{log₂W−L−P/4}/W=2^{-P/4}. All other sites have distance at least 3P/4 from both walls. Thus J(C)≥c P/L uniformly; also J≤1, so |log J|=O(log L).

Let R=W_T/W_0, Δ=log₂ R. Write J_0=J(C_0), J_T=J(C_T) and J_old=sum_{actual terminal}(2^x/W_T)φ_{W_0}(x). On |Δ|≤P/4, all but ≤2^{-P/4} terminal weighted mass lies at positions x between log₂ W_T−L−P/4 and log₂ W_T. These have distance ≥P/2 from both old walls and ≥3P/4 from both new walls. Hence J_old,J_T≥cP/L. The clipped sine functions are uniformly within C(|Δ|+1)/L in sup norm on R: walls move by at most |Δ|+1, widths change by at most 2, and both functions vanish continuously at boundary; on overlapping strips use the Lipschitz sine and compare arguments. Consequently
 |log J_old−log J_T|≤ C (|Δ|+1)/P.
In particular the ratio between old and new normalized projections is bounded both ways by constants on this event.

## 2. Quantitative finite-N Jensen saturation

Use a wide killed forest on the fixed old strip (b(W_0),H(W_0)), coupled to the full BRW. Let Good be the event no full unselected label reaches H before or at T and |Δ|≤P/4. By Ville and the stationary absolute log bound, P(Good^c)≤2^-P+C/P. On Good, selected weighted terminal measure is dominated by the killed forest plus a low-crossing overcount E_T whose conditional mean given initial cloud is ≤(T+1)N2^{b(W_0)}≤(T+1)W_0 2^-P. This is precisely the wide lower-wall selected ancestry charge in compact-start smoothing, including t=0.

Put r_*=e^{-κb} and define positive random variable Z=R J_old/J_0 on Good and Z=r_* outside. Conditional on starting cloud the killed eigenfunction sum has expected value exactly W_0 J_0 λ^T, λ=cos(π/D), even if support includes both parity classes. Since φ∈[0,1], integrate the overcount and divide by W_0 J_0≥c W_0 P/L. Thus
 E Z ≤ E λ^T + C T 2^-P L/P + r_* P(Good^c)
      ≤ r_* + O_b(P/L+1/P).
Here λ^T=r_*(1+O_b(P/L)), uniformly in W_0.

For log expectation, on Good,
 log Z ≥ log R+log J_T−log J_0−C(|Δ|+1)/P.
By stationarity, E(log J_T−log J_0)=0 and E|Δ|=O(1). On bad Δ<-P/4, replacing log R+log J_T−log J_0 by log r_* only increases it for all sufficiently large L, because the first term ≤−(ln2)P/4 and remaining difference O(log L). On bad Δ>P/4, positive excess above log r_* costs at most C(log R+log L) and has exponentially small expectation, since P(log R>u)≤e^-u. On upper-hit bad event with |Δ|≤P/4, excess bounded C(P+log L), probability ≤2^-P. These three cases cover all bad events. Hence
 E log Z ≥ −κb − O_b(l/L+1/P).
Combining,
 E[(Z/r_*)−1−log(Z/r_*)] ≤ C_b(P/L+1/P+l/L)=O_b(L^-1/2).
The function in expectation is nonnegative and has strictly positive infimum on 0<Z/r_*≤1/2. Therefore P(Z<r_*/2)=O(L^-1/2).

## 3. Uniform inverse-projection tail

On Good and Z≥r_*/2, R J_old/J_0≥r_*/2 and J_T/J_old≥c. Thus R/J_0≥c_b/J_T. On Good, actual total raw mass is likewise dominated by wide killed mass plus E_T. For fixed T∼bL², killed SSRW survival satisfies P^T 1(x)≤C_b φ_{W_0}(x) for all starting x, with both sides zero outside; follows directly from the parity-resolved spectral expansion (bound |sin(kθ)|≤k sin θ, sum k² e^{-c_bk²}). Therefore
 E[(R/J_0)1_Good] ≤ C_b + C (T+1)2^-P L/P = O_b(1).
Markov on Good and Z≥r_*/2 gives P(J_T<ε, Good, Z≥r_*/2) ≤ C_b ε. Including bad event and low Z gives
 P(J(C)<ε) ≤ C_b (ε+L^-1/2)
by stationarity, uniformly for ε>0. This is an actual quantitative lower tail, not just a qualitative consequence of the old sine theorem.

## 4. Apply smoothing with polynomially small initial projection

Let h0=log₂W−L−2l and J_unpad=sum (2^x/W) sin[π(x−h0)/L], unrestricted sine. Uniformly |J_unpad−J(C)|=O(P/L). For positions x≥h0−P but ≤log₂W, compare sine arguments and clipped zero extension; difference ≤C(P+l)/L even if either angle is just outside [0,π]. For x<h0−P, weighted mass ≤2^-P/L². Thus for any fixed q<1/2, good initial event J_unpad≥L^-q holds with probability 1−O(L^-q) by the previous tail with ε=2L^-q.

On this good event apply the compact-start smoothing proof with variable j*=L^-q, and explicit dependence rather than hiding it in constants. J_D differs from J_unpad by O(l/L), so J_D≥(1/2)L^-q for large L; expected terminal mass M_D≥c W L^{-κc-q}. Relative narrow/wide mean discrepancy is
 O(L^{-1+q} l ln L + L^{-3κc}),
because absolute amplitude difference O(l/L) divided by J_D, eigenvalue relative width difference O(l ln L/L), spectral remainder relative O(L^-3κc). Normalized expected terminal test bias remains O(l/L+L^-3κc) by eigenfunction cancellation. Uniform variance raw estimate stays W 2^H λ^T L^-2 ln L, so relative V_L=O(L^{-2+δ+κc+2q} ln L). Lower leak relative cost O(L^{2-A+κc+q} ln L), negligible taking A≥10+κc+q. Actual normalization, labels, and ratio comparison from the compact proof incur no other J-dependent factors since terminal expected mass is the denominator already accounted for. On safe Z_mass≥M_D/2, W_T/W≥c L^{-κc-q}, and Ville gives upper ratio ≤L^δ except probability L^-δ, so recenter shift O(l) as before.

Consequently conditional absolute-error and signed-bias upper bounds are, respectively,
 C[L^-δ+L^-3κc+L^{-1+q}l ln L+sqrt(V_L)+V_L],
 C[L^-δ+L^-3κc+L^{-1+q}l ln L+V_L].
Bad initial event has probability O(L^-q), and tests bounded by 1 so it costs that much. By stationarity terminal current-frame test distribution equals initial G(f). Choose q=δ=3/8, κc=1/8 for first bound: exponent of V_L is −3/4, hence sqrt variance term gives L^-3/8 sqrt ln L. Choose q=δ=6/13, κc=2/13 for signed: exponent of V_L=−6/13, all others no worse. Both q<1/2, and 1−q>q. This establishes unconditional stated rates.

## Scope

This argument removes the lack of a quantitative stationary ordinary profile rate by obtaining a finite-N Jensen saturation at a wide padded strip, then conditioning on the resulting lower-tail bound and applying killed-forest smoothing. It does not establish tail control of full mass Wrel/L², return-time or thin Palm rates, or compare next-order stationary speeds. The signed rate is smaller order than any fixed positive power below 6/13 but not at L^-1; improving to that scale requires tighter rare-excursion and actual frame control.

## 5. Sharper unconditional bound by integrating the inverse tail (supersedes exponents in Result)

In fact both absolute error and signed bias are O(L^-1/2). No log factor in this final bound. Retain P=L^1/2. The ordinary J=J_unpad differs uniformly from padded J(C) by C0 L^-1/2. Choose cutoff e0=2(C0+1)L^-1/2. By Pad tail, P(J<e0)≤C L^-1/2. On good J≥e0, integrate the tail:
 E[J^-1 1_{J≥e0}] ≤ C + ∫_1^{1/e0} P(e0≤J<1/u) du
 ≤ C + C ∫_1^{1/e0}(1/u+L^-1/2)du
 ≤ C ln L.
Here J≤1, and the first bound is the usual layer-cake identity (endpoint equality immaterial). The ordinary lower tail follows by adding C0 L^-1/2 to the padded threshold.

Run compact smoothing with fixed δ=3/5 and κc=1/5. The proof explicitly allows every J≥e0, since J_D=J+O(l/L)≥J/2 for large L. Expected mass M_D≥c W L^-κc J. The relative variance bound is V=V0/J² with V0=C L^-6/5 ln L. In the ratio comparison conditional absolute error from variance and bad denominator is ≤C min(1,√V): for V≤1 use √V+V≤2√V, and for V>1 the bounded tests give absolute error ≤2. More explicitly all other conditional terms can be retained as nonnegative summands and the sum of variance terms itself truncated at a fixed constant. All relative amplitude and lower-crossing terms are bounded by
 C(l ln L/L + L^{2-A+κc}ln L)/J,
whereas upper-hit and spectral terms are O(L^-3/5). On good J≥e0 the terminal recenter shift is bounded by C l on safety and sufficient mass (because J≥e0), with omitted probability already included. Accordingly conditional absolute profile error is bounded by
 C[L^-3/5 + (l ln L/L+L^{2-A+κc}ln L)/J + √V0/J].
Integrate on good event using E[J^-1 1_good]≤C ln L, and on bad event bound test error by 2. The resulting bound is
 E|G(f)-g(f)| ≤ C[L^-1/2 + L^-3/5 (ln L)^{3/2}+L^-1 (ln L)^3 + L^{2-A+κc}(ln L)^2]
 = O(L^-1/2).
Signed bias is bounded by the mean absolute error, so also O(L^-1/2); the earlier separate exponents are superseded. This is a cleaner unconditional result independent of needing a polynomially growing inverse moment. All estimates uniform in bounded Lipschitz norm as before.

Independent cold audits reconstructed the padded deterministic lower bound, finite-N Jensen saturation including rare log-displacement replacements, the upper-forest mass estimate, inverse-projection lower tail, and conditional smoothing with variable initial projection. Layer-cake integration gives the stronger mean-absolute rate stated in the addendum.
