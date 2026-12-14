# An eight-low obstruction at all three full-leg vacancies of \(P_3+P_3+K_2\) (2636)

Let a planar set have two largest lengths \(D>1,1\), minimum \(m\), at most eight distinct lengths below one, and successive lengths from \(m\) **through one** at most twice their predecessors. Assume
\[
m\ge w:=\sqrt{D^2-\tfrac14}-\tfrac{\sqrt3}{2}.
\]
The factor-two condition is explicit; a palette cap by itself does not imply it.

**Local theorem.** There are no eleven distinct sites of either type below. The eight anchor sites occur in the indicated strict convex cyclic order, up to reflection, with exactly the indicated diameter and unit pairs among them. For each of the three listed side choices there is a site at unit distance from both ends of **one** side in that choice. All other pairs among the eleven sites are strictly below one.

| mode | strict cyclic order | diameter pairs | unit pairs on the eight anchors | ordinary side choices, in order |
|---|---|---|---|---|
| 0, opposite-shore pivots | \(W,N,T,P,B,R,S,A\) | \(WR,AB,NS,AP,ST\) | \(WB,WS,RA,RN,AT,PS\) | \((AW,BR),(WN,RS),(TP,SA)\) |
| 1, same-shore pivots | \(W,N,P,B,R,S,T,A\) | \(WR,AB,NS,AP,NT\) | \(WB,WS,RA,RN,AN,PT\) | \((AW,BR),(WN,RS),(NP,TA)\) |

The local theorem assumes neither richness nor exact ambient order. **Corollary.** Under the same scale and palette hypotheses, the diameter forest cannot consist of \(P_3+P_3+K_2\) and isolates with no cuts (unit pairs of isolates), all three vacancies having both unit legs and one selected ordinary side. Here a side is selected by a double, namely an isolate whose two active unit supports are its ends. \(P_3\) denotes a path on three vertices. In particular this does not address a vacancy with one leg and two selected sides, more components, or an occupied jump.

## 1. Actual incidence and the common geometry

In the lifted active list of [1867][marks] and [1964][word], a step advances one endpoint, or both at a transition of components; a half-period exchanges endpoints and one-coordinate step types. Start with one two-edge path, label the next block \(WR\), and read the other path last. Reverse the reading if needed and exchange the two coordinate ranges to place the first path pivot at \(A\). The two possible half-periods are
\[
\begin{array}{ll}
0:&(A,P),(A,B),(W,R),(N,S),(T,S),(P,A),\\
1:&(A,P),(A,B),(W,R),(N,S),(N,T),(P,A).
\end{array}
\]
The last cell is the first with exchanged coordinates. The first and second coordinate ranges follow the cyclic active order. Reading the two cross legs and the two ordinary sides of each double advance gives the table, including the transition into the exchanged first cell. A two-edge path has only one single step, so there is no possible switch mark. Thus the mark rule allows no further active unit pair. Distinct selected ordinary sides have different support pairs and hence give distinct doubles. This supplies at least two inactive sites for the local degree and mark premises of 1867. There is no unit pair of doubles since there are no cuts. These are precisely the local hypotheses in the corollary.

Write \(p=D^2-1\), \(F(t)=\sqrt{1-t^2/4}\), and \(J(x,y)=(-y,x)\). Choose one diameter from each of the three displayed components. The three cyclic unoriented direction gaps sum to \(\pi\), so one is at most \(\pi/3\). Across this gap orient the two vectors to form the indicated angle and exchange their heads in their sum. Both new lengths join distinct components and are at most one. Thus \(2D\cos(\pi/6)\le2\), or \(p\le1/3\). The at most eight steps of the factor-two chain from \(m\) through one give \(m\ge2^{-8}\).

Each vacancy is a strict convex quadrilateral with equal diagonals \(D\) and two opposite unit legs. Its ordinary sides are the other opposite sides. Across either ordinary side as common base the two triangles have paired equal remaining sides, with the other vertices on the same side of the base, so reflection across its perpendicular bisector interchanges them. Thus the quadrilateral is an isosceles trapezoid (a rectangle is allowed), is cyclic, and Ptolemy gives product \(p\) for the ordinary side lengths.

A double on the oriented CCW active side from \(a\) to \(b\), of length \(t<1\), is the midpoint plus \(F(t)J(b-a)/t\). To see why the exterior intersection is forbidden, place \(a,b=(\mp t/2,0)\). Any other active \(C=(u,v)\) has \(v>0\). If \(C\) is at most unit distance from \((0,-F(t))\), then \(u^2+v^2+2F(t)v\le t^2/4\), hence \(|u|\le t/2\) and its distances to both \(a,b\) are at most \(t\). A diameter mate of \(a\) is an active outside the side and cannot satisfy that conclusion. The displayed junction is therefore forced, with no orientation choice determined numerically.

## 2. Opposite-shore chart

