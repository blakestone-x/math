# Nonflat Gaussian minimizers in three dimensions and failure of stability under products

## 1. Result and scope

Let \(G^n\) denote Euclidean space with standard Gaussian probability
density \(w_n(x)=(2\pi)^{-n/2}\exp(-|x|^2/2)\). For a labeled locally BV
partition into \(q\) cells of prescribed masses \(v_i>0\),
\(\sum_i v_i=1\), write \(I_n(v)\) for the least Gaussian perimeter,
counting each interface once (half the sum of the cell perimeters).
Here \(q\) is finite and counts **all** the cells. Flat means that the
second fundamental form vanishes on every regular interface.
Full-dimensional means that, even up to rotation and null sets, the
partition cannot be written as a product with a line.

**Theorem A.** In \(G^3\), for every \(q\ge6\) and every such mass
vector, **every minimizing partition is full-dimensional and nonflat**.
It is stationary, regular and stable. Its product with a Gaussian line
is stationary and regular but **unstable**, even for compactly supported
smooth variations.

This gives a negative answer to the universal flatness question of
Milman and Neeman [MN, §12.3] and to the flatness alternative in
Milman's ICM survey [M, §9, problem (4)]. Those questions concern
stability, not just minimality. The examples here are minimizers
themselves. The assertion does **not** characterize all stable
partitions, settle planar flatness or decide whether a minimizer for
five cells in \(G^3\) can be flat.

**Theorem B.** For \(q\ge2\),
\[
 I_4(v)< I_3(v)\quad\Longleftrightarrow\quad q\ge5.
\]
For \(q\ge5\) and \(n\ge4\), every minimizer in \(G^n\) has first
moments \(\int_{\Omega_i}x\,d\gamma_n(x)\) spanning at least four
dimensions, where \(d\gamma_n=w_n\,dx\).

The geometric obstruction is that a full-dimensional flat stable
partition in three dimensions can have **at most five cells**.
Its dual would have to triangulate a convex body by regular
tetrahedra. The dihedral angles leave room for at most two.

For the full range of masses we use the plane-to-three-dimensional
profile inequality [G]. For a **standalone counterexample** to universal
flatness, take 64 equal masses: §5 proves the needed inequality directly,
without [G]. No numerical simulation or identification of the minimizing
shapes is necessary.

## 2. Local structure and connected cells

We use the regular open representatives. Existence, stationarity,
stability and regularity for Gaussian minimizers are [MN, Theorems 4.1
and 5.1, Lemmas 4.3 and 4.7, Corollaries 5.6 and A.3]; see also
[M, Definitions 7.1 and 7.3, Lemma 7.2 and the statements following
the definitions]. In particular they are regular and stable in the
sense of the survey: the constrained second variation is nonnegative
for smooth compactly supported vector fields with zero first
variation of each mass. We use the index form
\(Q=\delta^2 A-\lambda\cdot\delta^2 V\) with the stationary multipliers
\(\lambda\), total perimeter \(A\), and mass vector \(V\).

In §§2–4 let \(\Omega\) be a **flat**, full-dimensional,
Gaussian-stable regular partition of \(G^3\), in the sense of
[MN, Definitions 4.8 and 5.3]. No bound on \(q\) is assumed.
We spell out the arguments because [MN, Theorem 8.2] itself has
a restriction on \(q\).

By [MN, Theorem 5.1 and Remark 5.2] the entire boundary is made up
of regular faces, triple curves and isolated tetrahedral vertices.
There is **no exceptional stratum** in dimension three. The local
models are a plane, \(Y\times\mathbb R\), and the cone over the edges
of a tetrahedron, respectively, up to the stated local
diffeomorphisms. Every sector in a sufficiently small model chart
belongs to one open cell. Different sectors have different labels:
every two share a regular patch, which separates distinct labels.
In particular there are exactly four labels at a tetrahedral vertex,
all six pairs share patches there, and every three occur along an
incident triple curve.

Flatness makes each connected regular patch planar. At a triple curve
the oriented unit normals \(n_{ij}\), from \(i\) to \(j\), satisfy
\[
                       n_{ij}+n_{jk}+n_{ki}=0                         \tag{1}
\]
by stationarity [MN, Corollary 5.5]. Near a tetrahedral vertex this applies separately
to each of the four triples. The six constant normals therefore
have the form \(d_j-d_i\) for four vectors \(d_i\) at pairwise
distance one: fix one vector at zero and use (1) on triangles
containing it. These vectors form a regular tetrahedron. Similarly
there is a regular triangle at a triple and a unit segment at a face.
This uses only the incidence model and (1), not an assumption that
a regularity chart is an isometry.

