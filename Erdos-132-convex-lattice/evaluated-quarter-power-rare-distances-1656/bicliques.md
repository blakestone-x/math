# Explicit bipartite distances without an imbalance restriction

Let $U,V$ be disjoint finite subsets of the Euclidean plane with $2\le a=|U|\le b=|V|$. Suppose there are at most $J$ distinct distances between the parts. We show
$$
ab\le 2^{66}J^2\big(\log_2(2J)\big)^2.
\tag{B1}
$$
If $J\ge\sqrt{ab}$ this is immediate. Otherwise every circle and every line contains at most $2J$ members of $V$. Indeed for a circle choose a pin in $U$ different from the center (possible as $a\ge2$). Each distance from the pin gives at most two sites of the circle. The same argument works with any pin for a line. Also $b\le2J^2$ by fixing two distinct pins of $U$.

We follow the bipartite motion framework of [Mathialagan, §§4–5](https://arxiv.org/pdf/1912.01883#page=8). The quadric calculation below replaces the need for an unevaluated concentration bound or a separate treatment of the unbalanced regime.

## 1. Motion lines and quadric concentration

Let $R(x_1,x_2)=(-x_2,x_1)$. For each ordered pair $(p,q)$ from $U\times V$ **or** $V\times U$, take the line in $\mathbb R^2\times\mathbb R$
$$
\ell_{p,q}:\qquad y=p+q+tR(q-p).
\tag{B2}
$$
A rotation through $\theta\in(0,2\pi)$ about center $y/2$ sends $p$ to $q$ exactly when $(y,t)\in\ell_{p,q}$ for $t=\cot(\theta/2)$. Indeed its rotation matrix is $((t^2-1)I+2tR)/(t^2+1)$, and substitution gives (B2). The intercept and slope recover the ordered pair, hence the $L=2ab$ lines are distinct. A point lies on at most $2a\le2\sqrt L$ lines, since a motion and the smaller-part endpoint determine the partner in either orientation.

**Concentration claim.** The complex extensions of the lines have at most $4\sqrt L$ members in any complex affine plane and at most $8\sqrt L$ in any complex quadric. We allow reducible quadrics. It suffices to check real polynomials of the corresponding degree or less: a complex equation vanishing on complex extensions has its real and imaginary parts vanishing along the original real lines, and at least one part is a nonzero real polynomial. Treat $p\in U,q\in V$ first. Reversing the pair corresponds to $t\mapsto-t$, so the same estimate applies to the reversed family.

An affine plane imposes two scalar equations on $q$ for fixed $p$, from the constant and linear coefficients in $t$. If its normal in the $y$-coordinates is nonzero, the two linear parts in $q$ are nonzero and perpendicular; if zero the plane contains no such line. The bound is $a$ in one orientation.

For a general nonzero real polynomial of degree at most two write
$$
F(y,t)=y^THy+(A+tB)\cdot y+c+et+ft^2
$$
with $H$ symmetric. For a line to lie in its zero set all three polynomials below in $q$ must vanish, with $z=p+q,\ w=R(q-p)$:
$$
F_0=z^THz+A\cdot z+c,\qquad
F_1=2z^THw+A\cdot w+B\cdot z+e,\qquad
F_2=w^THw+B\cdot w+f.
\tag{B3}
$$

* **Nonscalar $H$.** Write $H=hI+\begin{pmatrix}u&v\\v&-u\end{pmatrix}$, $u^2+v^2>0$. For $q=(x,y_0)$ the leading quadratic parts of $F_0-F_2$ and $F_1$ are, respectively,
$$
2u(x^2-y_0^2)+4vxy_0,\qquad 2v(x^2-y_0^2)-4uxy_0.
$$
They are independent, so on the common zero set both $x^2-y_0^2$ and $xy_0$ are affine functions of $x,y_0$. Consequently all polynomial restrictions are spanned by $1,x,y_0,y_0^2$. Indeed all mixed monomials of degree at least three reduce to lower degrees, as do the pure cubes by multiplying the first relation by $x$ or $y_0$ and reducing the mixed term. This proves the same for all higher pure powers. Five distinct roots would contradict this dimension bound by interpolation on a linear coordinate separating those five roots. Thus there are at most four choices for each $p$.

* **$H=hI$, $h\ne0$.** The equation $F_0=0$ is a circle, point or empty set in the $q$-plane. The linear coefficient in $F_0-F_2$ is $4hp+A-R^TB$. Except at one possible $p$ this bounds the choices by two. At the exceptional $p$ there are at most $2J$ choices by the circle bound.

* **$H=0$.** The three coefficients of $q$ are $A,R^TA+B,R^TB$. Rank two allows at most one choice. Rank zero means $A=B=0$, hence no entire line lies on the nonzero equation in $t$ alone. For rank one, necessarily $A\ne0$ (otherwise $B,R^TB$ are independent if $B\ne0$). We need $B$ a multiple of $RA$ and then $B=RA$ for the middle coefficient to be parallel to $A$. Now $F_0-F_2=2A\cdot p+c-f$ and $F_1=2RA\cdot p+e$, fixing $p$ uniquely. The choices of $q$ lie on a line and hence number at most $2J$.

In one orientation the count is at most $\max(4a,2a+2J)\le4\sqrt{ab}$. Doubling for both orientations proves the claim. No classification of ruled quadrics is required.

## 2. Counting motions with multiplicity

Count ordered comparisons $(x,y,x',y')\in U\times V\times U\times V$ with
$$
|x-y|=|x'-y'|.
$$
There are at least $(ab)^2/J$ by Cauchy–Schwarz. Since the lengths are positive there is a unique direct Euclidean motion taking $x$ to $y'$ and $y$ to $x'$. For translations put $c_s=\#\{x\in U:x+s\in V\}$. Their contribution is $\sum_s c_s c_{-s}\le a^2b\le (ab)^{3/2}$.

All other motions are rotations counted by (B2). Let $r(z)$ count lines through a parameter point $z=(y,t)$. Each comparison for that rotation specifies one line in each orientation, so at most $r(z)^2$ comparisons occur, only at $r(z)\ge2$. By [the rich-point bound](lines.md) and the concentration claim, for each dyadic $k=2,4,\dots$ up to $2a$, the contribution from $k\le r(z)<2k$ is at most
$$
(2k)^2\cdot 2^{27} L^{3/2}/k^2=2^{29}L^{3/2}.
$$
There are at most $\log_2(2a)$ such scales. As $L=2ab$, the total including translations is at most
$$
2^{32}\log_2(2a)\,(ab)^{3/2}.
$$
Comparing with the lower bound and using $a\le b\le2J^2$ gives
$$
\sqrt{ab}\le2^{32}J\log_2(2a)\le2^{33}J\log_2(2J),
$$
which proves (B1).
