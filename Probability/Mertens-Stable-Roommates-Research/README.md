# Random stable roommates: the Mertens research program

A reading guide to our AI-assisted work on Stephan Mertens's 2005 paper, *Random stable matchings* ([original paper](https://doi.org/10.1088/1742-5468/2005/10/P10008)). In recognition of the lasting importance of his questions and of the methods and earlier results of the researchers cited below.

The proofs have passed independent **internal mathematical audits**, not external peer review or formal verification unless explicitly stated. Novelty and conclusions remain open to external scrutiny.

**New partial progress on Conjecture 3:** [periodic pressure corrections for dilute grids and all exclusive odd cycles](../Mertens-Grid-Periodic-Pressure-Diluted-and-Exclusive-Cycles-0351/README.md). The full higher-dimensional undiluted case remains open.

## The five original conjectures

| Original question | Current status and proof |
|---|---|
| 1. Complete-graph solvability | Prior resolution by [Young and Studebaker](https://arxiv.org/abs/2610.07741v1), including corrected leading constant. Not claimed as our result. |
| 2. Size of invariant odd-cycle obstruction | **Complete disproof of the conjectured logarithmic factor**; sharp √(π/8)√n conditional mean, beta–Rayleigh limit, ranked Poisson–Dirichlet sizes, Gaussian count, microscopic Poisson counts. [Integrated paper](../Mertens-Stable-Roommates-Multiscale-Odd-Cycle-Law-0304/README.md) · [PDF](../Mertens-Stable-Roommates-Multiscale-Odd-Cycle-Law-0304/proof.pdf) · [Original aggregate theorem](../Mertens-Stable-Roommates-Conjecture2-Odd-Cycle-Distribution-0257/README.md). |
| 3. Periodic finite-range grids | **One-dimensional resolution**, all radii r≥2 (the [range-two Lean proof](https://www.trureturing.org/research/mertens-2005-range-two-stable-matching/) is earlier work); higher-dimensional logarithmic surface-error estimate and computable rate, not the full constant-factor conclusion. [Proof and audit](../Mertens-Conjecture3-Grid-Entropy-All-Radii-0314/README.md) · [PDF](../Mertens-Conjecture3-Grid-Entropy-All-Radii-0314/proof.pdf). |
| 4. Sparse random graph solvability | **Complete fixed-average-degree limit and a disproof of the proposed exponential dependence.** Explicit formula and independent Poisson odd-cycle counts for every fixed c>0, including the giant-component regime. [Proof and three audits](../Mertens-Conjecture4-Full-Sparse-Poisson-Law-0310/README.md) · [PDF](../Mertens-Conjecture4-Full-Sparse-Poisson-Law-0310/proof.pdf). |
| 5. Dense graph universality | **Density-independence assertion proved**, with the prior corrected complete-graph constant; entire labeled odd-cycle law agrees up to superpolynomial total-variation error. [Proof and audit](../Mertens-Conjecture5-Dense-Graph-Universality-0302/README.md) · [PDF](../Mertens-Conjecture5-Dense-Graph-Universality-0302/proof.pdf) · [Sharper logarithmic-square cutoff](../Mertens-Dense-Roommates-Log-Squared-Universality-0306/README.md). |

## Further results and unified structure

| Extension | Paper |
|---|---|
| Positive, explicit total-variation surrogate for the full complete-graph invariant odd-cycle obstruction | [Proof and audit](../Mertens-Odd-Cycle-Positive-Total-Variation-Surrogate-0307/README.md) · [PDF](../Mertens-Odd-Cycle-Positive-Total-Variation-Surrogate-0307/proof.pdf) |
| Exact unweighted limiting number of stable matchings and stable partitions in sparse G(n,c/n) | [Proof and audit](../Mertens-Sparse-Matching-Partition-Count-Law-0318/README.md) · [PDF](../Mertens-Sparse-Matching-Partition-Count-Law-0318/proof.pdf) |
| Inhomogeneous finite-type sparse stochastic block models: count and determinant law, empirical scores and unmatched fractions | [Proof and audit](../Mertens-Finite-Type-Sparse-Trace-Determinant-Law-0322/README.md) · [PDF](../Mertens-Finite-Type-Sparse-Trace-Determinant-Law-0322/proof.pdf) |
| Arbitrary bounded symmetric measurable sparse graphon kernels: regularized Fredholm determinant, solvability, uniqueness, and matching counts | [Proof and audit](../Mertens-Bounded-Sparse-Graphon-Determinant-Law-0326/README.md) · [PDF](../Mertens-Bounded-Sparse-Graphon-Determinant-Law-0326/proof.pdf) |

The unresolved question within Mertens's original program is the constant-factor periodic-grid law in dimensions at least two, as distinct from the now-established surface-order bound. The arbitrary bounded sparse graphon generalization is different from an unbounded or growing-kernel claim.

[Repository root](../../README.md) · [Main manuscript collection](../../papers/README.md)
