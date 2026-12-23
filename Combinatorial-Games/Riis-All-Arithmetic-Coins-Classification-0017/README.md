# Complete classification of arithmetic coins admitting cyclic independent pattern races

**Answer to Riis, Section 14 Question 1.** For the unique probability p_k satisfying p_k=(1−p_k)^k, k a positive integer, strict cyclic triples of independent word-waiting-time races exist if and only if k=7 or k≥15.

At k=7 there are exactly the two source profile triples; their lengths are (12,18,24) and (13,19,25), so this gives the explicit unequal-length-only bias requested in Question 2. There is no simple tour through more than three distinct profiles at p7. The separate suggested bias p=1/16 is now fully resolved; see the [complete equal-length exclusion](../Riis-One-Sixteenth-Full-Q2-0119/README.md).

The positive cases and exclusions k=1,2,3,5 are due to [Søren Riis, arXiv:2612.33153v1](https://arxiv.org/abs/2612.33153v1), as are the two exceptional example triples and the original proposed quartic argument. Our proof completes the remaining exclusions and unrestricted exceptional classification with exact certificates and independently audited algebraic tails.

- [Synthesis manuscript PDF](Riis-All-Arithmetic-Coins-Classification-Synthesis-Review-0017.pdf)
- [LaTeX](Riis-All-Arithmetic-Coins-Classification-Synthesis-Review-0017.tex)
- [Independent synthesis audit](riis-all-arithmetic-coins-classification-synthesis-cold-audit-0017.md)

## Complete component proofs and certificates
- [k=4: proof packet](../Riis-Quartic-Arithmetic-Coin-2135/README.md)
- [k=6: proof packet](../Riis-Sextic-Arithmetic-Coin-2228/README.md)
- [k=7: proof packet](../Riis-Seventh-Arithmetic-Coin-Full-Classification-0003/README.md)
- [k=8: proof packet](../Riis-Octic-Arithmetic-Coin-2255/README.md)
- [k=9: proof packet](../Riis-Nonic-Arithmetic-Coin-2325/README.md)
- [k=10: proof packet](../Riis-Decic-Arithmetic-Coin-2357/README.md)
- [k=11: proof packet](../Riis-Undecic-Arithmetic-Coin-0001/README.md)
- [k=12: proof packet](../Riis-Dodecic-Arithmetic-Coin-0004/README.md)
- [k=13: proof packet](../Riis-Tridecic-Arithmetic-Coin-0015/README.md)
- [k=14: proof packet](../Riis-Fourteenth-Power-Arithmetic-Coin-0016/README.md)
- [Local cyclic-bias measure near k=10–14](../Riis-Arithmetic-Coins-10-14-Local-Measure-0012/README.md).

**Verification:** Internal independent mathematical and checker-logic audits; all required finite author replays passed. This is not external peer review or Lean formalization. The synthesis relies on all linked component proofs. No claim to classify nonarithmetic biases.
