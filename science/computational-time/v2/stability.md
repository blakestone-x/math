# A one-sided test for Lorentz cones, with quantitative stability

## Setting and result

Let $C$ be a closed, pointed, full-dimensional convex cone in a real vector space of dimension $d\ge2$. Let $G$ be continuous on $C$, positive in its interior, zero on its boundary and homogeneous of degree two. Think of $G$ as the square of a translation-invariant duration. The order is $a\preceq b$ when $b-a\in C$. No inner product, smooth boundary, cone automorphisms or self-duality are required.

Choose any linear functional $h$ strictly positive on $C\setminus\{0\}$. Such a functional exists by separation of zero from the compact convex hull of the cone's unit directions. The hull cannot contain zero since the cone is pointed. The base $B=C\cap\{h=1\}$ is compact. Rescale $G$ to have maximum one on $B$.

Suppose for $x\in C$, $w\in\partial C$ and some $\epsilon\ge0$,

$$
2G(x+w)\le G(x)+G(x+2w)+\epsilon\, h(x+2w)^2. \tag{1}
$$

The four-event test on successive increments $w,x,w$ implies (1) for $\epsilon=0$. By continuity it suffices that the test hold for interior increments. If the ratio of overlapping squared durations to the outer and middle squared durations is bounded by $1+\eta$, then (1) holds with $\epsilon=2\eta$ since $G(z)\le h(z)^2$. This implication uses a uniform bound on all such tests.

**Theorem.** There is a homogeneous quadratic polynomial $q$ on the whole vector space satisfying

$$
|G(x)-q(x)|\le \delta\, h(x)^2\qquad(x\in C),\qquad \delta=K_d\epsilon .
$$

One choice of constants, with any real $\lambda\ge1$, is

$$
L_d=\tfrac23d^2(d^2-1),\quad A=(1+2/\lambda)^d,\quad
K_d=8d^2\lambda^2\left[d L_d A+\tfrac{\lambda+1}{2}(A-1)\right].
$$

Taking $\lambda=d$ gives $K_d=O(d^9)$. If $\delta<1/4$, then $q$ has signature $(1,d-1)$, and for any maximizer $e$ of $G$ on $B$, the ellipsoid $E=\{x:h(x)=1,\ q(x)\ge0\}$ satisfies

$$
e+(1-2\delta)(B-e)\ \subseteq\ E\ \subseteq\ e+(1+2\delta)(B-e).
$$

Thus at zero defect, $C$ is linearly isomorphic to a Lorentz cone and $G$ is exactly its squared Minkowski separation in suitable coordinates. Conversely, for the usual future cone and quadratic form, the four-event gap on successive increments $u,x,v$ is twice the Lorentz inner product of $u,v$, which is nonnegative by ordinary spatial Cauchy–Schwarz. The conclusion holds in every dimension under consideration.

## Why exact rigidity occurs

With $\epsilon=0$, (1) and continuity imply convexity along each boundary direction. For $v,w\in\partial C$, put $f(t)=G(v+t w)$ and $g(t)=G(w+t v)$. Both functions vanish at zero and are convex on the nonnegative half-line. The quotients $f(t)/t$ and $g(t)/t$ are nondecreasing for $t>0$. Homogeneity gives

$$
f(t)/t=g(1/t)/(1/t).
$$

The right hand side is nonincreasing, so the ratio is constant. Any line through an interior point parallel to a nonzero boundary vector reaches a boundary point by retreating in that direction, since $h$ decreases at a positive rate. Thus $G$ is affine on every such line segment in $C$.

Select a basis of boundary vectors, for instance the simplex vertices used below. On every sufficiently small coordinate box in the interior, successive linear interpolation expresses $G$ as a polynomial affine in each coordinate. These polynomials agree on overlapping open boxes, hence on the connected interior there is one polynomial. Homogeneity forces all degrees other than two to vanish. Continuity extends the equality to $C$. The signature argument is given in the last step below.

## Proof of the quantitative bound

