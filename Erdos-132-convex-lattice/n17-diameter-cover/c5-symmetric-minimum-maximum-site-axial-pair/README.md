# No two axial maximum-site leaves in the symmetric minimum-deficit half

Let a planar set have at least 17 points, diameter one, and at most eight distances. Suppose its diameter graph is subcubic with vertex-cover number at least four and has a symmetric nonregular diameter five-cycle in the **minimum fixed-deficit** half. If the fixed site \(X_0\) is leafless, the two maximum-deficit sites cannot both have axial leaves.

Use the [symmetric trunk coordinates](../c5-nonregular-shape-and-finite-support.md) with \(0<T<T_*=(\sqrt5-1)/4\):
\[
 X_0=0,\ X_1=(C,T),\ X_2=(h,-1/2),\ X_3=(h,1/2),\ X_4=(C,-T),
 \quad C=\sqrt{1-T^2},\ k=1/2+T,\ w=\sqrt{1-k^2},\ h=C-w .
\]
The fixed deficit is \(2\theta\), \(\theta=\arcsin T\); the middle deficit is \(\gamma\) at \(X_1,X_4\); the maximum deficit is \(\beta=\arccos k\) at \(X_2,X_3\). The old squares satisfy \(D_0=4T^2<D_c=h^2+1/4<B=1-2T<1\). With \(X_0\) leafless, \(\tau\ge4\) requires leaves at \(X_2,X_3\): otherwise \(X_0\) and a leafless \(X_i\) with \(i=2,3\) are nonadjacent, and the other three vertices cover every diameter edge. There must also be a middle-site leaf, else \(X_0,X_2,X_3\) cover every diameter edge. If both maximum-site leaves are axial they are mutual reflections, so reflect the set if needed to put the required middle leaf \(G\) at \(X_1\).

## Palette and phase classification

Put \(p=\cos(\beta/2)=\sqrt{(1+k)/2}\), \(s=\sin(\beta/2)=w/(2p)\), \(q=2p-1>0\). The axial leaves are \(M=(C-qs,q/2)\) and its reflection \(N\). In addition to the old four their squares are
\[
 P=2-2p,\quad R=(C-qs)^2+q^2/4,\quad L=1+B(1-2p),\quad D_2=q^2 .
\]
These are the common spoke gap, the square \(M-X_0\), the square \(M-X_4\), and the square \(M-N\), respectively.

The exact derivative ledger certifies \(R'>0,\ L'-R'>0,\ L'-D_c'>0,\ D_2'-R'>0\) on \([0,T_*]\) (three directed cells, maximum depth 1). Use \(p'=1/(4p)\), \(s'=-1/(4s)\), \(C'=-T/C\), \(D_c'=2h(k/w-T/C)\); no denominator vanishes. Also \(P\) strictly decreases and \(D_c\) strictly increases. At \(T=0\), \(P=L=D_c=2-\sqrt3\) and \(D_2=R=4-2\sqrt3\). At \(T_*\) the regular pentagon reflection through the \(X_2\) spoke bisector fixes \(M\) and swaps \(X_0,X_4\), so \(L=R\). Thus
\[
         P<D_c<L<R<D_2<1\quad (0<T<T_*).
\]
Together with the old ordering, the only potential coincidences are \(D_0=P\) and \(B\in\{L,R,D_2\}\).

The unique \(D_0=P\) solution lies in \((.19816925,.19816929)\) by opposing monotonicity and exact endpoint signs. It satisfies \(p=1-2T^2\), \(s=2CT\) and \(Q(T)=16T^4-16T^2-2T+1=0\). Substitute those expressions into \(4(R-B)\) to get \(Q(T)(1-6T+8T^2-16T^4)\). Thus \(B=R\) at the same phase and nowhere else, by strict monotonicity. The equality \(B=L\) has its unique solution in \((.23129919,.23129923)\) by strict monotonicity and checked endpoint signs. Finally \(B=D_2\) is \(8p^2-4p-3=0\), giving \(T=(\sqrt7-2)/4\). The first phase has six labels, the latter two have seven, and all other phases have eight.

## Complete-palette geometry

If the initial seven references measure all eight distances, the two positive gaps at \(G\) both have known squares strictly below \(D_c\) and sum to \(\gamma\). Recover the unit angle pair for any candidate square \(d\) as \((1-d/2,\sqrt{1-(1-d/2)^2})\), and test ordered pairs by multiplying these pairs and comparing with the unit pair for \(\gamma\). Rotate the \(X_0\) spoke at \(X_1\) counterclockwise through the selected first angle and check the resulting \(G\) against all seven references. The exact directed compact cover \(T\in[.01,T_*]\) uses 21 cells at depth at most 5, no survivors.

For \(0<T\le.01\) only \(D_0,P\) lie below \(D_c\), with angles \(2\theta,\beta/2\). Two copies of \(2\theta\) sum below \(\gamma\) (the checker compares the chord for \(4\theta\)); two copies of \(\beta/2\) sum above. The mixed sum equals \(\gamma=\pi/6\) at \(T=0\) and subsequently is larger, by the exact derivative barrier \(2/C-1/(2w)-D_c'/(2\sin\gamma)>0\) on this interval. This test does not subtract a vanishing angle.

## Exceptional phases

At most two new distances remain. Of the three squares from \(G\) to \(X_0,X_2,X_3\), some is known or two coincide. Its unit host circle is therefore cut by a line from the chosen radius or perpendicular bisector, using both signed intersections as in the [finite support construction](../c5-symmetric-maximum-at-most-six-support/README.md). Discard an ordinary endpoint only if its exact generating equality and the strict tangent sign certify that the intersection root is that existing point. Then require the open arc, diameter and new-label budget. For any surviving complete palette, all further points are intersections of its circles about the unit-separated \(X_2,X_3\); checking all eight references and finding at most eight additional candidate slots suffices.

This excludes each exceptional phase on its entire rational isolating interval or the full radical interval for \((\sqrt7-2)/4\). Replay with `node verify.js | diff -u replay.txt -` and the digest-pinned arithmetic file `../d4-symmetric-short-middle/verify.js`. Mixed and nonaxial pairs, the opposite symmetric half, and five-distinct-deficit trunks are outside the scope.
