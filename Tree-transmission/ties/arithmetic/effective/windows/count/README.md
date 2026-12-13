# An absolute count for tree ties

13 December 2026 · AI-assisted proof proposal for review

[Six-page manuscript](proof.pdf) · [Editable source](proof.tex) · [Exact checks](check.py) · [Transcript](check.txt) · [Audit notes](AUDIT.md) · [Previous window theorem](../README.md)

**There are fewer than $2\cdot10^{37}$ tie pairs in total.** This closes the counting gap left by the previous reduction to exceptional lines. The largest possible tie order remains unknown.

## What is counted

For $n=2m+e\ge5$ with $e=0,1$, let

$$
 B_n=(1,1,\lfloor(n-3)/2\rfloor,\lceil(n-3)/2\rceil),
 \qquad T_i=(1,m-1-i,m-1+e+i),\quad 0\le i\le m-2 .
$$

These are arm lengths from one center. A transmission is the sum of distances from a vertex. The score sums absolute differences of transmissions over unordered vertex pairs. A tie is a pair $(n,i)$ giving equal scores for $B_n$ and $T_i$.

Write $k=i+e/2$ and round $\sqrt v$ to the nearest member of $\mathbb Z+e/2$ by $w(v)$, with midpoint ties rounded up. Use the cutoffs

$$
 p=w(n-1+(1-e)/4),\qquad u\pm d/2=w(n-2+(k\pm1/2)^2).
$$

The integer coordinates are $K=2k$, $J=2p$, $V=4J-6u$, $h=3n-6k^2+5k-2V$. For $K\ge2^{16384}$ there are 88 possible shift triples $(d,e,h)$.

| Scope for one fixed triple | Upper bound on ties |
|---|---:|
| $X\le K\le X^{1+1/8192}$, for $X\ge2^{16384}$ | 12 |
| One line in $(K,V)$ with $X\le K\le X^{1+1/4096}$ | 12 |
| One line in $(K,V)$ across all $K\ge2^{16384}$ | 24 |

The per-line bound controls ties satisfying the rounded score conditions. It does not bound arbitrary integral points on a plane cubic outside that region.

## Why a thirteenth tie is impossible

The [previous theorem](../proof.pdf) puts a cluster of more than twelve ties of one shift in a short window on one line $qV=aK+b$ with coprime $a,q$ and $q>0$. Let $Z$ be the difference in $K$ between the extreme ties divided by $q$.

* **An upper bound from simultaneous approximation.** The slope $a/q$ and shifted intercept $(2b+qh)/q$ approximate two fixed elements of $\mathbb Q(\sqrt2,\sqrt3)$. We construct two integer cubics that vanish at this target together with their derivatives in the second variable. If $Z^3\ge2^{58}X^{1+3/4096}$ both cubics must vanish at the rational approximant. Their resultant has only one rational root, larger than $1/2$, whereas the slope is less than $1/2$.
* **A lower bound from interpolation.** Thirteen points on the irreducible cubic determine its space of degree-at-most-four multiples. With $P=J-\sqrt2K$, $x=(K-K_0)/(qZ)$ and the corrected quadratic $C=O(1/X)$ of the exact score, a degree-four basis uses $x^2C,xPC,C^2$. The four powers of $C$ cost $X^{-4}$ in the evaluation determinant. The three multiples of the cubic supply a coefficient determinant of order at least $X^3$. Integrality forces $Z^{19}>2^{-112}X^7$, contradicting the upper bound. No smoothness of the plane section is needed.

The two-sided strip $8<-K(V-\zeta K-\tau)<60$ restricts each projected line to at most two windows of the wider size. The [earlier separated-size estimate](../../proof.pdf) bounds the number of blocks $[K,K^{400}]$ for each triple by $3.75\cdot10^{29}$. Each takes at most 50,000 ordinary windows. Summing over 88 triples and including the two [census ties](../../../README.md) gives the global count.

## Reproduction and limits

Use Python 3.10 or later with SymPy and Tectonic, with assertions enabled.

~~~sh
python3 -B check.py | diff -u check.txt -
tectonic proof.tex
~~~

The checks cover the algebraic identities, the actual residual rational root of the resultant, the integral cubic for each shift, the two determinants and the numerical inequalities. The earlier geometry, quantitative theorem and census are separate inputs listed in [AUDIT.md](AUDIT.md). This is an internally checkable proof proposal. No external peer review, formal verification or priority claim is implied.

**Next question.** Can an isolated tie force a rational equation of degree at most two with coefficient height at most $K^{1/450}$? The [earlier height bound](../../README.md) would then exclude every further tie. The only pairs known through order $2^{32768}$ are $(27,4)$ and $(86,7)$.
