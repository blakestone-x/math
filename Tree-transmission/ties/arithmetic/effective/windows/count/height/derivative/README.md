# Derivatives at a tree tie

13 December 2026 · AI-assisted proof proposal for specialist review

[Paper](proof.pdf) · [Editable source](proof.tex) · [Exact bounds](check.py) and [output](check.txt) · [Singular and regular examples](stress.py) and [output](stress.txt) · [Census](sieve.cpp) and [output](sieve.txt) · [Direct checks](verify.txt) · [Audit notes](AUDIT.md)

The only ties through order $2^{1\,200\,000}$ are **$(27,4)$ and $(86,7)$**. Every additional tie would require all its quadratic relations to have coefficient height greater than both $2^{18787}$ and $K^{1/32}$. The last possible order remains unknown.

## Setting

A transmission is the sum of distances from one vertex. The score sums absolute differences of transmissions over unordered vertex pairs. For $n=2m+e\ge5$, $e\in\{0,1\}$, compare the following trees specified by arm lengths at a common center.

$$
 B_n=(1,1,\lfloor(n-3)/2\rfloor,\lceil(n-3)/2\rceil),\qquad
 T_i=(1,m-1-i,m-1+e+i),\quad 0\le i\le m-2 .
$$

A tie is a pair $(n,i)$ with equal scores. Round $\sqrt v$ to the nearest member $w(v)$ of $\mathbb Z+e/2$, breaking midpoint ties upwards. Put $k=i+e/2$ and

$$
 p=w(n-1+(1-e)/4),\qquad
 u\pm d/2=w(n-2+(k\pm1/2)^2),\qquad
 (K,J,N)=(2k,2p,2u).
$$

A relation is a nonzero integer polynomial of degree at most two vanishing at $(K,J,N)$. Its height $H$ is the largest absolute coefficient.

## Three separate theorems

1. **An effective bound at a single tie.** Every tie on a relation of height $H$ satisfies all three bounds

   $$
   K\le 2^{11200}H^{1567/50},\qquad
   K\le 2^{27000}H^{31},\qquad
   K\le 2^{107000}H^{123/4}.
   $$

   For any $\eta>0$ there is an effectively computable factor for exponent $15+\sqrt{246}+\eta$. The [preceding general exponent](../README.md) was 53. The earlier special bound $2^{1500}H^{30}$ remains in force on sections containing a rational line. The gain comes from interpolating many derivatives at the actual tie using an integral tangent operator on a sextic curve. A local estimate excludes singularity and ramification in the range where derivatives are needed.

2. **An exhaustive finite result.** The [previous census](../../../../../README.md) covered $n\le2^{32768}$. A translated continued-fraction lattice and a score check modulo $2^{48}$ extend the classification to $2^{1\,200\,000}$. The program visits 2,794,469,160 coefficient pairs counting both parities, retains 13,202,521 candidates and finds zero vanishing residues. These are work counts, and retained candidates can include points outside the exact strip. The finite exclusion and the first inequality above give the height thresholds in the introduction. Both known ties already have small linear relations $K-9=0$ and $K-14=0$.

3. **An obstruction to using only the strip.** Let $\alpha=(-5+16\sqrt2-12\sqrt3)/3$ and $\beta=(114-4\sqrt2-12\sqrt3-48\sqrt6)/9$. For every $\varepsilon>0$, every sufficiently large admissible pair satisfying $0<2k^2+\alpha k+\beta-n<20/k$ has $H>K^{1/9-\varepsilon}$ on every relation. This strip contains infinitely many strict near misses in each parity. The argument absorbs two coefficients of a varying relation into a fixed nine-dimensional system of linear forms. It uses Schmidt's Subspace Theorem and gives no effective threshold.

The [global count](../../README.md) is a bound on pairs and supplies no maximum order. None of these results gives a bounded-height covering family. Can the **exact score equation** force a relation of height at most $K^{1/32}$ at every tie beyond the census? That would settle the two-tie question.

## Reproduction

Use a 64-bit Linux system, a C++17 compiler supporting signed and unsigned 128-bit integers, GMP with its C++ interface, Python 3.10 or later with SymPy and NumPy, and Tectonic. Keep assertions enabled. Run from this directory.

~~~bash
set -eo pipefail
python3 -B check.py | diff -u check.txt -
python3 -B stress.py | diff -u stress.txt -
g++ -std=c++17 -O3 -Wall -Wextra sieve.cpp -o /tmp/tree-sieve -lgmpxx -lgmp
/tmp/tree-sieve | diff -u sieve.txt -
g++ -std=c++17 -O2 -Wall -Wextra -DVERIFY -DLAST=4096 \
  -fsanitize=undefined -fno-sanitize-recover=all \
  sieve.cpp -o /tmp/tree-verify -lgmpxx -lgmp
/tmp/tree-verify | diff -u verify.txt -
tectonic proof.tex
~~~

The full single-process sieve took about 127 seconds in the authoring environment. The shorter diagnostic took about six seconds. It checked each retained point by direct large-integer reconstruction and square roots. The derivative proof uses dimensions and coefficient bounds, so reproduction never allocates its largest symbolic matrices. See [audit notes](AUDIT.md) for dependencies, edge cases and limitations.
