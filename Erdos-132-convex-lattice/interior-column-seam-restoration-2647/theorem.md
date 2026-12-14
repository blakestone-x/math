# Interior-column restoration for selected seams on a bare diameter path (2647)

Let \(S\) be \(n\) distinct planar sites whose diameter graph, apart from isolates, is the bare path \(P_1,\ldots,P_t\) on \(t\ge5\) vertices and a separate edge \(AB\). Normalize the first and second distances to \(D>1\) and \(1\); write \(d\) for the third, \(m\) for the minimum, and \(\mu\) for unordered pair multiplicity. A cut is a unit pair of diameter isolates. Assume at least one cut and the original low ratio
\[
                    \delta/m+m\le\sqrt3,\qquad \delta=1-d^2.
\]
Put \(p=D^2-1\). A selected seam is an isolate unit to the two diameter mates of a path pivot; delete every selected seam, keeping original distance names, and let \(j_s\) be their number. Let \(e\) be the number of selected seams at the two terminal pivots \(P_2,P_{t-1}\), so \(e\in\{0,1,2\}\) is counted from the original sites. Write \(\mu_-(d)\) for the retained count at the original \(d\), and \(n'=n-j_s\).

A surviving noncut single has exactly one active unit support. At each interior column \(P_u\), \(3\le u\le t-2\), let \(e_u\) be the number of these singles at its support, and \(q_u\) count their contacts at \(d\) to the two neighbors \(P_{u-2},P_{u+2}\). Define the genuine retained slack
\[
                    \Delta_{\rm int}
                       =\sum_{u=3}^{t-2}(1+e_u-q_u).
\]
These are the two ordinary inner cosine slots at a column with **no preset**; in particular each summand is nonnegative.

**Theorem (restoration interface).** Put
\[
 C=\left\lceil (j_s-e)/2\right\rceil .
\]
Then
\[
                 \mu(d)\le\mu_-(d)+j_s+\Delta_{\rm int}-C.       \tag{1}
\]
If also \(\delta\le p/\sqrt3\), one can replace \(C\) by \(j_s-e\) in (1). Consequently any retained estimate of the form
\[
                 \mu_-(d)\le n'+B_0-\Delta_{\rm int}
\]
with these same interior slots still unspent gives \(\mu(d)\le n+B_0-C\). It is enough that \(B_0\le C\) to prove rarity of \(d\), with **no path-length threshold** beyond \(t\ge5\). An estimate not reserving this actual slack is not by itself an input to the interface.

This is an original-set restoration estimate, not a general theorem that supplies the retained bound. It does not assume a pin, a positive unit surplus, a fixed number of cut components, or a palette bound. The terminal seam sites counted by \(e\) are not claimed to have zero \(d\)-degree.

## 1. Local contacts and the actual slots

If there is no selected seam, the inequality is immediate. Otherwise put \(w=\sqrt{D^2-1/4}-\sqrt3/2\). The original one-or-two occupied bare-path geometry of [2597 §1][delete] gives
\[
       D\le2/\sqrt3,\quad D\le\sqrt2\,d,\quad
       m<w,\quad \delta\le p-2w^2.
\]
Its scale, seam degree bound, and choice of unit witnesses are local facts before the sign of the retained surplus comes into play. The original unit neighbors of an active \(U\) form a set of diameter strictly below one, by the cut-open rows and the absence of adjacent active unit supports at separation one. If \(m\le UT\le1\), at most one is at \(d\) from \(T\), since two circle intersections would be separated by at least one under \(\delta/UT+UT\le\sqrt3\). Every \(d\)-neighbor of a selected seam is unit to its pivot by the original seam flank and height comparisons of that section. The seam is inward, has radius \(r_Y<w\) about its pivot, is unit only to its two active supports, and has no cut partner. Hence every selected seam has original \(d\)-degree at most one. None of these facts needs a pin.

Here is the strict adjacent seam comparison, including virtual junctions. In coordinates with consecutive pivots \((0,0),(D,0)\), write their inward junctions as \(Y=(x,a)\), \(Y'=(D-y,b)\), and let \(r_1,r_2\) be their distances to their own pivots. The two outboard diameters cross, so the two junction rays are on the same side of the pivot chord and \(ab\ge0\). The swapped unit radii give \(x=(p+r_1^2)/(2D)\), \(y=(p+r_2^2)/(2D)\). Therefore as in the local calculation of [2609 §4][adjacent],
\[
\begin{aligned}
 |YY'|^2
  &\le (D-x-y)^2+r_1^2+r_2^2-x^2-y^2
      =1-p+2xy,\\
 1-|YY'|^2
  &\ge p-\frac{(p+r_1^2)(p+r_2^2)}{2D^2}>p-2w^2\ge\delta.
\end{aligned}
\]
For strictness use \(r_i<w\) and \(p+w^2=2w\sqrt{D^2-1/4}\). No switch marks are assumed. A nonadjacent selected seam cannot tie another selected seam, since it is not unit to the latter's pivot.

It follows that a selected seam \(Y_u\) at an interior pivot \(P_u\), \(3\le u\le t-2\), can have as its \(d\)-neighbor **only** a marked active switch flank \(P_{u+3}\) or \(P_{u-3}\), if that index exists. Indeed a single at \(P_u\) is strictly between the two adjacent virtual seam brackets on the short unit arc at \(P_u\); the disk of radius \(d\) about \(Y_u\) clips the whole intervening arc strictly inside by the preceding inequality. A selected seam supported at \(P_u\) has an adjacent pivot and so is also strictly too close. Neither a cut arm nor an ordinary double has an interior pivot support, by the original unit word. A pin is never unit to the pivot, and its remaining possible active unit neighbors are exactly the marked path switches.

If \(Y_uP_{u+3}=d\), then this is the original true cosine slot
\[
                 P_{u+1}\ \longrightarrow\ P_{u+3}.
\]
The seam is unit to column \(P_{u+1}\) and its other neighbor \(P_{u-1}\). Its unit ray is inside that polygon angle (the exterior-side inequality excludes a unit point on either closed exterior half-plane at a low neighboring side). The target distance and the support unit radius specify at most one point on the inner side, by the two-circle cosine rule of [2579 §2][slots]. So **no retained single** can use this same slot. The minus case uses \(P_{u-1}\to P_{u-3}\) identically. Here are all index endpoints: if \(u+3\le t\), the plus receiver has index \(u+1\in[4,t-2]\); if \(u-3\ge1\), the minus receiver has index \(u-1\in[3,t-3]\). Thus no positive *interior* seam needs the unavailable receivers \(P_2,P_{t-1}\). The sole interior pivot for \(t=5\) has neither such flank, and the two for \(t=6\) have opposite possible flanks using distinct interior receivers.

A receiving column contributes at least one actual deficit \(1+e_u-q_u\): with a missing true slot its occupancy is at most one, and when \(e_u=0\) it is zero. This is not an imposed extra vacancy or a counted \(d\)-edge. If both true slots are unavailable because of restored seams, the elementary guarantee is still only one deficit when \(e_u=0\). This distinction is why the capacity-two loading below does not give two credits for an empty column.

## 2. Count the transfer and the narrower-scale improvement

Let \(F\) be the number of selected seams with positive original \(d\)-degree. Each restores at most one pair and only \(e\) of the \(F\) can be at terminal pivots, so at least \(\max(0,F-e)\) supply one of the interior receiving slots just proved. Any one receiving column \(P_v\) has at most two sources, one at each of \(v-1,v+1\). Thus
\[
   \Delta_{\rm int}\ge\left\lceil\max(0,F-e)/2\right\rceil,\qquad
   j_s-F+\Delta_{\rm int}\ge\left\lceil(j_s-e)/2\right\rceil .
\]
The last inequality follows by taking \(F\le j_s\), since \(j_s-F+\lceil\max(0,F-e)/2\rceil\) is nonincreasing in \(F\). Combined with \(\mu(d)\le\mu_-(d)+F\), it proves (1).

For \(\delta\le p/\sqrt3\), a repeated interior receiver \(P_v\) would require the two distinct seams \(Y_{v-1},Y_{v+1}\) tying respectively \(P_{v+2},P_{v-2}\). These are exactly the two outward seam flanks for the five-site path window \(P_{v-2},\ldots,P_{v+2}\). The two switches on this window are the **same marked unit pairs already required for those two contacts**:
\[
                   P_{v-2}P_{v+1}=P_{v-1}P_{v+2}=1 .
\]
The local both-switch comparison in [2616 §4][marked] excludes either corresponding seam tie when \(\delta\le p/\sqrt3\). Its five-vertex computation needs the actual local path turns, those two unit switches, and \(D\le 2/\sqrt3\); no unit arms, prescribed omissions, both-selected vacancy, one-pin hypothesis, or retained-deficit premise enters that inequality. Therefore the receiving map is injective in this scale. Now \(\Delta_{\rm int}\ge\max(0,F-e)\), and \(j_s-F+\Delta_{\rm int}\ge j_s-e\), as claimed.

## 3. Two exact retained-ledger applications

Continue to use the stated original low ratio. In the following applications \(\lambda=\mu(1)-n>0\) and \(h=j_s-\lambda\ge1\); the cut, deficit and support hypotheses are specified separately. The original diameter is a distinct rare distance (there are \(t\) diameter pairs). For the narrow-scale version in either application also require \(\delta\le p/\sqrt3\).

* **Both jumps occupied, exactly one pin.** Take the retained inequality [2639 v2 (3)][twojump] before its long-path step. If \(g\) is the total number of cut staircase components, \(k\) the number of missing arms and switches, and \(k_a\) the missing arms, it gives \(B_0=k-1+u\), \(u\le\min(2,\lfloor k_a/2\rfloor)\), \(k=h+2-g\). All its paid single pairs use only the two path-end columns, the separate-edge columns, an occupied end refund, or strictly unused arm allowances for the pin pool. It expressly leaves the interior capacities available, so the actual bound is \(\mu_-(d)\le n'+B_0-\Delta_{\rm int}\). Thus (1) applies whenever \(k-1+\min(2,\lfloor k_a/2\rfloor)\le C\) without any hypothesis \(t\ge5h+2\). A simpler sufficient condition in the narrow scale is \(g+\lambda\ge3+e\), since \(B_0\le h+3-g\) and \(j_s=h+\lambda\). In particular if neither terminal seam is selected, this condition is automatic for the narrow-scale two-occupied case.
* **Exactly one occupied jump, exactly one pin, no ordinary double.** Use [2643 (3)][onejump] before its long-path step. With \(g\) the occupied cut components, \(k_a\) the missing occupied arms and \(\ell\) the missing vacant legs, its \(B_0=h-g+u_O+u_V+\nu\) obeys \(u_O\le\min(1,\lfloor k_a/2\rfloor),u_V\le1,\nu\le{\bf1}_{\ell=2}\). Its occupied matched pair uses only its path-end pivot or strip refund, its vacancy matched pair only a terminal column when paid, its separate-edge ties only \(A,B\) columns, and its pin pool only below-\(d\) arm and leg slots. None spends an interior deficit. Thus (1) applies if
\[
                h-g+\min(1,\lfloor k_a/2\rfloor)+1+{\bf1}_{\ell=2}\le C
\]
without any \(t\ge5h+1\) requirement. This uses the retained inequality, not the original packet's ultimate low-ratio buffer condition, and does not assert any case failing the new displayed test.

## 4. Exact collision control for the wider scale

The capacity of two in the general map is a real possibility, even for \(P_7+K_2\) with a cut at the stated original low ratio. This is a collision of two restored pairs in a **single receiving column**, not a counterexample to the stronger overall inequality for any given retained ledger.

Use complex coordinates with provisional path indices \(X_0,\ldots,X_6\) (i.e. \(X_i=P_{i+1}\)). Define \(\alpha,\beta\in(0,\pi/2)\) by the rational half-angle tangents \(1/200,1/10\), respectively. Let \(c=\alpha+\beta\), \(D=(1-8\sin\alpha\sin\beta\cos c)^{-1/2}\), and \(k=2D\sin\beta\). Put
\[
 \begin{aligned}
 X_3&=0,\qquad X_2=D e^{-i\alpha},\qquad
 X_1=k(\sin c+i\cos c),\\
 X_0&=X_1+D e^{-i(3\alpha+2\beta)},\qquad
 X_{6-j}=\overline{X_j}\quad(j=0,1,2).
 \end{aligned}
\]
The inward unit junction of \(X_1,X_3\) is \(Y=X_1/2+\sqrt{1-k^2/4}\,e^{-ic}\), and call the reflection \(Z=\overline Y\). Add the separate edge and cut
\[
     A=1/3-D(7+24i)/50,\quad B=1/3+D(7+24i)/50,\qquad
     G=1/5+12i/25,\quad L=12/25-12i/25.
\]
The consecutive path distances are \(D\): for \(X_1,X_2\) the dot product is \(Dk\sin\beta=k^2/2\), the other two central and outer diameters follow by construction and reflection. The separate edge has length \(D\) and \(GL=1\) by the \(7,24,25\) identity. The four path switches \(X_0X_3,X_1X_4,X_2X_5,X_3X_6\) are exactly one; the first two squared lengths both equal
\[
 D^2+k^2-2Dk\sin(2\alpha+\beta)
             =D^2\{1-8\sin\alpha\sin\beta\cos c\}=1,
\]
and the other two follow by reflection. The four unit supports of \(Y,Z\) follow from the perpendicular unit-intersection formula. These are all seven diameters and nine unit pairs, with one cut, by the strict exact intervals in [verify.py](verify.py). The strict active/cut order is \(X_1,X_3,X_5,A,L,X_0,X_2,X_4,X_6,B,G\).

The only two \(d\)-pairs are \(X_5Y,X_1Z\), of exactly equal length by reflection. The checker gives \(9933/10000<d<9935/10000\), all other lows \(<99/100\), and \(79/10000<m<81/10000\). These rational strict guards give \(\delta/m+m<17/10<\sqrt3\) and \(\delta>p/\sqrt3\). The selected pivots \(X_2=P_3,\ X_4=P_5\) are both interior and both receive at \(X_3=P_4\), on its two opposite slots. No pin or unit-surplus assumption is claimed for this control.

## Reproduction

Run **python3 -IB verify.py** and compare to **replay.txt**. The verifier checks the oriented receiver indices and unbounded proof's arithmetic on finite ranges, and uses rational enclosures for every control distance/order. The exact high equalities and the reflected \(d\)-pair equality have the independent algebra above. No priority or full Erdős #132 claim is made.

[delete]: https://github.com/blakestone-x/math/blob/16272f5fbd0f0cc9cb2674e95f70a389c41fad43/Erdos-132-convex-lattice/seam-deletion-zero-surplus-2597/theorem.md
[slots]: https://github.com/blakestone-x/math/blob/56a2da17afb82989e9ee5ea1c0fc913a432a8159/Erdos-132-convex-lattice/bare-path-edge-one-occupied-all-orders-2579/theorem.md
[adjacent]: https://github.com/blakestone-x/math/blob/2f132939b896b042b51e614617d324c74d8100df/Erdos-132-convex-lattice/bare-path-edge-negative-retained-surplus-full-arms-legs-2609/theorem.md
[marked]: https://github.com/blakestone-x/math/blob/7f9344f41561207fb5cfae68c726cfb62be04296/Erdos-132-convex-lattice/bare-path-edge-negative-retained-surplus-arbitrary-marks-2616/theorem.md
[twojump]: https://github.com/blakestone-x/math/blob/a2ceea9a526bd81386422e8aa74fa101db7b3366/Erdos-132-convex-lattice/one-pin-both-occupied-all-negative-surpluses-2639/theorem.md
[onejump]: https://github.com/blakestone-x/math/blob/df867df7934f51eaa828c7becd8f281cb3f222c2/Erdos-132-convex-lattice/one-pin-one-occupied-no-ordinary-doubles-2643/theorem.md
