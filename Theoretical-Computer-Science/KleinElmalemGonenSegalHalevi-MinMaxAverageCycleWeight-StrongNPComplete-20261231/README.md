# Min–Max Average Cycle Weight is strongly NP-complete

This answers Open Question 4.1 of [The Min Max Average Cycle Weight Problem](https://arxiv.org/abs/2507.20253) and Open Question 3.8 of [Fair Allocation of Improvements](https://arxiv.org/abs/2504.16852). The reduction uses only bounded integer valuations and baseline weights, with a constant approximation gap. It also realizes the old-apartment baseline using positive valuations with every new apartment strictly more valuable.

- [Manuscript](manuscript.pdf)
- [Complete proof](freeze.md)
- [Exact finite diagnostic](check.py) and [output](check.txt)

The threshold-zero hardness permits signed baseline envy weights, as in the source. A separate shift establishes optimization hardness for strictly positive baseline weights at a fixed negative threshold. Classical fixed-assignment mean-cycle and payment-balancing results are credited.
