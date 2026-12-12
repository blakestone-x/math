# Descent counts at a fixed cut

12 December 2026 · AI-assisted proof proposal for independent review

[Three-page proof](cut.pdf) · [Editable LaTeX](cut.tex) · [Exact checker](check-cut.py) · [Recorded checks](cut-checks.txt)

For Shankar's descent polynomial in the 321-avoiding three-row lattice-word class, fix the cut parameter (b) from Theorem 8.1. If (T_{b,j}) counts words at that cut with (j) adjacent strict descents and

\[
D_b=k+\min(b,k-b)-1,
\]

then the proposed theorem states that (T_{b,j}/\binom{D_b}{j}) is log-concave. Thus every fixed-cut fiber is ultra-log-concave. The proof identifies the fiber with bases of a lattice-path matroid and applies the Lorentzian basis-polynomial theorem to the matroid and its dual.

The standard-library checker independently enumerates the words and reproduces all 210 fixed-cut polynomials through (k=20).

This is a partial result toward Shankar's Conjecture 9.3, not a solution. The conjecture asks for log-concavity after summing over all cuts. A natural adjacent-fiber inequality that would imply closure already fails at (k=8), as recorded in the paper.

Primary sources are Umesh Shankar, [Avoiding patterns with three distinct letters in canon permutations](https://arxiv.org/abs/2608.30002), and Brändén and Huh, [Lorentzian polynomials](https://arxiv.org/abs/1902.03719).
