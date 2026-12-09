# Symmetric maximum-deficit C5 cannot have an axial fixed leaf

Let a planar set of diameter one have at least 17 points and at most eight distances. Suppose its diameter graph is subcubic with vertex-cover number at least four and has a symmetric nonregular five-cycle trunk in the maximum fixed-deficit half \(T_*<T<1/2\). Then its fixed site cannot support an axial diameter leaf. This covers the whole open upper half, with no excision near either boundary and no assumption about which minimum sites have leaves.

## 1. Eight points forced by the trunk and cover

Use the [symmetric coordinates](../c5-nonregular-shape-and-finite-support.md)
\[
 X_0=(0,0),\ X_1=(C,T),\ X_2=(h,-1/2),\ X_3=(h,1/2),\ X_4=(C,-T),
 \quad C=\sqrt{1-T^2},\ k=1/2+T,\ w=\sqrt{1-k^2},\ h=C-w.
\]
Here \(T_*=(\sqrt5-1)/4\), \(X_0\) is the fixed site, \(X_1,X_4\) are the middle-deficit sites, and \(X_2,X_3\) minimum. The old squares in increasing order are \(B=1-2T,\ D_c=h^2+1/4,\ D_0=4T^2,\ 1\). The axial fixed leaf is \(A=(1,0)\), measuring an extra \(S=2(1-C)\) at \(X_1,X_4\) and \(H=(1-h)^2+1/4\) at \(X_2,X_3\) (either may coincide with some old values).

There must be a middle-site leaf \(G\), since otherwise \(X_0,X_2,X_3\) cover the diameter graph. Reflect to put \(G\) on \(X_1\). There is an additional leaf \(Q\) attached to either \(X_4\) or \(X_2\): if both sites lacked leaves, \(X_0,X_1,X_3\) would be a cover. The covers work because every diameter edge exterior to the unique odd cycle is a leaf at a trunk vertex. Subcubicity ensures there is at most one leaf per site. We now have eight distinct reference points.

The checker uses the following always-distinct pairs of levels without requiring disjoint interval enclosures: all six pairs among the four old labels; \(S<D_0<1\); and \(H>B,\ H<1,\ H>S\). The inequality \(S<D_0\) follows from \(D_0=4(1-C)(1+C)\). For \(H>B\), move \(A\) through \((\cos\phi,\sin\phi)\) from \(\phi=0\) to \(\arcsin T\); its square to \(X_3\) decreases strictly to \(B\) since \(2h\sin\phi-\cos\phi\le2hT-C<0\). Also \(h>1/4\) since \(h\) increases and already exceeds \(1/4\) at \(T=.3<T_*\); this gives \(H<1\). Finally \(H-S=C^2-3/4+w^2+2w(1-C)>0\).

## 2. Angular variables and exact distinction tests

For any leaf at a trunk host \(Y\), take one spoke endpoint \(P\) so that the leaf falls in the closer half of that spoke arc (either at equality). Write \(E=P-Y\), a unit vector, and \(O\) for its quarter-turn in the direction into the arc. If the angular displacement into the arc is \(u\), use \(v=\tan(u/2)>0\). Then
\[
       G=P+\sin u\,(O-vE),\qquad
       |G-Z|^2=|P-Z|^2+\sin u\,\delta_Z,
 \quad \delta_Z=2[(O-vE)\cdot(P-Z)+v].
\]
The two endpoint charts for \(G\), and independently those for \(Q\), cover the full spoke arcs. Indeed \(u\) is at most half of the relevant deficit, every deficit shown is below \(\pi/3\), and hence \(v<.27\). The checker enforces the arc orientation and the half-arc condition \(4\sin^2u\le 2-2E\cdot W\) with opposite unit spoke \(W\). The small-angle branch is not rejected by angle approximation. All positions and phases are computed by rational operations on \(v\) and directed square roots.

In particular \(|G-Z|^2\ne |P-Z|^2\) when the enclosure of \(\delta_Z\) excludes zero, regardless of how close \(G\) is to the endpoint. Two distances from the same leaf with a common endpoint-label value are distinct if their \(\delta_Z\) values are certified distinct. The checker constructs a graph on the measured squared distances, joining each pair known to be unequal by these facts, by the strict old-label ordering, or by disjoint intervals. A clique of size nine is impossible; a clique of size eight fixes the complete palette. All clique searches explicitly try ordered choices in the bit graph.

