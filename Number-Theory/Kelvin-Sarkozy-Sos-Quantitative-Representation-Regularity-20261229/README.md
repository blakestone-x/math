# Quantitative refinements of Sárközy–Sós representation regularity

**Status:** complete scoped quantitative theorems, independently internally audited. The existence problem was already solved by Kuang–Wang; this work refines their construction.

[Standalone manuscript (PDF)](manuscript.pdf) · [LaTeX proof](manuscript.tex) · [Verification and dated literature comparison](VERIFICATION.md)

For ordered additive representation count r₁(A,n), Kuang–Wang [arXiv:2607.16613v1](https://arxiv.org/abs/2607.16613) prove exact error one relative to an increasing unbounded f of order log log n outside O(x^(15/16)(log log x)^2) exceptions. Using mixed radices and low-period Walsh masks, this paper improves the exceptional-count upper bound to x^(3/4) exp(O(√(log x log log x))) for exact error one and f=Θ(log log n). A matching 3/4 power lower bound holds for this explicit construction, and for the broader strategy of excluding all noncomplementary-mask sums (not for all actual exceptional sets).

A separate random-mask construction allows prescribed polynomially bounded activation schedules, including targets f almost quadratic in log n, with relative error o(√f) outside arbitrarily strong inverse-logarithmic exceptional-density bounds. Exact error one is also possible for the faster target Θ(log n/log log n) at each prescribed inverse-log decay, or Θ(log n/(log log n)^2) simultaneously for every fixed inverse-log exponent. These are quantitative improvements of a known solved existence theorem, not a universal optimality or priority claim. Compile twice with standard pdflatex and AMS/microtype.
