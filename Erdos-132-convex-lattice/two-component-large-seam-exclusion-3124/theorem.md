# Paired endpoint views exclude large selected displacements with two diameter components (3124)

For a finite planar set of \(n\) distinct sites, a realized positive distance is **rare** if it occurs on at most \(n\) unordered pairs. Normalize the two greatest distances to \(D>1\) and one. The active sites are endpoints of diameters, and the other sites are isolates. A **selection** consists of an active pivot \(U\), two distinct diameter mates \(L,R\) of \(U\), and an actual isolate \(Y\) with \(LY=RY=1\); its displacement is \(UY\).

**Theorem.** At \(n=23,24\), if exactly two components of the original diameter graph contain edges and there is a selection with displacement **at least** \(1/10\), two distinct distances are rare.

This includes actual unit pairs of isolates (cuts), arbitrary intermediate fan leaves, and isolates without any unit partner (pins). The proof is computer-assisted. It does **not** cover displacements all below \(1/10\), the case with no selection, other diameter-component counts, or the unrestricted conjecture. No small-displacement certificate is used.

The key reduction is to look into a real end of a path from the adjacent jump. A crossed mark and one ordinary double give an ordered pair of observers. Two cut arms can give the same ordered pair, provided we allow additional high contacts at the observers. A selected pivot then costs either a missing mark, an intermediate fan leaf or a lost jump score. The only uncharged alternatives require short regular paths.

## 1. Inputs and original count

Suppose the theorem fails. We use [3117], in particular its theorem and §§1–2, on the original set. The diameter graph is a forest, all other distances are rich, and at most nine realized distances are **low** (strictly below one). Indeed twelve or more lengths would cost at least \(2+11(n+1)>\binom n2\) pairs. With \(m\) the minimum, \(d\) the third greatest distance and \(p=D^2-1\), we have
\[
 d^2>1-p,\quad
 1.0899<D\le2/\sqrt3,\qquad
 \max(1/10,D-1)\le m<.181 .
\]
Here the deficit is [2199] and the scale bounds are from [3117, §1][3117]. At the first low step the squared ratio is at most \(2+\sqrt3\), and at every subsequent step at most four, by [1319]. No exact count of nine lows is assumed.

The rolling diameter word of [1964, §§1–3][1964] has two jumps between its two blocks per half-period. Consecutive single advances of one coordinate are a fan run about the fixed coordinate. Keep both extreme mates of every pivot and suppress strictly intermediate true leaves **only in describing the paths**. Each switch between successive different runs has one possible mark: the unit chord between the two outside vertices of the corresponding three consecutive original diameter cells. Each jump without cut endpoints (a vacancy) has two possible crossed unit marks. Those slots contain all active units; in particular a chord inside one tree cannot be a unit unless it is such a real three-step closing chord. By [1960] the crossed marks are unavailable at an occupied jump.

The retained vertex orders, larger first, are
\[
                  (5,2),(5,3),(6,2),(6,3),(4,4).
\]
Only the first two allow a cut, with just one occupied jump and \(D<1.114\); the last three require \(D<1.12\). Write \(i\) for the number of pins. By [3117], \(i\ge1\), at least one selection is on a nonstar, and every selection has the **same** displacement \(m\) and the same mate span. For any two mates of a pivot, their distance \(z<2-D\) by the exterior-diameter comparison of [3117, §1][3117]. A selection on such a fan is at its two extremes and has displacement
\[
 q(z)=\sqrt{D^2-z^2/4}-\sqrt{1-z^2/4}
     =\frac{p}{\sqrt{D^2-z^2/4}+\sqrt{1-z^2/4}}.
\]
This function increases on \(0<z<1\). There is at most one selection per pivot. A selecting isolate has no unit partner other than its two supports. Every other noncut double, i.e. an isolate with exactly two active unit supports and no cut, occurs on an ordinary side of a vacancy, at most one per side. These are the original support assertions of [3117, §§1–2][3117].

Let \(j\) count selections, \(u\) suppressed leaves, \(L\) missing switch marks, \(\beta\) multiedge components, \(r\) occupied jumps and \(g\) nontrivial cut components. Let \(K\) count missing outer cut arms. On each vacancy \(e\) let
\[
 S_e=(\text{ordinary doubles})-(\text{missing crossed marks}).
\]
With the no-cut convention \(r=g=K=0\), [3117, (1)][3117] gives the original identity
\[
 \mu(1)-n=j+\sum_{\rm vacant} S_e+r-\beta-u-i-L-K-(g-r).       \tag{1}
\]
In particular no isolate has been removed to compute richness.

