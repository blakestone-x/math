# A weighted bubble in a polyhedral fan: sharp stability with arbitrarily many exterior phases

## Abstract

Given any fixed convex polytope of dimension at least two, use the distances between its vertices as the surface tensions of the infinite phases. Add a finite phase whose tensions are the distances to one more point at positive height over the polytope's affine space. Its orthogonal projection need not lie in the polytope. The normal fan with its central intersection of balls minimizes weighted perimeter against compact perturbations at fixed finite volume. More precisely, the squared area-or-volume mismatch of all the labels modulo isometries is at most $C R^{n+1}$ times the weighted perimeter excess for perturbations in any radius-$R$ ball. Both exponents are sharp, uniformly in the finite volume. The result also covers the fan without a finite chamber. We require neither a simple nor a simplicial polytope. The proof uses divergence-free fluxes to locate the bubble, a cone projection to control the sign of a boundary term, and a local calibration that survives arbitrarily many incident faces.

## 1. Data and theorem

Let $H\subset\mathbb R^n$ be a linear subspace of dimension $2\le l\le n$. Let $s_1,\ldots,s_m$ be exactly the distinct vertices of a polytope whose affine hull is $H$. Fix $\rho>0$. Use the positive tensions
$$
    \tau_{ij}=|s_i-s_j|\quad(i\ne j),\qquad
    \gamma_i=\sqrt{|s_i|^2+\rho^2},
\tag{1}
$$
on exterior pairs $i,j$ and on contacts of the finite label with $i$, respectively. Geometrically the extra point is $(0,\rho)$ over $H$, in an auxiliary Euclidean space; the origin may be outside the convex hull of the vertices. This parametrization also allows any horizontal position of that point by choosing the origin at its projection.

Set
$$
 \begin{split}
 t_{ij}(x)&=(s_i-s_j)\cdot x,\qquad N_{ij}=(s_i-s_j)/\tau_{ij},\\
 C_i&=\{x:t_{ij}(x)\le0\text{ for all }j\ne i\},\\
 K&=\bigcap_i\overline B_{\gamma_i}(s_i),\qquad k=|K|,\qquad d=n-1 .
 \end{split}
\tag{2}
$$
The $C_i$ are the full-dimensional minimum-score cones, with common spine $H^\perp$. The body $K$ contains a ball about zero. On $C_i$ the active defining inequality for $K$ is the $i$th, since
$$
          |x-s_i|^2-\gamma_i^2=|x|^2-\rho^2-2s_i\cdot x .
\tag{3}
$$

For $V>0$ put $\lambda=(V/k)^{1/n}$ and use the reference
$$
      \mathcal L=(\lambda K,\ C_1\setminus\lambda K,\ \ldots,\ C_m\setminus\lambda K).
$$
At $V=0$ omit the finite chamber and take the reference fan $\mathcal C=(C_i)_i$. Let $\mathcal X=(E,A_1,\ldots,A_m)$ be a partition by locally finite-perimeter sets with $|E|=V$, using $E=\varnothing$ when $V=0$. Suppose that after an isometry $\mathcal X$ agrees with the reference off a compact subset of $\mathbb B=B_R(x_*)$ for some center and $R>0$. In such an alignment write
$$
 \delta=P(\mathcal X;\mathbb B)-P(\mathcal L;\mathbb B),\qquad
 \Delta=\inf_U \tfrac12\sum_i|\mathcal X_i\triangle U\mathcal L_i|,
\tag{4}
$$
where $P$ counts each pairwise interface once with the specified cost, $U$ ranges over Euclidean isometries, and the sum includes **all** labels. Null changes are disregarded.

**Theorem.** For a finite constant depending only on $n$, the fixed vertices and $\rho$, for every $V\ge0,\ R>0$,
$$
                       \boxed{\ \Delta^2\le C R^{n+1}\delta.\ }
\tag{5}
$$
There is equality of costs precisely for reference placements up to null sets within the stated class. The supremum of $\Delta^2/\delta$ over competitors of positive excess is at least $cR^{n+1}$ for some $c>0$ independent of $R,V$. Even at fixed $R,V$ a smaller power of $\Delta$ in a lower bound for $\delta$ is impossible.

The same conclusions hold if tensions between non-neighboring exterior labels (defined just below) are increased by any nonnegative amounts. Indeed those pairs have zero area in the reference, and the sharpness example uses only a neighboring pair. We therefore prove (5) for (1).

For example, choose all $2^l$ vertices of $[-1,1]^l$ in $H$. The exterior phases occupy orthants times the spine, with pair costs $2\sqrt j$ for signs differing in $j$ positions and common finite contact cost $\sqrt{l+\rho^2}$. This is not an equal-tension theorem for arbitrary numbers of phases. Equal costs in (1) give the regular simplex case [S].

### Fan facts and alignment

