# Sharp quantitative stability of the planar Reuleaux partition

## Abstract

The Reuleaux partition consists of a finite Reuleaux triangle and three infinite regions bounded at infinity by a triod. For every compact perturbation preserving the finite area and supported in an arbitrary ball of radius $R$, we prove
$$
                      \Delta^2\le C R^3\delta
$$
with a universal constant. Here $\delta$ is the perimeter excess and $\Delta$ counts the area of label mismatch of **all four** chambers modulo rigid motions. Both powers are sharp, uniformly in the prescribed finite area. The proof applies directly to finite-perimeter partitions. It uses a paired calibration, a sectorwise divergence test, and a skew transport identity that pins the finite chamber to the exterior triod.

## 1. Problem and result

Novaga, Paolini and Tortorelli [NPT] proved qualitative uniqueness for these planar prescribed areas. Bonacini, Cristoferi and Topaloglu [BCT] proved quantitative stability for the standard lens, and in the introduction singled out the peanut and the Reuleaux triangle for future investigation. We treat the **Reuleaux** question here in the full-partition metric of [BCT, (2.8)–(2.11)]. The peanut, which has two finite regions, is not covered.

Take three points $s_1,s_2,s_3$ forming an equilateral triangle of side one centered at zero. Set
$$
 C_i=\{x:s_i\cdot x\le s_j\cdot x\text{ for all }j\},\qquad
 K=\bigcap_{i=1}^3\overline B_1(s_i),\quad k=|K|.
$$
The cones $C_i$ are sectors of angle $120^\circ$ about the unit vectors $v_i=-\sqrt3\,s_i$. On the common ray of $C_i,C_j$ the normal pointing from $i$ to $j$ is $N_{ij}=s_i-s_j$. On $C_i$ the farthest of the centers is $s_i$, so the corresponding arc of $\partial K$ is on the unit circle about $s_i$. For area $m>0$ put $\lambda=\sqrt{m/k}$ and take the reference
$$
 \mathcal R_m=(\lambda K,\ C_1\setminus\lambda K,\ C_2\setminus\lambda K,\ C_3\setminus\lambda K).
$$

Let $\mathcal X=(E,A_1,A_2,A_3)$ be a partition into sets of locally finite perimeter in the plane with $|E|=m$. Suppose that after an isometry, $\mathcal X$ agrees with $\mathcal R_m$ outside a compact subset of a ball $\mathbb B=B_R(x_*)$ with arbitrary center. Work in this alignment. Null sets are disregarded; $P$ counts each pairwise interface once. Define
$$
 \delta=P(\mathcal X;\mathbb B)-P(\mathcal R_m;\mathbb B),\qquad
 \Delta=\inf_U\frac12\sum_{i=0}^3|\mathcal X_i\triangle U((\mathcal R_m)_i)|,
\tag{1}
$$
where $U$ ranges over Euclidean isometries and $0$ indexes the finite chamber. By locality any larger bounded open neighborhood gives the same perimeter difference. The infimum in (1) is realized by the identity: an isometry changing a labeled sector direction gives infinite mismatch at infinity, and a translation must be parallel to every ray to avoid infinite mismatch in strips. The three fixed labeled directions force the orthogonal part to be the identity. Thus $\Delta$ is the actual area where the labels disagree.

**Theorem.** There is an absolute constant $C$ such that for all $m,R>0$,
$$
                     \boxed{\ \Delta^2\le C R^3\delta.\ }
\tag{2}
$$
The supremum of $\Delta^2/\delta$ over the class with $\delta>0$ is bounded below by $cR^3$ for an absolute $c>0$. Even at fixed $m,R$ no smaller exponent of $\Delta$ in the lower bound for $\delta$ is possible.

Dilation by $1/\lambda$ multiplies $\Delta$ by $\lambda^{-2}$ and $R,\delta$ by $\lambda^{-1}$. Hence take $m=k$ from now on. Write $dS=d\mathcal H^1$, $\Gamma_i=\partial^* E\cap\partial^* A_i$, $\Sigma_{ij}=\partial^* A_i\cap\partial^* A_j$, $\nu=\nu_E$ and $\nu_i=\nu_{A_i}$ for outer normals. We use the finite-perimeter partition decomposition into these pairwise interfaces up to $\mathcal H^1$-null sets.