## 2. Local views and their hypotheses

Read toward a jump from a nonstar, reversing the rolling order or exchanging rows as needed. Name the last retained cells and the opposite cell
\[
          (Z,T),(Z,R),(W,R)\longrightarrow(N_0,S_0).
\]
Thus \(W,R,Z,T\) are the first four retained path vertices read **inward** from the end. The hull order is \(W,N_0,T,R,S_0,Z\) up to reflection, by the two increasing rows of [1964] (the same order used in [3117, §2][3117]). At a cut the same description applies on the two open chains of [1960], with the cut endpoints inserted in their gaps. For a marked **actual** final switch it is sometimes necessary instead to use the real cell immediately before \((Z,R)\), even when its second coordinate \(T\) is a suppressed leaf at \(Z\). This substitution keeps the displayed order and applies only when the terminal fan at \(R\) has no suppressed leaf. It is made explicit below.

The ordinary sides \(WN_0,RS_0\) are low. Neither can be a crossed mark of the other jump because the terminal edges of this nonstar are disjoint. Also \(ZN_0,ZS_0\) are low: at retained order at least five, \(Z\) is off the opposite terminal edge; at order four the other nonstar's \(N_0,S_0\) are off **its** opposite terminal edge. Distances from \(T\) to either of \(N_0,S_0\) are at most one, and are low in the two-four-path case. None of these checks suppresses actual unit pairs.

### F: the double maximum

A vacancy of score two, called full, would have
\[
 \begin{gathered}
 WR=RZ=ZT=N_0S_0=D,\qquad WS_0=RN_0=1,\\
 WX=N_0X=RY=S_0Y=1
 \end{gathered}
\]
with two actual ordinary doubles \(X,Y\). Use the **retained** \(T\), an actual further diameter mate of \(Z\), not a hypothetical switch mark. Both \(WZ,RT\) are low mate spans. The test allows **all three** of \(WT,TN_0,TS_0\) to be low or unit. Both doubles are low to every site except their two named supports. Chart F below excludes this view. Thus every vacancy has score at most one.

### A common observation from a vacancy or a cut

Call a vacancy of score one, or an occupied jump with all four outer arms, available. At a vacancy of score one there are either both crossed marks and one double or one crossed mark and both doubles. Hence we have at least one of the following two alternatives; the actual point denoted \(N\) is \(N_0\) or \(S_0\), respectively:
\[
\begin{array}{c|ccccc}
 & WN & RN & WX & RX & NX\\ \hline
 0 & h &1&1&\text{low}&1\\
 1 &1& h&\text{low}&1&1
\end{array}                                                       \tag{2}
\]
Here \(h\) is low and \(X\) is an ordinary double. At such a vacancy \(h\ge p\), since Ptolemy on the two facing diameters gives \(D^2\le WN_0\cdot RS_0+WS_0\cdot RN_0\le h+1\).

At an available occupied jump choose the **first** cut endpoints \(N,X\) in the forward gaps from \(W,R\), respectively. Their opposite arms give \(RN=WX=1\). They satisfy \(NX=1\): among the coordinatewise ordered actual cut cells of [1960, §1][1960], a cell in the first row and one in the first column cannot be incomparable. At least one is their joint first cell. This also works on singleton shores, with any number of cut components. By [1960, §2][1960], possible active unit partners of these endpoints lie only at the ends of the opposite gaps. Thus \(WN,RX,NZ,NT,XZ,XT\) are low. The hull order has \(N\) on the \(T\) side of \(WR\), \(X\) on the \(Z\) side. This is row 0 of (2), now only with \(h\ge m\). **Neither cut endpoint is required to be low to auxiliary sites.** A row-0 or row-1 observation at a vacancy likewise has \(NZ,XZ,XT\) low; allow \(NT\) to be low or unit. In all uses of (2), a selecting isolate is different from the observers and has low contacts to both.

### V, C: marked opening

Suppose the terminal pivot \(R\) has no intermediate leaf, and the switch between its run and the next run is marked. Use the real three cells, so \(WT=1\). At an available jump, either of the following gives an excluded view:

