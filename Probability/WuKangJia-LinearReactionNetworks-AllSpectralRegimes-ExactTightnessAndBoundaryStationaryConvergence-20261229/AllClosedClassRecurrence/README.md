# Complete recurrence phase diagram for closed classes

For the arbitrary finite linear [Wu–Kang–Jia network](https://arxiv.org/abs/2610.11443), this paper classifies the recurrence type of every closed class identified in the [accompanying immortal-token theorem](https://github.com/blakestone-x/math/blob/797e8b43008ff4e52c62ebe6c204311b9d37c22b/Probability/WuKangJia-LinearReactionNetworks-AllSpectralRegimes-ExactTightnessAndBoundaryStationaryConvergence-20261229/AllClosedCommunicatingClasses/manuscript.pdf).

| Active mortal subnetwork | Recurrence |
| --- | --- |
| A reachable supercritical SCC | Transient, exponential return upper bound |
| A path between distinct critical SCCs | Transient, stretched exponential return upper bound |
| Otherwise, exponent 0 | Positive recurrent |
| Otherwise, exponent in (0,1] | Null recurrent |
| Otherwise, exponent >1 | Transient |

The exact return exponent is computed by critical Perron quadratic forms, stable resolvents, immigration and stationary Markov-modulated token emissions. The canonical return probability is asymptotic to a positive constant times t^(-beta). The integrable remainder certifies the beta=1 endpoint.

Classical scalar and irreducible multitype branching-immigration recurrence, exact Poisson-clan formula and source Example 8 are credited; no first claim for them. No classification beyond closed classes, nor almost-sure radial escape assertion.

[Manuscript](manuscript.pdf) | [LaTeX](manuscript.tex) | [Verification](VERIFICATION.md).
