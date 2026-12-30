# Sharp metric dimension after arbitrary edge contractions in diameter two

For initial metric dimension (k\ge1) and (0\le t\le k+2^k-1) contractions in a connected graph of diameter at most two, the exact worst-case final dimension is
- (k-t+2^k-2^{k-t}) for (t<k);
- (k+2^k-t-1) for (t\ge k).

Requiring both diameters to equal two shortens the feasible range to (t\le k+2^k-3), preserves the first branch and lowers the second branch by one. The entire initial extremizing graph is the classical diameter-two specialization of Hernando–Mora–Pelayo–Seara–Wood (2010), explicitly credited. The new contribution is the matching universal contraction bound and sharp all-count profile, extending the exponential single-contraction phenomenon in [Benakli–Kingan–Martinez, Theorem 5.8](https://arxiv.org/html/2612.06504v1).

- [Standalone proof](manuscript.tex)
- [Verification and reproduction](VERIFICATION.md)
- [Author Python checker](author-checker.py)
- [Independent JavaScript checker](independent-checker.js)
- [Independent checker output](independent-checker-output.json)

Two independent internal analytic audits passed. Finite diagnostics are separate, overlapping checks; the theorem itself is proved without computation. Priority and external expert acceptance remain provisional.
