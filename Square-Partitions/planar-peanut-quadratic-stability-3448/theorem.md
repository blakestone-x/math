# Quadratic stability of the planar peanut partition

## Abstract

For every two positive finite areas and every fixed perturbation radius, we prove a quadratic perimeter-deficit inequality for the standard planar peanut with two infinite regions. The distance counts the area of mismatch of all four labels, modulo a common isometry. We use the general planar selection and improved-convergence theorems of Bonacini, Cristoferi and Topaloglu. The main geometric step is to show that the only compactly supported constrained null mode of the peanut, in normal coordinates, is horizontal translation. This includes unequal areas, where the interface of the two finite regions is curved. The proof gives the sharp power of the distance but does not optimize the dependence of the constant on the radius or the areas.

## 1. Statement and inputs

Let $m_1,m_2>0$. The reference $\mathcal P$ has two finite cells of these areas, with label 1 on the left and label 2 on the right, and two infinite cells $A,B$ below and above, respectively. Its exterior interface consists of two rays of the horizontal axis. The precise construction is given in §2.

For $R>0$ consider labeled partitions $\mathcal X$ into sets of locally finite perimeter with these areas and two infinite cells, agreeing after an isometry with $\mathcal P$ off a compact subset of some $B_R(x_*)$ of arbitrary center. Work in this alignment. With $P$ counting each interface once, put
$$
 \delta=P(\mathcal X; B_R(x_*))-P(\mathcal P;B_R(x_*)),\qquad
 d(\mathcal X,\mathcal P)=\tfrac12\sum_i|\mathcal X_i\triangle\mathcal P_i|,
 \qquad
 \Delta=\inf_U d(\mathcal X,U\mathcal P),
\tag{1}
$$
where the sum includes the infinite labels and $U$ runs over rigid motions. Null sets are disregarded. By locality, one may evaluate the perimeter difference in any larger bounded open neighborhood. A placement at finite distance must preserve the two oriented exterior half-planes: otherwise the mismatch has infinite area. Horizontal translations and reflection in a vertical line leave the excess unchanged, as seen in a sufficiently large rectangle whose sides meet only the straight rays: the total length of the two tails is unchanged. Thus (1) is independent of alignment.

**Theorem.** For every $m_1,m_2,R>0$ there is $c(m_1,m_2,R)>0$ such that every such partition satisfies
$$
                            \delta\ge c(m_1,m_2,R)\Delta^2.
\tag{2}
$$
No smaller power of $\Delta$ is possible, even with $m_1,m_2,R$ fixed.

The peanut is one of the two configurations named for future stability investigations in the introduction of [BCT]. We use two published inputs:

* [NPT, Definition 3.1, Corollary 3.4 and Theorem 4.5]: the planar standard four-partition of this type is locally isoperimetric and unique for the given areas up to isometries. In particular it is uniquely minimizing in the compact-perturbation sense of [BCT]: an equal-cost competitor would itself be locally isoperimetric, by comparing in a ball containing both its change and any further compact variation. Symmetry across the horizontal axis exchanges the infinite labels, and the equal-area case also has the vertical reflection exchanging the finite labels.
* [BCT, Theorems 3.2 and 3.8]: if (2) fails for a fixed $R$ at such a planar uniquely minimizing reference with at least two infinite regions, there are competitors $\mathcal X_j$ with $\Delta_j>0$,
$$
     d(\mathcal X_j,\mathcal P)\to0,\qquad \delta_j/\Delta_j^2\to0,
\tag{3}
$$
  whose boundaries are images of the reference boundary by diffeomorphisms converging to the identity in $C^1$ on the arcs, mapping vertices to vertices and equal to the identity outside a **fixed**, possibly enlarged, ball. Indeed Theorem 3.2 gives vanishing of the selection constant, and (3) uses Theorem 3.8, (3.27), with properties (i) and (iii) for one fixed auxiliary parameter. We use only the displacement control, not a bound on the values of a map along unbounded rays.

We now give the exact standard family, check its area rank, and rule out (3).

## 2. Peanut geometry and area coordinates

Use $(x,z)$ for the horizontal and vertical coordinates. Let $h>0$ and $-\pi/6<\omega<\pi/6$. Put
$$
 \theta_1=\pi/6-\omega,\qquad \theta_2=\pi/6+\omega,\qquad
 p_i=\frac{\cos\theta_i-1/2}{h},\qquad r_i=\frac1{p_i},
