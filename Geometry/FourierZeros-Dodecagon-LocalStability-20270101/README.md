# The regular dodecagon is a strict local maximizer for the first Fourier zero

1 January 2027 · Blake Stone math repository · AI-assisted research with Codex

Let $P$ be the regular dodecagon of area $\pi$, centered at the origin. Write $e_\theta=(\cos\theta,\sin\theta)$ and

$$
F_K(t,\theta)=\int_K\cos(t e_\theta\cdot x)\,dx,\qquad
\kappa(K)=\inf\{t>0:\exists\theta,\ F_K(t,\theta)=0\}.
$$

**Theorem (computer-assisted).** There exist $\epsilon,c>0$ such that every origin-symmetric planar convex body $K$ of area $\pi$ with $D(K)=\min_\alpha d_H(K,R_\alpha P)<\epsilon$ satisfies

$$
\kappa(K)\le\kappa(P)-cD(K)^2.
$$

Here $d_H$ is Hausdorff distance and $R_\alpha$ is rotation. There is no smoothness or polygonal hypothesis on $K$. The theorem gives a local result toward the [Left to Solve question](https://lefttosolve.com/p/isoperimetric-fourier-zeros-convex-bodies). The global comparison remains a separate problem. Boundaries have area zero, so open interiors give the same transforms. For area one and the $2\pi$ Fourier convention, translate to the center, dilate by $\sqrt\pi$ and divide the resulting $\kappa$ by $2\sqrt\pi$.

[Georgiev, Gómez-Serrano, Levitin, Platt and Polterovich](https://arxiv.org/abs/2609.10517v2) compared regular polygons and disproved the disk conjecture. The repository's [local analysis at the disk](../BenguriaLevitinParnovski-FourierZeroIsoperimetry-SharpCubicLocalInstability-AllDimensions-20261231/README.md) uses radial volume and warns that fixed perturbation rays can miss moving, high-frequency competitors. Here we split a general perturbation into a moving outer polygon and a deficit on each of its sides. The deficit estimate is uniform over all convex profiles. For the polygon it is essential to allow the testing directions to move.

## 1. Six directions of contact

Put $\alpha=\pi/12$, $V_i=e_{2i\alpha}$, $R=\sqrt{\pi/3}$, $a=R\cos\alpha$, $b=R\sin\alpha$. The vertices are $R V_i$ for $0\le i<12$. The outward normals have angles $\theta_i=(2i+1)\alpha$. Opposite directions give the same test. Denote $\sin z/z$ continued at zero by $\operatorname{sinc} z$.

Write $k$ for the zero near $3.831712243963648$ in direction $\theta_0$. The divergence theorem applied to $e_\theta\sin(t e_\theta\cdot x)/t$ gives

$$
F_P(t,\theta_0)=\frac{4b}{t}\sum_{i=0}^{5} x_i\sin(t a x_i)\operatorname{sinc}(t b y_i),\qquad (x_i,y_i)=V_i.
$$

The [certificate](certificate.txt) brackets $k$ between consecutive multiples of $10^{-48}$ with opposite signs. We check that this is the first zero in any direction.

For $1\le j\le4$, $M_{2j}=\int_P(e_\theta\cdot x)^{2j}\,dx$ is independent of $\theta$, by degree and twelvefold symmetry. Angular averaging and integration over twelve triangles give

$$
M_{2j}=\frac{\binom{2j}{j}}{4^j}\frac{12ab}{j+1}
\sum_{u=0}^j\binom ju \frac{a^{2j-2u}b^{2u}}{2u+1}.
$$

Since $kR<4$, the alternating tail of the sine series gives, for $0<t\le k$,

$$
-\frac{\partial_t F_P(t,\theta)}t\ge M_2-t^2 M_4/6+t^4 M_6/120-t^6 M_8/5040>1/10.
$$

The polynomial is decreasing in $t^2$ by the negative discriminant of its derivative. The endpoint and discriminant are two checks in [check.py](check.py).

By reflection and rotation, $F_P(k,\theta)=c_0+\sum_{m\ge1}c_m\cos(12m\theta)$. In the cosine Taylor expansion only terms of degree at least 24 can contribute to $m\ge2$. The Fourier weights of $\cos^d$ are nonnegative and sum to one. A shift of angle only changes the phases. Hence

$$
T=\sum_{m\ge2}m^2|c_m|
\le\pi\sum_{d=24,26,\ldots}(d/12)^2 4^d/d!
\le5\pi\,4^{24}/24!<10^{-8}.
$$

The ratio of successive summands is less than $1/5$. The certified angular second derivative at $\theta_0$ exceeds $50\cdot10^{-6}>288T$. It equals $144 c_1$ up to an error of at most $144T$. Thus $c_1>T$. Using $|\sin(mx)|\le m\sin x$ on $0\le x\le\pi$ shows strict decrease on $0<\theta<\alpha$. So the angular minima are precisely the normals, their value is zero and $\kappa(P)=k$.

## 2. Moving the polygon and its minimizing directions

Use a vector $v=(v_0,\ldots,v_5)\in(\mathbb R^2)^6$ near $V=(V_0,\ldots,V_5)$ and put $v_6=-v_0$, $d_i=v_{i+1}-v_i$. Write $x\times y=x_1y_2-x_2y_1$. The polygon $Q(v)$ with vertices $\pm s v_i$ has area $\pi$ when

$$
s=\left(\pi\big/\sum_{i=0}^5 v_i\times v_{i+1}\right)^{1/2}.
$$

The same boundary calculation gives the smooth function

$$
f(v,\theta)=F_{Q(v)}(k,\theta)
=\frac{2s}{k}\sum_{i=0}^5(e_\theta\times d_i)
\sin\left(\frac{sk}{2} e_\theta\cdot(v_i+v_{i+1})\right)
\operatorname{sinc}\left(\frac{sk}{2}e_\theta\cdot d_i\right).
$$

At $(V,\theta_i)$ put $L_i=f_v$, $G_i=f_{\theta v}$ (row vectors), $h_i=f_{\theta\theta}$. Each $h_i>0$. The implicit function theorem gives smooth nearby critical directions $\beta_i(v)$ with $\beta_i(V)=\theta_i$. Set $f_i(v)=f(v,\beta_i(v))$ and $B(v)=\frac16\sum_i f_i(v)$. Then $Df_i(V)=L_i$ and

$$
H=D^2B(V)=\frac16\sum_{i=0}^5\left(f_{vv}(V,\theta_i)-G_i^\top G_i/h_i\right).
$$

Moreover $DB(V)=0$. Indeed the dihedral action rotating or reflecting and relabeling vertices preserves $B$ by local uniqueness of the critical directions. A fixed gradient must be radial at vertex 0 by reflection, and the same multiple of the radius at every other vertex by rotation. Positive scaling of $v$ leaves $Q(v)$ unchanged, killing this last component.

Let $J$ rotate each two-dimensional component by $\pi/2$. The exact certificate proves positive definiteness of the following real symmetric matrix via twelve positive elimination pivots.

$$
-H+10^5\sum_i L_i^\top L_i+VV^\top+(JV)(JV)^\top-10^{-3}I.
$$

Here $V$ and $JV$ are columns. In particular,

$$
z^\top Hz<-10^{-3}|z|^2
\quad\text{if }0\ne z\perp V,JV\quad\text{and }L_i z=0\text{ for all }i.
\tag{1}
$$

Penalizing the first variations avoids computing a basis of an approximate nullspace. Holding the normal angles fixed would omit the large negative terms from optimizing them.

## 3. The cost of cutting into a side

On a side parametrized by $a e_{\theta_i}+bt J e_{\theta_i}$ for $-1\le t\le1$, the average of the six cosine integrands at the reference directions equals

$$
C(t)=\frac16\sum_{j=0}^5\cos(k a x_j)\cos(k b t y_j),\qquad
\lambda=\frac12\int_{-1}^1 C(t)\,dt,\qquad w(t)=C(t)-\lambda.
$$

This follows by pairing directions with opposite relative angles modulo $\pi$. The function $w$ is even and has integral zero.

**Side lemma.** For any nonnegative convex $u$ on the closed interval, continuous and vanishing at some $t_0\in[-1/2,1/2]$,

$$
\int_{-1}^1 w(t)u(t)\,dt\ge18\cdot10^{-6}\int_{-1}^1 u(t)\,dt.
\tag{2}
$$

Indeed $G(v)=\int_{-1}^v(v-t)w(t)\,dt=\int_v^1(t-v)w(t)\,dt$. Writing $C(t)=\sum_{r\ge0}b_r t^{2r}$, two integrations give the identity

$$
G(v)=(1-v^2)^2\sum_{r\ge1}
\frac{b_r}{(2r+1)(2r+2)}
\sum_{j=0}^{r-1}(r-j)v^{2j}.
$$

The series factor is at least $36\cdot10^{-6}$. The certificate expands through $r=10$, keeps the constant, drops a positive coefficient of $v^2$, and subtracts absolute upper bounds for the other powers. The remaining tail is bounded by $2(11/10)^{22}/22!$, since $kb<11/10$ and the polynomial divided by its denominator has norm at most one.

For a hinge $(v-t)_+$ with $v\le t_0$, the right integral without the coefficient in (2) is $(1+v)^2/2$, and the left is $G(v)$. Use $(1-v)^2\ge1/4$. For $(t-v)_+$ with $v\ge t_0$ use $(1+v)^2\ge1/4$. Every piecewise linear convex profile as in the lemma is a nonnegative sum of these hinges, by its successive slope increases and the signs of its one-sided slopes at $t_0$. Linear interpolation on successively finer partitions containing $t_0$ proves (2).

## 4. A uniform estimate for arbitrary convex bodies

It suffices to argue along any sequence converging to $P$ after rotation. Use closed bodies here. At the intersection of each ray $\mathbb R_+ e_{\theta_i}$ with the boundary of $K$, choose a supporting line, and use the opposite line at the antipodal point. The intersection of the twelve supporting half-planes is an outer polygon $Q_0$ converging to $P$. Indeed the contact points converge to the reference side midpoints, by radial convergence (all bodies contain a common disk about zero). Any limit of supporting unit normals supports $P$ there, so is the unique normal. The consecutive line intersections thus converge to the twelve vertices and all twelve sides persist.

Dilate $K,Q_0$ together so the outer polygon has area $\pi$, obtaining $K'\subset Q$. Also rotate them together by a small angle. We can take $Q=Q(v)$ with

$$
d=v-V\perp V,JV.
$$

To see this, take the half-list of vertices of $Q$ divided by $R$, rotate it to kill its inner product with $JV$ and multiply by a positive scalar to make its inner product with $V$ equal $|V|^2$. The latter change only affects the representative $v$. Denote $E=\pi-|K'|$. Recover the rotated original $K$ by dilating $K'$ by $(1-E/\pi)^{-1/2}$.

Parametrize each of the twelve sides of $Q$ by its endpoints affinely, $x_i(t)$ for $-1\le t\le1$ in counterclockwise order. The Jacobian in the sector $r x_i(t)$ is $r A_i$ with $A_i=x_i\times x'_i>0$ constant. On its side put

$$
u_i(t)=\|x_i(t)\|_{K'}-1,\qquad
\|x\|_{K'}=\inf\{r>0:x\in rK'\}.
$$

These profiles are nonnegative and convex by containment and the gauge inequality. They tend uniformly to zero. Each vanishes at a contact parameter approaching zero. The sector ends at $r=1/(1+u_i(t))$ in $K'$, so

$$
E=\sum_i A_i\int_{-1}^1\frac{1-(1+u_i)^{-2}}2\,dt
=(1+o(1))\sum_i A_i\int_{-1}^1u_i\,dt .
$$

Test $K$ in the six directions $\beta_j(v)$ from Section 2. Removing the sectors $Q\setminus K'$ reduces the average transform by $\sum_i A_i\int C(t)u_i(t)\,dt+o(E)$, with the sign of $C$ retained. This estimate uses uniform convergence of the averaged integrands on the shrinking radial intervals to their reference side values. The final dilation adds $\lambda E+o(E)$. In detail, the scale derivative of $F_{rK'}(k,\beta_j(v))$ at $r=1$ tends to

$$
\int_P\left(2\cos(k e_{\theta_j}\cdot x)-k(e_{\theta_j}\cdot x)\sin(k e_{\theta_j}\cdot x)\right)\,dx
=\int_{\partial P}(x\cdot n)\cos(k e_{\theta_j}\cdot x)\,dS.
$$

Averaging gives $2\pi\lambda$ because $x\cdot n$ is constant on each side and $\int_{\partial P}x\cdot n\,dS=2\pi$. The dilation increment is $E/(2\pi)+O(E^2)$ and second scale derivatives are uniformly bounded. Thus for some absolute $\eta>0$, by (2),

$$
\frac16\sum_{j=0}^5 F_K(k,\beta_j(v))
= B(v)-\sum_i A_i\int_{-1}^1 w(t)u_i(t)\,dt+o(E)
\le B(v)-\eta E.
\tag{3}
$$

The individual tests are $f_j(v)+O(E)$. If $E=0$, all estimates hold with zero error. This derivation handles asymmetric side cuts, including changes confined near the vertices.

## 5. From the six tests to a zero

We claim that for some $c_1>0$ the least of the six tests is at most $-c_1(|d|^2+E)$ sufficiently close to $P$. Otherwise there is a sequence with $|d|^2+E>0$ along which all tests are bounded below by $-o(|d|^2+E)$. Since $B(V)=0$ and $DB(V)=0$, (3) first gives $E=O(|d|^2)$. Pass to a subsequence with $d/|d|\to z$. The individual expansions imply $L_j z\ge0$ for each $j$. Their sum is zero, so all vanish. By (1) the limit of $B(v)/|d|^2$ is $\frac12 z^\top H z<0$. This contradicts (3) and the lower bounds.

Finally $D(K)\le C_0(|d|+\sqrt E)$ for a fixed $C_0$. Vertex movement costs $O(|d|)$ and the area correction costs $O(E)$. For the remaining distance $h=d_H(Q,K')$ take a supporting direction with support gap $h$ and a maximizing point $p$ of $Q$ in that direction. The copy $p+\frac{h}{2\operatorname{diam}Q}(Q-p)$ lies in $Q$ outside $K'$ if $h>0$. Hence $E$ bounds a constant times $h^2$ from below. The least test at $k$ is therefore at most $-c_2D(K)^2$. Its value at zero is $\pi$ and its radial derivative is uniformly bounded in absolute value by $\int_K|x|\,dx$. Continuity and the mean value theorem give the stated bound on the first zero. This completes the proof.

## Verification and scope

Run `python -B check.py` with Python 3.10 or newer, assertions enabled, in this directory. [intervals.py](intervals.py) uses integer endpoints in units of $10^{-70}$, directed division, integer square roots and Machin's identity for $\pi$ with alternating remainders. Each trigonometric value and its first two derivatives are enclosed by degree-110 Taylor series with remainder at most $5^{111}/111!$. For sinc, integrate $\cos(tx)$ on $0\le t\le1$. Second derivatives of the edge formula are propagated by the product and chain rules with 13 real variables. The positive pivots are obtained by ordinary symmetric Schur complements. The rounded log is for inspection only. Assertions use full intervals.

An optional independent check, `python -B numerical.py` with mpmath, uses triangle integrals, centered finite differences and diagonalization. For triangle vertices $0,A,B$ it integrates by the divided difference of $(1-\cos y)/y$ at $k e\cdot A,k e\cdot B$, multiplied by $A\times B$. It gives a five-dimensional constrained space and largest restricted eigenvalue about $-0.00488044$. Only the interval calculation is needed for the proof.

The constants are existential and the argument is external to Lean. Locality enters in the supporting lines, the six critical directions and the uniform side error. Extending the estimate to remote competitors requires a global argument, for instance a bound forcing a body with all positive tests up to $k$ into a controlled neighborhood.

**Further result, 1 January 2027.** [Global comparison for rotational orders at least eight](../FourierZeros-RotationalSymmetry-20270101/README.md) removes the distance restriction under an additional symmetry assumption.
