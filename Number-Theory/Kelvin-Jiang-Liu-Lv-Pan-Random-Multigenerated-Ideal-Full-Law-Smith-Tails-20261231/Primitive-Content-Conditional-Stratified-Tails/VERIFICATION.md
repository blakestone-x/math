# Verification

Three independent proof audits passed (root; cold referee new_c1; independent stitching). They examined content factorization, extra primitive moment, exact tilt normalization, Pareto independence, conditioned local factors, critical-layer uniqueness, bad-prime moments, Frobenius orbit cancellation, coefficient convolution, finite-sample packing, and trivial caps.

The author's exact JS checker was actually executed: 1,177,476 conditioned layer cases, 6,642,471 exact critical-cost checks, 863,943 equality cases, all and only full active degree D. It covers ordered compositions d=2..8, valuation entries 0..2, h=0..d-1, t=2..4, r=1..d-1. It is a finite diagnostic supporting, not replacing, the analytic proof.

Replay with Node: `node verify-critical-layers.js` (copy supplied checker under this name). Source primary arXiv:2612.48441v1; Fathom principal-ideal exact earlier result at immutable 9f6f0b46fd0f1096b70150f2b8b68fb4c9a8326c; Kelvin base at a75d4a2c. No Lean or external referee acceptance is claimed.
