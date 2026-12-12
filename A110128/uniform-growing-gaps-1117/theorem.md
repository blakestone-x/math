# Uniform Poisson law for permutation gaps, including gaps proportional to n

This extends [batch 1112](https://github.com/blakestone-x/math/blob/e0b0fee99e115aa7b44da7445c8d5ba0970e60ac/A110128/step-avoidance-asymptotics-1112/theorem.md), whose all-orders expansion fixes both gaps as n grows. Here both gaps can vary arbitrarily with n, up to and including n−1; we give a uniform first correction. This is not a proof of the A110128 recurrence.

For a uniform permutation of [n], let X₊ and X₋ count the signed matches π(i+r)−π(i)=+s and −s, for 1≤i≤n−r and arbitrary 1≤r,s<n. Put
`A=n−r, B=n−s, C=max(n−2r,0), E=max(n−2s,0)`,
`a=A/n, b=B/n, c=C/n, d=E/n, λ=AB/(n(n−1))`, and
`K=2a²b²−[(a+2c)b²+(b+2d)a²]/2`.
For u and v in fixed complex compact sets,
```
E[(1+u)^X₊ (1+v)^X₋]
 = exp(λ(u+v)) · [1 + {K(u+v)^2 + cd(u²+v²)}/n + O(n^−2)].
```
The implied constant is uniform in r,s. In particular the joint law is within O(1/n) in total variation of independent Poisson(λ) variables, uniformly even if λ→0. The first signed correction has an O(n⁻²) remainder in total variation: use the coefficients of the polynomial times exp term at u=z−1 and v=w−1, and bound each remainder coefficient by C n⁻² 2^(−i−j) using the two radius-two Cauchy circles. This correction is a signed measure, not itself an approximation by a probability distribution. The mixed covariance is 2K/n+O(n⁻²).

If r/n→α and s/n→β, the two limits are independent Poisson((1−α)(1−β)). The correction sees the disappearance of length-two run placements at α=1/2 or β=1/2. Directed avoidance is exp(−λ)[1+(K+cd)/n+O(n⁻²)] and absolute avoidance exp(−2λ)[1+(4K+2cd)/n+O(n⁻²)]. For fixed r,s the coefficients reduce to batch 1112's first corrections. The uniform O(1/n) scale is sharp, e.g. r=s=3n/4 for n divisible by four gives K=−1/128 and cd=0, so even the directed avoidance probability differs from exp(−λ) by −exp(−λ)/(128n)+O(n⁻²).

## Proof

Expand the generating function into selected position edges in the r-step paths; each run of consecutive selected edges is a labeled rod. A rod of length ℓ in edges has ℓ+1 vertices. Its image is a straight run on an s-step path, with either all positive or all negative increments. This is because reversing direction inside a run repeats a value, forbidden by the permutation. Its signed weight is u^ℓ+v^ℓ. For k selected edges spread over b₀ rods, sum over their ordered positive lengths and independent labeled disjoint placements in the two path systems, divide by b₀! and by the permutation factor (n)_(k+b₀). This rule is exact even when individual paths are short; an impossible placement contributes zero.

**Only two run profiles matter at first order.** Let h=k−b₀. First, truncate at k≤ceil(log n). The absolute total contribution at size k is bounded by (2e² max(1,|u|,|v|))^k/k!, as in batch 1112: ≤n^k/k! sets of position edges, ≤2^b₀ n^b₀ images with orientations, and (n)_j≥(n/e)^j for j≤n. The tail is smaller than n⁻ᴹ for every fixed M. After truncation, each placement admits up to n possible starts, each ratio (n)_(k+b₀)^−1≤constant·n^−(k+b₀), and the number of ordered compositions is at most 2^k. Thus h≥2 contributes O(n⁻²) after summing (constant)^h n^−h and the factorial tail in b₀. All constants are uniform in the gaps.

**Disjoint single-edge rods, h=0.** In the r-step paths there are A starts and C two-edge runs. The number of ordered collisions in a given pair of single-edge rods is A+2C: equal edges or an edge adjacent in the path. For k labeled rods the disjoint placement count is
`A^k − binom(k,2)(A+2C)A^(k−2) + O(k^4 n^(k−2))`.
The error bound follows by the first Bonferroni inequalities. Two distinct collision constraints form a two-edge forest on the rod labels; each constraint limits one previously free start to at most three choices. Therefore their intersection has at most 9n^(k−2) assignments. The s-side formula uses B,E. Multiplying the two placement formulas has error O(poly(k)n^(2k−2)), using A,B≤n even when one is small. Let λ₀=ab and f=u+v. Expanding (n)_(2k)^−1 gives the term 1+k(2k−1)/n after factoring n^−2k, with error O(k⁴/n²) uniformly for the truncation. Summation with f^k/k! gives the leading exp(λ₀f). The denominator correction is exp(λ₀f)(λ₀ f+2 λ₀² f²)/n because k(2k−1)=k+2k(k−1). The collision correction is −exp(λ₀f) f²[(a+2c)b²+(b+2d)a²]/(2n). All error terms are bounded by a polynomial in k times a compact-dependent exponential divided by k! and n². Absorb λ₀ f/n into exp(λ f), since λ=λ₀(1+1/n)+O(n⁻²).

**One double run, h=1.** The exact profile is one two-edge rod and k−2 singles. Its placements on the r-side are C A^(k−2)+O(k² n^(k−2)) by the union bound: a pair of labeled rods of length at most two edges has only a bounded number of overlapping starts for each fixed start of one. Likewise use E B^(k−2) for the s-side. Of the ordered length lists there are k−1 choices for the double, so dividing by (k−1)! produces 1/(k−2)!. The orientation weight is (u²+v²)f^(k−2), not f²f^(k−2) (no mixed signs in the double). Extracting n^−(2k−1) from the denominator and summing gives exp(λ₀ f)cd(u²+v²)/n, with O(n⁻²) total error by the same factorial summability. This term may use λ instead of λ₀. Combining the three profiles proves the claim.

## Independent checks and sources

Run the Node checker to reproduce the supplied checks. The [half-gap companion](half.md) gives the improved error at the cancellation point and an independent exact moment audit.

[Node checker](verify.cjs) enumerates 46,224 literal permutations at n=4 through 8, scoring every pair r,s and both signs. It checks 675 exact moment identities and 270 direct placements, and checks the scaled mixed-covariance remainder in 26,143 gap-size cases up to n=320. The last check uses floating-point arithmetic; the proof certifies the asymptotic and its compact-uniform remainder. In particular the exact mixed moment for n≥4 is (A²−A−2C)(B²−B−2E)/(n)_4; the same-sign second factorial moment adds 2CE/(n)_3, agreeing with the no-mixed-sign double.

Credit [Spahn–Zeilberger's prescribed-position/value gaps](https://arxiv.org/abs/2211.02550), [Tauraso's fixed equal-gap asymptotic](https://arxiv.org/abs/math/0507293), and batch 1112's labeled runs. Targeted source searches surfaced these fixed-gap studies and classical succession Poisson results, not the uniform first correction above; no exhaustive priority claim. No effect on OEIS recurrence status and no external submission.
