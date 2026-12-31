# Particle-cap constraints for rowmotion orbit statistics of Young diagrams

For every Young diagram with $k$ positive rows, let $B_i=\lambda_{k+1-i}+i$. Every rowmotion orbit of length $L$ and total antichain cardinality $M$ satisfies
```
k L = sum B_i n_i
k L - M = sum i n_i
```
for nonnegative integers $n_i$ with $n_k>=1$. We derive this via boundary-particle promotion and insertion-count-preserving toggle conjugacy. In ordinary three-row diagrams this gives an exact necessary one-variable integer feasibility condition for a candidate.

The exact checker compares literal rowmotion and promotion for 4,928 ordinary width-three shapes (8,073,436 states per method). Among all ordinary three-row width-three diagrams through 250 cells, it finds 198 total-polynomial collision pairs: 81 already separated by the earlier unit-family theorem, 116 rejected by the new monoid filter, and one transpose pair. This is **finite evidence** and not a universal reconstruction proof.

The unrestricted original histogram problem, including the width-three double-hook and $F+E$ problems, remains open. The original source reports a width-four collision for the weaker $(L,M)$ statistic, even jointly with $F$ and $E$, so there is no universal reconstruction from these statistics alone.

[Manuscript](manuscript.tex) · [Verification](VERIFICATION.md) · [Exact checker](checker.js)

Primary source [Tony Lee, MO519995](https://mathoverflow.net/questions/519995). Classical Striker--Williams promotion/rowmotion conjugacy and Hopkins Proposition 4.10 credited in manuscript. Two independent internal analytical reviews passed; novelty is provisional and external peer review is not claimed.
