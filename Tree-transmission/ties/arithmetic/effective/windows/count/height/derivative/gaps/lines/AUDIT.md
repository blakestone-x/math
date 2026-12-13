# Proof dependencies, limits and reproduction notes

13 December 2026 · Author's record

All eight prior tree-tie manuscripts were compared with the project at [91ea533b](https://github.com/blakestone-x/math/tree/91ea533bd8ce39f8a5eb0e61586bb33e81d3d512/Tree-transmission/ties). The earlier [geometry](../geometry.txt), [bound checks](../check.txt), [examples](../examples.txt), [diagnostic](../verify.txt) and [full sieve](../sieve.txt) replayed exactly before the new work.

## Inputs and independence

| Input | Role |
|---|---|
| [Unit-arm crossing](../../../../../../../../proof.pdf), pp. 2–6 | Continuous score, placement and order bounds |
| [Arithmetic](../../../../../../../proof.pdf), pp. 2–6 | Exact identity with cubic remainder, ten forms, two known ties and the small census through $2^{32768}$ |
| [Absolute count](../../../../proof.pdf), p. 2 | Normalization of $P,L,Q$ and the score |
| [Derivatives](../../proof.pdf), pp. 10–11 | Earlier obstruction using only the strip, cited for comparison |
| [Score gaps](../proof.pdf), pp. 2–9 | Small-score localization, residual lines, interpolation on the two component degrees, coefficient and contraction bounds |
| [Score gaps](../proof.pdf), pp. 10–13 | Translated unimodular lattice, movable origin, leaf precision, modular phases and score residue |

The projection theorem concerns the exact real zero-score surface. It uses neither the census nor the rational-line elimination. The uniform line bound uses only the incidence polynomial and integrality of the score. The pointwise finite lower bound uses the score and the strip without the line analysis. The previous small census and the new finite interval overlap. The paper uses no new application of the Subspace Theorem.

## The covering question

- Simply dropping a coordinate from the ten-form product could miss a more suitable rational change of variables. Theorem 3 handles arbitrary fixed rational subspaces. The argument first proves that the weights give actual growth on the cubic using nondivisibility of the remainder by the quadratic at $L=0$. The finite exceptional values of the free offset can depend on the chosen basis.
- Before correcting $KL$, every conjugate pair gives opposite gradings. The minimal weight is nonnegative. The correction can decrease it by one only via a polynomial with a nonzero $J^2$ coefficient. At equality, eight infinitesimal symmetries force any subspace with such a polynomial to contain the entire space.
- [check.py](check.py) computes every pseudo-remainder and a rank-eight minor modulo 23. The reduction at $\sqrt2=5$, $\sqrt3=7$ sends the determinant to 10. Only this nonzero minor is needed. The representation is in the basis $K,V,T,J$ and the last two rows are commutators.
- A real branch supplies no integral point by itself. The obstruction does not preclude a small relation at an isolated integral point. Pigeonholing the six small integers in the [height paper](../../../proof.pdf), p. 8, gives only $O(K^{1/5})$. Forcing one relation of height $K^{50/1541}$ would suffice beyond the census.

## Rational lines and the score bound

- [lines.py](lines.py) uses the prior [geometry.py](../geometry.py) for the cubic, shift list and sparse quadratic/cubic resultant. It checks the factors removed before forming each incidence polynomial, then its bidegree, three absolute sums, two factors of the coefficients at infinity, coprimality of the constant and top coefficient in the score, and a degree-four irreducible specialization in a finite field. The [witness list](lines.txt) is a reproducible certificate. The argument requires no converse from a root to an actual line.
- A single rational-root bound gives a slope of possible size $O(U^4)$, which alone permits growth. The two integer systems have 2,961 and 2,171 coefficient equations, with surpluses 111 and 99. The bounds use the dimensions and row norms. No solving or numeric rank test of the two systems is needed. If an auxiliary vanishes at the given point, the common-zero resultants give the bound directly.
- The two rational slopes at the linear factors of the leading score term must be treated separately. One is impossible because $v^2=3/4$ and the other cannot solve the direction equation. For $|w|\ge4$ the cubic factor has magnitude at least $|w|^3/2$. Using $|w|^3$ itself here would fail at $w=4$, where the factor is 47.
- The previous zero-score list of lines cannot be reused at arbitrary integral scores. A shifted example at $D=-8$ appears in [examples.py](../examples.py). The present bound permits all these examples. It gives a finite search range, without enumerating every integer score in that range.
- In degree five the normalized inverse matrix costs $1/\eta$ and the squared denominator is bounded by $(24W)^4\eta^2$. These powers cancel, and $T\le H/W$ saves one further power of $W$. In degree six the numerical parameters are substituted into the prior determinant inequality. The explicit implications use the separate estimates before merging them.

## Finite checks

The new [sieve](sieve.cpp) inherits the exact arithmetic for the basis, origins and low bits. The height of the rectangle now follows from completing two squares in the score. The phase calculation uses 80 fractional bits, with a guard of $2^{34}$ units. The lattice screen uses 45 bits and an enlargement of $1/1024$ at both ends of each interval. The score approximation uses 48 fractional bits. The low-precision computation subtracts its error allowance before bypassing refinement.

The [full run](sieve.txt) needs 24 refinements. Its retained totals count an enlarged rectangle and include extraneous points. The smallest certified lower bounds on the scale $2^{48}\cdot3|D|/K$ are 62,768,497 and 7,455,843. Both exceed $3\cdot2^{21}$. The independent low-bit test also finds no zero residue. The [diagnostic](verify.txt) recomputes both estimates for every retained point in its prefix under undefined-behaviour checks, reconstructs both integer coordinates and compares the scaled absolute score to integer division of the exact integer score formula. The extra one-unit allowance in that comparison covers rounding the exact target down.

The finite checks give no statement about all larger orders without the height hypothesis. External specialist review, formal verification and priority confirmation remain pending.
