# Arbitrary real translates below the square-root threshold

**28 December 2026 · Proposed proof for independent review**

[Plane guide](README.md) · [Rational translates](parabola.md) · [Field cosets](field-cosets.md) · [Checks](check_real_shifts.py) · [Output](real-shifts-results.txt)

## 1. Statement

Fix $0<\epsilon,\delta<1$. Let $[M]=\{0,\ldots,M-1\}$ and
$$
        P\subset\bigcup_{j=1}^m(a_j+[M]^2),\qquad
        a_j\in\mathbb R^2,\qquad
        n=|P|\ge\max(2,\delta m M^2),\qquad m\le M^{2-\epsilon}.
$$
A common similarity is allowed. No conditions are imposed on the shifts or overlaps. With $D_x(P)$ the number of positive distances from $x$ to $P$, we propose
$$
                   \sum_{x\in P} D_x(P)\gg_{\epsilon,\delta}
                                   n^2/\sqrt{\log(2n)}.                    \tag{1}
$$
In terms of $n$ the allowed range includes $m\le n^{1/2-\eta}$ for any fixed $\eta>0$, with constants allowed to depend on $\eta$. This follows from $n\le mM^2$, adjusting $\epsilon$.

In fact for every fixed $\gamma>0$ we propose the stronger implication
$$
 \#\{(x,y)\in P^2:y-x\notin\mathbb Q(i)\}\ge\gamma n^2
                   \quad\Longrightarrow\quad
           \sum_{x\in P} D_x(P)\gg_{\epsilon,\delta,\gamma}n^2.            \tag{2}
$$
We identify the plane with $\mathbb C$ in grid coordinates. Call the pairs counted in (2) crossing arms.

For (2) we use the local conic argument in [Rational translates §§2–3](parabola.md) (RT) and the line count of [Field cosets §3](field-cosets.md) (FC) as internal proof candidates. The remaining ingredient is a count of rotations over number fields of degree at most eight. It uses only elementary ideal arithmetic and the freedom to discard a small fixed fraction of all arms. For (1) we will then apply the full RT result, including its further dependencies on [Translated squares](translated-squares.md), [Shift heights](shift-heights.md) and the grid arguments.

## 2. Two families of crossing arms

Assign each point to one piece. All estimates below are for sufficiently large $M$. Write $d=y-x$ for the displacement of an arm. Fix a sufficiently large absolute $B$. Use the following condition on $d=d_1+i d_2$.

* $F=\mathbb Q(d_1,d_2)\subset\mathbb R$ has degree at most four.
* Some integer $1\le l\le M^B$ makes $ld_1,ld_2$ algebraic integers. At every embedding $\sigma:F\hookrightarrow\mathbb C$, both $|\sigma(d_j)|$ are at most $M^B$.

Call this condition (A). A crossing arm satisfying (A) has $2\le[F:\mathbb Q]\le4$. We can separate the arms satisfying (A) from those failing it at a cost of at most two groups per pin and length. Our aim is a further bounded grouping and deletion of at most $\gamma n^2/2$ arms so that **every remaining comparison in a group** has
$$
                    z-x=u(y-x),\qquad u\in\mathbb Q(i).                    \tag{3}
$$
A comparison means a pair of equal-length arms from the same pin.

### Arms failing (A)

Apply the deletion argument of RT §§2–3 at each pin restricted to the crossing arms failing (A). We explain why this part of RT survives without rationality. There, small rational data have height $M^{O(1)}$ with absolute exponents. Directions on the solution planes and the linear systems from differences of matches only involve these small rational data.

If a parameter solves a nonzero polynomial over $\mathbb Q$ of degree at most four with small rational coefficients, it generates a field of degree at most four, with all conjugates polynomially bounded by the root bound. The leading coefficient after clearing denominators multiplies it into an algebraic integer. Polynomial expressions of bounded degree in it with small rational coefficients have these same properties, enlarging absolute exponents. Bounds at every embedding descend to any subfield containing the expressions by extension of embeddings.

* At affine rank four both displacements have small rational coordinates, impossible. At rank three a nonidentity for the norm relation would give just such a polynomial of degree at most two in the parameter $t$, with all the displacement coordinates rational affine expressions in $t$. This forces (A). Hence the two rational isometries in RT suffice.
* On a plane with rank-two quadratic part, the three affinely independent solutions determine all lower coefficients from the rational quadratic part. The conic and line arguments therefore apply unchanged.
* In the rank-one case use RT (4)–(5). The fixed offset coordinates in the first basis, $(L,T)$, satisfy $L=A T^2+F_1 T+G$ with small rational coefficients. Any nonzero polynomial of degree at most four in $T$ used to compare two bases or two triples of coefficients would give (A) for the first arm. Indeed the basis vectors themselves are small rationals and the target index is integral of size $O(M)$. That arm also fails (A), whichever orientation was chosen. Thus all first directions are parallel and the common rational square test RT (6) applies. The derivation of the small linear terms at each match uses differences of grid indices and remains valid.

