# Saddle points of double-bubble profiles and exact minimizers on thin three-tori

## Results and scope

Write \(I_M(a,b)\) for the least interface measure of a partition of a
compact Riemannian manifold \(M\) into chambers of volumes \(a,b\) and
the remaining volume, all positive. Interfaces count once. Equivalently
we minimize half the sum of the three perimeters over finite-perimeter
partitions. On flat surfaces we use the regular representative of a
minimizer [M, Theorem 2.3, its modified problem (4), and §2.4]. For
the infinite cylinder the exterior has infinite area; there we use the
double-bubble profile of [R].

**Theorem 1 (saddle).** On every flat two-torus, and on the flat
infinite cylinder, the two-area profile has indefinite Hessian wherever
the standard chain is the strict minimizing type and the three areas
are distinct (the two finite areas on the cylinder). Such points form
a nonempty open set. In particular the profile is not jointly concave.

**Theorem 2 (exact products).** Let \(X\) be **any** flat two-torus of
systole one, \(S^1_\epsilon\) the circle of circumference \(\epsilon\).
For
\[
 0<\epsilon\le1/100,\qquad .205<m<.215,\qquad .245<n<.255
\]
we have
\[
 I_{X\times S^1_\epsilon}(\epsilon m,\epsilon n)
                   =\epsilon I_X(m,n).
\]
Every minimizer is, up to null sets, the product of a minimizing
two-dimensional chain with the entire circle. The three-dimensional
profile has indefinite Hessian throughout this open volume region.
In particular the least area separating two volumes is **not jointly
concave on general flat three-tori**, even rectangular ones.

**Theorem 3 (a cubic obstruction, not a cubic disproof).** On the
unit cubic three-torus, if the two-volume profile is concave, the set
of volume pairs admitting a minimizing cylinder over a standard
two-dimensional chain is contained in a countable union of Lipschitz
graphs, allowing different graph directions. In particular that set
has planar measure zero and empty interior.

Carrión-Álvarez, Corneli, Walsh and Beheshti [A] pose a concavity
conjecture (3.7) in the setting of the cubic three-torus. Their
central Conjecture 2.1 and Figure 2 also propose a phase diagram
including a region for the Cylinder String, described in §§2.1 and
2.3 as a product of a symmetric chain with a circle. Thus **joint
concavity and a positive-area phase of such exact products cannot both
hold**. This is a compatibility obstruction; it does not decide which
fails on the cube. A broader use of a topology name without exact
product geometry, or isolated data points in a numerical plot, is not
excluded by Theorem 3. The examples of Theorem 2 are noncubic.

## 1. The sign of the Hessian

By scaling, normalize the systole of the base surface to one.
By [R] and [T], for an ordered triple \(m<n<l\) on a torus the chain
encloses the two smaller areas \(m,n\). On the cylinder use \(m<n\).
Work in the short chart [T, (1)–(2)], writing the larger area first:
\[
\begin{gathered}
 0<x<1/2,\quad y>1/2,\quad z=1-y>0,\quad
 t=y-z,\quad \beta=\pi/6,\quad
 h_0=\sqrt3+\frac{1-t^2}{2x},\\
 \tan\delta=t/h_0,\quad 0<\delta<\beta,\quad v_\pm=\beta\pm\delta,\\
 M(v)=\frac{v-\sin v\cos v}{2\sin^2v},\qquad M(0)=0,\\
 n=xy+y^2M(v_+)-x^2M(\delta),\qquad
 m=xz+z^2M(v_-)+x^2M(\delta).
\end{gathered}
\]
The chain perimeter \(C=C(n,m)\) is analytic locally, with
\[
   C_n=2p_n=2\sin v_+/y,\qquad C_m=2p_m=2\sin v_-/z .
\]
The following calculation concerns the chain score itself, so it
holds also at a minimizing tie whenever the areas are distinct.