**Step 1. From midpoint error to a chord bound.** On a segment along a boundary direction, with $h$ at most $R$, (1) bounds the excess at each midpoint over the average of its endpoints by $\epsilon R^2/2$. Subtract the linear chord through the ends of the entire segment and let $M\ge0$ be the maximum excess. Each point is the midpoint of one end and another point on the segment, so $M\le M/2+\epsilon R^2/2$. The upper chord error is therefore at most $\epsilon R^2$.

**Step 2. Reversing the inequality.** For $v,w\in\partial C$, let $R=h(v+w)$ and $f(t)=G(v+t w)$ for $0\le t\le1$. Step 1 gives $f(t)\le t f(1)+\epsilon R^2$. For $0<t\le s\le\min(2t,1)$, apply Step 1 along the segment from $t w$ to $v+t w$. Homogeneity and $G(tw)=0$ yield

$$
(t/s)^2f(s)=G((t/s)v+t w)\le(t/s)f(t)+\epsilon R^2.
$$

Hence $f(t)\ge(t/s)f(s)-2\epsilon R^2$. Iterating with $s=\min(2t,1)$, the errors are weighted by $1,1/2,1/4,\ldots$ up to the final step. Consequently

$$
|f(t)-t f(1)|\le4\epsilon R^2.
$$

For any segment $[x,x+w]$ with $x\in C$, $w\in\partial C$ nonzero, retreat from $x$ by the largest possible multiple of $w$ while remaining in $C$. Closedness and the bound from $h$ ensure that the resulting point $v$ belongs to $\partial C$. Apply the preceding estimate on $[v,x+w]$. Subtracting the chord through the two endpoints of the shorter segment costs at most twice the error. Hence the absolute linear interpolation error on $[x,x+w]$ is at most $8\epsilon h(x+w)^2$.

**Step 3. From directional control to a polynomial on a box.** Choose a simplex of maximum $(d-1)$-volume in $B$ with vertices $b_1,\ldots,b_d$. A maximizer exists by compactness and has positive volume. Each vertex is on the relative boundary since moving an interior vertex away from the opposite face would increase volume. Thus $b_i\in\partial C$. Affine independence and $h(b_i)=1$ imply that they form a linear basis. For $x\in B$, replacing $b_i$ by $x$ multiplies the simplex volume by the absolute value of the $i$th basis coordinate of $x$. Therefore all coordinates of $x$ have absolute value at most one.

On the box $0\le x_i\le\lambda$ in this basis, put $D=8\epsilon(d\lambda)^2$. Each coordinate chord has error at most $D$ by Step 2. Successively interpolating from the vertices of the box gives a polynomial $P$ affine in each variable with $\|P-G\|_\infty\le dD$, since interpolation is an averaging operator of sup norm one. Let $q$ denote the part of $P$ of total degree two. It is affine in each separate variable. For fixed $x$ in the box the polynomial

$$
p(t)=P(tx)-t^2G(x)
$$

has degree at most $d$, absolute value at most $dD$ on $[0,1]$, and coefficient of $t^2$ equal to $q(x)-G(x)$.

For clarity, the coefficient estimate $|[t^2]p|\le L_d\max_{[0,1]}|p|$ follows directly by interpolation at $t_j=(1-\cos(j\pi/d))/2$, $j=0,\ldots,d$. In the Lagrange basis polynomial for $t_j$, the coefficient of $t^2$ has sign $(-1)^j$, by expanding the product of the $d$ linear factors and noting the denominator sign. Hence the sum of the absolute coefficient weights equals the $t^2$ coefficient of the polynomial taking values $(-1)^j$ at those nodes. This polynomial is $T_d(1-2t)$, where $T_d(\cos\theta)=\cos(d\theta)$. Its coefficient is $2T_d''(1)=2d^2(d^2-1)/3$ by expanding the cosine identity at zero. We conclude $|G-q|\le dL_dD$ throughout the box.

