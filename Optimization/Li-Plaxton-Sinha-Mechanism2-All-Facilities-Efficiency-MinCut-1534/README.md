# Arbitrary-number obnoxious facility location: exact efficiency and a polynomial mechanism

This manuscript answers the all-facility efficiency conjecture in Li, Plaxton and Sinha, *The obnoxious facility location game with dichotomous preferences*, Theoretical Computer Science 961 (2023), article 113930 ([DOI](https://doi.org/10.1016/j.tcs.2023.113930), [author full text](https://www.cs.utexas.edu/~plaxton/pubs/2023/tcs.pdf), [arXiv](https://arxiv.org/abs/2109.05396)), Section 6, printed page 32.

**Result.** A common uniform threshold rounds all facility coordinates simultaneously to the two path endpoints without decreasing any agent's expected nearest-disliked-facility utility. Thus endpoint welfare maximization is exact for every number of facilities, not only the source's previously proved cases of at most three. A single directed minimum-cut computation produces precisely the lexicographically least maximizing endpoint assignment, including every tie. For rational coordinates the original exponential-enumeration mechanism therefore has a polynomial bit-time implementation.

The original paper's weak group strategyproofness theorem and classical maximum-weight closure/min-cut method are credited. No stronger strategic property, alternative geometry or preference model, or separate egalitarian approximation conjecture is claimed.

- `paper.pdf`: standalone proof.
- `paper.tex`: exact reviewed source.
- `AUDIT-MATH.md`, `AUDIT-INDEPENDENT.md`: two independently reconstructed internal cold mathematical audits on the exact source. These are not human peer review or Lean formalization.
- `PRIOR-ART.md`: provisional source and novelty checks, not proof of priority.
- `check.js`: supplemental exact integer replay, independent of the analytical proof.
- `REPLAY.txt`: expected replay and build verification.
- `SHA256SUMS`: payload integrity manifest.