Put \(T=n+m\). From [R, §2], \(T_x\ge1,\ T_y\ge0,\ m_x>0,\ m_y<0\).
Hence
\[
 \det\frac{\partial(n,m)}{\partial(x,y)}
 =T_xm_y-T_ym_x<0.
\]
Since \(\delta_x>0\) the change from \((x,y)\) to \((y,\delta)\)
also has negative determinant. Therefore
\(\det\partial(n,m)/\partial(y,\delta)>0\). On the other hand
\[
 \det\frac{\partial(p_n,p_m)}{\partial(y,\delta)}
   =\frac{\sin(2\delta)-t\sin(2\beta)}{2y^2z^2}<0.
\]
To see the last sign, put \(q=1-t^2>0\); then \(h_0>\sqrt3+q\).
The function \(\sqrt3(h^2+t^2)-4h\) increases for \(h\ge\sqrt3\),
and at \(h=\sqrt3+q\) it equals
\((2-\sqrt3)q+\sqrt3 q^2>0\). Use
\(\sin(2\delta)=2th_0/(h_0^2+t^2)\).
Dividing the two determinants and multiplying by 4 now gives
\[
                            \det D^2 C<0.                 \tag{1}
\]
On a strict chain patch this is the actual Hessian of the profile.
Sorting the chamber labels locally just makes an invertible affine
change of the two free area coordinates. Thus the signature is
independent of which chamber was initially called exterior. A positive
second directional derivative violates midpoint concavity for all
sufficiently small symmetric steps in that direction. Section 3 gives
a uniform open patch on every base.

## 2. A thin-product lemma

The mechanism forcing **exact** products does not need a classification
of three-dimensional competitors. Let \(J=I_X\) be a two-volume profile
on a closed Riemannian manifold \(X\); the base dimension is arbitrary.
Suppose \(J\) is attained at a pair \(u\) with \(J_0=J(u)>0\), and on a
closed sup-norm box of radius \(r>0\) about \(u\) in the positive volume
domain one has
\[
       J(v)\ge J_0+p\cdot(v-u)-\tfrac K2|v-u|_2^2,\quad K\ge0 .
                                                            \tag{2}
\]
For example an operator norm bound on the Hessian suffices. Then
\[
   \epsilon J_0/2\le r,\qquad \epsilon^2 J_0K<2               \tag{3}
\]
imply \(I_{X\times S^1_\epsilon}(\epsilon u)=\epsilon J_0\), and
the minimizers are precisely the products of base minimizers with the
circle, up to null sets.

**Proof.** A product gives the upper bound. Consider any competitor
with perimeter \(P\le\epsilon J_0\). For its chamber indicators
\(\chi_i\), \(i=0,1,2\), let \(H,V\) be half the sums over the three
chambers of the total variations of their horizontal and vertical
distributional derivatives, respectively. By polar decomposition of
each derivative and the triangle inequality in \(\mathbb R^2\),
\[
                       P^2\ge H^2+V^2.                      \tag{4}
\]
Indeed integrate the vector of the two nonnegative component norms
of each unit polar vector, summing with weight
\(d|D\chi_i|/2\); its norm before integration is one.

The integral of the slice perimeters in \(X\) is bounded by \(H\);
the integral of the slice perimeters on the circle fibers is bounded
by \(V\). Here and below, slice perimeter also counts interfaces once.
These BV slicing inequalities follow directly from the dual definition:
for each indicator take a countable \(C^1\)-dense family of smooth unit-ball
test fields on the slice factor including zero. Select a field maximizing
the slice divergence integral among the first \(N\) measurably on the
other factor. Approximate the resulting finite selector by smooth convex
weights in \(L^1\) on that other factor (smooth nonnegative approximants
to the partition of unity, for instance by heat smoothing). Only
derivatives along the slice enter the divergence. The integral of the
maximum is thus bounded by the corresponding partial variation. Let
\(N\) increase and use monotone convergence. This also gives finite
perimeter on almost every slice.