Call $j$ a neighbor of $i$, written $j\sim i$, when $C_i,C_j$ have a common facet, with $N_{ij}$ pointing from $i$ to $j$. Each cone is cut out by the inequalities for its neighbors alone. Indeed its strict interior exists by exposure of the vertex. In a minimal inequality description each retained inequality cuts a facet: join an interior point to a point violating just that inequality of the description. On the resulting relatively open face the omitted inequalities are strictly satisfied generically, since no three distinct vertices are collinear. The neighbor graph is connected by generic segments between cone interiors, avoiding simultaneous ties of three or more winners. Thus the neighbor differences span $H$. For each ordered neighboring pair fix a unit vector $r_{ij}\in H$ in the relative interior of the common facet in $H$, so
$$
             t_{ij}(r_{ij})=0,\qquad
             t_{ia}(r_{ij})<0\quad(a\ne i,j).
\tag{6}
$$
This uses $l\ge2$. In particular $r_{ij}\in C_i$ but $-r_{ij}\notin C_i$.

A placement with finite labeled mismatch must preserve the labeled cone directions at infinity, since a change of solid angle would cost infinite volume. Its orthogonal part therefore fixes the oriented neighboring normals and hence $H$ pointwise, preserving $K$. A translation with nonzero component in $H$ shifts some facet normally, giving infinite mismatch in a strip over an unbounded relative subcone away from all other faces. Thus (4) reduces to translations of the finite solid along $H^\perp$, or the unchanged fan at $V=0$. The reference insertion cost relative to the fan is invariant under these translations, by invariance of the fan. By locality the perimeter difference can be evaluated in any larger bounded open neighborhood, independently of alignment.

For $V>0$ dilate by $1/\lambda$ to assume $V=k$; both sides in (5) scale identically. All constants in what follows may depend on the fixed data but not on the ball or volume.

## 2. Perimeter and transport estimates

Write $\Gamma_i=\partial^*E\cap\partial^* A_i$, $\Sigma_{ij}=\partial^* A_i\cap\partial^* A_j$ and $\nu,\nu_i$ for the outer normals of $E,A_i$. We use $dS=d\mathcal H^d$ and the pairwise interface decomposition up to surface-null sets. With $w=s_i+\gamma_i\nu$ on $\Gamma_i$, we have
$$
 \delta=\tfrac12\sum_{i<j}\tau_{ij}\int_{\Sigma_{ij}}
                  |\nu_i-N_{ij}|^2\,dS+D,\qquad
 D=\int_{\partial^* E} w\cdot\nu\,dS-nk\ge P_K(E)-nk\ge0 .
\tag{7}
$$
At $V=0$ take $D=0$. Indeed, integrating the constant exterior fields $s_i$ and subtracting the same calculation on the full fan gives its cost on a sufficiently large ball as the sum of the $\tau_{ij}N_{ij}\cdot\nu_i$ integrals on the actual exterior interfaces there minus the $s_i\cdot\nu$ integrals on $\Gamma_i$. Outer boundary fluxes cancel. In the reference $w=x$ on the caps, giving the insertion increment $nk$ by divergence. This proves the identity. The support function of $K$ at $\nu$ is bounded above by $\gamma_i+s_i\cdot\nu$ on every contact. This proves the comparison with its anisotropic perimeter $P_K$, followed by Wulff's inequality. The exterior part is a paired calibration as in [LM].

Assume $\delta<R^d$, since otherwise $\Delta\le|\mathbb B|$ suffices. The reference and actual interface areas in $\mathbb B$ are $O(R^d)$ for every radius by the finite list of planes and spheres, the excess bound, and positivity of the costs. Put
$$
                  B=R^{d/2}\sqrt\delta,\qquad \mathcal D=RB .
$$
We need $\Delta\le C\mathcal D$.

### 2.1. Transport for the finite chamber

In the nonempty case $V=k$, by $\gamma_i>|s_i|$ and [FMP, Theorem 1.1],
$$
       P_{\rm Eucl}(E)\le C(1+D),\qquad
       |E\triangle(b+K)|\le C\sqrt D
\tag{8}
$$
for some translate $b$. Here the first perimeter is unweighted. Use the bounded convex-gradient extension of the Brenier map $T:E\to K$ for Lebesgue measure, as in [FMP, §2, especially (2.16)–(2.18), (2.24)–(2.27)]. Its derivative is a symmetric positive semidefinite matrix measure; its inner BV trace $T_*$ on $\partial^*E$ belongs to $K$. Since $\det\nabla T=1$ a.e. in $E$,
$$
 nk\le\int_E\operatorname{tr}\nabla T\,dx
 \le\operatorname{Div}T(E^{(1)})
 =\int_{\partial^*E}T_*\cdot\nu\,dS\le nk+D ,
$$
where $E^{(1)}$ is the density-one set. On each $\Gamma_i$ we have $|w-T_*|^2\le2\gamma_i(w-T_*)\cdot\nu$. For every skew matrix $Q$, $\operatorname{Div}(QT)=0$ as a measure by symmetry of $DT$. Thus
$$
 \int_{\partial^* E}|w-T_*|^2\,dS\le C D,\qquad
 \int_{\partial^* E}x\,(QT_*\cdot\nu)\,dS=Q\int_K y\,dy .
