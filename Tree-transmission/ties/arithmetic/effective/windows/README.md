# Two quadrics and a rational slope for tree ties

13 December 2026 · AI-assisted proof proposal for review

[Nine-page manuscript](proof.pdf) · [Editable source](proof.tex) · [Exact calculations](check.py) · [Transcript](check.txt) · [Audit notes](AUDIT.md) · [Earlier height bound](../README.md)

**A cluster of ties forces a common rational line and two simultaneous approximations.** This gives an effective restriction on clusters. The question whether $27$ and $86$ are the only orders with a tie remains open.

## The comparison

For $n=2m+e$ with $e=0,1$, compare a tree with two central leaves and a tripod with a unit arm. Their arm lengths are

$$
B_n=(1,1,\lfloor(n-3)/2\rfloor,\lceil(n-3)/2\rceil),
\qquad T_i=(1,m-1-i,m-1+e+i),\quad 0\le i\le m-2 .
$$

A transmission is the sum of distances from one vertex. The score sums absolute differences of transmissions over unordered vertex pairs. A tie means that $B_n$ and $T_i$ have the same score.

Set $k=i+e/2$, and let $w(v)$ round $\sqrt v$ to the nearest member of $\mathbb Z+e/2$, with midpoint ties rounded up. Write

$$
p=w(n-1+(1-e)/4),\qquad u\pm d/2=w(n-2+(k\pm1/2)^2).
$$

The integer coordinates are $K=2k$, $J=2p$, $N=2u$, $V=4J-3N$. The shift $h=3n-6k^2+5k+12u-16p$ has at most 88 possible triples $(d,e,h)$ for large ties. Set

$$
S=2V+h=3n-6k^2+5k,\qquad
\zeta=4\sqrt2-3\sqrt3,\qquad
\beta=(114-4\sqrt2-12\sqrt3-48\sqrt6)/9 .
$$

## The window theorem

Fix $X\ge 2^{16384}$ and consider ties with $X\le K\le X^{1+1/8192}$.

* For each fixed triple, the ten quadratic monomials including lower degrees in $(K,V,J)$ have evaluation rank at most eight. Equivalently, the ties in that triple satisfy two independent rational equations of degree at most two.
* If **any** triple has more than twelve ties, **all** ties in the window, across all triples, obey one equation $qS=2aK+B$ with $a,q,B$ integral, $q>0$, $\gcd(a,q)=1$. For the triggering triple this cuts out a geometrically irreducible plane cubic on its tie surface. The denominator satisfies

$$
 X^{0.32}<q<X^{0.901},\qquad
 |q\zeta-a|<q^{-1.21},\qquad |3q\beta-B|<2q^{-0.1}.
$$

The local theorem uses the explicit score strip and no Subspace Theorem. The [previous estimate on widely separated sizes](../proof.pdf) then implies that outside fewer than $2\cdot10^{36}$ lines in $(K,S)$ there are fewer than $2.2\cdot10^{39}$ possible ties beyond the [census through order $2^{32768}$](../../search.txt). The locations of those lines and individual exceptions are unknown. This gives no upper bound on the number of ties **on** those lines.

## Why the rank drops twice

A ten-row determinant estimate would give one quadric. Starting instead from nine independent rows, the signed minors nearly force the corresponding quadric to be a conic in $K,V$. Integrality and a degree-four norm remove the other coefficients exactly. The conic is singular and its integral kernel would have small coordinates, contradicting a second norm estimate unless the points are coplanar. Coplanarity itself contradicts nine independent rows.

Two independent quadrics either share a plane or cut out a curve of degree four. A line calculation on the 88 cubic surfaces controls the components of degree at most three. Three exceptional surfaces have a rational line. In those cases a potential quartic would give a pencil of quadrics with bounded restrictions to two planes. A determinant estimate for the three-row minors of the pencil turns those restricted bounds into full coefficient bounds, contradicting an irrational coefficient in the tie equation.

The remaining plane must project to a line in $(K,V)$. Interpolation on its section bounds the denominator and forces enough spread between points that integrality puts every other shift on the same line in $(K,S)$.

## Reproduction

Run from this directory with Python 3.10 or later, SymPy, and Tectonic. Keep assertions enabled.

~~~sh
python3 -B check.py | diff -u check.txt -
tectonic proof.tex
~~~

The calculations include all 88 smoothness tests and line-orbit factorizations, symbolic score and cofactor identities, and cutoff inequalities. They do not repeat the previous census or formally verify the proof.

The next step is to control a single isolated tie. A separate route to an absolute counting bound would be to bound the number of integral points in the strip on one of these plane cubics uniformly in $a,q,B$. Neither a bound for clusters nor a count of exceptional lines locates the last possible tie.
