# Actual source renewal and opponent-kernel identities in Lean (0156–0206)

These independently reconstructed formal modules derive central source identities used in Blake Stone's mathematical solution of Riis Question 2 at p=1/16. All seven exact modules were author-compiled EXIT0 under Lean 4.19.0 commit 6caaee842e94 and Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b. Author receipts state exact scope and standard axioms. No placeholders or native_decide. The underlying prior mathematical source is Søren Riis, arXiv:2612.33153 and the technical companion GitHub SR123/which-coins-admit-cyclic-races (cubic.tex); this is formal verification of those dependencies, not a claim of new priority over the source.

## Verified results
- RiisRenewalMonotonicFormal: genuine first-hit masses antitone and adjacent lag convolution jumps bounded by product of word probabilities. General biases, lengths.
- RiisKernelIdentityFormal: exact normalized renewal tail identity, signed tail difference, and infinite signed race score kernel identity (tester variable form), derived from verified Law. No assumed source kernel formula.
- RiisRenewalMeanFormal: actual expected completion waiting time equals exact border-return reciprocal sum; actual weight matches reciprocal prefix word probability if border and zero otherwise; mean≥1/u.
- RiisSurvivalSplitFormal: genuine finite Bernoulli no-hit probability equals completion tail; two independent hit-free pieces separated by one toss yield S(i+j+1)≥S(i)S(j)−n u.
- RiisRenewalRaceLowerFormal: actual x+y+c=1 and sharper equal-length renewal race bound |μ_A y−μ_B x|≤n μ_A μ_B u v (source uses m+n). Actual monotone cross-correlation loss proof.
- RiisKernelErrorFormal: source error e_i=f_i−S(i)/μ exact delayed-weight identity and exact delayed monotone difference total variation, gives Σ|e_i|≤2uD with deficit D≤n. Generic under actual Law nonnegative h and monotonic first-hit, verified above.
- RiisKernelReindexFormal: actual full completion convolution support, normalization, adjacent Lipschitz, weighted Cauchy product, exact source opponent kernel G_b form and signed race identity.

## Build
Use the published earlier Riis-Lean-Certificate-Kernels-0144/RiisUnequalFormal.lean as prerequisite. Compile that as RiisUnequalFormal.olean in the Mathlib workspace first. Set LEAN_PATH=.:$(lake env printenv LEAN_PATH) at the pinned Mathlib project. Compile each supplied source in this order (lean -o NAME.olean NAME.lean):
1. RiisRenewalMonotonicFormal
2. RiisKernelIdentityFormal
3. RiisRenewalMeanFormal
4. RiisSurvivalSplitFormal
5. RiisRenewalRaceLowerFormal
6. RiisKernelErrorFormal
7. RiisKernelReindexFormal

The 0157 kernel identity file incorporates and supersedes the earlier 0156 finite tail identity excerpt to avoid duplicate namespaces. No entire Q2 Lean formalization claim: the last quantitative source G0 lower and increment estimates, common-composition restriction, low-one-count exclusions, global log-lattice and descriptor/catalog completeness still have remaining formal obligations. This package materially discharges source identity, mean, survival, race partition and variation foundations used by the finite-tail proof. Independent external mathematical review remains outstanding.


Published [earlier exact Lean kernels and dependency](../Riis-Lean-Certificate-Kernels-0144/README.md), [parent-stage Lean bridges](../Riis-Lean-Parent-Bridges-0147/README.md), and [complete independently audited mathematical Q2 proof](../Riis-One-Sixteenth-Full-Q2-0119/README.md).
