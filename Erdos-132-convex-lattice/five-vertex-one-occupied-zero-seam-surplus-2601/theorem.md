# The five-vertex endpoint at zero retained unit surplus

Let the nontrivial part of the diameter graph of a finite set \(S\) of \(n\) distinct plane sites consist of a bare five-vertex path \(P_1,\ldots,P_5\) and a separate edge. Normalize the two largest lengths to \(D>1\) and \(1\); write \(d\) for the third, \(m\) for the minimum, \(p=D^2-1\), \(\delta=1-d^2\), and \(\lambda=\mu(1)-n\). Multiplicities count unordered pairs. A cut is a unit pair of diameter isolates. A jump is one of the two opposed pairs of gaps between the path and the separate edge, occupied when cuts join its shores. A pin has neither a diameter nor a unit partner. A selected seam is an isolate at unit distance from both diameter mates of a path pivot; write \(j_s\) for the number of selected seam sites.

**Theorem.** Suppose exactly one jump is occupied, there is a pin, \(j_s\ge1\), \(\lambda=j_s\), and \(\delta/m+m\le\sqrt3\). Then \(\mu(d)\le n\). Thus the distinct distances \(D,d\) each occur at most \(n\) times. There is no order or palette restriction.

This gives the zero-retained-surplus, five-vertex, one-occupied endpoint left open in [2597][deletion]. Together with that result it covers the low-ratio selected-seam/pin regime \(\lambda\ge j_s\) for all bare paths on at least five vertices plus a separate edge with at least one cut. Neither paper in this comparison asserts the case \(\lambda<j_s\) or the no-cut case.

## 1. The exact retained overrun

Orient the path from the occupied toward the vacant jump. In the notation of [2579][path] the strict polygon \(H\) of active and cut sites is
\[
 P_1,P_3,P_5,A,[G],P_2,P_4,B,[L].
\]
The last sites on the two cut lists are \(G_e,L_e\); the first are \(G_1,L_1\). The possible vacant legs are \(P_5B,P_4A\), and the two ordinary vacant junctions are \(J=J(P_5,A)\) and \(K=J(P_4,B)\). The letters \(J,K\) denote the inward geometric unit intersections even when not selected. Let \(Y_h\) be the inward geometric seam with pivot \(P_h\), \(h=2,3,4\).

Use [2597 §1][deletion] on the **original** set: \(D\le2/\sqrt3\), \(D\le\sqrt2\,d\), every selected seam has exactly its two unit supports and no cut partner, and every original \(d\)-neighbor of one is unit to its pivot. Also for any original active vertex \(U\) and any site \(T\) with \(UT\in[m,1]\), at most one unit neighbor of \(U\) is at \(d\) from \(T\). These are local consequences of the original cut geometry, \(m< w=\sqrt{D^2-1/4}-\sqrt3/2\) from a selected seam, and the assumed low ratio. They apply at \(t=5\) without making the global 2597 conclusion there. The bound \(\delta\le p-2w^2<p\) there in particular preserves the local contact hypotheses. No minimum in the retained set is substituted for \(m\).

