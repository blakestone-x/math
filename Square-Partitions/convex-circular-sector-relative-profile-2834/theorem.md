# The exact relative isoperimetric profile of every convex circular sector (2834)

For \(0<\beta\le\pi\) let
\[
 S_\beta=\{(s\cos\theta,s\sin\theta):0<s<1,\ 0<\theta<\beta\},
 \qquad T=|S_\beta|=\beta/2 .
\]
Count only perimeter in the open sector, not length on its two radial walls or its unit-circle boundary. Given \(0\le V\le T\), let \(m=\min(V,T-V)\). Define for \(r>0\)
\[
 A(r)=\frac{\arctan r+r^2\arctan(1/r)-r}{2},\qquad
 \ell(r)=r\arctan(1/r).
\]
The function \(A\) increases from \(0\) to \(\pi/4\). Write \(G(A(r))=\ell(r)\), extend \(G(0)=0\), and set \(G(\pi/4)=1\).

**Theorem.** The exact minimum of \(P(E;S_\beta)\) over measurable \(E\subset S_\beta\) of measure \(V\) is
\[
               \boxed{\min\big\{\sqrt{2\beta m},\, G(m)\big\}.        \tag{1}
\]
For \(0<m\le T/2\) the equality cases, up to null sets and complement when needed to obtain volume \(V\), are exactly the following representatives of the smaller phase:
* a concentric sector of radius \(\sqrt{2m/\beta}\) at the apex, if its branch in (1) attains the minimum;
* a half orthogonal lens at either outer corner, if the \(G\) branch attains the minimum. Against the wall at angle zero this is the part of \(S_\beta\) in the disk of radius \(r\) centered at \((\sqrt{1+r^2},0)\), where \(A(r)=m\); at the other wall use reflection. At the exceptional endpoint \(\beta=\pi,\ m=\pi/4\), the prescription is its \(r=\infty\) limit, a straight cut perpendicular to the diameter through the origin.

At a positive branch tie either construction is optimal; there are no mixed, disconnected-interface equality cases. At zero volume (or zero complement volume) the statement is trivial up to null sets. A radius-\(R\) sector follows by area scaling \(R^2\) and perimeter scaling \(R\). In particular, in the unit quarter disk \(\beta=\pi/2\) the half orthogonal lens is optimal for **every** positive smaller volume. Its half-area perimeter is strictly between \(0.875080\) and \(0.875081\).

## 1. The two model functions and sector fit

Put \(u=\arctan r\), \(v=\arctan(1/r)=\pi/2-u\), and \(c=\sqrt{1+r^2}\). The circles of the unit disk and of \(B((c,0),r)\) meet orthogonally. Their upper intersection is \((1/c,r/c)\). The two sector areas with openings \(u,v\), less the triangle of area \(r/2\) between the two centers and the upper intersection, give the upper-half lens area \(A(r)\). Its relative interface length is \(rv=\ell(r)\). Its points of polar angle \(\theta\) satisfy \(|\theta|<u\): at radius \(s>0\), membership in the second disk means \(s^2+1<2cs\cos\theta\), and \((s^2+1)/(2s)\ge1\). Thus this upper-half lens fits against a radial wall of \(S_\beta\) whenever \(u\le\beta\).

The exact derivatives are
\[
 \ell'(r)=v-\frac{r}{1+r^2}>0,\qquad A'(r)=r\ell'(r).
\]
The strict inequality follows from \(\arctan x>x/(1+x^2)\) for \(x>0\), by differentiation from zero. The limits at zero and infinity in the statement follow from the elementary arctangent expansion at zero (use \(v=\arctan(1/r)\) at infinity). Consequently \(G\) is increasing and strictly concave, with \(G'(A(r))=1/r\). In addition
\[
 \frac{d}{dr}\bigl[\pi A(r)-\ell(r)^2\bigr]
          =r(\pi-2v)\ell'(r)>0,\qquad
 2A(r)-r\ell(r)=u-r<0 .
\]
The first identity, with zero limiting value at \(r=0\), gives \(G(m)^2<\pi m\) for \(m>0\) on its domain, including \(m=\pi/4\) by its strictly positive margin at any finite radius. The second shows that
\[
                         R(m)=\frac{G(m)^2}{2m}
\]
is strictly decreasing, from \(\pi/2\) to \(2/\pi\). Indeed logarithmically differentiating the squared-length-to-area ratio at finite \(r\) gives sign \(2A-r\ell\). The function \(F_\beta(m)=\min(\sqrt{2\beta m},G(m))\) is strictly increasing and strictly concave on \([0,T/2]\), with \(F_\beta(0)=0\): choose the branch attaining the minimum at a strict convex combination and apply that branch's strict concavity to the endpoints. The same argument with the larger argument proves strict monotonicity.

An apex cut is always feasible. The \(G\) branch cannot win for \(\beta\le\pi/6\), since \(R(m)\ge 2/\pi>\pi/6\). For \(\pi/6\le\beta<\pi/2\) we in fact have
\[
                         A(\tan\beta)>\beta/4 .                          \tag{2}
\]
At \(\beta=\pi/6\) the left side minus the right side equals \(7\pi/72-1/(2\sqrt3)>0\). Its derivative is \(H(\tan\beta)-1/4\), where
\[
 H(r)=r(1+r^2)\arctan(1/r)-r^2,\qquad
 H'(r)=(1+3r^2)\arctan(1/r)-3r>0 .
\]
Here \(\arctan x>3x/(3+x^2)\) on \(x>0\), since the derivative of their difference is \(4x^4/[(1+x^2)(3+x^2)^2]>0\). Also \(H(1/\sqrt3)=4\pi/(9\sqrt3)-1/3>1/4\). This proves (2), so for every \(m\le\beta/4\) in that range the lens has \(\arctan r<\beta\). For \(\beta\ge\pi/2\) every finite-radius lens fits, and the infinite-radius limit is needed only for the half disk at half volume. Thus whichever branch gives (1) is genuinely realizable.

There is a unique angle \(\beta_*\in(\pi/6,\pi/2)\) with \(R(\beta_*/4)=\beta_*\), by strict decrease of \(R(\beta/4)-\beta\) and its opposite signs at the two endpoints. For smaller \(\beta\) the apex branch always wins. At \(\beta=\beta_*\) the half-volume case ties. For \(\beta_*<\beta<\pi/2\) the branches cross once in \((0,\beta/4)\), with the apex first. For \(\beta\ge\pi/2\) the lens wins at every positive \(m\). The exact checks give \(1.09326<\beta_*<1.09328\) radians.

## 2. Existence, smooth contacts, and finitely many curves

Existence for \(0<V<T\) follows by local BV compactness and lower semicontinuity, followed by passage from local \(L^1\) convergence to global \(L^1\) using the bounded domain and the vanishing area of a shrinking boundary collar. A finite-perimeter comparison is an apex cut (or its complement). A minimizer has positive relative perimeter because \(S_\beta\) is connected and each phase has positive measure.

Here are the precise local regularity hypotheses used in the proof. Select two disjoint interior balls on which the perimeter measure of the minimizing set is positive. This is possible because the measure is nonzero and has no atoms. In each ball there is a compactly supported smooth vector field \(X\) with \(\int_E\operatorname{div}X\ne0\), by the definition of nonzero distributional perimeter there. Its small flow in that ball corrects volume exactly, with perimeter cost at most a constant times the absolute correction. Indeed the first derivative of volume is nonzero, so the scalar inverse function theorem bounds the flow time by the corrected volume, and the perimeter distortion of a smooth flow is \(1+O(|t|)\). A sufficiently small perturbing ball leaves at least one of these two disjoint correction supports untouched. The minimizer is therefore locally a \((\Lambda,r_0)\) perimeter almost-minimizer, with the same argument in balls meeting the walls when only the perimeter inside \(S_\beta\) is counted. The background correction is outside the perturbed ball; perimeter contributions along its patch boundary are unchanged.

The standard interior regularity for perimeter almost-minimizers ([Maggi][maggi], Theorems 26.5 and 28.1) gives a smooth embedded interface in dimension two after imposing the first-variation curvature equation. At a smooth boundary point, flatten its boundary patch by a smooth chart and apply [De Philippis–Maggi, Theorem 1.10 and Remark 1.11][dpm] to the pullback regular elliptic integrand with zero adhesion. The volume-type error is still bounded by a constant times the volume perturbation in the chart. In dimension two the exceptional set of zero \(\mathcal H^0\) measure is empty. This yields an embedded curve up to every contact with a smooth wall, transverse and perpendicular in the original Euclidean coordinates, since Young's law at zero adhesion is orthogonality. No smooth-wall theorem is used at a corner.

Interior first variation with a volume multiplier gives the same signed scalar curvature along the boundary of \(E\), oriented using its outer normal, on all components: the ratio of perimeter to volume variation on any interior normal test is obtained by correcting it with a fixed nonzero-volume variation. Equivalently the two linear first-variation functionals on smooth compactly supported fields are proportional, since one vanishes on the kernel of the other by exact local volume correction. Thus all components are portions of circles of one fixed positive radius, or all are straight when the multiplier vanishes. Such an embedded component continues along its support until it hits the domain boundary, unless it is a full interior circle. It has no interior endpoint or intersection by interior regularity. If a proper support interval has a missing endpoint, the endpoint exists by its finite arclength and is on \(\partial S_\beta\), since any limiting interior point is in the regular representative. A proper arc cannot return to one smooth wall point: there the free-boundary regularity gives only one transverse arm. Only the essential interface inside \(S_\beta\) carries relative perimeter.

For finiteness it suffices to rule out a sequence of distinct full components of lengths tending to zero. Interior circles have fixed circumference. A component with two different corner endpoints has length at least the distance between those corners; one that returns to the same corner on a circle has its full circumference, and an embedded nonconstant line cannot return to its starting point. So a hypothetical short sequence has a smooth endpoint in every member, and after taking a subsequence its endpoint types are fixed.
* If both endpoints lie on the same supporting line or the same unit circle (permitting one corner of that boundary piece), orthogonality at one smooth endpoint forces it also at the other intersection of those supports. For an interface circle against a line, the two intersections are antipodal on the interface circle. Against the unit circle their angular separation on the interface support is fixed by its radius and the fixed center distance \(\sqrt{1+r^2}\). Either case has length bounded away from zero. These conclusions do not use a boundary regularity assertion at a corner. A straight interface perpendicular to a line cannot have two distinct endpoints on it, and a straight interface normal to the unit circle connects antipodes if it has both endpoints there.
* If one endpoint is a corner outside the closed boundary piece of the other endpoint, there is positive distance. If both endpoints are smooth on different boundary pieces and their distance tends to zero, they tend to a shared corner of these pieces. The two limiting wall tangent lines at that corner are distinct (\(\beta>0\), and we treat the diameter as a single piece when \(\beta=\pi\)). Perpendicularity implies distinct limiting interface tangent lines. This contradicts the fixed-curvature estimate that the angle change along a length tending to zero tends to zero. Two boundary pieces without a common endpoint have positive separation.

These alternatives cover each pair of the finitely many boundary pieces and corners. With finite total perimeter there are therefore only finitely many components.

## 3. No endpoints at corners

Consider a corner \(p\) with opening \(\gamma<\pi\), namely either right-angled outer corner, or the apex when \(0<\beta<\pi\). The sector is convex and lies in the supporting wedge of angle \(\gamma\) at \(p\). If any interface ends there, choose a small ball of radius \(\epsilon\) about \(p\) meeting only its incident components. Each incident arclength arm meets the sphere once for sufficiently small radii, since it has a circular or straight limiting tangent and its distance from \(p\) initially increases. The lengths of the arms inside the ball are each at least \(\epsilon\). Relative to the sector, the available spherical arc has length at most \(\gamma\epsilon\); for a small enough ball it is one arc between the two incident wall pieces. At the apex this follows from the defining wedge, and at an outer corner it follows from the intersection of the inward half-plane of its radial wall with the unit disk near that corner.

If there are at least two arms, fill the ball portion by the phase which matches at least half of the trace length along its spherical arc. The newly charged perimeter is at most \(\gamma\epsilon/2<2\epsilon\), removing at least \(2\epsilon\). If there is one arm with sphere point \(z\), choose the nearer tangent-wall ray at \(p\) by angle, whose angle with \(z-p\) is at most \(\gamma/2<\pi/2\). Take an actual point on that wall a chord distance \(\eta\epsilon\) from \(p\), where \(0<\eta<\min(1,2\cos(\gamma/2))\) is fixed. By smoothness of the wall up to its corner, the squared length of its segment to \(z\), divided by \(\epsilon^2\), is at most \(1+\eta^2-2\eta\cos(\gamma/2)+o(1)<1\). The open segment lies inside the sector by convexity (one endpoint is interior) and inside the ball. It is a proper crosscut from a wall to the spherical arc; use it to match the two old trace intervals at \(z\). In both cases only these two phases are involved, volume changes by \(O(\epsilon^2)\), and the volume compensation from §2 costs \(O(\epsilon^2)\). The strict first-order length saving contradicts optimality. This also covers a limiting arm tangent to one incident wall. There is no apex corner at \(\beta=\pi\); the origin on the diameter then has standard smooth-wall regularity.

## 4. The complete single-interface list

Fix one component of the interface of a minimizer and let \(z>0\) be the smaller area of the two pieces that it *alone* cuts out of \(S_\beta\). A proper arc separates the sector by the Jordan curve theorem; a closed interior circle does as well. At this stage every endpoint is on a smooth piece. We compare the component's length to \(F_\beta(z)\) without assuming anything about the other components.

* **Two distinct radial walls** for \(\beta<\pi\): the two perpendicularity conditions put the circle center at the apex. The only interior arc cuts out a concentric sector of area \(a=\beta r^2/2\); its length is \(\sqrt{2\beta a}\ge F_\beta(z)\), with equality only when \(a=z\) and the apex branch is active.
* **The same straight wall** (the full diameter is one wall when \(\beta=\pi\)): orthogonality gives a semicircle, with area \(a=\pi r^2/2\) on its half-disk side and length \(\sqrt{2\pi a}\). That half disk is inside the sector because the sector is convex and contains its bounding semicircle and diameter. Its length strictly exceeds \(F_\beta(z)\): for \(\beta<\pi\) use the apex bound, and for \(\beta=\pi\) use \(G(z)<\sqrt{\pi z}\).
* **An interior circle** has disk-side area \(a=\pi r^2\) and length \(\sqrt{4\pi a}>F_\beta(z)\), by the apex bound. Convexity ensures its enclosed disk lies in the sector.
* **One radial wall and one outer-circle endpoint**: the supporting circle is orthogonal to the unit circle with center on the radial wall's supporting line, at distance \(c=\sqrt{1+r^2}\) from the origin. The center must lie on the wall's positive ray: up to rotating/reflection to put this wall at angle zero, the negative-ray choice has no interior intersection with the positive wall segment \((0,1)\). In the half-disk case choose the corresponding end of the diameter by reflection. The orthogonal support's inside-disk arc from its axis landing to the outer circle is the half-lens boundary just described. The outer endpoint lies on the smooth circle portion of the sector, so the lens fits. Its cap-side area is \(a=A(r)\) and its length \(G(a)\ge F_\beta(z)\), with equality only when \(a=z\) and the lens branch is active.
* **Two outer-circle endpoints**: the complete shorter inside-disk cutting arc of the supporting orthogonal circle is the full lens boundary, with length \(2G(A(r))\). The full lens lies in the sector; its angular footprint is in the interval between its endpoints on the circle, of width \(2\arctan r<\pi\), as in the polar computation in §1. The sector interval of width at most \(\pi\) that contains both endpoints contains this shorter interval. Its lens-side area is \(a=2A(r)\). Strict concavity gives \(2G(a/2)\ge 2G(z/2)>G(z)\ge F_\beta(z)\); this only uses \(G\) within its domain even if \(a>\pi/4\).

For a straight component with no corner contacts, being perpendicular to the circle forces passage through the origin. It cannot have two smooth circle endpoints (antipodes are not both in the open outer sector arc), two distinct endpoints on the same line, or be perpendicular to two distinct radial supports. A line having one radial and one circle endpoint would meet the radial supporting line at the origin. This is inadmissible except when \(\beta=\pi\), where the origin is on the smooth diameter. In that case the line cuts off area \(\pi/4\) and has length \(1=G(\pi/4)\), exactly the limiting branch. This completes the classification, including all zero-curvature endpoints.

## 5. Why disconnected or nested cuts cannot improve the profile

Let the finitely many components just classified be \(\Gamma_1,\ldots,\Gamma_k\). For each choose a smaller side \(D_j\subset S_\beta\) of its cut, of area \(z_j>0\); the \(D_j\) may overlap or nest. Off the interface union the parity
\[
                   \mathbf 1_E+\sum_{j=1}^k\mathbf 1_{D_j}
                   \pmod 2
\]
is constant almost everywhere. Indeed both terms that involve a particular component toggle across that component, while no other term changes in a small transverse neighborhood. Any interior points in the regular complement can be joined by a generic polygonal path in the connected open sector, crossing only individual smooth edges transversely and finitely many times. This explains the parity without disjointness of the chosen sides. Outside the union of the \(D_j\) either \(E\) or its complement is absent almost everywhere, so \(m\le\sum_j z_j\) (also trivially if the union is all of the sector).

Choose \(0\le t_j\le z_j\) summing to \(m\). The component list and concavity yield
\[
 P(E;S_\beta)\ge\sum_j F_\beta(z_j)
       \ge \sum_j F_\beta(t_j)\ge F_\beta(m).
\]
The last inequality follows by subadditivity of an increasing concave function vanishing at zero when the arguments have sum in its domain. If some \(t_j<z_j\), strict increase makes the middle inequality strict. Otherwise if \(k>1\), at least two of the \(t_j=z_j\) are positive, and strict concavity makes the last inequality strict. Thus equality requires one component, and the single-interface list then permits exactly the constructions stated. Since §1 gave those competitors at the required area, the equality and the infimum are both established for unrestricted finite-perimeter sets.

## Context and exact checks

The familiar orthogonal-lens profile in the **full** disk, with the two formulas here doubled, is recorded by [Andrews and Bryan, §2][disk]; see also the earlier ball theorem of [Bokowski and Sperner, §2][ball]. Reflecting across the diameter already gives the half-disk case from that disk result. [Lions and Pacella][cone] give the apex sector in the **unbounded** convex cone. The convex polygon corner exclusion of [DeVito, DeYeso, Nance and Niedzialomski, Theorem 1.1][poly] and the three-dimensional vertex-skipping theorem of [Leonardi and Vianello][skip] are related precedents to §3. The area/perimeter formulas themselves and the use of a smooth-wall orthogonality law are not new. The proof above handles the two radial walls simultaneously; it derives the transition, all-component comparison, and equality cases directly. Primary literature was searched under relative isoperimetry, circular sectors, corner domains and free boundaries; no claim of bibliographic priority is made. In particular we do not use a boundary-connectivity theorem for smooth convex bodies as if it included the corners of a sector.

The included exact rational checks verify the stated comparison at angle \(\pi/6\), the displayed quarter-disk half-area interval and the transition bracket. They use Machin's identity and alternating arctangent intervals at rational model parameters; the variational proof covers the full continuous ranges. Run `sha256sum -c SHA256SUMS` and `python3 -IB verify.py | diff -u replay.txt -`.

[maggi]: https://www.cambridge.org/core/books/abs/sets-of-finite-perimeter-and-geometric-variational-problems/analysis-of-singularities/089A1923D7A5904C05B4A448480FD9C0
[dpm]: https://cvgmt.sns.it/media/doc/paper/2353/epsilon-dpm2-finalARMA.pdf
[disk]: https://arxiv.org/abs/1104.0759v1
[ball]: https://doi.org/10.1515/crll.1979.311-312.80
[cone]: https://doi.org/10.1090/S0002-9939-1990-1000160-1
[poly]: https://arxiv.org/abs/2605.23149v1
[skip]: https://doi.org/10.1090/TRAN/9341
