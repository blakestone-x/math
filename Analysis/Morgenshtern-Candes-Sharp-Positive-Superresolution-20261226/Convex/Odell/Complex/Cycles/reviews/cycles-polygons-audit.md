# Adversarial audit of the two-dimensional polygon obstruction

I checked scratch/contact-two.tex and scratch/contact-interp.tex, compared the integrated versions Cycles/application.tex and interpolate.tex, and checked compatibility with the cycle criterion and its completed reconstruction. **No mathematical gap found.** The proof allows any positive nondecreasing μ on (0,2] with μ(t)=o(t²), including jumps and arbitrarily slow convergence of μ(t)/t² to zero. The parameters may depend on μ.

## Necessary loop estimate

For each unit x a pointwise limiting subsequence of lifts at open-ball points tending to x suffices. The coordinates are countable after the separable reduction. Each limit gives the evaluations simultaneously for all b by absolute summability. Saturation forces the lifted value at each atom of a norming row to be unimodular and equal to the conjugate coefficient phase.

For a cycle in the class with common atom k of absolute mass at least 1/n for each row, let a_i=H_{x_i}(k). The variable with law given by the absolute row weights and values the row phases times H_{x_{i+1}} has mean K_i=b_i(x_{i+1}), second moment at most one, and value conjugate(a_i)a_{i+1} at k. Thus its squared distance at k to its mean is at most n(1−|K_i|²). The comparison scalars have product one and |K_i|≤1. Telescoping gives exactly the factor √n. For each finite cycle approximate all points independently by contacts in the group to pass to its closure. In the dual, starting at (b_{i+1},canonical x_{i+1}) and moving to the preceding pair gives the entry b_i(x_{i+1}), so reversal uses the very same directed entries.

## Geometry of one polygon

For a Euclidean unit v in ker b, composing its Euclidean norming form with I−xb gives d(v)=1,d(x)=0 and |d|≤1+|x||b|<5. With N≥8 and 0<r<1/2 we have u<1/4, τ<1/400 and w≤u tan(π/8)<u. Hence |c|≤2u, and |x_i−x|=r, |b_i−b|≤4r²+10r independently of N. All vertices can be placed in an arbitrarily small relative neighborhood even when N must be enormous. The formulas b_i(x_i)=1, b_i(x_{i+j})=K_j and the Euclidean distance bounds are exact.

For a=jh, the squared deficit is
\[
 1-|K_j|^2=(u-u^2-w^2)|e^{ia}-1|^2-2w\sin a .
\]
Division by the squared chord gives the cotangent identity with the minus sign. For j=1 the parentheses become τu(1−u)−w². After fixing r,n choose N large enough that w²≤τu(1−u)/2. The lower bound is then ≥3τu/8 and the upper bound ≤τu. For 2≤j<N, cotangent decreases on (0,π), including where negative. Thus tan(h/2)cot(jh/2)≤cos h/(1+cos h)≤1/2. The parentheses are at least
\[
 u(1-u)(1-\tau/2-(1-\tau)/2)=u(1-u)/2\ge3u/8.
\]
The claimed 1/4 factors are conservative. Larger reverse deficits pose no problem for the directed loop.

With D the maximum of the two distances, D≤10l_j. Hence Ψ(10D)≤5000l_j²m(100l_j). Choose r first with m(200r)<10⁻⁵, handling all j≥2. For j=1 choose N sufficiently large that m(100l₁)<10⁻⁵τ. This is possible because τ is already fixed and positive. The upper bounds are at most 0.05 times l_j², with an extra factor τ at j=1. They are strictly below the modulus defect because 1−|K_j|≥(1−|K_j|²)/2≥l_j²/8 with the same extra factor when needed. A single-scale demand m(200r)<10⁻⁵τ would be unjustified. The stated order of choices avoids that issue.