Delete all selected seams. There are \(n'=n-j_s\) sites and unit surplus zero; all cut and active marks, pins and the polygon \(H\) persist. The disappearance of the original length \(d\) would give \(\mu(d)\le j_s\), so assume it remains. Let \(a=7\) be the active count, \(c_H=|G|+|L|\) the cut-site count, \(s\) the number of singles, \(j\) the number of actual vacant doubles \(J,K\), \(i\) the pin count, and \(\ell,b,k_0,g-1\) the numbers of missing vacant legs, missing switches, missing arms, and breaks in the occupied cut staircase. The exact [2579 §1][path] ledger is
\[
 n'=a+c_H+s+j+i,\qquad j-\ell-b-k_0-(g-1)-i=0,\qquad 1\le i\le j\le2.
\]
A singleton bonus on the occupied strip is absent by [2597 §2][deletion], whose local equal-diagonal argument needs just the original low ratio, \(m<w\), and the four actual arms if a bonus is to occur. The closed-strip contact bound is therefore \(c_H-1+k_0\); outside the strip the joint \(H\) and supported-to-\(H\) bound is \(a+s+\ell+b\), by the six slots of [2579 §2][path] and the absent marks. There is no five-step pair in a path of five vertices. The six listed source sites are distinct at \(t=5\), as checked in that source. Each active column with \(s_U\) singles has bound \(1+s_U\), before the separate missing-leg/switch charges. The sole interior column is \(P_3\); it has no preset slot.

Here are the smaller contact bounds used in this count. All are local, not applications of a \(t\ge6\) global result.

* For a single actual vacant double, all arms, legs and switches occur. The lone pin has no supported contact by [2597 §2][deletion] (virtual full-leg junction comparison and short-arc bracketing); it has at most two contacts in \(H\). Among supported sites, [2579 §4][path] lists at most two ties when \(K\) is actual. When \(J\) is actual and \(K\) absent the two potentially simultaneous ties of an \(R=P_4\) single to \(J\) and a \(P_5\) single are excluded by the one-per-unit-neighborhood bound at \(P_5\); both targets are unit to \(P_5\). This leaves at most two supported ties.
* With two actual doubles and all arms present, the same [2579 §4][path] local list gives at most one supported tie, \(JK\). Each pin sees both actual doubles strictly within \(d\) by the opposite-base cap argument of [2597 §2][deletion], which does not need the legs to be marked. It sees all bracketed singles strictly within \(d\) too and has at most two contacts in \(H\). If there are two pins then all marks are intact and the staircase is connected; they cannot tie each other by [2597 §4, “Two doubles, two pins”][deletion]. That argument depends only on the pin chord crossing every diameter and unit pair, intact legs blocking the vacant jump, and both occupied thresholds being separated by the connected single-step staircase. These hypotheses hold here.
* With a missing arm there are two actual doubles, full legs and switches, one pin, and a connected staircase. There are at most two supported ties by [2579 §4, “Two actual doubles”][path]. If the arm at \(P_2\) is the missing one, attaining two requires both \(JK\) and a tie between a \(P_2\) single and a \(P_1\) single: the same source explicitly eliminates the alternative adjacent \(P_3\) pivot. If the arm at \(P_1\) is missing, that leaf cannot supply the extra single's partner. The pin has at most two contacts and only in \(H\), by the local missing-arm check in [2597 §4][deletion]. In that check the possible troublesome support is precisely the active endpoint losing its arm: a putative exposed single in the occupied gap is excluded by the actual opposite arm and first/last cut; one in the opposite seam gap is excluded by the two radial steps toward the mates of that support (here \(P_2\) has mates \(P_1,P_3\), and \(P_1\) is a leaf); and, for a separate-edge support, one in the opposite ordinary gap is excluded by the full-leg trapezoid and the actual near double. Those are the available gaps also at \(t=5\); neither an additional interior column nor a minimum in the retained set enters these checks.

Summing, if \(j=2,i=2\), the bound is \((c_H-1)+(a+s)+1+4=n'\). If \(j=2,i=1\) and the one debit is a missing leg, missing switch or staircase break, the bound is at most \((c_H-1)+(a+s+1)+1+2=n'\). If \(j=i=1\), the bound is \((c_H-1)+(a+s)+2+2=n'+1\). If \(j=2,i=1,k_0=1\), it is \(c_H+(a+s)+2+2=n'+1\). In a retained overrun all these last two cases' bounds must be attained: in particular every active column saturates, and both supported ties occur. Otherwise there are at most \(n'\) retained \(d\)-pairs and at most \(j_s\) restored ones. It suffices in the overrun to prove that the selected seams restore **no** \(d\)-pairs.

## 2. The saturated interior column and the seam bounds

At \(P_3\) saturation forces exactly one single \(T_3\), contacting both \(P_1,P_5\). Take \(P_3=0\), \(T_3=(1,0)\), and its diameter mates at \(D(\cos\alpha,\pm\sin\alpha)\). The two exterior turns have common half-angle \(\beta\) by the two marked-switch identities and their strict monotonicity in [2579 (6)][path]. Write \(c=\alpha+\beta\) and \(h=2D\sin\beta=P_3P_1=P_3P_5\). The row neighbors are \(h(\sin c,\pm\cos c)\), and
\[
 p=8D^2\sin\alpha\sin\beta\cos c,\qquad
 \delta=2h(\sin c-h/2),\qquad \delta/p<8/11.
\]
Both half-angles lie in \((0,\pi/6)\). In fact \(c<\pi/4\): otherwise \(\alpha,\beta>\pi/12\), giving \(p/D^2>4\sin^2(\pi/12)=2-\sqrt3>1/4\), contrary to \(D\le2/\sqrt3\).

Let \(\gamma=\arcsin(h/2)\). Then \(0<\gamma<c\), since \(\delta>0\). After choosing the signs so that \(P_1\) is at polar angle \(-(\pi/2-c)\), \(Y_2\) is on the \(P_3\) unit circle at polar angle \(\phi=c-\gamma\) and \(Y_4\) is its reflection. The unit intersection formula gives this inward branch (the other has negative inward normal). Since \(\gamma>\beta\), \(0<\phi<\alpha\), and since \(c<\pi/4\), \(0<\phi<2(\pi/2-c)\). The unit-circle comparison therefore gives \(Y_2P_5<T_3P_5=d\) and \(Y_4P_1<d\).

