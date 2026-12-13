# Effective tree score gaps on quadratic relations

13 December 2026 · AI-assisted proof proposal for specialist review

[Paper](proof.pdf) · [Editable source](proof.tex) · [Geometry](geometry.py) and [output](geometry.txt) · [Bounds](check.py) and [output](check.txt) · [Examples](examples.py) and [output](examples.txt) · [Sieve](sieve.cpp) and [full transcript](sieve.txt) · [Prefix](prefix.txt) · [Diagnostic](verify.txt) · [Audit notes](AUDIT.md)

**Only $(n,i)=(27,4),(86,7)$ tie through order $2^{50\,000\,000}$.** At any further tie, every quadratic relation has height exceeding both $2^{809787}$ and $K^{1/31}$. No absolute last order has been established.

## The graph comparison

A transmission sums distances from a vertex. The score $\mathcal A$ sums absolute transmission differences over unordered vertex pairs. At order $n=2m+e\ge 5$, $e\in\{0,1\}$, compare the trees with arm lengths at a common centre

$$
 B_n=(1,1,\lfloor(n-3)/2\rfloor,\lceil(n-3)/2\rceil),\qquad
 T_i=(1,m-1-i,m-1+e+i),\qquad 0\le i\le m-2 .
$$

Set $D=\mathcal A(T_i)-\mathcal A(B_n)$ and $U=\max(1,|D|)$. Round $\sqrt v$ to the nearest member $w(v)$ of $\mathbb Z+e/2$, with midpoint ties rounded up. Put $k=i+e/2$ and

$$
 p=w(n-1+(1-e)/4),\qquad
 u\pm d/2=w(n-2+(k\pm1/2)^2),\qquad
 (K,J,N)=(2k,2p,2u).
$$

A relation is a nonzero integer polynomial in $(K,J,N)$ of total degree at most two vanishing at this triple. Its height $H$ is the largest absolute coefficient.

## A bound for every integer score

For any admissible pair on any relation,

$$
 K\le 2^{78000}\min\left(H^{69} U^{19},\ H^{68969/2241} U^{970}\right).
$$

For $K>2^{25\,000\,000}$ the separate component estimates in the proof give two explicit gap implications.

| If some relation has | Then the score difference satisfies |
|---|---|
| $H\le K^{1/31}$ | $|D|>K^{1/34000}$ |
| $H\le K^{1/140}$ | $|D|>K^{1/38}$ |

The [previous derivative argument](../README.md) used the zero-score surface. Here the score varies. Eliminating it between two opposite line conditions gives 88 degree-37 polynomials without rational roots. A separate degree-27 equation controls the slope if just one residual line is present. The proof handles potentially singular shifted surfaces. It measures the score coefficient separately in the local polynomial norms and the analytic radius.

The [earlier asymptotic gap theorem](../../../../../../README.md) applies unconditionally with a stronger asymptotic exponent but gives no effective threshold. The new inequalities are effective and require control of a relation.

## Census and next question

The recursive calculation in [sieve.cpp](sieve.cpp) uses unimodular basis changes and an adjustable origin for each parity. A shorter interval can discard most of its input precision, with the rounding error accounted for at every step. A run to block 25,000,000 tested 5,231,579,875 coefficient pairs, retained 550,308,825 including extra points outside the exact strip and found zero vanishing residues of $12D$ modulo $2^{48}$. The small range is covered by the [inherited census](../../../../../../search.txt).

Can the **exact cubic at $D=0$** force one relation with $H\le K^{1/31}$ at every tie beyond this range? This would settle the two-tie question. The strip alone cannot do so by the [previous obstruction](../proof.pdf), pp. 10–11. The new bound supplies a necessary condition and leaves this covering step open.

## Reproduction

Use a 64-bit Linux system, a C++17 compiler supporting signed and unsigned 128-bit arithmetic, GMP with its C++ interface, Python 3.10 or later with SymPy, and Tectonic. Keep assertions enabled. Run from this directory.

~~~bash
set -eo pipefail
python3 -B geometry.py | diff -u geometry.txt -
python3 -B check.py | diff -u check.txt -
python3 -B examples.py | diff -u examples.txt -
g++ -std=c++17 -O3 -Wall -Wextra sieve.cpp -o /tmp/tree-gap -lgmpxx -lgmp
/tmp/tree-gap | diff -u sieve.txt -
g++ -std=c++17 -O3 -Wall -Wextra -DLAST=600000 \
  sieve.cpp -o /tmp/tree-prefix -lgmpxx -lgmp
/tmp/tree-prefix | diff -u prefix.txt -
g++ -std=c++17 -O2 -Wall -Wextra -DLAST=4096 -DVERIFY \
  -fsanitize=undefined -fno-sanitize-recover=all \
  sieve.cpp -o /tmp/tree-diagnostic -lgmpxx -lgmp
/tmp/tree-diagnostic | diff -u verify.txt -
tectonic proof.tex
~~~

The full single-process sieve took about 161 seconds in the authoring environment. The shorter diagnostic reconstructed every retained point using large integers. The determinant estimates use only dimensions and rational inequalities, so the largest matrices are never allocated.
