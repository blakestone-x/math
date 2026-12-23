# Uniform recurrence forces uniformly subexponential volume growth

Blake Stone, December 23, 2026.

[Paper (PDF)](paper.pdf) · [LaTeX source](paper.tex)

This answers Windisch's Remark 5.4 (2010) in the negative: a uniformly recurrent graph of bounded maximum degree cannot violate the paper's subexponential volume-growth assumption. Indeed it satisfies uniform subexponential volume growth at **all sufficiently large radii**, not only infinitely many radii.

The stronger quantitative theorem bounds every sphere of radius R by D^(k-1)(1+D e_k)^R, where D is the maximum degree and e_k is the supremum of k-step return-tail probabilities over roots. It also applies uniformly over graph families with a common degree bound. The proof uses a breadth-first tree, maximizing an exponentially penalized descendant count, and a finite unit flow with geometrically summable energy to contradict the return-tail bound. Consequently the volume hypothesis in Windisch's Theorem 1.2 is redundant.

Two independent internal exact cold mathematical audits passed the exact source; not human peer-reviewed or formally Lean-verified. See [prior-work assessment](PRIOR-ART.md), [audit 1](AUDIT-1.md), [audit 2](AUDIT-2.md). Run sha256sum -c SHA256SUMS. The supplied four-page PDF was compiled with pdflatex and visually checked.