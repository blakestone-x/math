# Eleven Fourier pairs are necessary for six drivers · 12 December 2026

[Seven-page proof](../stochastic-wall-transport/sharp/driver-support/Support-Obstruction.pdf) · [Editable source](../stochastic-wall-transport/sharp/driver-support/Support-Obstruction.tex) · [Exact certificates and reviews](../stochastic-wall-transport/sharp/driver-support/README.md)

**Status.** Internally reviewed proof proposal with two independent exact
enumerations and an adversarial reconstruction. External specialist review,
priority assessment and formal verification remain outstanding.

For the five squared radii certified at budget $B=100$,

$$
\{32,33,441,2466,2467\},
$$

let $F_t:\mathbb T^3\to\mathbb R^6$ be pointwise orthonormal real eigenmaps
with $-\Delta F_t=tF_t$. The proposed theorem is

$$
\boxed{\sum_t m_t\ge11,}
$$

where $m_t$ is the number of nonzero antipodal Fourier pairs on shell $t$.
Equivalently, any realization using six real stochastic drivers, if one
exists, requires at least eleven antipodal pairs. This does **not** prove that
six drivers are impossible or that seven drivers are necessary.

The corrected collision test uses complete signed-difference sets:

$$
a_1+b_1=a_2+b_2
\quad\Longleftrightarrow\quad
a_1-a_2=b_2-b_1.
$$

This includes the three-line collisions omitted by an earlier private
half-axis argument; all conclusions depending on that incomplete argument
were withdrawn before publication. Exact enumeration excludes both nine-pair
patterns and three of the four ten-pair patterns.

For the last pattern $(4,2,2,1,1)$, two independent implementations find
exactly three necessary shell roles, with $2016$, $1008$ and $1008$ labelled
configurations. Every survivor isolates the shell-2467 single plane, forcing
the other four eigenmaps into a fixed four-space on shells
$32,33,441,2466$. A square orthonormal eigenframe satisfies the energy-polygon
inequality

$$
t_j\le\sum_{i\ne j}t_i,
$$

but here it would require $2466\le32+33+441=506$, a contradiction.

The finite certificate uses exact integer tuples and set operations. A clean
difference-set implementation reproduces all shell counts and 4,032 final
survivors; a second implementation checks 16,128 literal repeated-cross-sum
relations. Supports with eleven or more pairs remain open.
