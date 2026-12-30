# Verification
**Scope:** The two dense bands are exactly $n\ge6,\ 3\le f\le\lfloor n/2\rfloor$ and $n\ge8,\ \lfloor n/2\rfloor+1\le f\le n$. The combined interval requires $n\ge12$. No smaller-order extension or claim about $f=0,1,2$ is included.

## Dependencies and priority
- [Romero, arXiv:2612.20479v1](https://arxiv.org/html/2612.20479v1), Sections 3–5: model, independent occurrence of unordered adjacent-edge-pair shocks, reliability polynomial and local optimality.
- [All-degree almost-regularity theorem](../Final-Cubic-Floor-Complete-Conjecture/README.md), canonical revision 7d513f5b: independently reviewed rare-failure necessity for uniform optimum, ensuring minimum degree at least the floor average degree.
- [Moderate-density nonexistence and spanning-tree capacity](../Near-Zero-Nonexistence-Floor-Three-Capacity/README.md): preceding high-failure exponent and moderate-density interval for $n\ge12$ and floor average degree from 3 to $n-4$. The exponent proof is reproduced in the manuscript; moderate-density theorem is used only to combine intervals.
- Current source, recent literature, and canonical overlap were screened. Priority external to the repository remains provisional.

## Independent internal reviews

Two nonauthor analytical reviews passed the exact dense-band theorem and the combined interval:
1. Prior-recovery independently reconstructed the high-failure exponent, concave packing cost, full center/leaf deletion capacities, and strict one- and two-unit exponent gaps. Confirmed the moderate-density interval closes the combined range.
2. Flagship independently checked the same analytical bounds, universal-tree and next-to-universal-tree exceptional cases, explicit survivor trees, and parameter boundary arithmetic. Confirmed no smaller-order or remaining classes are inferred.

Both receipts were frozen before publication preparation. These are internal analytical reviews, not external peer review or machine formalization.

## Reproducible finite diagnostic
Run `node checker.js`. Expected JSON: `{"checks":388,"graphs":19688}`. This independently minimizes the bounded integer packing costs by dynamic programming and constructs every admissible comparator in the stated bands through order 200, verifies the deletion set, retained spanning tree, and incremental cost. The checker was executed successfully in a JavaScript V8 environment. A separate finite verification of the preceding capacity argument checked 143 endpoint inequalities for orders 12–24; this is not part of the checker total.

These checks are finite diagnostics. The theorem is proved for all orders in its scope by exact algebra and the explicit constructions, without relying on exhaustive graph search.