$$
$$
 \beta_1=\sin\theta_1,\qquad\beta_2=-\sin\theta_2,\qquad
 D_i=r_i\sin\theta_i,\quad c_i=-\beta_i r_i .
$$
Both $p_i$ are positive. Assign points to the **least** of the four scores
$$
 f_A=z/2,\quad f_B=-z/2,\qquad
 f_i=\tfrac{p_i}{2}(x^2+z^2-h^2)+\beta_i x-h/2,\quad i=1,2 .
\tag{4}
$$
Ties are null.

### 2.1. Standardness

Here is a direct check against the stereographic definition in [NPT]. Choose $a,L$ so that in coordinates $X=x-a$ the last two scores become
$$
              f_i=\tfrac{p_i}2(X^2+z^2-L^2)+(\beta_i+p_i a)X .
$$
The required equations $p_i(a^2+L^2-h^2)+2\beta_i a=h$ are nonsingular linear equations for $a$ and $a^2+L^2$, since $\beta_1>0>\beta_2$. To see that the resulting $L^2$ is positive, put $b_i=\beta_i+p_i a$. The equations and $\beta_i^2+(p_i h+1/2)^2=1$ give
$$
 b_i^2+p_i^2L^2=3/4,\qquad
 (b_1-b_2)^2+(p_1-p_2)^2L^2=1.
$$
For the second identity use $\beta_1-\beta_2=\cos\omega$ and $(p_1-p_2)h=\sin\omega$. Hence $b_1b_2+p_1p_2 L^2=1/4$ and
$$
            (\beta_1p_2-\beta_2p_1)^2L^2=(3/4)^2-(1/4)^2=1/2 .
$$
Take $L>0$. Under the inverse stereographic parametrization
$$
       \frac{(2LX,2Lz,X^2+z^2-L^2)}{X^2+z^2+L^2}
$$
the scores, multiplied by the common positive factor $2L/(X^2+z^2+L^2)$, are scalar products with the four vectors $(0,\pm1/2,0)$ and $(b_i,0,p_iL)$. Their mutual distances are one. Subtracting their centroid, negating and scaling to unit length gives four equidistant points on the unit sphere whose nearest-point cells yield exactly (4). This proves standardness up to translation and dilation, both preserving local isoperimetry with the corresponding areas.

### 2.2. Arcs

The two inner junctions are $J_\pm=(0,\pm h)$. In $z\ge0$, the disk $f_i\le f_B$ has center $(c_i,-r_i/2)$ and radius $r_i$. Thus its horizontal section is centered at $c_i$ with half-width
$$
             g_i(z)=\sqrt{r_i^2-(z+r_i/2)^2},\qquad 0\le z\le r_i/2.
$$
We have $g_i(h)=D_i$. Between the junctions the separator is $x=S(z)$, where
$$
 \kappa=p_1-p_2,\qquad
 S(z)=\frac{\kappa(h^2-z^2)}
            {\sqrt{1-\kappa^2 z^2}+\cos\omega},\quad |z|\le h .
\tag{5}
$$
This formula includes $\kappa=0$.

For clarity, when $0\le z<h$, $g_i(z)-D_i\ge(h-z)/\sqrt3$ by differentiating $g_i$, and
$|S(z)|\le (h^2-z^2)/(2\sqrt3 h)<(h-z)/\sqrt3$. Hence $S$ lies inside both intervals. It is the root of $f_1=f_2$ with positive horizontal derivative of $f_1-f_2$. If $\kappa>0$, the other root is at most $-2\sqrt3 h$, outside the right disk since
$$
          g_i(0)-D_i=h\cot((\pi/3+\theta_i)/2)\le\sqrt3 h .
$$
For $\kappa<0$ that root is at least $2\sqrt3 h$, outside the left disk. Thus on the overlap label 1 wins to the left of $S$ and label 2 to the right. The leftmost endpoint belongs to the left disk and the rightmost to the right disk: an opposite ordering would violate that same score comparison just inside the overlap. Above $h$ the intervals are disjoint by strict shrinkage. Below zero reflect the picture.