**Step 4. Extending to the full base.** Start with $x\in B$. For each negative coordinate $x_i=-a$ with $0<a\le1$, set $y=x+a b_i$, $z=x+(a+\lambda)b_i$. These points are in $C$ and have $i$th coordinates $0,\lambda$. Every point used in this process has $h\le d\lambda$ since each coordinate is at most $\lambda$. The chord through $x,z$ has error at most $D$ at $y$, and $q$ is exactly affine on this line. With $E_0=|G-q|$ this gives

$$
E_0(x)\le(1+2/\lambda)\max(E_0(y),E_0(z))+(1+1/\lambda)D .
$$

After at most $d$ replacements along each branch all coordinates belong to the box. Summing the geometric series yields $E_0(x)\le A\,dL_dD+(\lambda+1)(A-1)D/2$. This is $\delta$ on $B$. Homogeneity extends the bound to $C$.

**Step 5. Recovering the cone.** For a maximizer $e$ on $B$ we have $q(e)\ge1-\delta$ and $|q|\le\delta$ on its relative boundary. Each line in the plane $h=1$ through $e$ meets that boundary on both sides. The quadratic restricted to this line has strictly negative leading coefficient since its value at $e$ exceeds the chord through the boundary values. Thus $q$ is negative definite on $\ker h$. Together with $q(e)>0$, this proves the signature and makes $E$ an ellipsoid. For each boundary point $p$, concavity gives

$$
q(e+(1-2\delta)(p-e))\ge-\delta+2\delta=\delta,
\qquad
q(e+(1+2\delta)(p-e))\le\delta-2\delta(1-2\delta)\le0.
$$

These ray bounds give the claimed sandwich. At zero defect the cone over $E$ is the entire future component including its boundary and vertex, since $q$ is negative definite on $\ker h$.

## Application to order intervals

For any such $C$, let $V(x)$ be the Lebesgue volume of $C\cap(x-C)$. This set is bounded because $0\le h(y)\le h(x)$ throughout it. The volume is positive in the interior, since $x/2$ is an interior point of the intersection. At the boundary a supporting functional forces the whole interval into a hyperplane. The volume scales by degree $d$ and is continuous by dominated convergence, using the local bound from $h$ and the fact that convex boundaries have volume zero. Hence $G=V^{2/d}$ satisfies the hypotheses after normalization.

Conversely, in a Lorentz cone, a determinant-one boost takes any interior point to its rest axis at height $\sqrt{q(x)}$. Linear changes of variables scale all volumes by the same factor. Therefore $V(x)$ is proportional to $q(x)^{d/2}$, and the test is exact.

## Interpretation, limitations and nearby work

The theorem requires a finite-dimensional additive cone and a two-homogeneous squared reading. It does not derive these assumptions, single out $d=4$, or identify arbitrary computational depth with interval volume. A proof that a given random order has the stipulated limit is a separate task. The stability estimate controls an absolute error in normalized squared duration. Relative errors near the boundary can be large. The explicit constants are conservative and demand very small uniform defect for the ellipsoid sandwich. Finite samples do not directly establish this hypothesis.

- [Jerónimo-Castro and McAllister, *Two Characterizations of Ellipsoidal Cones* (2013)](https://arxiv.org/abs/1204.3947) give characterizations using hyperplane sections and intersections of translated boundaries.
- [*Ellipsoidal Cones*, Journal of Convex Analysis 27 (2020)](https://journalofconvexanalysis.com/articles/jca27031/) surveys other characterizations.
- [Beran et al., *A nonlinear d'Alembert comparison theorem and causal differential calculus on metric measure spacetimes*](https://arxiv.org/abs/2408.15968) use a quadraticity condition in the differential calculus of causal functions to distinguish Lorentzian structures.
- [Beran, Kunzinger and Rott, *On curvature bounds in Lorentzian length spaces*](https://doi.org/10.1112/jlms.12971) treat a geometric four-point comparison involving model configurations. The inequality here uses only squared readings on overlapping intervals in one additive cone.

The proof above is self-contained. No claim of priority is made.
