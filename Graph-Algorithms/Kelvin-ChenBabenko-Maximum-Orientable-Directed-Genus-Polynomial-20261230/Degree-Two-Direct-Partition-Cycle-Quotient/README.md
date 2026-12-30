# Direct degree-two partition formula for maximum orientable directed genus

**Status:** exact analytic proof independently audited; external review and priority provisional.

[Three-page proof](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](AUDIT.md)

For any balanced directed multigraph and vertex partition, the exact minimum number of head switches needed to make every arc internal to a block is m−z, where m is the crossing arc count and z is the maximum number of directed simple cycles in a decomposition of the crossing quotient.

Combining this with [Babenko's head-switch min–max](https://arxiv.org/abs/2612.46880v1) and [Chen's directed-genus theorem and Problem 2](https://arxiv.org/abs/2612.27829v1) gives a direct partition expression in the original graph for indegree/outdegree two, retaining orientation via z. All-odd blocks suffice. No arbitrary-degree genus equality or polynomial-time partition optimization claim. The parent arbitrary-degree algorithm is a distinct result.

Build with pdflatex twice.