* \(R\) is selected: the selecting isolate \(Y\) is unit from \(W,Z\), with \(RY=m\). No assumption on omitted leaves at \(Z\) is needed. The actual \(T\) may be intermediate.
* \(Z\) is selected and has no intermediate leaf: \(Y\) is unit from \(R,T\), with \(ZY=m\). Here \(T\) really is the other extreme.

These are the four vacancy charts VR0, VZ0, VR1, VZ1 and the two cut charts CR, CZ. All seven sites are distinct. Only in the vacancy charts are auxiliary contacts to \(X\) forced low. In both types auxiliary contacts to \(Y\) are low.

### A: two selected opening pivots

If both \(R,Z\) are selected, use the retained cells, even with omissions. The two selecting isolates \(Y,U\) are unit to \(W,Z\) and to \(R,T\), respectively. They are distinct and have low contacts elsewhere. We have \(WZ=RT\) by the common span, but \(WT\) need **not** be unit. Charts A0 and A1 exclude these views at an available jump, only requiring low auxiliary contacts at \(Y,U\). A0 covers the cut case as well as its vacancy alternative. No lower bound \(h\ge p\) is used in A.

### Regular alternatives E, R5 and R6

Let a turn on a retained path have angle \(a\), so its two-step chord is \(2D\sin(a/2)\). All turns are in \((0,\pi/3)\) by the mate bound. Choose reflection so that \(W=(0,0), R=(D,0)\) and \(Z\) is above \(WR\). The oriented diameters, directed from even to odd path vertices, rotate successively clockwise. Indeed at each step the old and new mates occur in the same increasing cyclic order around their common pivot, by the two lifted coordinate lists. Their order along the short fan arc is their hull order from that pivot, with all rays in a cone of width at most \(\pi/3\); reversing both directions for a common head preserves the rotation sense. Thus, for consecutive angles \(a,b\), the squared three-step chord is
\[
 D^2\{1-8\sin(a/2)\sin(b/2)\cos((a+b)/2)\}.                   \tag{3}
\]
This also follows by expanding \(D^2|1-e^{-ia}+e^{-i(a+b)}|^2\).

When two consecutive turns are equal and the closing chord is one, they both equal
\[
           \tau=\arccos((1+1/D)/2),\qquad
           2D\sin(\tau/2)=\sqrt{D(D-1)} .
\]
Indeed the chord is \(D(2\cos a-1)>0\). A further **marked retained** three-step chord after a \(\tau\)-turn forces the next turn to equal \(\tau\): for fixed \(a\), the product \(\sin(b/2)\cos((a+b)/2)\) increases strictly, with derivative \(\cos(a/2+b)/2>0\). In applying propagation we require that the marks are on the actual retained triples, not marks at hidden leaves.

* **E.** With two four-paths, suppose both pivots at one block are selected and its two turns are \(\tau\). It suffices to have **one** exterior witness \(N\), unit to exactly one of \(W,R\), low to the other, to \(Z,T\) and to both selecting isolates. In alternative 0 its \(R\)-contact is unit and it lies below \(WR\); in alternative 1 its \(W\)-contact is unit and it lies above \(WR\). Charts E0 and E1 use seven sites, allowing additional high contacts at the witness.
* **R5.** On a five-path with all three turns \(\tau\) and all three pivots selected, take the five vertices and their three selecting isolates.
* **R6.** On a six-path, the first three turns \(\tau\) and just the first two pivots selected suffice. Here “just” specifies what is **required**, not a prohibition on further selections. Use the first five vertices and those two isolates at \(D<1.12\). In both R charts the fourth-step chord is low by the active mark rule.

## 3. Why one of these local views is forced

By F no vacancy is full. For each vacancy set \(d_e=1-S_e\); for each occupied jump let \(d_e\) count its missing arms. Thus \(d_e\ge0\), and \(d_e=0\) makes that jump available from either side. From (1), integrality, \(g\ge r\) and \(i\ge1\),
\[
                 u+L+\sum_{e=1}^2 d_e\le j-\beta.            \tag{4}
\]
Write \(u_b\) for the number of intermediate mates at pivot \(b\) of a path, numbered inward from one end. Write \(\ell_b\in\{0,1\}\) for absence of the actual switch mark between successive runs \(b,b+1\). For a view from either end, number locally from that end. The preceding charts imply:

1. If pivot 1 is selected then \(d_e+u_1+\ell_1\ge1\), by V or C. This uses the actual \(T\), not necessarily retained.
2. If pivot 2 is selected then \(d_e+u_1+u_2+\ell_1\ge1\), also by V or C.
3. If both are selected then \(d_e\ge1\), by A, without requiring any mark or absence of omissions.

With one nonstar and one star (including a single edge), let \(J\) count selections on the nonstar. The star has at most \(\beta-1\) selections, so the left side of (4) is at most \(J-1\).

**Five-path.** A single selection needs at least one debit by 1 or 2. With both terminal pivots selected, 1 requires different debits at the two ends. With the middle and a terminal pivot selected, charge \(d_e\) at the latter end by 3 and a separate debit from the opposite end by 2. Hence only \(J=3\) can survive. Both jumps then cost at least one by 3, leaving no omissions or missed marks. All turns are equal by the common span and therefore \(\tau\) by (3), giving R5.

**Six-path.** Group the four pivots into the two disjoint end pairs. Each nonempty selected pair (one or both selected) requires at least one debit on its own two pivots, their mutual switch, or its jump; a fully selected pair costs at least one at its jump. A single selection, or two distributed one to each end pair, is impossible. For two on the same pair all other costs vanish. For three selections each pair costs exactly one, and a fully selected pair has no intermediates or missed mutual switch. In either case start at the full pair: the first two turns are \(\tau\), and \(\ell_2=0\). The third turn equals \(\tau\) if selected. Otherwise \(u_3=0\): for two selections this is immediate, and for three, pivot 4 is selected so rule 1 spends the opposite pair's entire allowance on \(d_{\rm opposite},u_4,\ell_3\). Therefore the mark at switch 2 is a retained one and (3) propagates \(\tau\) to turn three. With four selections both jumps cost at least one, leaving at most one other debit. At least one end pair has no omissions and its mutual switch marked. It has both turns \(\tau\), hence so does every selected turn. In all cases R6 applies after orienting from the indicated pair.

**Two four-paths.** Here \(\beta=2\), with no cuts. At least two selections are required. If each block has one, (4) leaves no debits, impossible by rule 1. If one block has both, rule 3 at each end spends at least two, so \(j=4\) is necessary. Then all switches are marked, there are no omissions, and both vacancy scores are exactly zero. Every turn is \(\tau\).

Take one such vacancy. A crossed mark gives E directly from its active endpoint in the other block, by the disjoint terminal edges. Without a mark on either leg, score zero requires both ordinary doubles. Use the double \(N\) on \(WN_0\) as an E1 witness. In fact write \(N_0=b(c,-g)\), \(b=WN_0\), \(g\ge0\), \(c^2+g^2=1\). Since \(RN_0\le1\),
\[
 c\ge(b^2+p)/(2Db)>b/2,
\]
as \(p>(D-1)b^2\). The intersection of the two unit circles within one of \(R\) is
\[
 N=(b/2)(c,-g)+\sqrt{1-b^2/4}\,(g,c):
\]
the other choice has first coordinate at most \(b/2<D/2\). Its second coordinate is positive by \(c>b/2\). Its unlisted contacts in E are low by its actual supports. This completes the ledger-to-view argument.

### Exhaustive ledger cross-check

The [short checker](ledger.py) uses the binary support of every nonnegative debit separately, i.e. it replaces positive counts by one and relaxes (4). It ignores star omissions and any extra pin debit. For an unavailable jump it does not try to use even a remaining pair of arms. Each row counts **relaxed masks**, not realizations. V/C and the vacant/cut uses of A are assigned at the first applicable view; the assigned charts include both observer orientations when relevant. Occupied means first or last from the long block. The only surviving regular tests are as proved above.

| Orders | Occupied | Masks | V | C | A vacant | A cut | E | R5 | R6 |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 5+2 | none | 56 | 16 | 0 | 39 | 0 | 0 | 1 | 0 |
| 5+2 | first | 56 | 5 | 11 | 10 | 29 | 0 | 1 | 0 |
| 5+2 | last | 56 | 11 | 5 | 29 | 10 | 0 | 1 | 0 |
| 5+3 | none | 67 | 18 | 0 | 48 | 0 | 0 | 1 | 0 |
| 5+3 | first | 67 | 5 | 13 | 11 | 37 | 0 | 1 | 0 |
| 5+3 | last | 67 | 13 | 5 | 37 | 11 | 0 | 1 | 0 |
| 6+2 | none | 378 | 93 | 0 | 261 | 0 | 0 | 0 | 24 |
| 6+3 | none | 470 | 112 | 0 | 333 | 0 | 0 | 0 | 25 |
| 4+4 | none | 79 | 18 | 0 | 60 | 0 | 1 | 0 | 0 |

