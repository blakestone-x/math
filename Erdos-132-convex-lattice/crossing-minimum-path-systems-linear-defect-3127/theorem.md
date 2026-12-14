# Batch 3127: a crossing bound for supported minimum-path systems

Normalize the two largest distinct distances of a finite planar set to \(D>1\) and \(1\); let \(m\) be its minimum and \(w=\sqrt{D^2-1/4}-\sqrt3/2\). The original diameter graph joins pairs at distance \(D\). Its endpoints are **active**. Isolates with an original unit partner are **supported**, and the others are **pins**. A **mixed minimum pair** here joins an active to a supported isolate at distance \(m\). Assume the original diameter graph is a forest with at least two edge-bearing components, \(D\le1.16\), and \(m<w\). No assumption of absence of a cut (a unit pair of isolates), a selected seam, or pins is imposed.

**Theorem A (crossing bucket bound).** Suppose the supported-isolate minimum graph is the disjoint union of \(s\) paths, allowing singletons, with sizes \(a_i\) and \(B=\sum_i a_i\) supported sites. Choose \(K\) actual diameter edges from different original components, one per component, such that each endpoint has an actual mixed minimum partner. Assign each diameter its unordered pair of partner paths. Drop pairs with both partners on one path, and identify repeated unordered pairs. The resulting simple graph on the \(s\) paths has at most \(s\) edges.

More quantitatively, let \(K_\times>0\) count the chosen diameters with partners on different paths, and \(e\) the remaining number of distinct unordered path pairs. Let \(H\ge\max(2,K)\) be the size of any (possibly different) original induced diameter matching, where induced means no other diameter joins endpoints of different chosen edges. With \(C_H=(8\sqrt3/\pi^2)H\cos(\pi/(2H))\),
\[
    (s-1)(B+s)> C_H(K_\times-e)\ \ge\ C_H(K_\times-s).
\]
In particular, for fixed \(C,\eta>0\), if \(B\le CH\), \(K\ge\eta H\), and \(H\ge\max(3,2(C+1))\), then \(s>\eta H/(2C+1)\). Under these last conditions with \(K\ge1\), the supported minimum graph is automatically a union of paths and no chosen diameter has both partners on one path.

**Theorem B (original defect bound).** Under the initial forest hypotheses, let \(h\) be the number of edge-bearing components, \(u\) the number of original intermediate true leaf mates in the visibility pruning, \(s_\star\) the number of multiedge star components, \(i\) the number of pins, and \(\ell\) the edge count of the original minimum graph on pins minus its minimum vertex cover size. Set \(M=u+s_\star+2i+\ell\). Suppose \(m\) occurs on more than \(n\) original pairs, \(B\le Ch\), and \(h\ge\max(3,2(C+1))\), for some real \(C>0\). Then
\[
           (2C+1)M>h+4C+1 .
\]
In particular \(u+s_\star+5i>h/(2C+1)\). This rules out a minimum-rich sequence in this range with \(u+s_\star+i=o(h)\); it is not a complete rare-distance theorem.

## 1. Why partners from different components interleave

The active sites are strictly convex: the diameter disk about a mate gives a strictly exposing tangent at an active site. Two disjoint actual diameters therefore cross properly, since if they were opposite sides of the strict quadrilateral of their four ends, the two diagonals would have sum strictly greater than \(2D\).

Let \(AB\) be one chosen diameter, with actual mixed partners \(X,Y\). All unit supports of \(X\) are actual diameter mates of \(A\), and all supports of \(Y\) are actual mates of \(B\), by [2221, part 1][2221] or [2797]. Choose any such supports \(R,S\). In the original component, \(R,S\) are in opposite bipartition classes (not necessarily adjacent). Each original diameter of a different component properly crosses every original diameter of this component. Thus its line separates the two bipartition classes: each edge has ends in opposite open halfplanes and the component is connected. It follows that \(RS\) crosses every original diameter of that other component. In using opposite halfplanes, the line of a chord between two active vertices meets the active convex hull in exactly the chord, since its endpoints are extreme. So the crossings here are of actual open segments, not just their extended lines. Now the line of \(RS\) separates the two bipartition classes of that other component in the same way. Therefore the chord of the two chosen support centers for the other represented edge crosses \(RS\). In particular, the four active support centers interleave in their active polygon. They are all distinct: different components have disjoint sites, and within a component the two chosen supports lie in opposite classes.