Let \(\alpha\) be the measure in \(X\) of the circle fibers not occupied
almost everywhere by a single chamber. Each such fiber of finite
perimeter has at least two jumps around the circle, so
\[
                2\alpha\le V\le P\le\epsilon J_0 .
\]
If \(u(s)\) denotes the two volumes in the horizontal section at \(s\),
then \(\int u(s)\,ds=\epsilon u\). Away from the mixed fibers the label
is independent of \(s\) almost everywhere. Each component of \(u(s)\)
thus varies in an interval of length at most \(\alpha\), so that
\(\|u(s)-u\|_\infty\le\alpha\le r\) almost everywhere. Applying (2)
slice by slice, the linear terms integrate to zero and
\[
                H\ge\epsilon(J_0-K\alpha^2)>0 .
\]
Positivity follows from (3) and \(\alpha\le\epsilon J_0/2\). Therefore
\[
 P^2\ge\epsilon^2 J_0^2+
         (4-2\epsilon^2J_0K)\alpha^2+\epsilon^2K^2\alpha^4 .
\]
It follows that \(\alpha=0\). By Fubini the configuration agrees
almost everywhere with a common base partition times the full circle.
The base perimeter is at least \(J_0\) and product perimeter is exactly
\(\epsilon\) times the base perimeter; hence the base minimizes and
equality holds. This proves the lemma.

## 3. Explicit parameters

On the larger open box
\[
                  .19<m<.23,\qquad .23<n<.27,              \tag{5}
\]
the standard chain is strictly minimizing for every systole-one base.
Indeed \(m+2n<.77<\sqrt3/2\), so the third chamber on every such torus
is largest. The chain wins strictly on the diagonal for these smaller
areas by [T]. Increasing \(n\) at fixed \(m\), it can exit only at the
plateau \(\min(3,2+c\sqrt m)\) with \(c=\sqrt{8\pi/3-2\sqrt3}\).
But by [T, §3] the chain has \(C_n\le2\) up to any exit. Its score
up to that point is bounded by
\[
 C(m,m)+2(n-m)=\pi/3+\sqrt3/2+2m+2n<2.92,
\]
whereas the plateau exceeds \(2.95\). This proves the claim and
completes Theorem 1.

We record deliberately loose Hessian bounds for reproducibility.
Since \(M(v_-)+M(\delta)\le M(\beta)<.2\) by convexity,
\(m\le xz+.05\). Hence \(xz>.14\), and \(x,z>.28\) because both
are at most \(1/2\); in particular \(t<.44\). With \(g=2yz\),
\[
 0<\delta_x\le\frac{tg}{(\sqrt3 x+g)^2}\le\frac{t}{4\sqrt3 x}<1,
 \qquad
 0<\delta_y\le2/\sqrt3+\frac{2t^2}{3x}<2.
\]
Use \(M'(\beta)<.5,\ M'(2\beta)<.6,\ M(2\beta)<.41\) from the
elementary formulas in [R, §2]. Differentiating the chart gives
\[
 1\le T_x<2,\quad 0\le T_y<3,\quad 0<m_x<1,\quad
 .14<-m_y<1 .
\]
In detail, for \(K_1=y^2M'(v_+)-z^2M'(v_-)\in[0,.6)\),
\(T_x=1+K_1\delta_x\) and
\(T_y=2(yM(v_+)-zM(v_-))+K_1\delta_y\).
Also, putting \(K_2=x^2M'(\delta)-z^2M'(v_-)\), we have
\[
 m_x=z+2xM(\delta)+K_2\delta_x,\qquad
 -m_y=x+2zM(v_-)-K_2\delta_y\ge x-x^2>.14 .
\]
The upper bounds use \(|K_2|\le1/8\); positivity of \(m_x\) also
follows from \(z>.28\). The inverse Jacobian from \((T,m)\) to
\((x,y)\) thus has operator norm at most \(\sqrt{15}/.14<28\)
by its adjugate and determinant. The Jacobian from \((n,m)\) to
\((T,m)\) has norm less than 2.