\tag{9}
$$
The second identity uses BV divergence on $x_aQT$ for each coordinate, then transport. Both applications use a cutoff one near the bounded $E$. The last moment need **not** vanish.

We will also use the following nonsymmetric estimate as in [L, §2]. For $D\le1$, $R\ge R_0>0$ and $E\subset B_{C_0R}(0)$ up to null sets, let $c$ be the barycenter of $E$ minus that of $K$. Then
$$
 \int_E |x-c-T|\,dx+\int_{\partial^* E}|x-c-w|\,dS
                  \le C(\sqrt D+RD).
\tag{10}
$$
Here $C$ may also depend on fixed $R_0,C_0$. We include the proof. The singular trace mass of $DT$ on $E^{(1)}$ and the integral on $E$ of $\operatorname{tr}\nabla T-n$ are each at most $D$. For eigenvalues $\mu_j$ of the absolutely continuous derivative on $E$, $\sum(\sqrt{\mu_j}-1)^2\le\sum\mu_j-n$ by the determinant and arithmetic-geometric mean. Factor $|\mu_j-1|$ and apply Cauchy–Schwarz; the integral of $\sum(\sqrt{\mu_j}+1)^2$ is bounded. Including the singular part gives $|D(T-\mathrm{id})|(E^{(1)})\le C\sqrt D$.

For $G\subset E$ of finite perimeter with $\xi=|G|/k\le1/2$, decompose $P_K(G)=I+J$ into interior cut in $E^{(1)}$ and contact on $\partial^*E$. Then $P_K(E\setminus G)=P_K(E)-J+I'$ with the reversed cut normal. Since $K$ contains an inner ball about zero and is bounded, $I'\le C I$. Wulff on both sets with $p=d/n$ gives
$$
       J-I'\le D+nk(1-(1-\xi)^p)
                 \le D+2^{p-1}nk\,\xi^p\le D+2^{p-1}(I+J).
$$
This uses $1-(1-\xi)^p\le\xi$. Since $2^{p-1}<1$, it follows that $J+|G|\le C(I+D)$. Apply this to each component of $T-x$ on $E$, using its strict superlevels above a median and strict sublevels below it. The contact term measures the corresponding strict side of the inner trace for a.e. level by the half-ball trace and Fubini. Interior cuts integrate by BV coarea, and the range has length $O(R)$. Using the positive lower bound for the support function on unit vectors, this bounds both volume and trace $L^1$ distances to the median by $C(\sqrt D+RD)$. Replace medians by means by the volume bound, fixed $k$ and (8). The mean of $T-x$ is $-c$; use (9) for the final replacement of $T_*$ by $w$. This proves (10).

## 3. Recovering the exterior phases

Let $W=\sum_i|A_i\setminus C_i|$. In the positive-volume case, for every $b_0\in H^\perp$,
$$
                 \Delta\le W+|E\triangle(b_0+K)|.
\tag{11}
$$
This counts the points where exactly one of the two finite labels is present and bounds the remaining disagreement by the wrong-sector volume. At $V=0$ there is only $W$.

### 3.1. Cone-valued fields

In a bounded open neighborhood $\Omega$ of the compact change with actual interface area $O(R^d)$, take locally Lipschitz test fields $Y_i$ with values in $C_i$, vanishing on $C_i$ (both conditions just in $\Omega$). Testing the exterior labels and subtracting the reference gives
$$
 \begin{split}
 \sum_i\int_{A_i\cap\Omega}\operatorname{div}Y_i\,dx
     &=\sum_{i<j}\int_{\Sigma_{ij}\cap\Omega}
                        (Y_i-Y_j)\cdot\nu_i\,dS
       -\sum_i\int_{\Gamma_i\cap\Omega}Y_i\cdot\nu\,dS \\
     &\le C B\max_i\|Y_i\|_{\infty,\Omega}
       -\sum_i\int_{\Gamma_i\cap\Omega}Y_i\cdot\nu\,dS .
 \end{split}
\tag{12}
$$
Indeed, first multiply by a smooth cutoff supported in $\Omega$ and one near the change. Its gradient terms cancel, and outside the change the reference and actual terms coincide. All reference contributions vanish because the fields are zero on the corresponding closed cones and their divergences are zero in the interiors. The inequality uses $(Y_i-Y_j)\cdot N_{ij}\le0$ for **all** exterior pairs, then (7) and Cauchy–Schwarz.

Take $\psi_\epsilon$ Lipschitz, between zero and one, zero on $(-\infty,0]$, one on $[\epsilon,\infty)$. In any ball $\Omega=B_h(z)$ as above use
$$
        Y_i^\epsilon(x)=\sum_{j\sim i} r_{ij}
               \big(2h+r_{ij}\cdot(x-z)\big)\psi_\epsilon(t_{ij}(x)).
