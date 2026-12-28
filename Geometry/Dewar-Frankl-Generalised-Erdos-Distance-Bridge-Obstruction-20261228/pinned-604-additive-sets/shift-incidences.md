# Translates of the same square lattice and incidences among the shifts

**28 December 2026 · Proposed proof for independent review**

[Project](../README.md) · [Different step lattices](cross-grids.md) · [Exact checks](check_shift_incidences.py) · [Output](shift-incidences-results.txt)

## 1. Result

Suppose $P$ consists of $n$ points in a union of $m$ translates $a_i+[M]^2$ of the same integer square, up to a common similarity. Here $[M]=\{0,\ldots,M-1\}$. Suppose
$$
                   a_i-a_j\notin\mathbb Q^2\qquad(i\ne j).                    \tag{1}
$$
No size, height, separation or algebraicity condition on the shifts is required. Call an arm $(x,y)$ external if its endpoints belong to different translates. For $m\le M$ we propose
$$
 \#\{(x,y,z)\in P^3:(x,y)\ {\rm external},\ |y-x|=|z-x|\}
        = O(m^2 M^4)+O_\sigma(m^3 M^{3+\sigma})\qquad(\sigma>0).               \tag{2}
$$
In the first term the constant is absolute. Section 4 gives a version with repeated shifts modulo $\mathbb Q^2$. The proof works for arbitrary thinning of the individual squares.

In particular let $n\ge\delta mM^2$, $m\le n^{1/3-\epsilon}$, with fixed $\delta,\epsilon>0$. If there are $\gg n^2$ external arms, the sum of the positive distance counts $D_x(P)$ satisfies
$$
                              \sum_xD_x(P)\gg n^2.                           \tag{3}
$$
Indeed $m/M\le n^{-3\epsilon/2}$ and $M\ll_\delta\sqrt n$, so the second term is $o(n^2)$ on choosing $\sigma$ small enough. Apply Cauchy–Schwarz to the number of external arms per pin and length. The same argument works for any positive proportion of arms that are external. When $m$ tends to infinity the internal arms have count at most $nM^2=o(n^2)$, and (3) holds on every fixed positive fraction with an adjusted constant. Consequently all but an arbitrarily small fixed fraction of pins see a linear number of distances, with a corresponding constant. For bounded $m$ the sharp $n^2/\sqrt{\log(2n)}$ scale follows in any case by the [dense square estimate](../pin-scales/crt-pins.md) on a largest piece.

