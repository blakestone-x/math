# Matching cuts at every linear minimum degree

Chen, Hsieh, Le, Le and Peng's 2021 paper [Matching Cut in Graphs with Large Minimum Degree](https://doi.org/10.1007/s00453-020-00782-8) left open the polynomial-time complexity at the minimum-degree threshold \(n/4-c'\). This manuscript answers positively for **every fixed linear minimum-degree fraction**, and gives a stronger exact algorithm on all graphs.

For integer per-vertex crossing allowances \(b_v\), the deterministic running time is

\[
\mathcal O^*\!\left(2^{\sum_v \min(1,(2b_v+1)/(\deg(v)+1))}\right).
\]

For uniform allowance \(d\) the exponent is at most \((2d+1)n/(\delta+1)\), with \(\delta\) the minimum degree. Decision, construction, exact counting and optimization all follow from the same unique majority decoding. The inverse-degree exponential scale for Matching Cut is optimal in order under ETH by the original paper's private-clique construction. A separate weighted theorem permits arbitrary binary-encoded rational incident-edge weights and rational vertex allowances, using an exactly integrable product surrogate.

- [Proof PDF](manuscript.pdf)
- [LaTeX source](manuscript.tex)
- [Proof checks and prior sources](VERIFICATION.md)
- [Exhaustive unweighted diagnostic](verify.js) and [output](checker.log)
- [Exact rational weighted diagnostic](verify-weighted.py) and [output](weighted-checker.log)

[Lean seed decoding (27 declarations)](Lean/WeightedSeed/README.md) · [Lean weighted integral recurrence (24 declarations)](Lean/WeightedIntegral/README.md)
