# Exact truncation rays and a sharp two-versus-three middle-layer threshold

For a directed multiflow topology, the truncation number J is exactly the maximum of one and the largest primitive integer extreme-ray edge height among shortest-path selection cones. The reverse inequality comes from an explicit positive integral weighting exposing any given ray. Applying Wang–Wein's prior shortest-path-preserver lower bound and sparsifying active demand constraints gives exponential J even on simple three-layer DAGs with three middle vertices and linear numbers of arcs and demands. Conversely, every such supply graph with at most two middle vertices, even parallel arcs and arbitrary demand endpoints, has J=1 by binary length decomposition. This strengthens the answer to [Debgupta–Skutella–Warode Appendix F](https://arxiv.org/abs/2611.12330).

[Paper (PDF)](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](VERIFICATION.md) · [Checker](check.py). Onaga–Kakusho, classical length cones, Wang–Wein Theorems1.5/1.7 and §5 comparison reduction, and source's distinct-terminal parallel-channel Lemma9 credited. No efficient ray enumeration or fixed-commodity exponential claim. AI-assisted independent research; internal hard audits, priority and external review provisional.


[Actual Lean two-channel signed-threshold core](lean/README.md): 32 declarations, independent module/importer64 standard-or-fewer reports. Integral arrays and binary negative-score witness formalized; general graph reductions and duality remain prose.