## 2. Defects and a skew moment

Denote by $\mathcal C$ the three full sectors without the finite chamber. On $\Gamma_i$ write $w=s_i+\nu$. We have
$$
 \delta=\frac12\sum_{i<j}\int_{\Sigma_{ij}}|\nu_i-N_{ij}|^2\,dS+D,
 \qquad D=\int_{\partial^*E} w\cdot\nu\,dS-2k\ge P_K(E)-2k\ge0 ,
\tag{3}
$$
where $P_K$ denotes anisotropic perimeter for the support function of $K$. Indeed, integrate the constant fields $s_i$ on $A_i$ and compare with $C_i$ on a large ball containing $K$ and the perturbation. The common outer boundary terms cancel. Since the cone normals are $N_{ij}$, the cone perimeter in that ball equals
$$
 \sum_{i<j}\int_{\Sigma_{ij}} N_{ij}\cdot\nu_i\,dS
                   -\sum_i\int_{\Gamma_i}s_i\cdot\nu\,dS
$$
with the first integrals restricted to the ball. For the reference $w=x$ on the arcs, so its excess over the cone perimeter is $2k$ by divergence. This gives (3), using $K\subset\overline B_1(s_i)$ for the support function bound and the Wulff inequality. The quantitative Wulff inequality [FMP, Theorem 1.1] gives a translate $b+K$ with
$$
                    |E\triangle(b+K)|\le C\sqrt D .
\tag{4}
$$
We can take the best translate since the overlap is continuous and $E$ is bounded up to null sets.

Use the Brenier map $T$ from $E$ to $K$ for Lebesgue measure, extended as a bounded gradient of a convex function with values in $K$ almost everywhere. We recall the details used here from [FMP, §2, in particular (2.16)–(2.18), (2.24)–(2.27)]. Its distributional derivative is a symmetric positive semidefinite matrix measure, and $\det\nabla T=1$ almost everywhere in $E$. Write $T_*$ for the inner BV trace on $\partial^*E$ and $E^{(1)}$ for the density-one set. Then
$$
 2k\le\int_E\operatorname{tr}\nabla T\,dx\le\operatorname{Div}T(E^{(1)})
 =\int_{\partial^* E}T_*\cdot\nu\,dS .
$$
On $\Gamma_i$ we have $|T_*-s_i|\le1$, and hence $|w-T_*|^2\le2(w-T_*)\cdot\nu$. Thus
$$
                \int_{\partial^*E}|w-T_*|^2\,dS\le2D .
\tag{5}
$$
This signed contact estimate is also used for the weighted lens in [L, §2].

Let $Q$ denote rotation through $90^\circ$. Since $Q$ is skew and $DT$ is symmetric, $\operatorname{Div}(QT)=0$ **as a measure**. Apply the BV divergence formula componentwise to $x_\ell QT$, with a smooth cutoff equal to one near the bounded $E$ as in the preceding application to $T$. Integration over $E^{(1)}$ gives
$$
  \int_{\partial^* E} x\,(QT_*\cdot\nu)\,dS
      =\int_E QT\,dx=Q\int_K x\,dx=0 .
\tag{6}
$$
The last equality is rotational symmetry of $K$. The identity uses the whole Hessian measure, not just its absolutely continuous part.

We can assume $\delta<R$ since otherwise $\Delta\le\pi R^2$ gives (2). In $\mathbb B$ the reference perimeter is at most $CR$ for every radius (three lines and three fixed circular arcs), so the same holds for the actual perimeter there. Put $\mathcal D=R^{3/2}\sqrt\delta$.

## 3. A divergence test for the exterior sectors

Define the wrong-sector area
$$
             W=\sum_{i=1}^3 |A_i\setminus C_i| .
$$
We always have $\Delta\le W+|E\triangle K|$. We first consider radii $R\ge R_0$, where $R_0>0$ will be a fixed small absolute constant chosen in §5. We also handle **every** radius when $\overline{\mathbb B}$ misses $K$.

