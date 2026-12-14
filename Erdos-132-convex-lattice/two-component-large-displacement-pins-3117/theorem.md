# A common short rank and a necessary pin for large two-component seam displacements (3117)

Normalize the two largest realized distances of a finite planar set to \(D>1\) and \(1\). A distance is **rare** if it occurs on at most \(n\) original unordered pairs, where \(n\) is the number of sites. A diameter endpoint is **active**; any other site is an **isolate**. A **cut** is a unit pair of isolates. Isolates with a unit partner anywhere are **supported**; the others are **pins**. An **actual selected seam** consists of a pivot \(U\), two of its distinct diameter mates \(L,R\), and an isolate \(Y\) with \(LY=RY=1\). Its displacement is \(q=UY\) and span is \(x=LR\).

**Theorem.** Let \(n=23\) or \(24\). Suppose the original diameter graph has exactly two edge-bearing components, and at least one actual selected seam has \(q\ge1/10\). If there are fewer than two distinct rare distances, all the following hold:

1. The original diameter graph is a forest. The only possible retained path orders, in decreasing order, are
\[
                  (5,2),\ (5,3),\ (6,2),\ (6,3),\ (4,4).
\]
Retention suppresses only strictly intermediate original true leaf mates in diameter fans. Write \(u\) for the total suppressed count, \(i\) for the number of pins and \(s\) for the number of multiedge star components.
2. There is exactly one realized distance through \(w=\sqrt{D^2-1/4}-\sqrt3/2\): the minimum \(m\), with \(m\ge1/10,\ D-1<m<w\). **Every** actual selected seam has displacement \(m\) and the same span \(w<x<2-D\). At least one selection is on a nonstar.
3. A pin is necessary. The respective pin ranges in the displayed order are \(1\)–\(3,\ 1\)–\(3,\ 1\)–\(4,\ 1\)–\(4,\ 1\)–\(3\).
4. With any cut, just **one** jump is occupied. The orders are \((5,2)\) or \((5,3)\); the middle pivot of the five-path has no suppressed mate, \(u+s\le2\), and \(1.0899<D<1.114\).

Thus every pin-free case under the displayed displacement hypothesis is excluded, not every selected case. There is no assumption on cut count, on positions of pins, or on which component contains the given selection. In particular the proof is not conditional on a result excluding small displacements. No claim is made here about the remaining pinned configurations or unrestricted Erdős–Pach #132.

For \(n\ge23\) under an explicit cap of eleven realized distances, the shape, short-rank and cut reductions below also apply. The only extra pin-free alternative left by this proof beyond orders 23 and 24 is an exterior star as the sole selected component, \(x=m,\ u=i=0\), and at least seventeen supported isolates. This is a necessary alternative only.

## 1. Geometry of any large displacement

Assume failure. By [2199] the original diameter graph is a forest, every nondiameter distance is rich (more than \(n\) original pairs), and the third largest distance \(d\) obeys \(d^2>1-p\), \(p=D^2-1\). At \(n=23,24\) there are at most eleven realized lengths since \(2+11(n+1)>\binom n2\); for greater orders impose the stated cap. Low means strictly below one. Consecutive ratios through one are at most two, and the first squared ratio is at most \(2+\sqrt3\), by [1319].

Both components cannot be stars by [2215]. If there is just one nonstar, its graph diameter is at least four edges: the bare four-vertex path beside a star is [2244, case 3][2244], and the double star with at least three pendants beside a star is [2228], [2223] or [2217] according as zero, one or both jumps have actual cuts, using the original unit richness and deficit. The retained paths preserve graph diameter: a suppressed leaf lies at an internal pivot, so its distance to an endpoint, or to another suppressed leaf, cannot exceed the retained endpoint distance.

By the two-component comparison of [2949, §5][2949], every actual selected span has \(0<x<2-D\). Indeed a diameter in the other component crosses both spokes; the span and this diameter are opposite sides, with both diagonals at most one. Only the near unit-circle intersection is within one of \(U\), giving
\[
 q(x)=\sqrt{D^2-x^2/4}-\sqrt{1-x^2/4}\in(\sigma,w),\qquad
 p=q(x)^2+2q(x)\sqrt{1-x^2/4},\qquad \sigma=D-1.
\]
The displacement increases strictly with \(x\). Thus \(m<w\) and a selection with \(q\ge1/10\) requires
\[
 D^2-1.01>\tfrac15\sqrt{D-D^2/4},\qquad D>D_0:=1.0899 .
\]
The left side minus the right is increasing for \(1\le D\le D_0\) by differentiation and is negative at \(D_0\). Decimal guards below are exact rationals checked in [guards.py](guards.py).

### Turn bounds