\tag{13}
$$
These have the required properties and size $O(h)$. By (6) their divergence is $\sum_{j\sim i}\psi_\epsilon(t_{ij})$, with limit at least one on the wrong sector $\mathbb R^n\setminus C_i$. Thus at $V=0$, or when $\overline{\mathbb B}$ misses $K$, we obtain
$$
                             W\le C\mathcal D
\tag{14}
$$
by (12) in $\Omega=\mathbb B$ and passage to the limit. In the latter case $E=K$ by the volume constraint, and in both cases there is no finite contact in $\mathbb B$. This proves (5) for these situations, including very distant centers.

In the rest of §§3–4 assume $V=k$, $\overline{\mathbb B}$ meets $K$ and $R\ge R_0>0$ for a fixed constant chosen in §5. Use $\Omega=B_{C_0R}(0)$ containing $\overline{\mathbb B}$ and $K$ in its interior with $C_0$ fixed. Its actual interface area is $O(R^d)$ as required. If $B\ge\eta_0$ for any fixed $\eta_0>0$, (13) again gives (14): the additional cap term is bounded by $CR(1+D)\le C_{\eta_0}RB$ by (8), since $D\le\delta\le B$. We will choose $\eta_0$ sufficiently small.

### 3.2. A qualitative anchor from divergence-free pulses

For the barycenter difference $c$ in (10), write $c=c_H+c_\perp$ according to $H\oplus H^\perp$. We claim, uniformly in this regime,
$$
                           B\longrightarrow0\quad\Rightarrow\quad |c_H|\longrightarrow0 .
\tag{15}
$$
Indeed $D\le B^2/R^d$, so $\sqrt D+RD\le C(B+B^2)$ since $d\ge1$. Along such a sequence (10) implies $E-c\to K$ in measure: outside any fixed neighborhood of $K$ use $T\in K$ and the first integral, then shrink the neighborhood and use equal volumes. The surface integrals of
$$
                          e=|x-c-w|+|w-T_*|
$$
also tend to zero, by (8)–(10).

If the claim fails, by spanning and passing to a subsequence there is a fixed ordered neighboring pair $i,j$ with $t_{ij}(c)\ge\alpha>0$. Write $r=r_{ij}$ and let $P_r$ be projection onto $r^\perp$. Take a smooth $0\le\chi\le1$ there, one for $|y|\le\eta/2$, zero for $|y|\ge\eta$, with $\tau_{ij}\eta<\alpha$. Set just $Y_i=r\chi(P_r(x-c))$, the other fields zero. This pulse is divergence free. It vanishes on $C_i$ since on its support $t_{ij}(x)=t_{ij}(c)+t_{ij}(P_r(x-c))>0$. Equation (12) implies
$$
                      \int_{\Gamma_i}\chi(P_r(x-c))\, r\cdot\nu\,dS\le C B .
\tag{16}
$$

In contrast, the sphere $\partial B_{\gamma_i}(s_i)$ meets $K$ on the line $\mathbb Rr$ at just its positive root $y_+$ there. In fact, on that sphere, membership in $K$ is equivalent to membership in $C_i$ by (3); use (6) on both rays. Also $(y_+-s_i)\cdot r>0$ since zero is strictly inside the ball. By compactness, choose $\eta$ smaller if needed so that
$$
 \operatorname{dist}(w,K)\le\eta,\quad |P_rw|\le2\eta,\quad
 w\in\partial B_{\gamma_i}(s_i)
       \quad\Rightarrow\quad r\cdot(w-s_i)/\gamma_i\ge c_1>0 .
$$
Consequently on $\Gamma_i$ where $\chi(P_r(x-c))>0$ and $e\le\eta$ we have $r\cdot\nu\ge c_1$. The exceptional surface area with $e>\eta$ tends to zero.

There is a fixed positive area contribution where the cutoff is one. Approach $y_+$ along the sphere by radial endpoints for directions in the interior of $C_i$; this is possible by continuity of the positive root and full dimensionality. Around one such endpoint choose an open ball $U$ with closure in $|P_r y|<\eta/2$ where every other ball inequality is strict on the closure. Then $P_{\rm Eucl}(K;U)>0$, and lower semicontinuity gives $\liminf P_{\rm Eucl}(E;c+U)>0$. On each $\Gamma_a$ there with $a\ne i$, $|x-c-w|$ is bounded below by the positive separation from the corresponding sphere, so those contacts have vanishing area. This contradicts (16) and proves (15).

### 3.3. Projection fields with a polar correction

Let $\Pi_i$ be metric projection onto $C_i$, $\xi=x-c_\perp$, and set
$$
 \begin{split}
 U_i^\epsilon&=\psi_\epsilon(\operatorname{dist}(\xi,C_i))\,\Pi_i(\xi),\\
 Z_i^\epsilon&=\sum_{j\sim i} r_{ij}\,[r_{ij}\cdot x+L t_{ij}(x)]_+
                                      \psi_\epsilon(t_{ij}(x)),\\
 Y_i^\epsilon&=U_i^\epsilon+\mu Z_i^\epsilon
 \end{split}
