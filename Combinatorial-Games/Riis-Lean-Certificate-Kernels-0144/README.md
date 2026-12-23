# Lean 4 proof components for Riis's pattern-race program

This collection formalizes concrete mathematical dependencies of the arithmetic and rational-bias race proofs. **It is not an end-to-end Lean proof of the complete p=1/16 exclusion or p7 classification.** It makes the exact scope of each formal theorem visible.

| Lean module | What it actually checks |
|---|---|
| [RiisUnequalFormal](RiisUnequalFormal.lean) | Independent first-hit renewal law, normalized waiting mass, comparisons of unequal lengths, and dyadic residual certificate soundness for actual word race scores |
| [RiisAdjacentCertificate](RiisAdjacentCertificate.lean) | With the 77 supplied reversed adjacent comparisons, exactly two sorted cyclic triples and mutual-reachability clusters; the arithmetic comparison census is an external input |
| [RiisP7Actual](RiisP7Actual.lean) | All six actual strict comparisons for the two source-known p7 cyclic triples, from exact dyadic enclosures |
| [RiisProfileFormal](RiisProfileFormal.lean) | Equal genuine border profiles imply identical first-hit mass and identical actual comparisons |
| [RiisP16TailFormal](RiisP16TailFormal.lean) | Exact length probability cutoffs, tail constants and parent monotonic bound; tail score sign conditional on kernel estimates and residual gap |
| [RiisP16PruningFormal](RiisP16PruningFormal.lean) | Necessary corrected-rank gates, modular and reciprocal-lattice pruning, interval rejection; not search completeness |
| [RiisP16CrossMultiply](RiisP16CrossMultiply.lean) | Exact integer cross-product theorem implies real rank error gate |
| [RiisP16MeanInjectivity](RiisP16MeanInjectivity.lean) | Genuine binary words of arbitrary lengths have injective exact reciprocal border sums at p=1/16, with actual border geometry and profile equivalence; the reciprocal-sum/expectation identity remains a prior mathematical ingredient |
| [RiisParentChain](RiisParentChain.lean) | Overlap-parent inequality from explicit standard border-chain membership hypotheses; no global finite search completeness claim |
| [RiisKernelVariation](RiisKernelVariation.lean) | Quantitative lower, increment, affine and variation bounds from explicit renewal/kernel hypotheses |

| [RiisP16CatalogFormal](RiisP16CatalogFormal.lean) | Exact kernel-checked 36 supplied residual-row statistics, 594 eligible strict rank gates and count; does not establish catalog exhaustiveness |

## Build and verification

Lean 4.19.0 (6caaee842e94), Mathlib pinned at c44e0c8ee63ca166450922a373c7409c5d26b00b. In a workspace with this Mathlib toolchain, copy the sources to one directory and make it part of LEAN_PATH. From workspace root:

```sh
export LEAN_PATH="$(pwd):$(lake env printenv LEAN_PATH)"
lean -o RiisUnequalFormal.olean RiisUnequalFormal.lean
lean RiisAdjacentCertificate.lean
lean RiisP7Actual.lean
lean RiisProfileFormal.lean
lean RiisP16TailFormal.lean
lean RiisP16PruningFormal.lean
lean RiisP16CrossMultiply.lean
lean RiisP16MeanInjectivity.lean
lean RiisParentChain.lean
lean RiisKernelVariation.lean
lean RiisP16CatalogFormal.lean
```

Each source has been compiled successfully in the authoring verification process, with only standard Lean axioms as printed. See the per-module author verification and [independent replay summary](root-replay-summary.txt); memory-limited independent retry of the large p7 actual-edge file did not complete, and is not represented as an independent second compile. The independently rerun modules have their own exact compiler outputs.

## Attribution

Søren Riis, [Which coins admit cyclic races?](https://arxiv.org/abs/2612.33153v1), [technical companion archive](https://doi.org/10.5281/zenodo.25448693), v1.0.0. Riis's CC BY 4.0 Source.lean portion and the original Bridge/Residual methods are explicitly credited in RiisUnequalFormal.lean, adapted from Lean 4.26 to pinned 4.19 and generalized to unequal-length comparison certificates. Upstream attribution/license terms remain in force. The two p7 cycles are Riis's source-known examples, not new examples. The remaining analytical and computational argument is in the [full Q2 proof packet](../Riis-One-Sixteenth-Full-Q2-0119/README.md).

Internal proof research; no external peer review implied.
