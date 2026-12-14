# The nine quadratic minima in the tree crossing strip

14 December 2026 · AI-assisted proof proposal for specialist review

[Seven-page proof](proof.pdf) · [Editable source](proof.tex) · [Exact checks](check.py) · [Transcript](check.txt) · [Audit](AUDIT.md) · [Sources](SOURCES.md)

**The shortest quadratic relation has height $K^{1/5+o(1)}$ on the critical strip.** The first five successive minima have that exponent. Each of the last four has exponent $1/4$. The result is ineffective. Whether any further tree tie exists remains open.

## What is measured

At an integer triple $(K,J,N)$ consider integer polynomials of total degree at most two vanishing there. Their ten coefficients form a rank-nine lattice. Its $i$th successive minimum $\lambda_i$ is the smallest maximum absolute coefficient allowing $i$ linearly independent relations.

Put $r=\sqrt2$, $s=\sqrt3$, $P=J-rK$, $U=N-sK$. As $K\to+\infty$, impose

$$
P,U=O(1),\qquad 4P-3U-\tau=O(1/K),
$$

with fixed bounds and $\tau$ in a fixed finite subset of $\mathbb Q(r,s)$. Uniformly in this strip,

| Index | Height |
|---|---|
| $1\le i\le5$ | $\lambda_i=K^{1/5+o(1)}$ |
| $6\le i\le9$ | $\lambda_i=K^{1/4+o(1)}$ |

Every relation below $K^{1/4-\varepsilon}$ eventually takes the form $z+a\cdot Y$ with $z\in\mathbb Z$, $a\in\mathbb Z^5$ and

$$
Y=(K,J,N,J^2-2K^2,N^2-3K^2).
$$

For each fixed $0<\varepsilon<1/4$ the central estimate is uniform over $1\le H\le K^{1/4-\varepsilon}$,

$$
\min_{a\in\mathbb Z^5,\ 0<\lVert a\rVert_\infty\le H}
|a\cdot Y|=K^{1+o(1)}H^{-4}.
$$

Writing $\theta=(Y_2,Y_3,Y_4,Y_5)/K$, the least sup-norm distance of $q\theta$ from $\mathbb Z^4$ over positive integers $q\le Q$ is $K^{o(1)}Q^{-1/4}$ for $1\le Q\le K^{1-\varepsilon}$. In particular $\gcd(K,J,N)=K^{o(1)}$.

## Why there are two exponents

The [previous strip bound](../../../proof.pdf), pp. 10–11, gave $\lambda_1>K^{1/9-\varepsilon}$ eventually. The [elementary upper bound](../../../../proof.pdf), p. 8, gave $O(K^{1/5})$. The new argument matches that upper exponent by multiplying a small linear form in the five coordinates by **all monomials of a large fixed auxiliary degree**. This lets a single small value control almost one fifth of a basis. Schmidt's Subspace Theorem then produces a fixed polynomial relation among the varying coefficients. Choosing one with the fewest participating coefficients makes it possible to eliminate a coordinate and reach a contradiction.

The induced rank-five lattice of relations on $(1,Y)$ has covolume comparable to $K$. The full rank-nine lattice has covolume comparable to $K^2$. The algebraic norm forces all sufficiently short relations into the first lattice. Minkowski's second theorem then gives the two groups of minima.

## Which tree comparisons are covered

At order $n=2m+e$, $e=0,1$, compare the tree with arms $(1,1,\lfloor(n-3)/2\rfloor,\lceil(n-3)/2\rceil)$ to the tripod $(1,m-1-i,m-1+e+i)$, $0\le i\le m-2$. The score sums absolute differences of vertex transmissions over unordered pairs. A transmission sums the distances from one vertex. Put $k=i+e/2$ and let $w(v)$ round $\sqrt v$ to the nearest member of $\mathbb Z+e/2$, rounding midpoint ties up. Set

$$
K=2k,\quad J=2w(n-1+(1-e)/4),\quad
N=w(n-2+(k-1/2)^2)+w(n-2+(k+1/2)^2).
$$

The conclusion applies for every fixed $C$ when $|n-b_*(k)|\le C/k$, where

$$
b_*(k)=2k^2+\frac{16r-12s-5}{3}k+\frac{114-4r-12s-48rs}{9}.
$$

The earlier one-sided strip $0<b_*(k)-n<20/k$ contains [infinitely many comparisons of each parity](../../../../../../../../proof.pdf), p. 5. It contains all sufficiently large ties by [earlier localization](../proof.pdf), p. 2. The [previous census](../README.md) found only $(n,i)=(27,4),(86,7)$ through $2^{100\,000\,000}$. We inherit that finite statement and do not extend the search.

**Consequence for the open problem.** The strip by itself cannot force a relation of height $K^{50/1541}$ at all large points. Such a bound at the remaining ties would still suffice by the previous effective theorem. The unknown exceptional range of the new asymptotic theorem could contain any further tie. The spectrum for relations of ordinary degree three or higher is also open here.

## Reproduction

Use Python 3.10 or later with SymPy and assertions enabled, and a TeX installation with the Palatino packages.

~~~bash
set -eo pipefail
python3 -B check.py | diff -u check.txt -
pdflatex -interaction=nonstopmode -halt-on-error proof.tex
pdflatex -interaction=nonstopmode -halt-on-error proof.tex
~~~

The checks include three exhaustive searches of coefficient boxes, low-degree conjugate ranks and explicit tests of the dual congruence. The asymptotic proof does not rely on numerical extrapolation.

**Next question.** Can the exact zero-score equation be used to locate, or effectively bound, the exceptional strip points on that cubic? A proof must exploit more information than the rounding strip alone.
