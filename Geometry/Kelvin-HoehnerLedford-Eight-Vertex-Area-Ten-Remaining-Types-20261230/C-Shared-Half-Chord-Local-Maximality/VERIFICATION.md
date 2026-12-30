# Verification

The main shared-half-chord theorem passed two independent analytic audits and both reviewers actually replayed the interval checker. A third raw Node replay of the exact source bytes also passed. The complementary physical proofs independently passed two analytic reviews and actual replays. All intervals are outward binary64; the separate Gram margins use exact rational arithmetic. The mathematical scope remains local: no high-area localization or unrestricted optimum.

Main exact source byte SHA-256:
- shared-checker.js: `76ba8f3944c2bef06ad850c1c125873ed0f2f37ca676280979165fb82ff65341`
- rank-checker.js: `2654d1c33fa7f3f432669e2d418f9ef3b4fdf4a9eb2816318cc0dff8ca756597`

Run `node root-checker.js`, then `node rank-checker.js` and `node shared-checker.js`. The rank tree verifies 127 nodes, 64 leaves, lowest determinant .23464292064063025. The mixed and inner face envelope trees verify 12,499/6,250 and 209,437/104,719 nodes/leaves respectively, minimum pivots 1.959359055801739e−6 and 4.125123484119405e−9. The global constrained Hessian matrix has least lower pivot .04499866948541493. Angle-Hessian norm bound 19.88991803222644, positive Taylor coefficient upper .0022787069145332986 versus negative coefficient lower .009999999999999965. No failures or unproved cells. Replay checks the determinant and multiplier intervals at the exact rational anchor enclosure, not numerical stationarity.

## Complementary physical methods

Exact raw byte SHA-256:

- root-checker.js: `7fa3951159fc194ebdbe8abc76ff691e447aa3ceeb799df08c84fe3786daa045`
- physical-checker.js: `37b002f2dc7bbfc303cca9328510d6af4a2892a126dec08f1199bf2ad70a7bd3`
- penalty-checker.js: `879c468a9020050731729292e966fd5803422d83c73773fa0af92d7934f970ad`
- gram-checker.py: `4baad99e9234df0f835b43a6d8ca0e9448627128d15542f80ebc00411ace97e0`

Run `node root-checker.js`, `node physical-checker.js`, `node penalty-checker.js`, `python3 gram-checker.py`. No third-party dependencies. Root outer 1,259 nodes and local 241, exact parameter enclosure ±4e−12. Normalized 13D min negative-Hessian pivot .030301897630475087 and strict facet margin .6735766782937183. Orthographic 16D penalty min pivot .022659839704579143, margin .6706185068465426. Exact Fraction Gram intervals confirm all eighteen anchor edge dots abs<.36 and numerical propagation/root margins. The included raw replay log records every pivot interval and root/Gram output. The preceding D2d symmetric optimizer and ten-type results are explicit dependencies; no external referee acceptance or proof-assistant verification claimed.

