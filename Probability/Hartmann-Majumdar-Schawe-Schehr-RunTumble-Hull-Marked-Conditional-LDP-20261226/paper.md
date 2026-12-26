# Planar run-and-tumble large hulls: exact conditional travel-time and tumble-count large deviations in both ensembles

Mathematical companion, December 26, 2026. Two independent internal cold mathematical audits passed, distinct from the unmarked fixed-time proof. No priority guarantee, external peer review or hardware claim.

## Source scope and prior

A. K. Hartmann, S. N. Majumdar, H. Schawe and G. Schehr, "The convex hull of the run-and-tumble particle in a plane", J. Stat. Mech. 2020, DOI 10.1088/1742-5468/ab7c5f, arXiv:1912.08778. Direct primary HTML https://arxiv.org/html/1912.08778 §4.3 (Fig. 8 and following paragraphs) numerically compares exceptionally large perimeter with total travel time in the fixed-n ensemble and with number of tumblings in the fixed-t ensemble. It reports positive and negative correlations respectively and discusses the balance between atypical flight lengths and aligned directions. The analysis below gives rigorous conditional limits and complete marked exponential rates for that comparison, for both perimeter and area upper tails. No claim about finite-size scatterplot Pearson coefficients or the entire exact finite-time perimeter distribution.

The same source §4.3 reports approximately quadratic numerical right-tail rates. The geometry lane derives the exact fixed-time unmarked nonquadratic rate and conditional paths. We explicitly credit A. Akopyan and V. Vysotsky, "Large deviations of convex hulls of planar random walks and Brownian motions", Ann. H. Lebesgue 4 (2021), DOI 10.5802/ahl.100, arXiv:1606.07141, Proposition 4.1 (§4.4, printed p1192 / PDF p30), as the already-established fixed-n perimeter and area LDP under the local Cramér moment assumption, including rotationally invariant increments. This matters since the actual exponential-flight transform is not everywhere finite. Their application to the present fixed-n RTP is prior-derived, not a first hull LDP. Also credit Santra, Basu and Sabhapandit arXiv:2004.07562, Phys. Rev. E 101, 062120 (2020), for the same one-dimensional endpoint fixed-time velocity rate. The mean area was subsequently derived in arXiv:2112.08752, DOI 10.1088/1751-8121/ac62bb, and is not claimed here. Targeted conventional searches for marked hull rates/conditional tumble counts/conditional total travel time located these papers but no matching marked theorem; the user's repository exact source-ID search 1912.08778 returned zero results before freezing. Specialized archive indexed search and direct access limits mean priority remains provisional. Classical Poisson and exponential likelihood-ratio changes and Gärtner–Ellis are not new methods.

## Model and theorem

The particle moves at fixed v>0 in the plane, initially and at every tumble choosing an independent uniform direction. Tumbling is a rate γ>0 Poisson clock. Fixed-n means n independent *completed* runs of durations Exp(γ); T_n is their total duration. Fixed-t means observing the actual continuous trajectory up to time t, with its final incomplete run included. N_t counts Poisson renewals strictly after time zero; the source's run count is N_t+1, so the normalized limits are unchanged.

For fixed-t define the upper hull event A_t(r) by either
   perimeter of hull ≥ 2 r t,
or
   area of hull ≥ r² t²/(2π).
Here 0<r<v. For fixed-n define A_n(r) analogously with t replaced by n, and now any r>0 is allowed (r has units length per run). The two event types are separate, not simultaneous constraints.

(A) Fixed time. Put w=r/v and ρ_* = γ sqrt(1−w²). Under P_γ(. | A_t(r)), N_t/t satisfies a good LDP at speed t with rate
   C(ρ)=ρ log(ρ/ρ_*)−ρ+ρ_*,   ρ≥0,
and +∞ for ρ<0, with 0 log 0=0. Thus N_t/t→ρ_* in conditional probability and in every positive absolute moment, exponentially concentrated away from its limit. The joint rare-hull threshold/count probabilities have rate
   J_t(r,ρ)=γ−ρ+ρ log[ρ/(γ sqrt(1−r²/v²))].
Precisely, the subprobability measures P_γ(A_t(r), N_t/t∈·) satisfy the LDP upper/lower inequalities with this (not normalized) rate. The marginal threshold cost is γ−ρ_*. In particular the proportion of the original tumble intensity retained by a ballistic rare hull is exactly sqrt(1−w²).

(B) Fixed number of runs. Define q=γr/v and D=(sqrt(1+4q²)−1)/2, and I_γ(r)=D−(1/2)log(1+D). Under P_γ(. | A_n(r)), T_n/n satisfies a good LDP at speed n with rate
   C_n(τ)=γτ−1−log(γτ)−(1/2)log[1−(r/(vτ))²]−I_γ(r),   τ>r/v,
