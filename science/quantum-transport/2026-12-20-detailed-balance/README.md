# A sign test for internal detailed balance

[One-page brief](brief.pdf) · [Paper](paper.pdf) · [Matrix proof](matrix.md) · [Sign proof](signs.md)

**Proposed characterization.** Let $P$ be the irreducible substochastic matrix of fractions received from probes including self-reflection in a [grounded constant-scattering network](../2026-12-20-thermal-network/README.md). Internal detailed balance means there are positive weights with $\pi_iP_{ij}=\pi_jP_{ji}$. It holds exactly when **every positive diagonal scaling** $(I-P)^{-1}\Lambda$ has real spectrum.

The nonlinear test uses the coherent continuum feedback equations with unit lead temperatures. A pulse occurs on a single lead. Select a solution bounded away from infinite or zero temperature for all time, with bounded potentials. Under balance, each fixed real combination of temperature readings, including finitely many lags, eventually has one sign or vanishes as time runs back into the past. If balance fails there are storage choices for which a **positive weighted average** crosses equilibrium infinitely often before the pulse. At each probe separately a signed combination of at most $n-1$ equally spaced readings suffices.

The signs decay in the distant past. They diagnose a [noncausal boundary condition](../2026-12-20-anticipation/README.md) in this model. No anticipation by physical instruments or noise tolerance is claimed.

## Why filtering matters

Three indices suffice after eliminating the rest by a Schur complement. Extra modes can mask the oscillation in a single reading. An [unbalanced chordless odd cycle](odd-cycle.md) allows densities giving infinitely many crossings at every probe directly. In [bipartite graphs](bipartite.md) the smallest real part of the scaled inverse belongs to a real eigenvalue, obstructing that argument. For small common density scale a short pulse coupled to one probe gives fixed opposite signs on the two classes sufficiently far back.

The [earlier ring construction](../2026-12-20-thermal-network/ring-pulse.md) uses a specific cyclic permutation. This proof uses generic visibility of a spectral projection and a sign lemma for polynomial differential equations with real hyperbolic spectrum. Check the cancellation of slower modes and the treatment of signals smaller than every exponential. A full classification for single unfiltered readings remains open here.

## Replay

Use Python 3.11+, Pandoc and pdfLaTeX.

~~~sh
python3 -B scale.py | diff -u scale.txt -
python3 -B paper.py
pdflatex -halt-on-error brief.tex
~~~

The [exact test](scale.py) covers all 2,970 irreducible three-state examples with zero diagonal and off-diagonal entries from 0 through 3 in eighths, plus all 1,606 irreducible four-state examples using 0 and 1/8 off the diagonal. It compares the triple tests to direct weight propagation. All 8,090 asymmetric triples gave strictly negative cubic discriminants under the rational scalings. See [output](scale.txt). The nonlinear statements are analytic.

AI-assisted research draft for independent review. No priority claim.
