# Independent review: all horizons for normalized uniform thresholds

**PASS, internal review 2026-12-13 UTC.** I reviewed the exact standalone theorem and finite checker below, not the earlier eventual-asymptotic result or a development file.

    f27840f4de8beb3fdcff4873504657c2327ab7d2741c11f9dc36cce2c46e0bae  theorem.md
    e59251f6aafd1bc902936d40b6f78c114d8eb2b576937dc65f02dbe5e4adb309  verify.cpp
    20788ec9e601b491fa05348ecb2bdd13cbd593750f6a314a10b5bc3defe439b1  replay.txt

**Scope.** For uniform observations at unit budget there is one and only one decrease in the printed total-horizon normalization, from horizon 2 to 3. The continuation-index normalization strictly increases at every positive index. Both limits are one and both increments are strictly positive at all states with nx≥338. This answers the specific normalized-threshold monotonicity issue, not the general problem of specifying all optimal policies for arbitrary laws. The proof does not need overlap with an unspecified eventual asymptotic regime.

## Source and indices

I checked images of [Coffman–Flatto–Weber (1987), p. 458, equation (2)](https://www.statslab.cam.ac.uk/~rrw1/publications/Coffman%20-%20Flatto-%20Weber%201987%20Optimal%20selection%20of%20stochastic%20intervals%20under%20a%20sum%20constraint.pdf#page=5) and [the p. 472 discussion and Figure 4](https://www.statslab.cam.ac.uk/~rrw1/publications/Coffman%20-%20Flatto-%20Weber%201987%20Optimal%20selection%20of%20stochastic%20intervals%20under%20a%20sum%20constraint.pdf#page=19). Their z_{n+1} uses n further observations, whereas the figure's displayed denominator is √(2/n) under z_n(1). Directly V₁=x, V₂=2x−x²/2, so d₀=d₁=1 at unit budget, and d₂=√3−1. Thus the total-horizon step from 2 to 3 is indeed a strict decrease. Nothing in this check identifies how the plotted samples were generated. No claim about priority.

## Radial induction and entrance

The Bellman integral follows by conditioning on an offer with unit density and retaining the larger continuation reward. For the width derivative the cap has slope one and an interior threshold has d′=1−P(x)/P(x−d); positivity and nonincrease of P inductively keep these slopes in [0,1]. The gain derivative agrees from both sides at the switch. Thus P_{j+1}=1+(1−d_j)P_j has the stated Lipschitz and monotonicity bounds. In particular D is absolutely continuous and R=xD′/2 at radius √x. Direct differentiation gives (3). For the interior radial interval, differentiating the unit integral gives (r−h)′=q. In the derivative of the next slope, split the correction into 2−2hD+2(r−h)(q−1)D. Its first part equals −2∫(s−r+h)Q(s)ds; the second equals 2(r−h)q∫Q(s)ds. This is exactly (4), including its sign. The maximum recursion (5) follows by maximizing 2r+(1−r²)M in the capped case and using h≥1/M otherwise. The bound on M² follows by summing the reciprocal-square increments; (2+log j/2)/(2j) decreases for j≥1. It gives M≤1.02√(2j) at j≥64 and M≤√(2j)/.99 at j≥338.

In the crossing jx<2≤(j+1)x, x≤1/32 and jx≥2−x. Through the first index τ with Vτ(x)>1 the geometric-sum formula is valid on the entire lower interval. The integrated alternating estimate through degree six at 27/20 is exactly 10265964597/10240000000>1. Thus 1<τx≤1.35+x<1.4, in particular τ≤j. For t=τx fixed, differentiating the logarithm of (1+2t/(1−x))(1−x)^{t/x} gives the lower bound in the theorem: the series coefficient (m−1)/m is at most (m−1)/2 for m≥2 and 3(1−x)>2t. The degree-seven lower polynomial for (1+2t)e^{−t}−1 at t=7/5 is −1127336/17578125>−.065. Thus even when entering from negative curvature the nonnegative source has adequate time: the left-sum bound through the crossing is at least ∫_{1.4}²(1−t/2)dt=.09. A negative state gains at least the source because retention is in [0,1]. A nonnegative one stays nonnegative. The switch exceptions are null and need not be differentiated through. Within the compact band, old-source nonnegativity and the new slope bound propagate (6).

When (j+1)x>11/2, y>√(11·64/65)>3.28. Throughout the full trial interval Us>2.18; the trial integral is at least 1.1(1−.19/2.18)>1. Thus the true width is interior and at most the trial width. In the trial gain expansion I get, by w=1+cℓ and y=w/v,
$$
 2y-1-(2yw-w^2)(1-c/y)
 = c(2-v)-2c(1-v)\ell/v+c^2(2-v)\ell(1-\ell/v).
$$
The first two terms are at least cv²/3 by the logarithm series. With v≤.34 the upper coefficient for the opposing term after dividing by cv² is 209741/653400<1/3. Consequently the slope increment exceeds 1/U. The same interval is in the prior curvature region and q≥(1−.19/3.28)/1.02>.9, whence (r−h)q>h. The kernel of (4) is nonnegative. No new second-derivative exceptional sets enter the integral.

## Final strict comparison

For nx≥338 all secondary predecessor intervals in §5 lie inside the preceding induction, since y≥26 and two widths of 1.1/U still leave Us≥23.8. In particular .19/(1−1.1/26)<.2. Monotonicity of D on the predecessor interval gives hD≥1, hence D_{n+1}−D_n≤1/D_n there. If h₊<h, subtracting the unit integrals gives (h−h₊)/h₊≤(U−.2/r)^{-2}; the cost ratio multiplies this by 1−h/(2r−h₊)≤1−.495/y. The strict residual .095y−2.46+1.2375/y is positive already at y=26 and thereafter. The next comparison uses r²≤1, and the last denominator after rationalization is at most 2(n+1)+.5. This proves the stricter total-index increment and therefore the continuation one. If h₊≥h both are immediate. The same bounds force Uh→1, h/r→0 along nx→∞.

## The uniform tail

The Poisson trajectory on a compact interval satisfies a Lipschitz Volterra equation. The Euler consistency bound T²/N² and the finite-time Lipschitz product give uniform convergence of the discrete concave values, so the limit is concave without any asymptotic ansatz. For w=tp, w′=1−δp with 0≤δp≤1; δ′∈[0,1], p≤1 and p′≤0. Then w″≥−1 and w″≤(δ/t)((1+δ)p−1)≤1, including one-sided control at zero by continuity of w′. For two nonincreasing slope profiles P,L with widths d,e, if d<e the longer L-integral is at most one while the P-integral equals one. If d>e, the L-integral on its shorter interval equals one, and the longer P-integral is at most one. In both cases |d−e|L(x)≤d||P−L|| on the prefix, including capped profiles and zero. Substituting into the slope update proves true nonexpansion. For L_a=a p(ax), the time derivative w′(ax) has Lipschitz constant ≤x, hence error ≤jx₀/2 on [0,x₀] after j unit steps. At t=jx₀ this proves (8). For J=8192, the two scaled errors sum to at most (JX)(1+J/j)/2≤JX<6 on every retained tail node. Integrating the scaled slope rescales the width inversely, preserving d′, xP and G. No control of tail second derivatives by finite differences is assumed.

## Finite certificates

* The right-endpoint lower integral works even without monotone stored approximants: the **true** slope is nonincreasing. Since the mesh lengths are nondecreasing, telescoping bounds true right-rule loss on any prefix by jΔ_i. The last crossing cell adds at most another jΔ_i. The excess width times P(x_k) is bounded by the longer width times the previous maximum error plus 2jΔ_i; multiplying the old error by its complementary retention cancels that width factor. This proves (11) after signed rounding. Truncating to smaller prefixes preserves all prior histories. The last compact step lowers all slope inputs before finding predecessor indices and raises the upper bounds, with no discrete update.
* The index named previous at cell i is exactly the lower-bound predecessor node for **i−1**. Since x−d(x) is nondecreasing it bounds all predecessors throughout this cell from below. Its upper slope therefore bounds all denominator slopes, and a strictly positive index forces an interior width. Tests (12)–(13) are conservative squaring with a positive left side and maximization of p(1−p/v) at v/2 or the active lower bound. For base curvature, a negative lower R must be multiplied by an upper retention, supplied by d≥min(x,1/j); the implementation does this and scales a negative source by the upper x. Its signed quotient subtracts one exactly for negative nonzero remainders. At the final base step the already accumulated R₆₄ is tested before update.
* The affine operator is nonexpansive by order preservation and translation equivariance. The exact positive-part gain is a sum of trapezoids plus at most one partial triangle, and the inner integer floor cannot change the final floor after adding an integer and dividing by 2M. Downward rounding and true chord deficiency j(j−1)/(16M²) give exactly the summed one-sided error. The computed drop differs by at most that error, not twice it. Inverting at 1±error, capping and rounding outward is valid also at n=1. The square comparisons have the correct old and new integer horizon factors. They close the range 1≤n<338 exactly against the analytic inequality for n≥338. Prefix products and squared inequalities have the indicated signed 64/128-bit margins; the candidate (12) left bases before squaring are below 2^58 in either mesh.

## Reproduction and independent alternate calculation

The unmodified checker compiled with g++ -O2 -D_GLIBCXX_ASSERTIONS -Wall -Wextra -fno-sanitize-recover=undefined -fsanitize=undefined -std=c++17 and reproduced replay.txt byte-for-byte.

I also implemented an alternate integer calculation, separate from the original. It uses cumulative integral tables instead of sliding-window subtraction, scales 2^25 and 2^37 for slope and value, a maximized interior quadratic source for the base curvature as well as the compact band, exact 1/j for negative retention, a different endpoint convention in the partial trapezoid, and inversion rounded on the residual budget. Compiled with the same checks and -O3, it found:

    base: 1,015,809 tested cells, minimum R lower bound 2228936/33554432
    compact: 43,370,921 tested cells, 3,586 widened, minimum G lower bound 754690/33554432
    d338 ∈ [166675204109,166676161417]/2199023255552
    337 continuation increases, 336 total increases and one total decrease (continuation 1 to 2).

    422bd33a87252ae81c3626b89f0a3219f6f07d867efd564775838437f3a09825  alternate.cpp
    36cd045e2dd4cd9be50231a30089dc5318fa481765abbb1c4ce20f454683e4a1  alt.txt

The alternate reproduces the finite conclusions independently; the all-index passage rests on the analytic arguments above. This is an internal audit, not external review or formal verification.
