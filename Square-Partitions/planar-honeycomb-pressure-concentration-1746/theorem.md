# Pressure concentration from honeycomb excess in the plane

## 1. Statement

Let $E_1,\ldots,E_n$ be disjoint up to null sets in $\mathbb R^2$, each of finite perimeter and area $0<A_i\le1$, with exterior $E_0$. Area sums omit the exterior. Put
$$
\rho=12^{1/4},\qquad p_*=\rho/2,\qquad
\mathcal P=\tfrac12\sum_{i=0}^n P(E_i),\qquad D=\mathcal P-\rho\sum_i A_i.
$$
Define the interface stress, counting each interface once, and the pressure with exterior pressure zero by
$$
T=\tfrac12\sum_{i=0}^n (I-\nu_i\otimes\nu_i)\,\mathcal H^1\!\llcorner\partial^*E_i,
\qquad p=\sum_{i=1}^n p_i\,\mathbf1_{E_i}.
$$
Assume stationarity in the following precise sense: there are real constants $p_i$ such that for every compactly supported smooth vector field $X$,
$$
\int DX:dT=\int p\,\operatorname{div} X\,dx. \tag{1}
$$
Equivalently $\operatorname{div} T=\nabla p$ in distributions, taking row divergence. The constants are unique since an integrable function on the plane with zero distributional gradient is zero. For a regular bubble network the normalization is unit line tension, so that an isolated disk of radius $r$ has pressure $1/r$.

**Theorem.** With $q_i=|p_i-p_*|$, a universal finite constant $C$ gives
$$
\sum_{i=1}^n A_i\min\{1,q_i^2\}
   +\sup_{t\ge1} t\sum_{i:q_i>t}A_i\le C D . \tag{2}
$$
The result extends to countably many labels with $\sum_i(A_i+P(E_i)+A_i |p_i|)<\infty$. No positivity of the pressures, connectedness, lower component-area bound or local minimality is assumed. This is a two-regime estimate: quadratic for bounded deviations and a weak first-moment estimate in the large tail. It is **not** an estimate of the untruncated variance.

**Consequence for minimizers.** Every perimeter-minimizing cluster of $n$ prescribed unit areas satisfies
$$
\frac1n\sum_i q_i=O(n^{-1/4}),\quad
\frac1n\sum_i q_i^r=O_r(n^{-r/4}+n^{r/2-1})\qquad(1<r<2).
\tag{3}
$$
Both moment rates hold, with corresponding constants, for any stationary unit-area sequence with $D=O(\sqrt n)$. Thus the empirical pressure measures converge to the point mass at $p_*=0.930604\ldots$ in every Wasserstein distance $W_r$, $1\le r<2$. This concerns the distribution, not an assertion about any specified bubble or the maximum pressure. The endpoint $r=2$ can fail for stationary sequences at this excess scale, as §8 shows.

The classical mean identity is $2\sum p_i A_i=\mathcal P$, obtained by cutting off $X(x)=x$ on increasing balls in (1). It controls a signed sum only. Here we obtain (2) by comparing the interface stress with a scalar bulk stress modulo a divergence-free distribution. The comparison uses the **marked-side control and repair ledger** in [the planar metric theorem](../planar-honeycomb-metric-stability-1736/theorem.md), not just its conclusion about distances in area.

## 2. The analytic reduction

Write $\mathscr R$ for the scalar operator on $2\times2$ matrix fields with Fourier multiplier
$$
\widehat{\mathscr R A}(\xi)=
\sum_{j,k}\frac{\xi_j\xi_k}{|\xi|^2}\widehat A_{jk}(\xi),\qquad \xi\ne0.
$$
Its $L^2$ norm is at most one and it is weak type $(1,1)$; see [analytic details](analysis.md) for a proof and the kernel estimates used below. Use a nonnegative smooth radial mollifier $\zeta$ of integral one supported in the unit ball, and $\zeta_s(x)=s^{-2}\zeta(x/s)$. By (1),
$$
p*\zeta_s=\mathscr R(T*\zeta_s).
$$
Indeed $\Delta p=\operatorname{div}\operatorname{div}T$; after smoothing both sides of the proposed identity are $L^2$, so equality of transforms away from zero suffices.

