# Random stable roommates: the Mertens research program

**Priority correction (23 December 2026):** earlier work by Zixuan He already resolves the original mathematical questions of Conjectures 2, 4 and the fixed-density assertion in 5. [Exact source comparison](PRIORITY-CORRECTION.md). The linked reconstructions remain mathematically internally audited; the broader extensions below are separately scoped, with priority provisional or unresolved. They must not be counted as new solutions of those original conjectures.

A reading guide to our AI-assisted work on Stephan Mertens's 2005 paper, *Random stable matchings* ([original paper](https://doi.org/10.1088/1742-5468/2005/10/P10008)). In recognition of the lasting importance of his questions and of the methods and earlier results of the researchers cited below.

The proofs have passed independent **internal mathematical audits**, not external peer review or formal verification unless explicitly stated. Novelty and conclusions remain open to external scrutiny.

**New partial progress on Conjecture 3:** [periodic pressure corrections for dilute grids and all exclusive odd cycles](../Mertens-Grid-Periodic-Pressure-Diluted-and-Exclusive-Cycles-0351/README.md). The full higher-dimensional undiluted case remains open.

## The five original conjectures (historical attribution and exact scope)

| Original question | Current status and proof |
|---|---|
| 1. Complete-graph solvability | Prior exponent proof and correction of the conjectured leading constant by [Young and Studebaker](https://arxiv.org/abs/2610.07741v1), including corrected leading constant. Not claimed as our result. |
| 2. Size of invariant odd-cycle obstruction | **Earlier He result; independent rediscovery.** For complete, independent uniform preferences, even n, He proved the conditional odd-cycle mass asymptotic √(π/8)√n, beta–Rayleigh limit and integer moments, disproving the logarithmic factor, plus microscopic Poisson counts. This packet also proves ranked Poisson–Dirichlet lengths and Gaussian count with a joint multiscale theorem; priority for these extensions remains provisional. [Integrated paper](../Mertens-Stable-Roommates-Multiscale-Odd-Cycle-Law-0304/README.md) · [PDF](../Mertens-Stable-Roommates-Multiscale-Odd-Cycle-Law-0304/proof.pdf) · [Original aggregate theorem](../Mertens-Stable-Roommates-Conjecture2-Odd-Cycle-Distribution-0257/README.md). |
| 3. Periodic finite-range grids | **One-dimensional resolution**, all radii r≥2 (the [range-two Lean proof](https://www.trureturing.org/research/mertens-2005-range-two-stable-matching/) is earlier work); higher-dimensional logarithmic surface-error estimate and computable rate, not the full constant-factor conclusion. [Proof and audit](../Mertens-Conjecture3-Grid-Entropy-All-Radii-0314/README.md) · [PDF](../Mertens-Conjecture3-Grid-Entropy-All-Radii-0314/proof.pdf). |
| 4. Sparse random graph solvability | **Earlier He result; independent rediscovery.** Every fixed c>0 on G(n,c/n), including the giant-component regime, with independent uniform neighbor rankings and unmatched participants allowed: an exact limiting probability and independent Poisson nontrivial odd-cycle counts, disproving the proposed exponential. No growing-c statement or prescribed finite-n error rate. [Proof and three audits](../Mertens-Conjecture4-Full-Sparse-Poisson-Law-0310/README.md) · [PDF](../Mertens-Conjecture4-Full-Sparse-Poisson-Law-0310/proof.pdf). |
| 5. Dense graph universality | **Earlier He fixed-density result; quantitative extension.** For fixed p>0 and even n, He had already proved the density-independence assertion with the corrected Young–Studebaker constant. The packet establishes a stronger entire labeled odd-cycle total-variation comparison, for sufficiently large even n uniformly when np≥4(log n)^4; its companion gives TV≤exp(−√(np)/16) when √(np)≥128 log n. These are sufficient thresholds, not optimality or an entire sparse-to-dense transition. [Proof and audit](../Mertens-Conjecture5-Dense-Graph-Universality-0302/README.md) · [PDF](../Mertens-Conjecture5-Dense-Graph-Universality-0302/proof.pdf) · [Sharper logarithmic-square cutoff](../Mertens-Dense-Roommates-Log-Squared-Universality-0306/README.md). |

## Further results and unified structure

| Extension | Paper |
|---|---|
| Positive, explicit total-variation surrogate for the full complete-graph invariant odd-cycle obstruction | [Proof and audit](../Mertens-Odd-Cycle-Positive-Total-Variation-Surrogate-0307/README.md) · [PDF](../Mertens-Odd-Cycle-Positive-Total-Variation-Surrogate-0307/proof.pdf) |
| Exact unweighted limiting number of stable matchings and stable partitions in sparse G(n,c/n) | [Proof and audit](../Mertens-Sparse-Matching-Partition-Count-Law-0318/README.md) · [PDF](../Mertens-Sparse-Matching-Partition-Count-Law-0318/proof.pdf) |
| Inhomogeneous finite-type sparse stochastic block models: count and determinant law, empirical scores and unmatched fractions | [Proof and audit](../Mertens-Finite-Type-Sparse-Trace-Determinant-Law-0322/README.md) · [PDF](../Mertens-Finite-Type-Sparse-Trace-Determinant-Law-0322/proof.pdf) |
| Arbitrary bounded symmetric measurable sparse graphon kernels: regularized Fredholm determinant, solvability, uniqueness, and matching counts | [Proof and audit](../Mertens-Bounded-Sparse-Graphon-Determinant-Law-0326/README.md) · [PDF](../Mertens-Bounded-Sparse-Graphon-Determinant-Law-0326/proof.pdf) |

The unresolved original conjecture addressed here is the constant-factor periodic-grid law in dimensions at least two, as distinct from the now-established surface-order bound. The arbitrary bounded sparse graphon generalization is different from an unbounded or growing-kernel claim.

[Repository root](../../README.md) · [Main manuscript collection](../../papers/README.md)
