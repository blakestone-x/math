# Mixed minima form a matching on a retained seven-vertex diameter path (2854)

Normalize the two largest realized distances of a finite set of distinct planar sites to \(D>1\) and one. Write \(m\) for the minimum and \(w=\sqrt{D^2-1/4}-\sqrt3/2\). An active vertex has a diameter mate, and a mixed minimum joins an active to a diameter-isolate. Suppose the original diameter graph apart from isolates is one tree whose retained extreme-mate path has exactly seven vertices. Only strictly intermediate true leaves are suppressed to describe the path; all pairs and lengths below are original.

**Theorem.** If \(D\ge16/15\) and \(m<w\), the original mixed minimum pairs form a matching, including those meeting isolates with no unit partner. No restriction on cuts, original population or number of lengths is imposed.

This extends the matching conclusion of [2849][long] to retained order seven, not to shorter paths. It is not an assertion that the minimum is rare or that the whole order-21 configuration is closed. In the order-21 connected common-minimum regime \(m>w/\sqrt2\) of [2793][normal], a failure with retained order seven must satisfy this matching conclusion: the original \(q=m>1/13\), \(m<w\) and \(D^2-1=w^2+\sqrt3w\) give \(D>16/15\).

## 1. The exact connected seven-vertex scale

Use the original rolling order of [2265, §§1–2][word] before its separate minimum-gap condition. The positively swept angles \(x_1,\ldots,x_5\) are between actual consecutive retained diameter directions, oriented by alternating path signs; each retained angle includes all intermediate original raw angles of its fan. Each is less than \(\pi/3\) by the strict retained seam span. Exactly as in the original path argument [2849 §1][long], exchanging heads in the terminal angular gap gives the debit \(2\psi\), \(\psi=\arccos(1/D)\), and actual crossing diameters at a three-edge subpath give \(x_j x_{j+1}\ge\tau^2\), \(\tau=\arccos((D+1)/(2D))\), by Ptolemy and log-sine concavity. These are local proof inputs, not applications of the longer-path theorem. Thus
\[
                     x_1+\cdots+x_5+2\psi\le\pi.
\]
Multiply the four adjacent product inequalities with weights \(2/3,1/3,1/3,2/3\). Every odd index receives total weight \(2/3\) and every even index total weight one, so the geometric means \(G_{\rm odd},G_{\rm even}\) of the two parities satisfy \(G_{\rm odd}G_{\rm even}\ge\tau^2\). AM–GM yields
\[
                         \sqrt{24}\,\tau+2\psi\le\pi.            \tag{1}
\]
At \(D=1.194\), the rational cosine lower bounds give \(\tau>.4058,\ \psi>.578\) and \(\sqrt{24}>4.898\), so the left side would exceed \(22/7\). Both terms are increasing in \(D\); hence \(D<1.194\), and \(m<w<.219\). In particular \(2m<D\).

## 2. Actual partial spokes and the leftover budget

