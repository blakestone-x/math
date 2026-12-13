# A quintic pressure singularity at seven distinct pressures

## Statement

Use the [six-petal equilibrium space](../fivefold-planar-flower-pressure-multiplicity-1798/theorem.md): one bounded central face, six labelled surrounding petals in fixed cyclic order, unit tensions, exterior pressure zero, modulo translations and rotations. Write $\Pi$ for the map sending a strictly stable equilibrium to its seven bounded-face pressures. Stability is positive second variation at fixed individual areas modulo infinitesimal rigid motions.

**Theorem.** Arbitrarily close to **every** member of the [equal-pressure family](../stable-planar-flowers-noninjective-pressure-coordinates-1792/theorem.md) there are strictly stable equilibria with all seven pressures positive and pairwise distinct at which the germ of $\Pi$ is real-analytically right-left equivalent to
$$
 (t,y_1,\ldots,y_6)\longmapsto
 \left(t^5+y_3t^3+y_2t^2+y_1t,\ y_1,\ldots,y_6\right). \tag{1}
$$
The equivalence means analytic changes of coordinates on the equilibrium manifold and in pressure space, each with invertible derivative and each taking its base point to zero. In particular $\Pi$ fails to be locally injective at these **distinct-pressure points themselves**. They have rank six. They are not the regular points individually admitting local pressure coordinates in the preceding fivefold-overlap construction.

The germ concerns noncongruent strictly stable equilibria, not global minimizers. The nearby multiple preimages have different area vectors. No fixed-area uniqueness question is decided.

## 1. Five confluent equations and their parameter rank

Fix $D_0\in(0,3)$, corresponding to $\mathcal F_{D_0/3}$. Use the preceding [closure coordinates](../fivefold-planar-flower-pressure-multiplicity-1798/coordinates.md), [expansion](../fivefold-planar-flower-pressure-multiplicity-1798/moments.md) and [five-equation Jacobian](../fivefold-planar-flower-pressure-multiplicity-1798/construction.md). Near this reference member the equilibrium manifold is represented by
$$
 G(D,p):=\frac{F(D,\delta)}D=0,\qquad
 \delta_j=1-p_j/p_c,\quad j=0,\ldots,5,
$$
with $\Pi$ the projection to $p$. The representation is analytic: the face potentials and normalization are analytic, and the inverse uses nonzero radii of the dual vectors, angles strictly between zero and $\pi$, transverse intersections and the short-arc branches through curvature zero. At equal pressure $\partial_{\delta_j}G=1$, so this is a regular hypersurface nearby even when $G_D=0$.

Take $p_c=1$ and $\delta=\epsilon u$ for the construction. Instead of distinct divided-difference nodes, use the five equations
$$
 \Psi_k(\epsilon,u)=
 \frac{1}{\epsilon^k(k-1)!}\,
 \partial_D^{k-1}G(D_0,p)=0,\qquad k=1,\ldots,5,
 \qquad u_0-u_1=4 .
$$
The pressure is held fixed in the $D$ derivatives. The analytic extension to $\epsilon=0$ follows directly from the preceding series:
$$
 \Psi_k=M_k(u)+\epsilon\big(N_k(u)+kD_0 M_{k+1}(u)\big)+O(\epsilon^2).
$$
At $u_*=(2,-2,-1,1,-1,1)$, $M_1=\cdots=M_5=0$, $M_6=-7/3$, and the six-row Jacobian in $u$ (including the normalization) has determinant $320/3$. The implicit function theorem therefore gives $u(\epsilon)$ through $u_*$. The splitting calculation of the preceding construction holds with $S=5D_0$: the differences $u'_2(0)-u'_4(0)$ and $u'_3(0)-u'_5(0)$ are opposite, with the first equal to $-7+7D_0/6<0$. Thus for small $\epsilon>0$ all seven pressures are positive and pairwise distinct. The reconstructed equilibrium at $D_0$ is strictly stable by openness.

At these pressures the zero of $G$ has order **exactly five**:
$$
 \frac{1}{5!}\partial_D^5G(D_0,p)
 =-\frac73\epsilon^6+O(\epsilon^7)\ne0.
$$
Indeed all terms of order below six in $\epsilon$ have $D$ degree at most four, and the leading degree-five coefficient at order six is $M_6(u_*)$.

Crucially, at any such fixed sufficiently small $\epsilon>0$ the derivative in **physical pressure space** of the five-jet list
$$
 p\longmapsto
 \big(G(D_0,p),G_D(D_0,p),\ldots,\partial_D^4G(D_0,p)/4!\big) \tag{2}