\tag{17}
$$
with $L$ sufficiently large and then $0<\mu\le1$ sufficiently small, both fixed. These are locally Lipschitz, $C_i$-valued and zero on $C_i$, since the spine translation leaves that cone invariant. They have size $O(R)$ in $\Omega$, since $|c|\le CR$.

Both divergences in the first two lines are nonnegative and uniformly bounded a.e. For the first, the derivative of the cutoff drops out by $(\xi-\Pi_i(\xi))\cdot\Pi_i(\xi)=0$, the projection identity for a cone; the cutoff vanishes in the cone. The divergence of $\Pi_i$ a.e. equals the dimension of the face in whose relative interior the projection lies, including the full cone as a face. Indeed on the preimage of each such relative interior the projection equals the orthogonal projection on the linear span of that face by first-order optimality. Their derivatives agree a.e. on this preimage by Lipschitz differentiability and density, and there are finitely many faces. In particular this divergence is at least one wherever the projection is nonzero, up to a null set. For the second line (6) gives the divergence
$$
              \sum_{j\sim i} 1_{\{r_{ij}\cdot x+L t_{ij}(x)>0\}}\psi_\epsilon(t_{ij}(x)).
$$
If $x\notin C_i$ but $\Pi_i(\xi)=0$, then $x_H\ne0$ and $x_H$ lies in the polar of $C_i\cap H$ in $H$ (nonpositive scalar products). On the unit vectors in this closed polar, $\max_{j\sim i}t_{ij}$ has a strictly positive minimum: otherwise a unit vector belongs also to $C_i$, contradicting its scalar product with itself. Hence a fixed large $L$ makes the displayed sum at least one in the limit at such points. We conclude
$$
                \lim_{\epsilon\downarrow0}\operatorname{div}Y_i^\epsilon
                      \ge\mu\,1_{\mathbb R^n\setminus C_i}\qquad\text{a.e.}
\tag{18}
$$
Here and below one may pass along a fixed sequence of positive $\epsilon$ tending to zero.

It is important to control the cap term of (12) **after** taking the limit in these fields. Write $Y_i$ for their pointwise limit, which is zero on the entire closed cone, even at a boundary contact of positive surface measure. On $\Gamma_i$,
$$
                |\xi-w|\le e+|c_H|,\qquad
                \operatorname{dist}(w,K)\le e .
$$
For sufficiently small $e$ and $|c_H|$ we have $\Pi_i(\xi)\cdot\nu\ge c_2>0$ uniformly. Indeed in the zero-error limit $w\in K\cap\partial B_{\gamma_i}(s_i)\subset C_i$, so $\Pi_i(w)=w$ and $w\cdot\nu\ge\gamma_i-|s_i|>0$. Use compactness of the spheres and continuity of projection. The correction $|Z_i^\epsilon|$ is bounded by $C|x_H|\le C(1+e)$ when $|c_H|\le1$. First take $\eta_0$ in §3.1 small enough that for $B<\eta_0$ we have $D\le1$ and the required smallness of $|c_H|$ by (15). Then take $\mu$ small enough to retain nonnegativity of $Y_i\cdot\nu$ for small $e$: at a wrong contact the limiting first field is the full projection, and at a correct contact both fields are zero. For $e$ above the fixed small threshold, the entire field has size at most $C(1+e)\le C'e$. Thus
$$
             Y_i\cdot\nu\ge-Ce\quad\text{on }\Gamma_i,\qquad
             \int_{\partial^*E}e\,dS\le C(\sqrt D+RD)\le C B .
$$
Use (12) for the approximations, then bounded convergence in the volume and cap integrals, (18), and $R\ge R_0$. This proves (14) in the remaining regime of this section.

## 4. A quantitative transverse location estimate

Continue with $V=k$, $R\ge R_0$ and $\overline{\mathbb B}$ meeting $K$. Write $S(x)=s_i$ in the interior of $C_i$, ignoring ties. Test the exterior chambers minus the reference exterior chambers using $x_\ell Qs_i$ for each coordinate $\ell$ and any skew matrix of norm at most one. Use a cutoff supported in $\Omega$ and identically one on $\overline{\mathbb B}\cup K$; the cutoff terms cancel. Combining coordinates and using $QN_{ij}\cdot N_{ij}=0$ on every reference wall gives
$$
 \begin{split}
 \sum_i\int_{\mathbb R^n}(1_{A_i}-1_{C_i\setminus K})Qs_i\,dx
   &=\sum_{i<j}\tau_{ij}\int_{\Sigma_{ij}\cap\Omega}x\,(QN_{ij}\cdot\nu_i)\,dS\\
   &\quad-\sum_i\int_{\Gamma_i} x\,(Qs_i\cdot\nu)\,dS
            +\int_{\partial^* K}x\,(Qx\cdot\nu_K)\,dS .
 \end{split}
