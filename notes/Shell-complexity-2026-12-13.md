# Prescribed-accuracy shell complexity for stochastic wall transport · 13 December 2026

[Manuscript and proof package](../stochastic-wall-transport/sharp/shell-complexity/README.md) · [PDF](../stochastic-wall-transport/sharp/shell-complexity/Shell-Complexity.pdf) · [Exact checks](../stochastic-wall-transport/sharp/shell-complexity/check_shell_tradeoff.py)

**Status.** Internally reviewed theorem proposal. A fresh independent
reconstruction and a separate hostile objection review passed after they
forced the statement to be restricted to the periodic horizontal lattice
and required the action-estimate and physical-normalization dependencies to
be displayed explicitly. External specialist review and proof-assistant
formalization remain outstanding.

Let \(S(B)\) be the unrestricted optimal flux in the height-one,
horizontally \(2\pi\)-periodic stochastic wall-transport design problem,
with mean conductivity \(I+\frac12\sum_j u_j\otimes u_j\) and normalized
total gradient energy at most \(B^2\). Let \(n(B,\delta)\) be the least
number of distinct positive horizontal lattice radii needed to attain flux
at least \(S(B)/(1+\delta)\). For each fixed horizontal lattice dimension,
there are constants \(c,C,\delta_0>0\) such that, for sufficiently large
\(B\) and \(0<\delta\le\delta_0\),

\[
c\log B\min\{\log B,\log(1/\delta)\}
\le n(B,\delta)\le C\log B\log(1/\delta).
\]

The bounds match in order throughout every fixed polynomial accuracy
range. Exact optimizers require \(\Omega(\log^2B)\) radii. A shell budget
\(N(B)\) attains asymptotically optimal flux if and only if
\(N(B)/\log B\to\infty\).

The lower bound samples a positive Gram matrix with kernel
\(\operatorname{sech}^3(x/2)\) and compares its nullity against the
exponentially stabilized interior density. The upper bound compresses the
coupled fourth-order Euler equation to uniformly finite codimension on each
short logarithmic band, then uses positive Carathéodory elimination while
preserving energy and Taylor moments. The exact reciprocal Bregman identity
turns density error into quadratic resistance error.

This theorem counts radii, not approximate real drivers. The separate exact
frame theorem transfers the exact shell obstruction to exact driver rank.
Constants, a possible next logarithmic correction, exact finite-budget
supports and minimum rank eight versus nine versus ten at \(B=100\) remain
open. The \(B=1000\) dimension comparison itself is already settled by the
independent exact certificate \(N_3(1000)<N_4(1000)\); optimizer support
there remains unknown.

The executable replay checks 1,600 reciprocal identities, 4,913 Gram
factorizations, 2,790 shifted-cell arrangements, and an exact positive
moment elimination from 28 columns to 13 under 13 constraints. These are
finite consistency checks, not substitutes for the analytic proof.
