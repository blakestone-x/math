# Symmetric maximum-deficit C5: complete fixed-leaf palette excludes the two middle leaves

Let a planar set of diameter one have at least 17 points and at most eight distances. Suppose its diameter graph is subcubic and contains a symmetric nonregular trunk five-cycle in the maximum fixed-deficit half. If the trunk and a fixed-site leaf already measure all eight distances, then it is impossible that both middle-deficit sites support leaves.

Together with the [minimum-site leaf exclusion for this palette](../c5-symmetric-maximum-fixed-leaf-full-palette-minimum/README.md), this excludes the whole complete-fixed-leaf-palette branch under the additional hypothesis that the diameter vertex-cover number is at least four. Otherwise all minimum sites would be leafless and one middle site leafless, so the other middle site, the fixed site and the minimum site adjacent to the leafless middle site would cover all diameter edges. Equivalently the fixed and both middle sites must be leafed when neither minimum site is.

## 1. Full-palette angular reduction

Use the [symmetric coordinates](../c5-nonregular-shape-and-finite-support.md)
\[
 X_0=(0,0),\ X_1=(C,T),\ X_2=(h,-1/2),\ X_3=(h,1/2),\ X_4=(C,-T),
\]
with \(T_*=(\sqrt5-1)/4<T<1/2\), \(C=\sqrt{1-T^2}\), \(k=1/2+T\), \(w=\sqrt{1-k^2}\), \(h=C-w\). Write \(\theta=\arcsin T\), \(\beta=\arccos k\), \(\gamma\) for the middle deficit. The old squares are
\[
 B=1-2T < D_c=h^2+1/4 < D_0=4T^2<1,
 \qquad 0<\beta<\gamma<2\theta<\pi/3.
\]
By reflection \(L=(\cos\phi,\sin\phi)\) with \(0\le\phi<\theta\). The axial case cannot measure eight since it repeats two pairs of fixed-leaf squares, so \(\phi>0\). Its additional squares are \(S_+=2-2\cos(\theta-\phi)\), \(S_-=2-2\cos(\theta+\phi)\), and \(H_\pm=1+D_c-2h\cos\phi\pm\sin\phi\). The eight full labels are exactly these four squares and the four old ones.

For a leaf at \(X_1\) or \(X_4\), the two positive gap angles inside its spoke arc are \(\eta,\gamma-\eta\), with \(\eta\) measured from its \(X_0\) spoke. Each is a chord angle of one of the known labels strictly below \(D_c\). Thus test every pair drawn from \(B,S_+,S_-,H_+,H_-\). Recover each unit sine-cosine pair as \((1-d/2,\sqrt{1-(1-d/2)^2})\) from its square \(d\). The product of the two pairs must enclose the sine-cosine pair for \(\gamma\). For each order that can match, rotate the \(X_0\) spoke through the chosen angle \(\eta\) into the arc. This is counterclockwise at \(X_1\) and clockwise at \(X_4\). Require all measured squares among these two leaves and the other six references to be at most one and in the complete palette.

## 2. Exact finite completion

For any additional point, its squares \(a,b\) to \(X_0,L\) determine its components along and orthogonal to \(L\):
\[
 x=(1+a-b)/2,\qquad y=\pm\sqrt{a-x^2}.
\]
Thus at most 128 circle intersections need consideration. Reject if a square to one of the eight references misses the palette. The remaining points are enclosed in boxes; a group can be put in one box if its enclosing square-diameter is below the smallest possible palette value. Such a box contains at most one actual additional point. At most eight such boxes therefore imply at most 16 total points. When there is one separated short label, an alternative groups the eight references together with all remaining candidate boxes into boxes of squared diameter below every long value. Each can then contain at most three points, since all its internal nonzero distances must be that one length. Five boxes suffice for exclusion. These packing tests may fail on coarse cells without rejecting them.

There is a separate regular-limit guard when just one label is below .01 as a square, and every other square lies in \([.376966,.386966]\cup[.995,1.005]\). The one short distance forms complete equivalence classes (two short lengths span a square below .04, so any distinct endpoints lie at the same short length); each class has at most three points. Six representatives with only the two indicated bands are impossible. Of the \(2^6\) four-vertex band assignments, 21 have a twice-Gram determinant interval containing zero. Enumerating compatible prefixes up to relabeling the initial triangle gives counts \(4,6,5,0\) at sizes \(3,4,5,6\). The exact Gram test is in the verifier; the resulting bound is \(5\cdot3=15\).

## 3. The singular upper corner, with no missing phase