Use the original angular word of [1964] and [2870, §§1–2][2870]. Its half-turn is \(\pi\); different pivot fans have disjoint open angular intervals, and the two ordinary jumps are outside them. With \(r\in\{0,1,2\}\) occupied jumps the jump cost is at least
\[
  2(2-r)\psi+2r\chi,\quad
  \psi=\arccos(1/D),\qquad \chi=\arccos((3-D^2)/(2D)).
\]
This inserts just one real cut in each occupied jump and exchanges heads with the incident diameters. In particular \(\chi\ge\psi\).

Write \(\tau=\arccos((1+1/D)/2)\). Two consecutive fan turns \(a,b\) on a real three-edge path satisfy \(ab\ge\tau^2\). In fact Ptolemy on the two crossing outer edges gives \(4\sin(a/2)\sin(b/2)\ge1-1/D\), since the closing chord is at most one. The function \(v\mapsto\log\sin(e^v/2)\) is concave here by decreasing \(z\cot z\). Thus \(4\sin^2(\sqrt{ab}/2)\ge1-1/D\), proving the claim. This applies to full retained turns and to any actual subturns forming such a path. Hence a string of \(k\) consecutive turns costs at least
\[
  2\tau\sqrt{\lfloor k/2\rfloor\lceil k/2\rceil}
\]
by the weighted pair-product proof of [2870, §2][2870]. Each turn is at most \(\pi/3\), since both spokes have length \(D\) and their opposite chord is at most \(D\).

Two nonstars or any retained path of order at least six give \(4\psi+4\tau\le\pi\), hence \(D<1.12\). For a retained path on at least five vertices its two terminal edges and any exterior diameter are an induced matching of three. Each gap of their directions modulo \(\pi\) costs at least \(2\psi\) by exchanging heads, so \(D\le2/\sqrt3\). In all cases \(D<1.16,\ 3p\le1,\ w<.181\).

### Excluding seven vertices or a five plus a four

Suppose there is a block with at least seven retained vertices, or two blocks with at least five and four. Both require \(4\psi+2(1+\sqrt2)\tau\le\pi\), so \(D<D_1:=1.0975\). Fix one selection with \(q\ge1/10\). In its pivot fan of full angle \(\alpha\),
\[
 z=\sin(\alpha/2)=x/(2D)\ \ge\ Z(D):=\frac{\sqrt{1-25(D^2-1.01)^2}}{D}.
\]
This uses \(\sqrt{1-x^2/4}\le5(D^2-1.01)\). Its two supporting mates are the fan extremes by [2255, §2][2255]: the active unit disks have strict common interior by \(D<\sqrt2\) and the bounding-box center, and intermediate mates cannot be tight. Alternatively the two contacts are the endpoints of the shorter mate arc covered by the unit disk at the isolate. The function \(Z\) is decreasing on this range.

Choose a seven-vertex window or a pair of five- and four-vertex windows in the retained blocks. Include the selected pivot internally if it lies in one of the chosen blocks. A selected pivot outside the windows adds its full angle separately. Besides \(4\psi\), the following lower bounds cover the possibilities:

* \(\alpha+4\tau\) if the selection is outside, at an odd position in the five turns of a seven-window (positions from one), or at an end of the three turns in the five-window. In the latter two cases pair the remaining turns disjointly.
* \(\alpha+\tau^2/\alpha+2\sqrt2\tau\) at an even position of the seven-window, or on the four-window. Pair the selected turn with the adjacent end turn; there remain three consecutive turns.
* At the middle of the five-window let \(b,c\) be its adjacent turns. For either \(b\) or \(c\) the actual three-step closing chord has squared length
\[
 D^2\{1-8\sin(\alpha/2)\sin(b/2)\cos((\alpha+b)/2)\}\le1,
\]
by expanding \(D^2|1-e^{i\alpha}+e^{i(\alpha+b)}|^2\). Thus
\[
 \sin(b+\alpha/2)\ge z+K(D)/z,\qquad K(D)=(1-D^{-2})/4,
\]
and likewise for \(c\). The four-window still contributes \(2\tau\).

