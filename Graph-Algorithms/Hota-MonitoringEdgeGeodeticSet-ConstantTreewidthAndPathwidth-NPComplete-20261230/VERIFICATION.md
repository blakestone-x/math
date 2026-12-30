# Verification

The frozen proof was independently reconstructed by two mathematical reviewers (root and prior-art lane); both passed the complete reduction, including all shortest-path comparisons, slot rounding, connectedness and decomposition bounds, and the source's visibility-to-monitoring transfer. This is internally audited mathematical prose, not a formal Lean certificate.

The primary source arXiv:2612.31946v1 was checked directly, including Lemma 2 (lines 224–247) and §7 (lines 601–604). The rectangle-hitting NP-hardness is credited to Madireddy–Mudgal, and the monitoring transfer to Hota. Exact-source, title and topical checks of the current own repository and the 14,045-record WRS index yielded no matching result; targeted historical and recent literature searches likewise found no exact constant-width monitoring hardness theorem. These are scoped search results, not a guarantee of global priority.

Run `node verify.js` (Node.js, no dependencies). The exact integer-BFS diagnostic checks local visibility and rounding in 20 deterministically generated instances, totaling 275,080 subdivided vertices. It independently enumerates all candidate/guard and candidate/rectangle tests, nonlocal guard failures, all-guard slot conditions, rounding and special-region conditions. The recorded output is in [checker.log](checker.log). It is a finite diagnostic rather than an exhaustive proof of the reduction.

The five-page PDF was compiled twice from the final source without warnings and all pages were visually inspected.
