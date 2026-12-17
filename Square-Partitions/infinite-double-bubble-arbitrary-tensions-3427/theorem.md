# The infinite double bubble for arbitrary strict isotropic tensions

## Abstract

A weighted partition of Euclidean space has one chamber of prescribed finite positive volume and two chambers of infinite volume. We prove that a locally minimizing partition is a standard weighted lens, uniquely up to rigid motions, without assuming equality of the two tensions incident to the finite chamber. In ambient dimension eight or higher we require planar growth, as in the symmetric theorem of Bronsard and Novack. The proof combines their exterior expansion with a signed flux identity. The identity gives separate nonnegative deficits for the tilt of the infinite interface, assignment of the two cap labels, and the Wulff inequality for the finite chamber. It remains valid when one cap is larger than a hemisphere.

## 1. Problem and theorem

Let $n\ge2$, $d=n-1$, and let $\omega_j$ denote the volume of the unit ball of $\mathbb R^j$. Take three positive constants
$$
\alpha=\sigma_{EA},\qquad \beta=\sigma_{EB},\qquad t=\sigma_{AB},
\qquad |\alpha-\beta|<t<\alpha+\beta.
$$
Write $X=(E,A,B)$ for a partition of $\mathbb R^n$ into locally finite-perimeter sets, up to null sets, with $|E|=V\in(0,\infty)$ and $|A|=|B|=\infty$. Write $IJ=\partial^*I\cap\partial^*J$, use outward normals $\nu_I$, and integrate interfaces with $\mathcal H^d$. In a Borel set $U$ the energy is
$$
P(X;U)=\alpha\,\mathcal H^d(EA\cap U)+\beta\,\mathcal H^d(EB\cap U)
             +t\,\mathcal H^d(AB\cap U).
$$
Local minimality means comparison on each ball centered at the origin with partitions having the same volume vector and agreeing off a compact subset of the ball. In particular the separate *local* volumes of the two infinite phases need not be fixed. As in [BN, Definitions 2.1–2.6], use the usual representatives with boundaries the closures of the reduced boundaries. In their indexing take chambers $(1,2,3)=(E,B,A)$, hence $c_{12}=\beta,\ c_{13}=\alpha,\ c_{23}=t$.

Set $e=e_n$, write $x=(y,z)\in\mathbb R^d\times\mathbb R$, and put
$$
a=\frac{t^2+\alpha^2-\beta^2}{2t},\qquad
b=\frac{t^2+\beta^2-\alpha^2}{2t},\qquad
K=\overline B_\alpha(ae)\cap\overline B_\beta(-be),\qquad
k=|K|,\qquad \lambda=(V/k)^{1/n}.
$$

**Theorem.** For $2\le n\le7$ the unique locally minimizing partition up to rigid motions and null sets is
$$
E=\lambda K,\qquad A=\{z<0\}\setminus E,\qquad B=\{z>0\}\setminus E.
\tag{1}
$$
For $n\ge8$ the same conclusion holds among local minimizers with
$$
\lim_{r\to\infty} r^{-d}P(X;B_r(0))=t\omega_d.
\tag{2}
$$

The existence direction is [BN, Theorem 2.1]; we also obtain it directly. This removes the extra condition $c_{12}=c_{13}$ in [BN, Theorem 2.2], retaining their growth regime. No assertion about nonplanar ends in high dimension, non-strict tensions or general anisotropic interface energies is intended.

## 2. Geometry and the flux deficit

We have $a+b=t$ and
$$
s^2:=\alpha^2-a^2=\beta^2-b^2
=\frac{((\alpha+\beta)^2-t^2)(t^2-(\alpha-\beta)^2)}{4t^2}>0.
$$
Thus $0\in\operatorname{int}K$. The two ball inequalities read $|x|^2\le s^2+2az$ and $|x|^2\le s^2-2bz$. The first is active on the lower cap and the second on the upper cap; their common rim is $|y|=s,\ z=0$. At a rim point $(s\rho,0)$ with $|\rho|=1$ (view $\rho$ as horizontal), the unit conormals pointing from the rim along the three interfaces are
$$
(-a\rho-se)/\alpha,\qquad (-b\rho+se)/\beta,\qquad \rho .
$$
Weighted by $\alpha,\beta,t$ they sum to zero. The nondegenerate force triangle gives the contact angles of [BN, Definition 2.7]. In particular (1) is precisely the standard weighted lens. If $a<0$ or $b<0$ the corresponding cap overhangs; neither constant is being treated as a nonnegative height.

Let $h(\nu)=\max_{x\in K}x\cdot\nu$. For every unit vector,
$$
h(\nu)\le\alpha+a\nu\cdot e,\qquad h(\nu)\le\beta-b\nu\cdot e.
\tag{3}
$$
These are support functions of the two containing balls. At each point in the relative interior of the lower spherical cap, with its outward normal, the first bound is equality and the second is strict: the point maximizes the linear functional on the first ball and is interior to the second. On the upper cap the roles reverse.