For an explicit bounded rational check split \([D_0,D_1]\) into 760 closed bins \([L,U]\) of width \(10^{-5}\). Take lower bounds \(B,T,H\) for \(\psi(L),\tau(L),Z(U)\) as in [guards.py](guards.py). With \(A=2H\) that file verifies
\[
 A>T,\quad 4B+A+4T>22/7,\qquad 4B+A+T^2/A+2\sqrt2 T>22/7
\]
in each bin. Since \(\alpha\ge A\), the first two cases are impossible by monotonicity of \(v+T^2/v\) above \(T\). In the third case the file verifies
\[
 H^2\ge K(L),\qquad H+K(L)/H>\cos(2\psi(L)+\tau(L)).
\]
The cosine on the right is evaluated by angle addition with rational upper bounds, not sampled. The left bounds \(z+K(D)/z\) from below. If it exceeds one the case is already impossible. Otherwise both \(b+\alpha/2\) and \(c+\alpha/2\) exceed \(\pi/2-2\psi(L)-\tau(L)\), using the increasing inverse sine for a lower bound. Adding \(4\psi+2\tau\) now exceeds \(\pi\). This proves the shape restriction.

### Actual cuts

For \(r\ge1\), the inequality \(2\chi+2\psi+4\tau>\pi\) at \(D_0\) excludes both nonstars and any six-path. For \(r=2\), \(4\chi+2\sqrt2\tau>\pi\) excludes even the five-path. Hence \(r=1\), with a five-path beside a star. A leaf suppressed at the middle pivot of that path would split its fan into two angles usable independently with the two outer turns: use the two three-edge paths from the ends to that actual leaf. This again costs at least \(4\tau\), impossible. Finally \(2\chi+2\psi+2\sqrt2\tau\le\pi\) gives \(D<1.114\).

## 2. Original marks, pins and full vacancies

Let \(A\) be the combined retained order, \(a=A+u\) the original number of actives, \(B=n-a-i\) the supported isolate count, \(\beta\) the number of multiedge components and \(k=A-4\) the number of original pivots (degree at least two). Let \(j\) count actual selected seams. Every selecting isolate has just the two indicated unit partners by [2797, part 1][2797] and [2255, §2][2255]. In particular it is not on a cut. Each such corner occurs at most once, so \(j\le k\).

An **ordinary double** is a noncut isolate unit from the two centers on an ordinary jump side. Let \(J_0\) count them, \(M\) count missing vacant crossed legs, \(L\) missing internal switch marks, \(K_0\) missing cut arms, and \(g\) nontrivial cut components. With no cuts put \(r=g=K_0=0\). The original count of [1960] and [2949, §2][2949] gives
\[
 \mu(1)-n=j+J_0-M+r-\beta-u-i-L-K_0-(g-r).                 \tag{1}
\]
There are \(a-4-\beta-u-L+2(2-r)-M\) active units; cut endpoints contribute \(4r-K_0\) arms and the cut forest on \(c\) such endpoints contributes \(c-g\) edges. The remaining supported sites contribute \(B-c+j+J_0\). Noncut doubles are precisely the two corner types by the visible center argument of §1. Ordinary doubles cannot use occupied sides since both supports would have to cross the same cut with their active ends on opposite sides.

A vacant jump contributes at most one to \(J_0-M\) unless it is **full**: both crossed legs are unit and both sides have actual ordinary doubles. Let \(f\) count full vacancies. Then
\[
                 u+i+L\le j+1-\beta+f .                     \tag{2}
\]

**Terminal debit.** One has \(f\le u+L\). To see this, orient a full vacancy so that a nonstar ends at it. If the terminal fan has no suppressed mate and the last switch is marked, the final three real cells and next are, after exchanging rows,
\[
           (Z,T),\ (Z,R),\ (W,R)\longrightarrow(N,S),
 \qquad WT=1 .
\]
This is the strict local Mode 0 of [2433, §2][2433] when there are eleven labels. Here are the incidence checks allowing cuts or selections elsewhere. The cyclic order is \(W,N,T,R,S,Z\) up to reflection. The ordinary sides \(WN,RS\) are low: they are not crossed marks of this jump and cannot be marks at the other jump because the nonstar terminal edges are disjoint. The common-mate chords \(WZ,RT\) are low by the exterior diameter comparison. The cross-component lengths \(ZN,ZS\) cannot be unit marks: either this nonstar has at least five retained vertices, putting \(Z\) off its other terminal edge, or both components are nonstars and \(N,S\) are off their other terminal edge. \(TN,TS\) may be unit or low. Each ordinary double is low to every site other than its two named unit supports; this is the only restriction on additional-site contacts in the [strict verifier][2433v]. We have \(n-8\ge15,\ m<w,\ 3p\le1\), and the actual growth and deficit conditions of §1. Thus its [zero-open chart][2433r] applies locally. For at most ten labels use [2598] on \(W,N,R,S,Z\) and the two ordinary doubles, with its original forest, factor-two, at-most-eight-low and population hypotheses.

Therefore each such end has a repeat in the terminal fan or a missing adjacent switch. On a nonstar with at least five retained vertices the two ends have disjoint terminal runs and distinct adjacent switches. For two four-paths, if two jumps are full charge one end in each component; if only one is full charge either facing end. This proves the debit without assuming a missing mark is transferable after deleting a leaf.

