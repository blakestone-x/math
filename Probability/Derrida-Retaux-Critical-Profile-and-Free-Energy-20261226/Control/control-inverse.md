# Independent audit of the inverse theorem

I checked all 130 lines of Control/inverse.tex at SHA-256 prefix 7ae5a875f6e1 against charts.tex, trial.tex and the normalization of the rate in the physical theorem. I found no substantive gap. Three pdflatex passes on a scratch copy of the current Control paper, including the new section, produced 17 pages with no warnings.

## Signs and normalizations, lines 4–41

* The open transition test at activation one is immediate for s sufficiently close to σ from below since its first conditional mean is ms>σ. For s≥σ every positive activation crosses the threshold, including s=σ after one step. Thus the endpoint is σ.
* The inverse map in the physical variables takes h to h/ω(s), then s to s−h/ω(s). With y=σ−s and g=h/w(−y), a reverse step takes (y,g) to (y+g,g/w(−y−g)). In particular the old ordinate h on the critical graph equals w(−y)G(y). Since Θ(y)=−v₀(σ−y), its derivative is +v₀'(σ−y). The area formula for C therefore gives αL=w(−y)GΘ′ with the displayed sign.
* In the reversed chart one has barχ=−χ, barβ=2α²−β. The old scaled clock is barθ(αy)=−1/(αy)−χ log(αy)=barτ(y)−χ log α. Hence the new reverse time t corresponds to the old trial parameter t−χ log α. Since t=−v₀, this agrees exactly with charts.tex. The normalization Θ−barτ→0 follows uniformly by the earlier trial error on a compact interval of length one and taking all integer translates. No extra χ log α is present in Θ. The comparison of trials later in the proof requires this shift. One may spell it out explicitly after line 75 to preclude a misreading.

## Formal recursions, lines 43–60

The undivided graph equation is G(y+G)=G(y)U(y+G). After subtraction and division by G the only occurrence of the coefficient of y^{n+1} in degree n is from G′ on the left. For ℓ≥2 differentiating that term ℓ times and multiplying by G^{ℓ−1} gives order at least n+ℓ−1. The right side can use graph coefficients only through degree n. At n=1 this gives the quadratic coefficient α. At n=2 it gives
\[
 3 [y^3]G+\alpha^2=2\alpha^2+(4\alpha^2-[x^2]w),
\]
so the cubic is exactly barβ. In the clock difference the order-one coefficient is barβ/α−α−χα=0. The homogeneous constant is fixed by the normalization, and the positive-degree coefficient of order k enters first with multiplier kα one degree higher. The pole and logarithm leave an ordinary power series after differencing.

## Passage from formal to actual asymptotics, lines 62–99

Take N>4 as large as needed and choose both truncations sufficiently far. The divided graph residual O(y^N) even gains a factor G_* in the undivided step. The logarithmic difference is log(1+G_*/y) and is holomorphic at zero. Thus the residual estimates hold on uniform sectors as needed for the trial comparison. In the reciprocal coordinate u=1/(αy), the modified implicit equation is
\[
 u=j-(t-\chi\log\alpha)+\chi\log u+O(1/u),
\]
where the derivative of the error is O(u^{-2}) on the same trial disk. The solution is within O(1/j) in u of the original shifted trial, hence within O(j^{-3}) in y. Matching the quadratic and cubic graph terms gives O(j^{-4}) in the ordinate. Both the true chart and the new trial points therefore lie inside the old unit balls for all sufficiently large j, also on the fixed smaller complex time neighborhood. The actual chart here is the original holomorphic trajectory, whose restriction to the real line identifies it with the incoming orbit.

The pointwise one-step errors O(j^{-N}) cost at most j³ in the weighted norms. Starting at remote index K and going down to j, the weighted error is at most
\[
 C\left(K^{-1}+\sum_{i\ge j} i^{3-N}\right).
\]
The old product bounds apply to the two points at each step since the norm balls are convex. Sending K to infinity gives O(j^{4-N}). Thus the unscaled coordinate errors are O(j^{2-N}) in y and O(j^{1-N}) in g. Replacing the approximate y in G_* by the true coordinate costs O(j^{1-N}) by G_*′=O(1/j). Cauchy estimates on a smaller time disk give O(j^{2-N}) for the time derivative of the first-coordinate error. Replacing the approximate argument of 1/Θ_*′ there costs at most this much since that function extends through zero with a double zero. On real times both first-coordinate derivatives are comparable to j^{-2}, so taking reciprocals gives an O(j^{6-N}) error for Θ′ itself. Choosing N arbitrarily large supplies every required error order. If one also wants the expansion of Θ directly, substitution of the true coordinate into Θ_* costs O(j^{4-N}). The entire end is covered since the reversed chart is strictly increasing and t ranges over a closed interval of length one. No analyticity or convergence of the asymptotic series at the parabolic endpoint is needed.

## Recovery of each Taylor coefficient, lines 101–130

The relation in R is an identity between formal series obtained by differentiating the formal clock series, so there is no illicit differentiation of a real asymptotic expansion. In the ℓth term, G^ℓ starts in degree 2ℓ and the (ℓ−1)st derivative of R/G has lowest possible power −ℓ−1. Its initial order is therefore ℓ−1. A relative perturbation of G of order j−1 raises the affected order by at least j−1, including after formal differentiation where cancellation can only raise the order further. An order-i perturbation of R similarly adds at least i. This proves the recursion used to exclude all changes to R below degree j.

For Δw=b x^j+O(x^{j+1}) the first altered coefficient of U is −b(−1)^j in degree j. Composition with y+G preserves that leading term. The graph recurrence gives ΔG=−b(−1)^j y^{j+1}/(j+1)+O(y^{j+2}). At clock order j only ℓ=2 contributes beside ΔR. The term is (GR′−RG′)/2 and its variation at that order is −(ΔG)′/2 since R(0)=1. Hence the net variation of w(−y)R is b(−1)^j y^j/2, and substituting x=−y gives exactly b x^j/(2α) in the rate L.

As a separate low-order check, the formal identity gives R=1+αy+(2α²−[x²]w/2)y²+O(y³), hence
\[
 L(\sigma+x)=1/\alpha+x+w''(0)x^2/(4\alpha)+O(x^3).
\]
I also checked the first-difference rule in degrees 2 through 8 on one nontrivial rational-coefficient formal example by exact arithmetic, solving the undivided invariance equation and the clock difference directly. The script is in series.py. This is a cross-check, independent of the proof for arbitrary degrees.

Equality of the exact observed values along any approaching sequence rules out a first differing finite coefficient. The cost transforms are analytic in the open right half-plane by positivity of the critical Laplace argument, regardless of ordinary positive moments. The local transform coordinate has nonzero derivative for either spacing, so equality at the critical germ gives equality of Laplace transforms everywhere on that half-plane. This proves identification of the cost law. The result is an injectivity statement from exact data. It makes no stability claim for noisy rates.

**Optional wording only.** In the comparison at lines 74–78 insert the explicit old parameter t−χ log α and specify that the original trial points are compared after undoing the fixed coordinate scaling. At line 97 one may insert the explicit O(j^{6-N}) error for Θ′. Both are already implied by the existing calculations.