## 4. Exact local geometry

These are the formulae in the [checker](verify.cpp). Vectors use the ordinary Euclidean scalar product; \(J\) now means rotation counterclockwise by a right angle. Let
\[
 F(v)=\sqrt{1-v^2/4},\quad W=0,\quad R=(D,0),\quad z=WZ,\quad
 s=\frac{z}{2D},\quad f=F(z/D),\quad e=(s,f),\quad Z=ze .
\]
The sign is fixed by \(Z\) above \(WR\). The angle with half-sine \(s\) is the first turn \(a\). We list low constraints; repetitions are allowed, and omitting any other distances is a relaxation. Include the low slot \([2-D^2,1]\) for \(d^2\) in every test.

### Full vacancy F

Use parameters \(D,x=WN_0,z\), and put \(y=RS_0\). From the swapped unit and diameter contacts, in a frame along \(WN_0\) based at \(W\), \(R,S_0\) have projections \((x^2\pm p)/(2x)\) and equal positive heights: the projections sum to \(x\), and the distances to \(N_0,W\), respectively, are one. Hence \(xy=p\), and the height is \(H=F(x-y)\). In this frame the two doubles are \((x/2,F(x)),(x/2,H-F(y))\), since the opposite choices are too far from \(R,W\) respectively (each of \(H,F(x),F(y)\) is at least \(\sqrt3/2\)). In our frame the formulas of [3117, §5][3117] become
\[
\begin{aligned}
 v&=((x+y)/2,-H)/D,\quad N_0=xv,\quad C=S_0-R=-yv,\\
 B&=X-R=y\left(-v/2+\frac{y-2x}{4(F(x)+H)}Jv\right),\\
 Y&=(x/2)v+\frac{x(2y-x)}{4(H+F(y))}Jv .
\end{aligned}
\]
These expressions just rationalize the differences of heights. The minimum slot in F uses
\[
                \max(1/10,D-1)\le m\le q(2-D).
\]
Here \(z\) need **not** be the selected span. Besides this minimum and \(d^2\), the ten base low squares are
\[
 x^2,\ y^2,\ z^2,\ |B|^2,\ |Y|^2,\ 1-p-2B\cdot Y,\
 |Z-N_0|^2,\ 1-2C\cdot Z,\ 1-2B\cdot Z,\ |Y-Z|^2 .
\]
The dot-product forms are \(XY^2,ZS_0^2,ZX^2\), using \(WX=WS_0=RY=1\) and \(RZ=D\).

For the actual further mate \(T\) let \(t=RT\) and \(b=2\arcsin(t/(2D))\). Require \(1/10\le t\le2-D\) and \(zt\ge D(D-1)\), since Ptolemy gives \(D^2\le zt+D\,WT\). Taking consecutive directions as in (3),
\[
 K=T-R=-t(\sin(a+b/2),\cos(a+b/2)),\quad
 w_0=WT^2=D^2-2zt\cos((a+b)/2).
\]
In addition to \(t^2\), require the following five squares:
\[
 \underbrace{w_0,\ w_0-p-2K\cdot N_0,\ |K-C|^2}_{WT,\ TN_0,\ TS_0:\ {\rm low\ or\ unit}},
 \qquad
 \underbrace{|K-B|^2,\ w_0+|Y|^2-2T\cdot Y}_{TX,\ TY:\ {\rm low}} .
\]
Only the square-root and arithmetic versions of these half-angle expressions enter the checker.

### Marked views V and C