There is a direct transfer of this cyclic order to \(X,Y\) and the other two partners. For a mixed partner \(X\) with actual support \(R\), put \(v=X-R\), a unit vector. It strictly exposes \(X\) among the supported isolates by the unit disk at \(R\): every isolate is within one of \(R\). In the other direction, \(-v\) strictly exposes \(R\) among the actives. Indeed for any active \(Q\ne R\),
\[
     |X-Q|^2=1+|Q-R|^2-2v\mathbin{\cdot}(Q-R)\le1
     \quad\Longrightarrow\quad
     v\mathbin{\cdot}(Q-R)\ge |Q-R|^2/2>0 .
\]
For any supported site (including one with only other isolates as supports), the same first exposing tangent shows that it is a strict vertex among supported sites. Directions strictly exposing different vertices of a convex polygon occur in its cyclic vertex order: they lie in the interiors of the successive normal cones, which have disjoint interiors and follow one turn. The four chosen partner normals are distinct because their negatives expose different active support centers. Replacing all four directions by their negatives rotates their direction order by a half-turn, preserving the cyclic order. Hence the four actual partner sites interleave. The mixed minima form a matching by [2221], so these sites are indeed distinct. This proof allows any actual support choices at seams and no claim about ordering cut endpoints relative to active support arcs is needed.

## 2. Contract the paths and count their occupied pairs

By [2221, part 3][2221] every supported minimum side is consecutive in the strict supported polygon when it has at least three vertices. Thus genuine minimum paths occupy contiguous cyclic intervals; a singleton is one such block. If there are just two supported sites, the count is immediate. Contract each interval in the cyclic order. Two distinct occupied path pairs without a common path have actual representative diameters in distinct original components. Their partners interleave by §1; the four intervals are different, so their cyclic order after contraction still interleaves. Draw the resulting simple graph on a regular \(s\)-gon. Its edges with disjoint ends properly cross.

For \(s\le2\) the asserted edge bound is immediate. For \(s\ge3\), give the vertices indices modulo \(s\). The line directions of chords \(ij\) are determined modulo \(\pi\) by \(i+j\pmod{s}\), by the complex chord identity for points on a regular polygon. Two different chords with equal sum have no common endpoint and are parallel. They therefore cannot be two edges of this graph. At most one edge occurs for each of the \(s\) residues, proving \(e\le s\).

One edge from each chosen original component already forms an induced matching. Apply the actual mixed-offset geometry of [3095] to each occupied distinct-path pair \(ij\) with multiplicity \(k_{ij}\); its hypothesis is \(H\ge K\). The stated inequality for \(k_{ij}\ge2\) is \(a_i+a_j+2>C_H(k_{ij}-1)\); for multiplicity one the same strict inequality is immediate. The sum of the left sides is at most \((s-1)(B+s)\), since each path has at most \(s-1\) neighbors. The strict sum with \(K_\times>0\) proves the quantitative bound, and \(e\le s\) gives the improvement over the unrestricted bucket count.

## 3. Eliminate full supported cycles and same-path assignments at proportional population

