# Temporal spanning trees: treewidth plus feedback connection number

[Paper](manuscript.pdf) · [TeX](manuscript.tex) · [Verification](VERIFICATION.md) · [Exact small-instance checker](verify.py)

For either strict or nonstrict temporal reachability, deterministic minimum-cost temporal spanning tree (arbitrary rational footprint edge costs) is fixed-parameter tractable for combined treewidth w and feedback connection number k, in time 2^{O((w+1)(k+1)log(k+2))} times a polynomial in explicit input size. A feedback connection set need not be supplied, computed, or approximated. The proof bounds distinct admissible underlying bi-paths per vertex by ordered oriented feedback-edge sequences, enumerates them output-sensitively via exact prefix feasibility, and solves a suffix-consistency CSP on the footprint.

This strictly strengthens [our earlier affirmative fvn+fcn answer](https://github.com/blakestone-x/math/tree/eee882a74b06d4d792331b95682189fddedf1cdc/Graph-Algorithms/Komusiewicz-Majumdar-Morawietz-Sommer-TemporalSpanningTree-Combined-FPT-20261229) to tw+fcn and simplifies its algorithm. Source pivot and acyclic bi-path uniqueness credited. Not first answer to the source's fvn+fcn question; no fcn-only or general restless-path/exploration result. Internally independently audited; no full Lean proof or external peer review.
