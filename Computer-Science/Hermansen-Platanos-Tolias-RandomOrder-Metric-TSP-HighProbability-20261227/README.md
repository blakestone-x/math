# Optimal logarithmic high-probability random-order online metric TSP

**Status:** Two independent internal mathematical/source audits passed. Not peer reviewed, formally verified or historically priority settled.

The [theorem](paper.md) answers the remaining logarithmic high-probability question in Section 6 of Hermansen–Platanos–Tolias ([current v2, 8 December 2026](https://arxiv.org/abs/2607.17289v2)). For arbitrary metric spaces and fixed adversarial multisets arriving in uniformly random order, an online irrevocable placement algorithm has cost O_gamma(log(n+1)) times the offline optimum with probability at least 1−n^(-gamma), for every fixed positive gamma.

The proof builds on the source's bucket schedule, transfers, and metric projections, and uses a parity-separated reverse filtration and a joint overflow-witness bound from Chatterjee's classical permutation concentration. The source already proved the correct logarithmic expected order; the new scoped result concerns the missing high-probability guarantee. [Audit A](audit-a.md), [Audit B](audit-b.md) include independent mathematical reconstruction and schedule/transfer checks. No prophet, stochastic-only, physical experiment, or first-priority claim. Current direct v2 and indexed literature checks found no exact earlier competing result; search coverage remains incomplete.
