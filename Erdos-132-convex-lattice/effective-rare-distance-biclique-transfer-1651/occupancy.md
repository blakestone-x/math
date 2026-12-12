# Explicit crossings and degree-two occupancy bounds

Use the notation of [the transfer theorem](theorem.md). We assume $n\ge2^{1240}$ and at most $n/128$ rare distances, so the number of distinct distances including zero is at most $n$. In particular the energy of all ordered pairs from one $h$-point set to another $h$-point set in $A$ (the number of ordered comparisons of equal distances) is at least $h^4/n$.

## 1. Crossings

For $a$ points and $b$ distinct lines, circles of one common positive radius, **or** translates of one graph with strictly monotone derivative on an interval, the respective incidence bounds are
$$
I\le 16\big((ab)^{2/3}+a+b\big).
\tag{A1}
$$
In each family two distinct points lie on at most two curves, and two curves meet at most twice. For the last family both follow by strict monotonicity of $f(u+t)-f(u)$ for fixed nonzero $t$ on its domain. As in [batch 1640, incidences §1](../rare-distance-quarter-power-growth-1640/incidences.md), joining consecutive incident points and retaining one edge per pair gives a simple graph on $a$ vertices with $e\ge(I-b)/2$ edges and crossing number at most $b^2$. Each circle is traversed as one ordered path, without closing the cycle. Multiple intersections away from vertices can be separated with at most one crossing per pair of arcs; at vertices use radial connections.

For clarity, if $e\ge6a>0$ the crossing number is at least $e^3/(72a^2)$. In a crossing-minimal drawing adjacent edges need not cross (swap and smooth at a crossing from the common endpoint). Keep vertices independently with probability $p=6a/e$. A planar simple graph has at most three times as many edges as vertices, so deleting one edge per crossing gives $p^4\operatorname{cr}\ge p^2 e-3pa$ in expectation. This proves the stated lower bound and (A1); the small and empty cases are immediate.

To see (2) of the transfer theorem for $M=J^{3/2}$, let the two part sizes be $a,b\ge2$. Each is at most $2J^2$ by fixing two centers in the other part. If either is below $64J$, we are done. Otherwise apply (A1) to each length separately:
$$
ab\le16J((ab)^{2/3}+a+b)\le16J(ab)^{2/3}+ab/2,
$$
so $ab\le2^{15}J^3$.

## 2. Explicit conic estimates