Use \(D,z,h\). With \(WT=1\) and \(ZT=D\), put
\[
 j_0=p/(2z),\quad q_0=z/2-j_0,\quad w_1=\sqrt{1-q_0^2},\qquad
 T=q_0e-w_1Je .
\]
The sign follows from \(W,T,Z\) in positive order (the order of the actual terminal rows). Equivalently \(R=(z/2)e-DfJe\) and
\[
 v_0=\frac{z+j_0}{Df+w_1},\quad
 B=T-R=j_0(v_0Je-e),\qquad t^2=RT^2=j_0^2(1+v_0^2).
\]
Indeed \((Df)^2-w_1^2=j_0(z+j_0)\). Clip \(t\) by the mate-span and minimum bounds. For a selection at \(R\), \(m=q(z)\) and \(Y=R+m(-f,s)\). For a selection at \(Z\), \(m=q(t)\) and
\[
              Y=Z+\frac{m}{\sqrt{D^2-t^2/4}}(R+B/2-Z).
\]
Both expressions move toward the midpoint of the two extreme mates.

For row 0 of (2), put
\[
 k_0=p/(2h),\qquad c=(h/2+k_0)/D,\qquad
 g=\sqrt{1-c^2},\qquad v=(c,-g),\qquad N=hv.
\]
Then \(X=(h/2)v+F(h)Jv=R+C\), where
\[
 C=k_0\left(\frac{k_0-h}{F(h)+Dg}Jv-v\right).
\]
The minus intersection has first coordinate at most \(h/2<D/2\), contradicting \(RX\le1\). Here \(R=(h/2+k_0)v+DgJv\) and \(F(h)^2-(Dg)^2=k_0(k_0-h)\). For row 1 rotate these two observers by a half-turn about \(R/2\), giving \(N=R-hv,\ X=-C\); the path itself is **not** rotated.

Besides \(d^2\), the slots measure \(z,t,m,h,ZN,|C|,XZ,XT,XY,YN\) and the remaining \(YT\) or \(YW\) for a selection at \(R\) or \(Z\) respectively, all low. Include \(TN\) allowing a unit. The code expands some differences to reduce dependence on the same interval. For example with \(w_0=WT^2\),
\[
\begin{array}{c|cc}
 &0&1\\ \hline
 TN^2&w_0-p-2B\cdot(hv)&|B+hv|^2\\
 XZ^2&1-2C\cdot Z&|C+Z|^2\\
 XT^2&|C-B|^2&w_0+|C|^2+2C\cdot T
\end{array}
\]
since \(2R\cdot(hv)=h^2+p\), \(2R\cdot C=-p-|C|^2\) and \(2R\cdot Z=z^2\). For a selector \(Y=R+A\) in row 1 use \(|Y-X|^2=1+m^2+2A\cdot(R+C)\) since \(|R+C|=1\). For \(Y=Z+H_0\) use \(RY=1\): in row 0 \(|Y-X|^2=1-p-2C\cdot Y\), in row 1 \(|Y-N|^2=1-p+2Y\cdot(hv)\).

### Equal turns A, E and R

With equal first and second turns, set \(s_3=s(3-4s^2)\), \(c_3=f(1-4s^2)\), the sine and cosine of \(3a/2\). We have
\[
 \begin{aligned}
 T&=R+B,\quad B=-z(s_3,c_3),\qquad WT^2=(D-z^2/D)^2,\\
 Y&=R+m(-f,s),\qquad U=Z+m(c_3,-s_3),\qquad YU^2=(D-2mf)^2,
 \end{aligned}
\]
where \(m=q(z)\). These follow from the consecutive diameter vectors and the two inward bisectors; the projection of each inward displacement along the common diameter is \(mf\), with equal transverse components. Use \(z,m,YT,UW,YU\) as low slots. In A, \(WT\) can be low or unit; require exactly the observer slots from the two V versions together with \(t=z\), but now \(w_0=WT^2\) rather than a prescribed one. The observer \(X\) need not be low to auxiliaries.

For E and R take \(z=\sqrt{D(D-1)}\), so \(WT=1\). In E use just observer \(N\) as above (not \(X\)), adding \(h,ZN,TN,YN,UN\) as low slots. The duplicate \(UW\) slot may be omitted since the calculation needs only necessary conditions. In R, identify vectors with complex numbers, put \(\rho=f-is\) with \(i\) here the imaginary unit, and take
\[
 Q=Z+z\rho^4 e .
\]
Indeed \(ZQ\) is the chord \(WZ\) rotated clockwise by \(2a\). Require \(WQ,QY,QU\) low. For R5 the third selecting isolate is \(H_3=T-m\rho^5\) by the inward bisector at \(T\), and \(WH_3,RH_3,YH_3,UH_3\) are low. In R6 that isolate is not used. These are all genuine original distances.

