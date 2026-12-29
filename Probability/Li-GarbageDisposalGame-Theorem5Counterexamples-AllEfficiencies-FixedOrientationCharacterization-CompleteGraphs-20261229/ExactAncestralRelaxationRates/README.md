# Exact ancestral relaxation rates in finite Fermi garbage-transfer networks

Source: Hsin-Lun Li, [arXiv:2610.27842v1](https://arxiv.org/abs/2610.27842v1), Section 6 asks about the influence of graph topology on concentration rates.

After the almost-sure orientation fixation established in the companion, every active nonsink has an exact log-decay exponent: log(1−α) times the smallest outgoing clock rate among its active directed ancestors (itself included). Sink residual deficits have the analogous strict nonsink ancestor minimum. Total nonsink mass and distance to the final vector have the same global minimum exponent.

Applies to all finite connected graphs with every fixed positive rate assignment and 0<α<1, arbitrary nonnegative initial loads. α=1 reaches stationarity in finite time instead. No expectation-rate, prefactor or fixation-tail claim.

Prerequisite [all-graph fixation theorem](https://github.com/blakestone-x/math/blob/0c9f273be86c813f37977aeaf75376296e3c538d/Probability/Li-GarbageDisposalGame-Theorem5Counterexamples-AllEfficiencies-FixedOrientationCharacterization-CompleteGraphs-20261229/AllGraphsAllFixedRatesFixation/manuscript.pdf).

[PDF](manuscript.pdf) | [LaTeX](manuscript.tex) | [Verification](VERIFICATION.md)

Classical triangular Lyapunov and directed-acyclic mass-transfer matrix literature credited, notably Gerencsér–Michaletzky–Orlovits 2008 and Rastegar 2026 Example 4.6/Remark 4.7. Two independent internal audits passed. No Lean claim or external peer review; novelty provisional.