These are all the places that need control on the unknown parameters. Take $B$ above the fixed exponents in these arguments. As in RT (2), for $\sigma=\epsilon/2$ we can delete
$$
                  O_\epsilon(m^2 M^\sigma+m M^{1+\sigma})=o(n)
$$
arms per pin, leaving every comparison on rational orthogonal maps. Split each such group by determinant sign of a map from a fixed reference arm. Ratios within parts are direct, giving (3).

## 3. Identifying the field from the length

For the rest of the reduction we use crossing arms satisfying (A). Fix a pin and a target piece, and put $a=a_j-x=a_1'+i a_2'$. Every displacement to that piece is $d=a+v$ with $v\in[M]^2$. Thus $F=\mathbb Q(a_1',a_2')$ is fixed for this piece at this pin. If there is any arm under consideration, then both $a'_s$ have the same denominator and embedding bounds as in (A), with $B$ enlarged by one.

For all but $O(M)$ targets in the piece we have
$$
                            F=\mathbb Q(d\bar d).                           \tag{4}
$$
Indeed if the element $d\bar d$ generates a proper subfield, two different embeddings of $F$ agree on it. The difference of their values on
$$
              (a_1')^2+(a_2')^2+2a'_1 v_1+2a'_2 v_2+v_1^2+v_2^2
$$
is a nonconstant affine function of the two indices since $a'_1,a'_2$ generate $F$. Its zero set in the grid has size at most $M$. There are at most six pairs of embeddings. Delete these exceptions for a total of $O(mM)=o(n)$ at the pin.

From now on each group at a pin and squared length $s>0$ has a common field
$$
                         K=\mathbb Q(s)(i)=F(i),\qquad [K:\mathbb Q]\le8 .
$$
Conjugation over $F$ is denoted by an overbar. No normality or total reality of $F$ is needed. At every embedding of $K$ the absolute value of $d$ lies between $M^{-C}$ and $M^C$ for a fixed $C$. The upper bound follows from (A) and the lower bound follows by taking the nonzero integral norm after clearing denominators. In the full ring of integers of $K$, the numerator and denominator ideals of the fractional ideal $(d)$ both have norm at most $M^C$ after increasing $C$.

## 4. Keeping few possible ideal factors

Let $v_{\mathfrak p}$ denote the normalized additive valuation at a prime ideal $\mathfrak p$ of $K$, with integer values and $v_{\mathfrak p}(p)=e_{\mathfrak p}$ the ramification index over $p$. Use $\mathrm N$ for ideal norm. Fix
$$
                \kappa=\epsilon/10,\qquad X=M^\theta
$$
with $\theta>0$ sufficiently small in terms of $\epsilon,\delta,\gamma$. At the fixed pin and piece the negative parts of all valuations of $d$ are fixed. Indeed $v$ is a Gaussian integer. At any $\mathfrak p$ with $a$ integral locally, the condition $v_{\mathfrak p}(a+v)\ge j$ for $j\ge1$ restricts $v_1$ for fixed $v_2$ to at most one residue modulo $p^{\lceil j/e_{\mathfrak p}\rceil}$ by subtraction. Thus its fraction in the full box is
$$
                       O(p^{-\lceil j/e_{\mathfrak p}\rceil}+1/M).          \tag{5}
$$

### Large rational primes

At $p>X$ remove arms with opposite strictly nonzero signs at $\mathfrak p,\bar{\mathfrak p}$ over $p$. Only $O_C(1/\theta)$ prime ideals can have negative order there by the denominator norm bound. Hence by (5) with $j=1$ on the opposite side this costs $o(M^2)$ per piece, or $o(n)$ per pin.

For the remaining arms the sum of orders at $\mathfrak p,\bar{\mathfrak p}$ equals $v_{\mathfrak p}(s)$. It determines their weak sign and forces both to vanish for zero sum. For a prime fixed by conjugation the unique order is half the sum. As the numerator and denominator ideals of $(s)$ have norms at most $M^{2C}$, only boundedly many allocations at all $p>X$ together can occur for this length. Indeed the sum of the absolute orders of $(s)$ there is at most $4C/\theta$. Refine the groups by these allocations.

### Small rational primes

Keep only the arms for which
$$
         \sum_{p\le X}\sum_{\mathfrak p\mid p}
              (v_{\mathfrak p}(d))_+ \log\mathrm N\mathfrak p
                          \le \kappa\log M.                               \tag{6}
$$
In the full box at each piece, count only the arms under consideration, giving the other indices value zero. Sum (5) for $1\le j\le C\log M/\log p$. The mean of the left side is at most
$$
             O\left(\sum_{p\le X}\frac{\log p}{p}\right)
                            +O_C(X\log M/M)
                 \le C_1\theta\log M+o(1)