Write \(Y_3=(r_3,0)\). Then \(p=2D\cos\alpha\,r_3-r_3^2\) and \(r_3<w<1/4\) by [2597 §1][deletion]. Thus
\[
 1-Y_2Y_3^2
 >2r_3\cos\alpha-r_3^2
 > (8/11)(2D\cos\alpha\,r_3-r_3^2)>\delta.
\]
The middle comparison follows from \((22-16D)\cos\alpha>3r_3\) using \(D<6/5\), \(\cos\alpha>4/5\). The first uses \(\phi<\alpha\). By reflection \(Y_4Y_3<d\) also. These are valid for virtual seam junctions.

If \(Y_3\) is selected it has no \(d\)-neighbor. Such a target must be unit to \(P_3\); the switch/arm/leg list gives no active or cut unit mark at this pivot, and its only original unit neighbors are \(T_3\) and any selected terminal seams. The latter are below \(d\); and
\[
  \delta\le m(\sqrt3-m)\le r_3(\sqrt3-r_3)<1-(1-r_3)^2
\]
gives \(Y_3T_3=1-r_3<d\). Here the increasing part of \(x(\sqrt3-x)\) contains \([m,r_3]\).

The original visible-flank rule and unit-to-pivot restriction in [2597 §1][deletion] now leave only \(L_e\) or \(P_2\) singles as possible targets of a selected \(Y_2\), and \(A\), an actual \(K\), or \(P_4\) singles for a selected \(Y_4\); \(Y_3\) was already excluded as a target. If the \(P_2\) arm is intact, its singles are bracketed by the actual \(L_e\) and the virtual \(Y_3\); both are within \(d\) from \(Y_2\), so the strict short-arc comparison excludes all those singles.

In both retained overrun profiles \(\ell=0\), so \(P_4A=1\) whether or not \(K\) is selected. On the unit circle at \(P_4\), take angles in the inner half-plane from \(P_4B\). The seam junction \(Y_3\) is strictly inside the \(B\)-unit disk by the absence of a third tight support, whereas \(A\) is outside it because \(AB=D\); both are on the strict inner side of \(P_4B\). The distance to \(B\) is strictly increasing in that angular coordinate in \((0,\pi)\). Thus \(K\), the inward intersection with the \(B\)-unit circle, lies strictly between \(Y_3,A\) on the short \(P_4\) unit arc. The singles at \(P_4\) lie strictly between their actual or virtual bounds \(Y_3,K\). Since \(Y_4Y_3<d\) and \(Y_4A\le d\) for a selected \(Y_4\), clipping this short \(P_4\) unit arc by the \(d\)-disk at \(Y_4\) excludes both \(K\) itself and all \(P_4\) singles as possible ties. This leaves only \(A\) for \(Y_4\).

## 3. Reciprocal obstruction for either terminal

Here is a local identity that rules out an occupied end tie and one of the vacant-end ties. Use the inward normal and the transverse coordinate along the base consisting of \(P_3\) and the terminal row neighbor, with that neighbor at \((0,h)\). Let \(U\) be the corresponding pivot \(P_2\) or \(P_4\), \(Y\) its seam. In these coordinates
\[
 P_3=0,\quad U=(D\cos\beta,h/2),\quad Y=(\cos\gamma,h/2),\quad r=UY=D\cos\beta-\cos\gamma>0 .
\]
Suppose a site \(C\) is unit to the terminal row neighbor, at \(d\) from \(P_3\), and within \(d\) of \(U\). Then
\[
 C=(\cos c,h-\sin c).
\]
Indeed subtract the two circle equations to get its transverse coordinate; the negative normal value \(-\cos c\) would put it farther than one from \(U\). Suppose a further site \(L_*\) satisfies \(L_*Y=d\), \(L_*C=L_*U=1\), and \(L_*P_3\le d\). The first two prescribed radii are the swapped radii of \(P_3=0\) about \(Y,C\). Thus \(L_*\) is either the central image \(C+Y\) or the reflection \(\delta(Y-C)/q^2\), with \(q=|Y-C|>0\). The former violates \(L_*P_3\le d\) by its normal coordinate \(\cos c+\cos\gamma>1\). In the reflected case, putting \(v=\cos\gamma-\cos c\) gives
\[
 L_*U^2=1+p-\delta-2\delta rv/q^2 .
\]
For example, \(U=Y+r(1,0)\), \(2Y\cdot(Y-C)=q^2+\delta\), and direct expansion gives this identity. Write \(M=(c+\gamma)/2\), \(H_0=(c-\gamma)/2\); then \(q=2\sin H_0\), \(v=2\sin M\sin H_0\), and \(\delta=4h\cos M\sin H_0\). Consequently \(2\delta rv/q^2=2hr\sin(c+\gamma)\). But the marked identity for \(p\), and \(D\cos\beta=\cos\gamma+r\), give
\[
 \frac{p-\delta-2hr\sin(c+\gamma)}{2h}
   =\sin(2c-\gamma)-\sin c+r\{\sin(2c)-\sin(c+\gamma)\}>0 .
\]
For both sine differences the two arguments are increasing and their sum is less than \(4c<\pi\), so each is positive. This contradicts \(L_*U=1\).

