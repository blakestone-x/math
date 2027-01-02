# Exact pointed alternating square roots over F₂

This research note gives an exact algebraic classification of the **binary relaxation** of the leave problem associated with Erdős #85. If D is symmetric with zero diagonal, annihilates the all-ones vector c in even dimension, then a symmetric zero-diagonal F₂ square root exists if and only if both D and its induced operator on c-perp/span(c) satisfy halved elementary-divisor pairing. Equivalently, the zero-primary pairing must preserve one marked height of c. The note also classifies all relaxed roots up to the pointed symplectic centralizer by their rational elementary-divisor list and c-height.

For a regular four-cycle-free host at even order, this is a necessary condition on the leave for either degree parity. It is NOT an integer adjacency realization criterion, does not eliminate all leaves at any unbounded sequence of orders, and does not resolve Erdős #85.

An explicit connected cubic graph on 16 vertices passes the entire unpointed halved Jordan test and has 398² spanning trees, and even admits a symmetric integer zero-one looped root P of the entire leave Gram matrix (hence passes its rational congruence and Hasse invariants), yet fails the pointed quotient test. The four loops of P are essential; no trace-zero root claim. It is an excluded candidate leave, not an exclusion of order 16. The accompanying standard-library checker verifies the exact finite example.

## Prior scope

The classical doubled-module form (Gow–Laffey; Waterhouse; Goldstein–Guralnick) and ordinary characteristic-two square-root Jordan pairing (Berthomieu–Faugère–Perret) are credited as inputs. Walters and collaborators' exact immutable [GATE.md](https://github.com/rjwalters/lean-genius/blob/f59a077decfe5571222dfe14b62877a55dfe6a1b/research/problems/erdos-85-wip-01/mod2-root-gate/GATE.md) explicitly leaves the nonsemisimple modular form classification unresolved; its semisimple sufficiency and companion modular-only survivor family are prior, as are the cyclic nilpotent nullity-two obstruction, odd-representative family, connected cyclic count obstruction and determinant criteria. No reproduction is claimed as new. The precise contribution is the pointed exact nonsemisimple criterion, quotient equivalence, root-orbit parametrization, and strict fixture.

External review and priority are provisional. No Lean formalization is claimed.


The reproducible fixture checker is `check.py`; `check_small.py` independently compares all square images with the criterion for every alternating even-row-parity binary matrix at orders 2, 4 and 6. All finite checks pass. See the [companion odd-tree 2-adic coefficient filter](Odd-Tree-2Adic-Laplacian-Coefficient-Obstruction/README.md), which has separate limitations.
