# Batch 3099: a defect barrier for sparse support populations

Use the notation of [3098]: the original diameter graph is a forest with \(h\ge8\) edge-bearing components, \(D>1\) and \(1\) are the two largest distances, \(m\) is the minimum, and \(m<w=\sqrt{D^2-1/4}-\sqrt3/2\). Let \(B\) count original supported isolates, \(U=u+s_\star+2i+\ell\) with \(u\) the true intermediate leaves suppressed only in the original word, \(s_\star\) the multiedge stars, \(i\) the pins (unsupported isolates), and \(\ell\) the edge count minus minimum vertex cover of their minimum graph. Set \(\theta=\pi/(2h)\) and \(C_h=(8\sqrt3/\pi^2)h\cos\theta\).

**Theorem.** Assume
\[
 \sec\theta+\frac{\tan^2\theta}{\sqrt3}<\sqrt2,\quad
 B\frac{\tan^2\theta}{\sqrt3}+\pi\sec\theta<4\sqrt2,\quad
 B\le\frac{\sqrt3\cos\theta}{\sin^2\theta}-1.
\]
If the original minimum occurs on more than \(n\) unordered pairs, then
\[
 h<\frac{(U-1)(U-2)}2+\frac{(U-2)(B+U-1)}{C_h}.
\]
In particular, along any family of such failures with \(h\to\infty\) and \(B=o(h^{3/2})\), one necessarily has \(\liminf U/\sqrt h\ge\sqrt2\). This is a necessary threshold, not an assertion of attainable equality or sharpness for planar realizations. A violation of the displayed necessary inequality gives two rare distances, since the diameter graph is a forest.

**Proof.** One actual diameter per original component is an induced matching. Thus [3093] gives \(D\le\sec\theta\), and \(m<w<(D^2-1)/\sqrt3\le\tan^2\theta/\sqrt3\). In particular \(D<1.16\) since \(h\ge8\) (for example \(\cos\theta\ge1-\theta^2/2>0.98\)). By [2221], the supported minimum graph has maximum degree two, with minimum edges joining consecutive vertices of the strictly convex supported polygon whenever there are at least three supported vertices.

A cycle would therefore be the whole supported boundary with perimeter \(Bm\). Use a unit support of each vertex to form its outward unit normal, as in [3098, §1]. The strict exposing inequality holds even for inactive supports; a consecutive normal chord is at most \(D+m<\sqrt2\). The ordinary positive normal gap is at most \(4\pi/3\) by the two vertices' exterior normal cone widths, because each interior angle is at least \(\pi/3\). It is therefore the minor gap, less than \(\pi/2\). The resulting normal polygon has perimeter at least \(4\sqrt2\) by the linear chord bound on that range, but at most \(Bm+\pi D<4\sqrt2\) by projection widths. This uses no selected-seam assumption. Thus the supported minimum graph is a union of \(s\) paths, including singletons.

In the rich-minimum case [3095] gives \(t\ge a-U+s+1\) actual active-to-supported minimum pairs, where \(a\) is the original active count, and all active–pin pairs are included separately among the pin-touching minima. Since \(t\le a\), \(s\le U-1\). If \(U\ge h\), the claimed inequality already follows from \((h-1)(h-2)/2>h\) for \(h\ge8\). Assume then \(U<h\). The same source supplies \(K\ge h-U+s+1>0\) actual induced matched diameters with partners on the paths. In particular \(B>0\). The third scale hypothesis excludes every diagonal bucket by the strict diagonal bound of [3095], so \(s\ge2\). With \(e\le s(s-1)/2\) occupied off-diagonal path pairs, the bridge gives
\[
 (s-1)(B+s)>C_h(K-e).
\]
It follows that \(h<U-s-1+s(s-1)/2+(s-1)(B+s)/C_h\). For an increase of integer \(s\) by one the right side increases by \(s-1+(B+2s)/C_h>0\). Substitute \(s=U-1\) into the bound.

Finally, on any subsequence where \(U/\sqrt h\) is bounded, the second term in the bound is \(o(h)\) because \(C_h\) is bounded below by a positive constant times \(h\), and \(B=o(h^{3/2})\). The first term is \(U^2/2+o(h)\). A subsequence bounded away below \(\sqrt2\) is therefore impossible. The three scale hypotheses are automatically met eventually for \(B=o(h^{3/2})\), by \(\theta=O(1/h)\). No claim is made for the unrestricted conjecture.

[3093]: https://github.com/blakestone-x/math/blob/4ad455d4ea64d3a11ad76f967530179e99500b48/Erdos-132-convex-lattice/general-induced-matching-angular-packing-3093/theorem.md
[3095]: https://github.com/blakestone-x/math/blob/58932377fc304751b6abbf7cce7e333dd1ee6d56/Erdos-132-convex-lattice/induced-matching-minimum-path-bridge-3095/theorem.md
[2221]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/strict-gap-matched-seam-geometry-2221/mixed.md
[3098]: https://github.com/blakestone-x/math/blob/ded1c82125605eb3a54a8d094279fcb6fc2c16e7/Erdos-132-convex-lattice/sparse-defect-many-components-3098/theorem.md
