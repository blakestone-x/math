# Exact universal maximum-degree threshold for clique-factor blow-up spectra

**Internally independently audited research; external peer review and priority not established.**

For each fixed clique size (r ≥ 3), let (D(r)) be the least maximum degree at which connected balanced (r)-partite graphs realize every additive submonoid of the nonnegative integers as a uniform clique-factor blow-up spectrum. The exact answer is
- (D(3k)=5k-1) for (k ≥ 1);
- (D(4)=6);
- (D(3k+1)=5k+2) for (k ≥ 2);
- (D(3k+2)=5k+3) for (k ≥ 1).

This closes the one-degree gap in the earlier [sharp-degree manuscript](https://github.com/blakestone-x/math/tree/1ead670973cdf4a949d0901cd5889461877dd15d/Combinatorics/Kelvin-Optimal-Degree-Four-Clique-Factor-Spectra-20261229). At the lower cap (5k+1) when (r=3k+1), every positive fractional support contains a two-fold integer factor, every normalized extreme point is half-integral, and an odd blow-up factor forces an ordinary factor. Exactly three spectra occur: the zero monoid, all nonnegative integers, and the even nonnegative integers. An explicit parity-even family makes the two-fold bound sharp. A rational-LP/maximal-support plus 2-SAT algorithm determines which spectrum occurs in polynomial time for fixed (r). For each fixed (r ≥ 3), ordinary clique-factor decision is polynomial below (D(r)), NP-complete at or above it, even on connected balanced multipartite inputs.

## Files
- [Manuscript PDF](manuscript.pdf) and [standalone LaTeX](manuscript.tex).
- [Verification record](VERIFICATION.md).
- [Parity example checker](parity-example-checker.js), [independent checker](parity-example-independent-checker.js), and [connected splitter checker](connected-splitter-checker.js). Run each with Node.js; these finite checks corroborate the proofs, not replace them.

## Prior work and scope
Magyar–Martin [arXiv:1605.06647](https://arxiv.org/abs/1605.06647) posed the original consecutive-blow-up descent conjecture, already refuted in the [TrueTuring formalization](https://www.trureturing.org/research/magyar-martin-consecutive-blow-up-triangle-factors/). Earlier [all-spectrum realization](https://github.com/blakestone-x/math/tree/1ead670973cdf4a949d0901cd5889461877dd15d/Combinatorics/Magyar-Martin-Embedding-Clique-Factor-Blowup-Spectra-All-Clique-Sizes-20261226) and [sharp-degree bounds](https://github.com/blakestone-x/math/tree/1ead670973cdf4a949d0901cd5889461877dd15d/Combinatorics/Kelvin-Optimal-Degree-Four-Clique-Factor-Spectra-20261229) are credited. The NP-hardness reduction starts from Ćustić, Klinz and Woeginger, *Discrete Optimization* 18 (2015), Proposition 5.1, [arXiv:1409.0845](https://arxiv.org/abs/1409.0845), not from a nonpartite hardness result. No nonpartite spectrum classification, integer decomposition theorem, machine-formalized claim or first-priority assertion is made.
