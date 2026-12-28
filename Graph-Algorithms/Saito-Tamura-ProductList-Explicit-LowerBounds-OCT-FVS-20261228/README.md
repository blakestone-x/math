# Explicit product-list lower bounds: Odd Cycle Transversal and Feedback Vertex Set

A quantitative unconditional answer to the representation-size direction in [Saito–Tamura IPEC2026, §7](https://arxiv.org/html/2611.15024v1). On an infinite family of connected planar simple subcubic graphs with treewidth at most 5 and optimum odd cycle transversal k=2t, N=(4r+4)t, every literal k-product list needs ≥r^t=(N/(2k)−1)^{k/2} representations. No f(k)N^C bound for explicit product lists. The prior source observation derives conditional non-FPT constructibility from simultaneous OCT W[1]-hardness; this is an unconditional structural lower bound for that exact format.

The FVS primary framework gets exponential lower bounds for both product and compact lists on connected subcubic graphs (≥3^{k/2}, N=4k) and connected planar subcubic graphs (≥(3/2)^{k/2}, N=3k). These do not rule out FPT list construction for FVS, nor claim optimal exponential base.

[OCT theorem](OCT.md) · [FVS companion](FVS.md) · [Independent cold audit and literature gate](Audit-Prior.md) · [Director audit](Audit-Director.md) · [Geometry audit](Audit-Geometry.md) · [Analysis audit](Audit-Analysis.md). Both branches received independent internal mathematical audits; other proof claim-first checks summarized in director audit. Classical circular prism, K4/K3,3, Guo/Misra compact lists, and prior simultaneous OCT conditional result credited. Priority provisional. No general decision complexity, implicit representation or enumeration-delay lower bound; no peer review.


[Actual Lean lower-bound theorem and independent replay](Lean-Actual-OCT-Lower/README.md) (scope and remaining prose stated there).