Near \(T=1/2,\phi=\theta\), put
\[
 e=1/2-T,\quad r=w/(1+k),\quad
 U=2C-r(1+2k)=\frac{1-D_c}{w},\quad J=4kr=\frac{1-D_0}{w},
 \quad u=\theta-\phi,\quad v=\tan(u/2),\quad \Delta=2\theta-\gamma.
\]
The ratios are evaluated using their continuous right-hand expressions at \(w=0\), not by dividing by \(w\). Use the corner test only when the outward box verifies \(\sin u<.05\), the three small squares \(B,S_+,H_-\) each satisfy \(4d<D_c\), and the two other squares \(S_-,H_+\) each exceed \(2-2\sqrt{1-D_c/4}\). Thus two small angles cannot add to \(\gamma\) by the chord triangle inequality, and two large angles cannot either, since each exceeds \(\gamma/2\).

In this half \(H_->B\) by the strict decrease of \(1+D_c-2h\cos\phi-\sin\phi\) to \(B\) at \(\phi=\theta\). Also
\[
 H_--S_+=B+2(L-X_1)\cdot(X_1-X_3)>0,
 \qquad H_+-S_-=w[2(L_x+rL_y)-U]>0.
\]
For the first, \(L_x-C\ge0,\ L_y-T\le0,\ X_1-X_3=(w,-e)\); for the second, \(L_x\ge C,\ L_y\ge0\) and \(U<2C\). The two large sources therefore have angles at least \(2\theta-u\), and their potential complementary angle is at most \(u-\Delta<u\). Among the three small angles, only \(\beta\) can be strictly less than \(u\) (the other two are \(u\) and a larger angle of \(H_-\)). Every leaf at a middle site must therefore have unordered gap angles \(\{\beta,\gamma-\beta\}\), and
\[
 u\ge\beta+\Delta,\qquad
 \Delta\ge(D_0-D_c)/2,\qquad
 \sin u/w\ \ge\ Z:=.99\,[1+(U-J)/2].
\]
Here \(\Delta\ge(D_0-D_c)/2\) follows from \(|(\cos x)'|\le1\), and \(\beta\ge \sin\beta=w\). The exact corner bound \(\sin u<.05\) with \(0<u<\pi/6\) gives \(u<.1\) and \(\sin u\ge .99u\) (for example, integrate \(\cos t\ge1-t^2/2\) up to \(u\)).

Consider now the leaf \(G\) at \(X_1\), the host closer to \(L\) along the fixed arc. Rotating within its spoke arc gives
\[
 g=|G-L|^2=1+2\sin u\,[v(1-\cos\eta)-\sin\eta],
 \qquad H_+<g<1 .
\]
The formula follows from \(L-X_1=\sin u(O+vE)\), where \(E=X_0-X_1\) is its \(X_0\) spoke and \(O\) is the quarter-turn into its arc. The bracket strictly decreases with \(\eta\in[0,\gamma]\) since \(v<.27,\ \sin\eta<\sqrt3/2,\ \cos\eta>1/2\). Its values at \(0,\gamma\) give the strict inequality. Since \(H_+\) is bigger than \(S_-,S_+,H_-,B\), this leaves only \(D_c,D_0\) as possible labels for \(g\).

If \(\eta=\beta\), then \((1-g)/w=2\sin u(1-vr)\). The interval check proves both \(2\sin u<U\) and \(2Z(1-vr)>4k/(1+k)\), giving \(D_c<g<D_0\). If \(\eta=\gamma-\beta\), the check proves \(2Z[\sin\eta-v(1-\cos\eta)]>U\), giving \(g<D_c\). Thus neither orientation has a label. This treats the upper corner without assuming any fixed relative rate for \(w,u\to0\).

## Replay and remaining cases

The exact box parameter is \(\tan(\phi/2)\in[0,.27]\), paired with \(T\) from \(T_*\) to \(1/2\). All bisections use outward arithmetic on denominator \(2^{55}\). The combined cover visits **4089 cells** at depth at most 24, with no unresolved cell. It includes the regular limit and the singular upper corner, but conclusions are only for the open nonregular physical half. Run `node verify.js | diff -u replay.txt -` with `../d4-symmetric-short-middle/verify.js` in place; the arithmetic source is digest-pinned.

Combining this result with the [minimum-site mirror-pair exclusions](../c5-symmetric-maximum-beta-axial-mirror-pair/README.md), [axial fixed-leaf exclusion](../c5-symmetric-maximum-fixed-leaf-axial/README.md), and [complete-palette minimum-site exclusion](../c5-symmetric-maximum-fixed-leaf-full-palette-minimum/README.md), any remaining symmetric maximum-half counterexample with \(\tau\ge4\) must have a **nonaxial fixed leaf**, at most one minimum site leafed, and must spend **at most seven distances** on the trunk plus fixed leaf. Trunks in the opposite half and five-distinct-deficit trunks are separate.
