# Stable pressure intervals and analytic continuation of shortest planar fences

December 17, 2026. These are two structural results for the relative isoperimetric problem, not a solution of the global disk comparison. Write \(I_K(A)\) for the shortest interior perimeter at area \(A\) in the convex body \(K\). A proper cap is bounded by one free arc and one connected wall subarc, with distinct transverse endpoints. Pressure is signed curvature, positive when the occupied side of the free arc is the inside of its circle.

**Theorem 1 (local obstruction).** There is a bounded smooth strictly convex planar body and a nontrivial open one-parameter family of orthogonal circular caps in it, all having one common fence length \(L>0\) and one common area \(0<A<|K|/2\), with different positive pressures. Each constrained fixed-body perimeter index form is nonnegative on all mean-zero \(H^1\) normal speeds; its kernel is exactly the family motion. No claim of global or nonlinear local minimality is made.

**Theorem 2 (analytic alternative).** If the regular boundary of a bounded planar convex body is real analytic and \(0<A<|K|/2\), either there are finitely many shortest one-arc caps or each wall point is the start of a unique shortest forward cap and the end of a unique shortest forward cap. In the second case, pressure as a function of the oriented endpoint is real analytic. Here forward means following the positively oriented wall around the occupied cap from its first endpoint to its second. In particular a real-analytic nonround counterexample maximizer in the scope of [3591] has a nondegenerate closed interval of shortest-cap pressures; the theorem does not eliminate this case.

## 1. The local construction and its full index form

