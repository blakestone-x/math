# Uniform large-bulk double bubbles and the eventual exact quadratic law for long rectangular tori

## Abstract

The three-phase large-bulk profile on a rectangular three-torus holds for **all** positive remaining volumes once each bulk has volume at least four times the base area times the longer base period. This is a universal sufficient condition, not a proposed sharp constant. The proof finds exact pure intervals by a two-arc cut estimate using scalar isoperimetry and the opposite-end bridge profile. As a consequence the exceptional area fraction of the Double Slab is eventually an exact quadratic in inverse period. The linear coefficient is elementary. The quadratic coefficient is specified by a bounded, fixed two-finite-chamber region in the infinite product.

## Theorems

Let \(N=S^1_{\ell_1}\times S^1_{\ell_2}\), where the subscripts denote circumferences, \(0<\ell_1\le\ell_2\), and \(T_h=N\times S^1_h\), \(h\ge\ell_2\), with orthogonal flat metrics. Put \(B=\ell_1\ell_2\), \(L=B\ell_2\), \(H=h/\ell_2\). Give the three labels volumes \(a,b,c>0\), \(a+b+c=Bh\). Count each interface once. Write \(I_h(a,b,c)\) for the minimum and \(\theta_h\) for the fraction of the volume simplex, in normalized Lebesgue area, on which \(I_h<3B\). The three consecutive axial slabs (Double Slab) have area \(3B\).

Set
\[
 D=2\pi/3-\sqrt3/2,\quad W=5\pi/12,\quad
 u=\frac1{4D},\qquad v=\frac1\pi,\qquad
 t=\frac{3-\pi/3-\sqrt3/2}{4}.
\]
In particular \(0.203<u<0.204<0.271<t<0.272<v<0.319\). Use the bridge excess of [P]:
\[
                F(a)=\min\{3W^{1/3}a^{2/3},\,2\sqrt{D\ell_1a},\, B\},
                \qquad F(0)=0.
\]

**Theorem 1 (uniform identification).** If \(b,c\ge4L\), then
\[
                         I_h(a,b,c)=2B+F(a) .                       \tag{1}
\]
Every minimizer has a pure axial window of each bulk label. Up to the choices of center, axis and order, all minimizers consist of one flat bulk transition and one minimizing bridge of [P] carrying the full volume \(a\). Thus the possibilities correspond exactly to the winning terms: spherical lens, wrapped planar lens, Double Slab. Both winning geometries occur at each tie. There is no positive lower cutoff on \(a\), and the condition is independent of the aspect ratio of \(N\).

**Theorem 2 (exact second coefficient).** Write \(\mathcal J_\infty(m_1,m_2)\) for the least total interface area on \(N\times\mathbb R\) at two prescribed finite volumes \(m_1,m_2\), with the remaining exterior of infinite volume. Define a dimensionless region
\[
 \mathcal C_N=\{(x,y)\in[u,4]^2:\ \mathcal J_\infty(Lx,Ly)<3B\}.
\]
Then for every fixed \(N\) and all sufficiently large \(h\),
\[
 \boxed{\displaystyle
 \theta_h=\frac{6u}{H}+\frac{6|\mathcal C_N|-9u^2}{H^2}.}           \tag{2}
\]
This is an eventual equality with no asymptotic remainder. The coefficient is not asserted to be elementary: the auxiliary problem has **two** finite chambers, not one finite chamber between different bulk ends. The following bounds hold already for every \(H\ge1\):
\[
 6(t-u)^2-9u^2
 \ \le\ H^2\theta_h-6uH\
 \le\ 6\big((4-u)^2-(4-v)^2\big)-9u^2 .                             \tag{3}
\]

## 1. Two bulk cuts

Rescale all lengths so that \(\ell_2=1\). We keep the same symbols; now \(B=L=\ell_1\le1\), \(H=h\). An axial window means the entire base times a nonempty open interval, pure up to null sets. Denote the two bulk sets by \(E_b,E_c\), and the finite label of mass \(a\) by \(A\).

First, the right side of (1) is achievable. Use slabs of widths \((b+a/2)/B,(c+a/2)/B\) for the two bulk labels. At one interface insert the centered chamber of [P], keeping the other interface flat. For a constant thickness the required half-height is \(a/(2B)\), strictly smaller than both widths. In the winning ranges of the lenses the outer radii are less than one by [P, §1], so there is again ample room. Each side gives up exactly \(a/2\).