Combining \(j\le k,\ f\le2\) and (2) gives
\[
 i\le j+1-\beta\le k+1-\beta,\qquad
 u+i+s\le k+3-\beta+s\le7.                               \tag{3}
\]
In particular the respective upper bounds on pins are \(3,3,4,4,3\), and \(B\ge n-A-7\ge7\). These counts are independent of any minimum-edge assumptions.

## 3. Uniqueness of the short length

First suppose \(m<\sigma\). There is no active–isolate minimum edge, including to a pin, by the triangle inequality through an active mate. Active minima join consecutive true sibling leaves by [2787, A][2787] and angular monotonicity along the fan. They number at most \(u+s\): at most one retained true leaf per pivot can remain in a nonstar, and a multiedge star allows two. If \(i\le3\), [2221, parts 2–3][2221] apply since \(D<1.16,\ m<w\) with two original components. There are at most \(B\) supported minima. Pin-touching minima number at most \(3i+e-v\), with \(e\) the pin-only minimum edge count and \(v\) its vertex-cover number. For \(i\le3,\ e-v\le1\), so
\[
              \mu(m)\le n-(A-s)+2i+1\le n
\]
since \(A-s\ge7\). If \(i=4\), the six-path is necessary by (3), \(A-s=8\), and \(D<1.12\). Now \(D+5m<1.72<\sqrt3\) and [2948, Theorem B][2948] gives \(\mu(m)\le n-a+(u+s)+2i\le n\). Both are contradictions.

Hence \(m\ge\sigma\). As \(D>D_0\),
\[
                w<\tfrac87\sigma\le\tfrac87 m ;
\]
substitute \(8\sigma/7\) into \(w^2+\sqrt3w=2\sigma+\sigma^2\). Call a pair **short** if its distance is at most \(w\). By [2787, A][2787] there are at most \(u+s\) short active pairs. For the \(n-a\) isolates, the short graph is plane: crossing short edges would give a quadrilateral with some angle at least \(\pi/2\), whose opposite diagonal is at least \(\sqrt2m>w\); collinear overlap is impossible since \(w<2m\). Every supported isolate is strictly exposed among all isolates by the disk at an actual unit partner. Triangulation with at least \(B\) boundary vertices gives at most \(2(n-a)-3+i\) short isolate pairs; the collinear bound also suffices.

For a mixed short pair from an active to **any** isolate at distance \(t\in[m,w]\), the cosine toward any diameter mate is at least
\[
 \frac{p+t^2}{2Dt}\ge\frac{p+w^2}{2Dw}=\sqrt{1-1/(4D^2)}.
\]
The resulting cone has angular width at most \(2\arcsin(1/(2D))<.96\). Two such rays must differ by more than \(.90\): the cosine is at most \(1-m^2/(2w^2)\) by increasing each incident radius to \(w\), valid since \(w<\sqrt2m\), and \(2\arcsin(7/16)>.90\). At a pivot the two cones toward distinct mates have centers at least \(m/D\ge\sigma/D>.08\) apart, so their intersection cannot fit two rays. Thus there are at most \(2a-k\) short mixed pairs. **This includes every active–pin pair even at \(m=\sigma\).**

Altogether the short count is at most
\[
        2n-3+u+i+s-k\le2n+1,
\]
since \(k\ge3\). Two distinct short labels would need \(2n+2\) pairs. Each selection has displacement in \((\sigma,w)\), so **all** have displacement \(m\ge1/10\) and the same span \(x\) by strict monotonicity. This result alone does not show a pin is needed.

## 4. A further cut restriction

With a cut we already have the five-path beside a star, with no middle-pivot omission. Of its two terminal fan turns take the nearest real subturns to the middle pivot. Together with the middle turn these cost at least \(2\sqrt2\tau\) by the same two genuine three-edge path inequalities. Every additional terminal subturn, and every subturn in the exterior star, costs at least \(m/D\ge .1/1.114\). There are \(u+s\) extra subturns in all.

If \(u+s\ge3\), the jump and turn budget forces \(D<1.0945\). Therefore the selected full angle \(\alpha\) is at least \(2Z(1.0945)>.625\). The remaining budget after jumps is less than \(1.147\), while \(\tau>.288\). A selected terminal or star turn together with two other adjacent turns costs more than \(.625+2(.288)>1.147\). A selected middle turn costs with its adjacent subturns and the extra turns at least
\[
      .625+\frac{2(.288)^2}{.625}+\frac{.3}{1.114}>1.147
\]
by increasing \(v+2(.288)^2/v\) for \(v\ge.625\). This counts the extras only when disjoint from the selected angle. Thus \(u+s\le2\).