$$
for $\theta<1/2$. Here the number of primes above $p$, the ramification indices and the residue degrees are all at most eight. The rational prime estimate is the elementary Chebyshev bound with partial summation. Markov gives a loss at most $\gamma n/4$ per pin at large $M$ by choosing $\theta$ sufficiently small. The threshold is a fixed fraction of $\log M$. No lower sieve estimate or uniform prime distribution for variable fields is needed.

## 5. Counting rotations outside the Gaussian field

Fix a pin and two ordered target pieces. Suppose there is a comparison of the retained arms satisfying (A) in one of the groups. The field $K$ is now fixed for **all** such comparisons by §3, since each piece at this pin has a fixed field and they coincide by (4). Their lengths may vary.

For $d=y-x$, $d'=z-x$ write $u=d'/d\in K$. At all primes above $X$ in the sense of §4 its order is zero by the grouping. Through $X$ the negative parts for the two displacements are prescribed by the pieces, while each positive part is an integral ideal of norm at most $M^\kappa$. The count of integral ideals of norm at most $T$ is at most
$$
                T^2\sum_{\mathfrak a\ne0}(\mathrm N\mathfrak a)^{-2}
                    \le T^2\zeta(2)^8
$$
by unique factorization of ideals and the Euler products. Thus there are $O(M^{4\kappa})$ possible principal fractional ideals $(u)$.

For each ideal there are only $O_C((1+\log M)^8)$ possible generators under the embedding bounds of §3. Indeed partition the log absolute values at the embeddings into unit intervals within $[-2C\log M,2C\log M]$. Two choices in one box have ratio a unit whose conjugates all have modulus at most $\exp(1)$. There are absolutely boundedly many such algebraic integers of degree at most eight, since their monic minimal polynomials have bounded integer coefficients by elementary symmetric functions. This bound allows infinite unit groups and is uniform in $K$.

If $u\notin\mathbb Q(i)$, this fixed rotation costs **at most one** ordered pair for these two pieces. Subtracting two solutions gives $u(v_1-v_2)=w_1-w_2$ with Gaussian integer indices. Any nonzero difference would give a Gaussian rational rotation. Thus we can remove first arms of all comparisons failing (3) in this family at cost
$$
         O_C\left(m^2 M^{4\kappa}(1+\log M)^8\right)
                      =o(n)
$$
at the pin since $4\kappa<\epsilon$. Neither the field nor the large-prime allocation list has been summed over the possible radii. The ideal of the **ratio** has no large-prime part.

## 6. Conclusion and checks

Together these deletions leave at least $\gamma n^2/2$ crossing arms in a bounded number of groups per pin and length, counting the two families separately. Every within-group comparison satisfies (3). By FC §3 the number of ordered comparisons of this kind, including diagonals, is $O(n^2)$. Indeed the $\mathbb Q(i)$-line determined by a crossing arm has at most one site in each piece, so contains at most $m\le\sqrt n$ sites for large $M$. The complex incidence estimate there gives $O(n^2/t^3)$ lines of richness in $[t,2t)$ up to $\sqrt n$ and the planar bisector bound gives $O(t^{7/3})$ triples per line. Sum dyadically and use Cauchy–Schwarz on the group sizes. This proves (2).

If fewer than $n^2/2$ arms are crossing, the sum of the squared populations of the cosets of $\mathbb Q(i)$ is at least $n^2/2$. Hence one coset has at least $n/2$ sites. Each piece meeting that coset lies entirely in it. Translating a site to zero gives rational shifts and density at least $\delta/2$ in the sense of RT, which yields (1). Otherwise use (2) with $\gamma=1/2$. Bounded $M$ costs only a change of constant.

In particular, suppose a sequence of arbitrary planar sets has $\sum_x D_x(P)=o(n^2/\sqrt{\log(2n)})$. For any fixed $C,\eta>0$, every cover by $m\le n^{1/2-\eta}$ translates of one integer square with $mM^2\le Cn$, up to a common similarity, captures only $o(n)$ sites. Indeed on any subsequence capturing a positive fraction we can apply (1) to those sites with slightly smaller $\eta$. The conclusion also applies under failure of the sharp maximum-pin order. For sets satisfying the original hypotheses every fixed positive fraction inherits (1), yielding the almost-all-pins and fixed tree consequences of [Graph assembly](../pin-scales/graphs.md).

The proof asks for the same square lattice on all pieces up to one common similarity. The next question is whether one may vary the step matrices, even among integer similarities of polynomial height. The argument does not resolve unrestricted [Erdős 604](https://www.erdosproblems.com/604).

Run [the finite examples](check_real_shifts.py) and compare to [the saved output](real-shifts-results.txt), together with the checks for RT and [Translated squares](translated-squares.md). The examples test the algebraic reductions and counting arguments on finite inputs. They do not certify the estimates in the limit, the incidence or ideal-theoretic inputs, or the earlier proofs.