The accumulated upper bound is N√(nτ)l₁≤(2π/10)u<u. Since K₁=1+2πiu/N+o(1/N) with fixed r,n, K₁^N tends to exp(2πiu). The limiting distance from one is 2 sin(πu)≥4u by the chord inequality on [0,π/2]. All required mesh conditions therefore hold simultaneously.

## Compact family and rotations

The relative space of normalized contacts in the chosen bounded open region is locally compact. Choose centers inside the relative interiors of the compact nodes. At each finite stage all distinct-vertex cross moduli are strictly below one, the gap inequalities in both orders are strict, and the failure of the loop estimate is strict. Finitely many continuous constraints persist on small disjoint child neighborhoods. Diameters tending to zero give a compact branch set. Distinct points split at a finite node and retain the strict gap inequalities. Every open piece contains an arbitrarily deep cylinder.

With K=b(y), D=max(|x−y|,|b−d|), |1−K|≤2D. Rotating the second pair by ρ gives E=|1−ρK| and |1−ρ|≤E+|1−K|. Both distances are at most 5D+2E≤max(10D,4E). Each Ψ-value is bounded by Ψ(10D)+Ψ(4E)≤1−|K|+8(sup m)E²≤(1+16 sup m)(1−Re(ρK)), since E²≤2(1−Re(ρK)). Thus the interpolation lemma works with η=1/(2+32 sup m), including equal contacts with distinct rotations.

After interpolation all selected pairs are genuine contacts. The countably many closed atom classes cover the compact branch set. A relatively open piece from Baire contains a cylinder of depth at least n for the class with coefficient bound 1/n. Selecting one point from each child contradicts the estimate, since the construction violates it even for the larger parameter. The dual argument uses the canonical swap and the reversed order. Dimension two is least since a complex line embeds isometrically in c₀.

## Interpolation lemma

The function m is finite because μ(u)/u² tends to zero and is bounded away from zero in its argument on the remaining compact intervals. For every m permitted by the interpolation lemma, Ψ has continuous Lipschitz derivative, strictly increasing from zero to infinity. The inequality Ψ(r)≥r²m(r/2)/8 follows by integration on [r/2,r]. Its conjugate is finite by lower quadratic growth at infinity, at least s²/(2M) by the upper bound Ψ≤M r²/2, and o(s) at zero by the optimizer converging to zero.

For P(z)=Ψ(|z|) the radial gradient is locally Lipschitz, including through zero, by Ψ'(0)=0 and its Lipschitz bound. The transverse coefficient Ψ'(r)/r is at least m(r/2)/2. The radial second derivative m(r) holds off countably many radii by monotonicity, and any nonconstant line meets each such radius at most twice. On [0,1/2] the line spends time at most 1/4 within |h|/8 of zero, by projection onto the h direction. The remaining time at least 1/4, integration weight at least 1/2 and derivative bound |h|²m(|h|/16)/2 give a lower Taylor remainder |h|²m(|h|/16)/16. This dominates Ψ(|h|/16) by a factor at least 32. Conjugacy converts the lower bound to the upper Taylor error Ψ*(16|h|).

In the definition of U, the product |c−b||w−y| costs at most η/2 times Ψ(|c−b|)+Ψ*(2|w−y|/η). The constants A=1+η/2 and B=2/η leave at least ηΨ(|x−y|)+Ψ*(B|w−y|) above Re b(w). Since Ψ*(Br)≥B²Ψ(r)/M², one may take κ=min(η,B²/M²). A minimizing pair exists by compactness and gives the second difference upper bound at w by using that same pair at both translates.

The lower Taylor estimate at (Z_{j−1}−x)/2 with displacement (Z_j−Z_{j−1})/2 gives the correction Ψ(|Z_j−Z_{j−1}|/32). Summing conditional expectations proves a common finite lower bound for every martingale tree. The zero-length tree gives the upper bound. The negative correction in the objective gives the positive lower midpoint gap when initial branches are spliced. Coercivity follows from any fixed contact and lower quadratic growth. Translation by ±h affects no increments. Using the same nearly minimizing tree for both translates gives the correct upper second-difference estimate. Rotation invariance comes from rotating contacts and trees.