The outer tips on the horizontal axis are
$$
        L_0=(-D_1-\sqrt3 r_1/2,0),\qquad
        R_0=(D_2+\sqrt3 r_2/2,0).
$$
This gives four circular outer arcs, one central arc or segment, and two straight exterior rays. The upper outer arcs can be parametrized by
$$
 \big(c_i+\epsilon_i r_i\sin t,\ r_i(\cos t-1/2)\big),\quad
 -\pi/3\le t\le\theta_i,\qquad \epsilon_1=1,\quad\epsilon_2=-1 .
$$
At $J_+$ the outward upper normals are $N_1=(\sin\theta_1,\cos\theta_1)$ and $N_2=(-\sin\theta_2,\cos\theta_2)$, and $N_1-N_2$ is the unit normal from 1 to 2. All triple angles are $120^\circ$, also at the outer tips by the arc formula. With $p_A=p_B=0$, the signed curvature from label $i$ to $j$ is $p_i-p_j$: indeed $f_i-f_j$ has Hessian $(p_i-p_j)I$ and gradient of length one on the corresponding contact. In particular the family is stationary. Its arcs vary smoothly, including across the straight-separator case by (5).

### 2.3. Area rank for all positive areas

The areas have the form $h^2 M_i(\omega)$. They are smooth by the boundary integral formula for area on the displayed smooth families of arcs. We prove
$$
                     M_1'(\omega)<0<M_2'(\omega).
\tag{6}
$$
Set $h=1$. For $0\le z\le1$ the left and right widths are respectively
$$
             D_1+g_1(z)+S(z),\qquad D_2+g_2(z)-S(z).
$$
At fixed $z$, $g_i(z)$ increases with $r_i$ wherever positive, since $g_i(z)^2=3r_i^2/4-r_i z-z^2$ with $z\le r_i/2$. Here $r_1$ decreases and $r_2$ increases with $\omega$. In addition
$$
 \frac{d}{d\theta}\frac{\sin\theta}{\cos\theta-1/2}
       =\frac{1-\frac12\cos\theta}{(\cos\theta-1/2)^2}\ge2 ,
 \qquad
 0\le\partial_\omega S(z)
   =\cos\omega\int_z^1\frac{u\,du}{(1-\sin^2\omega\,u^2)^{3/2}}
   \le\frac{1}{2\cos^2\omega}\le\frac23 .
$$
The first width therefore has derivative at most $-4/3$ and the second at least $4/3$. Above $1$ the width of each region is $2g_i$ until its upper endpoint and then zero; these tails are monotone in the same respective directions pointwise. Integrating differences, using reflection and smoothness of the total areas, proves (6). As $\omega\uparrow\pi/6$ the left area stays bounded and the right tends to infinity (its radius diverges and its tail alone has diverging area); the reverse holds at the other endpoint. Consequently $M_1/M_2$ ranges strictly from infinity to zero. Every positive area pair occurs exactly once in these coordinates, and
$$
       \det\frac{\partial(m_1,m_2)}{\partial(h,\omega)}
          =2h^3(M_1 M_2'-M_2 M_1')>0 .
\tag{7}
$$

## 3. The constrained second variation

Use arclength $s$ on each arc, oriented so that the normal $N$ obtained from its tangent $T$ by a clockwise quarter turn points from the left label $i$ to the right label $j$. Thus with $k=p_i-p_j$,
$$
                     T'=-kN,\qquad N'=kT .
$$
Orient outer arcs with their finite cell on the left. The choice on the separator and rays is arbitrary. On the rays use compactly supported displacements, truncating at any sufficiently distant fixed points when computing length differences.

An edgewise displacement is $H=uN+vT$, with a **common vector** $H(P)$ on the three edges incident at each vertex $P$. For normal data $u$ alone, compatibility means that at every vertex the three values equal the projections $H(P)\cdot N$ of one vector; this determines that vector uniquely since the normals span the plane. Tangential endpoint values are then fixed, and may be interpolated between endpoints. Write $L(u)$ for the first variations of the two finite areas. Each component is the sum of edge integrals of $u$ with sign $+1$ for that cell on the left and $-1$ for it on the right. This follows either by flux or by differentiating signed area; endpoint terms cancel in each closed boundary.

