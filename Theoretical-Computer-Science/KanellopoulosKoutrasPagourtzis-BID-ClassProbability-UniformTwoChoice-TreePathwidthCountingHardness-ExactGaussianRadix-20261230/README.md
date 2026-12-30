# Exact class probabilities on bounded-width BID instances

The paper resolves the ordinary exact-computation width question of Kanellopoulos–Koutras–Pagourtzis, arXiv:2609.21245v2, under standard parameterized complexity assumptions: even uniform two-choice blocks are #XLP-hard by incidence pathwidth and #XALP-hard by incidence treewidth under parameterized logspace metric reductions.

The mechanism turns all-or-nothing flows into class probabilities through exact Gaussian-integer factorization, positive-radix encoding and compact unweighted path-count gadgets. A single exact oracle call suffices. The compatibility-constrained variant has no FPRAS unless RP=NP even for planar augmented incidence graphs of maximum degree seven with uniform supports of size at most three and every target multiplicity one.

The source's ordinary FPRAS remains valid, because the exact reduction does not preserve relative approximation.

- [Paper (PDF)](manuscript.pdf)
- [TeX source](manuscript.tex)
- [Verification](VERIFICATION.md)
- [Finite diagnostic](verify.py) and [log](verification.log)

The exact treewidth obstruction also persists for planar ordinary incidence graphs (decision consequence of XALP-complete planar all-or-nothing flows).

[Lean 4: exact capacity-two conservation, flow–BID bijection, Gaussian coefficient and radix recovery, binary path counts](Lean/ClassProb/README.md).
