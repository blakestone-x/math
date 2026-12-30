# Independent spine and queue prescriptions are NP-complete on graphs of feedback vertex number two

**Theorem.** Generalized Queue Layout Extension is NP-complete even for seven fixed queues, all edge assignments prescribed, and connected simple graphs of feedback vertex number at most two (thus treewidth at most three). The spine prescription is a single total order of a subset of vertices.

The reduction synchronizes an unknown strand order across fixed-anchor blocks, then enforces each Betweenness triple with two nesting tests and comparison leaf anchors. It settles the classical complexity of the independent-prescription model proposed in Depian, Fink, Ganian and Nöllenburg, [The Peculiarities of Extending Queue Layouts](https://arxiv.org/abs/2506.05156), §7, and also gives para-NP-hardness for queues + feedback vertex number and queues + treewidth. This is not ordinary extension from a completely laid-out subgraph.

[Paper (PDF)](manuscript.pdf) · [LaTeX](manuscript.tex) · [Diagnostic](verify.py) · [Verification record](VERIFICATION.md)
