# Verification

## Exact source and prior
D. V. Le, T. Römer and N. T. Vien, On monoids up to symmetry, arXiv:2606.17695v1, Section 6, Problem 6.1; J. Pure Appl. Algebra 230 (2026), 108243. Its broad problem asks to study Hilbert series along symmetric monoid chains. The theorem here is a defined multi-orbit subclass, not a claimed solution of all such chains.

Existing December 25 research repository manuscripts on all single-orbit series, arbitrary multiplicities of two weights, and finite-orbit normalizations are explicitly credited. The existing general single-orbit theorem states that multiple inequivalent orbits remain outside its scope. Targeted older and rolling 90-day searches returned related equivariant ideal and shift-invariant algebra literature, not the precise dominated multi-orbit theorem. Absolute priority is not asserted.

## Independent analytical reviews
Two independent reviewers reconstructed and passed the proof. The scope includes:
- exact uniform-orbit membership, replacement of blocks by uniform generators, finite residual pattern realizability and the converse via divisibility and cone defect;
- coordinate classification by residue and degree threshold, exact bounded high counts, injective residual assignments and disjoint capped-count categories;
- rational fixed-count word formula, inclusion–exclusion, finite negative-binomial expansion in the relevant coefficient range, arithmetic progression subsequences, and early width/degree corrections;
- genuinely nonnormal nonredundant example (1,1) together with (1,2,2).

## Supplementary exact diagnostic
Run `node checker.js`. It uses sorted-orbit reachability under the original generators and compares with the finite residual plus uniform-base membership criterion, for four generator systems, nine width instances through width 5, every sorted vector of degree at most 12.

Actual author execution in a JavaScript runtime returned:
```
{"instances":9,"checks":1457}
```
No discrepancy. This validates the finite residue reduction on small inputs, not the rationality theorem in unrestricted widths. The rationality proof is analytical.

No external journal referee or formal verification claim is made.