### Connectedness

Here is the flat three-dimensional version of [MN, §8.4].
If cell 1 is disconnected, assign one component a new label \(q+1\).
Both resulting parts are nonempty open sets. This changes no boundary
patch because each incident label occupies a single local sector.
An incident sector is connected, so the refined labels are locally
unambiguous even at vertices. The refined interface graph, weighted by
Gaussian face areas \(A_{ij}\), is connected: any nontrivial union of
labels has positive perimeter, since its indicator cannot be constant
in the connected ambient space.

Choose nonnegative smooth cutoffs \(\chi_R\le1\), equal to 1 on
\(B_R\), supported in \(B_{2R}\), with \(|\nabla\chi_R|\le C/R\).
For any constants \(c_i\) on the refined labels prescribe normal
velocities \(u_{ij}=\chi_R(c_i-c_j)\). They are induced by a smooth
compactly supported ambient field. Indeed on each local chart a
constant vector \(X\) can realize the uncut differences: solve
\(X\cdot(d_j-d_i)=c_i-c_j\) relative to one fixed index, possible
by affine independence, and subtract to obtain the other equations.
Combine local solutions by a smooth partition of unity near the
compact support and multiply by \(\chi_R\).

The refined first variation is \(L_Rc\) for the positive graph
Laplacian with edge weights
\(\int_{\Sigma_{ij}}\chi_R w_3\,d\mathcal H^2\), by the normal-flux
formula. These matrices converge to the Laplacian \(L\) of \(A_{ij}\).
For large \(R\) solve \(L_Rc_R=e_{q+1}-e_1\) on the zero-sum space.
There \(L\) is positive definite, hence \(c_R\to c_*\ne0\).
The original mass derivative vanishes after recombining the parts
of cell 1. By [MN, Theorem 6.2], the original index form for these
fields is
\[
 \sum_{i<j}\int_{\Sigma_{ij}}
  \bigl(|\nabla_\Sigma u_{ij}|^2-u_{ij}^2\bigr) w_3\,d\mathcal H^2.
\]
Here the sum just subdivides the old faces by the refined labels:
all curvature terms, including the junction terms, vanish, and the
Gaussian potential has Hessian equal to the identity. All these fields
are tame in the sense of [MN] since the exceptional stratum is empty.
By finite perimeter, bounded \(c_R\) and the cutoff estimate, the
display tends to \(-c_*^{\mathsf T}Lc_*<0\). This contradicts
stability and proves connectedness.

## 3. A convex potential without a cell-count hypothesis

We construct affine functions \(f_i(x)=a_i\cdot x+b_i\), one for
each cell, such that
\[
 \Omega_i=\{x:f_i(x)>f_j(x)\text{ for all }j\ne i\},
 \qquad a_j-a_i=n_{ij}\text{ on every regular contact}.              \tag{2}
\]
This is a local-to-global argument related to [MN, §12.1]. It does
not invoke a classification theorem outside its range.

On crossing a regular patch from \(i\) to \(j\) at \(p\), add the
affine function \(x\mapsto n_{ij}\cdot(x-p)\). This depends on the
oriented patch, not on the precise crossing point. Within one of the
charts of §2 centered at a boundary point \(p_0\), every incident
patch lies in a plane through \(p_0\). The increments there are the
differences of the local functions \(d_i\cdot(x-p_0)\). Thus the sum
of increments on a generic path in such a chart depends only on
its initial and final sectors. Interior charts have zero increments.

Globally the sum on every generic polygonal loop is zero. Fill the
loop by a continuous disk, subdivided finely enough that the image of
each small triangle lies in a ball inside a single chart. The balls
can be chosen with slack by compactness and a Lebesgue number.
Use fine linear interpolation, perturbing interior mesh vertices
slightly, to make edges generic and vertices interior to cells.
Choose a mesh with no nonboundary edge joining two boundary vertices,
and choose boundary subdivision points away from crossings, retaining
the original polygonal boundary. Here generic edges cross
regular patches transversely and avoid seams and vertices: only
finitely many patches and straight seam pieces are needed in this
compact region, by the local models and flatness (a seam lies in
two distinct planes). Each small triangle has zero summed increment
by local exactness; inner edges cancel. This proves the assertion.