If a cluster (not necessarily minimizing) has both pure windows, cut once in each. The two arcs between cuts extend without area cost to bridges on \(N\times\mathbb R\) with different pure ends. If the respective \(A\)-masses are \(a_1,a_2\), the area is therefore at least
\[
                    2B+F(a_1)+F(a_2)\ge 2B+F(a_1+a_2).             \tag{4}
\]
For zero mass the bridge lower bound is \(B\) by axial slicing. The inequality is strict when both masses are positive, since \(F(x)/x\) is strictly decreasing for \(x>0\), directly from the formula. The same argument applies with any bulk volumes and even when \(A\) is absent. In equality the zero-mass bridge must be a single flat wall: equality in the projection bound forces vertical normals a.e. and exactly one jump per axial fiber, hence a single jump at a common height by connectedness. The other bridge is classified in [P]. Thus to prove Theorem 1 it suffices to find both windows in every minimizer.

## 2. Slice estimates and separation of the two low sets

Take a minimizing cluster, of area \(P\le3B\). For \(i=b,c\) let
\[
 d_i(z)=1-|E_i\cap(N\times\{z\})|/B
\]
be its fractional deficiency on an axial slice, using two-dimensional area. Work with a common full-measure set of good levels: Lebesgue points with the BV traces on both sides equal to the slice, no perimeter charged on the cutting plane, and the usual slicing identities. In particular \(d_i\) has its Lebesgue value there. Let
\[
                         p(d)=2\min\{\sqrt{\pi d},1,\sqrt{\pi(1-d)}\}.
\]
The normalized perimeter of a slice of fraction \(1-d\) on \(N\) is at least \(p(d)\), where normalization divides by \(B\). For smooth sets, if any boundary loop is essential there are at least two such loops by their oriented homology sum, each of length at least \(\ell_1=B\). If all loops bound disks, outside the maximal such disks there is only one phase. The disks lift to the plane preserving length and area, and summing the planar isoperimetric lower bounds gives at least \(2\sqrt{\pi B\min(d,1-d)}\) before division. Strict approximation in BV gives the general bound.

Slicing in the interval variable on the axial circle and testing the horizontal slices give
\[
  \left(\int p(d_i)\,dz\right)^2+\operatorname{TV}(d_i)^2
                 \le (\operatorname{Per}(E_i)/B)^2\le9.             \tag{5}
\]
Indeed the integral of the lengths of reduced slice boundaries equals the integral of the norm of the base component of the unit normal. The total variation of the slice-mass fraction is bounded by the integrated absolute axial component divided by \(B\). Use the triangle inequality for the vector of the two nonnegative normal lengths.

For \(0<r\le1/10\) and \(d\ge r\),
\[
                 1-d\le h_r p(d),\qquad h_r=\frac{1-r}{2\sqrt{\pi r}},
                                                                     \tag{6}
\]
by the three explicit branches. Each bulk must have a good level with \(d_i<1/20\), since otherwise its normalized mass would be at most \(3h_{1/20}<4\). At such a level the other bulk has deficiency \(>19/20\). Thus \(\operatorname{TV}(d_i)>1.8\) by traversing the circle in both directions between these levels, and
\[
                              \int p(d_i)\,dz\le2.4.                \tag{7}
\]

Let \(r=1/10\) from now on and let \(\Lambda_i\) consist of good levels with \(d_i<r\). The two sets are disjoint and contain no cyclically alternating quadruple, since that would give variation \(>4(1-2r)=3.2\) for \(d_b\), contradicting (5). Consequently between any two distinct levels of \(\Lambda_i\) exactly one of the two arcs contains no point of the other low set. Use only this arc. Any such chosen \(b\)-arc and \(c\)-arc are disjoint: neither contains an endpoint of the other, including at the ends. Equivalently cut the circle at one opposite low level; all the chosen arcs of the first color are the ordinary intervals between its low levels in this linear order.

## 3. Filling and the clean-window alternative