Use coordinates $x=s v_i+u Qv_i$ for each sector. In them $C_i=\{s\ge |u|/\sqrt3\}$. Put
$$
 Y_i^\epsilon(x)=
       \left(\frac{|u|}{\sqrt3}v_i+u Qv_i\right)
            \psi_\epsilon\left(\frac{|u|}{\sqrt3}-s\right)
$$
where $\psi_\epsilon$ is Lipschitz, zero for nonpositive inputs, one for inputs at least $\epsilon$, and between zero and one. These locally Lipschitz fields satisfy
$$
 Y_i^\epsilon\in C_i,\qquad
 Y_i^\epsilon=0\text{ on }C_i,\qquad
 \operatorname{div}Y_i^\epsilon
      =\psi_\epsilon\left(\frac{|u|}{\sqrt3}-s\right)
                \longrightarrow 1_{\mathbb R^2\setminus C_i}
\tag{7}
$$
almost everywhere. Indeed the vector multiplying the cutoff lies along a sector ray and is orthogonal to the cutoff gradient. In particular, dropping the superscript,
$$
                  (Y_i-Y_j)\cdot N_{ij}\le0 .
\tag{8}
$$

Suppose first that the ball meets $K$ in its closure and $R\ge R_0$, or that it misses $K$ and $|x_*|\le 5R$. In the first case take a ball $\Omega=B_{C_0 R}(0)$ containing $K$ and $\overline{\mathbb B}$, with $C_0$ absolute once $R_0$ is fixed. The reference and actual perimeters there are $O(R)$. In the second case use $\Omega=\mathbb B$; then $E=K$ by volume preservation and there are no finite-chamber contacts in $\Omega$. In either case $|Y_i|\le CR$ on $\Omega$. Integrate the divergence on the actual exterior chambers minus that on the reference chambers. The partitions agree near the boundary of $\Omega$, and the reference fields vanish on their respective sectors, including their boundaries. We obtain
$$
 \sum_i\int_{\Omega\cap A_i}\operatorname{div}Y_i\,dx
   =\sum_{i<j}\int_{\Omega\cap\Sigma_{ij}}(Y_i-Y_j)\cdot\nu_i\,dS
           -\sum_i\int_{\Omega\cap\Gamma_i}Y_i\cdot\nu\,dS .
\tag{9}
$$
The same subtraction can be made with a cutoff supported in $\Omega$ and equal to one near the change; away from it the reference fluxes vanish. The first sum is bounded above by $C\mathcal D$ by (8), (3), the perimeter bound and Cauchy–Schwarz.

The sign at the finite chamber is essential. We claim on $\Gamma_i$ that
$$
                 Y_i\cdot\nu\ge -C|Y_i|\,|w-T_*| .
\tag{10}
$$
In fact, write $\eta=|w-T_*|$. For both other centers $s_j$ we have $|\nu+N_{ij}|=|w-s_j|\le1+\eta$. As $\eta$ is bounded, $\nu\cdot N_{ij}\le-1/2+C\eta$. In the coordinates of $C_i$, the two vectors $N_{ij}$ are $(-\sqrt3/2,\pm1/2)$, giving $\sqrt3\nu_s-|\nu_u|\ge1-C\eta$. If $\nu_s\ge\sqrt3/2$, then $\nu_s-\sqrt3|\nu_u|\ge0$ by unit length. Otherwise
$$
             \nu_s-\sqrt3|\nu_u|
                \ge\sqrt3-2\nu_s-C\eta\ge-C\eta .
$$
This proves (10) by the formula for $Y_i$. Thus the second term in (9) is bounded above by $C\mathcal D$ as well, by (5). Letting $\epsilon\downarrow0$ in the left side, we get
$$
                         W\le C\mathcal D .
\tag{11}
$$

For completeness, if $\overline{\mathbb B}$ misses $K$ and $|x_*|>5R$, the reference on the ball is again just a cone partition and $E=K$ by volume. At most one ray can meet $\overline{\mathbb B}$: points there on distinct rays would be at distance greater than $2R$ since each has modulus greater than $4R$ and the angle is $120^\circ$. Replace the cone apex for this local test by a point $a$ at distance $O(R)$ from $x_*$ so that the shifted sectors agree with the originals in the ball. If no ray meets the ball and the label is $i$, take $a=x_*-3R v_i$. If a ray meets it, let $b_0$ be a point of this ray in the closed ball and take $a=b_0-3R v$ for its outward unit direction $v$. The whole open ball then lies ahead of $a$ in direction $v$, with the same separating line and two labels. Apply (7)–(9) to $x-a$ in $\mathbb B$; there is no finite contact, and the test fields have size $O(R)$. This proves (11) again. Whenever the ball misses $K$, (2) now follows.