One extra exact guard covers the fold \(G\to X_2\) near \(h=1/2\). In the \(P=X_2\) chart, group squares into five sets:
\[
 \{|G-X_2|^2\},\quad
 \{B,S,|G-X_4|^2\},\quad
 \{D_c,H,|G-X_0|^2,|G-A|^2\},\quad
 \{D_0\},\quad \{1,|G-X_3|^2\}.
\]
It is only used when these five interval hulls are pairwise disjoint and the corresponding \(\delta_0,\delta_3\) are negative, \(\delta_4,\delta_A\) positive, and \(\delta_0+\delta_A\ne0\). The value \(h=1/2\) implies \(w=T\) by squaring \(C=w+1/2\), and hence \(S=B\); since \(H-D_c=1-2h\), \(h\) and \(S-B\) increase strictly. If \(h\le1/2\), then \(|G-X_4|^2>B\ge S\), \(|G-X_0|^2<D_c\le H<|G-A|^2\), and the small and next-to-unit squares contribute two more new labels, giving at least nine with the four trunk labels. If \(h>1/2\), there are already six distinct base labels because \(S>B\) and \(H<D_c\). The small and next-to-unit squares spend both remaining labels. So \(|G-X_0|^2=H\) and \(|G-A|^2=D_c\) would both be required, contradicting their factored summed difference \(\sin u(\delta_0+\delta_A)\ne0\).

## 3. Finite candidate for the second leaf

Fix its proposed host \(Y=X_4\) or \(X_2\). Every one of the five other fixed references from \(X_0,\ldots,X_4,A\) is a usable anchor for a square from \(Q\). Among the squares measured before \(Q\) there are already at least four distinct labels. Thus either at least one of those five distances is a known label, or two are equal: five unknown and distinct levels would exceed eight. We can therefore generate \(Q\) on the unit circle about \(Y\) using a known radius from a fixed anchor or a perpendicular bisector of two. In the strip \(T\ge.48\) the checker may instead use only \(\{X_0,X_1,A\}\) as anchors. This is valid there because the base already has six distinct labels: \(B\le.04,\ .24<S<H<.36,\ D_c>.69,\ D_c<D_0<1\). These inequalities follow directly from the formulas and \(h>.67\) at \(T\ge.48\), or from \(C\in[\sqrt3/2,\sqrt{1-.48^2}]\). Three distances then suffice for the same pigeonhole argument.

If the direction of \(Q\) from \(Y\) is \(Z\), each construction gives \(\|Z\|=1\) and \(Z\cdot N=r\). For a known square \(d\) to \(K\), \(N=K-Y\), \(r=(1+|K-Y|^2-d)/2\). For an equal pair to \(I,J\), \(N=J-I\), \(r=(|J-Y|^2-|I-Y|^2)/2\). Test both signs of the exact intersection
\[
 Z=\frac{rN}{|N|^2}\ \pm\
       \sqrt{\frac{1-r^2/|N|^2}{|N|^2}}\ JN,
\]
where \(JN\) is a counterclockwise quarter-turn of \(N\). A denominator not bounded away from zero causes overinclusion, not rejection. Keep the requisite angular side and recompute in its nearer-endpoint half-angle using \(v=\sin u/(1+\cos u)\). Recheck the generating equality in the factored angular coordinates, then require all squares to be at most one and the palette graph to have no size-nine clique.

## 4. Extension count once the eight labels are measured

A surviving eight-label clique determines the exact complete palette, even if some of its certified intervals overlap. For each choice of squares \(a,b\) to \(X_0=(0,0),A=(1,0)\), respectively, any extra point has
\[
 x=(1+a-b)/2,\qquad y=\pm\sqrt{a-x^2}.
\]
Both signs are tested against every one of the eight references. For an additional distinct point, each squared distance must be in the complete positive palette. Any residual candidate rectangles may be merged whose union's enclosing rectangle has squared diameter below a positive lower bound for the entire palette; such a box can contain at most one additional point. If at most eight rectangles remain, the total set has size at most 16. The bound is valid across each full interval cell, not just at its midpoint or an inferred limiting phase.

## 5. The nearly coincident endpoint \(T\to1/2\)

The same two-dimensional certificate covers \(499/1000\le T\le1/2\) using three additional normalized tests (one of them with two cases). The proof only draws conclusions for physical \(T<1/2\). The verifier uses each test only if exact interval comparisons establish its sign and separation hypotheses. Write \(g_i=|G-X_i|^2\), \(g_A=|G-A|^2\), and put
\[
 e=1/2-T,\quad w^2=e(1+k),\quad r=w/(1+k),\quad
 U=2C-r(1+2k)=\frac{1-D_c}{w},\qquad J=4kr=\frac{1-D_0}{w}.
\]
The expressions \(r,U,J\) stay regular at \(T=1/2\) even though the displayed ratio definitions are used only at physical \(w>0\). There are six distinct base labels in this strip, by Section 3.