The following are special cases of [Pach and de Zeeuw, Theorems 1.1–1.2](https://arxiv.org/pdf/1308.0177#page=2), for which we supply evaluated bounds.

* A noncircular irreducible conic contains at most $R=2^{16}n^{3/4}$ sites of $A$.
* Two nonconcentric circles of positive radius cannot both contain more than $R$ sites of $A$.

For the first claim take both source and target conic to be the same noncircular conic. Empty and singleton real loci are immediate. For the second use the two different circles. Assume each has more than $R$ sites. We shall retain $h>R/8$ sites $X$ on the source and as many $Y$ on the target (with $X=Y$ for the single-conic case).

### Choosing sites

Use orthonormal coordinates. By diagonalizing the quadratic and translating, the infinite irreducible noncircular cases are an ellipse with distinct semiaxes, a hyperbola or a parabola. For the first two use $x^2/a^2\pm y^2/b^2=1$ with $a,b>0$; for the parabola use $y=c x^2$, $c\ne0$. Omit a possible single point missed by the rational parametrization below. Forbid pairs whose chord is parallel to either coordinate axis or perpendicular to an asymptote (in the hyperbola case). Also forbid antipodal pairs on the centered conics. Each fixed direction forbids at most one partner of each site, since every line has at most two intersections. Thus the forbidden graph has maximum degree at most five and greedy selection retains at least a sixth.

No two distinct retained sites are taken to one another by an isometry of the conic. In the centered cases the center must be fixed (a nonzero translation cannot preserve such a conic: iterating would put a whole line on it). An orthogonal automorphism then preserves the quadratic form and its two distinct eigendirections, hence only the coordinate signs can change. Indeed a homogeneous quadratic vanishing on this conic is zero, by the infinitely many directions. For the parabola, substitution of $(t,ct^2)$ in a transformed equation shows from the fourth-degree coefficient that the vertical direction is preserved up to sign, and comparison of the quadratic, linear and constant coefficients leaves only reflection in the vertical axis or the identity.

For two circles omit the possible missing point of the parametrization and each opposite center if present. On each circle forbid pairs collinear with the opposite center, and pairs at equal distances from it. Since the centers differ, each condition forbids at most one partner per remaining point. Again choose greedily, retaining at least a third. These deletions allow the claimed common $h>R/8$ in both cases.

### Intersections including the dual condition

For each ordered pair $p\ne q$ of sites in $X$ consider the locus on the product of two copies of the target conic $C$ defined by
$$
|x-p|^2=|y-q|^2.
\tag{A2}
$$
We show that two distinct labels $(p,q),(p',q')$ have at most 32 common points $(x,y)$ **on the whole product**. Consequently the same bound holds for labels in $Y$ with source and target interchanged. The latter is the bound on the number of labels passing through two different product sites $(x,y),(x',y')$ with $x\ne y,\ x'\ne y'$.

If just one pin agrees, one variable lies on a perpendicular bisector (at most two choices) and the other on a fixed circle (at most four choices). Here and below, distance to a pin is nonconstant on the opposite conic: either the conic is not a circle or the pin is not its center. A fixed squared distance cuts at most four points by substituting the degree-two rational parametrization below, or by the elementary conic intersection bound. For the possible omitted parameter point one may use the homogeneous parameter at infinity; the resulting nonzero binary form has degree at most four.

Otherwise project $x$ onto the unit vector in direction $p'-p$ and $y$ onto that in direction $q'-q$, with coordinates $t$ and $s$. Subtracting (A2) for the two labels gives $s=\alpha t+\beta$ with $\alpha\ne0$. In the two orthonormal frames write the perpendicular coordinates of the conic points as
$$
x_\perp=L(t)+u,\quad u^2=Q(t),\qquad
y_\perp=N(s)+v,\quad v^2=Q_1(s)=:Q_2(t).
$$
Here $L,N$ are affine and $Q,Q_2$ are nonconstant squarefree polynomials of degree at most two. Indeed the coefficient of the perpendicular square is nonzero: the perpendicular direction cannot be an asymptote direction of a hyperbola or the axis of the parabola, by the forbidden chords. Complete the square. Constant or repeated-root radicands would give only lines, an empty locus or a singleton, contrary to the conic choice.

Substitution in (A2) yields
$$
P(t)+U(t)u+V(t)v=0,
\quad \deg P\le2,\quad \deg U,\deg V\le1 .
$$
Neither $U=2(L-p_\perp)$ nor $V=-2(N-q_\perp)$ (with $s$ substituted) is the zero polynomial. For a noncircle, a zero slope of $L$ or $N$ would make the projection direction an eigendirection of the quadratic part, forbidden. For circles the vanishing would put the corresponding chord line of the pins through the target center, forbidden as well.

The required polynomial in $t$ is
$$
\big(P^2+U^2 Q-V^2 Q_2\big)^2-4P^2 U^2 Q.
\tag{A3}
$$
If nonzero, its degree at most eight gives the bound of 32 (at most four sign choices). If identically zero then $P=0$, since $Q$ is nonsquare in $\mathbb R(t)$ and $U\ne0$. Next $U^2Q=V^2Q_2$ forces $Q_2$ proportional to $Q$ by squarefreeness and $U/V$ a nonzero constant. Thus $s=\alpha t+\beta,\ v=-(U/V)u$ defines an invertible affine map $T$ taking $C$ onto $C$ and satisfying
$$
|x-p|=|Tx-q|\quad\text{for every }x\in C.
$$
The constant ratio is used even at zeros of $V$.

For the single conic, $p\in C$, so $Tp=q$. If $M_0$ is the linear part of $T$, the homogeneous quadratic $|M_0 z|^2-|z|^2$ vanishes for $z=x-p$ in infinitely many directions. It is zero, and the resulting isometry contradicts the site selection since $p\ne q$. For a circle, any affine automorphism fixes its center and is orthogonal about that center by preservation of all radius vectors. Then $Tp=q$ as well, since two distinct pins cannot be equidistant from every point of a circle. The opposite radii of $p,q$ would agree, again forbidden. This proves both intersection bounds.

### Counting equal lengths

The parametrizations, with the same sign convention as above, are
$$
\left(a\frac{1\mp t^2}{1\pm t^2},\frac{2bt}{1\pm t^2}\right),
\qquad (t,ct^2).
$$
Here each paired sign uses the upper option for the ellipse and the lower for the hyperbola. The first parametrization includes the circle ($a=b$, upper sign); translate and rotate as necessary. The only missed point for a centered conic is $(-a,0)$; finite poles are omitted. Each parameter is injective, and squared distance to a pin is a nonconstant rational function with numerator and denominator of degree at most four. Its derivative has a nonzero numerator of degree at most seven. Cutting at the at most two poles and at most seven critical parameters gives at most ten open intervals of strict monotonicity. On each product of such intervals (A2) is a single simple graph on an interval, or empty. For one label there are at most 56 exceptional incident sites with a critical parameter in one coordinate, since each of at most seven choices in either coordinate allows at most four choices in the other.

Draw consecutive incidence edges in the parameter plane for each of the at most 100 graphs per label, using only product sites $(x,y)\in Y^2$ with $x\ne y$. Distinct arms within a label have disjoint open parameter rectangles. No drawn edge can pass through another such vertex without a subdivision there. The dual intersection bound gives multiplicity at most 32. Keeping one edge per pair produces a simple graph on at most $h^2$ vertices with crossing number at most $16h^4$ by the first intersection bound and the same local separation as in §1. In particular
$$
e\le\max(6h^2,(72\cdot16)^{1/3}h^{8/3}).
$$
Restoring multiplicities, path endpoints, critical incidences and the diagonals $p=q$ or $x=y$ gives at most
$$
32e+156h^2+8h^2\le2^{11}h^{8/3}
$$
equal-length comparisons. For each diagonal, fixing the equal pin and one opposite point gives at most four choices for the remaining point. Comparing with $h^4/n$ yields $h\le (2^{11}n)^{3/4}<R/8$, a contradiction.

## 3. Removing heavy circles simultaneously

Every circle has at most $2^{16}n^{5/6}$ sites by [batch 1596, §2](../effective-normalized-frames-and-ring-energy-1596/theorem.md) with $Q=n^{1/6}/2^{16}$ and $K=\lfloor n/128\rfloor$. By §2 the circles with more than $R$ sites are all concentric. They form a finite family since three distinct sites on a circle determine it. Write $a_i$ for their occupancies and $h=\sum_i a_i$ for the size of their union. Assume $h>0$.

As in [batch 1640, incidences §2](../rare-distance-quarter-power-growth-1640/incidences.md), compare pairs of sites on ordered shell pairs. For matching radius multisets the comparisons cost at most $4\cdot 2^{16} n^{5/6}h^2$: choose the first pair, one of two orders, then a site on the smaller second shell and at most two partners. For unmatched multisets with ordered radii $a,b,c,d$ the comparison in angular variables $x,y,z,t\in[0,2\pi)$ is
$$
\cos v=\alpha\cos u+\beta,\qquad u=x-y,\quad v=z-t,\quad
\alpha=ab/(cd)>0,\quad \beta=(c^2+d^2-a^2-b^2)/(2cd).
$$
Here $(\alpha,\beta)\ne(1,0)$. On $(-2\pi,2\pi)$ cut $u$ at multiples of $\pi$, at $\alpha\cos u+\beta=\pm1$, and at the zeros of
$$
-\alpha\beta\cos^2u+(1-\alpha^2-\beta^2)\cos u-\alpha\beta ,
$$
the nonidentically zero numerator of $v''\sin^3 v/\alpha$ on inverse-cosine branches. There are at most $3+4\cdot4=19$ cuts. Over the resulting intervals and cuts there are at most 80 strictly curved graphs with monotone derivative and at most 76 single points. For shell indices $i,j,l,s$ apply (A1) to the $a_i a_l$ points $(x,z)$ and $a_j a_s$ translates by $(y,t)$ of each graph. Each single point costs at most $a_j a_s$ incidences. Thus the total unmatched cost is at most
$$
2^{12}\left(\left(\sum_i a_i^{2/3}\right)^4+2k^2 h^2\right)
\le 2^{12}h^4\left(R^{-4/3}+2R^{-2}\right)
\le h^4/(2n),
$$
where $k$ is the number of heavy shells. Consequently $h^4/(2n)\le 2^{18}n^{5/6}h^2$, or $h\le2^{10}n^{11/12}$.
