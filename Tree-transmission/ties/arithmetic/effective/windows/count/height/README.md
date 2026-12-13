# A height bound for individual tree ties

13 December 2026 · AI-assisted proof proposal for review

[Eight-page paper](proof.pdf) · [Editable source](proof.tex) · [Exact checks](check.py) · [Transcript](check.txt) · [Singular and reducible examples](stress.py) · [Rank transcript](stress.txt) · [Sources and audit](AUDIT.md)

**For an individual tie satisfying any nonzero integer relation of degree at most two and coefficient height $H$, the proposed bound is**

$$
K\le 2^{1500}H^{53}.
$$

The [previous bound](../../../README.md) was $2^{3300}H^{356}$. When the quadric section of the score surface contains a rational line, the new bound improves further to $2^{1500}H^{30}$. The [global tie count](../README.md) remains below $2\cdot10^{37}$. A uniform upper bound on the order of the last tie is still unknown.

## What is covered

For $n=2m+e\ge5$ with $e=0,1$, compare the trees whose arm lengths at a common center are

$$
B_n=(1,1,\lfloor(n-3)/2\rfloor,\lceil(n-3)/2\rceil),\qquad
T_i=(1,m-1-i,m-1+e+i),\quad 0\le i\le m-2 .
$$

A transmission is the sum of distances from a vertex. A tie means the two sums of absolute transmission differences over unordered vertex pairs agree. Let $w(v)$ round $\sqrt v$ to the nearest member of $\mathbb Z+e/2$, breaking midpoint ties upwards. Write $k=i+e/2$ and

$$
p=w(n-1+(1-e)/4),\qquad u\pm d/2=w(n-2+(k\pm1/2)^2),\quad
(K,J,N)=(2k,2p,2u).
$$

The relation is $G(K,J,N)=0$, with $H$ the largest absolute coefficient in $G$. The [earlier census](../../../../README.md) gives exactly $(n,i)=(27,4),(86,7)$ through order $2^{32768}$. These two ties therefore form the complete list on the union of **all** such relations with $H\le2^{280}$. Both qualify already by $K-9=0$ and $K-14=0$.

| Scope | Upper bound on $K$ | Necessary height for any further tie |
|---|---:|---:|
| Earlier, all quadrics | $2^{3300}H^{356}$ | $H>2^{36}$ and $H>K^{1/450}$ |
| New, all quadrics | $2^{1500}H^{53}$ | $H>2^{280}$ and $H>K^{1/59}$ |
| New, section containing a rational line | $2^{1500}H^{30}$ | $H>2^{496}$ and $H>K^{1/34}$ |

The last row refers to an actual rational line of the cubic surface contained in the section. It is separate from the projected lines of the counting argument.

## How the height enters

Four conjugate directions at infinity form a closed point of degree four on a curve integral over $\mathbb Q$. The old construction chose one polynomial vanishing to high order on its branches, then had to prove it could not vanish at a distant tie. Here the interpolation conditions include the actual tie. Surjectivity holds even at a singular rational point.

* In degree six the intersection has arithmetic genus four. Sextics restrict onto a length-29 scheme, comprising seven coefficients at each of four directions and the value at the tie. A determinant of size 337 keeps the two local equations as columns. Of the 84 columns carrying $G$, 31 can be supplied by global multiples, leaving 53 powers of $H$.
* In degree five the residual component is one of three rational lines. The remaining curve has genus two. The line fixes the leading quadric ratio, permitting an integral series and a determinant of size 37 with net exponent 30.

## Reproduction

Use Python 3.10 or later with SymPy and NumPy, with assertions enabled. Tectonic builds the paper.

~~~sh
python3 -B check.py | diff -u check.txt -
python3 -B stress.py | diff -u stress.txt -
tectonic proof.tex
~~~

The first computation repeats the resultants for all 88 shifts, the norm estimates and the numerical comparisons. The second checks ranks modulo 1009 in four singular examples and three sections containing rational lines. These examples are stress tests. The argument for arbitrary sections uses interpolation over $\mathbb Q$. External specialist review, formal verification and priority confirmation remain pending.

## Next question

Can the exact score force at least one relation of height at most $K^{1/59}$ at every tie beyond the census? An elementary pigeonhole construction gives only $O(K^{1/5})$. Without a stronger construction or another effective reduction, the first Subspace Theorem step still has unknown heights.