Fix a starting point and integrate along such paths. Each connected
open cell is polygonally path connected, so the resulting affine
function \(f_i\) is independent of the chosen endpoint within the cell.
The piecewise function \(F=f_i\) on each cell is continuous across
the boundary by the local description. On a generic oriented line
segment of direction \(u\) its slope jumps at every crossing by
\(n_{ij}\cdot u>0\). It is therefore convex, by approximating
arbitrary segments by generic ones. Segments joining different
cell interiors have at least one crossing, so the slopes \(a_i\)
are distinct.

Each affine piece supports \(F\) from below, whence \(F=\max_i f_i\);
the maximum on each open cell is strict because the gradients are
distinct. At a boundary point the incident labels all attain this
maximum. Conversely, if \(f_i=F\) at a point, interpolation towards a
point strictly inside cell \(i\) gives strict dominance along the
open segment. The strict-dominance set is exactly \(\Omega_i\)
since boundary points have multiple active labels. Consequently
the active labels are exactly those of the closed cells through
the point. This proves (2), including all ties.

## 4. The tetrahedral obstruction

Let \(P=\operatorname{conv}\{a_i\}\). It has dimension three:
otherwise a nonzero direction perpendicular to all \(a_j-a_i\)
would give a line factor in (2). By §2, at any \(x\) the active
slopes have pairwise distance one, since every pair of incident
labels shares a regular face. Each active set is thus affinely
independent and has at most four elements.

Consider the lift \(L=\operatorname{conv}\{(a_i,b_i)\}\) in
\(\mathbb R^4\). Every lifted point is an exposed vertex, by
strict dominance for some functional \((x,1)\). If \(L\) has
dimension three, it is an affine graph over \(P\), and a single
functional \((x,1)\) exposes all of \(L\). Thus in this case
\(q=4\) and \(P\) is a unit regular tetrahedron.

Otherwise project the upper facets of \(L\), those with outward
normal a positive multiple of some \((x,1)\). Their projections form
a face-to-face triangulation of \(P\) into regular unit tetrahedra.
Indeed:

* The top of every vertical fiber lies on an upper facet. If no
  active facet inequality there had positive last coefficient, a
  small vertical increase would be feasible.
* Each such facet is a graph over its projection. Its vertices are
  precisely the lifted active points at its exposing \(x\), hence
  project to the four vertices of a regular tetrahedron.
* Intersections project to common faces, since upper points have
  unique height over their projection. Each \(a_i\) occurs as a
  triangulation vertex by the exposure property.

The interior dihedral angle of a regular tetrahedron is
\(\alpha=\arccos(1/3)\), as follows by taking normals to two
faces. In particular
\[
                   \pi/3<\alpha<2\pi/5,
\]
since \(\cos(2\pi/5)=(\sqrt5-1)/4<1/3\).
No triangulation edge can be interior: a transverse section at its
relative interior would give an integer multiple of \(\alpha\)
equal to \(2\pi\), whereas \(5\alpha<2\pi<6\alpha\).
At a boundary edge the section has angle at most \(\pi\) by
convexity, so at most two tetrahedra meet there.

It follows that a tetrahedron cannot have two neighbors across
distinct faces, since those faces meet in an edge and three
tetrahedra would contain that edge. The facet-adjacency graph is
connected: a generic segment joining two tetrahedron interiors
within \(P\) misses the edges and vertices. Hence there are at
most two tetrahedra. In the two-tetrahedron case the distinct
apices lie on opposite sides of the common triangular face, and
the plane of that face cuts the **whole hull** in exactly that
triangle: the two closed tetrahedra exhaust \(P\), and each has
that section. This gives the triangular bipyramid. Counting
vertices proves
\[
        \boxed{\quad q\in\{4,5\}\quad
        \text{for any full-dimensional flat stable regular
        partition in }G^3.\quad}                                    \tag{3}
\]

## 5. Forcing all three dimensions

For \(q\ge6\), take any minimizing partition in \(G^3\).
If it admitted a line factor, its two-dimensional base would have
the same masses and perimeter by the Gaussian product formula.
But [G, Theorem (1)] gives \(I_3(v)<I_2(v)\) for every \(q\ge4\).
Thus the partition is full-dimensional. Applying (3) shows it is
nonflat. A nonzero second fundamental form somewhere on a smooth
interface is nonzero on a relatively open patch there.

