# Symmetric convex slices in Grothendieck multiplication

Two exact structural results toward Jike Liu's [Question 7.2](https://arxiv.org/html/2612.49094v1#S7.SS2):

1. For every output partition of at most three rows and arbitrary input sizes, each fixed-sum K-theoretic Littlewood–Richardson coefficient is a sum of at most two reflection-invariant, L-log-concave integer slices. The construction uses parity-interleaved intervals of set-valued tableau patterns.
2. For arbitrary output height at most n, the maximal possible K-excess n(n−1)/2 reduces by explicit staircase shifts to an ordinary Littlewood–Richardson coefficient. This transfers Speyer's symmetric convex slices to that excess in all heights.

Both statements are analytic, rather than finite search claims. Neither asserts the unrestricted Grothendieck-order conjecture. Four-row and higher intermediate excess remain outside scope.

- `paper.tex`: standalone proof manuscript.
- `VERIFICATION.md`: exact verification and prior-art record.
- `buch.py`: direct reverse-row Buch tableau enumerator.
- `verify_rank3.py`: all explicit interval counts versus direct enumeration and reflection.
- `verify_maximal.py`: all-height maximal-excess checks versus ordinary LR.
- `verify_reflection.py`: exact symbolic verification of the 18 affine differences (optional SymPy).

[Standalone proof PDF](paper.pdf) · [Verification record](VERIFICATION.md). Both scopes passed independent internal mathematics audits; external review is pending.
