# Seven-hue mono diameter with affine intercept one: arbitrary dyadic ramification

**Theorem.** Take a finite extension of \(\mathbb Q_2\) with residue field \(E=\mathbb F_{64}\), with **no restriction on its absolute ramification index**. Suppose the exact split coordinates of 17 real planar points have been normalized integrally so that the normalized squared distances are products of coordinate differences, and all 136 pair products have nonzero residue. Suppose seven active nonzero hues affinely span \(E\) over \(\mathbb F_2\), at most eight actual squared distances occur, no four real points are collinear, and no seven real points are concyclic. Let the actual diameter have a mono hue \(d\) and at most ten occurrences. Then the singleton indicator of \(d\) on the palette cannot extend to an affine function \(f:E\to\mathbb F_2\) with \(f(0)=1\).

In the seven-hue affine-basis setting the indicator condition is equivalent to the mono diameter hue lying in the unique nonzero odd relation \(C\). For the Erdős #132 counterexample the geometric premises follow from the pinned [four-collinear classification](https://github.com/blakestone-x/math/blob/62fe746912a22d3951d8927a5a99a4d487a054fc/Erdos-132-grid/four-collinear-complete.md), the pinned [seven-circle theorem and eight-circle consequence](https://github.com/blakestone-x/math/blob/dee58f32a599b9917b06b58478c3fa94128c4b78/Erdos-132-grid/seven-circle-complete.md), and the 18 occurrences required of each of the seven actual shorter distances. The conclusion is only for the stated split all-root branch; it does not assert that every ramified ratio field has split normalized coordinates, nor does it cover mixed diameter or intercept zero.

## Rank, cap two, and three radical steps