By [2809][shared], each active meets at most one mixed minimum. If an isolate \(Q\) meets two, the distance bound \(2m<D\) forces the true-leaf configuration \(X_1,T_1,T_2,X_2\), with \(QX_i=m\) and this sequence an actual three-edge diameter path. Its two mates \(T_i\) are consecutive retained internal pivots, since they are nonleaves and joined by a diameter. Put \(Q=0\), \(r_i=|T_i|\). By inactivity and the original diameter contacts, \(1\ge r_i\ge D-m>D-w\); also \(m\ge D-1\). For the minor angle \(\alpha\) between the two \(T_i\) rays,
\[
 D^2=(r_1-r_2)^2+4r_1r_2\sin^2(\alpha/2)
 \quad\Longrightarrow\quad
 \alpha<2\arcsin\frac{D}{2(D-w)}.
\]
Define \(\varepsilon_i\) as the angle of \(-X_i\) from \(T_i\). Since \(r_i\le1\), the cosine rule gives
\[
 \cos\varepsilon_i=
 \frac{D^2-r_i^2-m^2}{2r_i m}
 \ge\frac{D^2-1-m^2}{2m}>\sqrt3/2.
\]
The leaf-to-mate vector \(T_i-X_i\) therefore has angle \(\eta_i\) from \(T_i\) with \(\sin\eta_i=(m/D)\sin\varepsilon_i\) and \(|\eta_i|<\arcsin(w/(2D))\). The two outer directions in the oriented diameter word are proportional to \(T_1-X_1\) and \(X_2-T_2\) with a common sign; first and third path edges have the same alternating sign, so precisely one vector is opposite its leaf-to-mate direction. Each of the two actual positive partial turns lies in the corresponding retained fan: the edge \(T_1T_2\) is a retained extreme at each pivot and each \(T_iX_i\) lies in that pivot's original fan. The two partial angles therefore spend jointly more than
\[
     \pi-2\arcsin\frac{D}{2(D-w)}-2\arcsin\frac{w}{2D}.         \tag{2}
\]
This proof of the orientation and partial sweep applies to either retained or suppressed \(X_i\). No amount of angular width outside the partial turns was counted in (2).

After deleting the two charged neighboring turns from the list of five, there are three positions in at most two intervals; at least two form an adjacent pair. That pair costs at least \(2\tau\), and the remaining angle costs at least \(2\arcsin(m/(2D))>m/D\ge(D-1)/D\). This last inequality follows from the actual retained mates on their pivot's \(D\)-circle. Add also the wrap \(2\psi\), disjoint from all turns.

## 3. Rational interval check

The ratio \(w/D\) increases with \(D\), since \(w\) increases and \((D/w)^2=1+\sqrt3/w+1/w^2\) decreases. Hence upper bounds for the two angular losses in (2) come from right endpoints; lower bounds for \(\tau,\psi,(D-1)/D\) come from left endpoints. Let \(A\) bound the first loss and \(E\) bound a single copy of the second half-angle, and let \(T,P,H\) be lower bounds for \(\tau,\psi,(D-1)/D\). All table values are exact rationals:
\[
\begin{array}{c|c|c|c|c|c|c}
D\ \text{band}&w\ \text{at right, upper}&A&E&T&P&H\\ \hline
[16/15,1.08]&.092&1.157&.043&.25&.355&1/16\\
[1.08,1.12]&.137&1.213&.062&.272&.387&.074\\
[1.12,1.194]&.219&1.320&.093&.328&.467&.107
\end{array}
\]
The \(w\) bounds follow from its defining quadratic. Use the sine lower polynomials through degree seven for \(A/2\) and degree three for \(E\); the comparison arguments at right endpoint \(R\) with \(w<U\) are \(R/(2(R-U))\) and \(U/(2R)\). The cosine lower polynomial through degree six suffices for \(T,P\). The three exact lower costs \(3.14-A-2E+2T+2P+H\) are \(3.1695,3.195,3.331\), each greater than \(22/7\). They contradict the actual half-period budget. This completes the matching proof.

Run \(\texttt{python3 -IB verify.py}\) and compare [replay.txt](replay.txt) for the scalar rational checks and all adjacent-pair placements. The proof is analytic and has no geometric search.

[word]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[shared]: https://github.com/blakestone-x/math/blob/e5d1c0af1c9e3343d59a7c9e1ac34e1c38b07d87/Erdos-132-convex-lattice/shared-mixed-minimum-p4-2809/theorem.md
[normal]: https://github.com/blakestone-x/math/blob/b1fb7a55243b636c58522271b1115691ac9feabb/Erdos-132-convex-lattice/connected-short-rank-band-2793/theorem.md
[long]: https://github.com/blakestone-x/math/blob/21566dda63a1ea2a9e77cf4dfeb414da819c5d4a/Erdos-132-convex-lattice/connected-long-mixed-matching-2849/theorem.md