This addresses a different case of the grid decomposition question in [Cross grids](cross-grids.md). All step lattices here have identical rational spans. The main point is to retain multiplicities when rotations of many different denominators can match the shifts. A count of possible rotations on each arm separately would lose a logarithm. We use the [complex Szemerédi–Trotter theorem of Tóth](https://arxiv.org/abs/math/0305283) on the shifts, after projecting away the common lattice.

## 2. Equal distances that do not come from rational isometries

Fix the three pieces of $x,y,z$ in that order, indexed by $i,j,k$ with $i\ne j$. Put $a=a_j-a_i$, $b=a_k-a_i$. The equation for the two displacements is
$$
             |a+v|^2=|b+w|^2,\qquad v,w\in\mathbb Z^2\cap[-M,M]^2.           \tag{4}
$$
We claim that all but $O_\sigma(M^{1+\sigma})$ solutions satisfy
$$
                    b+w=U(a+v)\quad\text{for some } U\in O(2,\mathbb Q).     \tag{5}
$$
The matrix may depend on the solution. All estimates are uniform even when the coefficients in (4) have arbitrarily large rational height.

We first give the elementary conic bound used below. A real irreducible conic with rational coefficients, nonsingular projective closure and nondegenerate homogeneous quadratic part has $O_\sigma(M^\sigma)$ integer points in $[-C M,C M]^2$ for fixed $C$. With fewer than five points this is immediate. Otherwise five distinct points determine the conic up to scalar by Bézout, so minors supply integer coefficients bounded by $M^{O(1)}$ up to fixed factors. Translate to its rational center, diagonalize by rational completion of a square, and clear denominators. These operations involve only boundedly many rational arithmetic operations with nonzero divisors. A nonzero square coefficient is available after interchanging variables or replacing a basis vector by their sum. In particular an injective affine substitution sends all these points to integer solutions of
$$
                            X^2-dY^2=c
$$
with $cd\ne0$ and all quantities of size $M^{O(1)}$ up to fixed factors. For example after centering one can first take a common denominator for the variables, obtaining $A r^2+B rs+C' s^2=E$ with integer variables and $A\ne0$. Multiply by $4A$ to use $X=2Ar+Bs,\ Y=s,\ d=B^2-4AC'$. Nonsingularity ensures $E\ne0$.

If $d$ is a square the divisor bound suffices. Otherwise the principal ideal of $X+\sqrt d\,Y$ in the full quadratic ring divides $(c)$, giving at most $\tau(|c|)^4$ possibilities by prime ideal factorization, where $\tau$ counts positive divisors. Elements generating the same ideal differ by a unit. In the imaginary case there are at most six units. In the real case the absolute value at either embedding lies between $M^{-O(1)}$ and $M^{O(1)}$ up to constants, by the integral nonzero norm and the other embedding's bound. Distinct absolute values in the same ideal differ by a factor at least $(1+\sqrt5)/2$. This follows from the integral trace and norm $\pm1$ of a real quadratic unit. Equal absolute values cost at most a sign. Thus there are at most $O(\log(2M))$ choices per ideal. The elementary divisor estimate proves the claimed bound, absorbing logarithms by reducing $\sigma$.

### Slicing the equations

Expand (4) over a rational basis of its coefficients including 1. The coefficient of 1 gives a rational quadratic equation with quadratic part $|v|^2-|w|^2$. Every other coefficient gives an affine rational equation. Since $a\notin\mathbb Q^2$, one such equation is
$$
                          \alpha\cdot v-\beta\cdot w=c_0,\qquad \alpha\ne0.
$$
If $\beta=0$, at most $O(M)$ values of $v$ are available and the rational quadratic in $w$ is a circle, possibly empty or a singleton. The conic bound suffices.

Otherwise put $B=|\beta|^2$, $\beta^\perp=(-\beta_2,\beta_1)$, so that
$$
       w=\frac{(\alpha\cdot v-c_0)\beta+s\beta^\perp}{B}.
$$
Use the rational quadratic equation, multiply by $B$ and complete the square in $s$. The result has form
$$
              (s+s_0)^2=H(v),\qquad H_2(v)=B|v|^2-(\alpha\cdot v)^2,       \tag{6}
$$
with rational coefficients and homogeneous part $H_2\ne0$. Select $d_0$ among $(1,0),(0,1),(1,1)$ with $H_2(d_0)\ne0$ and complete to a unimodular basis $(d_0,d_1)$ with bounded entries. Write $v=t d_0+r d_1$. Both integer coordinates are $O(M)$.

If the discriminant in $t$ of $H(t d_0+r d_1)$ is a nonzero polynomial in $r$, it has at most two roots. For every other $r$, (6) is a conic in $t,s$ with nonsingular projective closure and nondegenerate homogeneous part. Use $t$ and one integer coordinate of $w$ with nonzero coefficient of $s$ in the displayed parametrization as variables. This is an invertible affine rational substitution on the slice, preserving the required properties. It avoids any bound on the size of the auxiliary variable $s$. The conic estimate gives $O_\sigma(M^\sigma)$ solutions per slice. At exceptional $r$ use at most two choices for $s$ per $t$.

If the discriminant vanishes identically, completion of the square in $t$ gives
$$
                H(v)=H_2(d_0)(t+\lambda r+\mu)^2,\qquad
                                  \lambda,\mu\in\mathbb Q .
$$
If the nonzero multiplier is not a rational square, rational solutions require $t+\lambda r+\mu=0$ and $s+s_0=0$, giving $O(M)$ possibilities. Otherwise there are two rational affine maps $w=P(v)$ to check. Unless (4) holds identically on the map, its nonzero polynomial of degree at most two gives $O(M)$ zeros in the box. For an identity write $b+P(v)=U(a+v)+c$. Comparing quadratic and linear coefficients gives $U^TU=I$ and $U^Tc=0$, hence $c=0$. The linear part $U$ is rational, proving (5).

Each exceptional displacement pair costs at most $M^2$ possible pins. Summing over the three indices gives the second term in (2).

## 3. Summing the rational isometries

Identify the real plane with $\mathbb C$. A matrix in (5) acts by $z\mapsto uz$ or $z\mapsto u\bar z$, where $u\in\mathbb Q(i)$ and $|u|=1$. Write $u=\alpha/\beta$ in coprime Gaussian integers and $q=|\beta|^2$. The numerator is a unit times $\bar\beta$, by unique factorization and equality of norms. In particular there are $O(D)$ possible multipliers with $D\le q<2D$.

Fix the indices, a matrix and an actual pin $x$. If a choice of $y$ is feasible then $z$ is determined. Any two choices of $y$ differ by a Gaussian integer that is mapped to a Gaussian integer by the matrix. Thus their difference lies in $(\beta)$ or $(\bar\beta)$ according to orientation. The spacing $\sqrt q$ gives at most $O(1+M^2/q)$ choices in the first target square.

It remains to bound how many triples of indices can use the matrix. On the rational span of 1 and all the real coordinates of the $a_i$, take a $\mathbb Q$-linear function $\lambda$ into $\mathbb R$ with kernel exactly $\mathbb Q$. For example extend 1 to a basis, send 1 to zero and send the other basis elements to rationally independent reals. Apply the same function to both coordinates and denote the resulting complex points by $c_i$. They are distinct by (1). Rational matrices commute with this projection, so a necessary condition for (5) is
$$
           c_k=c_i+u(c_j-c_i)\qquad\text{or}\qquad
           c_k=c_i+u\overline{(c_j-c_i)}.                                  \tag{7}
$$
Since $i\ne j$, each triple of indices permits at most one $u$ per orientation. In particular all $q>M^2$ together cost $O(m^3 M^2)$ triples of sites.

For a dyadic $D\le M^2$, use the point set of pairs $(u,c_k)$ in $\mathbb C^2$ with $D\le q<2D$ and the lines
$$
                  Z=c_i+T(c_j-c_i),\qquad i\ne j,
$$
in coordinates $(T,Z)$. The lines are distinct by their intercepts and slopes. The same holds with the slopes conjugated, counted separately. By Tóth's theorem the total number of solutions of (7) in this band is
$$
             O\big((mD\cdot m^2)^{2/3}+mD+m^2\big)
                    =O(m^2 D^{2/3}+m D+m^2).
$$
Each costs at most $O(M^4/D)$ triples of sites by the spacing bound including the pin choices. Summation over dyadic $D$ costs
$$
            O\big(M^4 (m^2+m\log(2M))\big).
$$
One can replace the logarithm by $\log(2m)$. Indeed in all bands with $D>m$ use the trivial $2m^3$ bound for (7), giving $O(m^2M^4)$ on summing the geometric series. The bands $D\le m$ now cost $O(m^2M^4)$ as well. Together with the large denominators and §2 this proves (2).

## 4. Several translates in the same rational class

Allow a partition into $m$ pieces contained in the indicated translated squares, with shifts that may coincide modulo $\mathbb Q^2$. Write $b$ for the maximum number of pieces in one such class. Count only arms between **distinct** classes in (2). We claim the bound
$$
                     O(m^2M^4 b^{3/4})+O_\sigma(m^3M^{3+\sigma}).          \tag{8}
$$
In particular, with the density and size conditions following (2) and a positive proportion of arms between distinct classes, $b\ll(\log(2n))^{2/3}$ suffices for the sharp pin sum $\gg n^2/\sqrt{\log(2n)}$.

The argument of §2 and the large-denominator bound of §3 are unchanged. For the other denominators let $s_r$ be the number of distinct projected shifts of multiplicity at least $r$, for $1\le r\le b$. Thus $\sum s_r=m$. Count the incidences at each combination of three layers, one for each index. In layers $r,s,t$, the lines for the first two projected points are distinct and number at most $s_r s_s$. The points for the output number $O(D s_t)$. Sum Tóth's estimate using $\sum_r s_r^{2/3}\le b^{1/3}m^{2/3}$. Counting with the original index multiplicities now gives
$$
                 O\big(D^{2/3}m^2 b +m^2 b + D m b^2\big)
$$
possible choices of indices and multiplier. Multiply by $O(M^4/D)$ as before.

There are two other bounds per band, in units of $m^2M^4$. First, $O(m/D)$ follows from the bound of two matrices per triple of indices. Second, $O(D)$ holds since for each actual arm and matrix there is only one output site, regardless of which piece it lies in. Thus the cost in these units is
$$
             O\big(\min(D,\ m/D,\ bD^{-1/3}+b^2/m)\big).
$$
Through $D\le b^{3/4}$ sum the first bound. Above it, bound the minimum by $bD^{-1/3}+\min(m/D,b^2/m)\le bD^{-1/3}+bD^{-1/2}$. Both dyadic sums cost $O(b^{3/4})$, proving (8).

## 5. Scope and checks

The projection in §3 need preserve only the relations forced by rational isometries. In particular the argument makes no claim that every equality of distances survives a linear projection over $\mathbb Q$. Section 2 handles that issue using the irrationality of an external arm. For example in (4) take $a=(\sqrt2,0)$, $b=(0,2\sqrt2)$, $v=(2,2)$ and $w=(1,1)$. These lengths agree, while matching the coefficients of $\sqrt2$ rules out (5).

The [common affine step argument](cross-grids.md#8-translates-of-one-affine-lattice) extends both (2) and (8) uniformly to a common invertible real step matrix, using shifts modulo the rational span of its columns. The estimate in §4 loses a power of the multiplicity of a projected shift. Can the dependence on $b$ be reduced to a logarithm by keeping the rational parts of the translations in the incidence estimate? Arbitrary planar [Erdős 604](https://www.erdosproblems.com/604) remains open.

Run the [standard-library checks](check_shift_incidences.py) with assertions and compare with the [saved output](shift-incidences-results.txt). They enumerate irrationally shifted grids in exact arithmetic, distinguish rational matches, and test both orientations, the conic slice, lattice spacing and the layer counts in §4. These checks cover finite examples only.
