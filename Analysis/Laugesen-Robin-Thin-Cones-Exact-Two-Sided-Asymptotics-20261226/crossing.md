# Exact positive-parameter crossing between the disk and the degenerating triangle

26 December 2026. Short companion to Laugesen Conjecture D disproof (main SHAa660361c and all-d cone limit SHA935c2201). Independent review requested; no separate named solve count. Source arXiv:1905.07658 p9 exact area-one Robin scaling α/perimeter. Existing main proves counterexamples for every 0<α≤2π; the now-audited exact planar cone limit is α/2. This companion determines precisely when that limiting value beats the disk.

Let j'_{1,1} be the first positive zero of J₁', classical approximately 1.841183781, and define
\[
α_c=2π(j'_{1,1})²\approx21.29973.
\]
Then the unit-area disk B satisfies F_α(B)>α/2 iff 0<α<α_c, equality iff α=α_c, and F_α(B)<α/2 iff α>α_c. Therefore for every fixed α in (0,α_c) sufficiently slender finite unit-area isosceles triangles have strictly smaller perimeter-scaled first Robin eigenvalue than B. Negative α already has no finite lower bound. At α_c equality of limiting values only, not any finite triangle inequality. For α>α_c this one degenerating family limit no longer disproves disk minimality; other shapes and quantitative approaches remain open.

Proof. Let j_{0,1} be the first positive zero of J₀. For a>0 below it, J₀(a)>0, J₁(a)=−J₀'(a)>0, as the Bessel ODE gives (aJ₀')'=−aJ₀<0 and aJ₀'(a)→0 near zero. It also gives J₁(j_{0,1})>0 by integrating up to the first zero. The positive function J₀(a r/R), R=1/√π, solves the disk Robin ground-state equation at scaled parameter α=2πR(a), where here R(a)=aJ₁(a)/J₀(a) denotes a scalar quotient (distinct from radius R). Positivity makes it the first eigenfunction. Standard Bessel identity J₁'=J₀−J₁/a follows either from the J₀ ODE plus J₀'=−J₁ or DLMF §10.6 (https://dlmf.nist.gov/10.6). Consequently
\[
R'(a)=a\left(1+(J₁(a)/J₀(a))²\right)>0.
\]
R(a)→0 at0 and R(a)→∞ as a↑j_{0,1}, because denominator tends0 and J₁ stays positive. Thus each α>0 has exactly one a in this interval and F_α(B)=πa².

Compare F_α(B)>α/2 exactly when a²>R(a), equivalently aJ₀(a)>J₁(a), equivalently J₁'(a)>0. Its zero pattern in (0,j_{0,1}) can also be checked directly: J₁ ODE gives (aJ₁')'=(a^{-1}−a)J₁, positive on (0,1), negative on (1,j_{0,1}); J₁'(a)→1/2 near zero, and J₁'(j_{0,1})=−J₁(j_{0,1})/j_{0,1}<0. In particular j_{0,1}>1 (also follows J₀≥1−a²/4 on [0,1]); aJ₁' strictly decreases after1, so has exactly one zero there, by definition j'_{1,1}. At a=j'_{1,1}, J₁=aJ₀ yields R(a)=a². Strict monotonicity of R transfers the entire sign pattern to α, proving the assertions. The approximate decimal uses the conventional Bessel zero approximation only for orientation; exact theorem is defined by the root and requires no numerical certification. The exact cone limit from the prior companion now gives strict finite triangles for α<α_c by taking L large enough.

No first-priority, sharp positive-domain infimum, or accepted erratum claim.