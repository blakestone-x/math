# Five prescribed roots, distinct pressures and alternating inertia

Take $0<D_1<\cdots<D_5<3$. Retain the notation of [the angular expansion](moments.md), with $p_c=1$ for the construction.

## 1. Desingularizing the five equations

Let $G(D)=F(D,\epsilon u)/D$, with its dependence on $\epsilon,u$ understood. For $k=1,\ldots,5$ impose
$$
 \Psi_k(\epsilon,u)=\epsilon^{-k}
 [D_1,\ldots,D_k]G=0,\qquad u_0-u_1=4, \tag{13}
$$
where brackets denote divided differences (one node means evaluation). For nonzero $\epsilon$, the five divided differences vanish exactly when $G$ vanishes at all five nodes. The divided difference annihilates degrees below $k-1$, gives 1 on $D^{k-1}$ and $\sum_{j\le k}D_j$ on $D^k$, by polynomial division by $\prod_{j\le k}(D-D_j)$. Thus (4) yields analytic continuation to $\epsilon=0$ with
$$
 \Psi_k=M_k(u)+\epsilon
 \left(N_k(u)+M_{k+1}(u)\sum_{j\le k}D_j\right)+O(\epsilon^2).
$$

At $u_*=(2,-2,-1,1,-1,1)$ the first five $M_k$ vanish, $M_6=-7/3$, and the Jacobian in $u$ of the five equations followed by $u_0-u_1-4=0$ is
$$
 \begin{pmatrix}
 1&1&1&1&1&1\\
 0&0&-1&-1&1&1\\
 5/3&5/3&8/3&-1/3&-1/3&8/3\\
 -4/3&4/3&-13/3&-5/3&5/3&13/3\\
 4&4&9&-1&-1&9\\
 1&-1&0&0&0&0
 \end{pmatrix},
 \qquad \det=320/3 .
$$
Therefore an analytic solution $u(\epsilon)$ exists through $u_*$. These evaluations are direct polynomial substitutions.

**Distinct pressures.** Put $S=\sum_{j=1}^5 D_j$. Equation (5) gives
$(N_1,\ldots,N_5)(u_*)=(18,0,36,0,142)$.
Consequently the above matrix times $u'(0)$ is
$(-18,0,-36,0,-142+7S/3,0)^{\mathsf T}$, so
$$
 u'(0)=(6-7S/10,\;6-7S/10,\;-11+7S/15,\;-4+7S/30,\;-4+7S/30,\;-11+7S/15).
$$
The difference between the third and fifth entries is $-7+7S/30<0$ since $S<15$, and between the fourth and sixth it is the opposite. This splits the two repeated pairs of $u_*$; none of its entries was zero. For all sufficiently small $\epsilon>0$, the pressure vector
$$
 p_c=1,\qquad p_j=1-\epsilon u_j(\epsilon),\quad j=0,\ldots,5
$$
has seven positive, pairwise distinct components.

**Simple roots.** Along this solution, the coefficient of $\epsilon^k$ in $G$ is a polynomial in $D$ of degree at most $k-1$. It vanishes at all five nodes, so it is identically zero for $k\le5$. At order six the highest coefficient is $M_6(u_*)=-7/3$. Therefore
$$
 G(D)=-\frac73\,\epsilon^6\prod_{j=1}^5(D-D_j)+O(\epsilon^7), \tag{14}
$$
also after one $D$ derivative, uniformly on the fixed interval. Hence $F_D$ at the five exact roots is nonzero with signs $-,+,-,+,-$, since $F=DG$ and $D_j>0$.

The [coordinate construction](coordinates.md) produces five distinct strictly stable equilibria converging to the respective reference flowers. By (14) each is locally a smooth function of the seven pressure entries, taking the nearby root and reversing the normalization. The inverse, taking the pressures from an equilibrium, is smooth by the geometric chart. Intersect the five pressure neighborhoods and shrink to keep the five $D$ intervals disjoint. This proves the open-set assertion. The central areas are different by continuity from the strictly increasing reference areas; shrink the neighborhoods again if needed. To obtain all five in any given neighborhood of one reference member, first choose the five distinct reference parameters inside it and then take $\epsilon$ small enough.

## 2. Inertia without a determinant convention

Use the seven area coordinates $A=(A_c,A_0,\ldots,A_5)$ of the equilibrium graph and its critical perimeter $\mathcal P(A)$, with $p=\nabla\mathcal P$. At the reference members the symmetric matrix $D_Ap$ is negative definite on the six-plane $v^\perp$ and has kernel spanned by
$$
 v=(6,-1,-1,-1,-1,-1,-1)
$$
by [the preceding inertia calculation](../stable-planar-flowers-noninjective-pressure-coordinates-1792/coordinates.md). The restriction to this plane remains negative definite nearby.

Fix the orthogonal projection of $p$ onto $v^\perp$, writing $p=p_\perp+\lambda v$ and now allowing $p_c$ to vary. The deficit derivatives are
$$
 \frac{\partial\delta_j}{\partial\lambda}
 =\frac{p_c+6 p_j}{p_c^2}>0 .
$$
At the reference parameters $\partial_{\delta_j}F=D$ by $M_1=\sum u_j$. Hence $F_\lambda>0$ nearby. Thus in this slice $D$ is a local parameter with $\lambda'(D)=-F_D/F_\lambda$. At the reference vector $p_\perp=\boldsymbol1$ one has $\lambda(D)=0$. The derivative of $v\cdot A$ along this reference family is positive, since the central area is strictly increasing with positive derivative for $D>0$ and total area is constant. Smoothness preserves this positivity on the nearby slices at the five roots.

Along such a slice write $A'=dA/dD$. The identity
$$
 (D_Ap)A'=\lambda'(D)v
$$
makes $A'$ orthogonal to $v^\perp$ in the Hessian bilinear form. It is transverse since $v\cdot A'>0$. The final sign in the inertia is the sign of
$(A')^{\mathsf T}(D_Ap)A'=\lambda'(D)v\cdot A'$, which is opposite to that of $F_D$. This gives $+,-,+,-,+$ as asserted, with the other six signs always negative. The signs persist under small perturbations by nonsingularity.

The fixed-area shape variation and the area Hessian act on different spaces. A positive area-Hessian direction therefore does not contradict strict fixed-area stability.