### A counterexample independent of [G]

In fact it suffices to take \(q=64\), \(v_i=1/64\). We give the
details to separate the basic negative answer from the stronger
all-masses result.

For a general planar partition write \(w=w_2\) and \(v_*=\max_i v_i\).
The planar BV inequality \(2\sqrt\pi\|u\|_2\le |Du|(\mathbb R^2)\)
for \(u\ge0\) follows from the layer-cake formula, Minkowski's
integral inequality, Euclidean isoperimetry and coarea. Apply it to
\(u=w\,1_E\) for one cell \(E\). The product rule gives
\[
 2\sqrt\pi\Big(\int_E w^2\,dx\Big)^{1/2}
 \le P_\gamma(E)+\int_E |x|w\,dx .
\]
All terms are finite for finite Gaussian perimeter; the product
rule holds locally and the displayed majorant is integrable globally.
By Cauchy–Schwarz,
\[
 \int_E w^{3/2}\,dx \le
       \sqrt{v_*}\Big(\int_E w^2\,dx\Big)^{1/2}.
\]
Summing over the cells and dividing by two yields
\[
 I_2(v)\ge \frac{\sqrt\pi}{\sqrt{v_*}}\int_{\mathbb R^2} w^{3/2}\,dx
    -\frac12\int_{\mathbb R^2}|x|w\,dx
 = \frac{\sqrt2}{3\sqrt{v_*}}-\sqrt{\frac{\pi}{8}} .                 \tag{4}
\]
The integrals are \(2/(3\sqrt{2\pi})\) and \(\sqrt{\pi/2}\) by
polar coordinates. For the 64 equal cells this gives \(I_2>3.14\)
using \(\sqrt2>1.414,\ \pi<22/7\).