Fix \(L>0\) and \(k_0>0\) with \(k_0 L<\pi\). Choose \(k(s)=k_0+\epsilon s\) on a short interval with \(\epsilon\ne0\) small. Use
\[
 a=kL/2,\quad \theta=\pi-2a,\quad f=k\cot a,\quad
 \psi=\frac{a-\sin a\cos a}{k\sin^2 a},\quad
 b=\frac{2(1-a\cot a)}{k^2}.
\]
Here \(a\) is an angle, not the cap area. The two numbers \(\psi,b\) are positive, and \(fb+2\psi=L\). Let \(J\) be counterclockwise rotation by \(\pi/2\). Integrate \(p'=T,\ T'=(f+\psi k')JT\) with unit \(T\), and set \(U=\operatorname{Rot}(\theta)T\), \(q=p+(T+U)/k\). Differentiation gives \(q'=vU,\ v=1-bk'\), by using \(\theta'=-Lk'\): the \(U,JU\) components of \(q'\) are
\[
 \cos\theta+\frac{(f+\psi k')\sin\theta}{k}-\frac{k'(1+\cos\theta)}{k^2},
 \qquad
 -\sin\theta+\frac{(1+\cos\theta)(f+\psi k')-Lk'}{k}+\frac{k'\sin\theta}{k^2}.
\]
Substitution reduces these to \(v,0\). Thus \(q\) has curvature \((f+\psi k'-Lk')/v=f-\psi k'/v\). For the chosen small derivative both walls have positive curvature and \(v>0\). The circle centered at \(p+T/k=q-U/k\) has a clockwise minor arc from \(p\) to \(q\) of turn \(2a\), length \(L\), and endpoint tangents \(JT,-JU\).

At \(\epsilon=0\) the two wall patches belong to the same circle of radius \(1/f\), because \(p+JT/f=q+JU/f\). The cap circle of radius \(1/k\) is centered at distance \(\sqrt{1/k^2+1/f^2}>1/k\) from the wall-circle center. Its disk lies strictly to one side of a line through the wall-circle center, so the lens occupies strictly less than half the wall disk. Its free arc except its endpoints is in the interior. Shrink to a compact subinterval and cover the two endpoint traces with disjoint open angular charts. For sufficiently small \(\epsilon\) the patches are smooth normal graphs over those charts; multiply their graph functions by cutoffs equal to one near the retained endpoint traces and zero near the chart boundaries. Small \(C^2\) size preserves a regular embedded positively curved closed wall. Uniform interior clearance away from the two endpoints and uniform transverse entry at them preserve the proper arc; the cap remains smaller than half by continuity. Restrict the parameter to the interior of the retained interval. As the cap moves along this fixed body, the wall contributes zero normal area flux and the length first variation is, up to the convention of normal sign, \(k\) times the cap area derivative: the orthogonal contacts make the two length endpoint terms zero. Since the length is constant and \(k>0\), the cap area is constant.

For a mean-zero normal speed \(u\) on \([0,L]\) with traces \(x,y\), the index form [SZ, §2] is
\[
 Q(u)=\int_0^L(u'^2-k^2u^2)\,d\ell-(f+\psi k')x^2-(f-\psi k'/v)y^2 .
\]
For fixed traces the interior energy has a unique minimizer: on centered coordinates \(t\in[-L/2,L/2]\), the trace pairs \((1,-1)\) and \((1,1)\) are realized by
\[
 -\sin(kt)/\sin a,\qquad
 (\cos(kt)-\sin(a)/a)/(\cos a-\sin(a)/a).
\]
Both have zero mean and satisfy \(u''+k^2u=\mathrm{constant}\); the positive Dirichlet remainder follows from \(kL<\pi\). Integration by parts gives energies \(2f,2g\), respectively, where \(g=k\sin a/(\sin a/a-\cos a)\); the cross term vanishes by parity. Direct simplification gives \(g-f=2\psi/b\). For general traces the interior minimum is \(f(x^2+y^2)+(\psi/b)(x+y)^2\), so the minimum of \(Q\) with these traces is
\[
 \frac{\psi}{b}\left(\sqrt v\,x+\frac{y}{\sqrt v}\right)^2.
\]
The kernel is therefore at most one dimensional. Family velocity, choosing \(J\) of the clockwise tangent as normal, gives traces \((-1,v)\) and has mean zero. It lies in the Hessian kernel because the family consists of constrained stationary points at the same area: differentiating their constrained first variation along the family yields \(Q(u,w)=0\) for each volume-tangent \(w\). The Lagrange multiplier derivative contributes zero against such \(w\). Its first trace is nonzero, completing the proof.

## 2. The analytic alternative

Use the proper compact minimizing one-arc cap class from [3528, §1]: at the given sub-half volume the pressure is nonnegative, the occupied cap is the disk/half-plane intersection, and both endpoints are distinct and orthogonal. Let \(p(s)\) be an analytic local arclength chart at a forward contact and \(T(s)\) its positive tangent. The defining signed level is
\[
 F_{s,k}(x)=T(s)\cdot(x-p(s))-\tfrac12 k|x-p(s)|^2 .
\]
Near the realized values, continue only the selected free arc, not the unused part of its circle. It can be parameterized analytically by free arclength via \(\sin(kt)/k,(1-\cos(kt))/k\), continued at \(k=0\). The other endpoint follows by a transverse analytic implicit equation. The arc interior stays inside by compact clearance away from its endpoints and transversality near them; closing it by the oriented wall subarc gives an admissible trial, including at signed \(k\) close to zero. Green's formula makes its area analytic in \(s,k\), and so is the arc length. At fixed \(s\), since \(|\nabla F_{s,k}|=1\) on its zero level, the area derivative in \(k\) is
\[
 -\tfrac12\int_{\rm free}|x-p(s)|^2\,d\ell<0.
\]
This uses only the normal speed of the selected free arc (the wall is fixed and moving endpoints add no separate area flux). Thus there is a local analytic exact-area branch.

Among actual minimizing caps each oriented endpoint permits at most one pressure. For fixed \(p\), the full superlevel intersections for its chosen sign are nested as \(k\) increases, and shrink strictly at a realized proper cap: for a larger \(k\), a neighboring interior sliver on the occupied side of the original arc is lost. The opposite orientation has the same argument with tangent negated. The forward contact set is closed by compactness; compactness and uniqueness also force the pressure of nearby minimizing caps to converge to the one at the base contact, and their free arcs to converge to the selected branch. If a contact is an accumulation point, the analytic exact-area length takes the global minimal value along an accumulating sequence, hence is identically that minimum in a neighborhood. Every point of that neighborhood is a forward contact. Infinitely many shortest caps give infinitely many distinct forward contacts, hence at least one accumulation point. The interior of the forward contact set is then nonempty and also closed: every point in its closure is a contact accumulation point and has such a neighborhood. Connectedness yields full forward coverage. The continuous partner map is injective by reverse uniqueness; a continuous embedding of the circle into itself is onto, since an embedded circle cannot lie in an open interval. This yields full reverse coverage and the analytic pressure for both directions by the same local continuation. Analyticity is used for lengths at an accumulating set, not for any assumption about a full circle's intersections with unused parts of the wall.

The nonround analytic counterexample consequence follows from [3591]: its shortest pressures have positive measure. Hence there are infinitely many caps, and a continuous nonconstant pressure on the entire connected compact wall has a nondegenerate closed interval as its image. The smooth local construction in §1 is not analytic and does not show that any such interval can occur for globally shortest fences.

### References and verification

- [3528]: [Proper caps and compact minimizing class](https://github.com/blakestone-x/math/blob/9724e4c4d643233002656814c51cf0bc29b262d3/Square-Partitions/convex-relative-extremizer-regularity-3528/theorem.md).
- [3591]: [Positive-measure shortest-fence pressure spectra](https://github.com/blakestone-x/math/blob/9724e4c4d643233002656814c51cf0bc29b262d3/Square-Partitions/positive-measure-fence-pressure-spectrum-3591/theorem.md).
- [SZ]: Peter Sternberg and Kevin Zumbrun, *On the connectivity of boundaries of sets minimizing perimeter subject to a volume constraint*, [connectedness and free-boundary variation](https://doi.org/10.4310/CAG.1999.v7.n1.a7), §2. For the broader problem compare [Berry et al.](https://scholar.rose-hulman.edu/rhumj/vol18/iss2/2/). Whole-wall equal-angle chord and magnetic-billiard conditions are related analogues, not identified with the present variable-pressure fixed-length construction; see [Gutkin](https://arxiv.org/abs/1012.2448) and [Bialy–Mironov–Shalom](https://arxiv.org/abs/2001.02119). No literature priority claim is made.
- Reproduce the index calculation by the two zero-mean trace profiles and the single Dirichlet bound. No numerical checking enters either proof.
