# Connected retained paths of order at least eight: pin-free and strict small-span one-pin rarity (2962)

Let \(S\) be \(n\ge21\) distinct planar sites that realize at most ten distinct positive distances. Normalize its largest two to \(D>1\) and one. A distance is **rare** when it occurs on at most \(n\) original unordered pairs. Suppose its original diameter graph, apart from isolates, is one tree whose extreme-mate reduction retains \(r\ge8\) vertices. Suppression describes only the strictly intermediate original true leaf mates; all original sites and pairs are counted. A pin is an original diameter-isolate with no original unit partner. A selected seam is an actual isolate unit from the two actual extreme diameter mates of a retained pivot; its span is the chord between those original mates. Put
\[
           m=\min_{X\ne Y}|X-Y|,\quad \sigma=D-1,\quad
           w=\sqrt{D^2-1/4}-\sqrt3/2 .
\]

**Theorem.** There are two different rare distances in either of the following cases:
1. There are no pins.
2. There is exactly one pin, and either \(m\le w/\sqrt2\), or some actual selected seam has span \(\ell\) satisfying \(\ell^2<D(D-1)\).

Any original number of actual unit cuts between diameter-isolates is allowed, including several cuts and cut-only supported sites. The one-pin statement does not assert wide or equal span in the larger-minimum band. There is no assertion about retained order seven, other component counts, or unrestricted order.

**Order-21 and order-22 corollaries.** At each of these two orders the at-most-ten condition is redundant in the original scopes above. Indeed the original tree has at least seven diameter pairs, so eleven or more labels in a failure would give \(7+10(n+1)>\binom n2\) original pairs.

## 1. Actual scale and a short band

Assume failure. The original tree gives a rare diameter; hence every original nondiameter label has at least \(n+1\) pairs. By [2689][seam21] at \(n=21\) and [2949][seam22] for \(n\ge22\), an actual selected seam is present and \(m<w\). The exact-ten transfer [2946 §5][transfer] gives exactly ten original labels, each actual selected displacement \(q>1/13\), and common \(q=m>\sigma\) in the larger-minimum band \(m>w/\sqrt2\). These sources allow actual cuts and use original populations.

The original angular scale [2843 §1][connected] does not rely on its theorem's no-cut premise: its signed sequence is the original active diameter word, not an auxiliary polygon with any cut vertex removed from a count. The first six true retained turns have three disjoint adjacent pairs, and Ptolemy gives their sum at least \(6\tau\), \(\tau=\arccos((D+1)/(2D))\). The two actual nondiameter active closing-leg vectors, each of length at most one, give the wrap debit \(2\psi\), \(\psi=\arccos(1/D)\). Thus \(6\tau+2\psi\le\pi\), allowing cuts elsewhere in the wrap. Exact scalar checks give \(D<1.143,\ w<.162\). This also gives \(D+3m<\sqrt3,\ m<1/5,\ D<7/6\) and \(2m<D\). The normalized diameter bound does not depend on a lower bound on \(q\).

Let \(u\) denote the original omitted leaf count, \(A=r+u\) the original active count, \(i\) the actual pin count, and \(B=n-A-i\) the original supported isolate count. These are just population definitions. The strong active classification [2787 A][siblings] says any active minimum pair is between true leaves of the same pivot. Such a minimum chord is consecutive in the actual fan, since the short-arc chord strictly increases with separation. At each pivot of this nonstar tree at most one retained mate is a true leaf, so there are at most \(u\) such pairs in total. The pointwise support-normal arguments [2249 §2][normals] show all minimum pairs of supported isolates are boundary chords of their convex order, hence there are at most \(B\), and an actual pin has at most three supported minimum contacts. These arguments use \(D+3m<\sqrt3\) and work for any actual unit partner, including one which is itself a diameter-isolate. The cases \(B\le2\) satisfy the same bounds directly.

If \(m\le w/\sqrt2\), then \(m<\sigma\) (compare \(w^2+\sqrt3w=\sigma^2+2\sigma\) at \(2\sigma/\sqrt3\)). No mixed minimum can meet an active vertex, by the triangle inequality through any actual diameter mate. Thus \(\mu(m)\le u+B+3i=n-r+2i\le n\) in both cases. Henceforth \(q=m\) at every actual selected seam. Its span \(\ell\) obeys
\[
     m=g(\ell),\qquad
     g(z)=\sqrt{D^2-z^2/4}-\sqrt{1-z^2/4},\qquad
                     \sigma<m<w<\ell<1.                       \tag{1}
\]
The strict original seam span below one is [2265 §1][word]. The local two-circle formula is the near intersection; \(g\) increases strictly on positive \(z\le1\). If \(\ell\le w\), [2787 A] would make both original retained extremes true leaves, contrary to the fact that at least one retained neighbor of any internal pivot of a path of order at least eight is a nonleaf. Thus \(\ell>w\). No cut is removed in using this geometry.

