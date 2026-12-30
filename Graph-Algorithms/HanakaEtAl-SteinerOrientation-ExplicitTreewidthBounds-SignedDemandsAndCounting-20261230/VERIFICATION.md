# Verification evidence

Two independent mathematical readers reconstructed both algorithms, including the edge partition, introduce/forget, physical-edge, demand and join transitions, exactness of inside/outside relations by bottom-up/top-down induction, and the unique accepted derivation per orientation. The positive-demand certificate was checked separately: local in/out degree bounds yield a directed source-target path plus irrelevant cycles, shared orientation consistency is checked at each edge, and orientation costs are charged once. The local certificate method does not count orientations.

## Reproducible exact tests
Run `python verify.py`. It compares the full two-sided count/optimization DP on 220 small mixed-graph instances (57 feasible) with signed demands and costs, bags sharing a proper separator and all six transition types, against 1,825 brute-force orientations. It independently compares 3,812 positive-demand path-degree existence certificates with directed reachability. See the exact log. These are small diagnostics, not a proof of the general algorithms.

## Primary sources and scope
- Hanaka et al., ISAAC2025.38, Theorem 19 and §8 lines 299–305 (actual proceedings HTML). Source explicit FPT parameter-dependence question, Courcelle result credited.
- Blažej–Jana–Ramanujan–Strulo, Algorithmica 87 (2025) 1669–1709, DOI10.1007/s00453-025-01336-6, arXiv:2408.13819v2 §3.4 Definition 3.12 and Remark 3.14 (HTML lines 400–411): past/future reachability arrangements explicitly acknowledged as algorithmic antecedents.
- Bodlaender et al. DOI10.1137/130947374: width 5k+4 or rejection of width k in single-exponential time.
- Direct own-repository and live WRS index queries for source 2507.21445, ISAAC2025.38 and Steiner Orientation returned zero relevant matches; focused historical/current search found the original source's Courcelle bound and adjacent directed reachability DPs, no matching explicit Steiner Orientation theorem in this scope. Generic tree-decomposition and flow-certificate methods are standard and credited. No claim of optimal parameter dependence.
