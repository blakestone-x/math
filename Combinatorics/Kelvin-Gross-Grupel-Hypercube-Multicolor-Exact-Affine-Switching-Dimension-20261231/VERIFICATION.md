# Verification

## Source and scope

Direct original [Gross–Grupel, arXiv:1701.07667v1](https://arxiv.org/html/1701.07667), Theorem 1.1 gives the binary existence criterion; Proposition 3.6 uses the balanced Walsh level; Conjecture 1.2 is a binary counting question, with a literal trivial endpoint p=1. The manuscript's extremal dimension is the largest affine embedding of a Boolean cube into the one-hot vectors of locally prescribed colourings. It is not a bound on arbitrary nonlinear parameterizations or the total number of colourings.

Direct [Calbet, arXiv:2105.13154v2](https://arxiv.org/html/2105.13154v2), Theorem 1 gives earlier balanced double-exponential lower counts; Lemma 7 already yields the balanced pair-parity affine family by iteration. Direct [Valyuzhenich, arXiv:2303.10995](https://arxiv.org/html/2303.10995), Theorem 1 and Corollary 1 give the sharp minimum eigenfunction support and its equality forms: no novelty claimed there. Potapov's perfect-colouring component bounds and the primary abstract of Vorobev–Fon-Der-Flaass (2010) hyperexponential counts are credited. The latter full article was not independently inspected. No first qualitative binary counting claim.

The exact prior repository on this source concerned regular trees, not this Boolean-cube affine extremum. Targeted external searches found the constituent previous results above but no exact multicolour combined affine-dimension formula; priority remains provisional.

## Independent analytic reviews

Two independent nonauthor reviewers returned full analytical PASS on 31 December 2026. Both independently proved the admissibility criterion, disjoint support of affine switch columns via one-hot coordinates, middle Walsh level and support bound, minority count upper bound, extremal heterochromatic syndrome pairing, repeated-column base colouring, exact block counts from quotient surjectivity, zero signed adjacency contribution of each switch, and simultaneous independent affine realization.

Both verified the exact isomorphism-orbit denominator and the restriction that dimension is only assigned to an existing colouring family. No external peer review or formal verification claimed.

## Exact construction diagnostics

Run `node check.js` and `node check-independent.js` (stock Node.js, no dependencies).

- First independent checker: 39 dimension/multiplicity fixtures, using every positive integer partition of each admissible power-of-two denominator for n=2,4,6,8,10,12, including nonminimal denominators. 28,308 vertex local-count checks, 716 heterochromatic block parity checks, 279,208 signed switch-neighbour incidences, all PASS.
- Second independent checker: 32 fixtures with minimal denominators, 22,916 vertices, 250,504 base-neighbour counts, 576 switch blocks, 220,776 exact switch-neighbour incidences, zero failures. Independently checks direct colour-indicator count changes for each switch.

These are construction diagnostics, not exhaustive checks of all affine maps. The general upper and lower bounds are analytic. Both scripts were rerun during preparation.

The LaTeX manuscript compiled twice without warnings; all four rendered pages were visually inspected. Status: two independent internal mathematical audits, provisional priority, no external acceptance.