## 5. Checking the charts

The [source roster](sources.tsv) pins the inputs, including the exact [3117 theorem][3117] and [code][3117v] whose dyadic primitives and spatial cover were adapted. All new charts are replayed here. No recorded rejection count from another chart is treated as a rejection in this proof.

### Parameter domains and labels

Start \(D\) at \([139/128,U/128]\), with \(U=143\) for C, \(144\) for E and R6, and \(148\) otherwise. These bounds include the stated strict scale ranges. All other primary lengths begin in \([3/32,1]\). The primary coordinates are \((D,x,z)\) in F, \((D,z,h)\) in V,C,A, \((D,h)\) in E, and \(D\) in R. In three dimensions bisect the last two coordinates at each of the first three levels and all three thereafter through depth 15. In two dimensions bisect the last coordinate for four levels, then both through depth 14. In one dimension bisect through depth 12. Children overlap at the split; a branch stops on a proved rejection. No primary node limit applies.

Test the stated contact, minimum and angle bounds by enclosing intervals, allowing equality in strict inequalities. Only necessary conditions are tested; in particular equalities are not certified by interval overlap. In F test the secondary \(t\) interval from depth 7 on, bisecting it through five levels at primary depths 7–8 and through depth minus three thereafter. One inconclusive child retains the primary box; only rejection of **both** children excludes a parameter interval.

1. Work with squared low slots. Clip slots to \([\underline{m^2},1]\), rejecting empty intersections. A low-or-unit slot meeting one may be omitted. Sort by increasing upper endpoint. If the last stab does not reach a slot's lower endpoint, append stabs until reached, each the lesser of that slot's upper endpoint and the relevant cap. The first cap is \(\overline{m^2}\), the second \(3733/1000\) times the last stab rounded up, and subsequent caps four times the last stab. Reject if a tenth is needed or if even using all remaining factors of four through the ninth stab cannot reach \(2-\overline{D^2}\).
2. These stabs dominate actual low ranks in order. If another stab is needed, all preceding true ranks are below the current slot. Its upper endpoint therefore bounds the next rank above, as does the selected cap by induction and [1319]. This holds also for intermediate bridge stabs. Thus the test permits fewer than nine true ranks, unused ranks and repeated distances. Sorting before clipping the upper endpoint to one gives the same monotone clipped upper ends.
3. For a population test take a greedy sublist of strictly disjoint primary slots in increasing right-end order, appending only when the preceding chosen interval lies strictly below the next one. If \(k\) are chosen then slot \(l\) (zero based) has actual rank index at most \(10-k+l\) (one based). Its lower endpoint divided by \(4^{9-k+l}\), rounded down, bounds \(m^2\) from below. Maximize these bounds with \(\underline{m^2}\) to obtain \(M\).

### Population and arithmetic

Use the population test at primary depth at least 10 in F (on surviving \(t\) subintervals), 11 in V,C,A, 8 in E, and from the start in R. With \(a_0\) measured sites there must be at least \(23-a_0\) further sites. Every additional site is in the square \([-2,2]^2\) since \(W=0\). Recursively quarter this square. At each candidate square reject a squared anchor contact strictly below \(M\) or strictly above \(D^2\). Require a low contact to every indicated anchor below; for an unflagged anchor omit the slot if it can meet one or \(D^2\), and otherwise add it as low. Reapply the common stabbing test to all required slots of this square and the primary slots.

| Chart | \(a_0\) | Low contacts required for every additional site |
|---|---:|---|
| F | 8 | ordinary doubles \(X,Y\) |
| V | 7 | ordinary double \(X\), selector \(Y\) |
| C | 7 | selector \(Y\) only |
| A | 8 | selectors \(Y,U\) only |
| E | 7 | selectors \(Y,U\) |
| R5 | 8 | selectors \(Y,U,H_3\) |
| R6 | 7 | selectors \(Y,U\) |

A surviving square with squared diagonal below \(M\) merges into an earlier rectangle only when the new enclosing rectangle also has squared diagonal below \(M\). If no merge occurs, start a new rectangle once the squared side is below \(M/256\); otherwise subdivide. Thus each rectangle accounts for at most one site. Reaching \(23-a_0\) rectangles or exceeding 7,500 visits is **inconclusive**, not a rejection. A completed smaller cover excludes the box, without requiring the same relaxed palette at different auxiliary squares.

