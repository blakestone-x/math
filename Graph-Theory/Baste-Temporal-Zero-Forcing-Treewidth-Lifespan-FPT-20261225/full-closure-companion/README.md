# Temporal zero forcing full snapshot closure: explicit ordered-event algorithm

Companion to the one-round Conjecture 7.1 result. For every snapshot run to full closure, a width-w footprint and T snapshots admit exact optimum computation in 2^{O(M log(M+1))} poly(input), M=(w+1)(T+1). The DP maintains total preorders of event tokens and amalgamates them at joins. Source reductions also imply separate ETH hardness axes for the original one-round model; no lower bound on the product and no unbounded finite round budget assertion.

- [Manuscript](manuscript.md), [PDF](paper.pdf), [original audited](audited.md)
- [Audit one](audit-one.md) and [audit two](audit-two.md), [regression checker](check.py)

Prior static FPT (Aazami, Bhyravarapu et al., Scheffler) explicitly credited, no first static result. Both separate mathematical audits passed, provisional novelty, no external review/Lean. V2 attribution-only and checker status SHA256 ff80b94f6efc2a378f6c82f9bf9ca02a9db9ae6fcecd5907e89281d0f48f72cd; original exact SHA256 08664822ee1e89c5fd28ccec23bdcf85d81739ed1fa87572fda21fc3c672b6f2.
