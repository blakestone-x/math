# Independent FPT partial Lean v2 replay

PASS, exact source 16,367 bytes SHA256 aedb0254df97fb07d0eb1a0720120d0188989dc6a1650117a45ecac70b37cba2. Retrieved exact source into distinct /tmp/fpt-r4-lean-v2/FPTBarrierV2.lean; no modification. Lean 4.19.0 (commit 6caaee842e94), Mathlib Git HEAD c44e0c8ee63ca166450922a373c7409c5d26b00b, toolchain leanprover/lean4:v4.19.0. Pinned existing dependency cache reused, not independent clean public checkout.

Command from /tmp/fathom-lean-check/project:
PATH=/tmp/fathom-lean-check/lean-4.19.0-linux/bin:$PATH lake env lean --root=/tmp/fpt-r4-lean-v2 -o /tmp/fpt-r4-lean-v2/FPTBarrierV2.olean -i /tmp/fpt-r4-lean-v2/FPTBarrierV2.ilean /tmp/fpt-r4-lean-v2/FPTBarrierV2.lean
Exit 0, no warnings. Olean SHA d791fc717dd99a1d544f9d2a8cc9bb9d9bba5d7ae488f48b6028c91d15ab171a; ilean SHA 200aa30aa8d2e0c401b189322837c8049aa370a82f173103ed4bf08531774b4c.

All 13 printed axiom reports exactly [propext, Classical.choice, Quot.sound]: tilt_log_normalization, reciprocal_rate_sum, barrier_nonnegative, tilted_variance_bound, cramer_rate_scalar, cramer_rate_reciprocal, tilted_density_identity, tilted_density_dominates, tilted_integral_transfer, exists_centered_tilt, through_point_has_positive, through_point_centered_tilt, block_capture_amplification.

Fresh importer from same lake project, with LEAN_PATH=/tmp/fpt-r4-lean-v2:$LEAN_PATH under lake env, imported exact newly generated FPTBarrierV2.olean and printed 8 remaining declarations' axioms: barrier, tiltedRate, weighted_rate_sum, expProductDensity, zTilt, blockMiss, allBlockMiss, allBlockMiss_subset. All 8 exactly [propext, Classical.choice, Quot.sound], exit 0. No sorry/admit/axiom/unsafe grep hits. 

## Source scope
v1 retained the finite algebra, Cramér identity, variance bound, density-ratio domination and nonnegative-integral comparison. v2 adds actual intermediate-value existence of t>0 with every 1-t b_i>0 and sum b_i/(1-t b_i)=0 when sum b_i<0 and some b_i>0. Proof picks maximal B, S=1+sum |b_i| and T=S/(B(S+B)), verifies positivity of all rates on [0,T], f(0)<0 and f(T)>0, and IVT. The negative-mean through-point condition forces a positive coefficient because x_i>0 and dot(b,x)=0. The combined theorem therefore establishes existence, centering, variance proxy and integral comparison simultaneously for any base measure.

New block theorem concerns the actual sets where x is outside convex hull of the sample, and inclusion in product of each block's miss event. With an arbitrary block probability measure nu and assumption nu(blockMiss)<=1/2, product-measure miss is <= (1/2)^k. No measurability requirement needed for this outer-measure cylinder calculation; source uses Measure.pi_pi and measure monotonicity. It does not establish the assumed half-miss bound or identify nu with the uniform-simplex iid block law.

Not formalized: exponential product density as normalized law, uniform-simplex exponential representation, tilted halfspace sign and anti-concentration estimates, actual depth lower/upper sandwich, the HLO sampling-depth theorem, uniform capture regime/actual geometric volume, Gaussian limit, a.s. result. Report as independently kernel-replayed partial Lean component only.

For clean dependency setup use lean-toolchain above, lakefile:
import Lake
open Lake DSL
package FPTBarrierProject
require mathlib from git "https://github.com/leanprover-community/mathlib4.git" @ "c44e0c8ee63ca166450922a373c7409c5d26b00b"
Then lake update && lake exe cache get && lake env lean FPTBarrierV2.lean. This is reproducibility recipe, not a claim this run downloaded fresh cache.
