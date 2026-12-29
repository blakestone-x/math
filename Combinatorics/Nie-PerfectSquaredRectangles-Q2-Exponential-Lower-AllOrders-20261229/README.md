# An exponential lower bound for perfect-current rooted planar maps at every sufficiently large order

[Standalone paper (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Exact Python certificate](check.py)

**Status:** Complete mathematical proof of the exponential lower subquestion in [Nie, arXiv:2612.40591v1 §5 Question 2](https://arxiv.org/abs/2612.40591). Two independent cold audits, separate exact linear-algebra reconstruction and director replay. Historical priority and external review remain provisional.

Let p̃_n count rooted 3-connected planar maps on n+1 edges with all oriented harmonic gradients distinct under the source boundary conditions. There is C>0 such that p̃_n≥C·2^(n/66) for every sufficiently large n, in particular ≥(2^(1/132))^n. The construction uses two response-identical, boundary-labelled chiral triangular patches, sparse mirrored fan insertions, separated scalar current magnitudes, and three exact base patches covering all edge-count residues.

The included Python checker (standard library exact fractions) verifies all finite harmonic coefficient and separation certificates plus connectivity; the proof handles arbitrary orders. An independent Bareiss/Cramer reconstruction and full-network exact checks agreed. Director ran the included checker successfully. Classic electrical rectangle correspondence and He’s complementary repeated-gradient construction WRS-P012874-v1 are credited. No Q1 claim, exact asymptotic growth constant, noncrossing claim or exponential count of distinct simple squared rectangles.

Developed with substantial AI assistance.

PDF SHA-256: da372f4eba342aec3232301140777c7621942b130dff1eace2674e052bae6fb1.
Checker SHA-256: 055689e30c640c92c1fe0bd8a35f75711d816ad28da974b8de6dac7fdea28680.


**Subsequent result:** [Combined Q1 and Q2 exponential lower bound, including simple perfect squared rectangles](../Nie-PerfectSquaredRectangles-Q1Q2-ChiralFan-ExponentialLower-20261229/README.md). This earlier Q2 manuscript remains preserved.
