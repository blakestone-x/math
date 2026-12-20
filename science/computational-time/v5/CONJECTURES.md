# Eight Stone conjectures and how to refute them

These are project names for distinct open targets as of 20 December 2026. They carry no claim of naming priority. A proposed proof in another chapter is evidence to inspect. The family includes stronger and weaker questions so that a negative result can still teach us which assumptions matter.

## I. Minimum waiting

In dimension $D\ge3$, let $K$ be a proper homogeneous convex cone and $L_D$ the Lorentz cone. Sample $n\ge2$ independent uniform sites from a full order interval in each cone. Use all strict comparisons and let $H$ be longest chain length in vertices. For every $2\le h\le n$,
$$
                 \Pr_L(H\ge h)\le\Pr_K(H\ge h).
$$
This is the [original conjecture](../v4/stone.md). One rigorously reversed tail refutes it. Release 4 treated some small cases. In [tails.md](tails.md) the proposed proof covers all deadlines whenever $n\le c^D$ for each fixed $1<c<\sqrt3$ in sufficiently large dimension. It also covers selected upper tails. The full fixed-dimensional problem, including four dimensions, remains open.

## II. Both extremes with unreliable links

Retain each strict pair independently with fixed probability $q\in(0,1]$. Normalize the interval volume to one and put $c_q(K)=\lim_{n\to\infty}\mathbb E H_n/n^{1/D}$ for longest retained paths. The conjecture is that the Lorentz cone uniquely minimizes this constant and the orthant uniquely maximizes it among homogeneous cones of every fixed $D\ge3$, up to linear equivalence.

A tie with an inequivalent extremizer or a reversed comparison refutes the corresponding claim. The [joint limit](crossover.md) gives both inequalities in all sufficiently large dimensions, uniformly in $q$, and at sufficiently small $q$ for each fixed dimension, conditional on its component proofs. The fixed four-dimensional intermediate-density regime is an important test. This comparison only involves leading means.

## III. The sharp sample scale for sparse paths

Fix $D\ge2$, a proper cone and endpoint as in [finite.md](finite.md). For $q=q_n\downarrow0$ put $L=\log(1/q)$, $t=U(nq)^{1/D}$. We conjecture that
$$
        L^2(1-H_n/t)\longrightarrow\pi^2/2
        \quad\text{in probability whenever }t/L^3\to\infty,
$$
and that the same limit fails for at least one sequence with $t\asymp L^3$. The present sufficient condition uses $t/L^{23/5}\to\infty$ in this fixed-dimensional regime. In the first moment an unrooted path has a factor $1/q$. Its logarithm competes with a loss of size $t/L^2$ at the proposed scale. That is a motivation, not a proof of sharpness. A counterexample above the scale or uniform validity through the boundary would overturn part of the conjecture.

## IV. Quantitative recovery of the local cone

Fix $D\ge3$. Suppose every interior endpoint $x$ of a proper cone satisfies $A_K(x)\le (1+\epsilon)a_D$ with the volume-normalized dilute speed and minimum from Section 7 of [bonds.md](bonds.md). We conjecture that for some $C_D,\alpha_D>0$ a bounded affine section, in suitable affine coordinates of dimension $D-1$, satisfies
$$
              \mathbb B\subseteq S\subseteq
               (1+C_D\epsilon^{\alpha_D})\mathbb B
$$
for all sufficiently small $\epsilon>0$. Here $\mathbb B$ is the Euclidean unit ball. The draft proves rigidity at zero error. A sequence remaining farther from ellipsoids than every positive power of its worst speed excess refutes the quantitative claim. One centered window alone fails even at zero error, as a cone over a square shows.

## V. A threshold that no finite path certifies

For independent qubit depolarizing links let $h_n$ be the largest identity-label probability $H\in[1/4,1]$ for which $n$ labs admit exact simulation in two batches. This is a maximum by the closed finite game of [duality.md](duality.md). Restriction to subpaths makes $h_n$ nonincreasing. We conjecture that
$$
                        h_n>\inf_{j\ge2}h_j
                        \quad\text{for every finite }n.
$$
An exact feasible construction at the obstruction threshold of a finite path, valid for every length, would disprove it. We have $h_3=1/2$ and $h_4<1/2$ from [amplification.md](amplification.md). The numerical flow experiment at $H=0.40$ returns zero within precision through six labs and positive errors at seven and eight. Those rounded values require rational certificates before being used as exact feasibility statements.

## VI. Weak noise at arbitrary length

Fix $d\ge2$. Let $r_*(p,d)$ be the least number of batches simulating every length of an independent depolarizing path exactly. The conjecture is that $p\,r_*(p,d)$ has a finite positive limit as $p\downarrow0$. The bounds in [weaknoise.md](weaknoise.md) control its order. The exact first saving in [oneround.md](oneround.md) gives a lower limit of at least $2\log d/(1-d^{-2})$. Two sequences with separated limiting values would refute the conjecture. A proof should distinguish this quantity from the first batch saved, since local schedules need not compose.

## VII. How much depth can two-wire tests miss?

For $n$ qubit labs let $M_n$ be the supremum of exact batch costs over hidden Pauli label distributions whose projection onto every pair of distinct wires is uniform on the 16 possible pairs. We conjecture
$$
                         M_n\ge n-O(\log n).
$$
The random construction in Section 5 of [syndrome.md](syndrome.md) gives $n-O((\log n)^2)$ for this case and $n-o(n)$ for any sublinear number of inspected wires. A universal simulation saving more than logarithmically many calls on all such distributions would refute the conjecture. The comparison system with independent labels costs one batch. The promise is about marginal experiments with all other wires removed or replaced. The full intervention test may read every private record.

## VIII. The critical number of retained clock readings

Let $b_N$ be the maximum number of edges of a graph on $N$ landmarks for which generic joint linearized interval readings fail to determine the curvature component when position changes are nuisance variables. Use squared proper times as in [erasures.md](erasures.md). We conjecture
$$
                          b_N=7N+o(N).
$$
The seven-anchor obstruction in [ambient.md](ambient.md) gives $7N-28$ and the stress argument in [linear.md](linear.md) gives an upper bound of $178N$. A family with $b_N\ge(7+\epsilon)N$ along an unbounded sequence for fixed $\epsilon>0$ would disprove the conjecture. The number seven comes from a projective dimension count. The conjecture makes no corresponding assertion for interval volumes.

## What remains outside this family

The physical question is whether a microscopic theory forces a consistent event structure, direction and clock rule, and whether its predictions survive comparisons with nature. Local noise correlations, intervention access and the geometric sampling rule are different assumptions in these papers. Even affirmative answers to all eight conjectures would leave this physical question open.
