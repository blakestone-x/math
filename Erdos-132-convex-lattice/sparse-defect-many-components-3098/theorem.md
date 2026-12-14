# Batch 3098: rarity in a sparse-defect regime with many diameter components

Let \(S\) be a finite set of distinct planar sites. Normalize its two largest realized distances to \(D>1\) and one, write \(m\) for the original minimum, and set \(w=\sqrt{D^2-1/4}-\sqrt3/2\). A realized distance is rare if it occurs on at most \(|S|\) original unordered pairs.

Suppose the original diameter graph is a forest with \(h\ge145\) edge-bearing components, and \(m<w\). Call a diameter-isolate supported if it has an original unit partner, and a pin otherwise. Let \(B\) be the number of supported isolates, \(i\) the number of pins, \(u\) the number of true intermediate leaves suppressed only in the original visibility word, and \(s_\star\) the number of original multiedge stars. Let \(\ell=|E(G)|-\operatorname{vc}(G)\) for the original minimum graph on pins. Put \(U=u+s_\star+2i+\ell\).

**Theorem.** If
\[
                         B\le4h,\qquad U\le\sqrt h,
\]
then there are at least two rare distances. There is no cap on the number of actual distance values, the total number of sites, or the number of selected seams or cuts. The two explicit population hypotheses are essential to the scope stated here; the general conjecture is not settled.

## 1. Small scale and absence of a supported minimum cycle

Take one original diameter from each edge-bearing component. These form an induced matching with no further diameter across two chosen edges. By [3093], \(\psi=\arccos(1/D)\le\theta=\pi/(2h)\). For \(h\ge145\), elementary estimates \(\pi<22/7,\ \cos\theta\ge1-\theta^2/2,\ \sin\theta\le\theta\) give \(D<1.01\), \(\cos\theta>.99\), and \(\tan\theta\le2\theta\). Thus
\[
 m<w<\frac{D^2-1}{\sqrt3}
   =\frac{\tan^2\psi}{\sqrt3}<\frac{6}{h^2},
\]
using \(\pi^2<10,\sqrt3>5/3\). In particular \(D+m<\sqrt2\) and \(Bm+\pi D<24/145+(22/7)(101/100)<4\sqrt2\).

By [2221, §3], supported sites are strictly convexly positioned and every supported minimum edge joins consecutive supported vertices. The supported minimum graph can cycle only by a cycle through all \(B\) supported vertices. Suppose this occurs; then the supported polygon has perimeter \(Bm\). For each supported vertex \(X\), choose any original unit support \(R_X\), possibly an inactive one, and consider the unit vector \(N_X=X-R_X\). This strictly exposes \(X\) among supported sites, since all other original isolates have distance at most one from \(R_X\), possibly zero if one equals the support. Consequently the chosen directions are strictly inside their respective normal cones and rotate in polygon order. For consecutive \(X,Y\), the chord between normals has length at most \(m+D<\sqrt2\). The actual gap of the normals is at most the sum of the cone widths at the adjacent vertices, at most \(4\pi/3\): each interior polygon angle is at least \(\pi/3\), as both incident edges have length \(m\) and distinct sites are never closer than \(m\). Therefore the angular gap is the minor gap and is below \(\pi/2\). The normal polygon has perimeter at least \(4\sqrt2\), by summing the linear lower bound \(2\sin(t/2)\ge(2\sqrt2/\pi)t\) over its gaps, whose sum is \(2\pi\). In any direction its width is at most the width of the supported polygon plus \(D\), by subtracting the support vectors. The integral-of-widths formula therefore bounds its perimeter by \(Bm+\pi D<4\sqrt2\), a contradiction. This is the normal-cycle comparison of [3072], with the new scale and no selected-seam hypothesis. With fewer than three supported vertices a cycle is already impossible.

Thus the original supported minimum graph consists of \(s\) paths, counting isolated supported vertices as one-vertex paths.

## 2. Original pairing and the contradiction

Suppose the original minimum were rich. By the last part of [3095], the original active-to-supported minimum matching has size \(t\ge a-U+s+1\), where \(a\) is the original active count. This uses all pin-touching minimum pairs, including active–pin pairs. Since \(t\le a\), necessarily \(s\le U-1\le\sqrt h-1\). Moreover [3095] supplies \(K\ge h-U+s+1>h-\sqrt h>0\) actual induced matched diameters with assigned original partners on those paths. This already excludes \(B=0\).

Apply the bounds of [3095] with \(H=h\). A diagonal bucket would require a path of size greater than \(\sqrt3\cos\theta/\sin^2\theta-1\), which exceeds \(4h\): use \(\cos\theta>.99\), \(\sin\theta\le\theta<2/h\), and \(h\ge145\). But \(B\le4h\), so all buckets are off-diagonal. Let \(e\) be their occupied pair count. Then \(e\le s(s-1)/2\le h/2\) and \(K-e>h/2-\sqrt h>0\). The coefficient \(C_h=(8\sqrt3/\pi^2)h\cos\theta\) of [3095] is larger than \(h\). Consequently
\[
 (s-1)(B+s)>C_h(K-e)>h(h/2-\sqrt h)>5h\sqrt h ,
\]
where the last inequality is \(h>144\). On the other hand, \(s\le\sqrt h-1\) and \(B\le4h\) give \((s-1)(B+s)<5h\sqrt h\). Thus the original minimum is rare. The diameter is also rare, since its original graph is a forest; the two lengths are distinct because \(m<D\). ∎

No rarity claim is transferred from a subset. This result is an all-order conditional obstruction for actual original component populations, not a claim of priority or external peer review.

[3093]: https://github.com/blakestone-x/math/blob/4ad455d4ea64d3a11ad76f967530179e99500b48/Erdos-132-convex-lattice/general-induced-matching-angular-packing-3093/theorem.md
[3095]: https://github.com/blakestone-x/math/blob/58932377fc304751b6abbf7cce7e333dd1ee6d56/Erdos-132-convex-lattice/induced-matching-minimum-path-bridge-3095/theorem.md
[3072]: https://github.com/blakestone-x/math/blob/68fb7724cfce257525fe46db5bc952e389faee70/Erdos-132-convex-lattice/strict-seam-free-many-components-3072/theorem.md
[2221]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/strict-gap-matched-seam-geometry-2221/mixed.md