\tag{19}
$$
Here $\nu_K$ is the outward normal; on the reference caps $Qx\cdot\nu_K=Qs_i\cdot\nu_K$. The left side is $-Q(\int_E S-\int_K S)+O(W)$. The first sum on the right is $O(\mathcal D)$ by (7). Since $Qs_i\cdot\nu=Qw\cdot\nu$, replacement of $w$ by $T_*$ in the second sum costs $O(\mathcal D)$ by (9) and the area bound. Its resulting moment cancels the last term **exactly** by (9) and divergence on $K$. Using the elementary coordinate-plane skew rotations controls every component, even in odd dimension. It follows from (8), (14) and $R\ge R_0$ that
$$
                        \left|\int_{b+K} S-\int_K S\right|\le C\mathcal D .
\tag{20}
$$

For the projection $b_H$ onto $H$ we claim
$$
                        \left|\int_{b+K} S-\int_K S\right|\ge c_3\min(|b_H|,1).
\tag{21}
$$
The shift in $H^\perp$ has no effect. Write $b_H=r v$ with $v$ a unit vector in $H$. The integrand $v\cdot(S(x)-S(x+rv))$ is nonnegative and nondecreasing in $r\ge0$ away from ties by concavity of $\min_i s_i\cdot x$ on each such line. This comparison holds for a.e. $x$ for any two fixed radii. Choose a neighboring pair with $|v\cdot N_{ij}|\ge c_4>0$ using the finite spanning set of normals. On each such facet fix a closed $d$-disk $J$ of positive radius strictly inside an inner ball of $K$ and away from all other facets. For small $r>0$ the strip
$$
                       x=y-\theta v,\qquad y\in J,\quad 0<\theta<r
$$
lies in $K$ and crosses only that facet under $x\mapsto x+rv$. Its volume is $r\mathcal H^d(J)|v\cdot N_{ij}|$, and on it the integrand equals $\tau_{ij}|v\cdot N_{ij}|$. The finitely many disks give a uniform choice of small radius. This proves (21) by monotonicity.

Now take $b_0=b-b_H$ in (11). By the BV translation bound and the crude bound $2k$,
$$
          |(b+K)\triangle(b_0+K)|\le C\min(|b_H|,1)\le C\mathcal D .
$$
Together with (8), (11) and (14) this proves (5) for $R\ge R_0$.

## 5. Local calibration at all junctions

Suppose $V=k$ and $R<R_0$. If the closed ball misses $K$, §3 applies; if it lies in the interior of $K$, volume preservation allows no change. Otherwise it meets $\partial K$.

### 5.1. Reference charts without affine independence

At $p\in\partial K$ let $I$ be the active indices, those with $|p-s_i|=\gamma_i$. They are exactly the minimizers of $s_i\cdot p$. Let $M$ be the span of the differences of active vertices and $z$ the projection of zero onto their affine span. Put
$$
 a_i=s_i-z\quad\text{for all labels }i,\qquad
 u=(p-z)/|p-z| .
$$
Since $p,z\perp M$ and $a_i\in M$ for $i\in I$, we have $|p-z|^2=\rho^2+|z|^2>0$ by the active sphere equation, and $u\perp M$. Use coordinates $x=z+s u+y$ with $y\perp u$. In a chart around $p$ the inactive exterior labels are absent and
$$
 K=\{s\le F(y)\},\qquad
 F(y)=\min_{i\in I}\sqrt{\gamma_i^2-|y-a_i|^2}.
\tag{22}
$$
The minimizing branches in (22) and the exterior sectors there are given by minimizing $a_i\cdot y$ over $I$. These facts follow from (3), the strict slack at $p$ of all other inequalities, and the positive $s$ coordinate at $p$. Take the chart small enough that the graph points $z+F(y)u+y$ satisfy all inactive inequalities strictly with uniform margin, and $F$ is bounded below by a positive constant, uniformly Lipschitz and smooth off the tie planes.

Use fields
$$
                  X_E=F(y)u+y,\qquad X_i=a_i\quad(i\in I).
$$
For any pair of labels $J,L$ write $\sigma_{JL}$ for the corresponding cost in (1). All differences of the displayed fields have norm at most their costs by (22) and (1). On the reference interfaces $X_J-X_L$ equals the cost times the outward unit normal from $J$ to $L$, by the facet directions and active sphere radii.

We choose constant fields for all absent labels so **every** difference involving one has norm strictly below its cost with a uniform gap. Start with $X_j=a_j$ for $j\notin I$; then the inequalities relative to $X_E$ are already strict by the chart choice. Each inactive $a_j$ lies outside $M$: otherwise $s_j$ is in the affine span of vertices tying at $p$, hence also ties. Change the absent fields to
$$
            X_j=\operatorname{proj}_M a_j
                          +(1-\epsilon)\operatorname{proj}_{M^\perp}a_j .
