# Gaussian fluctuations of rainbow perfect-matching counts on a common support

**Status:** complete analytic proof, passed two independent internal nonauthor audits. Not externally refereed, not presented as an independently certified priority claim.

Let the rows be independent uniform perfect matchings on the **same** labelled 2n vertices. If Z counts row-labelled full rainbow matchings and W=Z/EZ, then
- Var(W)=1/(4n²)+O(n⁻³);
- n(W−1) converges in law to a centered Gaussian of variance 1/4;
- W−1 is approximated in L² to o(n⁻¹) by the normalized sum of pairwise row overlaps minus their means.

The method combines the exact second moment from Aryeh Lev Zabokritskiy (Yohananov), [arXiv:2612.43370v1](https://arxiv.org/abs/2612.43370), Section 2.3, Proposition 2.3 / Eq. (1), with a quantitative rook-polynomial expansion and covariance-kernel martingale CLT. The original source supplies the mean and relative L² concentration; these are not claimed as new. No claim for varying supports, N>2n, thinning, replacements, or the deterministic Aharoni–Berger conjecture.

## Files and reproducibility
- manuscript.tex / manuscript.pdf: standalone full proof.
- checker.js: exact BigInt second moments and variance decomposition at n=2,…,100; 99 cases. Run `node checker.js`.
- audit-1.md and audit-independent-referee-checker.js: independent analytic reconstruction and direct exact enumeration (116,016 row-labelled partitions, 15,712 compatible, 18 agreement counts, 11,641 covariance identities). Run `node audit-independent-referee-checker.js`.
- audit-2.md: second independent analytic audit, no numerical tests claimed.

The same author checker was independently rerun on the same 99 inputs; this is a reproduction, not additional candidate cases. Exact finite checks establish supporting identities, not the distributional limit. All asymptotics follow from the analytic proof.

Prior checks include source ID, author and alternate model terms, rolling 90-day and older primary searches, and accessible research registries. No exact counterpart was found in the retrieved literature. This is not a certification of priority.
