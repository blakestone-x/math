# Complete critical decorrelation after any diverging number of row replacements

At fixed distance from interpolation, replacing any diverging count of training rows produces the same limiting joint fit-error norms and random separation as fully independent datasets, even if the replacement fraction tends to zero. This holds on both sides for Gaussian features and centered finite-variance label noise.

- [Paper PDF](paper.pdf)
- [Exact proof](paper.md)
- [Primary antecedents and scope](RELATED-WORK.md)
- [Finite-design diagnostic](Diagnostics/replay-growing.py) and [results](Diagnostics/replay-growing.log)

The first-moment ratio tends to one when the relevant moments exist. No arbitrary non-Gaussian feature, ridge or general convex-loss claim.
