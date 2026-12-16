# Three or more missing occupied arms in the original upper middle band

**Theorem.** In the original upper band \(p-2\sigma^2\le\delta<p\) at \(n\in\{25,26\}\), with three largest attained lengths \(D>1>d\), \(p=D^2-1,\delta=1-d^2,\sigma=D-1\), use the original minimum lower bound \(\sqrt{D^2-1/4}-\sqrt3/2\), original diameter forest with \(h\ge4\) nontrivial components and a true retained path of order \(R\ge8\). There are no original hidden leaves and all original switches are marked. Permit arbitrary original pins and missing original vacant crossed legs. If at least three actual occupied arms are missing, two original distances are rare (each on at most \(n\) pairs). Together with [3318][one], this leaves only exactly two missing occupied arms in this scoped upper-band family. It makes no claim about missing switches or unrestricted Erdős #132.

Assume failure. The original selected-seam and six-induced-edge arguments used in [3295][arm] give no selected seam and \(D<26/25\), so \(p<51/625\) and \(d^2>574/625\). There is at most one actual ordinary double per vacant jump and none at an occupied jump. Let \(w,b,i\) count missing occupied arms, missing vacant legs and pins. Let \(B,T=h-B-1\) denote bare components and nonbare components other than the chosen long path, \(q,g,c\) occupied jumps, cut components and cut ends, \(f,j,e\) empty vacancies, actual doubles and actual singles. Write \(A,C\) for the original active and cut sites, and \(F=E\sqcup I\) outside them, with \(I\) the pins and \(E\) the genuine supported singles and ordinary doubles.

## One pair saved at every deficient singleton

At a singleton occupied jump with \(w_J\ge1\) missing arms, at most \(1+w_J=c_J-1+w_J\) strip pairs equal \(d\). To fail this bound, both crossed original active legs and all \(w_J\) missing arms would equal \(d\): the remaining across-list pairs are original diameters, filled unit arms or the actual unit cut. With the two crossed legs equal, the four true actives in cyclic order \(W,N,R',S'\) form the original centered trapezoid
\[
 W=(-z/2,0),\ N=(z/2,0),\ R'=(u/2,H),\ S'=(-u/2,H),\qquad zu=p+\delta,\quad H^2=d^2-(z-u)^2/4.
\]
This is the opposite-side squared-length subtraction in [3317][two]. The two ordinary spans are positive and at most one; hence \(H>4/5\). Original cut ends \(G,L\) sit outside the respective ordinary sides \(WN,R'S'\) in their original exposed gaps. Accordingly their vertical offsets from the opposite shores satisfy \(A_0>H,\ B_0>H\), in coordinates \(G=(x_G,H-A_0), L=(x_L,B_0)\). The strict cut exposure follows from their actual unit mate disks and original gap order; a cut end cannot be on the segment between the two active endpoints of its gap.

Let \(r_G,r_L\in\{0,1,2\}\) be the numbers of missing arms incident to the actual cut ends. These incident arm distances equal \(d\) for missing arms and one otherwise by assumption. Squared-distance differences give \(x_G=0\) if \(r_G\) is even, \(|x_G|=\delta/(2u)\) if it is odd, and
\[
 A_0^2=1-u^2/4-r_G\delta/2-x_G^2 .
\]
Reflect for \(L\) with \(z\) in place of \(u\). If \(r_G=1\), multiply \(A_0^2-H^2\ge0\) by \(4u^2\) and use \(zu=p+\delta\) to get \(u^2\le(p+2\delta)/2\). If \(r_G=2\), the same comparison is \(z^2/4-(p+\delta)/2\ge0\), forcing \(z\ge2u\). When both ends have a missing arm, \((r_G,r_L)=(1,1)\) would force \(zu\le(p+2\delta)/2<zu\); \((2,1)\) forces \(z^2\ge2zu>(p+2\delta)/2\) but also \(z^2\le(p+2\delta)/2\); reflect for \((1,2)\). For \((2,2)\) both \(z\ge2u\) and \(u\ge2z\) are impossible.

