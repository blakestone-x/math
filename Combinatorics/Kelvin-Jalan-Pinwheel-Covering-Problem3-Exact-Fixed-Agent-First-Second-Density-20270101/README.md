# Jalan Problem 3: exact fixed-agent pinwheel covering density

For every positive number k of agents, we prove that the densest unschedulable roster is uniquely (up to permutation) the ruler (2,3,5,...,2^(k−1)+1). Its density is S_k = sum_{j=0}^{k−1}1/(2^j+1). This answers Problem 3 in [Jalan, arXiv:2612.45509v1](https://arxiv.org/html/2612.45509v1).

Among all other unschedulable k-agent rosters the unique largest density is S_k − 1/[(2^(k−1)+1)(2^(k−1)+2)], attained by increasing only the last period of the ruler by one. For rosters with density strictly above S_k − (1/4)·2^(−k), unschedulability is equivalent to dominating the ruler coordinatewise after sorting.

The proof uses standard dyadic compression and two substantial prior Lean-verified density results: AFTD's [distinct-period threshold](https://rainwangphy.github.io/aftd-platform/d/pinwheel_cover_threshold_distinct_periods/) and its [unrestricted minimum-period-three guarantee](https://rainwangphy.github.io/aftd-platform/d/pinwheel_no_two_cover_at_six_type_density/). He, WRS-P003452-v1, independently treats distinct periods and a weaker unrestricted minimum-period-three threshold. All are credited. This is a new exact transfer to fixed *agent count*, rather than a reproduction of those proofs.

The previous repository work about the source's Problem 2 (exact tripling and superexponential critical horizons) is expressly distinguished. No new lifetime growth, finite-window threshold at non-dyadic lengths, or pinwheel packing assertion. No external peer review or absolute-priority claim.

Read paper.pdf; reproduce the arithmetic diagnostic with python3 checker.py.
