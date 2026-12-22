# Exact finite random-completion gain for every equal-depth-two tree

This paper resolves Zhao–Wang–Zhou Conjecture 6.1 for **every** tree consisting of one root with J children, each carrying the same number l of pendant leaves (including stars and pure subdivided stars). The exact benchmark holds for all host graphons and all completion probabilities; the strict normalized single-missing-edge endpoint and equality characterization at the optimal regular degree are proved. The previous 28 residual pairs are now closed by a fully exact arithmetic Bregman certificate. This is not the unrestricted finite all-tree conjecture, and mixed branch multiplicities remain separate.

[Integrated 15-page proof (PDF)](ZWW-equal-depth-two-full-finite-family-2058-review.pdf)
- [Final residual exact checker](equal-depth-two-final-residual-bregman-cert-2054.js)
- [All 28 reference results](equal-depth-two-final-residual-bregman-cert-2054-output.json)
- [Final Bregman cold audit](equal-depth-two-final-residual-bregman-cold-audit-boyer-2059.md)

Run Node.js on the final residual checker and the previously released comparison certificates. The earlier finite certificate and its audit remain in the predecessor release. The final checker can be run on all 28 pairs or a half-open index batch using, for example, `node equal-depth-two-final-residual-bregman-cert-2054.js 0 4`. A fresh full local replay matched every aggregate counter, every pair result and the empty fail list: 6,166,624 outer boxes; 2,676,474 inner intervals; 28 passes, no failures. Outward exact BigInt arithmetic and exhaustive coverage are explained in the manuscript. The certificate checks scalar inequalities, not samples of host graphs. The domination method applies iff J≤l+1, so the proof genuinely covers all nondominating equal-depth-two shapes as well.

This supersedes the [28-residual theorem](../equal-depth-two-trees-28-residual-2048/README.md). Internal audit is not external peer review.