$$
has rank five (with each entry divided by its corresponding factorial). Indeed the five $\Psi_k$ derivatives are independent in $u$ by continuity of the six-row determinant, and passage from these rows to (2) multiplies rows by nonzero powers of $\epsilon$ and changes variables by the invertible $u\mapsto (p_j)_{j=0}^5$ on $p_c=1$. Thus rank five already holds on that slice. This rank, not just root multiplicity, will provide independent unfolding directions.

## 2. Preparing and depressing the polynomial

Fix one such pressure $p^*$ and let $s=D-D_0$. Real-analytic preparation gives
$$
 G(D_0+s,p)=U(s,p)
 \left(s^5+a_4(p)s^4+a_3(p)s^3+a_2(p)s^2+a_1(p)s+a_0(p)\right), \tag{3}
$$
with $U(0,p^*)\ne0$ and all $a_j(p^*)=0$.

For completeness, complexify the analytic germ and take a small circle in $s$ enclosing only its fivefold zero at $p^*$. For nearby complex $p$ no boundary zeros occur and five zeros counted with multiplicity remain by Rouché. The integrals of $s^j G_s/G$ around the circle divided by $2\pi i$, $1\le j\le5$, give their analytic power sums. Newton's identities give the monic polynomial with those zeros, real on real parameters by conjugation. The quotient is analytic in $s$ for fixed $p$ after removal of the matching zeros, and jointly analytic by its Cauchy integral from the circle. Its value at the base point is the nonzero fifth Taylor coefficient. This proves the needed form of (3).

Differentiate (3) at $p^*$ in the pressure parameters and keep degrees zero through four in $s$. The term from differentiating $U$ is divisible by $s^5$. Thus the derivative of (2) is a lower triangular multiple of $(da_0,\ldots,da_4)$ with nonzero diagonal $U(0,p^*)$. These five coefficient covectors are independent.

Set $t=s+a_4(p)/5$. In this new variable the monic polynomial is
$$
 t^5+b_3(p)t^3+b_2(p)t^2+b_1(p)t+b_0(p).
$$
For $0\le j\le3$ we have $db_j=da_j$ at $p^*$: all changes in those four coefficients contain products of at least two vanishing coefficients. In particular the three coefficients of $t,t^2,t^3$ can vary independently, even holding the constant term and $a_4$ fixed to first order.

## 3. Right-left equivalence and genuine local overlap

Take pressure coordinates
$$
 (r,y_1,\ldots,y_6)=(-b_0,b_1,b_2,b_3,a_4,\ell_1,\ell_2),
$$
where $\ell_1,\ell_2$ are centered linear coordinates completing the five independent covectors to a basis. The inverse function theorem applies. On the ambient space $(D,p)$ these target coordinates together with $t$ form an analytic chart since $\partial_D t=1$ at fixed $p$. In it the equilibrium hypersurface is exactly the graph
$$
 r=t^5+y_3 t^3+y_2t^2+y_1t.
$$
Use $(t,y)$ on that graph. Projection is precisely (1), proving both directions of the coordinate equivalence.

For arbitrarily small $h>0$ set $y_1=4h^4$, $y_2=0$, $y_3=-5h^2$, $y_4=y_5=y_6=0$ and $r=0$. The polynomial factors as $t(t^2-h^2)(t^2-4h^2)$. This gives five distinct simple preimages in every sufficiently small source neighborhood, converging to the singular point. Their common pressure vector remains pairwise distinct by openness at $p^*$, and the five equilibria stay strictly stable. The local area chart distinguishes their area vectors.

## Dependencies and interpretation

The proof uses the [strict-stability result](../stable-planar-flowers-noninjective-pressure-coordinates-1792/theorem.md) and the local analytic coordinates and moment evaluations of [the fivefold result](../fivefold-planar-flower-pressure-multiplicity-1798/theorem.md). Its new claim does not require the upper-bound elimination there. The [existing exact checker](../fivefold-planar-flower-pressure-multiplicity-1798/check.py) verifies the moment, Jacobian and first-correction identities symbolically in $S$, hence also at $S=5D_0$. The preparation argument is standard; see J. Lebl, [*Tasty Bits of Several Complex Variables*, §6.2](https://math.libretexts.org/Bookshelves/Analysis/Tasty_Bits_of_Several_Complex_Variables_%28Lebl%29/06%3A_Complex_Analytic_Varieties/6.02%3A_Weierstrass_Preparation_and_Division_Theorems). The point here is its realization with independent coefficients at strictly stable flowers. For the pressure-coordinate question see F. Morgan, [*The Space of Planar Soap Bubble Clusters*, p. 3](https://arxiv.org/pdf/1605.07423#page=3). No priority claim or external peer review is implied.