For a chosen arc \(J\) of bulk \(i\), with ends \(l,r'\), put
\[
 m=\int_J d_i(z)\,dz,\qquad
 e=d_i(l)+d_i(r'),\qquad
 \delta=|A\cap(N\times J)|\le Bm .
\]
Write \(P_J\) for the original total interface area in the open window. Say the arc has a **strict gain** if
\[
                             P_J>Be+F(\delta).                      \tag{8}
\]
A pure arc is neutral, with all terms zero (including the endpoint deficiencies by the good-level condition).

If each label furnishes either a strict gain or a pure arc, then both must furnish pure arcs. In fact choose one of the two designated arcs for each label. Fill both with their respective bulk labels; they are disjoint. The new area is at most \(P-\sum P_J+B\sum e\), because the only new cost is the mismatched trace area at each of the four cuts. It is at least \(2B+F(a-\sum\delta)\) by (4), regardless of the two new bulk volumes. Subadditivity gives \(F(a-\sum\delta)+\sum F(\delta)\ge F(a)\). If even one of the two choices satisfied (8), these inequalities would imply \(P>2B+F(a)\), impossible. Nothing here requires different connected components of \(A\) in the two windows; a component meeting both is simply cut at the same four traces.

We show that the alternative always holds for each bulk. Suppose for one label that there is no pure chosen arc and (8) fails for every chosen arc. Write \(d=d_i\). Truncate the complement of \(E_i\) to a chosen window and extend by the empty set along the infinite product. Its perimeter is at most \(P_J+Be\). By [V, (2)] its scalar perimeter is at least \(S(Bm)\), where
\[
               S(x)=\min\{(36\pi)^{1/3}x^{2/3},\
                                  2\sqrt{\pi\ell_1x},\ 2B\}.
\]
Indeed put this bounded set in an arbitrarily long axial period so it has less than half the total volume. Therefore, by the failure of (8),
\[
             S(Bm)-F(Bm)\le S(Bm)-F(\delta)\le 2Be.                 \tag{9}
\]
On the other hand
\[
 \frac{S(Bm)-F(Bm)}B\ge
                   \min\{1.55\,m^{2/3},\,1.32\,m^{1/2},\,1\}.
                                                                    \tag{10}
\]
Take the branch attaining \(S\) and subtract the corresponding upper bound for \(F\). The first coefficient is at least \((36\pi)^{1/3}-3W^{1/3}>1.55\) since \(B^{-1/3}\ge1\); the second is \(2\sqrt\pi-2\sqrt D>1.32\).

For \(0<y\le r\), any two good levels with \(d<y\) consequently span a chosen arc with
\[
                   m\le C y^{3/2},\qquad C=(4/1.55)^{3/2}.         \tag{11}
\]
In fact \(2e<4y\le0.4\) and \((4y/1.32)^2\le(4y/1.55)^{3/2}\) on this range. In the linear order from §2 take such endpoints approaching the two extremes of that level set. It follows that
\[
                         \int_{\{d<y\}}d\,dz\le C y^{3/2}.          \tag{12}
\]
This is trivial for an empty set or a single good level. In addition \(\{d=0\}\) has measure zero: two distinct good zero levels would give \(m=0\) by (9)–(10), a pure arc.

The following layer integral controls the mass without a singularity at zero. For \(0<d<r\), using \(p(d)=2\sqrt{\pi d}\),
\[
    1-d-h_r p(d)=d\int_d^r(y^{-2}-h_r\sqrt\pi\,y^{-3/2})\,dy .
\]
The kernel is positive; for \(d\ge r\) the left side is nonpositive by (6). Thus (7), (12) and Tonelli give
\[
 \begin{aligned}
    |E_i|/B=\int(1-d)\,dz
        &\le 2.4 h_r+C(2\sqrt r-h_r\sqrt\pi\,r)\\
        &< 4.
 \end{aligned}
\]
For example \(h_r<0.804,\ C<4.15,\ 2\sqrt r-h_r\sqrt\pi\,r=1.55\sqrt r<0.491\). All decimal comparisons in this proof follow by squaring or cubing with \(3.14159<\pi<3.14160,\ 1.73205<\sqrt3<1.73206\). The contradiction proves the alternative. Applying it simultaneously to both bulks gives the two pure windows, and hence (1) with the complete equality description.

## 4. Exact area bookkeeping

Use dimensionless volume coordinates \(x=a/L,\ y=b/L,\ z=c/L\) with \(x+y+z=H\). Coordinate area in \((x,y)\) has total \(H^2/2\); the constant induced-area factor on the simplex cancels.

**All three edge strips.** The entire set \(\min(x,y,z)<u\) is deficient. When just one volume is below \(u\) use the wrapped trial of [V, §3]: the axial half-height is below \(u\ell_2\), with both other volumes at least \(uL\). If two volumes, say \(x,y\), are below \(u\), take a disk in the plane of periods \(\ell_2,h\), radius \(\ell_2\sqrt{(x+y)/\pi}<\ell_2/2\), extruded around the \(\ell_1\)-circle and split by a chord in the desired area ratio. Its two arcs and the chord have total cost at most
\[
                     2(\pi+1) B\sqrt{(x+y)/\pi}<3B
\]
because \(2(\pi+1)^2<9\pi D\). The union of the edge strips therefore contributes exactly \(1-(1-3u/H)^2\) to the deficient fraction, counting all overlaps only once.

**Remaining corners.** In the remainder all three coordinates are at least \(u\). Deficiency requires that some coordinate be less than \(v\), by [V], and at least two be less than 4, by Theorem 1. Thus it is covered by the three corner squares with the designated pair in \([u,4]^2\) and its minimum less than \(v\), intersected with the simplex. For the cover, choose the smallest two coordinates. Each square region before intersection has area \((4-u)^2-(4-v)^2\). This proves the upper bound in (3), without supposing the squares disjoint for small \(H\).

For the reverse bound all three corner squares with designated coordinates in \([u,t)^2\) are deficient. We give the unequal-width version of the symmetric trial of [L, §5], scaling again to \(\ell_2=1\). Extrude around the shorter base circle. In the remaining unit circle take consecutive half periods for the two labels; on each half period of midpoint \(y_0\) put a centered axial interval of width
\[
            w_i+2\sqrt{1/4-(y'-y_0)^2}-\sqrt3/2,\qquad
                               |y'-y_0|\le1/4 .
\]
Here \(y'\) is the unit-circle variable. The normalized volume for label \(i\) is \(x_i=w_i/2+\pi/12-\sqrt3/8\), so \(x_i\in[u,t)\) gives \(0<w_i<0.46\); the total width is below one, fitting any \(H\ge1\). At each of the two seams the centered intervals overlap on the shorter length, with the remainder exposed to the exterior. Thus the cost at each seam divided by \(B\) is the **maximum**, not the sum or average, of the two end widths. The full normalized cost is
\[
              2\pi/3+2\max_i w_i
                  =4\max_i x_i+\pi/3+\sqrt3/2<3 .
\]
These three small squares lie outside the already counted edge strips and are disjoint since \(H\ge1>3t\). This proves the lower bound in (3).

**Stabilized corner.** For \(H>12\), a pair in \([u,4]^2\) leaves the third coordinate strictly above 4. The three such squares are disjoint and fully present. On each of them the remaining coordinate is also above \(u\), so none overlaps the strict edge strips. For fixed \(N\) the two prescribed physical masses range in the positive compact square \([Lu,4L]^2\), independent of \(h\). Apply [L, Theorem 1] on this entire square: above its single period threshold the finite minimum for each pair equals \(\mathcal J_\infty(Lx,Ly)\). In particular \(\mathcal C_N\) is measurable, since there the profile equals a single fixed large finite-torus profile, continuous at positive masses by BV compactness and smooth volume adjustment as in [L]. Each square contributes exactly \(|\mathcal C_N|\) of additional deficient coordinate area. No region outside them contributes further by Theorem 1. Dividing by \(H^2/2\) and adding the edge fraction proves (2). The period for this last step need not be uniform over \(N\). We do not compute the full two-finite-volume profile or identify the optimal symmetric threshold in that problem.

## Dependencies and scope

* [P] [The full capillary profile on a rectangular two-torus and the three large-bulk double-bubble phases](https://github.com/blakestone-x/math/blob/6dc97beea126b1db907fea33cafd6a8acf877695/Square-Partitions/full-rectangular-capillary-profile-three-phases-3472/theorem.md), especially the minimum and bridge classification, SHA-256 `ac83fd668f914e9fa0871ceaa4c28eeff9c747057f44764b246a08294d7e9578`. Its finite-torus identification uses a compact positive mass range. The argument here uses its all-volume bridge result, including its computer-assisted bounds.
* [V] [The very-long-three-torus Double Slab conjecture, with sharp order of the exception set](https://github.com/blakestone-x/math/blob/ed285303758c2fc9ae8a1eaa8fbc5219e1424fba/Square-Partitions/very-long-rectangular-double-slab-conjecture-3452/theorem.md), SHA-256 `dc612e732de6312016bebaa92283a0c543e844770a988419ec60f189a1310639`. In particular its scalar inequality is from [Deng–Li–Liu, Theorem 1.2](https://arxiv.org/pdf/2610.08644v3#page=2).
* [L] [Exact long-period stabilization of fixed-volume clusters and the eventual Double Slab scaling law](https://github.com/blakestone-x/math/blob/a64527e210be5aefc8cc8f0a7a156d164e070f55/Square-Partitions/exact-long-period-cluster-stabilization-3435/theorem.md), SHA-256 `c6fcf7e645bd3de43717df76a07366814b3f8e62b1de36699ebf46ac3434595e`. This is the fixed two-finite-volume stabilization used for (2), distinct from the opposite-end bridge in (1).
* Standard BV slicing, strict approximation, projection and trace rules are used on flat products. The December 17, 2026 literature screen for [P] covered the related long-torus Double Slab problem and capillary profiles. No claim of historical priority, formal verification or external peer review.