## 4. The finite chamber cannot slide

We remain in the first case of §3, with $R\ge R_0$ and $\overline{\mathbb B}$ meeting $K$. Write $S(x)=s_i$ on the interior of $C_i$ (values on the rays do not matter). On the same $\Omega$ test the exterior chambers against the full cones without the finite chamber, using fields $x_\ell Qs_i$ for $\ell=1,2$. Since $QN_{ij}\cdot N_{ij}=0$, there is no cone contribution at the rays. Combining the two identities,
$$
 \sum_i\int_{\mathbb R^2}(1_{A_i}-1_{C_i})Qs_i\,dx
   =\sum_{i<j}\int_{\Omega\cap\Sigma_{ij}}x\,(QN_{ij}\cdot\nu_i)\,dS
       -\sum_i\int_{\Gamma_i}x\,(Qs_i\cdot\nu)\,dS .
\tag{12}
$$
The left side is $-\int_E Q S(x)\,dx+O(W)$. The first term on the right is $O(\mathcal D)$ by (3). In the last term $Qs_i\cdot\nu=Qw\cdot\nu$ exactly. Replace $w$ by $T_*$ at a cost of $O(\mathcal D)$ by (5), $|x|\le C_0 R$ and the perimeter bound. The resulting integral vanishes by (6). Hence
$$
 \left|\int_E S(x)\,dx\right|\le C\mathcal D,\qquad
 \left|\int_{b+K} S(x)\,dx\right|\le C\mathcal D
\tag{13}
$$
by (11), (4) and $R\ge R_0$.

We show that
$$
               \left|\int_{b+K} S(x)\,dx\right|
                         \ge c\min(|b|,1) .
\tag{14}
$$
The integral vanishes at $b=0$ by threefold symmetry. Write $b=r v$, $v$ a unit vector. Since $S$ is the a.e. gradient of $\min_i s_i\cdot x$, the function $v\cdot(S(x)-S(x+rv))$ is nonnegative and nondecreasing in $r\ge0$ away from ties, by concavity on lines. These comparisons hold for almost every $x$ for any fixed pair of radii. It suffices to get a uniform linear bound on the integral over $K$ for small positive $r$.

Choose a pair with $|v\cdot N_{ij}|\ge1/2$, possible by the three equally spaced unoriented normals. Take a fixed-length closed subsegment $J$ of its ray strictly inside a ball about zero contained in $K$, away from zero and the other rays. For all sufficiently small $r$ the strip $x=y-\theta v$, $y\in J$, $0<\theta<r$, lies in $K$ and $[x,x+rv]$ crosses only this ray. The area of the strip is $|J|_1 r |v\cdot N_{ij}|$, where $|J|_1$ denotes length. The integrand on it is $|v\cdot N_{ij}|$. This proves (14) by monotonicity, with constants independent of $v$ since there are only three choices of ray.

By (13)–(14), the BV translation inequality for $K$ and the trivial bound $2k$ give $|(b+K)\triangle K|\le C\mathcal D$. Together with (4) and (11), this proves (2) for $R\ge R_0$.

## 5. Small perturbation balls, including the triple points

Assume $R<R_0$ and the closed ball meets $K$. If it lies inside $\operatorname{int} K$, the volume constraint gives no change. Otherwise it meets $\partial K$. We use a local calibration by translates of the graph of the **reference** finite boundary. No graph assumption is imposed on the competitor.

Choose $R_0$ so small that each such ball is contained in one of the following two kinds of fixed open charts. In coordinates $(s,z)$, the reference solid is locally $\{s\le F(z)\}$ with $F$ uniformly Lipschitz.

