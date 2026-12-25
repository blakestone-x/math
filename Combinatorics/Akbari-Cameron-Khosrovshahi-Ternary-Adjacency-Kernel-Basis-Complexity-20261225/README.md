# Complexity of ternary adjacency-kernel bases: a sharp degree threshold

**Status:** Two separate internal mathematical audits passed; exact independent finite checker replay passed; priority provisional. No external peer review or Lean certification.

Akbari–Cameron–Khosrovshahi Question 1 asks about adjacency nullspaces with a {-1,0,1}-basis. Recognition is NP-complete on connected simple bipartite graphs of maximum degree three, even under any fixed girth lower bound, whereas all maximum-degree-two graphs have such a basis by explicit linear-time construction. The signed one-in-three SAT reduction has a ternary span of codimension zero or one only. Prior fiber-difference equivalence and forest results credited. This is a computational boundary, not a structural taxonomy or solution of the different row-space ACK conjecture.

- [Full proof](manuscript.md) · [PDF](paper.pdf)
- [First audit](audit-independent.md) · [Second reconstruction](audit-director.md)
- [Checker](checker.js), run `node checker.js`; 1,044 instances and 750,582 assignments.
- [Checksums](SHA256SUMS)
