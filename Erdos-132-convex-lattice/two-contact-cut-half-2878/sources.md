# Proof dependency, scope and replay

Checked 2026-12-14. This is a computer-assisted mathematical restriction on a putative order-21 failure, not an external peer review, formal verification, priority claim, or resolution without the stated hypotheses.

The only direct theorem dependency is [2863, theorem and §§1–2](https://github.com/blakestone-x/math/blob/07a09927aad7a5bcc902eaeb1e730b0014990811/Erdos-132-convex-lattice/weighted-true-cut-half-2863/theorem.md), SHA-256 `46f98c6cb817485570d60bf24a147c3747fbd5b0cfe7f6c33957320a414e85d5`. It gives the bound seven including the equality contacts, the original rank and scale inputs, and the one-sided exposure and nesting rules. That text cites its geometric and counting inputs. Here the endpoint ties are accepted. The additional sign rules, six-distance tests, exact integer elimination and final analysis of circular chains are separate arguments. No assumption that the seven open sites form a full convex chain is made when a two-site block occurs.

## Reproducing the finite proof

From this directory, using Node 20+ with its standard library (no other files are read by the verifier):

```sh
sha256sum -c 2878.sha256
env -u NODE_OPTIONS -u NODE_PATH node verify.js > check.txt
cmp check.txt replay.txt
```

A row of output is indexed by the number of two-site blocks, and records word count, nonterminal recursive calls, completed profiles consistent under all tested five-rank keys, those left after the endpoint and active-pair filters, and Gram exclusions. The four remaining analytic classes are counted separately. The labels in the keys are decimal digits from 1 to 9, and the relative sign is an additional bit. “Congruent” in the column label means passing the local test, not realizability.

All rank arithmetic, indexing and class counters are exact small integers. Each coefficient of a determinant before conversion to BigInt is an integer of absolute value at most 162 by expansion. Elimination after conversion uses BigInt, with primitive row reductions over the rational span. The final two scalar tests clear positive denominators in the circular bounds. Successful termination requires either the exact analytic-class pattern or a positive-length contradiction for every generated profile. The terminal circle calculations are mathematical deductions, not searches around numerical angles.