Endpoints are signed integers in units of \(2^{-34}\); the checker uses all four interval-end products in signed 128-bit arithmetic and rounded shifts. Positive reciprocal bounds round down and add one upper grid unit. A floating square-root seed is corrected by exact integer-square comparisons with one upper grid unit added. Real radicands and squared lower bounds can be clipped at zero. The lower grid bounds at \(1/10\) and \(1/100\) round down. The grid value floored at \(1/5\) is safely above .181, including for \(q(2-D)<q(1)<.181\). All divisions are by positive intervals. Intermediate grid magnitudes are checked below \(2^{61}\) before storage in the interval operators, the sum of two such magnitudes fits in 64 bits, and their product fits in 128. The fixed growth multiplier is applied only to a stab at most one. Run with assertions enabled.

### A failed relaxation and the onward-mate check

As a reproducibility control, the checker first examines the following closed box in \((D,WN_0,WZ)\), giving endpoints in the same grid units:
\[
 [19394134016,19394428928]\ \times\
 [8999452672,8999927808]\ \times\
 [6122029056,6122504192].
\]
The seven-anchor relaxation of F, **omitting** \(T\), leaves it open: the bounds and stabbing tests pass and the population cover reaches sixteen rectangles after 1,373 visits. The near-coincidences include \(WN_0,RS_0\) and \(RX,WY\); these are interval overlaps, not imposed equalities. Neither a common palette nor a simultaneous configuration is witnessed. Restoring the actual diameter \(ZT\), \(t=RT\) low, and \(TX,TY\) low while allowing \(WT,TN_0,TS_0\) to be low or unit rejects the whole box in 31 secondary visits, with no spatial search. The control is not used to bypass any part of the full domain.

### Results and reproduction

The [literal replay](replay.txt) counts primary nodes, final rejections by basic bounds, label stabs, and the secondary test (including population), open terminal nodes, secondary \(t\)-visits and auxiliary square visits. Across the thirteen charts there are **6,153,965** primary nodes, **967,503** secondary turn visits and **348,150,752** auxiliary visits, excluding the standalone control. Every open count is zero:

~~~text
chart nodes bounds stabs secondary open bridge visits
F 171089 10251 78168 61275 0 967503 83120
VR0 1062625 41674 688890 199224 0 0 75477876
VZ0 960433 27609 664015 148746 0 0 58472222
VR1 1251669 64105 857548 173547 0 0 61964303
VZ1 1446765 72012 956918 236979 0 0 92364113
CR 666585 24674 424238 134341 0 0 41112821
CZ 467449 26587 340760 41662 0 0 17275130
A0 66177 19652 38060 184 0 0 65212
A1 56381 12446 36581 296 0 0 113356
E0 2549 204 857 844 0 0 645541
E1 2145 221 552 829 0 0 474737
R5 49 1 0 24 0 0 42103
R6 49 2 0 23 0 0 60218
~~~

Thus every view required in §§2–3 is impossible, proving the theorem.

~~~sh
sha256sum -c 3124.sha256
python3 -IB ledger.py | diff -u ledger.txt -
g++ -std=c++20 -O3 verify.cpp -o verify
./verify | diff -u replay.txt -
~~~

The [lineage patch](from-3117.patch) from [3117 source][3117v] is optional: apply it with `patch -o rebuilt.cpp original.cpp < from-3117.patch` and compare `cmp rebuilt.cpp verify.cpp`.

An individual row may be run by passing its chart name, e.g. **CZ**, as the only argument; the regression control is always run. The proof is not a formalization or an external peer review.

[1319]: https://github.com/blakestone-x/math/blob/679e446f12ad18f83039a92e270f0a33454f5549/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[1960]: https://github.com/blakestone-x/math/blob/4b223997621c3016345b7326eff6cb95a9cd8826/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[1964]: https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[2199]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[3117]: https://github.com/blakestone-x/math/blob/de9f9779a7279851fe60c811645502013fe78709/Erdos-132-convex-lattice/two-component-large-displacement-pins-3117/theorem.md
[3117v]: https://github.com/blakestone-x/math/blob/de9f9779a7279851fe60c811645502013fe78709/Erdos-132-convex-lattice/two-component-large-displacement-pins-3117/verify.cpp
