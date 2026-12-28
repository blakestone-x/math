# Complexity of ternary adjacency-kernel bases: a sharp degree threshold

**Status:** Two separate internal mathematical audits passed; exact independent finite checker replay passed; priority provisional. No external peer review or Lean certification.

Akbari–Cameron–Khosrovshahi Question 1 asks about adjacency nullspaces with a {-1,0,1}-basis. Recognition is NP-complete on connected simple bipartite graphs of maximum degree three, even under any fixed girth lower bound, whereas all maximum-degree-two graphs have such a basis by explicit linear-time construction. The signed one-in-three SAT reduction has a ternary span of codimension zero or one only. TruReturing’s earlier Lean-checked [Exact Cover reduction](https://the-omega-institute.github.io/trureturing-mdbook/Blueprint/D5/S3/Combinatorics/Graph/TernaryKernel/ExactCover.html), Theorems 1.1–1.3 (5 December 2026), already establishes NP-hardness on connected bipartite graphs with ternary-span codimension zero or one. The distinct strengthening is connected bipartite maximum degree three and arbitrary prescribed fixed girth, with the sharp easy/hard degree boundary. Prior fiber criterion and forest results also credited. This is a computational boundary, not a structural taxonomy or solution of the different row-space ACK conjecture.

- [Full proof](manuscript.md) · [Original PDF (see priority correction above)](paper.pdf)
- [First audit](audit-independent.md) · [Second reconstruction](audit-director.md)
- [Checker](checker.js), run `node checker.js`; 1,044 instances and 750,582 assignments.
- [Checksums](SHA256SUMS)