We first establish a geometric estimate for a **finite polygonal network** with original labeled areas $0<A_i\le1$, exterior label zero, trivalent except for bends, and stress $T_{\rm poly}=\tau\otimes\tau\,ds$ on its seams. Write $D_{\rm poly}=\mathcal P_{\rm poly}-\rho\sum_i A_i$. This network need not be stationary. All constants in §§3–5 are uniform over such networks. When no confusion can arise abbreviate its deficit by $D'$.

## 3. Geometric data and stresses on arcs

Use the terminal graph and selected disks of [the metric proof, §§2–5](../planar-honeycomb-metric-stability-1736/theorem.md) and the [marked-curve estimate (A1)](../planar-honeycomb-metric-stability-1736/curve.md). We spell out the needed conclusions.

* The terminal graph is obtained only by deleting seams, of total removed length at most $CD'$. Each selected face $F_i$ has the identity of a distinct prescribed label's surviving core and is a Jordan disk with six marked sides, area between $.9$ and $1.1$, and perimeter below four. All other terminal faces, including the unbounded one, have total perimeter at most $CD'$.
* With $E_i'$ denoting the original polygonal labels and $V$ their boundary measures with normal lines recorded, we have
$$
\sum_{\rm selected}\left(|E_i'\triangle F_i|+
  \|V_{E_i'}-V_{F_i}\|_{\rm TV}\right)
  +\sum_{\rm unselected}P(E_i')\le C D'.
\tag{4}
$$
* Each selected $F$ has a regular unit-area comparison hexagon with center $c_F$. Its six arcs and the corresponding six straight sides match in cyclic order, with uniform position error and $L^2$ error in their derivatives at constant speed on $[0,1]$ at most $C\sqrt{g_F}$. Here $\sum_F g_F\le CD'$. The side arcs each have length in $(.4,.8)$, and the sum of excesses of arc lengths over chord lengths is at most $C g_F$ for that face.

The small threshold on $g_F$ may be decreased by any fixed positive factor: the discarded disks have bounded area and perimeter and number at most $CD'$ by the summed bound on $g_F$. Their original labels have summed perimeter at most $CD'$ by (4). Fix the threshold sufficiently small that the disk $B(c_F,1/4)$ lies in $F$. This follows by the uniform boundary comparison and winding number, since the reference inradius is $a_H=\sqrt3\,\rho/6>1/2$.

Let $U$ be the union of selected disks. Let $\Lambda$ be the closed union of the terminal edges incident to at least one selected disk. We use a subset $\Sigma\subset\Lambda$ for which
$$
\mathcal H^1(\Lambda\setminus\Sigma)\le CD',\qquad
\mathcal H^1(\Sigma\cap B(x,t))\le Ct\quad(0<t\le1).
\tag{5}
$$
Here and below terminal edges run between marked junctions, retaining bends. On each such edge of length $l$ take its projection $u$ along the oriented chord of length $d$ in arclength. The chord is nonzero by the choice of threshold. The integral of $1-u'$ is $l-d$. Delete points with $u'<1/2$, of length at most $2(l-d)$, and also points on levels with multiple preimages. For almost every level let $n_+,n_-$ count positive and negative crossings. Then $n_+-n_-$ is zero or one, and on multiply covered levels $n_++n_-\le3n_-$. On the portion still having $u'\ge1/2$, the further length lost is at most $6\int n_-(h)\,dh\le6(l-d)$ by the one-dimensional change of variables. Vertices and exceptional levels cost no further length there. The remaining part meets a ball of radius $t$ in length at most $4t$. A unit ball meets only boundedly many such edges: each belongs to a selected disk of diameter at most two, area at least $.9$, and six sides. The diameter bound follows from its boundary length. The disks have disjoint interiors. This proves (5).

Split $T_{\rm poly}=T_s+T_b$ according to membership in $\Sigma$, so $T_s$ is the tangential projector times arclength on $\Sigma$. The preceding bounds give $\|T_b\|_{\rm TV}\le CD'$. The subscript $s$ on $T_s$ here means selected, not a mollification scale.

## 4. A piecewise quadratic stress correction

Fix $b_0=1/32$ and set
$$
\phi=\sum_{F\ {\rm selected}}\phi_F\mathbf1_F,\qquad
\phi_F(x)=-\tfrac{\rho}{4}|x-c_F|^2,\qquad
\mathcal A\phi=J D^2\phi J^{\mathsf T},
$$
where $J$ is a quarter turn. In two dimensions this rotated Hessian is divergence free even for distributional derivatives. Consequently $\mathscr R((\mathcal A\phi)*\zeta_{b_0})=0$. We claim that
$$
\big(T_s-\tfrac{\rho}2\mathbf1_U I-\mathcal A\phi\big)*\zeta_{b_0}
  = A+B,\qquad
\|A\|_2^2+\|B\|_1\le C D'. \tag{6}
$$

For the calculation, first restore the omitted portions of $\Lambda$; this costs at most $CD'$ in $L^1$ after smoothing, by (5). With $n$ the outward normal of $F$, differentiation gives
$$
D^2(\phi_F\mathbf1_F)=-\tfrac{\rho}2\mathbf1_F I
   -(\nabla\phi_F\otimes n)\,ds_{\partial F}
   -D(\phi_F n\,ds_{\partial F}).
$$
The interior term cancels exactly in (6). On an edge with just one selected neighbor all coefficients are bounded by a universal constant, and the total length of these edges is at most $CD'$ by the other faces' perimeter bound. Both the measures and their first derivatives therefore cost at most $CD'$ in $L^1$ after smoothing with the fixed kernel or its derivative. They go into $B$.

On an edge $e$ shared by selected $F,G$, orient $n$ outward from $F$. The two terms before rotation give
$$
\tfrac{\rho}2(c_G-c_F)\otimes n\,ds_e
       -D\big((\phi_F-\phi_G)n\,ds_e\big).
\tag{7}
$$
The reference sides for $F,G$ have endpoints agreeing in reverse order to within $C(\sqrt{g_F}+\sqrt{g_G})$. Indeed the same actual edge joins the same two trivalent marks, with the two positive boundary orientations opposite. Let $n_0$ be the outward normal of the reference side of $F$ and set $h_e=\sqrt{g_F}+\sqrt{g_G}$. The reference side length is the fixed number $\rho/3$. Comparing midpoints and the rotated chord directions gives
$$
|c_G-c_F-2a_H n_0|\le C h_e,\qquad
\int_e |n-n_0|\,ds\le C h_e,\qquad
\sup_e|\phi_F-\phi_G|\le C h_e .
$$
The middle estimate follows from the derivative matching and speed bounds. For the last, each point on the reference side of $F$ is equidistant from $c_F$ and $c_F+2a_Hn_0$; all displacements being compared are bounded, and the actual edge is uniformly close to the side.

Since $\rho a_H=1$, the first measure in (7) differs from $n\otimes n\,ds_e$ by at most $C h_e$ in total variation. After the quarter turn the latter is exactly the tangential stress of that edge. The vector measure being differentiated in (7) has total variation at most $C h_e$. Smoothing both residuals costs at most $C h_e$ in $L^2$ by the fixed kernel and its derivative. Their supports overlap a bounded number of times by the disk packing bound in §3. Thus the squared $L^2$ norm of the sum is bounded by $C\sum_e h_e^2\le C D'$, giving $A$ in (6). This argument differentiates the jump measure as a distribution, so it does not discard vertex contributions.

## 5. Low frequencies, high frequencies and the exceptional labels

Let $0<\epsilon<b_0$. Since $\mathscr R(fI)=f$, equations (5)–(6) and the multiplier estimates give
$$
\mathscr R(T_{\rm poly}*\zeta_\epsilon)
 = p_*\,\mathbf1_U*\zeta_{b_0} + a+b+h_\epsilon ,
\qquad
\|a\|_2^2+\sup_{t>0} t|\{|b|>t\}|\le C D',
\tag{8}
$$
where $a=\mathscr R A$, $b=\mathscr R(B+T_b*\zeta_\epsilon)$ and
$$
h_\epsilon=\mathscr R\big(T_s*(\zeta_\epsilon-\zeta_{b_0})\big).
$$
The last term vanishes at distance greater than $b_0$ from $\Lambda$ and satisfies
$$
|h_\epsilon(x)|\le C/\operatorname{dist}(x,\Lambda)
\quad\text{off }\Lambda . \tag{9}
$$
Indeed the difference of kernels vanishes outside the radius $b_0$ by harmonicity and radial averaging; it has size at most $C|x|^{-2}$ off zero by [the analytic lemma](analysis.md). In dyadic annuli from distance $d=\operatorname{dist}(x,\Lambda)>0$ up to $b_0$, (5) gives the summable bounds $C/(2^j d)$. For $\Lambda=\varnothing$ the term is zero everywhere.

Call a polygonal label tested if selected and
$$
|E_i'\cap B(c_{F_i},1/8)|\ge\tfrac12 |B(0,1/8)|.
$$
On this ball $\mathbf1_U*\zeta_{b_0}=1$ and $h_\epsilon=0$, as the larger radius $1/4$ ball is inside the selected disk and no terminal edge enters its interior. By (4) the selected labels failing the test number at most $CD'$, with total original perimeter at most $CD'$ as each corresponding terminal perimeter is below four. The unselected labels already have that perimeter bound. Isoperimetry and $A_i\le1$ show that their total area is at most $C D'$ as well.

Write $X$ for the union of the untested polygonal labels. We will use the stronger fact
$$
|X\cap\{\operatorname{dist}(\cdot,\Lambda)<u\}|\le C u D'
\qquad(0<u\le b_0). \tag{10}
$$
Here it would not suffice to count small holes by assuming that each has perimeter bounded below. Consider each original physical face $f$ of an untested label. Its outer length $l$ bounds its area by $l^2/(4\pi)$. If $l<u$, charge the whole area to $ul$. Otherwise the $u$-neighborhood of the outer boundary costs at most $Cul$ by covering the curve at arclength intervals $u$ with disks of radius $2u$.

Since $\Lambda$ is a subset of the original graph, the remaining nearby points of $f$ must be within $u$ of a hole boundary whose closed interior meets $\Lambda$. Each such hole encloses an original graph component containing a retained edge of $\Lambda$ (or an endpoint of such an edge, in the same component). In particular it contains the terminal component of that edge. Its closed interior therefore contains a selected disk of area at least $.9$: a bounded face of a subgraph lies in the filled outer boundary of the original component since an exterior path to infinity remains exterior after deletion. Thus the enclosing hole has boundary length at least $2\sqrt{.9\pi}>u$. The same arclength covering estimate applies. Summing over faces gives (10) by the total original perimeter bound for the untested labels. This includes seams between two such labels if present. No separation scale is assumed for the other holes.

## 6. Passage to stationary finite-perimeter clusters

For a finite list approximate the original stationary partition in measure by label and in boundary measures as in [the metric proof, §6](../planar-honeycomb-metric-stability-1736/theorem.md). Take the polygonal approximants with $0<A_{i,j}\le1$ as there. Let $D_j\to D$ denote their deficits and $T_j$ their stresses. Boundary convergence with normal projectors gives $T_j\to T$ in bounded-Lipschitz norm: the tangential projector is $I-\nu\otimes\nu$, and each side is counted with weight one half. Write
$$
p^{(j)}=\sum_i p_i\mathbf1_{E_{i,j}}\longrightarrow p\quad\text{in }L^1
$$
using the original constants $p_i$. For a countable list, first retain the initial $j$ labels and merge all others into the exterior. The deficits converge by the perimeter tail bound in the metric proof, the stresses converge in total variation before polygonal approximation (only interfaces of total length at most the tail perimeter can disappear), and pressures converge in $L^1$ by assumption. Then take the polygonal approximations sufficiently accurate at each finite step to retain these convergences in bounded-Lipschitz norm for stresses, in $L^1$ for pressures and in area for each fixed label. The approximants are **not** asserted to be stationary.

For each fixed $\epsilon>0$, $T_j*\zeta_\epsilon\to T*\zeta_\epsilon$ in $L^2$: bounded-Lipschitz convergence gives uniform convergence of these convolutions, and their $L^1$ norms stay bounded. By a diagonal choice of $\epsilon_j\downarrow0$ sufficiently slowly, the $L^2$ bound for $\mathscr R$ and §2 give
$$
\|p*\zeta_{\epsilon_j}-\mathscr R(T_j*\zeta_{\epsilon_j})\|_2\to0,\qquad
\|p^{(j)}-p*\zeta_{\epsilon_j}\|_1\to0 .
$$
The second convergence uses the approximate identity in $L^1$. Applying (8) to these networks, absorbing the first error into $a$ and the second into $b$, gives, with all geometric objects now taken at index $j$,
$$
p^{(j)}=p_*\mathbf1_U*\zeta_{b_0}+a+b+h_{\epsilon_j},
\quad
\|a\|_2^2\le CD_j+o(1),\quad
\sup_{t>0}t|\{|b|>t\}|\le C D_j+o(1).
\tag{11}
$$

By integration of the distribution function,
$$
\int \min(1,|a+b|^2)\le 2\|a\|_2^2+
2\int_0^1 2t|\{|b|>t\}|\,dt\le CD_j+o(1).
$$
For each tested label in §5 we have $|a+b|=q_i$ on a subset of fixed positive area, disjoint over labels. Since $A_{i,j}\le1$, this bounds the corresponding area-weighted sum as well. For untested labels use their total area. This proves the truncated part of (2) upon passing to the limit by Fatou.

For $t\ge2$, tested labels with $q_i>t$ have the same positive area test, bounding their number by $C(D_j+o(1))/t$ using (11). For an untested label with $q_i>t$ on its whole area, the difference between the reference term and $p_*$ is at most $p_*<1$. Thus one of $|a|,|b|,|h_{\epsilon_j}|$ must exceed $t/6$ there, in the sense of the union of these three level sets. The first two level sets have total area at most $C(D_j+o(1))/t$. For the last one intersect with $X$ and use (9)–(10): it lies within distance at most $\min(b_0,C/t)$ of $\Lambda$, giving area at most $CD_j/t$. Boundary levels in the neighborhood estimate can be included by limits, or by increasing the radius bound in (10) up to $2b_0$, with the same proof. This bounds the total area of the exceptional untested labels. The tested area is bounded by its count since each area is at most one. Pass to the limit by Fatou for each fixed $t$; the constants are uniform. For $1\le t\le2$ use the truncated estimate. This proves (2).

## 7. Minimizers and moments

For any prescribed-unit-area minimizer, stationarity (1) follows from the usual first variation with volume constraints. To see independence of the constraints, if $\sum a_i\int_{E_i}\operatorname{div}X=0$ for all smooth compactly supported fields, then $\sum a_i\mathbf1_{E_i}$ is a constant and integrability forces it to be zero. Thus finitely many auxiliary flows yield an invertible area derivative. Correct an arbitrary flow by these using the implicit function theorem; differentiating perimeter, whose first variation is the tangential divergence integral by the area formula on reduced boundaries, yields (1). No sign restrictions on the multipliers are used.

A patch of $n$ unit regular hexagons gives $D=O(\sqrt n)$ as an upper bound for minimizers. For instance place them in successive rows of length $\lceil\sqrt n\rceil$ in lattice coordinates, with the last row possibly shorter. Only $O(\sqrt n)$ cells can have missing neighbors and the cluster perimeter equals $\rho n$ plus half the outside perimeter.

For any stationary unit-area cluster and $1\le r<2$, Hölder's inequality and (2) give
$$
\sum_{q_i\le1}q_i^r\le C_r n^{1-r/2} D^{r/2}.
$$
If any $q_i>1$, their maximum is at most $CD$ by the weak tail. Integration of $CD/t$ up to that maximum gives
$$
\sum_{q_i>1}q_i^r\le
\begin{cases}
 C D\log(2+D), &r=1,\\
 C_r (D+D^r), &1<r<2 .
\end{cases}
$$
Substituting $D=O(\sqrt n)$ proves (3). The Wasserstein conclusion follows since transport to a point has cost equal to the corresponding moment.

## 8. A stationary obstruction at the second moment

For $n\ge2$ take a bounded minimizing cluster with $n-1$ unit areas, available by [the planar existence and regularity theorem](https://cvgmt.sns.it/media/doc/paper/3120/cluster.pdf#page=4), Theorem 2.3 and Definition 2.1. Far from it add one label consisting of $n$ separated round disks of equal radius $(\pi n)^{-1/2}$. This label has area one and pressure $\sqrt{\pi n}$. The new cluster satisfies (1) by adding the two first variations: the added disks all have the same curvature and the common exterior has pressure zero. The added perimeter is $2\sqrt{\pi n}$, so the resulting deficit is $O(\sqrt n)$. But
$$
\liminf_{n\to\infty}\frac1n\sum_{i=1}^n q_i^2\ge
\lim_{n\to\infty}\frac{(\sqrt{\pi n}-p_*)^2}{n}=\pi .
$$
Indeed this example forces a contribution of order $n^{r/2-1}$ to every fixed $r$th empirical absolute moment, matching the larger term of (3) when $4/3\le r<2$. It is not a minimizer: replacing the added disks by a single unit-area disk saves perimeter. It says nothing adverse about a possible stronger result for minimizers.

[Analytic lemma](analysis.md) · [source notes and scope](sources.md).