For the Lagrangian length minus $p_1$ times the first area minus $p_2$ times the second, the first variation vanishes. Indeed $T\cdot H'=v'+ku$, the integral of $ku$ cancels the pressure term, and the endpoint terms cancel by the triple angles. Its Hessian has quadratic form
$$
 Q(u,u)=\sum_{\rm edges}\left\{
             \int (u'^2-k^2u^2)\,ds-k[uv]\right\},
\tag{8}
$$
where brackets mean final minus initial endpoint. To verify this, the second length variation along $\gamma+tH$ is $\int(u'-kv)^2\,ds$. The pressure-weighted second area variation is the sum of
$$
            k\int\det(H,H')\,ds
              =k\int\big(u(v'+ku)-v(u'-kv)\big)\,ds ,
$$
by the area formula $\frac12\oint\det(\gamma,\gamma')\,ds$ on positively oriented boundaries. Subtraction gives (8). Only the endpoint values of $v$ remain, so $Q$ depends just on the compatible normal data. We use the same symbol for its symmetric polarization.

For compactly supported compatible edgewise $H^1$ normal data,
$$
                         L(u)=0\quad\Longrightarrow\quad Q(u,u)\ge0 .
\tag{9}
$$
First take smooth data up to each endpoint, extending the determined tangential values smoothly. Small deformations preserve the embedded graph and its cells by transversality and compactness. For example the displacement is Lipschitz on the graph in the ambient distance: near a vertex the sum of distances to that vertex on two distinct branches is bounded by a constant times the distance between the two points, and away from vertices one uses the smooth embedded edges. Extend the two components with a Lipschitz bound and compact support; a sufficiently small multiple added to the identity gives an ambient bi-Lipschitz map. Two fixed smooth normal bumps on open outer arcs, one per finite cell, have independent first area derivatives. Thus exact preservation of both areas can be imposed by the implicit function theorem, using corrections of order $O(t^2)$ when $L(u)=0$. Stationarity and local isoperimetry give (9). On a fixed compact truncation smooth approximation on the edges with prescribed vertex traces, followed by the same two linear area corrections, gives (9) in $H^1$. The approximations may be taken zero beyond a larger fixed truncation on the rays. In particular (9) holds on the union of all compact supports.

## 4. The only constrained null mode

We prove that a compactly supported compatible $u$ with $L(u)=0$ and $Q(u,u)=0$ is the normal component of one horizontal translation. Such translations do give normal data of compact support since their normal component is zero on both rays.

By (9) and polarization, $Q(u,g)=0$ for every compactly supported compatible $g$ with $L(g)=0$. In fact this holds **without** the area condition on $g$. Differentiate stationarity of the family in §2 in the $h$ and $\omega$ directions. If $g_\alpha$ is the normal velocity of one of those variations, then for any compactly supported compatible $w$,
$$
                         Q(g_\alpha,w)=\partial_\alpha p\cdot L(w),
                 \qquad p=(p_1,p_2).
\tag{10}
$$
To see this, parametrize all arcs on their original fixed parameter intervals by the smooth formulas in §2 with rescaled parameters. Move the ray endpoints along the horizontal line, interpolating tangentially to the identity far out. Test the first variation at each member with the same parametrized vector displacement on the graph, common at vertices. Differentiating the zero first variation gives the Hessian with the original pressures minus the pressure derivative paired with the first area variation. This proves (10) for smooth tests, hence by density for $H^1$ data. By (7) the vectors $L(g_h),L(g_\omega)$ span the area space. Subtract a linear combination from any $g$ to achieve zero area derivative, and use (10) with $w=u$ and symmetry of $Q$. We conclude
$$
                               Q(u,g)=0
                 \quad\text{for every compatible compactly supported }g .
\tag{11}
$$

On open edges this gives $u''+k^2u=0$ distributionally, hence smoothly up to finite endpoints. On both exterior rays $u$ vanishes identically by compact support. To obtain the vertex conditions, denote by $G=gN+wT$ a test displacement. After integration by parts in (8), the boundary terms in the polarization sum to
$$
        \sum_{\rm edges}[(u'-kv)g] .
\tag{12}
$$
Indeed the difference from the symmetric expression
$\sum [u'g-k(uw+vg)/2]$ is a sum, up to a common sign, of $k[\det(H,G)]/2$. At a vertex the determinant is common and the signed incidence sum of $k$ is zero by telescoping pressure differences (or orient all incident edges outward there). This proves (12). Reversing an edge reverses $T,N,k$ and the arclength direction; $u'-kv$ is unchanged. Since the signed incident normals have just the one relation of summing to zero, arbitrary vertex tests in (11) imply that the angular velocities
$$
                              u'-kv
\tag{13}
$$
are equal on all three incident edges at each vertex.

At the tips the vertex vectors are therefore horizontal, say $a_L e_x$ and $a_R e_x$, by the vanishing normal data on the rays; (13) is zero there. On each outer arc the Cauchy data agree with the projection onto $N$ of the translation at its tip: $u=a_{L/R} e_x\cdot N$ and $u'=k a_{L/R} e_x\cdot T$ at that tip. This projection solves the same ODE, so it gives $u$ along the entire arc.

At $J_+$ the upper tangents oriented with the finite cell on the left are
$$
       T_1=(-\cos\theta_1,\sin\theta_1),\qquad
       T_2=(-\cos\theta_2,-\sin\theta_2).
$$
If $V$ is the common vertex displacement there, the known normal values imply
$$
                    V=a_L e_x+d_1T_1=a_R e_x+d_2T_2 .
$$
The angular velocities are $-p_i d_i$, so $p_1d_1=p_2d_2$. The vertical components give $d_1\sin\theta_1=-d_2\sin\theta_2$. Both pressures and both sines are positive; thus $d_1=d_2=0$, $a_L=a_R$ and the vertex displacement is their common translation. The separator now has this same translation's Cauchy data at $J_+$ by (13), hence agrees with it by the ODE, also when the separator is straight. The lower arcs already have the same translation. This proves the null-mode assertion.

## 5. From the null-mode calculation to the full inequality

Suppose (3) holds. Fix a truncation of the two rays far beyond all the support balls in the aligned sequence of boundary maps from §1. Translate each competitor horizontally by a quantity tending to zero so that its left tip has the **same horizontal coordinate** as $L_0$. This preserves $\delta_j,\Delta_j$ and still gives $d\to0$: translation of the reference by a vanishing horizontal amount changes the labels by vanishing area. The boundary maps can still be taken equal to the identity sufficiently far out, tapering the translation to zero tangentially on a fixed interval of the unchanged straight tails. Choose the truncation beyond those intervals.

We give the parametrization details to avoid losing control to purely tangential motion. For one truncated reference edge $\gamma:[0,l]\to\mathbb R^2$ and corresponding $C^1$-close parametrized edge $\widetilde\gamma$, let $v(s)$ interpolate linearly between the two endpoint displacements projected on their respective tangents. Reparametrize the image by solving
$$
                 (\widetilde\gamma(t(s))-\gamma(s))\cdot T(s)=v(s).
$$
The derivative in $t$ is uniformly close to one in a sufficiently small neighborhood of the diagonal for large $j$. The equation has a unique solution there with $t(s)-s\to0$ uniformly: one can first extend both edges a short distance by their endpoint tangents, use strict monotonicity in $t$ and the uniformly small residual at $t=s$, and use the endpoint identities $t(0)=0$, $t(l)=l$. Differentiation gives $t'\to1$ uniformly since $v'\to0$. Hence the solution maps the original interval increasingly onto itself. The displacement now has the form $H=uN+vT$ with the prescribed linear tangential part on each edge. This is a change of parametrization only, not a change of the competitor.

Using a sum of squared edge norms, set $r_j=\|u_j\|_{H^1}$ on this fixed network. The displacements tend to zero edgewise in $C^1$, have common vertex values, and satisfy
$$
                 \|H_j\|_{H^1}+\|H_j\|_\infty\le C r_j .
\tag{14}
$$
Indeed each vertex vector is bounded by the two independent normal traces there, controlled by the edgewise $H^1$ norm. The outer cut endpoints are fixed. Interpolation controls $v_j$ and its derivative in terms of those same vectors, and the frame derivatives are bounded.

For large $j$ the induced correspondence of faces respects the labels. To see this explicitly, the small edgewise $C^1$ displacements, extended by zero on the rest of the rays, have ambient Lipschitz norms tending to zero on the graph by the argument in §3. Extend each component to the plane with the same Lipschitz bound, clipping to its original range and multiplying by a fixed cutoff one on the potentially changed part. Adding this extension to the identity gives a bi-Lipschitz homeomorphism for large $j$, with displacement bounded by $C\|H_j\|_\infty$. It maps the reference graph onto the actual graph. Each complementary component is mapped onto a component carrying one label up to null sets, since the characteristic functions have no perimeter there. Fixed small test disks inside the four original faces and $d\to0$ force the label correspondence. Thus the mismatch lies in a $C r_j$-neighborhood of the graph in a fixed bounded set; its area is $O(r_j)$ by covering the finitely many segments and circular arcs. In particular
$$
                         0<\Delta_j\le C r_j,\qquad r_j\to0.
\tag{15}
$$

The exact area constraints and the quadratic signed-area formula give $L(u_j)=O(r_j^2)$ by (14). Taylor expansion of the length minus the pressure-weighted areas, using stationarity and (8), gives
$$
                         \delta_j=\tfrac12 Q(u_j,u_j)+o(r_j^2).
\tag{16}
$$
Indeed the area polynomials have no higher remainders, and the length remainder is bounded by $C\|H_j'\|_\infty\sum\int|H_j'|^2=o(r_j^2)$ in the original arclength coordinates. Beyond the truncation there is no change.

By (3), (15) and (16), $\widehat u_j=u_j/r_j$ has norm one, $L(\widehat u_j)\to0$, and $Q(\widehat u_j,\widehat u_j)\to0$. Pass to a weak $H^1$ and uniformly convergent subsequence on each compact edge. Its limit $u$ is compatible and has $L(u)=0$. It extends by zero on the remaining rays as an $H^1$ function, since the normal value at each cut is zero. In (8) the squared derivative integral is weakly lower semicontinuous, and every other term converges, including endpoint tangential values determined by the common vertex vectors. Thus (9) gives $Q(u,u)=0$. Moreover the derivative norms converge by (8), hence convergence is strong in $H^1$ and $u$ has norm one.

The limit is a compactly supported constrained null mode on the **whole** graph: (9) holds for every compact support, not just variations inside the chosen truncation. Therefore §4 applies, including tests extending past the cut points. The mode must be horizontal translation. The left-tip horizontal coordinate condition persists under uniform convergence of the vertex data, so this translation is zero. This contradicts norm one and proves (2).

## 6. Sharpness and scope

Far out along a straight exterior ray replace a segment by a graph $z=\epsilon R\phi((x-x_*)/R)$ with a fixed nonzero smooth $0\le\phi\le1$ compactly supported in $(-1/4,1/4)$ and $0<\epsilon<1/4$, giving the lower infinite label the area below the graph. The change fits strictly inside a ball of radius $R$. Every reference placement at finite distance retains the same oriented half-planes, so this new area of the lower label above the axis is mismatched for every such placement. The original placement attains exactly that mismatch. Thus $\Delta=\epsilon R^2\int\phi$ and $\delta=R\int(\sqrt{1+\epsilon^2|\phi'|^2}-1)\asymp R\epsilon^2$. This proves sharpness of the exponent, as in the general observation of [BCT, Remark 3.1]. It does not give a matching lower estimate on the optimal stability coefficient as $R$ varies. $\square$

## Sources

* [NPT] Matteo Novaga, Emanuele Paolini and Vincenzo Maria Tortorelli, [*Locally isoperimetric partitions*](https://arxiv.org/pdf/2312.13709), especially [§3](https://arxiv.org/pdf/2312.13709#page=12) and [Theorem 4.5](https://arxiv.org/pdf/2312.13709#page=19).
* [BCT] Marco Bonacini, Riccardo Cristoferi and Ihsan Topaloglu, [*A stability inequality for planar lens partition*](https://doi.org/10.1017/prm.2025.2), especially the introduction, (2.8)–(2.11), Theorems 3.2 and 3.8 and (3.27); [arXiv text](https://arxiv.org/pdf/2407.21677). The squared denominator here uses (3.1) and (3.27), not the later display (4.12).

A 2026-12-17 search included the planar peanut, double-lens and two-finite/two-infinite locally isoperimetric partitions, selection principles and quantitative stability of planar networks. No matching full four-label peanut stability theorem was located in that search. This is not a historical priority claim. The qualitative classification and smooth reduction are the cited authors' inputs; the constrained kernel calculation above is the step needed here beyond those inputs.
