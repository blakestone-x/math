# Opposing junctions cannot mix full and incomplete marks

**Theorem.** In the nineteen-point exactly-nine-distance, seven-hull three-pair sector of the [full-support reduction](../n19-h7-three-pair-full-support-1249/theorem.md), at most **446 of 6,480** labeled rows survive. Among the 420 with nine inner-diameter-active sites only 56 survive, none with six inner diameter pairs. This is a necessary incidence restriction, not a realizability result or a solution of the sector.

We first apply the [directional flank test](../n19-h7-active-seventeen-spoke-trapezoids-1276/theorem.md). Its proof needs a spoke at every center, not four marked hull pairs. For each hull pair at the second length, at each end take the first list endpoint if the marked ray precedes all diameter rays there and the last otherwise. Skip singleton lists as sources. Every inner diameter neighbor of the selected endpoint must contact the other end of the marked pair. This leaves 1,564 rows.

## A geometric incompatibility

Normalize the second length to one, the diameter to \(D>1\), and write \(R<1\) for the inner diameter, also the third-largest length. All hull-inner lengths are at most one. Consider four distinct hull vertices \(P,B,Q,F\) and inner sites \(Z,W\) with
\[
 PQ=BF=D,\quad PZ=BZ=QW=FW=1,\quad ZW=R,
 \qquad BP,FQ\le R,\qquad BQ,PF\le1 .
\]
The two disjoint diameters cross. Count one mark for each of \(BQ,PF\) that equals one; any unmarked leg is at most \(R\). Call two marks full and zero or one incomplete.

**Claim.** If a full instance occurs then no incomplete one occurs anywhere in the same set. They need not share any vertex.

Put \(p=D^2-1\) and \(\Delta=1-R^2\). In a full instance with bases \(a,b\), the [trapezoid calculation](../n19-h7-active-seventeen-spoke-trapezoids-1276/theorem.md) gives \(p=ab\) and
\[
 R=\sqrt{1-a^2/4}+\sqrt{1-b^2/4}-\sqrt{1-(a-b)^2/4}.
\]
At fixed product this increases with \(\sqrt{1-(a-b)^2/4}\), by the derivative in that calculation. Thus \(R\le 2l-1\) with \(l=\sqrt{1-p/4}\), giving
\[
                     \frac{\Delta}{p}\ge K=\frac{l}{1+l}.             \tag{1}
\]

### Coordinates for an incomplete instance

Choose names so that \(q=BQ\ge PF\); thus \(q=1\) in the one-mark case. Let
\[
 s=BP,\quad c=FQ,\quad u=\frac{D^2-q^2}{sc},
 \qquad k=\frac{p}{D^2-q^2}.
\]
By Ptolemy's inequality, \(D^2\le sc+q\cdot PF\le sc+q^2\). Consequently \(s,c,u,k\in(0,1]\), \(p=uksc\), \(q^2=1-u(1-k)sc\), and \(k=1\) for one mark. With no marks \(q\le R\), so
\[
                         k(1+K)\le1.                               \tag{2}
\]

We may restrict to \(q>1/2\). Otherwise the angles at B between BP and BF and at F between FQ and FB are each less than 30 degrees, since P and Q lie within \(1/2\) of F and B respectively and \(D>1\). But \(\angle PBZ=\arccos(s/2)>60^\circ\), and \(FZ\le1\) forces \(\angle FBZ\le\arccos(D/2)<60^\circ\). Hence Z lies across BF from P and at perpendicular distance greater than \(1/2\) from BF. Likewise W lies across BF from Q at perpendicular distance greater than \(1/2\). Since P,Q are on opposite sides this contradicts \(ZW<1\).

Set \(B=0,Q=q\) in complex coordinates and reflect to put F below the real axis. Indeed BF lies strictly between BP and BQ, so P is below too. Define
\[
 A=\frac{c-us}{2q},\qquad J=\frac{s-uc}{2q}.
\]
By taking horizontal projections in the triangles,
\[
 F=q+c(-A-i\sqrt{1-A^2}),\qquad P=s(J-i\sqrt{1-J^2}).
\]
In the one-mark case, substituting \(q=k=1\) gives
\[
 1-PF^2=2sc\big(\sqrt{1-A^2}\sqrt{1-J^2}-AJ-u\big).
\]
As \(PF\le R\), (1) thus requires
\[
             \sqrt{1-A^2}\sqrt{1-J^2}-AJ\ge u(1+K/2).              \tag{3}
\]

