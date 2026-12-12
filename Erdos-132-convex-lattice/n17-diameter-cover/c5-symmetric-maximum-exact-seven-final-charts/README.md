# The remaining exactly-seven fixed-palette phases are impossible

Let a planar set have at least 17 points, diameter one, and at most eight distances. Suppose its diameter graph is subcubic with vertex-cover number at least four and has a symmetric nonregular five-cycle in the maximum fixed-deficit half. Then its fixed leaf together with the trunk cannot measure exactly seven distances.

We use the [six functional phase charts](../c5-symmetric-maximum-eight-fixed-phase-charts.md). The fixed leaf \(L\) is nonaxial, reflected to positive ordinate. The phase identities leave just \(S_-=D_c,\ S_-=H_-,\ H_-=D_0,\ H_+=D_0\) with exactly seven labels. The [previous \(H_-=D_0\) proof](../c5-symmetric-maximum-exact-seven-hminus-dzero/README.md) settles that chart. This supplement treats the other three, numbered 2, 3, and 7 in the eight-row chart table (zero based). The assumptions of the previous result, including the 17-point bound, are unchanged.

## 1. The compact intervals and a regularized spoke stub

Use the [finite angles and point-extension construction](../c5-symmetric-maximum-exact-seven-hminus-dzero/README.md) of the previous chart. At least one of \((X_1,X_4),(X_1,X_2),(X_4,X_3)\) is a pair of leaf hosts. Since the fixed palette has seven labels, each additional leaf either has one known spoke gap, with its complementary gap determined, or is axial. Generate these exact angle pairs at each host, test the two leaves and all eight references against the one-new-length budget, and complete by circle intersections when the eighth label is measured. The complete-palette box bounds from the previous result use no assumptions about the new label other than strict positivity.

There is an additional comparison near a leaf coinciding with a spoke endpoint. If the leaf is \(G\) at host \(Y\), let \(P\) be either spoke endpoint, \(E=P-Y\) its unit vector, and \(O\) the quarter-turn into the host arc from that endpoint. Write \(u\) for the angle from \(E\) to \(G-Y\), \(v=\sin u/(1+\cos u)\). If \(PZ\) is the other trunk diameter edge from \(P\) (so \(Z\ne Y\)), then
\[
 |G-Z|^2-1=2\sin u\,[(O-vE)\cdot(P-Z)+v].
\]
In a certified candidate box, \(|G-P|^2\) may be strictly below every fixed label, while \(|G-Z|^2\) is above all fixed labels except 1. In that case the two squares are both new and distinct as soon as the displayed bracket is strictly negative. Positivity of \(\sin u\) is part of the actual open spoke arc; the bracket comparison is valid even when \(u\) approaches zero. This rejects the near-coincident ghosts at compact double-phase collisions without declaring an entire enclosing cell to be the exact coincidence.

Use the compact intervals \([.31,.49999]\) for rows 2 and 3, and \([T_*,.49999]\) for row 7 (closed outward endpoints). The exact directed covers give **1409 cells at depth 22**, **3989 at depth 19**, and **5325 at depth 25**, respectively, with zero unresolved.

## 2. The regular and singular endpoint shells

On \(T_*\le T\le .31\), rows 2 and 3 are excluded by the third-order jet method of the earlier chart proof: each retained analytic distance has an exact Taylor jet at \(T_*\) and a directed interval jet throughout the shell. The constant field is \(\mathbb{Q}(c_*)\), \(c_*=\cos(\pi/10)\), \(16c_*^4-20c_*^2+5=0\). The correct fixed-leaf branch specializes to \(X_1\) and the other is out of the open arc on the certified shell. The known label \(H_+\) lies above \(D_c\) in the shell and cannot be used as a middle-site gap; this inequality is explicitly checked. Both rows leave no possible supporting leaf pair even without the point-count completion.

For the upper shell of all three rows use \(w\in[0,1/200]\) as independent variable, so \(k=\sqrt{1-w^2}\), \(T=k-1/2\). This overlaps the compact interval because \(T\ge.49999\) implies \(w^2\le.0000199999<1/200^2\). All required angular and geometric entries have smooth factored formulas at \(w=0\). Their exact fourth-order jets are computed in \(\mathbb{Q}(c)\), \(c=\sqrt3/2\), \(4c^2-3=0\); the interval jets use the same convolution recurrences. To certify a strict sign of a distance difference, use disjoint enclosures or an interval derivative of order \(j\) with strict sign after checking that every exact Taylor coefficient of lower order is zero at the shell basepoint. This is Taylor's theorem on \(w>0\), not a computed sign at \(w=0\). Exact evaluation of each supplied radical seed checks the square identity in the coefficient field; the seeds have the indicated positive values.

