# Mixed minima form a matching in long connected diameter trees (2849)

Normalize the two largest realized distances of a finite set of distinct planar sites to \(D>1\) and one. Let \(m\) be the minimum, \(\sigma=D-1\), and \(w=\sqrt{D^2-1/4}-\sqrt3/2\), so \(D^2-1=w^2+\sqrt3w\). An active site has a diameter mate, and a mixed minimum joins an active site to a diameter-isolate. The retained path of the original connected diameter tree suppresses only strictly intermediate original diameter mates, each a true leaf.

**Matching lemma.** Suppose that the original diameter graph, apart from isolates, is one tree and its retained path has at least eight vertices. If \(D\ge16/15\) and \(m<w\), every site is incident to at most one mixed minimum. There is no palette, population, support or cut condition in this lemma.

**Order-21 application.** In a failure of two rare distances on 21 planar sites with one active diameter component, a retained path of order at least eight, and \(m>w/\sqrt2\), all original mixed minima form a matching, including those meeting unsupported isolates. This is a necessary constraint on the scoped failure, not its exclusion. In particular there is no general order-21 conclusion.

## 1. The connected upper scale and paired-turn budget

Use the original rolling order of [2265 §§1–2][word] before its separate minimum-gap condition. Write the retained path \(P_0,\ldots,P_{r-1}\) in path order. The directions \(V_k=(-1)^k(P_{k+1}-P_k)/D\) have positive consecutive full turns \(x_1,\ldots,x_{r-2}\) in a forward half-period, after reflection if needed. Each \(x_j\) is the angle between the two actual extreme mate rays at \(P_j\), and includes its original raw turns when the fan has intermediate true leaves. The span at every such pivot is strictly below one as in [2265 §1][word]; the individual turns are therefore below \(\pi/3\). The two closing legs are nondiameters in the original induced retained path. Exchanging heads of the last direction and the reversal of the first shows that their wrap is at least \(2\psi\), where \(\psi=\arccos(1/D)\). Equivalently \(D(V_0-V_{r-2})\) is the sum of the two closing-leg vectors, each of length at most one; comparison with \(2D\sin((\sum x_j)/2)\) proves
\[
                    \sum_j x_j+2\psi\le\pi.                   \tag{1}
\]
Neither step uses the absence of cuts.

Every adjacent retained turn pair satisfies \(x_jx_{j+1}\ge\tau^2\), where \(\tau=\arccos((D+1)/(2D))\). Indeed the first and third oriented diameter vectors of their three-edge retained subpath have relative angle \(x_j+x_{j+1}\). Exchanging heads in their sum gives the middle diameter and the chord between the path endpoints. That chord cannot be a diameter by acyclicity and is at most one. Thus \(2D\cos((x_j+x_{j+1})/2)\le D+1\). More precisely the same original subpath by Ptolemy, with the two outer edges as crossing diagonals, gives \(\sin(x_j/2)\sin(x_{j+1}/2)\ge (1-D^{-1})/4=\sin^2(\tau/2)\). Concavity of \(\log\sin(e^t)\) on this band (its derivative \(e^t\cot(e^t)\) strictly decreases) gives the product bound.

There are at least six turns, so three disjoint adjacent pairs give \(6\tau+2\psi\le\pi\). At \(D=1143/1000\) alternating cosine lower bounds give \(\tau>711/2000\) and \(\psi>1011/2000\); their resulting sum exceeds \(3.144>22/7\). Both inverse-cosine terms increase with \(D\). We obtain
\[
       16/15\le D<1.143,\qquad  m<w<.162,\qquad D-w>.981>.98.       \tag{2}
\]
For the last inequality the function \(D-w\) decreases, and the bound \(w<.162\) holds even at \(D=1.143\). In this scale \(2m<D\). Also \(\tau>1/4\) and \(\psi>71/200\) by the same cosine tests at \(D=16/15\).

## 2. What a shared isolate spends in the original word

By [2809][shared], at most one mixed minimum meets each active, and if an isolate \(Q\) has two active minimum neighbors then they are true leaves \(X_1,X_2\) with distinct diameter mates \(T_1,T_2\) joined by a diameter. All four sites are distinct and give the original path \(X_1,T_1,T_2,X_2\). Both \(T_i\) are nonleaves and therefore retained; they are consecutive internal pivots of the retained path. Write their turn indices as \(j,j+1\) in the forward order, reversing the leaf names if needed.