Take a finite cylinder $C=\{|y|<R,\ |z|<H\}$ containing $E$ compactly, with pure bottom trace $A$ and pure top trace $B$. No lateral trace condition is needed. Apply Gauss–Green to the constant vector $e$ with phase values $t\,1_A+b\,1_E$. The lateral flux vanishes and the bottom flux is $-t\omega_d R^d$. Hence
$$
t\int_{AB\cap C}\nu_A\cdot e
 -a\int_{EA}\nu_E\cdot e+b\int_{EB}\nu_E\cdot e=t\omega_dR^d.
$$
Define
$$
\begin{aligned}
W(V)&=n k^{1/n}V^{d/n},\qquad P_K(E)=\int_{\partial^* E} h(\nu_E),\\
D_{\rm cap}&=\int_{EA}(\alpha+a\nu_E\cdot e-h(\nu_E))
       +\int_{EB}(\beta-b\nu_E\cdot e-h(\nu_E)).
\end{aligned}
$$
We have the exact identity
$$
P(X;C)-t\omega_dR^d-W(V)
=\frac t2\int_{AB\cap C}|\nu_A-e|^2
 +D_{\rm cap}+\bigl(P_K(E)-W(V)\bigr).
\tag{4}
$$
All three terms are nonnegative. For the last, the Wulff inequality with equality characterization [FMP, Theorems 2.3 and A.1] applies to the convex body $K$ without central symmetry; equality means $E=x_0+\lambda K$ up to null sets. In fact [FMP, Theorem 1.1] gives
$$
P_K(E)-W(V)\ \ge\ c(n)W(V)
\left(\inf_{x_0\in\mathbb R^n}\frac{|E\mathbin{\triangle} (x_0+\lambda K)|}{V}\right)^2
\tag{5}
$$
for some $c(n)>0$. Thus the deficit controls finite-chamber asymmetry and interface tilt separately, not just their difference. This does not assert global $L^1$ stability for the two infinite chambers.

For (1) every defect is zero. For any compact perturbation conserving $V$, enclose the perturbation and both finite chambers in such a cylinder. Formula (4) proves local minimality, since the energy difference is supported where the partition can change. It also shows the following useful fact in any orientation: replacing a piece of a flat two-phase interface by the corresponding standard lens of volume $V$ adds precisely $W(V)$, measured in any open region containing the entire closed lens in its interior. Indeed, the change in the energy measure is supported on that closed lens, and its total is computed in a sufficiently large aligned cylinder. The removed planar patch is the rim disk, not the projection of the solid lens.

## 3. Exterior control and comparison

Now let $X$ be a local minimizer satisfying the hypotheses. By [BN, Lemma 4.1] the finite chamber is bounded. By [BN, Corollary 4.3, equation (4.22)] after rotation, outside a fixed vertical cylinder $|y|\le R_0$ the interface is the single graph $z=u(y)$, with
$$
u(y)=
\begin{cases}
p,& n=2,\\
p+q|y|^{3-n}+w\cdot y/|y|^{n-1}+O(|y|^{1-n}),&n\ge3 .
\end{cases}
\tag{6}
$$
The coefficients $p,q\in\mathbb R$ and $w\in\mathbb R^d$ are fixed. Both inputs apply to strict weights, with no equality between $\alpha$ and $\beta$. For $n\ge8$ it is here that (2) matters.

Choose the sign of the vertical coordinate so $A$ is below this graph and $B$ above. This is consistent over the connected exterior base for $d\ge2$. For $d=1$ the two rays have the same orientation by the complementary-halfspace blow-down in the proof of [BN, Corollary 4.3]: opposite assignments would give opposite labels on the two upper quadrants in that blow-down, and similarly below, rather than half-spaces.

We recall why there are pure phases at sufficiently large positive and negative heights even in the vertical core. Increase $R_0$ if necessary so (6) is bounded there on $|y|>R_0$, and take a level $H_0$ above both the graph and $\overline E$. In $\{z>H_0\}$ the label $A$ is confined to $|y|\le R_0$ and minimizes ordinary perimeter for compact changes (only $AB$ occurs). If $(y,z)$ is a density-one point of $A$ with $z>H_0$, then $m(r)=|A\cap B_r(y,z)|$ satisfies
$$
m(r)^{d/n}\le C_n m'(r)
\quad\text{for a.e. }0<r<z-H_0.
$$
Indeed, erase $A$ in that ball to bound its interior perimeter by the cut area $m'(r)$; then apply Euclidean isoperimetry to the cut set. Integration gives $m(r)\ge c_n r^n$, impossible for $r=(z-H_0)/2$ arbitrarily large since the core contains at most $2r\,\omega_d R_0^d$ of the ball. The lower side follows by interchanging the two infinite phases and reversing height. Thus large horizontal faces have the required traces.