Here are the upper-shell formulas that avoid division by a vanishing angle. Put \(R=w/(1+k)\), \(U=(1-D_c)/w=2C-R(1+2k)\), \(J=(1-D_0)/w=4kR\). The right-hand expressions are used throughout. Let \(u=\theta-\phi\) for the fixed leaf. In row 2 one has \(u=2\theta-\gamma\), since \(S_-=D_c\). For \(A_c=\cos(2\theta), A_s=\sin(2\theta), C_g=\cos\gamma,S_g=\sin\gamma\), exact conjugate multiplication and rationalizing a sine difference give
\[
 \frac{\sin u}{w}=\frac{U-J}{2}\left[A_s+
                 \frac{A_c(C_g+A_c)}{A_s+S_g}\right].
\]
In row 7, \(H_+=D_0\); the fixed-leaf distance to the \(X_2\) spoke endpoint of \(X_1\) gives instead
\[
 \frac{\sin u}{w}=\frac{2k w/(1+k)}{\sin\gamma-\tan(u/2)(1-\cos\gamma)}.
\]
Then \(D=(L-X_1)/w=(\sin u/w)(T-vC,-C-vT)\), \(v=\tan(u/2)\). Consequently the sine of the \(H_-\)-label chord angle is
\[
   w\,\sqrt{|(1,-R)+D|^2(1-H_-/4)}.
\]
The normalized radical roots at \(w=0\) in rows 2 and 7 are \(\sqrt3\) and 1 respectively, so no zero-root derivative is required. Row 3 has \(L\to(1,0)\) and its \(H\)-squares have nonzero chord sines at the endpoint. For the other polar phases use unit-pair products for \(S_\pm\); the minimum half angle has cosine \(\sqrt{(1+k)/2}\) and sine \(w/(2\sqrt{(1+k)/2})\). Gamma half angles have sine \(\sqrt{D_c}/2\) and cosine \(\sqrt{1-D_c/4}\). Each fixed-leaf chart branch used at the upper endpoint is uniquely retained by the open arc on the certified box. In row 2 the possible \(H_+\) gap is excluded by the verified inequality \(H_+>D_c\).

A short additional guard at the upper end of row 7 excludes the favored middle host \(X_1\). In this row the test certifies
\[
 \frac{S_--D_c}{w}=2U-J-2(L_x+RL_y)>0
\]
from \(H_+=D_0\) and \(H_+-S_-=w[2(L_x+RL_y)-U]\). All three other possible known gap squares \(B,S_+,H_-\) satisfy \(4d<D_c\). Thus the two gaps at \(X_1\) cannot both be old, since their two chord lengths would sum to less than the chord for \(\gamma\). A new gap lies below \(D_c\). But for the leaf \(G\) at \(X_1\) the square \(G-L\) lies strictly between \(H_+=D_0\) and 1 (by monotonicity along its spoke arc, as in the [full-palette corner proof](../c5-symmetric-maximum-fixed-leaf-full-palette-middle/README.md)). The latter square is a second, different new level. So only the pair \((X_4,X_3)\) needs testing in this endpoint strip. The exact upper jets, with this guard, leave zero candidate pairs in all three rows.

## Replay and conclusion

Run `node verify.js | diff -u replay.txt -` with the digest-pinned arithmetic reference `../d4-symmetric-short-middle/verify.js`. The first two rows of output are the regular shells; the next three are the upper shells; the final three are the compact covers. Every interval covers its full real cell using denominator \(2^{55}\); every exact jet coefficient is rational in the displayed field basis.

Combining this with the seven-label \(H_-=D_0\) result and the prior axial, minimum-site and complete-palette exclusions, a remaining symmetric maximum-half counterexample must have a nonaxial fixed leaf, at most one minimum site leafed, and **at most six** measured labels on the trunk plus fixed leaf. That residual, the other symmetric half, and the five-distinct-deficit shapes are outside this theorem.