## 5. Ruling out selection only on the exterior star

If no nonstar is selected, the only selection is at a multiedge star, so \(j=1,\ \beta=2,\ s=1\). We first show \(f=0\), without assuming any pin count.

### The selected terminal fan test

Suppose a full vacancy touches that star. Orient it with terminal star diameter \(WR\), pivot \(R\), and arriving nonstar diameter \(NS\). Let \(Z\) be the other extreme leaf of \(R\) and \(T\) the actual selecting isolate unit to \(W,Z\). The cyclic active order restricted to these five sites is \(W,N,R,S,Z\), choosing reflection. Write \(X,Y\) for the ordinary doubles at \(WN,RS\). The eight sites are distinct and have exactly the following high pairs:
\[
 WR=NS=RZ=D,\qquad WS=NR=WX=NX=RY=SY=WT=ZT=1.
\]
The ordinary sides are low as in §2 and \(WZ<2-D\). The nonstar has at least five retained vertices, so \(N,S\) cannot make crossed marks at the other jump with \(Z\). By the genuine support and no-triple facts, \(X,Y,T\) have only their respective named unit contacts. The two ordinary doubles are therefore low to all further sites.

At most eight low ranks are already excluded by [2598], ignoring \(T\). For nine low ranks we give an exact chart adapted directly from [2400, §1][2400] and its [source][2400v]. Write \(b=WN,\ c=RS,\ z=WZ\) (the code calls these \(x,y,z\)), \(F(v)=\sqrt{1-v^2/4}\), \(H=F(b-c)\), and \(J\) for positive quarter-turn. In the frame along \(WN\), subtracting squares puts \(R,S\) at \(((b^2\pm p)/(2b),H)\), respectively: the heights agree since their first coordinates sum to \(b\), and both lie on the positive side. Hence \(bc=p\). The doubles have coordinates \((b/2,F(b))\), \((b/2,H-F(c))\); the other signs violate the subunit contacts to \(R,W\).

In the rotated frame \(W=(0,0), R=(D,0)\), put
\[
\begin{aligned}
 e&=((b+c)/2,-H)/D,\quad N=be,\quad C=S-R=-ce,\\
 B_0&=X-R=c\left(-e/2+\frac{c-2b}{4(F(b)+H)}Je\right),\\
 Y&=(b/2)e+\frac{b(2c-b)}{4(H+F(c))}Je,\\
 h&=\sqrt{D^2-z^2/4},\quad v=(z/2,h)/D,\quad Z=zv,\quad T=Z/2-F(z)Jv .
\end{aligned}
\]
Here \(RZ=D\) and the positive order \(W,R,Z\) fix \(v\); \(R=Z/2-hJv\), so the other sign for \(T\) is too far from \(R\). The forced low squares (omitting repetitions) are
\[
\begin{gathered}
 b^2,c^2,z^2,\ |B_0|^2,\ |Y|^2,\ 1-p-2B_0\cdot Y,\\
 |Z-N|^2,\ 1-2C\cdot Z,\ 1-2B_0\cdot Z,\ |Z-Y|^2,\\
 (h-F(z))^2,\ |T-N|^2,\ |T-S|^2,\ |T-X|^2,\ |T-Y|^2.
\end{gathered}
\]
The dot products represent \(XY^2,SZ^2,XZ^2\) by expanding with \(RZ=D,\ WX=WS=RY=1\). Add \([1-\overline p,1]\) as a sixteenth slot for \(d^2\).

The [checker](verify.cpp) has no lower \(w\)- or \(\sigma\)-floor. It uses the following closed cover, retaining all boundaries.

