# Verification

**Status:** Independent analytic reviews by three nonauthor reviewers passed the full fixed-cost rigidity theorem. One reviewer independently replayed the final strict primary interval certificate. No external peer acceptance or formal proof-assistant certification is asserted.

## Reproducible certificate dependency

The exact immutable [complete scalar theorem and certificate](https://github.com/blakestone-x/math/tree/8a69e6f232d05980c30e92fa7cd283227ff377ae/Graph-Theory/Kelvin-Davoodi-One-Color-Clique-Partition-Critical-Cubic-Exact-Split-Envelope-20261231/Complete-All-Cost-Exact-Phase-Diagram) contains `certificate.js` and `certificate-output.json`, along with the separate Python independent checker and occupancy identity data. The rigidity argument specifically uses the **strict negative analytic-chart coefficient tests** in the primary code.

Run `node certificate.js` from that pinned directory. Independent replay of the final strict source in V8 confirmed:

- 75 closed initial rectangles; 49,817 visited nodes; 24,946 leaves.
- 299 strict mass/row leaves, 1,042 analytic equality-chart leaves, 23,605 strict expectation leaves, 0 positive-correction expectation leaves.
- Maximum depth 20, zero pending or unresolved cells.
- 47 exhaustive multiple-occupancy patterns and 127 exact rational coefficient equations.

The binary identity 49,817 = 2 × 24,946 − 75 holds. The parent includes another exact implementation with distinct fixed-point precision and subdivision choices; the present independent replay explicitly checked the primary strict version needed for rigidity.

## Analytic review

- Direct source Appendix A, equations and bounds were checked, including the strict margins for costs above sqrt(7)/3. For costs at or below 1, the mass bound p<1/2 is derived from the positive margin lambda→b>(1−c)/2 and row bound; the estimate 1/(1+c)<1/2 is used only above 1.
- The previous first-transition sample identities and low-mass strict exclusion apply at the limiting mass, even when the sequence λ approaches the supremum from below.
- In the middle range, a closed certified leaf containing the limiting cost/mass point supplies a strict negative correction margin or strict exclusion. Continuity at that point is enough; no assumption that the entire sequence lies in the leaf, or has λ above its chosen split lower value, is used.
- The explicit analytic near-critical range beginning at 91/50 supplies a uniform negative collision coefficient. If tail collision mass stayed positive, every integer split constraint would retain positive slack, permitting a strict increase of the feasible cross weight. This contradicts the exact scalar supremum.
- The limiting aggregate split maximum is necessarily at a breakpoint: an affine flat interval maximizing at a fixed mass would require two different active split masses to be equal, contrary to strict monotonicity in the split index. Active indices are exactly those in the pinned scalar phase diagram.
- Near-equality on k and k+1 tail draws uses a nonnegative expected deficit on the no-repeat event and controls the positive collision excess separately. Deleting one sample and replacing a second yields shared-index pair concentration; symmetry and a common-index bridge yield independent-pair concentration. Median concentration then identifies the deterministic tail and cross values.
- Both types of weights are bounded above by 1 but can be arbitrarily negative. Convergence in probability plus convergence of their expectations gives weighted L1 through the nonnegative variables 1 minus the respective weights. This avoids an unjustified uniform integrability assumption.
- All claims refer to the minimum-support simplex maximizers, and no extrapolation to original arbitrary input weights or unweighted graph edit distance is made.

## Prior and limitations

The source is Davoodi arXiv:2612.47431v1, Appendix A. The earlier critical cubic and diffuse-tail work, first-transition companion, and the complete scalar envelope are linked directly in the manuscript. Source references 6 and 7 announce stability-related work in preparation; their exact contents were not available. No duplicate claim of the scalar envelope, no full two-color result, no finite graph structural classification, and no external acceptance is asserted.
