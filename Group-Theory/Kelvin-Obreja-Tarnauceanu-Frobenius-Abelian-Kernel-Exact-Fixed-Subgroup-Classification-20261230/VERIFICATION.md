# Verification

Two independent mathematical reviewers passed the entire abelian-kernel classification. They separately verified the coprime cocycle reduction to a prime complement, the rank-two necessary condition through order-p images, primary scalar lifting using the p-group reduction kernel, the determinant and characteristic obstructions, and the exact constructions for every subgroup under the split and irreducible actions.

The first reviewer additionally independently enumerated fixed-point subgroups in small semidirect products. The second reviewer reconstructed the analytic proof independently and did not rely on its computational diagnostics.

## Exact diagnostic

The supplied checker.js, written independently of the analytical proof author, enumerates all invertible matrices A over the prime field and all quotient parameters t satisfying AD=D^t A. Every lift of b is wb^t for a kernel vector w; the program computes the fixed elements of each of these automorphisms directly. It also generates all subspaces of the two-dimensional kernel and all kernel conjugates of E⋊C for invariant subspaces E. The sets are compared exactly.

Actual V8 results, with source and output supplied:

| p | r | Automorphisms | Subgroups | Realized | Missing |
|---:|---:|---:|---:|---:|---:|
| 2 | 3 | 24 | 10 | 9 | 1 |
| 5 | 3 | 1,200 | 34 | 34 | 0 |
| 7 | 3 | 3,528 | 74 | 74 | 0 |
| 11 | 5 | 24,200 | 158 | 158 | 0 |
| 11 | 3 | 29,040 | 136 | 136 | 0 |

The p=2 fixture is the negative boundary case: the trivial subgroup is the only one not realized. No extraneous fixed subgroup appeared in any fixture. The other two split fixtures and two irreducible fixtures realize all their subgroups. There is no numerical tolerance. These finite calculations support, but do not establish, the general theorem.

Run:

    node checker.js

The JSON should match output.json. The manuscript is compiled using pdflatex twice.

## Attribution and limitations

The latest direct sources are [Obreja–Tărnăuceanu arXiv:2611.07224v1](https://arxiv.org/html/2611.07224v1) and their subsequent [arXiv:2612.10229v1](https://arxiv.org/html/2612.10229v1), whose Theorem 1.1 excludes nonabelian ZM-groups. This overlaps the cyclic-kernel negative case, not the new rank-two positive family nor the arbitrary-abelian-kernel classification. The older general problem is Deaconescu–Walls, Problem 8.4 in Automotives (2011), as cited by the source. The full older chapter was not directly accessible. Rolling 90-day and older exact-title and semantic searches, including current proof registries, did not locate the same precise Frobenius abelian-kernel classification. Priority remains provisional and non-exhaustive.

The manuscript is restricted to Frobenius groups with both kernel and complement nontrivial and kernel abelian. No claim resolving arbitrary nonabelian kernels or the full finite-group classification is made. The proof and review are internal, not Lean-certified or externally peer reviewed.
