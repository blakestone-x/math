# No reflected double-contact three-novel crossing in the short symmetric chamber

**Theorem.** Let a finite planar set have at most eight distinct distances, diameter vertex-cover number at least four, and a degree-four diameter vertex with successive angular gaps \((a,b,a)\), \(0<b<a\). A true crossing reflected about the short-arc bisector and revealing three novel anchor distances cannot have both extreme contacts. The contactless reflected case and the nonreflected three-novel regime are not decided here.

## Contact and phase reduction

Use the [degree-four structure](../diameter-degree-four-structure.md) and [extra-contact reduction](../d4-symmetric-short-middle-requires-three/README.md#1-why-testing-one-extra-extreme-contact-suffices). Neither their lens arguments nor the unrestricted odd-cycle trunk argument needs a cardinality or diameter-edge count. Put the center at the origin, diameter one, and use the coordinates
\[
 A_0=(C,-T),\quad A_1=(c,-s),\quad A_2=(c,s),\quad A_3=(C,T),\quad
 P=(h,-1/2),\quad Q=(h,1/2)
\]
with \(A=a+b/2,\ B=b/2,\ T=\sin A,\ s=\sin B,\ C=\cos A,\ c=\cos B\). The chamber has \(0<B<A/3\) and \(A<\pi/6\). In particular \(0<s<1/5\) and \(T>3s-4s^3\). The true crossing line has \(0<h<C\); its unit extreme contacts give
\[
 w=C-h=\sqrt{1-(1/2+T)^2},\quad \rho=|P|^2=|Q|^2=h^2+1/4.
\]
The four old nonunit squares \(S_b,S_a,S_{a+b},S_\delta\) are \(4s^2,(c-C)^2+(T-s)^2,(c-C)^2+(T+s)^2,4T^2\). Since exactly three novel arc distances appear, the three nonunit entries of the reflected lists are all novel:
\[
 n_1=1-2T,\quad n_2=(c-h)^2+(1/2-s)^2,\quad n_3=(c-h)^2+(1/2+s)^2 .
\]
They are strictly increasing, and the diameter plus these seven nonunit values exhaust the palette. In particular \(\rho\) must belong to the seven nonunit values.

The two contacts with \(P,Q\) form the odd diameter cycle \(O,A_0,Q,P,A_3\). Every other edge is a leaf edge incident to this cycle. If neither extreme anchor had an additional leaf then \(O,P,Q\) would cover every diameter edge. Reflect coordinates if necessary and take a distinct extra leaf \(R=(x,y)\) at \(A_0\), so \(RA_0=1\). It lies above the last anchor ray and satisfies \(0<x<h<C\), \(0<y<1/2\). Indeed its forward angle and radius below one put it at \(0<x<C,y>0\); \(RP<1\) gives \(y<1/2\), and the contact circle's left branch then gives \(x<h\). The leaf has \(RP,RQ<1\) because its unique trunk incidence is to \(A_0\).

For \(U=A_1,A_2,A_3\), subtraction using \(RA_0=QA_0=1\) gives
\[
 |R-U|^2-|Q-U|^2=-2(x-h)(U_x-C)-2(y-1/2)(U_y+T)>0.
\]
In particular \(RA_1^2>QA_1^2=n_3\). As \(RA_1<1\) and all three novel levels are at most \(n_3\), its square must be one of the four old labels. They are all at most \(S_\delta\), so \(4T^2>n_1=1-2T\) forces \(T>3/10\). There are also necessary inequalities \(OR^2,RQ^2<\rho<RP^2\): the first two use the strict coordinate bounds, and the last follows from contact:
\[
 RP^2-\rho=2(C-h)x+(1-2T)y>0.
\]

We may discard \(T\ge49/100\) analytically. Put \(\eta=1/2-T\in(0,1/100]\). Then \(w^2=2\eta-\eta^2\), \(h>0.7\), and \(\rho>0.74\). Since \(0<c-h<0.3\) and \(0<s<0.2\), \(n_3<0.58\), as also are \(n_1,n_2\). All nonunit old chords other than the outer square \(S_\delta\) are less than \(0.49\): their angular spans are at most \(A+B<2\pi/9<0.7\), and chord length is at most angular span. Finally
\[
 \rho-S_\delta=\eta(6T+4)-2Cw<0:
\]
indeed the first term is at most \(0.7\sqrt{\eta}\) and the second exceeds \(1.7\sqrt{\eta}\). Thus \(\rho\) matches no palette label in this high-aperture range.

## Exact directed cover of the remaining rectangle

Test \((T,s)\in[3/10,49/100]\times[0,1/5]\) by outward fixed-point interval arithmetic with denominator \(2^{55}\). The phase test checks the gap inequality and the available palette for the radial square. For each of the four old candidates \(q=RA_1^2\) that can exceed \(n_3\), put \(V=A_1-A_0\), \(m=|V|^2\), \(t=(1+m-q)/(2m)\). The unique oriented generator is
\[
 R=A_0+tV+\sqrt{1/m-t^2}\,V^\perp,\qquad V^\perp=(-V_y,V_x).
\]
The nonnegative sign is forced by \(V_x,V_y>0\), \(x<C\), and \(y>0\), which imply \(V\times(R-A_0)>0\). A possible zero denominator is conservatively passed to subdivision, not rejected.

The point checks enforce the coordinate and ray inequalities, the \(OR,RQ,RP\) constraints, and membership of these three nonunit squares and the other two nonhost arc squares in the seven-label palette. The upper witness's arc list is strictly decreasing, so \(RA_1>RA_2>RA_3\); the comparisons with \(QA_2,QA_3\) are also enforced. All membership tests use interval intersection and may keep overestimates. Each cell is rejected only if the phase fails or every remaining old tag's oriented generator fails; otherwise both split children are tested, including their common boundary. Square roots and all divisions are rounded outward using integer operations; there is no floating-point test. The verified cover has 595 visits, depth 14, 170 phase rejects and 128 leaf rejects, with no unresolved cell. Therefore no required leaf \(R\) exists.

**Replay.** Run the paired Node verifier and compare stdout to its exact receipt.