Take \(Q\) as origin. Put \(r_i=QT_i\), and let \(\alpha\) be the minor angle between the vectors \(T_1,T_2\). Because \(Q\) is an isolate and \(QX_i=m\),
\[
           .98<D-m\le r_i\le1,\qquad
           D^2=(r_1-r_2)^2+4r_1r_2\sin^2(\alpha/2).
\]
Thus \(\alpha<5/4\): \(\sin(5/8)>1.143/(2\cdot.98)\). Write \(\varepsilon_i\) for the signed angle of \(-X_i\) relative to \(T_i\). The cosine rule at \(Q\) gives
\[
 \cos\varepsilon_i=\frac{D^2-r_i^2-m^2}{2r_i m}
 \ge \frac{D^2-1-m^2}{2m}>\sqrt3/2 ,
\]
where the expression decreases for positive \(r_i\), and the last inequality uses \(m<w\). The directed diameter vector \(T_i-X_i\) therefore differs from \(T_i\) by a signed angle \(\eta_i\) in \((-\pi/2,\pi/2)\) with \(\sin\eta_i=(m/D)\sin\varepsilon_i\). Consequently \(|\eta_i|<.077\), since \(\sin(.077)>.162/(2(16/15))\). Let \(s\) be the ordinary minor angle between \(T_1-X_1\) and \(T_2-X_2\). The triangle inequality for angular separation gives \(s<1.25+2(.077)\).

The two directions in the original oriented diameter list are proportional to \(T_1-X_1\) and \(X_2-T_2\), **not** both leaf-to-mate vectors: on the three-edge path the alternating orientation uses the same sign on its first and third path vectors, and all such signs may be reversed together. At each \(T_i\), the shared diameter \(T_1T_2\) is one retained extreme, and \(T_iX_i\) belongs to the original fan between that extreme and the other extreme. The two positively swept intervals from the first leaf spoke to the shared edge and from that edge to the second leaf spoke are thus subintervals of the two consecutive retained turns. Their combined sweep is below \(\pi\) by (1), so it is their minor angle \(\pi-s\). Hence their spend is strictly above
\[
                 3.14-1.25-2(.077)=1.736 .                    \tag{3}
\]
If either \(X_i\) was suppressed, between its spoke and the **other** retained extreme at \(T_i\) there is at least one positive original raw turn not included in this partial sweep. The two distinct extreme or intermediate original mates bounding that raw turn are at distance at least \(m\) on the pivot's \(D\)-circle, so its full angle is at least \(2\arcsin(m/(2D))>m/D\). The assumed shared isolate gives \(m\ge D-1\) by the triangle inequality through a mate. Therefore every such additional raw turn spends strictly more than \(1/16\). The additions at the two pivots are disjoint.

## 3. Exhaust the positions

If \(r\ge9\), removing the charged two consecutive turns from at least seven leaves a left and a right interval with total length at least five. They contain at least two disjoint adjacent pairs (the sum of the floors of their half-lengths). If \(r=8\) and \(j\) is odd, the remaining four positions likewise pair within their two even-length intervals. In either situation (1) would have left side greater than
\[
                   1.736+4(1/4)+2(71/200)>22/7,
\]
impossible.

At \(r=8\) with even \(j\), one has \(j=2\) or \(4\), so neither \(T_i\) is one of the terminal internal pivots \(P_1,P_6\). The only retained true leaves are \(P_0,P_7\); thus both \(X_i\) were suppressed. With \(a=x_j,\ b=x_{j+1}\), (3) and the two additional raw angles give \(a+b>1.736+2/16=1.861\). Pair \(a,b\) each with its immediate exterior neighbor in the perfect matching of all six turns in positions \((1,2),(3,4),(5,6)\). Their two exterior neighbors contribute at least \(\tau^2/a+\tau^2/b\ge4\tau^2/(a+b)\), and the last pair contributes at least \(2\tau\). Since \(z+(1/4)/z\) strictly increases for \(z\ge1.861\), the left side of (1) is greater than
\[
                1.861+\frac{1/4}{1.861}+\frac12+\frac{71}{100} >22/7.
\]
Again impossible. This proves the mixed-minimum matching, including all signs and raw-turn positions.

For the stated order-21 application, the failure is an original diameter forest by [2793][normal] and its antecedents; that same exact result gives a selected seam with true \(q=m>1/13\) when \(m>w/\sqrt2\), and \(\sigma<m<w\). Since \(p=w^2+\sqrt3w>1/169+\sqrt3/13>(16/15)^2-1\), the required scale holds. No other implication about the failure or the next rank is used.

The proof is analytic. Run \(\texttt{python3 -IB verify.py}\), comparing [replay.txt](replay.txt), for the rational inequalities and parity budget only.

[word]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[shared]: https://github.com/blakestone-x/math/blob/e5d1c0af1c9e3343d59a7c9e1ac34e1c38b07d87/Erdos-132-convex-lattice/shared-mixed-minimum-p4-2809/theorem.md
[normal]: https://github.com/blakestone-x/math/blob/b1fb7a55243b636c58522271b1115691ac9feabb/Erdos-132-convex-lattice/connected-short-rank-band-2793/theorem.md