Let \(H\ge\max(3,2(C+1))\) and \(B\le CH\). Put \(\theta=\pi/(2H)\). The ambient induced matching gives \(D\le\sec\theta\) by [3093]. From \(p=D^2-1=w^2+\sqrt3w\), \(m<w\), and \(\sin\theta\le\theta\), \(\cos\theta\ge\sqrt3/2\), one obtains
\[
 \frac Dm>\frac{\sqrt3\cos\theta}{\sin^2\theta}\ge\frac{6H^2}{\pi^2}>\frac{3H^2}{5}> CH+2\ge B+2.
\]
Here the first inequality uses \(m<p/\sqrt3\) and the fact that \(\cos\psi/\sin^2\psi\) decreases for \(0<\psi\le\theta\), with \(\cos\psi=1/D\); the last strict comparison uses \(C\le H/2-1\) and \(H\ge3\). By [2221] a supported minimum cycle, if there is one, must be the full supported polygon. If at least one chosen diameter exists, its two partners on that full cycle would be at distance at most \(\lfloor B/2\rfloor m\), yet at least \(D-2m>Bm\). The same lower bound rules out both partners on one supported minimum path (walk length at most \((B-1)m\)). Hence \(K_\times=K\) and the graph consists of genuine paths. Since \(C_H\ge 12H/\pi^2>H\), if \(K>s\) the quantitative bound yields
\[
      2CHs\ \ge\ s(B+s)\ >\ H(K-s).
\]
If \(K\le s\), the claimed lower bound on \(s\) follows directly from \(K\ge\eta H\) and \(C>0\). Otherwise the displayed inequality rearranges to \((2C+1)s>K\ge\eta H\). This proves Theorem A.

## 4. Original minimum richness forces defect

The original minimum ledger uses four disjoint classes [2221, 2787, 3095]. Sibling minima contribute at most \(u+s_\star\), because active minima must join consecutive true siblings, and the visibility pruning retains at most one true leaf at a nonstar pivot, or two at a star. This is only an accounting device; no site is deleted from counts. Supported-to-supported minima contribute at most \(B\) in all cases, or exactly \(B-s\) if the minimum graph is a union of \(s\) paths. All minima touching a pin, including every active–pin pair, contribute at most \(3i+\ell\) by [2221]. Let \(t\) be the mixed count and \(a\) the number of original actives. With \(\mu(m)\ge n+1=a+B+i+1\), first obtain \(t\ge a-M+1\). If \(M\ge h+1\), the stated defect inequality follows at once since \(h>1\). Otherwise this leaves at most \(M-1<h\) unmatched actives. A component with no fully matched edge necessarily has an unmatched active, so at least one fully matched edge exists. Choose one from each component where possible. Taking \(H=h\) (one original edge per component is induced), §3 excludes the full supported cycle and all same-path assignments.

Now the sharper supported count \(B-s\) gives \(t\ge a+s-M+1\). The mixed matching gives \(t\le a\), hence \(s\le M-1\). We can choose some \(K\ge h+s-M+1\) fully matched edges from distinct original components. As \(M<h+1\), this gives \(K-s\ge h-M+1>0\). By Theorem A,
\[
 2Ch(M-2)\ \ge\ (s-1)(B+s)\ >\ H(K-s)\ \ge\ h(h-M+1).
\]
Divide by \(h\) and rearrange to get \((2C+1)M>h+4C+1\). Finally the minimum graph on the pins is planar: crossing edges of length \(m\) are the quadrilateral diagonals, so the strict diagonal-sum inequality forces one of the opposite sides to be shorter than \(m\); a collinear overlap or a vertex in an edge interior also violates the minimum. Its edge count is at most \(3i\), including small \(i\) trivially, so \(\ell\le3i\) and \(M\le u+s_\star+5i\).

The result concerns a large-component, proportional-supported-population sector. No unstated order or palette bound and no external priority, peer review, or unrestricted Erdős–Pach #132 conclusion is claimed.

[2221]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/strict-gap-matched-seam-geometry-2221/mixed.md
[2787]: https://github.com/blakestone-x/math/blob/2952889e87aef4c835b8914ae5425f59e0cc34af/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
[2797]: https://github.com/blakestone-x/math/blob/7810ba93e64926682c548e518363c7e95f4073e2/Erdos-132-convex-lattice/short-mixed-support-matching-2797/theorem.md
[3093]: https://github.com/blakestone-x/math/blob/4ad455d4ea64d3a11ad76f967530179e99500b48/Erdos-132-convex-lattice/general-induced-matching-angular-packing-3093/theorem.md
[3095]: https://github.com/blakestone-x/math/blob/58932377fc304751b6abbf7cce7e333dd1ee6d56/Erdos-132-convex-lattice/induced-matching-minimum-path-bridge-3095/theorem.md
