# Inertia of the local critical perimeter at the common-pressure flower chains

At one pressure vector there can be many strictly stable planar clusters with their **own** individual areas fixed in the stability test. Here the variables are instead the **areas themselves**. We count exactly how often their critical perimeter Hessian has each signature in the sharp near-equal constructions.

## Statement

Use the [chains of 1831](https://github.com/blakestone-x/math/tree/d57a301bb83351c0b359197f9f314d48e408ec42/Square-Partitions/flower-chain-product-pressure-multiplicity-1831) with their [terminal constructions of 1833](https://github.com/blakestone-x/math/tree/1793544e0704fa7b91b4d2c583ff585d079c23da/Square-Partitions/flower-chain-terminal-pressure-multiplicity-1833), including the one-star examples of [1820](https://github.com/blakestone-x/math/tree/c742211a32a25ce0cdd6aeb0c2f34291d943f0cb/Square-Partitions/decorated-planar-flower-pressure-examples-1820). Thus for $N\ge3$ set
$$
 r=\lfloor(N-2)/5\rfloor,\qquad N=5r+2+t,\quad 0\le t\le4,\qquad m=N-r.
$$
Take one of the following fixed labelled, oriented plane topologies, always with the assignment used in those constructions:

* $r\ge2$: the straight chain of $r$ six-triangle fans in the bounded dual, with $t$ additions allocated first to the left end ($2,4$), then to the right ($5,1$), taking an initial segment at each.
* $r=1$: the single star with an initial segment of the three additions at $0,2,4$ for $t\le3$, and with additions $0,1,3,4$ for $t=4$.
* $r=0$: the small convex patches of 1833, with $3\le N\le6$.

There are $r$ interior faces (the centers) and $m$ exposed ones. Count **actual bounded complementary faces**, each with its own positive pressure and own label, exterior pressure zero. Edges are embedded positive-length straight or circular arcs of unit tension, meeting only at trivalent junctions with angles $120^\circ$, and the signed curvature is the left pressure minus the right pressure. Quotient by translations and rotations. Strict stability means positive stationary second variation on compatible $H^1$ normal fields fixing each area to first order, modulo infinitesimal rigid motions.

On a strictly stable equilibrium branch let $A$ denote the $N$ individual areas, $\mathcal P(A)$ the critical perimeter (each interface counted once), and $p$ the bounded pressures. Define
$$
                   H=D^2_A\mathcal P=D_Ap.
$$
This is a **local** branch; the [area chart argument](trial.md#1-area-coordinates-and-the-two-forms) gives the identity.

**Theorem.** There are open sets of pairwise distinct pressure vectors arbitrarily near the all-ones vector where this one topology has exactly $5^r$ strictly stable equilibria, all regular for pressure projection. At each such vector, exactly
$$
             \boxed{\binom ri\,3^i\,2^{r-i}}\qquad(0\le i\le r)
$$
of these equilibria have $i$ positive and $N-i$ negative eigenvalues of $H$. In particular $2^r$ are negative definite. For $r\ge1$ the corresponding unsplit simultaneous quintuple-root examples, also at pairwise distinct pressures, have exactly $m$ negative, $r$ zero and no positive eigenvalues.

For example, at the common vector of a 12-face two-star example the counts with $0,1,2$ positive eigenvalues are $4,12,9$, respectively. The different equilibria need not have the same area vector. The result is not asserted for arbitrary topologies, all pressure vectors, or the global isoperimetric profile.

## 1. The analytic chart

Write $p_E$ for the vector of exposed pressures and $\rho_j$ for center $j$'s pressure. Put $\delta_{jk}=1-p_{jk}/\rho_j$ on its ordered six neighbors. Recall the [star equation](https://github.com/blakestone-x/math/blob/f9a36480da354f3b27d90000618e9686009322ee/Square-Partitions/isolated-interior-stars-pressure-count-1817/theorem.md) at center $j$, with indices on its ring taken cyclically:
$$
 \begin{aligned}
 G(D,\delta)&=\frac{\sqrt3}{D}\sum_{k=0}^5
 \left(\arccos\frac{1-D(u+v-2uv)}
 {2\sqrt{(1-Du(1-u))(1-Dv(1-v))}}-\frac\pi3\right),\\
 &\hspace{35mm}(u,v)=(\delta_k,\delta_{k+1}),\\
 G_j&=G(D_j,\delta_j)=0 .
 \end{aligned}                                                   \tag{1}
$$
Here $D_j=-2\rho_j\min h_j$ for the quadratic face potential in exterior-zero gauge. The neighborhoods used below have $D_j$ near one. The power series at equal pressures starts with $\sum\delta_k$, independently of $D$. Hence $\partial_{\rho_j}G_j=6$ at the all-ones vector and is strictly positive nearby.

In a neighborhood of each matched example with positive contacts, the equilibrium germ is precisely the common zero set (1), parametrized by
$$
                   (D_0,\ldots,D_{r-1},p_E),\qquad
               \rho_j=\rho_j(D_j,p_E).
                                                                    \tag{2}
$$
For the undecorated chain this is the [reconstruction in 1831](https://github.com/blakestone-x/math/blob/d57a301bb83351c0b359197f9f314d48e408ec42/Square-Partitions/flower-chain-product-pressure-multiplicity-1831/geometry.md) and the positive partial just proved. For an added triangle, its supporting center is determined by its two prescribed distances to the previous centers, choosing the original side of the nondegenerate triangle. Its junctions are fixed by transverse potential differences. This changes no star equation or central side. Conversely any nearby realization has the same star equations, and its ordered centers and new junctions are forced by precisely these equations and placements. This also works at eleven faces **after** opening the two marked gaps, using the construction in [1833, eleven](https://github.com/blakestone-x/math/blob/1793544e0704fa7b91b4d2c583ff585d079c23da/Square-Partitions/flower-chain-terminal-pressure-multiplicity-1833/eleven.md). There are no additional scalar conditions from the additions. No neighborhood statement is being made at a collapsed contact itself.

With $p_E$ fixed, the central area $A_{C_i}$ is a function only of $D_i$, since the shape of its central cell is already fixed up to direct rigid motion by that star. In these coordinates
$$
                      \partial_{D_i}A_{C_i}>0.                  \tag{3}
$$
Indeed the local central cell at equal pressures is a regular hexagon of side $D_i/\sqrt3$: its six supporting lines have inward distance $D_i/2$ from the center. Its area is $\sqrt3 D_i^2/2$. The central construction and the implicit solution for $\rho_i$ extend analytically to $(D_i,p_E)=(1,\mathbf1)$ independently of the closing short outer arcs. At these equal pressures $\rho_i(D_i,\mathbf1)=1$ locally by (1), so the derivative of that central area tends to $\sqrt3$. This calculation for the individual central cell does not require a valid glued configuration at the limit.

## 2. How the $r$ scalar signs enter

Identify tangents by the area chart. Let $v_j$ vary only $D_j$ in (2), and $W$ be the $m$-plane where all central area derivatives vanish. By (3) these give a direct sum
$$
                \mathbb R^N=W\oplus\bigoplus_j\mathbb R v_j.
$$
For the symmetric Hessian, $H(v,w)=dp(v)\cdot dA(w)$. On $v_j$ only $p_{C_j}$ can change; only the corresponding **central** area can change among the central areas. Exposed areas can and generally do change. Therefore this decomposition is orthogonal for $H$, and
$$
               H(v_j,v_j)=-\frac{\partial_DG_j}
                {\partial_{\rho_j}G_j}\,\partial_{D_j}A_{C_j}.
                                                               \tag{4}
$$
The derivative $\partial_D$ in the numerator holds all pressures fixed.

At the matched unsplit example all $\partial_DG_j$ vanish. The [negative trial-plane lemma](trial.md) gives **at least $m$ negative eigenvalues** at that example, for small enough positive matching parameter at fixed $r,t$. Thus $H|_W$ is negative definite there. By continuity it stays so after shrinking to a neighborhood. In particular the entire inertia in this neighborhood is determined by the $r$ signs in (4), including zeros.

## 3. Splitting every star at one pressure vector

For clarity, the matched and split parameters have two different scales. At each fan of 1831 the matched local amplitude is $e_j=2^{-j} e+O(e^2)>0$ for small positive $e$. The [confluent calculation](https://github.com/blakestone-x/math/blob/1a1519fdc1ea9b7b0e8b372c949065f6681d8f68/Square-Partitions/twin-flower-twenty-five-equilibria-1829/pressure.md) gives
$$
        [s^5]\,G(1+s,\delta_j)=-7e_j^6/3+O(e_j^7)<0              \tag{5}
$$
at the matched pressure vector, with all lower coefficients zero. This holds also at $r=1$ using type $A$ of that calculation. The old and added pressures are distinct for sufficiently small positive $e$, and all contacts are open with strict stability by 1831, [1820](https://github.com/blakestone-x/math/blob/c742211a32a25ce0cdd6aeb0c2f34291d943f0cb/Square-Partitions/decorated-planar-flower-pressure-examples-1820/theorem.md) and 1833. For one to three nonconsecutive additions, one can choose their pressures $1+c e$ with distinct $c$ from $10,11,12$ just as for the terminals: no old gaps close at their reference and these entries differ at first order from every old entry. This provides the unsplit example to which §2 applies.

By [1831, pressure](https://github.com/blakestone-x/math/blob/d57a301bb83351c0b359197f9f314d48e408ec42/Square-Partitions/flower-chain-product-pressure-multiplicity-1831/pressure.md), the simultaneous preparation uses a unit times a monic quintic in $s=D_j-1$ for each star, and after a translation $z_j=s+a_{j4}(p)/5$ the quintics have independent target coefficients. By (5) all the units are **negative**, even in a neighborhood of the matched point. Any extra exposed pressures on added triangles are independent spectators in this construction.

First fix $e$ with all the preceding properties. Choose the common perturbed pressure vector of the product normal form so that each monic polynomial is
$$
                      z_j(z_j^2-h^2)(z_j^2-4h^2),               \tag{6}
$$
with $h>0$ sufficiently small. The derivative signs at the five ordered roots are $+,-,+,-,+$. Since $\partial_D z_j=1$ at fixed pressures, (4), (5) and (3) give **those same signs** on the five choices of $v_j$. The degree-four translations and the sign of the unit matter here.

Every choice occurs in the same geometric neighborhood, at the same physical pressure vector. All roots are simple, hence all $5^r$ points have regular pressure projection by (2). The product of the individual counting polynomials is $(2+3x)^r$. Shrink to disjoint inverse neighborhoods and intersect their open pressure images; all the signs persist. The [upper bound for the topology](https://github.com/blakestone-x/math/blob/f9a36480da354f3b27d90000618e9686009322ee/Square-Partitions/isolated-interior-stars-pressure-count-1817/theorem.md) excludes any further strictly stable equilibria when the pressure spread is sufficiently small. For $r=0$ the [small patches](https://github.com/blakestone-x/math/blob/1793544e0704fa7b91b4d2c583ff585d079c23da/Square-Partitions/flower-chain-terminal-pressure-multiplicity-1833/small.md) have only exposed faces. The same trial-plane lemma gives negative definiteness throughout a neighborhood of equality. This proves the theorem. $\square$

**Scope and prior work.** The single-star alternating inertia is already in [1798, §2](https://github.com/blakestone-x/math/blob/70958bc613e764d252a90d98e4d395136dcf7a28/Square-Partitions/fivefold-planar-flower-pressure-multiplicity-1798/construction.md). The point here is the joint inertia under pressure sharing, including limiting contact pairs and terminals. See [source notes](sources.md). This is not a theorem about the Hessian of an infimum over all partitions.