One missing arm concentrated at one end was proved in [3317][two]. For exactly two concentrated at one end, take \(r_G=2,r_L=0\). Both horizontal offsets vanish. Put \(A_0=\sqrt{d^2-u^2/4},B_0=\sqrt{1-z^2/4},\eta=A_0-H>0,K=\eta(A_0+H)=z^2/4-(p+\delta)/2\). The actual cut length obeys
\[
 GL^2=(B_0+\eta)^2=1-z^2/4+\eta(2B_0+\eta).
\]
If \(B_0\le H\) then the last added term is at most \(K<z^2/4\). Otherwise \(B_0^2-H^2=(\delta-p)/2+u^2/4\le u^2/4\), and \(A_0,B_0,H>4/5\). Therefore
\[
 \eta(2B_0+\eta)-K={2K(B_0-H)\over A_0+H}
 <25Ku^2/128\le25(p+\delta)^2/512<(p+\delta)/2 .
\]
Again \(GL^2<1\), impossible for the actual unit cut. These cases prove the count at every deficient singleton. For any nonsingleton use the original arbitrary-arm local turn, end and simultaneous-step strip charge \(c_J-1+w_J\) of [2678 §2][transfer], as in [3295][arm]; the discarded low-band scalar comparison was only a singleton condition. Thus every deficient occupied jump saves at least one from \(c_J+w_J\), as does any nonsingleton even if intact. A fully marked singleton costs at most \(c_J\).

## Original simultaneous charges and supported forest

Retain the original active/cut polygon and all real switches. Combine the local vacant-leg analysis of [3297][legs] with the local missing-arm analysis of [3295][arm], not either global theorem with different hypotheses. The real scans still pass actual units on every necessary passage; for a missing complementary vacant leg the same [3297][legs] Ptolemy substitute uses cross-component distances at most one, not an inferred unit. The at most \(b\) direct vacant pairs are separate. A noninternal exceptional occupied mixed \(XYZ\) pair arises only when its own complementary arm \(VE_0\) is missing, but \(PV=QF_0=1\) are actual passed units in the true word \((P,U),(Q,U),(Q,V),(E_0,F_0)\). As in [3295][arm], the missing active arm end \(V\) fixes the true bounding diameter \(QV\), that end of the occupied jump and its first exact cut \(E_0F_0\); the immediate original inward row step from \(Q\) fixes \(P\). Thus each missing arm pays at most one such original pair. Other arrivals use the normal actual-arm idle comparison or true exterior slot. This logic holds independently at each deficient jump and never adds a second noninternal charge to the same exceptional pair. Missing arms do not change original cells, immediate neighbors, actual unit-source predicates or the pin geometry.

After excluding those exceptional pairs, there are at most \(a-\Lambda+k\) standard exterior pairs, with \(\Lambda\ge R-4\) and
\[
 k\le\min(e,T+2b+w,\lfloor(e+2b+w)/2\rfloor).
\]
This is the original column argument of [3295][arm]/[3297][legs]: every full column needs a single, the only possibilities are genuine true \(P_3\) pivots or original damaged terminal columns (at most two damage centers per missing vacant leg, one per absent arm); an intact full column needs two singles, and the possibly damaged full columns only one. The real interior switch comparisons still leave the strict interior of the original long path empty. Pins cost at most \(2i\) pairs into the original \(A\cup C\) jointly, by the local cap of [3291][pin].

Let \(\chi\) be the actual count of exceptional occupied mixed pairs. Each involves a true terminal leaf at a nonbare path end. If \(T=0\) only the long path can supply these, its two ends have distinct jumps, and thus there are at least \(\chi\) distinct deficient jumps (and at least one since \(w\ge3\)). If \(T>0\) we need only \(\chi\le w\). With the preceding strip savings the combined strip and exceptional allowance, **above \(c\)**, is at most \(w\) when \(T=0\) (and at most \(w-1\) there when \(\chi=0\)), or \(2w-1\) if \(T>0\). This bound intentionally ignores any extra nonsingleton savings.

The supported-only line host extends from [3298][host] without putting pins in its forest. Original seam bad brackets require a same-component actual diameter mate, and original ordinary brackets and doubles nominate true opposite-shore centers. The original individual good-arm comparisons at occupied ends apply whenever that tested arm exists. A cross-component actual contact at an occupied jump needs both opposite ordinary directions bad. As at an empty vacancy, the only two opposing center bridges \(W-S'\) and \(N-R'\) in cyclic order \(W,N,R',S'\) cannot both occur: actual singles on the four distinct arcs of the original active unit lens are in that cyclic order, and yield disjoint noncrossing \(d\)-chords. They would be diameter chords in \(E\), since \(F\) has all lengths at most \(d\). Multiple real contacts with identical nominated centers add just one host edge. Within a component the old nominations still give true mate directions, and the ordinary double shortcuts run only around actual bare components with both neighboring gaps filled by doubles. Thus allowing the one possible occupied bridge at each deficient gap does not obstruct the original dummy length-three shortcut paths. The strict interior of the long path opens the cyclic host into a line. Pulling the resulting bipartite coloring back to actual \(E\), the absence of even diameter cycles gives a forest. This uses the original upper local nominations, not the pin-free global theorem of 3298. The number of \(d\)-pairs in nonempty \(E\) is at most \(|E|-1\).