Take $C_R=\{|y|<R,\ |z|<H\}$, with $H$ fixed sufficiently large as below. On the lateral boundary approximate the graph by the affine function
$$
\ell_R(y)=
\begin{cases}
p,&n=2,\\
p+qR^{3-n}+w\cdot y/R^{n-1},&n\ge3.
\end{cases}
$$
This uses the tilted-plane comparison idea of [BN, proof of Theorem 2.2, Step two]. We explicitly match the radial term as well as the dipole: the former is constant on the cut sphere, so translating the plane absorbs it for free. By (6),
$$
\sup_{|y|=R}|u(y)-\ell_R(y)|=O(R^{-d}),\qquad
|\nabla\ell_R|=O(R^{-d}).
\tag{7}
$$
Replace $X$ in $C_R$ by (1) rotated to this plane and centered at $(0,\ell_R(0))$, with $A$ below the plane. Keep $X$ outside. The new and old finite chambers are compactly contained in $C_R$ for all large $R$ and a fixed sufficiently large $H$: the trial centers and heights of the affine graphs over $|y|\le R$ are uniformly bounded, and both solids have bounded diameter. The two horizontal faces have matching traces. The finite volume is exactly $V$, and both other volumes stay infinite.

By the flat insertion cost following (5), the interior energy of the replacement is
$$
t\omega_dR^d\sqrt{1+|\nabla\ell_R|^2}+W(V)
=t\omega_dR^d+W(V)+O(R^{-d}).
$$
The original partition has no interface mass on the cylinder boundary (the graph meets the side in dimension $d-1$). The only possible seam in the glued partition lies on the side between the two graphs, of energy at most
$$
t\int_{|y|=R}|u(y)-\ell_R(y)|\,d\mathcal H^{d-1}(y)
=O(R^{-1}).
$$
This is the finite-perimeter gluing formula, or directly the jump area of the two smooth traces there. Local minimality in a ball strictly containing $\overline C_R$ now gives
$$
P(X;C_R)-t\omega_dR^d-W(V)\le O(R^{-1}).
\tag{8}
$$

## 4. Equality and labels

The first term on the right of (4) is nondecreasing with $R$ and the other two terms are independent of $R$. All vanish by (8). The slab bound ensures the cylinders exhaust the interface. Hence
$$
E=x_0+\lambda K,\qquad \nu_A=e\quad\mathcal H^d\text{-a.e. on }AB.
$$
By strictness in (3), almost every lower-cap point abuts $A$, and almost every upper-cap point abuts $B$, with caps relative to the translated rim height $z_0=x_0\cdot e$.

For clarity, this information fixes the entire infinite partition. On the exterior graph the normal identity implies $\nabla u=0$, so $u$ is a constant $h_0$ there (the two planar rays also have the same height by (6)). On the open complement of the closed solid $x_0+\lambda K$ all horizontal distributional derivatives of $1_A$ vanish, since its only interface there is $AB$ with vertical normal. Slicing, for almost every $z$ this indicator is constant on each connected component of the horizontal complement at that height. This follows also by using a countable cover by product boxes and testing horizontal derivatives in each box. Each component reaches the exterior region: the removed slice is a closed ball, a point or empty, and even in dimension $d=1$ both exterior rays carry the same assignment. Thus outside the solid the partition agrees almost everywhere with $A$ below $h_0$ and $B$ above. If $h_0\ne z_0$, a positive-area cap strip next to the rim would have the wrong neighbor, contradicting $D_{\rm cap}=0$. This proves (1) up to rigid motion. Conversely (1) visibly satisfies (2). $\square$

## Sources and scope

- [BN] Lia Bronsard and Michael Novack, [*An infinite double bubble theorem*](https://ems.press/content/serial-article-files/51097), Ann. Inst. H. Poincaré C Anal. Non Linéaire, DOI [10.4171/AIHPC/158](https://doi.org/10.4171/AIHPC/158). Numbering above is the published version. In the [preprint](https://arxiv.org/pdf/2401.08063) the main results are Theorems 2.8 and 2.9, and the exterior expansion is Corollary 4.8, (4.25). The comparison here retains their control at infinity but uses (4) instead of their symmetry-dependent Steiner step.
- [FMP] Alessio Figalli, Francesco Maggi and Aldo Pratelli, [*A mass transportation approach to quantitative isoperimetric inequalities*](https://people.math.ethz.ch/~afigalli/papers-pdf/A-mass-transportation-approach-to-quantitative-isoperimetric-inequalities.pdf), Theorems 1.1, 2.3, A.1.
- Literature check, 2026-12-17: related results include [planar anisotropic lenses](https://arxiv.org/abs/2604.03510), [planar stability](https://www.cambridge.org/core/journals/proceedings-of-the-royal-society-of-edinburgh-section-a-mathematics/article/stability-inequality-for-planar-lens-partition/A1435563B51EA679AF8F16B077A23867), and constructions with [singular](https://arxiv.org/abs/2507.13995) or [prescribed](https://arxiv.org/abs/2606.07468) asymptotic cones. In particular the growth qualification is substantive. The precise comparison claimed here is removal of the symmetry hypothesis in [BN] in dimensions $n\ge2$ with their growth condition. The search did not establish priority.