$$
For sufficiently small positive $\epsilon$ the inequalities relative to $X_E$ stay strict. Distances to each active $a_i$ strictly decrease, and mutual absent distances do not increase. The latter need not yet be strict when two absent slopes differ parallel to $M$. Finally multiply **all** absent fields by a common factor $1-\epsilon'$ slightly below one, retaining the established strict inequalities by continuity and making every mutual absent distance strictly below cost. The argument covers $M=\{0\}$ and requires no restriction on $|I|$.

Choose a finite cover of $\partial K$ by smaller charts whose closures stay inside the indicated charts. Choose $R_0>0$ by compactness so that every closed ball in this case lies inside one of the original charts. All constants, including the positive margins just obtained, may now be taken uniform.

Since $\operatorname{div}X_E=d$ and all other divergences vanish, integrating the flux differences for the two partitions with a cutoff one near the change and using the volume constraint gives
$$
       \delta=\sum_{J<L}\int_{\partial^*J\cap\partial^*L\cap\mathbb B}
                  \big(\sigma_{JL}-(X_J-X_L)\cdot\nu_J\big)\,dS
\tag{23}
$$
for the actual labels in any fixed order. Indeed the reference has zero integrands, including where it agrees with the competitor. In particular the area of interfaces involving absent labels in the ball is $O(\delta)$. And since $|X_J-X_L|\le\sigma_{JL}$, the integrated squared errors
$|\nu_J-(X_J-X_L)/\sigma_{JL}|^2$ sum to at most $C\delta$. Their integrated absolute errors therefore sum to $O(B)$.

### 5.2. Wrong contacts and volumes

Let $s_*,y_*$ be the coordinates of $x_*$. Set $Y=(s-s_*+2R)u$, of divergence one and magnitude between $R$ and $3R$ in the ball. Each absent label there has volume $O(R\delta)$ by testing with $Y$; it is supported away from the boundary of the ball since the original labels agree in a collar.

For each active $i$ the wrong side is the open set
$$
           B_i=\{x:a_i\cdot y>\min_{j\in I}a_j\cdot y\}
$$
in the chart. Write $W_*=\sum_{i\in I}|A_i\cap\mathbb B\cap B_i|$ and $\mathcal W=\bigcup_{i\in I}(\Gamma_i\cap\mathbb B\cap B_i)$. Test $A_i$ on its wrong side with $Y$. There is no outer term or side flux: multiply by a cutoff equal to one near the compact change and by a bounded Lipschitz approximation to $1_{B_i}$ depending only on $y$ and vanishing off $B_i$. The outer cutoff gradient misses the wrong label volume and the other gradient is orthogonal to $Y$. Let the approximation converge pointwise to the open-set indicator. Active exterior interfaces have calibrated normals perpendicular to $Y$, so their total contribution in absolute value is $O(\mathcal D)$ by (23). Absent-label contacts cost $O(R\delta)$. Hence
$$
       W_*+\int_{\mathcal W}Y\cdot\nu\,dS
                 \le C\mathcal D+CR\delta .
$$
On every such contact $(X_E-X_i)\cdot u/\gamma_i=F(y)/\gamma_i\ge c_5>0$. Apply (23) again and use $\delta<R^d$ to obtain
$$
                   W_*+R\mathcal H^d(\mathcal W)\le C\mathcal D .
\tag{24}
$$

### 5.3. Detecting the solid, including arbitrary traces on sector walls

On any tie plane $(a_i-a_j)\cdot y=0$ with distinct active indices, for $\mathcal H^d$-almost every point of $\partial^*E$ lying on the plane, $\nu$ is parallel to its normal, hence orthogonal to $u$. Indeed the reduced boundary is covered up to a null set by countably many $C^1$ patches with the same approximate tangent a.e.; transverse intersections with a plane have zero $\mathcal H^d$ measure. By (23), since $(X_E-X_i)\cdot u/\gamma_i\ge c_5$ on any active contact, finite-boundary contacts on all tie planes together have area $O(\delta)$, including the already controlled absent labels. This deals simultaneously with multiple ties.

Use smooth mollifications $F_\epsilon$ converging uniformly to $F$ on the ball's projection with uniformly bounded gradient, using the larger chart. Let
$$
 q_\epsilon=s-F_\epsilon(y),\qquad
 Z_\epsilon=(y-y_*)+\big((y-y_*)\cdot\nabla F_\epsilon(y)\big)u .
$$
Then $|Z_\epsilon|\le CR$, $\operatorname{div}Z_\epsilon=d$ and $Z_\epsilon\cdot\nabla q_\epsilon=0$. Test $1_E-1_K$ against the divergence of
$\zeta\tanh(j q_\epsilon)Z_\epsilon$, with $\zeta$ a smooth cutoff, zero outside a compact subset of $\mathbb B$, between zero and one and identically one near the change. The cutoff derivative drops out by agreement there, and the derivative of the hyperbolic tangent drops out by tangency. At fixed $j$, let $\epsilon\to0$. The reference flux vanishes in the limit because $s=F(y)$ on the reference boundary. On correct active contacts off all tie planes the limiting field is tangent to the level sets of $s-F(y)$, so it is orthogonal to $X_E-X_i=F(y)u+y-a_i$ by differentiating the corresponding branch of (22). The integral over these contacts is bounded in the limit by $CR$ times the integrated normal error by dominated convergence. On wrong contacts, absent contacts and tie planes use just the uniform size bound. We obtain
$$
 \left|d\int_{\mathbb B}(1_E-1_K)\tanh(j(s-F(y)))\,dx\right|
     \le CR\left(B+\mathcal H^d(\mathcal W)+\delta\right)
     \le C\mathcal D .