Place \(W=(0,0),R=(0,D)\), and put \(x=AW,z=WN,k=p/(xz)\); the paired sides are \(BR=y=kz,\ RS=q=kx\). Reflection in the perpendicular bisector of \(WR\) followed by the renaming
\[
 (W,N,T,P,B,R,S,A)\leftarrow(R,B,P,T,N,W,A,S)
\]
sends \((x,z,k)\) to \((kx,kz,1/k)\), preserving the type and all permitted shore choices. We may assume \(k\le1\). The first two vacancies give
\[
\begin{gathered}
s_0=(x+y)/(2D),\quad s_1=(z+q)/(2D),\quad c_i=\sqrt{1-s_i^2},\\
A=(-xc_0,xs_0),\quad B=(yc_0,D-ys_0),\quad
N=(zc_1,zs_1),\quad S=(-qc_1,D-qs_1).
\end{gathered}
\]
For example \(AR=1\) fixes \(A_y=xs_0\); its horizontal sign follows from convex order, and the other shore is antiparallel. As \(x,y,z,q\le1\), the sums \(x+y,z+q\) are at most \(1+p=D^2\). Thus \(s_i\le1/\sqrt3\) and \(C=c_0c_1-s_0s_1\in[1/3,1]\).

Set \(\ell=AS,v=p/\ell=TP,E=(S-A)/\ell,G=-JE F(\ell-v)\). Then
\[
P=A+(\ell+v)E/2+G,\qquad T=A+(\ell-v)E/2+G.
\]
Subtract \(AP^2-SP^2=p\) and \(ST^2-AT^2=p\) in the \(A,S\) frame for the projections. Both perpendicular coordinates have the stated sign since the active hull side is \(S\to A\). Expansion gives
\[
AS^2=1-p-2kx^2 C,\quad BN^2=1-p-2kz^2 C,\quad
AN^2=x^2+z^2+2xzC,\quad BS^2=k^2AN^2.
\]
For example \(2Dxs_0=x^2+p\) and \(2Dqs_1=q^2+p\) give the first. The lower bounds \(y,q,v\ge2^{-8}\) would force \(x,z,\ell<1/2\) if \(p<2^{-9}\), whereas \(\ell^2\ge1-p-2kx^2>1/4\). Thus \(p\ge2^{-9}\) and \(x,z,k\in[2^{-8},1]\), using \(y\ge2^{-8},z\le1\) for the last bound.

For better interval precision the verifier computes the four \(AW,BR,WN,RS\) junctions by identical stabilized formulas. Define
\[
r=\frac{u-2t}{F(t)+F(t-u)},\qquad
(g_x(t,u),g_y(t,u))=\left(\frac{F(t)+tr/4}{2D},\frac{3t+F(t)r}{4D}\right).
\]
The four coordinates, in that order, are
\[
(y g_x(x,y),D-y g_y(x,y)),\quad (-x g_x(y,x),x g_y(y,x)),\quad
(-q g_x(z,q),D-q g_y(z,q)),\quad (z g_x(q,z),z g_y(q,z)).
\]
For the first, substitute \(Dc_0=F(x-y)\) and \(F(t)-F(t-u)=u(u-2t)/(4(F(t)+F(t-u)))\) into the left-normal midpoint formula; the other three just exchange endpoints/reflection signs. The \(TP\) and \(SA\) junctions are \((A+S)/2+(F(v)-F(\ell-v))JE\) and \((A+S)/2-F(\ell)JE\). The difference in the first equals \(\ell(\ell-2v)/(4(F(v)+F(\ell-v)))\). Shared \(D\)-height offsets cancel exactly when subtracting two such tagged coordinates, without any pruning assumption.

## 3. Same-shore chart

The actual unit triangle \(A,N,R\) gives \(A=(-1/2,0),N=(1/2,0),R=(0,\sqrt3/2)\). Convex order places \(W\) below \(AN\). Reflection across the vertical axis and renaming \(A\leftrightarrow N,B\leftrightarrow S,P\leftrightarrow T\) permits \(u=W_x\ge0\). Its low distances to \(A,N\) give \(u<1/2\). Use \(h=1/2-u\) and
\[
W=(u,-\eta),\qquad
\eta=\frac{p+h-h^2}{\sqrt{3/4+p+h-h^2}+\sqrt3/2}.
\]
This is the rationalized lower circle root from \(RW=D\). For \(x=AW,z=WN\) the antiparallel shores yield
\[
 B=R-p(A-W)/x^2,\qquad S=R-p(N-W)/z^2 .
\]
The lengths \(BR,RS\) are \(p/x,p/z\). Choose \(t=NP,v=p/t=TA\). With \(b=(t-v)/2,f=F(t-v)\), the final two vertices above \(AN\) are
\[
P=(1/2-tb,tf),\qquad T=(-1/2-vb,vf).
\]
For example \(AP^2-NP^2=p\) gives the horizontal projection and the positive perpendicular root equals \(t F(t-v)\). The left normals of \(AW,BR\) are \((\eta,1-h)/x\) and its negative; of \(WN,RS\), \((-\eta,h)/z\) and its negative; of \(NP,TA\), \((-f,-b)\) and \((f,b)\). Each junction is its side midpoint plus \(F(\text{side length})\) times this normal.