## 2. Remote active edges and a strict two-step gap

Write the retained path as \(P_0,\ldots,P_{r-1}\). At an actual selected pivot \(U=P_j\) with extremes \(L=P_{j-1},R=P_{j+1}\), choose an actual retained diameter \(AB\) with both indices outside \([j-2,j+2]\). This exists: at least three remaining indices lie in at most two intervals. All six contacts from \(A,B\) to \(U,L,R\) are original nondiameters, hence at most one. The chord \(LR\) is an actual side of the retained convex polygon, and \(AB\) crosses both spokes \(UL,UR\) properly. Consequently these chords are opposite sides of their strict quadrilateral. Their exchanged diagonals are at most one; strict triangle inequalities give \(D+\ell<2\).

For any two original true sibling leaves \(X,X'\) of the same pivot \(T=P_k\), choose a retained diameter whose indices are outside \([k-1,k+1]\). It is disjoint from their actual spokes even if one leaf was suppressed in the retained description. The open original arc between the two leaves away from \(T\) lies strictly inside the angular wedge between those spokes. No endpoint of the chosen diameter can lie on this arc, since a segment starting inside this convex wedge cannot cross both boundary rays properly, while the original disjoint diameters do cross. Hence \(XX'\) and the remote edge are noncrossing opposite sides; all exchanged chords to the true leaves are at most one because the leaves have unique mate \(T\). Therefore \(|XX'|<2-D<1\). This verifies the true-leaf chord input normally supplied by the outside component in [2819 §§1–3][runs].

Set \(\delta=2\arcsin(m/(2D))\), \(\beta=2\arcsin(m/2)\), and define \(0<\theta<\delta/2\) by \(\sin\theta=\ell\sin(\delta/2)\). This is the angle shift of a true leaf's matched supported neighbor relative to the common mate direction: the cosine rule gives \(\cos\theta=(D^2+1-m^2)/(2D)\). Moreover
\[
 \sin((\beta-\delta)/2)=g(m)\sin(\delta/2)<\ell\sin(\delta/2);
 \qquad 0<\beta-\delta<2\theta.                                 \tag{2}
\]
Here use (1) and monotonicity of \(g\). To guarantee this setup's two-step strict comparison, we provide the algebra without any two-component premise.

In the selected quadrilateral of this section, label diagonals \(AL,BR\) after exchanging \(L,R\) if necessary. At their intersection write \(A=a e,L=-c e,B=b f,R=-d f\), where \(a,b,c,d>0\), \(a+c,b+d\le1\), and \(\omega\) is the angle between the unit vectors \(e,f\). Let \(\Delta=2-D-\ell>0\). Then
\[
 \Delta\ge a+b-D
 =\frac{2ab(1+\cos\omega)}{a+b+D}\ge \frac{\sigma\sin^2\omega}{4}.
\]
The last inequality uses \(ab\ge a+b-1\ge\sigma\), \(a+b+D\le4\), and \(\sin^2\omega\le2(1+\cos\omega)\). If \(N\) is the midpoint of \(AB\), its height \(h_0\) from \(LR\) toward \(U\) obeys
\[
 h_0\ge\sqrt{D^2-\ell^2/4}-\sqrt{1-D^2/4}
       >\frac{D^2-1+(D^2-\ell^2)/4}{D+1}>\sigma .
\]
The first line is the midpoint identity from \(UA,UB\le1\). The determinant gives \(h_0\ell=(cb/2+da/2+cd)|\sin\omega|\le|\sin\omega|\) using \(c(b+d)+d(a+c)\le c+d\le2\). Thus \(\Delta\ge\sigma h_0^2\ell^2/4\).

Put \(s_1=m/(2D),s_2=m/2\). The sine difference and rationalization yield
\[
 2-D-\frac{\sin(\delta-\beta/2)}{\sin(\delta/2)}
       =\frac{2(s_1-s_2)^2}{1-s_1s_2+\sqrt{(1-s_1^2)(1-s_2^2)}}
       <\frac23\sigma^4 .
\]
The denominator exceeds one from \(m<.162\), and the last estimate uses \(w<2\sigma/\sqrt3\). If \(\ell\ge4/5\), then \(\Delta>(4/25)\sigma^3>(2/3)\sigma^4\) since \(\sigma<1/5\). If \(\ell<4/5\), then \(\Delta>.057>(2/3)(1/5)^4\). Hence \(\sin(\delta-\beta/2)>\ell\sin(\delta/2)=\sin\theta\), using the increasing short-angle interval, so
\[
                       2\delta-2\theta>\beta.                    \tag{3}
\]

## 3. Original supported successors, including cut-only sites

By [2797 parts 1–2][matching], which applies because the actual tree has a six-edge path, active-to-supported minimum edges are a matching, and each supported minimum partner of a true leaf is unit from that leaf's unique actual mate. In particular every chosen support of a matched site is from its actual mates; a cut-only supported site cannot itself be one of these mixed matches. It remains an original supported site in every hull and minimum count. The same distinction holds if a cut endpoint also has active supports.

Take the intersection of **all** original closed unit disks. Every original isolate belongs to it and every supported isolate is on its boundary at an actual unit partner, active or not. If at least two different isolates are present its midpoint argument gives interior and strict convexity. Thus consecutive supported boundary points occur in the supported convex hull order, also by the direct original argument of [2942 §3][disk]. Between two actual matched partners on the unit circle about their common leaf mate, the short circle arc lies in the intersection: every other original unit disk clips that circle to a shorter-than-semicircle arc containing the two partners, so contains the short connecting arc. All supported sites along that part of the boundary, including actual sites whose other supports are cuts, lie on this same circle.

Consider successive matched leaves in a run of consecutive true minimum sibling chords. Their directions differ by \(t\delta\) for an integer \(t\ge1\); the \(t+1\) original leaves are all present. The endpoint partners have directions \(\eta_0\) and \(t\delta+\eta_t\) in this arc's increasing lift, with \(\eta_0,\eta_t\in\{-\theta,\theta\}\). If the intervening supported sides were all minimum, they would give \(p\ge1\) steps of \(\beta\) with \(p\le t\), since \(2\theta<\delta\). If \(\eta_0=-\theta\), the very next actual partner has relative offset \(-\theta+\beta-\delta\) from the first successor leaf, lying strictly between \(-\theta\) and \(\theta\) by (2), hence closer than \(m\). Thus \(\eta_0=\theta\). Terminal equality then gives \(p<t\). Put \(\varepsilon=\beta-\delta\), and let \(k\) be the first step with \(\theta+k\varepsilon\ge\delta-\theta\); such a step exists by the terminal equation. Strict excess at this first step would put the site closer than \(m\) to actual leaf \(k+1\), since \(\varepsilon<2\theta\). Equality with \(k<p\) puts the next site closer than \(m\) to the actual leaf \(k+2\). Therefore \(k=p\), and the terminal angles require
\[
                     p=t-1,\qquad t\delta=(t-1)\beta+2\theta.
\]
The cases \(t=1,2\) are impossible by \(p\ge1\) and (3). For \(t\ge3\), the exact nine-rank comparisons of [2819 §§2–3][runs] apply: their inputs are this actual two-radius chain, \(D<7/6,\ m<1/5\), (1), and strictly subunit true sibling chords, just proved with an original connected remote edge. They use only actual points in the chain and count distinct ranks, not a 21-site population, an external diameter component or any cut absence. Three-step chains use the actual mixed/outer/inner strict length order from §3 there; four-step and longer chains use their nine observed subunit lengths in §2. All contradict the original eight ranks below one. Consequently a genuine supported hull side on this arc is missing from the original minimum graph.

Successor arcs in the same original fan have disjoint interiors, since the leaf order is strict and offsets have magnitude less than \(\delta/2\). A side cannot be charged by two different mate circles: two distinct common points on their unit circles would be separated by \(\sqrt{4-|TT'|^2}>1\) as \(|TT'|\le D<\sqrt3\), impossible for original isolates. Use a single unordered side if there are exactly two supported sites. Thus every actual successor interval pays a distinct missing side. A run of \(f\) leaves with \(s>0\) supported matches contributes \(f-1+s\) active-involved minimum pairs and charges \(s-1\) missing sides, net at most \(f\); for \(s=0\) the bound is immediate. With no pin, other actives meet at most one minimum isolate and the supported boundary supplies at most \(B\) before charges. Thus \(\mu(m)\le A+B=n\), as required.

## 4. The one original pin in the strict small-span band

Let \(Q\) be the original pin and assume \(\ell^2<D\sigma\). An internal retained pivot is called blocked if it has no original isolate at the minimum. At a nonblocked pivot all its actual mate rays lie in the cone of half-angle \(\arcsin(\ell/(2D))\) about a chosen minimum-isolate ray, by the cosine rule and the actual relation (1). In particular its mate span is at most \(\ell\), even if that isolate is the pin. Adjacent nonblocked internal pivots would have product of their own spans at most \(\ell^2<D\sigma\), contradicting Ptolemy on the actual three-edge path through them. Thus at least \(K=\lfloor(r-2)/2\rfloor\ge3\) actual retained nonleaf pivots are blocked. All of them contribute zero mixed minima and no sibling minimum.

Let \(C\) count actual supported minimum neighbors of \(Q\), and \(E\) the number of true sibling runs containing both a supported match and a pin match. By [2809][shared], since \(2m<D\), a pin has at most two actual mixed minima; if two, their active endpoints are leaves of distinct adjacent actual mates. The same result bounds an active site's total mixed degree by one, even counting the pin. In particular the pin cannot match two leaves in one run. Such a run costs one extra only if it also has a supported match, by the payment just established. Thus
\[
                        \mu(m)\le n-1+C+E-K .                   \tag{4}
\]
This is a count on the original \(A+B=n-1\) nonpin budget; the pin is not removed from any disk, distance or matching check.

If the pin has zero or one mixed contact, \(E\le1,C\le3\) gives \(C+E\le4\). If it has two, let \(T_1,T_2\) be their unique actual diameter mates, with \(|T_1T_2|=D\). Rationalize the original seam formula: for \(a=\sqrt{D^2-\ell^2/4}, b=\sqrt{1-\ell^2/4}\),
\[
 \rho=m-\sigma
 =\frac{\ell^2(\sigma+m)}{4(1+b)(D+a)}<\frac{m\sigma}{2}<\frac{m^2}{2}.
\]
This is the local small-span input from [2836 §2][acute], not that work's smaller scale or two-component theorem. Each \(R_j=|QT_j|\) lies in \([D-m,1)\), with strictness at one because \(Q\) is an actual pin. Then \(R_j^2+m^2>1\), and for any supported minimum neighbor \(Y\) of \(Q\), the real distance \(|YT_j|\le1\) as \(Y\) is a diameter-isolate. By the cosine rule, its ray at \(Q\) is strictly acute toward each \(T_j\). Their directions are separated by more than \(60^\circ\): with radii at most one and angle at most \(60^\circ\) their chord squared is at most \(R_1^2+R_2^2-R_1R_2\le1\), by convexity on the square, contrary to \(D>1\). The two acute semicircles then intersect in an arc of length strictly below \(120^\circ\), or not at all. Distinct supported minimum rays are separated by at least \(60^\circ\). Hence \(C\le2\), while \(E\le2\), again \(C+E\le4\). From \(K\ge3\), (4) gives \(\mu(m)\le n\). No condition on how cut endpoints are placed or supported was used in this strict inequality transfer.

The proof is analytic. The companion verifies the rational guards (including the strict comparison in (3)); [2843] and [2819] supply only the indicated independently public local arguments.

    sha256sum -c 2962.sha256
    python3 -IB verify.py | diff -u replay.txt -

[seam21]: https://github.com/blakestone-x/math/blob/9734c335a79aefbf5816e050a2e60e42f6da9ca7/Erdos-132-convex-lattice/twentyone-one-two-components-no-seam-2689/theorem.md
[seam22]: https://github.com/blakestone-x/math/blob/585a942ac7d5a92ca35e6b0deb41fb8307b18a1c/Erdos-132-convex-lattice/beyond-order-21-original-seam-presence-2949/theorem.md
[transfer]: https://github.com/blakestone-x/math/blob/4542eb9ce520bd9e2eaee64645f421f5c3096495/Erdos-132-convex-lattice/all-order-connected-selected-minimum-transfer-2946/theorem.md
[connected]: https://github.com/blakestone-x/math/blob/1712cee6927e4166023da12545a10ce53961cae9/Erdos-132-convex-lattice/connected-pin-free-small-span-one-pin-2843/theorem.md
[siblings]: https://github.com/blakestone-x/math/blob/2952889e87aef4c835b8914ae5425f59e0cc34af/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
[normals]: https://github.com/blakestone-x/math/blob/142b8a38a600782577065ec4c939a86139518692/Erdos-132-convex-lattice/n19-bare-six-vertex-diameter-path-rarity-2249/theorem.md
[word]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[runs]: https://github.com/blakestone-x/math/blob/3169cb40ffa95cb904057528ec8fa966844a0dfe/Erdos-132-convex-lattice/n21-no-pins-all-sibling-runs-2819/theorem.md
[matching]: https://github.com/blakestone-x/math/blob/7810ba93e64926682c548e518363c7e95f4073e2/Erdos-132-convex-lattice/short-mixed-support-matching-2797/theorem.md
[disk]: https://github.com/blakestone-x/math/blob/94fe116c3443f69b1b68fb5a6205fb50db292554/Erdos-132-convex-lattice/original-pinfree-retained-seven-2942/theorem.md
[shared]: https://github.com/blakestone-x/math/blob/e5d1c0af1c9e3343d59a7c9e1ac34e1c38b07d87/Erdos-132-convex-lattice/shared-mixed-minimum-p4-2809/theorem.md
[acute]: https://github.com/blakestone-x/math/blob/ead423236e32d98d5a926ac25b403d71cc562fe0/Erdos-132-convex-lattice/one-pin-two-nonstars-small-span-2836/theorem.md