and +∞ otherwise. Its unique zero is τ_*=(1+D)/γ. Therefore T_n/n→τ_* in conditional probability and in every positive absolute moment, exponentially concentrated away from the limit. The joint rare-hull threshold/travel-time subprobability measures have rate
   J_n(r,τ)=γτ−1−log(γτ)−(1/2)log[1−(r/(vτ))²].
The time inflation τ_*/(1/γ)=1+D is strictly increasing in the target hull scale and strictly greater than 1. The formulas concern each fixed strictly positive ballistic threshold, not moderate deviations shrinking with n or t.

## 1. Unmarked threshold rate inputs

For fixed-n, the jump is v E ω, where E~Exp(γ), ω uniform on the unit circle. The Laplace transform is
   M(k)=γ/sqrt(γ²−v²|k|²),   |k|<γ/v,
and +∞ otherwise, by integrating E given ω and using the circle integral ∫(a−b cosθ)^−1 dθ/(2π)=1/sqrt(a²−b²) for a>|b|. In particular the local Cramér moment assumption of Proposition 4.1 applies. The increment law is isotropic; radial convex conjugate is nonnegative, convex, and strictly increasing away from 0. Set x=v|k|/γ. Its value on a vector of length r is sup_{0≤x<1}(q x+(1/2)log(1−x²)). The critical equation q=x/(1−x²) gives D=q x=x²/(1−x²), D(1+D)=q². Thus the radial cost I_γ(r) is as stated. Proposition 4.1 gives exactly this cost for normalized half-perimeter r or normalized area r²/(2π), and strict increase and continuity give, for either upper event,
   lim n^-1 log P_γ(A_n(r)) = −I_γ(r).
This use of prior does not assume a uniform topology full path LDP with unbounded increments.

For fixed-t, independently of the marked argument below, the geometry lane's unmarked path proof gives
   lim t^-1 log P_γ(A_t(r)) = −γ [1−sqrt(1−r²/v²)].
For self-containedness, a short reconstruction follows. For each vector k, tilted backward direction generator is γ(Π−I)+v k·ω, with Π uniform averaging. Its strictly positive bounded eigenfunction is h_k(ω)=(γ+Λ−v k·ω)^−1 with Λ=√(γ²+v²|k|²)−γ; the same circle integral verifies γΠ h=1. Feynman–Kac comparison of 1 with two constant multiples of h_k gives uniformly in the initial direction E[e^{k·X_t}] between positive constants times e^{tΛ}. The Markov property multiplies such bounds across finitely many blocks, so vector increments on a fixed partition of scaled time have differentiable limiting log mgf equal to the sum of block lengths times Λ at corresponding dual vectors. Gärtner–Ellis yields finite-partition LDPs. The path X_{ts}/t belongs to the deterministic compact set of v-Lipschitz paths starting at zero, and evaluation on a countable dense nested family of partitions induces its uniform topology. The projective-limit LDP (or the finite-cover proof of upper bounds on that compact space) gives path cost sup over partitions of sum block length times Λ*(average derivative). The function Λ* is continuous on the closed v-ball, bounded there and +∞ outside; partition slopes converge to the derivative a.e. along nested dyadic partitions and Jensen plus bounded convergence identify the path cost with ∫_0^1 I(|h'|) ds, where I(s)=γ[1−sqrt(1−s²/v²)], 0≤s≤v.

Perimeter and area are continuous functions of the compact path in the uniform topology by convex hull Hausdorff continuity, width integration and planar Steiner bounds. For a rectifiable path of length L, hull perimeter≤2L and hull area≤L²/(2π) (classical sharp planar open-curve hull inequality of Moran and equality case of Tilli (Trans. AMS 362 (2010), 4497–4509), as used by Akopyan–Vysotsky). Thus both upper events force L≥r. Convex Jensen bounds cost below by I(L)≥I(r). For perimeter the straight constant-speed r segment attains equality; for area the constant-speed semicircle of length r attains equality. For strict upper events approximate r from above, possible because r<v, and send to r. This proves the displayed unmarked threshold limit without any claim about probability of equality at the finite-time area endpoint. The event of maximum perimeter 2vt has positive Poisson no-tumble probability, whereas the absolute maximum area v²t²/(2π) cannot be attained by a finite polygonal trajectory; our theorem uses only strict interior thresholds. For fixed-n no corresponding upper bound on hull size exists.

## 2. Exact Poisson likelihood change and marked fixed-time theorem

For each real z, the marked Poisson clock law up to fixed t under rate γ'=γe^z has likelihood ratio
   dP_{γ'}/dP_γ = exp[z N_t−(γ'−γ)t].
Independent uniform directions and deterministic initial point have the same law under both rates, including the final incomplete run. This identity holds for every measurable path event A, with no independence of N_t and the event required. Hence
   E_γ[e^{zN_t} 1_{A_t(r)}]
      = exp[γ(e^z−1)t] P_{γe^z}(A_t(r)).