* Start with \([1/512,1]^3\), since the nine growth steps to one give \(m\ge1/512\). Bisect all coordinates to depth 16 unless rejected. Intersect each forced low slot with \([1/262144,1]\), rejecting an empty interval. Sort by upper end. When the previous stab does not reach the next lower end, append stabs up to its upper end until reached, using the upper end first and thereafter the lesser of this endpoint and the preceding stab times \(3733/1000\) (rounded up) for the second stab or four subsequently. The \(j\)-th stab dominates the true \(j\)-th squared rank by induction: when it is needed, all preceding true ranks are below this slot, so both this upper end and the growth cap dominate the next true rank. Reject a tenth stab, or a final stab at position \(j\) which cannot reach \(1-\overline p\) in \(9-j\) further factors of four.
* From depth nine select a strictly disjoint sublist of \(k'\) slots by earliest upper end. Its zero-based entry \(l\) has true rank at most \(10-k'+l\), so its lower end divided by \(4^{9-k'+l}\), rounded down, bounds \(m^2\) from below. Maximize these bounds with \(1/262144\) to get \(m_0^2\).
* Every auxiliary lies in \([-2,2]^2\) since \(D<1.16\). Quarter this square recursively. Reject strict violations of the squared-distance bounds \(m_0^2,D^2\) at the eight anchors. Add all contacts to \(X,Y\) and every other forced-low contact to the slot test; optional high contacts may be ignored. A candidate square with diagonal below \(m_0\) merges into an earlier rectangle only if the resulting bounding rectangle still has diagonal below \(m_0\). Otherwise start a new such rectangle once the side is below \(m_0/16\), subdividing further as needed. Each rectangle can contain at most one auxiliary. Fifteen rectangles or more than 5,000 visits is inconclusive and retains the primary box. Only a complete cover with fewer than fifteen rectangles rejects, as \(n-8\ge15\).
* Endpoints use integer units of \(2^{-34}\), all four endpoint products in signed 128-bit arithmetic and outward shifts. Positive reciprocals take an extra upper grid unit. Square-root seeds are corrected by comparison of integer squares, adding one upper unit. Lower bounds of squares and radicands may be clipped at zero since every true input is real. All denominators are positive; assertions are enabled.

The exact replay gives 9,367 bound, 206,822 stabbing and 154 population rejections, zero open boxes. This proves \(f=0\) in the star-only case.

### The tightly spaced star

By (2), \(u=i=L=0\). If \(x>w\), the pin-free argument of §6 below applies already. Otherwise \(x=m\) by the unique short label. The star angle costs at least \(m/D>\sigma/D\), in addition to both jumps and the five-path turn cost. Thus
\[
 4\psi+2\sqrt2\tau+\sigma/D<\pi,\quad D<1.1422,\quad m<.143
\]
by the rational guards and \(p=m^2+2m\sqrt{1-m^2/4}\). By [2787] the two star leaves give the only possible active minimum, and there are at most \(a\) mixed minima by [2221, part 1][2221]. Hence a failure requires at least \(B\) supported minima, forcing a full supported cycle by [2221, part 3][2221].

Here is the stronger cycle bound needed at \(B\le16\). At each supported site \(V\) choose a unit partner \(P_V\) and use the strictly exposing unit normal \(V-P_V\). They occur in polygon order. By [2221, part 4][2221] the supports of consecutive sites on a minimum edge cannot be at diameter, so adjacent normal vectors differ by at most \(1+m<1.143\), **not** just \(D+m\). Their minor angle is below \(1.23\) radians. This is the true positive gap: at each cycle vertex the incident sides of length \(m\) enclose at least \(\pi/3\), so each outward cone has width at most \(2\pi/3\). Adjacent interior normals have directed gap less than \(4\pi/3\), excluding the larger arc.

Consequently the normal polygon has perimeter at least \(2\pi(1-1.23^2/24)\) by the cubic sine bound on each chord. In every direction its width is at most the supported hull width plus \(D\), since the supports have diameter at most \(D\). Integrating over a half-turn yields an upper bound \(Bm+\pi D\), as in [2221, §3][2221]. But
\[
            16(.143)+\pi(1.1422)<2\pi(1-1.23^2/24).
\]
Thus \(B\ge17\). At \(n=23,24\) there are at least eight actives here, so \(B\le16\), a contradiction.

## 6. A pin-free obstruction with nine available low ranks

Any selection on a nonstar has \(x>w\): at least one extreme mate there is a nonleaf, because only intermediate true leaves are suppressed and the pivot has a nonleaf mate. Apply [2787, A][2787] to the span. We now show that \(x>w\) precludes \(i=0\) even if the selection is on a star. This also finishes the deferred case of §5.

Suppose \(i=0\). All isolates are supported. The mixed minima are a matching by [2797]; every matched leaf has a partner on the unit circle at its unique mate. True sibling minimum edges join consecutive leaves. Consider a run of such leaves at one pivot and any two successive **matched** leaves in the run, \(t\ge1\) leaf steps apart. We prove that their partners' interval in the supported polygon contains a nonminimum side.

Here are the local hypotheses and the angular part of [2812, §§2–3][2812] and [2819, §1][2819] used for this comparison. We have \(16/15<D<7/6,\ \sigma<m=q(x)<w<x<2-D,\ m<1/5\), an exterior diameter, and no pins. Neither an order-21 theorem nor its eight-low-rank conclusion is invoked. Write
\[
 \omega=\arcsin(m/(2D)),\quad \zeta=\arcsin(m/2),\quad
 \delta=2\omega,\quad \rho=2\zeta,\quad
 \sin\theta=x\sin\omega,\quad 0<\theta<\omega .
\]
The leaf directions are \(j\delta\), \(0\le j\le t\), around the common pivot. The partners' offsets from their leaves are \(\pm\theta\) by the cosine law and the span equation. A chord between the two radii at relative angle \(y\) is
\[
 C(y)=\sqrt{\sigma^2+4D\sin^2(y/2)},\qquad C(\theta)=m .
\]
The local strict inequality \(2\delta-2\theta>\rho\) is exactly [2812, §2][2812] under the preceding numerical and true exterior-diameter hypotheses. Also \(0<\varepsilon=\rho-\delta<2\theta\) since
\(\sin(\varepsilon/2)=q(m)\sin\omega<x\sin\omega\).

All intervening supported polygon vertices lie on that same short unit arc: every unit disk centered at an original site contains the two partners and hence their shorter pivot arc, as each other center cuts out an arc shorter than a semicircle. Any intervening supported normal exposes its vertex in this intersection, and the corresponding point of the arc uniquely maximizes that projection on the pivot disk. This is the arc argument of [2812, §3][2812].

If every side there is minimum, the angular step is \(\rho\). With \(l\) such steps and endpoint offsets \(\eta_0,\eta_t\in\{-\theta,\theta\}\) this gives \(l\rho=t\delta+\eta_t-\eta_0\). If \(\eta_0=-\theta\), the next isolate has offset \(-\theta+\varepsilon\) from leaf 1, too close. Hence \(\eta_0=\theta\) and \(l<t\). The offsets \(\theta+h\varepsilon\) relative to leaf \(h\) must reach \(\delta-\theta\) by \(h=l\). The first crossing cannot be strict since \(\varepsilon<2\theta\) would put the isolate within \(m\) of leaf \(h+1\); nor can equality be followed by another step, for the same reason at the next leaf. Therefore
\[
                 l=t-1,\qquad t\delta=(t-1)\rho+2\theta .
\]
The cases \(t=1,2\) contradict \(l\ge1\) or the strict inequality above.

For \(t=3,4\), the explicit chord lists and strict inequalities in [2819, §§2–3][2819] give **nine** distinct actual low lengths. To specify the transfer, put \(a_j=2D\sin(j\omega),\ b_j=2\sin(j\zeta)\). At \(t=3\) the ordered list is
\[
 m,\ C(\delta/2),\ C(\delta-\theta),\ C(3\delta/2),\
 C(2\delta-\theta),\ b_2,\ a_2,\ C(3\delta-\theta),\ a_3 .
\]
At \(t=4\) use \(m,b_2,a_2,b_3,a_3,a_4\) and the three intermediate values \(C(\delta-\rho/2),C(\rho/2),C(\delta-\theta)\) strictly between \(m,b_2\). Those comparisons use just \(D<7/6,\ m<1/5\), the above arc equation and angular bounds. In both cases every listed value is at most \(a_t\le4m<.8\). **The actual third distance gives a tenth** since \(d^2>2-D^2>.8^2\).

For \(t\ge5\), use the nine distinct low lengths
\[
                  m,\ C(\delta-\theta),\ b_2,\ a_2,\ b_3,\ a_3,\ b_4,\ a_4,\ a_5
\]
from [2819, §2][2819]. The strict comparisons there use decreasing \(\sin(jv)/\sin v\) and \(jm<b_{j+1}\) for the indicated indices; the leaf chords are low by the exterior diameter bound. The second isolate of the chain against leaf 1 supplies the further actual length \(C(\theta+\varepsilon)\). Since \((t-1)\varepsilon=\delta-2\theta\), this length lies strictly between \(m\) and \(C(\delta-\theta)\). Again there are ten low lengths, impossible.

Thus every interval between successive matched leaves loses at least one supported minimum side. These losses are distinct. Intervals on one pivot are disjoint in their interiors by the angular order (\(2\theta<\delta\)); two pivot circles cannot share a side, since two unit intersections at centers separated by at most \(D<7/6\) are farther than one apart. A run of \(b\) true leaves with \(l'>0\) matches contributes \(b-1+l'\) sibling and mixed minima, but loses at least \(l'-1\) supported sides. If \(l'=0\) its cost is already below \(b\). Other actives pay at most one mixed minimum each. All supported minima lie on the supported polygon by [2221, part 3][2221]. Summation gives \(\mu(m)\le a+B=n\), a contradiction.

At orders 23 and 24, §5 has ruled out star-only selection, so a nonstar is selected and §6 forces a pin. This completes the theorem.

## Reproduction and scope

    sha256sum -c 3117.sha256
    python3 -IB guards.py | diff -u guards.txt -
    g++ -std=c++20 -O3 verify.cpp -o verify
    ./verify | diff -u replay.txt -

The [guards](guards.py) use integer lower square roots and a sixteen-term lower alternating sum for \(\arctan\sqrt{c^{-2}-1}=\arccos c\) on the tested range. The shape check is a closed interval cover, not a sample of 760 point estimates. The [source roster](sources.tsv) pins the public inputs. Apply [the patch](from-2400.patch) to [2400 source][2400v] by `patch -o rebuilt.cpp original.cpp < from-2400.patch` and compare by `cmp rebuilt.cpp verify.cpp`. The imported [2433 source][2433v] replays separately against [its transcript][2433r].

The proof uses no unpublished no-selection result or generic small-displacement exclusion. It is computer-assisted, not formalized or externally peer-reviewed.

[1319]: https://github.com/blakestone-x/math/blob/679e446f12ad18f83039a92e270f0a33454f5549/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[1960]: https://github.com/blakestone-x/math/blob/4b223997621c3016345b7326eff6cb95a9cd8826/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[1964]: https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[2199]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[2215]: https://github.com/blakestone-x/math/blob/82860c4e24b94a4966f6552d89d56482cede2574/Erdos-132-convex-lattice/two-diameter-stars-all-jumps-2215/theorem.md
[2217]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/two-components-double-star-star-both-jumps-2217/theorem.md
[2221]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/strict-gap-matched-seam-geometry-2221/mixed.md
[2223]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/two-components-double-star-star-one-jump-2223/theorem.md
[2228]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/two-components-double-star-star-no-cuts-2228/theorem.md
[2244]: https://github.com/blakestone-x/math/blob/4b223997621c3016345b7326eff6cb95a9cd8826/Erdos-132-convex-lattice/at-most-five-diameter-endpoints-rarity-2244/theorem.md
[2255]: https://github.com/blakestone-x/math/blob/1d1a0f6e0d2fe92a229e74fe0b529409df8df5df/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md
[2400]: https://github.com/blakestone-x/math/blob/8a35690df1f5c0a9b739195faa91324ded533f3b/Erdos-132-convex-lattice/eleven-label-weak-cuts-two-terminal-defects-2400/theorem.md
[2400v]: https://github.com/blakestone-x/math/blob/8a35690df1f5c0a9b739195faa91324ded533f3b/Erdos-132-convex-lattice/eleven-label-weak-cuts-two-terminal-defects-2400/verify.cpp
[2433]: https://github.com/blakestone-x/math/blob/dca5dcb4675ce2ad3d69e13e8b474ee53bdde11a/Erdos-132-convex-lattice/eleven-length-two-components-strict-no-shared-seam-2433/theorem.md
[2433r]: https://github.com/blakestone-x/math/blob/dca5dcb4675ce2ad3d69e13e8b474ee53bdde11a/Erdos-132-convex-lattice/eleven-length-two-components-strict-no-shared-seam-2433/replay.txt
[2433v]: https://github.com/blakestone-x/math/blob/dca5dcb4675ce2ad3d69e13e8b474ee53bdde11a/Erdos-132-convex-lattice/eleven-length-two-components-strict-no-shared-seam-2433/verify.cpp
[2598]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/eight-low-f2-obstruction-rank-safe-2598/theorem.md
[2787]: https://github.com/blakestone-x/math/blob/2952889e87aef4c835b8914ae5425f59e0cc34af/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
[2797]: https://github.com/blakestone-x/math/blob/7810ba93e64926682c548e518363c7e95f4073e2/Erdos-132-convex-lattice/short-mixed-support-matching-2797/theorem.md
[2812]: https://github.com/blakestone-x/math/blob/700db6b6f14f28a4f1b43dacb7d8b77e82ed13fc/Erdos-132-convex-lattice/n21-no-pins-short-sibling-runs-2812/theorem.md
[2819]: https://github.com/blakestone-x/math/blob/3169cb40ffa95cb904057528ec8fa966844a0dfe/Erdos-132-convex-lattice/n21-no-pins-all-sibling-runs-2819/theorem.md
[2870]: https://github.com/blakestone-x/math/blob/7e180dc7081df9d7015630e2a62d7f4369d04b6b/Erdos-132-convex-lattice/two-component-retained-order-ceiling-2870/theorem.md
[2948]: https://github.com/blakestone-x/math/blob/e613c212c5d0cda4c2af345c7e331d8106933d95/Erdos-132-convex-lattice/component-oriented-pin-contacts-2948/theorem.md
[2949]: https://github.com/blakestone-x/math/blob/585a942ac7d5a92ca35e6b0deb41fb8307b18a1c/Erdos-132-convex-lattice/beyond-order-21-original-seam-presence-2949/theorem.md