$$
Finally $j\to\infty$ gives $d|E\triangle K|$ on the left by the sign in (22). Together with (24) and the absent-label volume bound this controls the total label mismatch even in the original alignment. This proves (5) at small radii. Undoing the normalization proves the upper estimate in full.

## 6. Rigidity and sharpness

If $\delta=0$ then $\Delta=0$. For $V>0$, a sequence of spine translations attaining mismatch tending to zero stays bounded since $E$ is bounded up to null sets and the finite volume is positive. Translation continuity and a subsequence therefore give equality with a reference placement. At $V=0$ the placement was already fixed by the ends. The converse follows from invariance of insertion cost along the spine.

Fix any $R,V$ and choose a point far enough along the relative interior of an exterior facet so the radius-$R$ ball there contains just its two labels $i,j$ separated by a plane. In orthonormal coordinates $(y,z')\in\mathbb R^d\times\mathbb R$ centered there with this plane at zero, replace it locally by
$$
                    z'=\epsilon R\phi(y/R)
$$
for a fixed nonzero smooth $0\le\phi\le1$ supported in $B_{1/4}^d$ and $0<\epsilon<1/4$. The finite label, if present, is unchanged. The new strip of the lower label in the upper sector cannot match in any finite-distance placement: those preserve the sectors and can only remove portions of them to insert the solid. The original alignment gives precisely this mismatch. Hence
$$
          \Delta=\epsilon R^{d+1}\int\phi,\qquad
          \delta=\tau_{ij}R^d\int(\sqrt{1+\epsilon^2|\nabla\phi|^2}-1)
                       \asymp\epsilon^2R^d .
$$
This gives both sharpness assertions. $\square$

## Sources and scope

* [LM] Gary Lawlor and Frank Morgan, [*Paired calibrations applied to soap films, immiscible fluids, and surfaces or networks minimizing other norms*](https://msp.org/pjm/1994/166-1/pjm-v166-n1-p04-p.pdf#page=9), Theorem 2.1 and Examples 2.2. In particular the qualitative minimizing cone with vertex-distance tensions is classical.
* [FMP] Alessio Figalli, Francesco Maggi and Aldo Pratelli, [*A mass transportation approach to quantitative isoperimetric inequalities*](https://people.math.ethz.ch/~afigalli/papers-pdf/A-mass-transportation-approach-to-quantitative-isoperimetric-inequalities.pdf), Theorem 1.1 and §2. Their quantitative Wulff estimate concerns the finite set up to **arbitrary** translations. Here the prescribed ends constrain translations and all infinite labels enter the estimate.
* [L] [Full-partition stability for weighted lenses](https://github.com/blakestone-x/math/blob/9863c6abb4c88f4cf585de3f442641579f21931b/Square-Partitions/weighted-infinite-lens-full-stability-3440/theorem.md) and [the all-radius extension](https://github.com/blakestone-x/math/blob/a540bd301fa407502fb2b86c092da77c9bed75f7/Square-Partitions/weighted-infinite-lens-stability-all-radii-3442/theorem.md). They address the two-exterior case (rank one), with arbitrary strict tensions. For the infinite double bubble problem see also [Bronsard and Novack](https://arxiv.org/abs/2401.08063).
* [S] [Sharp stability for simplex fans with at most one finite chamber](https://github.com/blakestone-x/math/blob/c22ec36ee263af50f96d77f693e763f6e7602471/Square-Partitions/sharp-simplex-fan-one-finite-stability-3453/theorem.md). The present proof reuses its skew moments and local tangential tests. The projection and polar fields, transverse pulse argument and contraction of inactive labels allow general nonregular, nonsimplicial fan data in place of the equal-tension simplex identities.

A literature screen on 2026-12-17 included paired calibrations for immiscible fluids, weighted cone partitions, quantitative stability of local partitions, lens partitions and multiple bubbles. The distance/excess formulation is of the type in Bonacini, Cristoferi and Topaloglu, [*A stability inequality for planar lens partition*](https://doi.org/10.1017/prm.2025.2), (2.8)–(2.11). We make no claim of historical priority. This is an inequality for compact perturbations of the specified ends, not a classification of all locally minimizing ends; compare the distinct setting of [Neumayer, Novack and Skorobogatova](https://arxiv.org/abs/2606.07468). The constant need not be uniform over changing polytopes. The proof does not treat an arbitrary tension matrix or multiple positive finite volumes.