If a selected \(Y_2\) ties \(L_e\), it occupies the unique slot \(P_1\to L_e\), precluding any retained single's use of that slot. Saturation of \(P_1\) therefore forces no singles there and the table's only remaining assignment, \(G_eP_3=d\), in slot \(P_1\to P_3\). Apply the reciprocal obstruction with \(C=G_e,L_*=L_e,U=P_2\). The last cut \(G_eL_e\), intact \(L_eP_2\), and unit \(G_eP_1\) give its units; \(G_eP_2,L_eP_3\le d\) by the original mark list.

If a selected \(Y_4\) ties \(A\), saturation at \(P_5\) similarly implies no singles at \(P_5\), with \(JP_3=d\) or \(BP_3=d\) in its remaining slot. In the first case \(J\) is actual; apply the same obstruction at the reflected base with \(C=J,L_*=A,U=P_4\). Indeed \(JA=JP_5=AP_4=1\), and \(JP_4,AP_3\le d\). In the second case, if \(J\) is actual, work on the \(P_5\) unit circle. The \(B,Y_4\) rays are both above \(P_5P_4\) and acute from it, with \(A\) below, by the strict polygon order and [2579 §4, test 2][path] (the \(P_5P_3\) seam bound has positive angle there). Both rays are on the inner side of each of the ordinary side \(P_5A\) and the seam side \(P_5P_3\); for \(Y_4\) this uses its inward choice. The short arc between them stays on those sides. The \(A\)-distance varies continuously from \(D\) to \(d\), meeting the unit level at the unique inward \(P_5A\) junction \(J\) in its interior. On the inner side of \(P_5P_3\) the \(P_3\)-distance is strictly monotone with angle from that side; its endpoint values here are \(d,1\). Thus \(d<JP_3<1\), impossible for an actual site. If \(J\) is absent, the actual-double count is \(j=1\), with sole double \(K\). Attaining two supported ties then requires a \(P_5\) single tied to \(K\) by [2579 §4][path], contrary to the \(P_5\) column conclusion. Thus no selected \(Y_4\) restores a pair in an overrun.

Finally consider a selected \(Y_2\) with the \(P_2\) arm missing. Since \(L_eP_2\ne1\), only a \(P_2\) single could tie \(Y_2\). In the overrun, both allowed supported ties must occur: \(JK\) and \(TQ=d\) with \(T\) a \(P_2\) single, \(Q\) a \(P_1\) single. The geometric bound \(Y_3\) at \(P_2\) is strictly within \(d\) of \(Q\) by the seam height comparison at its pivot \(P_3\), which is not the support of \(Q\); it is strictly within \(d\) of \(Y_2\) by §2. For either target the same farthest angular single away from \(Y_3\) is the only possible tie, by the short-arc comparison in [2579 §4][path] and the fact that all these single-to-target distances are at most \(d\). Hence a \(Y_2\) tie would also be to \(T\). But \(Q,Y_2\) are both unit to \(P_1\), and \(P_1T\in[m,1]\); the original one-per-unit-neighborhood bound from §1 forbids simultaneous \(TQ=TY_2=d\).

In the retained overrun every selected seam thus restores zero \(d\)-pairs. Since \(j_s\ge1\), the original multiplicity is at most \(n'+1\le n\). The diameter occurs on the four path edges and the separate edge, so is a distinct rare length. All arguments are analytical. No priority or external review claim is made.

[path]: https://github.com/blakestone-x/math/blob/56a2da17afb82989e9ee5ea1c0fc913a432a8159/Erdos-132-convex-lattice/bare-path-edge-one-occupied-all-orders-2579/theorem.md
[deletion]: https://github.com/blakestone-x/math/blob/16272f5fbd0f0cc9cb2674e95f70a389c41fad43/Erdos-132-convex-lattice/seam-deletion-zero-surplus-2597/theorem.md
