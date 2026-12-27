# Sharp worst-case graph encoding contiguity, linearity and gap

**Status:** Two independent internal mathematical/source audits passed. Historical priority and external review remain provisional.

The [proof](paper.md) gives complete asymptotic worst-case orders for the two adjacency encoding parameters and their maximum separation from Crespelle–Le–Perrot–Phan ([2018 manuscript](https://arxiv.org/abs/1803.05414)). Maximum linearity is Theta(n/log n), and the maximal ratio is Theta(n log log n/log n). The earlier linear worst-case contiguity order is explicitly credited to the 2017 prior; the proof includes a matching leading contiguity constant under the stated conventions, not a first linear-order claim.

The shared adaptive random-permutation construction, rank-bin upper bound and q-ary code/test construction give the sharp orders. Both [audit A](audit-a.md) and [audit B](audit-b.md) confirm the exact graph open questions and parameter definitions. No leading constant asserted for linearity or ratio. The sparse edge-budget extension is separate and not included. No first-priority claim.