Since \(x\ge1/2\), \(p=x\cdot BR\ge2^{-9}\). Further \(z\ge p\) by \(RS\le1\), while \(z\le h+\eta\) and \(\eta\le(p+h)/\sqrt3\). It follows that \(h\ge(2-\sqrt3)p>p/4\). In particular
\[
h\in[2^{-11},1/2],\quad p\in[2^{-9},1/3],\quad t\in[2^{-8},1].
\]

## 4. Exhaustive finite rank certificate

Start with the closed adjacent dyadic intervals \([2^{-(e+1)},2^{-e}]\) covering each coordinate range. In mode 0 keep every product root whose upper product is at least \(2^{-9}\), giving 208 roots. In mode 1 there are 392 roots after removing boxes inconsistent with \(4h\ge p,\ 3p\le1,\ p\le t\le256p\); the last shore inequalities follow from \(p=tv\) and \(v\in[2^{-8},1]\). The three selection bits independently choose the first (0) or second (1) side in each list. All eight masks are used, so reflections may permute them without losing a case. Each retained node bisects all three coordinates and keeps both halves including their shared boundary.

The [verifier](verify.js) uses integer intervals on a \(2^{42}\) grid. Multiplication and inverse use downward/upward rounding including negative numerators; square roots use exact integer lower roots and an upper increment unless exact. Intersecting a radicand with the nonnegative domain is safe where real roots exist; returning zero at an interval wholly below zero only relaxes an impossible case. It tests active order, high-pair inclusion, and the seventeen other active squared lengths. Each double contributes six low slots to its non-support actives and there are also three low double–double slots, for 38 total. Each is restricted to the closed necessary squared band whose lower endpoint is the greater of \(2^{-16}\) and the lower endpoint computed for \(w^2\). Using closed upper endpoint one for a strictly subunit slot relaxes, rather than strengthens, the test. No strict inequality at \(m=w\) is assumed.

For two low squared intervals \(L_j,L_i\), if the upper of \(L_j\) is below the lower of \(L_i\), then slot \(i\) is at least one true rank above \(j\). Each strict inequality \(4^a\,\mathrm{upper}(L_j)<\mathrm{lower}(L_i)\) strengthens the necessary gap to at least \(a+1\). The same holds for the final step from a low slot to the actual unit rank, which always costs at least one. Sorting by upper endpoints makes all such certified comparisons forward. The rank program maximizes required differences along forward chains and rejects if the unit must be more than eight steps above some low slot. Unmeasured palette labels may occur anywhere and tied anchors are not declared distinct from mere interval overlap. The inference genuinely uses the given successive ratio condition.

| chart/shard | roots | visits | largest depth | open |
|---|---:|---:|---:|---:|
| opposite 0/3 | 70 | 29,222 | 10 | 0 |
| opposite 1/3 | 69 | 32,861 | 10 | 0 |
| opposite 2/3 | 69 | 28,821 | 8 | 0 |
| same, one shard | 392 | 33,120 | 6 | 0 |

All masks in both charts are thereby excluded. Reproduce with **sha256sum -c 2636.sha256**, **node verify.js | diff -u replay.txt -**, and **node verify.js --controls | diff -u controls-replay.txt -**. Individual sweeps accept four arguments: mode, depth, shard index, shard count. The same four arguments work after **node -** with the verifier supplied on standard input. Nonzero open counts at a depth cap would not constitute a proof.

## 5. Geometry versus palette controls

The exact configuration of [2613][control] gives opposite parameters \((x,z,k)=(1/3,1/3,1)\), mask 6. It passes the geometry and weak/minimum checks, including the strict convex order and both inward-support checks at each double, but among its 38 low slots on these eleven sites there are **18** strictly separated intervals. This is cardinality failure, independently of rank-ratio filtering. The full 21-site [2613][control] configuration has its separate factor-two chain, so it is a genuine geometry control and not a ten-label counterexample. A same-shore positive geometry control \((h,p,t)=(3/100,21/1000,507/1000)\), mask 3, similarly passes these geometric checks and has 35 separated among 38 measured lows. Both controls are checked separately from the exclusions; neither is claimed to have an eight-low palette.

No F1 or F2 obstruction is used as a dependency. This is a local finite-palette exclusion and not a closure of the entire mixed family or the full conjecture.

[marks]: https://github.com/blakestone-x/math/blob/36e0ea4b2a04b52efd55cf55ed7f8638dc186e27/Erdos-132-convex-lattice/second-distance-occupancy-defect-1867/theorem.md
[word]: https://github.com/blakestone-x/math/blob/36e0ea4b2a04b52efd55cf55ed7f8638dc186e27/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[control]: https://github.com/blakestone-x/math/blob/c3b9a4b41384b6dfe559e36c1d1c74a9c9114a1e/Erdos-132-convex-lattice/twentyone-saturated-mixed-forest-scale-barrier-2613/theorem.md