For \(G^3\) take the \(4\times4\times4\) product of Gaussian
quartile intervals. With \(\Phi\) the standard normal distribution
function, \(\varphi=\Phi'\), \(t=\Phi^{-1}(3/4)\), the cost is
\(3(\varphi(0)+2\varphi(t))\). We have \(\varphi(0)<2/5\) by
\(\pi>25/8\), and
\[
 \Phi(2/3)-1/2 <
 \frac25\left(\frac23-\frac4{81}+\frac4{1215}\right)<\frac14
\]
by \(e^{-u}\le1-u+u^2/2\) for \(u\ge0\).
Hence \(t>2/3\) and \(e^{-t^2/2}< e^{-2/9}\le65/81\), giving
\[
             I_3\le 3(\varphi(0)+2\varphi(t))
               <\frac65(1+130/81)<3.13.
\]
Thus here \(I_3<I_2\) by elementary estimates alone. The grid is
only a competitor; the stable counterexamples are the minimizers.

## 6. A negative constrained variation after extrusion

Let \(\Omega\) be one of the nonflat three-dimensional minimizers
above and \(\widehat\Omega=\Omega\times\mathbb R\). The product
has the same masses and perimeter. It is regular in the sense of
[M, Definition 7.1]: the regular sheets and the \(Y,T\) charts
take products with a line, there is no other stratum, and the
local upper density bound follows by integrating the old bound
over an interval of length \(2r\). It is stationary with the same
multipliers. Indeed for a compactly supported smooth field
\((U(x,s),h(x,s))\) the horizontal terms in the first variations
are the base variations at fixed \(s\), integrated against
\(d\gamma_1(s)\); the remaining term \(\partial_s h-sh\) integrates
to zero for each \(x\) in both volume and surface integrals.

We record the instability calculation from [MN, Lemma 8.3 and
Proposition 8.4] to make clear that the test field can be compactly
supported. Put
\[
 N(X)=\sum_{i<j}\int_{\Sigma_{ij}}(X\cdot n_{ij})^2 w_3\,
                                      d\mathcal H^2.
\]
For the stationary regular nonflat base, [MN, Lemma 8.3 and Proposition 7.1] supplies
a smooth compactly supported field \(X\) with
\(R(X)=Q_\Omega(X)+N(X)<0\). This is exactly their form \(R\)
in the Gaussian case, by [MN, Theorem 6.2] and
\(\nabla^2(-\log w_3)=\mathrm{Id}\). The field need not preserve
the base masses to first order.

Take \(f\in C_c^\infty(\mathbb R)\) odd, with
\(\int f^2\,d\gamma_1=1\) and \(\int (f')^2\,d\gamma_1\) arbitrarily
close to 1, by multiplying \(s\) by smooth even cutoffs at increasing
radii with bounded derivatives and renormalizing. Set
\(Y(x,s)=(f(s)X(x),0)\). Its first mass variation is zero by
oddness. The index form on the product is
\[
 Q_{\widehat\Omega}(Y)=Q_\Omega(X)
      +N(X)\int(f')^2\,d\gamma_1
    =R(X)+N(X)\left(\int(f')^2\,d\gamma_1-1\right).                 \tag{5}
\]
Indeed if \(T_t\) is the base flow of \(X\), the product flow is
\((T_{tf(s)}(x),s)\). At fixed \(s\) the volume calculation is
the base one. In the surface calculation the additional vertical
tangent vector has horizontal component
\(tf'(s)X(T_{tf(s)}(x))\). Projecting off the moved base tangent
plane gives the extra Jacobian factor
\[
 \sqrt{1+t^2 f'(s)^2
       (X(T_{tf(s)}(x))\cdot n_{ij,tf(s)})^2},
\]
where the normal is taken on the moved face. Its second derivative
at zero supplies precisely the extra term in (5); compact support
and smooth ambient flows justify the differentiation. Thus (5)
is strictly negative for a suitable cutoff. This proves failure of
stability under taking a Gaussian line product, as well as Theorem A.

## 7. The profile drop and first moments

The inequality \(I_{n+1}\le I_n\) follows by taking products.
For \(q\ge6\), equality from three to four would make the preceding
product a minimizer, contradicting (5). For \(q=5\) equality
would also give a product minimizer in \(G^4\), whereas
[MN, Theorems 1.1–1.2] require a simplicial partition there,
whose face normals span four dimensions. For \(2\le q\le4\)
both minima are the same simplicial cost, since the model uses only
\(q-1\) dimensions.

For any Gaussian minimizer the span of the first moments has
dimension equal to the effective dimension by [MN, Lemmas 4.14
and 4.16, Corollaries 4.15 and A.3]: the translation derivative
of each mass is the negative of the corresponding first moment,
as a row vector. If this rank were at most three for \(n\ge4\),
the partition could be realized in \(G^3\) at the same cost,
adding trivial factors if needed. For \(q\ge5\) this contradicts
\(I_n\le I_4<I_3\), proving Theorem B.

## Sources and comparison

* [MN] E. Milman and J. Neeman,
  [The Gaussian Double-Bubble and Multi-Bubble Conjectures](https://annals.math.princeton.edu/2022/195-1/p02),
  *Annals of Mathematics* **195** (2022), 89–206.
  Numbering follows [arXiv:1805.10961v3](https://arxiv.org/pdf/1805.10961v3),
  notably [§8](https://arxiv.org/pdf/1805.10961v3#page=45)
  and [§12.3](https://arxiv.org/pdf/1805.10961v3#page=62).
* [M] E. Milman,
  [Multi-Bubble Isoperimetric Problems](https://arxiv.org/pdf/2510.07078v2),
  ICM survey, especially [§7](https://arxiv.org/pdf/2510.07078v2#page=11)
  and [§9, problem (4)](https://arxiv.org/pdf/2510.07078v2#page=21).
* [G] [A strict Gaussian multi-bubble profile drop from the plane to three dimensions](https://github.com/blakestone-x/math/blob/cd04d82cb01196eb660d1eebad2578b63665110c/Square-Partitions/gaussian-profile-drop-two-to-three-3428/theorem.md),
  repository theorem 3428. Only the strict profile inequality is
  used; §5 provides a separate 64-cell argument for the negative answer.
* E. Milman and B. Xu,
  [Standard bubbles (and other Möbius-flat partitions) on model spaces are stable](https://arxiv.org/abs/2504.11185).
  The Gaussian implication studied there goes from flatness to stability,
  not the converse; none of its technical stability criteria are
  required here.

The literature check of December 17, 2026 covered Gaussian stable
partitions, nonflat clusters, dimension deficiency and multi-bubbles
beyond the simplex range. This is a mathematical answer to the stated
universal question, not a claim of bibliographic priority, formal
verification or outside peer review. The tetrahedral argument is
specific to dimension three: in higher dimensions one may not discard
the exceptional stratum.