The finite convex F is locally Lipschitz in finite dimension, boundedly so on bounded balls. Its sublevel set at one is closed and bounded and contains zero in the interior by the gap at opposite contacts. Unit scalar invariance and convexity give balance. Continuity gives F=1 on the gauge sphere. The affine lower bounds imply the dual norm bound using all rotations. Radial comparison gives 1−F(w)≤C(1−N(w)) inside the body, the direction needed to transfer the lower midpoint gap.

For the dual estimate, uniformly in N-unit z and real subgradients l, the slopes are bounded and l(z)≥1−F(0)>0. Subtract the support at z−h from the upper second difference. For a=1+l(h)/l(z)+DΨ*(R|h|), require DΨ*(R|h|)≤|h| first. Then 1/2≤a≤2 and |(z+h)/a−z|≤C₁|h| with C₁ independent of D,R. Fix R=16BC₁ and D>4A/(1−F(0)). The requirements hold for all small h by Ψ*(s)=o(s). The linear term at the rescaled point is −D l(z) Ψ*(R|h|)/a. The remainder is at most 2AΨ*(R|h|), giving F((z+h)/a)≤1. The two opposite gauge bounds cancel linear terms when tested against a pair of dual functionals. Optimizing in the Euclidean norming direction yields 2DΨ(|b−c|/(2DR)) at radius Ψ'(|b−c|/(2DR))/R, admissible for small separations. Fixing a small optimizer gives a positive constant for larger separations. Finally Ψ(c₁t)≥c₁²t²m(c₁t/2)/8 dominates c₁²μ(t)/8 for small t with t≤√(c₁t/2), and boundedness and monotonicity handle the rest.

## Direct check against the Cycles criterion and numerical stress tests

An independent contradiction uses the cycle condition itself with ε=1. Pull a countable cover by its admissible pieces back to the branch set via the functionals. One closure contains a whole cylinder by Baire. Pick a cylinder therein sufficiently deep that all its cross defects are below the corresponding γ, possible by diameters and the uniform bound on lengths, and deep enough to violate the polygon inequality at n≥4. For any finite directed cycle in this cylinder use the open-ball edge witnesses λx_{i+1} with λ↑1. The cycle inequality extends to rows in the closure at each such λ close enough to one by continuity of principal arguments in the small-diameter patch and strict windows. At the limit its left side is the absolute sum of Arg(1/K_i), and its right side is Σ√(1−|K_i|). Hence
\[
 |1-\prod K_i|\le|\sum\operatorname{Arg}K_i|+\sum(1-|K_i|)
          \le2\sum\sqrt{1-|K_i|^2}.
\]
This is already contradicted by the polygon. The swapped order yields the same contradiction on the dual. Thus the model-based and criterion-based arguments agree.

I checked Cycles/reconstruct.tex as well. The powers give |v_j|≤5·2^(−j−10)√g, within the stated bound. The telescoping sum is exact over the reals. For t≤1/8 the squared imaginary error bound t/100 and the Taylor error t/100 give the stated 1−0.9t. In the mixed step 0.9·0.45>0.4 gives the preceding gap in units of 1/16. Both branches retain at least 0.7/16 after accounting for 3e_j. Earlier coefficient and b approximations cost at most (2^j−1)2^(−j)e_j. The product label closure and final uniform interior decay are valid. The companion references to Theorem 3, Lemma 16 and Theorem 17 agree with the cited manuscript.

The script cycles-polygons-check.py evaluates every directed lag at 55 decimal digits for three polygons with 8192, 1024 and 4096 vertices, respectively, with m(t)=10⁻⁹ min(1,t⁴). Output in cycles-polygons-check.txt. The minimum normalized squared deficit was above 0.478 in all three, and the cyclic left sides divided by u exceeded 6.26 while the right sides were below 0.628. This checks signs and constants independently. The proof uses no numerical evidence.