* At an ordinary arc only the exterior label $i$ occurs, and $F(z)=(s_i)_s+\sqrt{1-(z-(s_i)_z)^2}$ in axes with first direction the outward normal at the chart center $p$. Shrink the chart so $F$ is smooth with bounded derivatives up to order two and $|(F(z),z)-p|\le1/4$.
* At a vertex use the first direction along the outgoing ray, and the second along $N_{ij}$. Then $s_i=(a,1/2)$, $s_j=(a,-1/2)$ with $a=-1/(2\sqrt3)$, and
$$
             F(z)=a+\sqrt{1-(|z|+1/2)^2}.
$$
  Indeed the third center is the vertex itself and its disk constraint is inactive there. The two exterior labels are $i$ below $z=0$ and $j$ above. Take the chart small enough that $F-a$ has a fixed positive lower bound and both smooth branches have bounded first and second derivatives.

These charts exist by the explicit circle equations. A finite subcover of the compact boundary and its Lebesgue number give the claimed uniform choice of $R_0$ (equivalently, cover by smaller concentric balls whose doubles stay in the charts).

Define $X_E=(F(z),z)$ and put $X_i=s_i$ for each active exterior label. In an ordinary chart set both absent-label fields equal to $(s_i+p)/2$; in a vertex chart set the remaining field equal to $(s_i+s_j)/2$. Then
$$
             |X_I-X_J|\le1
$$
for all labels, with a uniform strict margin for every pair containing an absent label. For an ordinary chart this follows from the $1/4$ bound. At a vertex $X_E$ belongs to both unit disks about $s_i,s_j$, so it has distance at most $\sqrt3/2$ from their midpoint. The differences $X_I-X_J$ equal the outward normal of $I$ towards $J$ on every reference interface in the chart. Moreover $\operatorname{div}X_E=1$, while all other fields are constant. Comparing fluxes on the two partitions, using preservation of $|E|$ and agreement near $\partial\mathbb B$, gives exactly
$$
 \delta=\sum_{I<J}
  \int_{\mathbb B\cap\partial^* I\cap\partial^* J}
       \big[1-(X_I-X_J)\cdot\nu_I\big]\,dS .
\tag{15}
$$
Here $I,J$ denote actual chambers in any fixed order. Consequently interfaces involving absent labels have total length $O(\delta)$. The integrated squared error of $\nu_I$ from $X_I-X_J$ on all interfaces in the ball is at most $2\delta$, and the integrated absolute error is $O(\sqrt{R\delta})$ by the length bound.

Let $s_*$ and $z_*$ be the coordinates of the ball center. The horizontal field $Y=(s-s_*+2R,0)$ has divergence one and its first component lies between $R$ and $3R$ in the ball. Absent chambers in the ball are supported away from its boundary, hence have total area $O(R\delta)$ by testing with $Y$.

In a vertex chart define the wrong-side contact set
$$
 \mathcal W=\mathbb B\cap
   \big((\Gamma_i\cap\{z>0\})\cup(\Gamma_j\cap\{z<0\})\big)
$$
and $W_{\rm loc}=|\mathbb B\cap A_i\cap\{z>0\}|+
|\mathbb B\cap A_j\cap\{z<0\}|$. Integrating $\operatorname{div}Y$ on these wrong-side regions gives
$$
               W_{\rm loc}+\int_{\mathcal W}Y\cdot\nu\,dS
                          \le C R\sqrt{R\delta}+CR\delta .
$$
Indeed $Y$ has zero flux through the dividing line, there is no outer term, and the active exterior contact has calibrated normal $\pm N_{ij}$ orthogonal to $Y$. Thus those actual exterior fluxes are bounded by the integrated absolute error times $3R$, while the absent-label interfaces contribute $O(R\delta)$. One may approximate the side indicators by functions of $z$ vanishing on the dividing line. Both $X_E-X_i$ and $X_E-X_j$ have first component $F-a\ge c>0$. Using the error estimate on the wrong contacts and $\delta<R$ therefore yields
$$
                W_{\rm loc}+R\mathcal H^1(\mathcal W)
                          \le C\mathcal D .
\tag{16}
$$
In an ordinary chart take both terms to be zero.

