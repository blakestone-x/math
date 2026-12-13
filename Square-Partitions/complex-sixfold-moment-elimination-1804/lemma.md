# Alternative angular-moment certificate: exactly two complex directions

The upper bound on local flower multiplicity needs only the absence of nonzero *real* angular directions with six vanishing moments. Here is an independent, computer-assisted strengthening. It does not use the invariant elimination for real triples.

Let $B(w)=\sum_{k\ge1}C_k(X,Y)w^k$ be the formal series at zero satisfying
$$
 2\cos\left(\frac\pi3+\frac{B(w)}{\sqrt3}\right)
        =\frac{1-w(X+Y)}{\sqrt{(1-wX)(1-wY)}}.
$$
Thus the $C_k$ are the leading angular coefficients at zero auxiliary parameter, homogeneous of degree $k$. Use cyclic indices modulo six and put $M_k(u)=\sum_j C_k(u_j,u_{j+1})$.

**Lemma.** The simultaneous projective zero set of $M_1,\ldots,M_6$ over $\mathbb C$ consists of exactly
$$
             [(1,\zeta,\zeta^2,\zeta^3,\zeta^4,\zeta^5)],
             \qquad \zeta^2-\zeta+1=0 .
$$
In particular no nonzero real vector annihilates all six.

**Proof.** Both displayed vectors are zeros through degree five by the geometric sum and homogeneity. For degree six use the coefficient
$$
 C_6(X,Y)=\frac{(X^2-XY+Y^2)
 (17X^4+233X^3Y+306X^2Y^2+233XY^3+17Y^4)}{972}.
$$
This expression follows by coefficient comparison in the defining series. Thus they also annihilate the sixth moment. They are distinct and neither has a real projective representative since the ratio of its second to its first entry is nonreal.

For the upper bound, $M_1=\sum u_j$. Write $u_j=v_{j+1}-v_j$ cyclically with $v_0=0$. This parametrizes the entire $M_1=0$ hyperplane linearly and bijectively by $v_1,\ldots,v_5$. In degree 15 take the rows given by multiplying each $M_j$, $2\le j\le6$, by **all** monomials of degree $15-j$ in these five variables. There are $\binom{19}4=3876$ columns in the full degree-15 monomial basis. The rational matrix has entries integral at the prime 101. The [exact check](rank15.cpp) gives the following cumulative row counts and ranks modulo 101:

| through $j$ | rows | rank |
|---:|---:|---:|
| 2 | 2380 | 2380 |
| 3 | 4200 | 3199 |
| 4 | 5565 | 3564 |
| 5 | 6566 | 3756 |
| 6 | 7281 | 3874 |

A nonvanishing minor modulo 101 is nonvanishing over the rationals and hence over $\mathbb C$. The row annihilator therefore has dimension at most two over $\mathbb C$. At each common projective zero, fixing any representative gives an evaluation functional in this annihilator. Any three distinct projective points give three independent such functionals: to separate one from the others, take one linear form vanishing at each other point but not the chosen one, multiply the two forms, and multiply further by the thirteenth power of a linear form nonzero at the chosen point. The resulting degree-15 form vanishes at just the required two of the three points. Thus no third common projective zero exists. This argument bounds the number of distinct complex directions; no conclusion about scheme structure is needed. $\square$

## Reproduction and arithmetic

Run with standard C++17, with assertions enabled:

~~~sh
g++ -O3 -std=c++17 -o rank15 rank15.cpp
./rank15 | diff - replay.txt
~~~

The program does not copy an expanded moment table. It constructs the right side from two binomial series with successive multiplier $(2j-1)/(2j)$ times the respective input variable. It recovers the left series one coefficient at a time using
$$
 2\cos(\pi/3+B/\sqrt3)=1-B-B^2/6+B^3/18+B^4/216-B^5/1080-B^6/19440+O(B^7).
$$
At step $j$ the linear term is the only one involving the unknown coefficient. All divisions here are by units modulo 101. Each monomial has its five exponents packed in five-bit lanes: the largest total degree is 15, so tag multiplication by integer addition causes neither lane carry nor overflow. The recursion for monomials independently ranges the last exponent from zero through the remaining degree, recursing on the others. Every nonzero row is reduced from the highest column down against retained pivots with leading coefficient one; the first previously unused pivot is normalized and retained. Field entries are between 0 and 100; products plus an entry are at most 10100 and computed in ordinary signed integers before reduction. The output is [recorded here](replay.txt). The analytic closure, reconstruction, Rolle argument and lower construction are separate from this finite certificate.
