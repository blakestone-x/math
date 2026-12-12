# A nonaxial mirror phase at gap \(\pi/5\) is impossible

Let a planar set have at least 17 points, diameter one, and at most eight distances. Suppose its subcubic diameter graph has vertex-cover number at least four and has a symmetric nonregular diameter five-cycle in the **minimum fixed-deficit** half with leafless fixed site. Then the two maximum-site leaves cannot be mirror mates with the spoke gap \(x=\pi/5\) measured from the shared ordinary \(X_2X_3\) spoke. This excludes the \(D(x)=S_x\) row of the [nonaxial mirror atlas](../c5-symmetric-minimum-nonaxial-maximum-pair-atlas.md), whether or not one of its other gaps is old.

Use the coordinates and square notation of the atlas with \(0<T<T_*=(\sqrt5-1)/4\). Both \(X_2,X_3\) must support leaves, and there must be a leaf at a middle site. Since the specified pair is reflected, assume the middle leaf \(G\) is attached to \(X_1\). Put \(x=\pi/5\), \(d=S_x=2-2\cos x\), \(K=S_{\beta-x}\), \(R=R(x)\), \(L=L(x)\). The mutual square of the leaves is \(D(x)=d\). Their core labels are
\[
 D_0,\ D_c,\ B,\ 1,\ d,\ K,\ R,\ L .
\]

## 1. The only lower-palette phase

Here \(D_c<d<B\) because \(D_c\) increases to \(d\) and \(B\) decreases to \(d\). Also \(K<D_c\): the angle \(\beta-x\) is less than \(\pi/3-\pi/5<\pi/6\), and \(D_c\ge2-\sqrt3\). The atlas gives \(L>K,\ L>D_0,\ L<D=d,\ R>d,\ R<1\). In fact \(L<D_c\) on the open half: at \(T_*\) they agree (the extended angle \(x=\beta\) gives \(L=D_0\)), and the exact derivative check shows \(L'-D_c'>0\) (7 cells, depth 2). For reproduction,
\[
 L'=2\{k\sin x/w-(1-\cos x)\},\qquad D_c'=2h(k/w-T/C).
\]
Thus only \(K=D_0\) and \(R=B\) are possible coincidences.

The first is at a unique point in \((.13005645,.13005649)\), verified by exact endpoint signs and strict opposition of monotonicities. It is the phase \(x=\beta-2\theta\). More generally, on this phase for variable \(x\), the corresponding maximum-site leaf is
\[
 M=(1-2kT)(C,T)+2wT(-T,C).
\]
This follows by expanding its unit direction of angle \(\beta-2\theta\). The displayed basis is orthonormal; hence \(R=(1-2kT)^2+(2wT)^2=1-2T=B\). For our constant \(x\), \(R=D_c+1+2h\sin x-\cos x\) strictly increases and \(B\) decreases, so this is the only \(R=B\) phase too. There are six labels at that phase, otherwise eight.

The six-label phase is excluded by exact circle cuts for the mandatory \(G\). Of its three squares to \(X_0,X_2,X_3\), some is known or two coincide (only two new labels remain). Generate both signed intersections on the unit host circle at \(X_1\), discard an ordinary endpoint only if its exact label identity and tangent sign certify that root, then test all reference distances, diameter and palette budget. A full palette is tested for further points by circle intersections about the unit-separated \(X_2,X_3\), using all eight references; at most eight additional slots excludes 17 points. The entire rational root bracket is rejected without refining it.

## 2. Full palette and regular endpoint

For an eight-label core, both middle-site gaps have labels strictly below \(D_c\). The only possible sources are \(D_0,K,L\); the latter may be included even if its interval touches the boundary. Test each angle pair for sum \(\gamma\) by comparing the product of their unit sine-cosine pairs. Rotate the unit spoke at \(X_1\) by the selected angle and test all measured distances of \(G\). The compact cover \(0\le T\le.308\) uses 1613 exact directed cells at depth 18 without an unresolved cell; \(T=0\) itself is not asserted physical.

For \(.308\le T<T_*\) use exact jets through order four. The angle pairs for \(D_0,K\) are the products representing \(2\theta\) and \(\beta-\pi/5\), so no differentiation of a vanishing chord sine is needed. For \(L\) the unit pair obtained from its square has nonvanishing sine. The field at \(T_*\) is \(\mathbb Q(c)\), \(c=\cos(\pi/10)\), \(16c^4-20c^2+5=0\); here \(\sin(\pi/5)=2cT_*\). Every supplied radical seed is exact-square checked. The interval jet encloses each derivative across the shell, outward on denominator \(2^{55}\). A strict derivative sign when all lower exact coefficients of a difference vanish at \(T_*\) compares the values by Taylor's theorem with the \((-1)^j\) sign for a derivative of order \(j\) on the left-hand approach. Each of the six unordered angle sums from the three possible sources is thereby separated from \(\gamma\) in at least one unit-pair coordinate throughout the shell. No root at the regular boundary is counted.

Run `node verify.js | diff -u replay.txt -` with the digest-pinned arithmetic source `../d4-symmetric-short-middle/verify.js` present. Other mirror phases, complementary orientation, disjoint spoke labels and generic five-distinct-deficit trunks are not settled by this result.