Write
\[
 \gamma=\arcsin(c/2)-\arcsin A,\qquad
 \delta=\arcsin(s/2)-\arcsin J
\]
with principal branches. The circle intersections are
\[
                     Z=e^{-i\delta},\qquad W=q-e^{i\gamma}.
\]
Indeed the ray BP has argument \(-\arccos J\); rotating by \(+\arccos(s/2)\) gives BZ. The other choice has negative real part, since
\(90^\circ<\arccos J+\arccos(s/2)<270^\circ\)
using \(J\le s/(2q)\) and, more directly, \(J\le s/2\) as shown below. It would give \(QZ>1\). Likewise rotating QF clockwise by \(\arccos(c/2)\) gives QW; the other choice has positive real component from Q and would give \(BW>1\). For the bounds just used, set \(L=(1-k)/(1+q)\); then
\[
 1-q=usc L,\quad
 c/2-A=us(1-Lc^2)/(2q)>0,\quad
 s/2-J=uc(1-Ls^2)/(2q)>0.
\]
In particular \(0<\gamma,\delta<\pi\).

### Gap calculation without small denominators

Define
\[
 M=\cos\big((\arcsin(c/2)+\arcsin A)/2\big),\qquad
 N=\cos\big((\arcsin(s/2)+\arcsin J)/2\big).
\]
Both are positive. By the sine difference formulas,
\[
 G=\frac{1-Lc^2}{4Mq},\quad T=\frac{1-Ls^2}{4Nq},\qquad
 x=\sin(\gamma/2)=usG,\quad y=\sin(\delta/2)=ucT .
\]
Now \(R^2=|e^{-i\delta}+e^{i\gamma}-q|^2\). At \(q=1\) the deficit from one is \(8xy\cos((\gamma+\delta)/2)\); changing the subtracted real number to q while keeping the angles fixed subtracts \((1-q)(2\cos\gamma+2\cos\delta-1-q)\) from this deficit. Hence (1) requires
\[
 \frac{\Delta}{usc}
 =8uGT\big(\sqrt{1-x^2}\sqrt{1-y^2}-xy\big)
       - L(3-q-4x^2-4y^2)\ \ge\ kK.                              \tag{4}
\]

The exact interval checker `gap.py` excludes (3),(4) jointly on the one-mark cube \((s,c,u)\) with \(k=1\), and (2),(4) jointly on the zero-mark four-cube \((s,c,u,k)\). Each initial interval is closed from zero to one. The positive variables canceled above need not be bounded away from zero. Arithmetic uses integer multiples of \(2^{-40}\) with outward rounding, including integer square roots for nonnegative radicands and reciprocals only at certified positive denominators. Intersect the enclosure for \(q^2\) with \([1/4,\infty)\) using the proved bound. To compute \(M,N\) use
\[
 \cos((\arcsin a+\arcsin b)/2)
 =\sqrt{(1+\sqrt{1-a^2}\sqrt{1-b^2}-ab)/2}.
\]
Bisect every variable on any unresolved box. The one-mark test has 323 leaves; the zero-mark test has 3,241. No box remains. This proves the claim.

## Enumeration and replay

For each surviving directional row test every inner diameter pair whose two ends are each shared by two centers. Try both pairings across these two center pairs as the diameters, requiring four different centers, the two base lengths below one, and neither leg a diameter. The tests use the complete hull diameter and second-length lists and identify shared sites from the endpoint lists, since smooth sites are never junctions. A full instance plus either incomplete type rejects the row.

Run with Python 3.10+ and assertions enabled:
```sh
python3 ../n19-h7-three-pair-full-support-1249/verify.py --residual > rows.txt
python3 gap.py
python3 verify.py rows.txt
```
See `receipt.txt` for the split. The directional test rejects 4,916 rows, the one-mark incompatibility rejects 1,020 more, and the zero-mark incompatibility rejects another 98. Of the 446 remaining rows, 170 have a full instance and 276 have none. Add `--residual` for the retained rows or `--ledger` for the by-index decision and tuples \((P,B,Q,F,Z,W)\) keyed by mark count. The counts concern coarse incidence labels only, not smooth placements.
