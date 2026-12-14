# A saturated twenty-one-site mixed forest below the proposed third-rank scale

**Proposition.** There is a set of twenty-one distinct planar sites with diameter \(D=\sqrt{10}/3\), second length \(1\), and third length
\[
 \frac{24}{25}<d<\frac{193}{200}<1-\frac{D^2-1}{2\sqrt3}.
\]
In particular it even has strictly low deficit, \(D^2-1>1-d^2\). Its diameter graph consists of two three-vertex paths, one single edge, and thirteen isolates. It has 22 unit pairs. Every isolate has at least one unit contact. There are no cuts or selected seams in the rolling-diameter terminology. Every jump is vacant with two unit legs and exactly one selected ordinary side, and the other structural equality conditions in the one-single-edge count all hold. The minimum is greater than \(w=\sqrt{D^2-1/4}-\sqrt3/2\), and all successive lengths through one have ratio less than two. The configuration has at least 93 distinct subunit lengths: it does **not** satisfy the eight-low palette condition and is **not** a counterexample to Erdős–Pach #132.

The point is that even full structural saturation at order 21 and the weak minimum do not yield the proposed lower bound on the third rank. The same-jump two-selected-side implication is unaffected, since here no jump has two selected sides.

## Coordinates and high contacts

Put \(u=1/\sqrt{10}\), so \(D=10u/3\), and write \(\rho(x,y)=(x,D-y)\). Take these eight active sites:
\[
\begin{array}{lll}
W=(0,0),&R=(0,D),&A=(-u,u/3),\\
N=(u,u/3),&B=(u,3u),&S=(-u,3u),\\
P=(u(\sqrt{559}/8-1),15u/8),&T=\rho(P).&
\end{array}
\]
Add three double isolates
\[
 X=\frac{u}{6}(\sqrt{35}-3,1+3\sqrt{35}),\quad
 Y=\rho(X),\quad H=(\sqrt{37/45}-u,D/2).
\]
Use \(t_j=j/25\) for \(j=7,8,9,10\) and \(t_{11}=53/100\). Add the ten singles
\[
 L_j=A+\left(\frac{1-t_j^2}{1+t_j^2},\frac{2t_j}{1+t_j^2}\right),\qquad M_j=\rho(L_j).
\]

The exact diameter pairs are \(WR,AB,NS,AP,ST\). The first is immediate; \(AB^2=NS^2=u^2(4+64/9)=10/9\), and \(AP^2=u^2(559/64+1369/576)=10/9\), with \(ST\) its reflected counterpart. All labels in these identities are lengths unless squared explicitly.

The exact unit pairs among the eleven named sites are
\[
 WB,\ WS,\ RA,\ RN,\ WX,\ AX,\ RY,\ SY,\ AT,\ PS,\ AH,\ SH .
\]
The first four follow from \(u^2+(3u)^2=1\). For the next four, \(X\) is the inward intersection of the two unit circles centered at \(W,A\): indeed \(|WA|=1/3\) and \(X=A/2+\sqrt{35}\,J^{-1}(A/|A|)/6\), where \(J^{-1}\) is a clockwise quarter-turn. Reflect to get \(Y\). Also \(PS^2=u^2(559/64+81/64)=1\), so \(AT=1\) by reflection. The distance \(AS=8u/3\) and the given horizontal displacement of \(H\) yield \(AH=SH=1\). Finally each \(AL_j\) and \(SM_j\) has length \(1\) by the rational circle parametrization. No other pair is unit or diametral by the strict inequalities below.

## Exact ordering, saturation, and length bounds

The [checker](verify.py) uses the floor-square-root enclosure with denominator \(10^9\), rational endpoints, and exact interval arithmetic. It finds all 56 cyclically ordered triple determinants positive in the active cyclic order
\[
 W,N,T,P,B,R,S,A .
\]
Thus the indicated diameter components and their consecutive active neighbors are actual, not nominal. An oriented half-period of the original list is
\[
 (A,P),\ (A,B),\ (W,R),\ (N,S),\ (T,S),\ (P,A),
\]
where the last cell is the first with coordinates exchanged. Its three jumps are \( (A,B)\to(W,R)\), \( (W,R)\to(N,S)\), \( (T,S)\to(P,A)\). They have respective unit legs \(AR,BW\), \(WS,RN\), \(TA,SP\) and selected ordinary sides \(AW,RS,SA\), as certified by \(X,Y,H\). There are no other selected ordinary sides. All three jumps therefore have counts \((2,1)\); in particular the two jumps about \(WR\) have their selected sides on opposite shores of that block.

There are no hidden fan mates and no possible switch marks: both multiedge components are two-edge paths, giving one single step per block and no transition between two successive single-step types. No isolate is a pin; \(X,Y,H\) have exactly two active unit neighbors, and the other ten isolates each have one. No isolate-isolate unit pair occurs, so there are no cuts, all three jumps are vacant, and the occupied-jump requirements are vacuous. There is no selected seam. These are all the structural saturation features of the one-single-edge count with no occupied jumps. This is a direct check of the features, not an invocation of any palette theorem.

There are exactly 210 unordered pairs. Besides the five named diameter pairs and 22 named unit pairs, the checker bounds **all 183 remaining unsquared lengths** strictly between \(1/15\) and \(193/200\) by comparing their squared intervals to \(1/225\) and \((193/200)^2\). The lower squared interval for \(WL_{11}\) is greater than \((24/25)^2\). Hence these are 21 distinct sites with the claimed diameter and second and third scales. For the weak inequality put \(p=D^2-1=1/9\). Then
\[
 w=\frac{p}{\sqrt{D^2-1/4}+\sqrt3/2}<\frac{p}{\sqrt3}<\frac1{15},
 \qquad
 1-\frac{p}{2\sqrt3}>\frac{967}{1000}.
\]
The latter follows from \(\sqrt3>17/10>500/297\). Since \(193/200<967/1000\), this yields the displayed strict third-rank bound. With \(\delta=1-d^2\), the lower bound on \(d\) gives \(\delta<49/625<1/9=p\). Further, \(1/15<m\le PH<2/15\), where \(m\) is the minimum, so
\[
 \frac{\delta}{m}+m < 15\cdot\frac{49}{625}+\frac2{15}<\sqrt3.
\]
The latter follows already from \(\sqrt3>17/10\).

The checker gives a strictly increasing chain of six realized lengths on pairs \(PH,PT,L_7L_{10},AW,AN,WB\). Its first term is below \(2/15\), its last is one, and each successor is strictly below twice its predecessor. Inserting other lengths between the chain values cannot increase the maximum successive ratio there. Below its first value the ratio is also less than two since \(PH<2/15\) and the actual minimum exceeds \(1/15\). Thus the ratio part of the usual eight-low hypothesis is retained. However, the checker also exhibits 93 subunit squared intervals with pairwise disjoint interiors and strictly separated endpoints, proving at least 93 distinct subunit lengths. Only the palette premise is meant to fail among the indicated ratio, weak-minimum, and structural saturation hypotheses. This explains why the example is useful as a barrier but cannot address a conjectured ten-length failure.

Run **`python3 -IB verify.py`** and compare [replay.txt](replay.txt). The interval checks of high pairs corroborate the exact coordinate identities; inclusion of a proposed value in an interval is not used as proof of equality.