Use the pinned [diameter indicator rank theorem](https://github.com/blakestone-x/math/blob/0fa95cef1114f2d59c56cff44cf757c6ca4a2eb4/Erdos-132-convex-lattice/erdos132-f64-diameter-affine-indicator.md) and [three-per-step refinement](https://github.com/blakestone-x/math/blob/0fa95cef1114f2d59c56cff44cf757c6ca4a2eb4/Erdos-132-convex-lattice/erdos132-f64-diameter-three-per-step.md). These geometric and binary results are independent of absolute ramification. The latter excludes nullities \(k=5,6\), so \(k\in\{7,8\}\), where \(k=\operatorname{nullity}(I+A_D)\) over \(\mathbb F_2\). Single-edge diameter components will be called dimers. There are at least \(\lceil(3k-10)/2\rceil\) dimers, and their nonzero digit steps lie in a binary radical of dimension at most two.

In fact at most two dimers can share one step. The three-per-step geometry says any same-step triple has projective direction separations \(\pi/3\). Orient its equal-length diameter vectors \(B_i-A_i\) at angles \(0,2\pi/3,4\pi/3\) up to a common rotation. Then
\[
                            (B_1-A_1)+(B_2-A_2)+(B_3-A_3)=0.
\]
The exact normalized split coordinates preserve the displayed integer vector relation: the original number-field frame, split linear change and separate coordinate scalings preserve zero, and the common translation cancels. Its reduction is \(w+w+w=w\ne0\) for the common digit step \(w\), contradiction. Thus \(k=7\), exactly six dimers occur, and all three nonzero radical steps \(w_1,w_2,w_3\) occur twice. In particular \(q(w_i)=d,\ w_1+w_2+w_3=0\), so for \(i\ne j\) the untraced polar form gives
\[
      \beta(w_i,w_j)=d,\qquad q(x,y)=xy,\quad
      \beta((x,y),(x',y'))=xy'+x'y.
\]

## Local split pairs without dividing integral coordinates by 2

A same-step block of two dimers consists of four digit sites \(a+\langle w,z\rangle_{\mathbb F_2}\), with the two cross steps \(z,z+w\). The pinned [seven-hue rectangle-splitting lemma](https://github.com/blakestone-x/math/blob/0fa95cef1114f2d59c56cff44cf757c6ca4a2eb4/Erdos-132-convex-lattice/erdos132-f64-seven-hue-rectangle-splitting.md) forces at least one cross opposite pair to split into the two actual distances of the unique mixed hue, say \(\mu\). Choose \(z\) to be such a split step, so \(q(z)=\mu\ne0,d\). We show that either
\[
                    \beta(w,z)=0\quad\hbox{or}\quad \beta(w,z)=d
\]
according as the block has one or two split opposite pairs.

**One split.** Write the original endpoints \(A,B\) and \(C,D\), choosing their orders so \(\alpha=A-C\) and \(\alpha'=B-D\) give the split pair. Set \(T=A-B,\ V'=\alpha-\alpha'\), and \(U'=2T-V'\). With real midpoint difference \(\delta\), the cross pairs are \(\delta\pm V'/2\) and \(\delta\pm U'/2\). Equality of the second pair implies \(\delta\perp U'\), and equality of the two real diameter lengths gives \(V'\perp U'\). The exact \(U'\ne0\) since these disjoint diameter segments cross properly and hence are nonparallel. Thus \(\alpha,\alpha'\) are real parallel. This determinant-zero relation is preserved in exact split coordinates, so write \(\alpha'=\ell\alpha\) there. Both are unit in each coordinate and their digits are the same nonzero \(z\), so \(\ell\) is a unit reducing to 1. Their lengths differ, so \(1-\ell\ne0\).

Use the exact split polar identity \(\beta(V',U')=0\) from equal diameter lengths. Substituting \(V'=(1-\ell)\alpha\) and \(U'=2T-(1-\ell)\alpha\), the identity gives
\[
                        \beta(\alpha,T)=(1-\ell)q(\alpha).
\]
The cancellations of \(1-\ell\) and of 2 take place in the characteristic-zero field; no half-vector is assumed integral. Both \(\alpha\) and \(T\) are integral, and \(1-\ell\) reduces to zero. This proves \(\beta(z,w)=0\). Hence \(z\) and \(w\) lie on one \(E\)-line, since the split polar orthogonal line of a nonzero \(w\) is \(Ew\). Their three opposite hues are \(d,\mu,d+\mu\), using homogeneity \(q(cw)=c^2q(w)\), and they are distinct. Therefore \(C=\{d,\mu,d+\mu\}\) if any block is one-split.

**Two splits.** Use the real half-chords \(v_i,v_j\), put \(U=v_i+v_j,\ V=v_i-v_j\), and let \(\delta\) be the midpoint difference. Both opposite cross pairs have the same unordered actual squared lengths. Their mean squared lengths force \(|U|=|V|\), so the two diameter directions are perpendicular. Their squared-length gap magnitudes give \(|\delta\cdot U|=|\delta\cdot V|\), which implies \((\delta\cdot v_i)(\delta\cdot v_j)=0\). Thus \(\delta\) is parallel to one of the two perpendicular diameters. Relabel the dimers so it is parallel to the first.

Normalize the two exact split coordinates by the corresponding unit components of the first diameter vector. Then the first exact diameter vector is \((1,1)\), the second is \((\iota,-\iota)\), and equality of their metric values gives \(\iota^2=-1\). Here \(\iota\) is a unit and reduces to 1. The parallel midpoint difference is \((s,s)\). The cross vector \(\delta+U\) has coordinates
\[
                   \big(s+(1+\iota)/2,\ s+(1-\iota)/2\big).
\]
This vector is integral in both coordinates because it is an actual point difference, regardless of the valuations of its summands. The coordinate difference is \(\iota\), so its residue \((u,v)\) satisfies \(u+v=1\). Against the normalized diameter digit vector \((1,1)\) the residue polar value is 1. Undoing the unit scaling multiplies the polar value by \(d\), proving \(\beta(z,w)=d\). This calculation allows arbitrary ramification. In particular, if the completion does not contain \(\iota\) the two-split type cannot occur, but no such restriction is needed.

In a two-split block the three opposite hues are \(d,\mu,\mu\). For any digit site, the sum of its four hues to the block is independent of that site: polarization cancels against the zero sum of the four anchors, and four copies of its own \(q\) cancel. At an anchor that hue sum is \(d\), so the even parity support of the four hues at any outsider is \(C\triangle\{d\}=C\setminus\{d\}\), using the unique kernel relation. It cannot have size six because there are only four edges. If it had size four, each outsider would use those four hues exactly once. With at most one mixed hue, the sum of the four **actual squared distances** would have at most two values. For anchor centroid \(g\), the sum is \(4|p-g|^2+\sum_{\text{anchors }a}|a-g|^2\), so the thirteen outsiders would lie on at most two concentric circles (allowing a zero-radius singleton), one containing at least seven points. This contradicts the explicit circle hypothesis. Thus \(|C|=3\), as in the pinned [general odd-circuit parity lemma](https://github.com/blakestone-x/math/blob/0fa95cef1114f2d59c56cff44cf757c6ca4a2eb4/Erdos-132-convex-lattice/erdos132-f64-seven-hue-odd-circuit-parity.md). Thus in every putative configuration the unique odd relation must have weight three, whether the blocks are one-split, two-split, or a mixture.

## Two blocks cannot have disjoint digit sites

Take any two blocks using distinct steps \(w_1,w_2\). These form an \(E\)-basis because \(\beta(w_1,w_2)=d\ne0\). In their basis, the second generators have the form
\[
              z_1=(a,\varepsilon),\quad z_2=(\varepsilon',b),
                  \qquad \varepsilon,\varepsilon'\in\{0,1\},
                  \quad a,b\notin\mathbb F_2.
\]
Indeed, each transverse coefficient is 0 or 1 by the local polar calculation. If the other coefficient also lay in \(\mathbb F_2\), its \(q\)-value would be either 0 or \(d\) (the latter on each of the three nonzero radical vectors), not \(\mu\).

Write the displacement of the two base sites as \(xw_1+yw_2\). Choose one of the two dimers in each block, with base difference obtained by adding either 0 or \(z_1\) and either 0 or \(z_2\). For the resulting \((x',y')\), the cross edge hues divided by \(d\) are
\[
                 Q,\quad Q+y'+1,\quad Q+x'+1,\quad Q+x'+y'+1,
                    \qquad Q=x'^2+x'y'+y'^2 .
\]
The four hues before division sum to \(d\). Their parity support is therefore the even set \(C\triangle\{d\}\), of size two. In particular some two of the four are equal. Equating the entries shows this happens exactly when \(x'\in\mathbb F_2\), \(y'\in\mathbb F_2\), or \(x'+y'\in\mathbb F_2\).

Pass to the additive quotient \(E/\mathbb F_2\). The four shifts now vary \([x]\) by \(0,[a]\) and \([y]\) independently by \(0,[b]\). For every such pair of values one is zero or they agree. If \([x]\notin\{0,[a]\}\), the two different nonzero possibilities for it would both have to equal a nonzero possibility for \([y]\), impossible. Thus \(x\in\langle1,a\rangle_{\mathbb F_2}\), and symmetrically \(y\in\langle1,b\rangle_{\mathbb F_2}\). But this coordinate rectangle equals the sum of the two block direction spaces: \(w_1,w_2\) remove the transverse bits \(\varepsilon,\varepsilon'\) in \(z_1,z_2\). The base displacement belongs to that sum, so the two affine digit blocks intersect. They consist of disjoint real sites, and all-root reductions have distinct digits. This contradiction proves the arbitrary-ramification theorem.