**Near the \(X_0\) spoke.** With \(P=X_0\), let \(z=\tan(u/2)\), \(s=\sin u>0\), \(L=(T+zC,-C+zT)\). We have \(G=sL\) and the \(\delta\)'s of Section 2. The verifier establishes \(H,S,B<g_2<D_c\), \(\delta_4<\delta_A<0\), and
\[
 \frac{g_4-g_2}{w}=U-2s(L_x+rL_y)>0,\qquad U>J\,\delta_4/\delta_A .
\]
Thus \(g_2\) is new, while \(g_2<g_4<g_A<1\). The only possible old values for \(g_4,g_A\) are \(D_c,D_0\); they cannot **both** be old: that would force \(g_4=D_c,\ g_A=D_0\), contradicting the second inequality by \(g_4=1+s\delta_4,\ g_A=1+s\delta_A\). We have two new long labels already. The positive \(g_0\) is in the tiny band below \(H,S\); it must equal \(B\), the only old tiny label, so \(u=\beta\) and \(z=r\). On this exact phase,
\[
 g_4-D_c=e(4T^2-1-2k+4Cw),\qquad
 g_A-1=w[-2T+2r(1-C)].
\]
The first coefficient is strictly negative on the certified cell; the second identity and \(U,J\) give \(D_c<g_A<D_0\). Consequently \(g_2,g_4,g_A\) are three distinct new long labels, impossible.

**Near the \(X_2\) spoke.** With \(P=X_2\), the direction factor is \(L=(wz-k,kz+w)\). In particular
\[
 \delta_4=4T(w+kz)>0,\quad g_4>B,\quad
 g_0=D_c+s\delta_0,\quad g_A=H+s\delta_A.
\]
The local exact signs are \(\delta_0<0,\delta_A>0\); the interval separations prove \(g_4<S,H\), \(H,S<g_0<D_c\), and \(H<g_A<D_c\), with \(g_4<g_A<g_0\). The mentioned classes show that \(g_4,g_A,g_0\) are three distinct new labels. No rate comparison between \(z\to0\) and \(w\to0\) is required.

**Intervening phase tracks.** For either choice of \(P\), write \(G=(x,y)\). The exact regularized comparisons are
\[
 \frac{g_4-g_2}{w}=U-2(x+ry),\qquad
 \frac{g_3-D_c}{w}=2(x-ry),\qquad
 \frac{g_3-D_0}{w}=2(x-ry)-U+J.
\]
The first is positive in every cell where this test is used. In some cells \(g_2,g_4,g_0\) are all outside the base and \(g_0\) is separated from the other two, giving three new labels directly. In the other cells the verifier has \(D_c<g_3<D_0\), and \(g_A\) is outside all six base labels and disjoint from \(g_0,g_2,g_4,g_3\); this gives two new labels. The three \(g_0,g_2,g_4\) are each disjoint from the four old trunk labels and from \(g_3\). If neither \(g_2\) nor \(g_4\) is new, their strict ordering requires \(g_2=S,\ g_4=H\). But \(g_2=S\) makes the middle leaf's gap to the \(X_2\) spoke equal to \(\arcsin T\), because \(S=2-2C\). Its other gap to the \(X_0\) spoke is then strictly smaller than \(\arcsin T\), since \(\gamma<2\arcsin T\) in this half. Hence \(g_0<S<H\) and supplies the third new label. This also handles exact midpoint equality of the two angular charts.

## Replay and scope

With denominator \(2^{55}\) and outward rounding, the two \(G\) charts up to \(T=.499\) visit 1121/2297 cells at maximum depths 14/19. On the final strip they visit 2053/6071 cells at depths 16/18. There are no unresolved cells. No sampling, numerical root isolation, or assumed transversality is used. Every candidate rejection follows from a written algebraic condition or directed label separation, and every accepted extension bound holds throughout its full cell.

Run `node verify.js | diff -u replay.txt -` with `../d4-symmetric-short-middle/verify.js` present. The latter is digest-pinned and supplies only arithmetic. With the [minimum-site exclusions](../c5-symmetric-maximum-beta-axial-mirror-pair/README.md), any remaining symmetric maximum-half case must have a **nonaxial** fixed leaf and at most one minimum site leafed. This theorem does not cover the opposite half or all-five-distinct-deficit shapes.