## Complete population check and final isolation

The original unit ledger and population give
\[
 B\ge b+i+w+1,\quad f\le\min(h-q,B-b-i-w-1),\quad j=h-q-f,\quad q\ge1 .
\]
Write \(c=2q+x,\ a=R+2(h-1)+T+y\) with \(x,y\ge0\), and impose exactly \(n=a+c+j+e+i\). Relax away any extra cut-component penalty. Necessarily
\[
 n\ge R+3b+4i+3w+4+4T+q+e,
\]
so \(w\le4,\ i\le1\) when \(w\ge3\). In a row without pins, save one internal pair for nonempty \(E\). When \(i=1,e=0,b<2\), save \(1+\mathbf1_{j>0}\): no pin can target a double at an occupied jump (none exists there), and at a vacancy the original two-missing-leg requirement for a pin target from [3317][two]/[3316][pinarm] forbids it. This double-target part of the placement proof needs no obstruction to singles with several missing occupied arms. With no supported pin target and a single pin, the stated rebate follows from the supported forest. In all other rows one may simply subtract zero from the original \(|F|\) allowance.

Using these deliberately relaxed populations and the combined strip/exception bound, the exact integer replay gives no positive residual for \(w=4\). At \(w=3\) it gives just five positive rows, all pin-free, \(b=0,h=5,B=4,T=0,R=8,f=0\), \(k\le3\), each excess one only when using \(k=3\) and the full combined strip/exception allowance \(w\). The row \((n,q,x,y,e)=(26,1,0,1,3)\) is harmless over-relaxation of the active count. If \(\chi=0\), we already save the extra pair. Otherwise choose an actual exceptional word \(PU,QU,QV,E_0F_0\) as above. Since \(k=3\) is necessary, all three actual arm-damage centers have singles, including \(Q\), the true opposite terminal pivot to the missing arm's active end \(V\). At the occupied gap the actual passed \(QF_0=1\) supplies \(Q\)'s good ordinary bracket, independent of the other missing arms. The other bracket is the original seam requiring actual support at \(U\), strictly interior on the long \(P_8\). There is no single or ordinary double with support at \(U\). Moreover a double could tie a \(Q\)-single only if \(Q\) were an opposite-shore support on the double's own vacant jump; \(Q\) belongs to only the one occupied jump on its ordinary side. Thus every \(Q\)-single is isolated in \(E\) by the original reciprocal bracket rules. The genuine ordinary doubles (\(j\ge3\) in the replayed rows) give another vertex, so at least two components save two pairs. This closes the five residuals. 

The original diameter is rare by the original forest; hence \(D,d\) are the two required rare distances.

[one]: https://github.com/blakestone-x/math/blob/cbb72db1a9156c24676a22e60526131cc7932c5a/Erdos-132-convex-lattice/upper-at-most-one-occupied-arm-3318/theorem.md
[arm]: https://github.com/blakestone-x/math/blob/e4671b9d047539ac043439ebb384dd815d5b528c/Erdos-132-convex-lattice/upper-middle-one-missing-occupied-arm-3295/theorem.md
[two]: https://github.com/blakestone-x/math/blob/244ab3cef88274b73ac4fbb503b54a8cba881598/Erdos-132-convex-lattice/upper-one-arm-pins-vacant-defects-3317/theorem.md
[transfer]: https://github.com/blakestone-x/math/blob/114c4c97454ba20ffe02f6a3525f88db32a4c3d2/Erdos-132-convex-lattice/arbitrary-cuts-pins-bare-hidden-seam-transfer-2678/theorem.md
[legs]: https://github.com/blakestone-x/math/blob/d263eb833810a0e4854989ad37f4347cc06fc3b2/Erdos-132-convex-lattice/upper-middle-missing-vacant-legs-3297/theorem.md
[pin]: https://github.com/blakestone-x/math/blob/b3b3fa494240c942db63b8c51f4299213f12e99b/Erdos-132-convex-lattice/fully-marked-pins-upper-rebate-3291/theorem.md
[host]: https://github.com/blakestone-x/math/blob/82f9d6ea60ab37ab9ccfc06b0d4643fc46c19bbc/Erdos-132-convex-lattice/upper-vacant-leg-forest-rebate-3298/theorem.md
[pinarm]: https://github.com/blakestone-x/math/blob/17ae30e4d19efffc674c670db298780c34858dce/Erdos-132-convex-lattice/upper-one-occupied-arm-with-pins-3316/theorem.md
