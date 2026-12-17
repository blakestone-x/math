# Independent proof and certificate audit: constant occupied axial fiber length in the cubic torus

**December 17, 2026. Verdict: PASS, with the stated restrictions.** This is an internal analytic and computational review, not formal verification or external peer review.

Reviewed complete artifacts (SHA-256):

- theorem.md: 1aba3ec1c8602ad7615ec6e1b80b9f513a9dae3f9656a6983268d63d8475ae10
- verify.py: 046ac455fc57b638e0ee3e829ac218d97eff5b8332147b9644757f0b2986b656
- replay.txt: cbe8fce33a3cfb9c756ddd5d0846ed818dc40371d4a2c89902de572f0afaffc1

### BV flux and rank pairing

I checked the square-torus profile and strict interior band equality in [the pinned half-support result, §1](https://github.com/blakestone-x/math/blob/0beb5050bd97c8e516f352088d7caa6c6a42ba57/Square-Partitions/cubic-half-support-crossover-and-separation-3478/theorem.md). For the present argument the signs follow from \(D\chi_i=-\nu_i\,dS\): adding the two occupied-label fluxes cancels the internal interface; half their difference has the whole internal flux. The dual count contribution comes from two exterior contacts and one internal one or at least four exterior contacts. Four cannot give equality on the mixed region. At pure values the absolutely continuous scalar gradient vanishes. The singular bound uses the full signed identity and perimeter, not just jump variations.

For the level-dependent dual use the increasing Lipschitz primitive \(F(s)=\int_0^s p(v)\,dv\). Its absolutely continuous variation costs \(p(t)|\nabla t|\); the preimage of any exceptional null set of levels has zero gradient a.e. there by scalar coarea. Its singular cost is at most \(p_0|D^st|\), including the Cantor part and the integral between the two traces at jumps. Coarea for the monotone composition yields the weighted superlevel perimeter, ignoring flat primitive intervals with zero weight. This justifies the first term of (3) even for a discontinuous level weight.

For the offset, choose a uniform descending rank and apply the generalized inverse of \(m\). The resulting level has the law of \(t\). A level atom of mass \(b\) has rank interval \([m(v),m(v)+b]\) up to endpoints, and outside those intervals the inverse recovers its rank a.e. This also handles singular continuous laws, without a density assumption. On an interior atom the gradient vanishes a.e. and the offset budget is one, enough for every skipped rank. The intervals of the two pure atoms lie outside \([r,R]\). Thus there is neither a missing jump cost nor double counting at atoms.

### Range enclosure and replay

The endpoint dual satisfies \(G(0)=1,\ G(\sqrt{15}/4)=0\). At the analytic corner the convex-loss chord has slope \(6-\sqrt{15}-\sqrt3<.4\) and \(\int_0^1 q/g(q)\,dq=1/4+1/(2\pi)\) by symmetry. The two displayed gain coefficients exceed .14 and .12 respectively, each larger than the .1 cost of shortening. At the exact corner the positive increase of \(H_\mu(d)\) over 1 for \(d>0\), plus the singular term, forces a constant. The central choice gives 1 at \(\mu_0\), and strictly more than 1 for the .52 gate.

I independently read the checker and executed its unchanged source with Python 3 and NumPy, assertions enabled. Exit status zero; the 235-byte stdout matched replay.txt exactly:

~~~text
constant 0 31900000 50000000 100000000 passed 6396 analytic 4 min gap 514560
robust 0 31900000 47600000 100000000 passed 6716 analytic 4 min gap 762293
PASS: both complete split exterior-range certificates (other halves by reflection)
~~~

The acceptance is over whole rectangles. Reflection covers the opposite tail, preserving the robust mean interval. There are \(64\cdot100\) and \(64\cdot105\) rectangles including the four analytic ones in each mode. The directed Machin lower bound, integer square brackets and clipping before the square root are valid. Concavity gives an endpoint minimum for the scalar profile throughout each physical panel. The affine numerator maximum is rounded upward on that panel, and the ratio is capped at the upper bracket for \(p_0\). A zero lower denominator with positive integer numerator forces that same conservative cap. The nonnegative clipping of the downward offset is valid because the true \(G\) is nonnegative; thus the minimum interval length may multiply the downward average.

For feasible means the normalized position \((\bar t-r)/(R-r)\) decreases in either endpoint, and clipping its bounds to \([0,1]\) remains safe even when some mean/rectangle combinations are infeasible. The smaller affine endpoint evaluation is rounded down; a negative value uses the upper mass multiplier. All candidate witnesses respect lower endpoint allowances. The search order affects only discovery, never acceptance. Integer products, sums of 512 charges and adjacent-square checks fit signed 64-bit arithmetic, and the floating root is checked by exact bracketing.

### Equality and variable fibers

The positivity of \(G\) up to the cap gives the required scaling inequality below \(\mu_0\). Central equality must saturate the constant \(p_0\) calibration, leaving no singular perimeter because \(p_0<1\). Equality of projected vector pairings fixes the actual interface directions. The exterior slopes have magnitude \(\sqrt{15}/7\), the internal one \(\sqrt{15}\), and their signed contributions give \(d_0=8\sqrt{15}/7\). On pure fibers count saturation rules out additional tilt.

The central split is therefore Sobolev with nonzero gradient on the mixed set. It has no interior level atom or skipped open level interval; otherwise truncation would give a nonconstant zero-gradient Sobolev function. This puts almost every intermediate superlevel strictly inside the band regime even if a range endpoint is at its edge. Nested coordinate bands have one orientation. Their two moving ends and the slope equation give two ramps; the mass fixes the pure lengths. The missing transverse normal component vanishes for the entire cluster, not only its scalar lengths.

On each open ramp the Lipschitz slice representative and positive component lengths preclude changes of order. The occupied interval endpoints continue across pure portions since \(0<\mu<1\). With \(A\) first, the exterior \(A\) face gives start derivative \(-a'/8\), and with \(B\) first the derivative is \(a'/8\). Opposite orders on the two ramps would produce net displacement \(\pm\mu/4\), not an integer. The resulting area on mixed fibers is \(2(8/7)+4=44/7\), giving the claimed total. At the constant split, three contacts and axial normals force the Double Slab.

For the variable-fiber extension I checked the clipped difference identity including the singular chain-rule bound. At a one-label occupied fiber the potentially missing internal offset is at most one. Vacant fibers lose at most three and full fibers at most two, giving the stated loss with the vacant set counted inside the lower tail. The mean error is at most \(.02496/(2\cdot.52)=.024\), and the pointwise gate has smaller total excess. Equality in the gate forces an interior constant clipped split, then zero unclipped difference by equal volumes, and finally axial slabs by the transition bound.

This is an exact classification in the constant occupied-length class and a sufficient exclusion test for variable lengths. It is not an unrestricted cubic classification or a proof that the ramp solves the unrestricted stationary equations.
