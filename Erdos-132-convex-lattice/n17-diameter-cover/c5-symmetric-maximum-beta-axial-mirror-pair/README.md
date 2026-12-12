# Symmetric nonregular diameter pentagons: no axial minimum-site mirror pair

Let a planar set of diameter one determine at most eight distances. Suppose its diameter graph is subcubic with vertex-cover number at least four and has a symmetric nonregular five-cycle trunk in the **maximum fixed-deficit** half. Then its two minimum-deficit sites cannot both support axial diameter leaves. In combination with the [mate theorem](../c5-symmetric-maximum-beta-mirror-mates/README.md) and [nonaxial exclusion](../c5-symmetric-maximum-beta-nonaxial-mirror-pair/README.md), if the set has at least seventeen points, at least one of those two sites must be leafless.

## 1. What the axial pair measures

Use the host coordinates and the notation of the [shape reduction](../c5-nonregular-shape-and-finite-support.md). The fixed site is \(X_0\), the middle-deficit sites \(X_1,X_4\) have deficit \(\gamma\), and the minimum-deficit sites \(X_2,X_3\) have deficit \(\beta\). In particular
\[
 T_*=(\sqrt5-1)/4<T<1/2,\quad B=2-2\cos\beta<D_c=2-2\cos\gamma<D_0=4T^2<1.
\]
For an axial pair \(x=y=\beta/2\), the measure of the common short spoke gap is \(S=2-2\cos(\beta/2)\) as a square. The long values \(L(x),D_2=|M-N|^2\) are distinct and strictly above \(D_0\), by the final inequality in the mate theorem (also valid at \(x=\beta/2\)). The pair therefore measures at least the seven labels
\[
 \mathcal A=\{B,D_c,D_0,1,S,L(x),D_2\}.
\]
The same theorem shows \(D_c<R(x)<L(\beta-x)=L(x)<D_2<1\). So \(R(x)\) either equals \(D_0\) or is a new eighth label.

As in the nonaxial proof, there must be a middle-site leaf; otherwise \(X_0,X_2,X_3\) cover all diameter edges. Take its attachment to be \(X_1\) by reflecting. Let \(\eta\) be the angle of its direction counterclockwise from \(X_1X_0\) in the open spoke arc. Its two spoke gaps \(\eta,\gamma-\eta\) are both positive and strictly below \(\gamma\). The only corresponding angles among \(\mathcal A\) are \(\beta/2,\beta\).

* If \(R\ne D_0\), the palette is complete and the eighth square \(R>D_c\) supplies no further gap. Hence the two gaps are \((\beta/2,\beta)\) in either order or \((\beta,\beta)\); two \(\beta/2\)'s sum to \(\beta<\gamma\). This gives \(\gamma=3\beta/2\) or \(2\beta\).
* If \(R=D_0\) and one gap is known, fix it as \(e=\beta/2\) or \(\beta\). The other gap is \(\gamma-e\) and we add its square to the palette even if already present. Either can be \(\eta\). If neither gap is known, only one new label remains, so the gaps are equal: \(e=\eta=\gamma/2\). Again we add its square to the palette.

The resulting eight charts cover all cases, including an eighth label that is not needed by the middle leaf.

## 2. Directed verification

For the first branch, \(\gamma\) increases strictly with \(T\) and \(\beta\) decreases. The unique solutions of \(\gamma=3\beta/2\) and \(2\beta\) are bracketed by \(.39303749\pm2\cdot10^{-8}\) and \(.43040293\pm2\cdot10^{-8}\), respectively. The checker proves the endpoint signs of \(D_c-(2-2\cos(s\beta))\) for \(s=3/2,2\) using unit-pair products. Every order of the two gaps at either phase is tested throughout its entire bracket. We include \(R\) in the palette whether or not a box can formally contain an old-label coincidence; this is a harmless enlargement.

For the second branch use the whole closed interval from \(T_*\) to \(1/2\), including both boundary points. The identity, already factored in the mate theorem, is
\[
 \frac{R-D_0}{w}
 = w\left(\frac{6T+4}{3/2+T}+
    \frac{1}{2(1+p)(3/2+T)}\right)-2C+\frac{h}{p},
 \qquad p=\cos(\beta/2)>0.
\]
Only the continuous right-hand side is evaluated, and its exclusion of zero rejects the box in the open physical domain. This avoids division by \(w\to0\) at \(1/2\). The half-angle \(\sin(\beta/2)=w/(2p)\) and all other denominators stay regular. The angle \(\gamma-e\) in these charts is enclosed using complex products, not subtraction of inverse trigonometric evaluations; each physical gap is positive.

For each surviving chart box compute the middle-site leaf by rotating \(X_0-X_1\) through \(\eta\), adding \(X_1\), and enclose its squares to the five trunk points and the two minimum-site leaves. Each such square must be at most one and in the indicated at-most-eight palette. All eight boxes or subdivision covers terminate by certified disjointness, **104 cells** with maximum depth 6. Arithmetic is exact outward rounding with denominator \(2^{55}\); no interval is accepted by approximation.

## 3. Covered subproblem and limits

For a set of at least seventeen points, if the fixed site \(X_0\) is leafless, then \(\tau\ge4\) forces leaves at **both** minimum sites. Indeed if \(X_2\) is also leafless, the other three trunk vertices form a cover because \(X_0,X_2\) are nonadjacent in the diameter cycle, and the only exterior diameter edges are trunk leaves; the same argument holds for \(X_3\). Therefore the combined axial and nonaxial results exclude the symmetric maximum-fixed-deficit half whenever \(X_0\) is leafless. Any remaining seventeen-point case in this half has a leaf at \(X_0\), at least one middle-site leaf, and at most one minimum-site leaf.

This scope does not settle the opposite half or the five-distinct-deficit trunk. To replay, run `node verify.js | diff -u replay.txt -` with the digest-pinned arithmetic source `../d4-symmetric-short-middle/verify.js` in place.