Finally put $q=s-F(z)$ and $z_c=z_*$, except that in a vertex chart with the closed ball meeting $z=0$ take $z_c=0$. The field
$$
                     Z=(z-z_c)(F'(z),1)
$$
is Lipschitz on the ball, defining it to be zero at the vertex-chart kink if present. It has size $O(R)$, divergence one and $Z\cdot\nabla q=0$ almost everywhere. At a correct active contact on a smooth branch we have $Z\cdot(X_E-X_i)=0$ for its corresponding label $i$ by differentiating that branch's circle equation. At a kink $Z$ vanishes.

Test $1_E-1_K$ against the divergence of $\tanh(\ell q)Z$, with a smooth cutoff between zero and one compactly supported in the ball and equal to one near the perturbation. The cutoff gradient disappears by agreement there, and the derivative of $\tanh(\ell q)$ disappears by tangency. There is no reference term since $q=0$ on the local reference boundary. As $\ell\to\infty$, the volume integral tends to $|E\triangle K|$ by the sign of $q$. On the actual boundary, use the integrated error on the correct contacts, the crude field bound on wrong and absent contacts and (16). We get
$$
 |E\triangle K|\le CR\big(\sqrt{R\delta}+\mathcal H^1(\mathcal W)+\delta\big)
                  \le C\mathcal D .
$$
All remaining mismatch in the ball is bounded by $W_{\rm loc}$ and the area of the absent labels. This proves (2) also for small radii, and rescaling restores arbitrary $m$.

## 6. Sharpness

For any $m,R$, choose the perturbation center sufficiently far out along a single exterior ray that the whole ball contains just the two adjacent reference labels. In coordinates along the ray and its normal centered there, replace the straight line by $z=\epsilon R\phi(s/R)$, with a fixed smooth nonzero $0\le\phi\le1$ supported in $(-1/4,1/4)$ and $0<\epsilon<1/4$. Keep the finite chamber unchanged. There is no motion reducing the mismatch by §1, so
$$
 \Delta=\epsilon R^2\int\phi,\qquad
 \delta=R\int\left(\sqrt{1+\epsilon^2|\phi'|^2}-1\right)
                      \asymp R\epsilon^2 .
$$
Thus $\Delta^2/\delta\asymp R^3$ uniformly, and $\epsilon\downarrow0$ proves the exponent claim. $\square$

## References and scope

* [BCT] Marco Bonacini, Riccardo Cristoferi and Ihsan Topaloglu, [*A stability inequality for the planar lens partition*](https://arxiv.org/pdf/2407.21677), introduction p. 3, (2.8)–(2.11), Theorem 2.5; [published version](https://doi.org/10.1017/prm.2025.2).
* [NPT] Matteo Novaga, Emanuele Paolini and Vincenzo Maria Tortorelli, [*Locally isoperimetric partitions*](https://arxiv.org/pdf/2312.13709), Theorem 4.5.
* [FMP] Alessio Figalli, Francesco Maggi and Aldo Pratelli, [*A mass transportation approach to quantitative isoperimetric inequalities*](https://people.math.ethz.ch/~afigalli/papers-pdf/A-mass-transportation-approach-to-quantitative-isoperimetric-inequalities.pdf), Theorems 1.1 and 2.3 and the trace and transport formulas in §2.
* [L] [Sharp full-partition stability for the weighted infinite double bubble](https://github.com/blakestone-x/math/blob/9863c6abb4c88f4cf585de3f442641579f21931b/Square-Partitions/weighted-infinite-lens-full-stability-3440/theorem.md), §2. The present calculation of the contact estimate is included in full.
* For a distinct notion of stability, see Emanuel Milman and Botong Xu, [*Standard bubbles (and other Möbius-flat partitions) on model spaces are stable*](https://arxiv.org/abs/2504.11185), on second variations under regular infinitesimal perturbations.

A literature screen on 2026-12-17 included quantitative stability for the Reuleaux (also spelled Releaux) partition, the peanut and lens, triod-ended locally isoperimetric partitions and standard bubbles. No matching full-partition quantitative Reuleaux theorem was located in that screen. This comparison is not a priority claim. The result is about three infinite regions and one finite region, not the constant-width extremal area problem, the peanut or perturbations without a bounded support radius.
