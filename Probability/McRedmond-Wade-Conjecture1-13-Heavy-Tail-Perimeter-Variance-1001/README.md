# McRedmond–Wade Conjecture 1.13: counterexample and exact polynomial variance

For iid, centered transverse increments Y whose absolute tail is regularly varying with index −α, 2<α<3, the perimeter L_n of the space-time random-walk hull satisfies Var(L_n) ~ C_α n³ P(|Y|>n). The positive finite constant is the explicit integral of a single-jump quadrilateral perimeter excess, given in Theorem 1. No symmetry or tail-balance assumption is needed. A symmetric Pareto vertical increment gives Var(L_n) ~ C_α n^(3−α), so the logarithmic variance conjectured in McRedmond–Wade (EJP 2018, Conjecture 1.13) is false under their actual finite-second-moment assumptions.

The proof distinguishes zero, one, and multiple increments above εn. Classical one-boundary permutation-cycle identities control the no-large-jump event; a geometric approximation identifies the leading contribution of a single jump. It does not assume independence of upper and lower boundaries. The exact equivalent does not cover α=3 or the finite-third-moment logarithmic variance conjecture. The paper has passed two independent internal mathematical reviews; not external peer review or formal proof verification.

- [Paper PDF](paper.pdf), [LaTeX](paper.tex)
- [Prior art](PRIOR-ART.md), [Mathematical audit](AUDIT-1.md), [Complementary audit](AUDIT-2.md), [SHA256 checksums](SHA256SUMS)

Reproduction: compile paper.tex twice with pdflatex from a normal TeX installation; check artifact integrity with sha256sum -c SHA256SUMS.