Lastly the absolute derivatives of \((p_n,p_m)\) with respect to
\((x,y)\) are entrywise bounded by
\(\left(\begin{smallmatrix}2&8\\4&14\end{smallmatrix}\right)\):
for example
\(|(p_m)_y|\le2/z+1/(2z^2)<14\).
That matrix has Frobenius norm \(<17\), so
\[
          \|D^2 C\|_{\rm op}<2\cdot17\cdot28\cdot2<2000.
\]
For the inner open box in Theorem 2 take \(r=.015\); the closed
box of that radius around each such pair is contained in (5).
With \(J_0<3,\ K=2000,\ \epsilon\le.01\), both tests (3) hold.
The thin-product lemma proves Theorem 2. In physical volume coordinates
the Hessian is the base Hessian divided by \(\epsilon\), so its
determinant is still negative, not merely negative in a limiting
calculation.

## 4. The obstruction on the cube

Let \(I_3\) be the cubic three-torus profile and \(I_2\) that of its unit
square two-torus section. The product inequality is \(I_3\le I_2\).
If a product with a chain section minimizes, the section must itself
minimize: any cheaper section would give a cheaper product. Away from
the three lines of equal chamber volumes, work in sorted coordinates
near such a contact point. The analytic chain score \(C\) there
satisfies \(I_3\le I_2\le C\), with equality at the point. Indeed
the chart persists locally and gives cylinder competitors, and [R]
transfers the profile. This also handles contacts at phase boundaries.

By (1) there is a direction of positive second derivative for \(C\).
In a sufficiently small convex neighborhood it stays strictly positive
for all directions in a fixed open double cone about that direction.
If \(I_3\) is concave, no two contact points for this chart in that
neighborhood can have their difference in the cone: the midpoint value
of \(I_3\) would be at least the average of the endpoint values of \(C\),
strictly greater than the midpoint value of \(C\). Thus orthogonal
projection onto the line perpendicular to the cone axis is one-to-one
on the contact set there; the excluded cone bounds the slope of its
inverse. The set lies on a Lipschitz graph (extend from its projected
subset by ordinary Lipschitz extension in one dimension). The chart
is single-valued by [R]; second countability gives a countable cover.
Adding the equal-volume lines proves Theorem 3 for coordinate products.

The same argument even allows chains pulled back from the orthogonal
quotient by any primitive closed geodesic direction. The quotient is
a flat two-torus, its circle fibers have common length \(b\), and
volumes and interface areas of a pullback are \(b\) times the
corresponding base areas and lengths, by local product coordinates.
Rescale the base by its systole \(\ell\); the local upper score becomes
\(b\ell\,C(n/(b\ell^2),m/(b\ell^2))\) in sorted physical volumes.
Positive rescaling does not change (1)'s sign. There are only countably
many primitive lattice directions, so the same conclusion holds.

## References

* [R] [Short axes and the double-bubble phase portrait of every flat two-torus](https://github.com/blakestone-x/math/blob/6447aa2c183b11ddc36acf35290994320d2338bf/Square-Partitions/flat-torus-phase-portrait-3366/theorem.md).
* [T] [The two triple points and all phase transitions of the cylindrical double bubble](https://github.com/blakestone-x/math/blob/25903c62b4cc88d494516d97325c06ca316b9d92/Square-Partitions/cylinder-double-bubble-phase-topology-3369/theorem.md).
* [M] Frank Morgan, [Soap bubbles in R² and in surfaces](https://msp.org/pjm/1994/165-2/pjm-v165-n2-p07-s.pdf),
  Theorem 2.3, proof of the modified minimization problem and §2.4.
* [A] Miguel Carrión-Álvarez, Joseph Corneli, Genevieve Walsh and
  Shabnam Beheshti, [Double bubbles in the 3-torus](https://arxiv.org/pdf/math/0208120),
  Conjectures 2.1 and 3.7, Figure 2, and the
  [author-hosted version](https://genevieve.walsh.math.tufts.edu/papers/corneliproofs.pdf),
  especially pp. 81–84.

No historical priority, external peer review or formal verification is
claimed. The distinction between thin flat tori and the cubic torus is
essential to the conclusions here.