Use the unmarked threshold rate at both γ and γe^z, dividing by P_γ(A_t(r)). The conditional limiting scaled logarithmic moment generating function is
   Ψ(z)=γ(e^z−1)−γe^z(1−sqrt(1−w²))+γ(1−sqrt(1−w²))
       = ρ_*(e^z−1).
This finite differentiable function on all real z has convex conjugate exactly C(ρ) for ρ≥0, including ρ=0 by z→−∞. The Gärtner–Ellis theorem gives the full conditional LDP, with finite moment generating function near zero ensuring exponential tightness. There is no missing lower bound at zero: neighborhoods relative to the nonnegative line contain positive values approaching zero continuously in the rate (or use the essentially smooth theorem directly). Multiplication by the scalar event probability adds γ−ρ_* to the rate, giving the nonnormalized joint threshold statement.

C has unique minimum zero at ρ_*, decreases on [0,ρ_*] and increases thereafter. Goodness gives exponential probability convergence of N_t/t. For any p>0 and any fixed z>0 the conditional logarithmic mgf limit is finite; hence for all sufficiently large t the probability that N_t/t>x is ≤exp[t(K−zx)] for a finite K. For x>2K/z+1 and t≥1 this is bounded by exp(−zx/2). The tail integral criterion uniformly bounds moments of all orders and gives uniform integrability. Convergence in probability hence yields all positive absolute moment limits. No claim of a central limit theorem on the conditional sqrt(t) fluctuation scale follows from this mgf limit.

## 3. Fixed-n exponential likelihood change and marked travel time

On n independent completed Exp(γ) runs, changing rate to γ'=γ−z>0 gives
   dP_{γ−z}/dP_γ = [(γ−z)/γ]^n exp[z T_n].
Again uniform angles unchanged. The identity for all path events, with actual n fixed, is
   E_γ[e^{zT_n}1_{A_n(r)}]=(γ/(γ−z))^n P_{γ−z}(A_n(r)),  z<γ.
For z≥γ this expectation is infinite even restricted to the upper hull event: restrict all later run lengths to any fixed compact positive interval and all directions to a small cone; a sufficiently long first run alone enforces the perimeter event, and for the area event restrict a second run to a transverse cone of positive angle and length bounded below, yielding area growing linearly in the first length. The first-run exponential integral diverges. For the area case n≥2, which suffices asymptotically. Thus use the domain z<γ.

Write b=r/v>0. The conditional logarithmic mgf limit is
   Ψ_n(z)=log[γ/(γ−z)]−I_{γ−z}(r)+I_γ(r).
It is smooth on (−∞,γ), finite around zero, steep at finite endpoint γ because as a=γ−z↓0, D(a)=(sqrt(1+4a²b²)−1)/2 tends to zero and
   Ψ_n'(z)=(1+D(a))/a.
Indeed ∂_a I_a(r)=b x(a)=D(a)/a by differentiating the explicit optimizer. The derivative decreases to b as z→−∞ and increases to infinity as z↑γ: rewrite as (1+sqrt(1+4a²b²))/(2a). Hence all τ>b are attained uniquely at a=τ/(τ²−b²). The conjugate is infinite for τ≤b: as a→∞, I_a(r)=ab−(1/2)log(ab)−1/2+o(1), so zτ−Ψ_n(z) grows for τ<b and behaves as (1/2)log a+O(1) when τ=b. For τ>b, substituting a=τ/(τ²−b²) gives D(a)=b²/(τ²−b²), 1+D=aτ, and
   zτ−Ψ_n(z)
   =γτ−aτ−log(γ/a)+D−(1/2)log(1+D)−I_γ(r)
   =γτ−1−log(γτ)−(1/2)log(1−b²/τ²)−I_γ(r).
Full conditional LDP by Gärtner–Ellis (essential smoothness and lower semicontinuity at z=γ verified; the bound there diverges as −log(γ−z)). Its unique zero is Ψ_n'(0)=(1+D)/γ. This rate is good and finite on τ>b, diverging at b and infinity. Adding I_γ(r) yields the claimed joint threshold subprobability rate. Exponential concentration and all positive moment convergence follow by precisely the same tail bound as in §2, taking any fixed 0<z<γ.

## 4. Interpretation and limitations

The fixed-time count drops, by the explicit ratio sqrt(1−w²), continuously from its typical intensity to zero as the target approaches the speed limit. At fixed n, time increases by 1+D, with D~q² for small q and D~q−1/2 for large q. Both statements are about the exact logarithmic rare-event ensemble, establishing much more than the sign of a numerical correlation. They also quantify the two influences independently: fixed-t a rare hull has fewer tumblings while still requiring directional organization, and fixed-n inflated times alone do not determine directional hull shape. No conditional independence claim, finite-time regression, variance comparison, or asymptotic Gaussian fluctuation assertion is made. The same threshold formulas apply separately to area by the stated substitution and previously known sharp isoperimetric cost. All results pertain to the ideal isotropic planar Poisson-tumble model, not measured active matter or other direction/reset distributions. No external peer review has occurred.
