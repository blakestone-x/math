# A single negative retained unit surplus for a bare path and an edge

Let the nontrivial diameter graph of a set \(S\) of \(n\) distinct plane sites consist of a bare path \(P_1,\ldots,P_t\) on \(t\ge5\) vertices and a separate edge \(AB\). Normalize the largest two lengths to \(D>1\) and \(1\), and write \(d\) for the third length, \(m\) for the minimum, \(p=D^2-1\), \(\delta=1-d^2\), and \(\lambda=\mu(1)-n\); \(\mu\) counts unordered pairs. A cut is a unit pair of diameter isolates. A jump is an opposed pair of gaps between the active path and the separate edge; it is occupied if joined by at least one cut. A selected seam is an isolate unit to both diameter mates of a path pivot; let \(j_s\) count these. A pin has neither a diameter nor a unit partner.

**Theorem.** Suppose exactly one jump is occupied, there is a pin, all four arms at the occupied jump and both legs at the vacant jump are unit marks, and
\[
 \lambda=j_s-1>0,\qquad \delta/m+m\le\sqrt3 .
\]
Then \(\mu(d)\le n\), so \(D,d\) are two distinct rare distances. The number of actual vacant doubles is arbitrary (zero, one or two). The switches and cut staircase need not be complete or connected; their allowed defects are specified exactly below. No cutoff on order or palette is imposed. No case with a missing arm or vacant leg, a different negative retained unit surplus, or no cut is asserted.

The \(j=0\) row is already [2605 v3][nodoubles], and is included here to state the full decision table. The \(j=1,2\) rows extend that result in this full-arm/full-leg regime. The distinct [2601 v2][shortzero] treats zero retained surplus at \(t=5\); the reciprocal estimate here is different, using two actual vacant doubles instead of symmetric consecutive marked switches.

## 1. Original quantities and retained decision table

Orient the path from the occupied toward the vacant jump. Use the parity-row word [2579 (1)][path], with \(W=P_t,\ R=P_{t-1},\ Z=P_{t-2},\ V=P_{t-3}\). In the cyclic active order the four vacant centers appear as \(W,A,R,B\), its two legs are \(WB,RA\), and \(J=J(W,A)\), \(K=J(R,B)\) denote the inward geometric ordinary junctions even if not selected. Let \(Y_u\) be the geometric inward seam junction at pivot \(P_u\), \(2\le u\le t-1\). The occupied closed lists are \((A,G,P_a)\), \((B,L,P_b)\) in the notation of that source, with cut shores \(G,L\), first sites \(G_1,L_1\), last sites \(G_e,L_e\), and \(\{a,b\}=\{1,2\}\). The four arms are \(AL_1,\ BG_1,\ P_aL_e,\ P_bG_e\). Write \(C_e\) for the last cut site unit to \(P_1\) and \(Q_e\) for the last cut site unit to \(P_2\); thus \((C_e,Q_e)=(G_e,L_e)\) for odd \(t\) and \((L_e,G_e)\) for even \(t\), and \(C_eQ_e=1\). Let \(H\) be the strict polygon of active and cut sites, and \(H_0\) the active polygon.

The local original-set arguments of [2597 §1][deletion] give
\[
 D\le2/\sqrt3,\quad D\le\sqrt2d,\quad
 m<w=\sqrt{D^2-1/4}-\sqrt3/2,\quad
 \delta\le p-2w^2<p,\quad D+d>2.
\]
In particular every side of \(H\) is subunit and \(d\) exists. Each geometric seam lies strictly within \(w\) of its pivot, in the direction toward the midpoint of the two mates. Every selected seam has exactly two unit supports (its consecutive active mates), is not on a cut, and each of its original \(d\)-neighbors is unit to its pivot. Also, for any original active \(U\) and original site \(T\) with \(UT\in[m,1]\), at most one unit neighbor of \(U\) is at \(d\) from \(T\). This follows from the strict subunit diameter of the unit-neighbor set and the two-circle separation in [2597 §1][deletion]. All these are original-scale facts independent of the sign of the retained surplus. In particular a selected seam restores at most one pair at \(d\).

Delete the selected seams, retaining \(n'=n-j_s\) sites and \(d\) as the length to count. If \(d\) disappears its original multiplicity was at most \(j_s\), so assume it remains. Each deleted seam removes two unit pairs; the retained unit surplus is \(\lambda'=\lambda-j_s=-1\). Let \(c_H\) count cut vertices, \(i\) count pins, \(s\) count noncut singles, \(j\in\{0,1,2\}\) count actual vacant doubles, \(b_0\) count missing original switches, and \(g\) count connected components in the occupied cut staircase. Under full arms and legs the exact ledger is
\[
 n'=t+2+c_H+s+j+i,\qquad j-i-b_0-(g-1)=-1.
\]
This is [2579 (3)][path], or follows directly by counting the \(t-3-b_0\) switches, two legs, four arms, \(c_H-g\) cuts, singles and twice the doubles. Every applicable profile therefore occurs in the following table of numerical possibilities; the table does not assert geometric realizability.

| Actual doubles \(j\) | Pins \(i\) | \(b_0+(g-1)\) | Supported-contact handling |
|---|---:|---:|---|
| 0 | 1 | 0 | All supported ties paid by column deficits |
| 1 | 1 | 1 | All supported ties paid; one switch or staircase break allowed |
| 1 | 2 | 0 | All supported ties paid |
| 2 | 1 | 2 | Only \(JK\) can remain unpaid |
| 2 | 2 | 1 | Only \(JK\) can remain unpaid |
| 2 | 3 | 0 | Only \(JK\) can remain unpaid |

## 2. A baseline before the supported pairs

Call a pair at the original \(d\) a contact. The local angular flanks and six-slot assignments of [2579 §2][path] give a joint cost \(t+2+s+b_0\) for the external \(H\) pairs and supported-to-\(H\) pairs, where external means outside the occupied strip. Here a column at \(U\) with \(s_U\) singles costs at most \(1+s_U\) and an unsaturated column saves at least one. To check transfer to the exact rows above, the high interval at each cut vertex is still its contiguous interval of partners with possible end arms: the cut cells are coordinatewise ordered, so a fixed row or column cannot be left and re-entered even if there are two simultaneous steps. The exterior comparisons for an active-cut side, for cut sites with a common partner, and for a simultaneous step use their original mates or opposite cut partners and do not depend on other steps. Thus a cut exit beyond the strip still uses one of the four endpoint arm readings in that six-slot table. The other opportunities are the ordinary vacant two-flank contacts. There are no missing legs; a missing switch can contribute its one missing-mark contact. A possible five-step pair would have its outer switches marked by the flank rule, so the strict diagonal sum would give \(2>D+d\), a contradiction. More distant path pairs skip a low visible vertex. Therefore there is no extra five-step charge even with two missing switches. All six preset sources are distinct at \(t\ge5\); the capacity \(1+s_U\) follows from two neighbor slots and at most one preset slot at an empty column. In particular the ordinary slots \(W\to A,A\to W,R\to B,B\to R\) have no preset assignment. None of the interior columns \(P_3,\ldots,P_{t-2}\) has a preset assignment.

The occupied-strip cost is at most \(c_H-1\), including when \(g=3\). All arms are filled. By the two flanks, any internal noncut cell between the cut shores completes a turn of two consecutive unlike single steps or is one of the two flanks of a simultaneous step. Write \(s_1\) for the number of single steps; there are \(g-1\) simultaneous steps and
\[
 c_H=2+s_1+2(g-1).
\]
If \(s_1>0\) there are at most \(s_1-1\) turn charges and at most two further end charges, one at each end. For that latter bound the two putative extra contacts at one end require incompatible first single steps (or incompatible last single steps on reversal), by the reverse flank in [2579 §2][path]. If \(s_1=0\) no end charge is possible. The only remaining crossed-active possibility is at singleton shores, with budget one rather than the two-legged bonus: that bonus is excluded by the original low-ratio comparison in [2597 §2][deletion]. This proves the strip bound uniformly without assuming \(g\le2\).

Each pin supplies at most two contacts to \(H\), by [2579 §5][path] or its local check in [2597 §2][deletion]: the angular threshold is \(D\le\sqrt2d\), the active-target argument uses \(\delta\le p\) and the cross-component unit matching \(WB,RA\), and the cut-target argument has an actual cut partner. No pin has a supported noncut contact: the two virtual ordinary junctions are strictly within \(d\) by the full-leg comparison of [2597 §2][deletion], which does not require either junction to be a site. Occupied bounds are actual arms, and geometric seam bounds are strict by the height comparison with their pivots; the short-arc bracketing of a single then gives the same strict comparison for every supported single.

There are at most \(g-1\) pin–pin contacts. To see this when \(g=1\), suppose two pins \(X,Y\) form a \(d\)-pair. Their chord has to cross every diameter and unit segment, as in [2597 §4][deletion]: all those endpoints lie in their common radius-\(d\) lens, either closed half of which has diameter \(d\), and the lens lies in the coordinate strip through \(X,Y\) perpendicular to \(XY\). For the half-lens fact, scale \(d=1\) and choose the upper half over centers \(0,1\) on the horizontal axis. Each upper boundary arc spans \(\pi/3\), so points on one arc have separation at most one. For points on the two different arcs, write them as \((1-\cos u,\sin u)\) and \((\cos v,\sin v)\), \(0\le u,v\le\pi/3\). Their squared distance is \(3-2(\cos u+\cos v)+2\cos(u+v)\le1\), since \(1+\cos(u+v)\le\cos u+\cos v\) follows by the half-sum identity. The segment between centers and all interior points preserve the bound by convexity. Both pins are strictly exposed by the other's \(d\)-disk, so the chord occupies the opposite gaps of a jump in the same sorted diameter-cell order as a cut. At the vacant jump a marked leg would lie on one shore of that chord, impossible. At the occupied jump the first and last intact arms require each pin strictly between the respective first and last cut sites: for example \(BG_1\) would not cross the pin chord if its \(G\)-shore pin were before \(G_1\), nor would \(P_bG_e\) cross if the pin were after \(G_e\). Thus there is a threshold on each cut list. Every cut cell has both indices before their respective thresholds or both after, since it crosses the chord. A connected staircase of single steps starts first-first and ends last-last and cannot cross both thresholds simultaneously. This proves the exclusion for \(g=1\), with no assumption about switches or vacant doubles. If \(g>1\), the decision table gives \(i\le2\), so the number of pin pairs is at most one and hence at most \(g-1\).

Before supported-to-supported contacts, the upper bound is consequently
\[
 (c_H-1)+(t+2+s+b_0)+2i+(g-1)=n',
\]
using \(i+b_0+g-1=j+1\). Each unsaturated column saves one against this baseline.

## 3. Debit the supported contacts

The local comparisons here are those in [2579 §4][path] for full vacant legs and actual occupied arms; no proof about pins or positive surplus is imported into this reading. A bound of a unit arc on a seam is strictly within \(d\) of a target not supported by its pivot (height comparison). Bounds at actual arms or at an actual ordinary double are within \(d\) of a supported noncut target. For an absent ordinary junction the bound [2579 (11)][path] applies against singles on its own side: it uses the full-leg trapezoid and the tested site's support, not an actual opposite junction. A single that can tie only toward one end of its supporting arc has a unique such extreme. For the single–single comparisons in this paragraph, call the four vacant centers \(W,A,R,B\) **open supports**, whether or not either geometric junction is selected, and all other supports non-open. A non-open support can only acquire a bad bound from a seam whose pivot supports the target. If both supports are non-open, or if the other is open and is such a pivot, the bad bounds require two genuine adjacent path pivots, and the local comparison of [2579 §4, test 1][path] excludes the tie. A leaf cannot be the required pivot. These statements do not use switch marks or connectedness of the cut graph.

With **no actual vacant double**, the only support types for a tie are \(WR,AB,AR,WB\). Indeed the absent-bound comparison excludes any same-side tie in combination with the other good bound. There is at most one tie of each type: actual arms give a single possible extreme at \(A,B\), the other seam bound at \(R\) has pivot \(Z\) not supporting a single on the opposite side, and the other seam bound at \(W\) is good against a \(B\)-single. For \(WR\) the unique candidate extreme at \(R\) ties at most one \(W\)-single by the original one-per-unit-neighborhood bound.

* A \(WR\) tie spends both columns \(W,R\). If \(W\) saturated with its tied single, the unassigned slot \(W\to A\) would give another tie to \(A\), whereas \(A\) and the \(R\)-single are both unit neighbors of \(R\). The symmetric \(R\to B\) argument spends \(R\). An \(AB\) tie spends both columns \(A,B\) in the same way, using the unassigned \(A\to W,\ B\to R\) slots and unit legs \(WB,RA\).
* An \(AR\) tie spends at least one of \(A,R\). Suppose both saturated. The respective unassigned ordinary slots give a unit single at \(A\) tying \(W\), and a unit single at \(R\) tying \(B\). Put \(W,A=(\mp x/2,0)\) and \(R,B=(\pm y/2,H_{\rm vac})\), \(xy=p\), \(H_{\rm vac}=\sqrt{1-(x-y)^2/4}\), \(k=\delta/p\in(0,1)\). Subtract squared radii to obtain the singles \((-ky/2,F_x)\), \((-kx/2,H_{\rm vac}-F_y)\), with \(F_x=\sqrt{1-(x+ky)^2/4}\), \(F_y=\sqrt{1-(y+kx)^2/4}\). Their inward signs follow because an exterior point cannot be unit to an end of the corresponding subunit side. If their separation is \(L_0\), expansion gives
\[
 L_0^2-d^2=-(1+k^2)p/2+2(F_x-H_{\rm vac})(F_y-H_{\rm vac}).
\]
When the product is positive, rationalizing gives numerator
\[
 (1+k)^2p\, [2x-(1-k)y][2y-(1-k)x]/16 \ \le\ (1+k)^4p^2/16 \ \le\ p^2.
\]
The factors must both be positive in this case, and the first inequality uses \(x^2+y^2\ge2xy\). Since \(x+y<1+p\le4/3\), both \(F_x,F_y>\sqrt5/3\); also \(H_{\rm vac}>\sqrt3/2\). The denominator \((F_x+H_{\rm vac})(F_y+H_{\rm vac})>9/4\) gives \(2(F_x-H_{\rm vac})(F_y-H_{\rm vac})<8p^2/9\le 8p/27<p/2\). A nonpositive product needs no estimate. This contradicts \(L_0=d\). The \(WB\) debit is symmetric.
* Both cross-leg types cannot occur. Their four participating singles lie on the boundary of the strictly convex active-unit-disk intersection, with its support arcs in cyclic order \(W,A,R,B\). The candidate \(AR,WB\) d-segments are disjoint opposite sides of their strict quadrilateral; its crossing diagonals would sum to strictly more than \(2d\), although all pairs of the four noncut isolates are at most \(d\).

Thus zero same-component ties allows just one cross-leg tie, paid by its debit; one same-component tie spends two columns for at most two ties, and both same-component ties spend four for at most three.

With **one actual vacant double** the local list of [2579 §4][path] is as follows. If \(K\) is actual, the possible ties are \(K\)–\(W\)-single and \(K\)–\(A\)-single, at most one each. The first spends \(W\) by its \(W\to A\) slot because \(A,K\) are unit to \(R\); the second spends \(A\) by \(A\to W\) because \(W,K\) are unit to \(B\). If \(J\) is actual, the candidates are \(J\)–\(B\)-single, \(J\)–\(R\)-single, and \(W\)-single–\(R\)-single. The first spends \(B\) by \(B\to R\), since \(R,J\) are unit to \(A\); the second spends \(R\) by \(R\to B\), since \(B,J\) are unit to \(W\). The third spends both \(W,R\) as above. The last two candidates cannot both occur: any such \(R\)-single is its unique extreme toward the absent junction \(K\) (its other bound is the seam with pivot \(Z\)), and \(J\) and a \(W\)-single share the unit support \(W\). All these impossibilities use the original one-per-unit-neighborhood rule; no minimum of the retained set is substituted. Thus the debit choices are disjoint. For clarity, this reading of the one-double list uses only full legs and arms, unit support and visible-bracket bounds, and the genuine adjacent-pivot exclusion. The missing switch or staircase break in the one-pin row does not change any of those conditions; all \(H\) charges from the missing mark have already been paid separately.

With **both actual vacant doubles**, the list of [2579 §4, “Two actual doubles”][path] leaves only \(JK\) with the arms filled. A pair of singles would have to use two adjacent genuine pivots, the only remaining single/double candidates have the ordinary far pivot as support, and the \(W/K\) ray comparison and the \(Z,R\) adjacent-pivot comparison dispose of them. These same local comparisons expressly tolerate a missing switch or staircase break.

We have \(\mu_{\rm ret}(d)\le n'\) in the first two counts. With both doubles a possible overrun is at most one. To attain \(n'+1\), every active column saturates, including \(P_1\) and all interiors. We next recover a pair of slack from restoration in this last case.

## 4. A restoration credit for the sole overrun

First, two adjacent geometric seam junctions are strictly within \(d\), whether selected or virtual. Put adjacent pivots at \(U=(0,0),V=(D,0)\), their seam junctions at \(Y=(x,a_1)\), \(Y'=(D-y,a_2)\), and their squared radii at \(R_0,T_0\). The two outboard diameter edges cross properly, so their other mates lie on the same side of \(UV\); each seam ray is toward its mate midpoint, so \(a_1a_2\ge0\). Swapped unit lengths give \(x=(p+R_0)/(2D)\), \(y=(p+T_0)/(2D)\). Thus
\[
 1-YY'^2\ \ge\ p-\frac{(p+R_0)(p+T_0)}{2D^2}
             \ >\ p-2w^2\ \ge\ \delta .
\]
For the expansion use \((a_1-a_2)^2\le R_0+T_0-x^2-y^2\), and for the strict step use \(R_0,T_0<w^2\) and \(p+w^2=2w\sqrt{D^2-1/4}\). Nonadjacent selected seams cannot tie because a \(d\)-neighbor must be unit to the pivot, and the other selected seam has only its own two specified supports.

If a selected seam has an interior pivot \(P_u\), \(3\le u\le t-2\), it restores no \(d\)-pair in the overrun. Its pivot singles are bracketed by the two adjacent, possibly virtual, seam comparisons just proved. Its only possible active or cut-site \(d\)-targets are the active flank switches \(P_{u\pm3}\) when these exist and are marked: the unit-to-pivot restriction, the arm/leg list and the original seam flank rule force this. The contact at an existing flank would use the neighbor slot of its supporting \(P_{u\pm1}\), which is again interior whenever that flank index exists. A saturated interior column has no preset entry, so it has exactly one retained single using both neighbor slots. Uniqueness of the inner-side cosine slot from [2579 §2][path], applied on the original set, forbids using it again for the deleted seam. The adjacent selected seams were already excluded. This argument uses no marked-switch identity at all.

If no interior seam is selected, there are only the two terminal candidates \(Y_2,Y_{t-1}\). Since the original \(\lambda=j_s-1>0\), both are selected. We prove that \(Y_2\) has no \(d\)-neighbor. Its only possible active flank is \(P_5\) when the switch is marked, but that contact would use \(P_3\to P_5\), occupied by the saturated \(P_3\) single. The \(P_2\) singles are bracketed by the strict adjacent virtual junction \(Y_3\) and the actual \(Q_e\), which as a cut site has distance at most \(d\) from the noncut \(Y_2\). The only remaining possibility is \(Y_2Q_e=d\). It would use \(P_1\to Q_e\). Saturation of \(P_1\) would force no single there and \(C_eP_3=d\) in its sole preset other slot.

### A universal occupied-end reciprocal bound

Here the full vacant legs and the two actual vacant doubles give
\[
 \delta \le p/\sqrt3 < 193/1000,\qquad p\le1/3 .
\]
Indeed their distance is at most \(d\), and for the full-leg trapezoid the scalar estimate [2210 §4 (5)][trapezoid] gives \(d\ge1-p/(2\sqrt3)\). The last decimal bound is justified by \(1/27<(193/1000)^2\).

Use inward normal and transverse coordinates at the base \(P_3P_1\), set \(k=P_3P_1\in(0,1)\), and write
\[
 P_3=0,\quad P_1=(0,k),\quad U=P_2=(\sqrt{D^2-k^2/4},k/2),
 \quad Y=Y_2=(\cos\gamma,k/2),\quad \gamma=\arcsin(k/2).
\]
Put \(r=UY>0\). Let \(C=C_e\) have \(CP_3=d\) and \(CP_1=1\), as forced above. Subtract their squares to write \(C=(\cos\eta,k-\sin\eta)\), \(\sin\eta=k/2+\delta/(2k)\). Its positive normal is forced by the strict polygon side \(P_3P_1\). Thus \(0<\gamma<\eta<\pi/2\).

The proposed \(L=Q_e\) has \(LY=d\) and \(LC=1\), the swapped radii of \(P_3\) from \(Y,C\). Hence either \(L=C+Y\) or \(L=\delta(Y-C)/q^2\), \(q=|Y-C|>0\), by the two symmetries of the two circle intersections. In the first case \(C\cdot Y\ge-\delta/4\) from the nonnegative normal product and transverse product \(k^2/4-\delta/4\). Therefore \(|C+Y|^2\ge d^2+1-\delta/2>d^2\), impossible since \(LP_3\le d\) by the mark list. In the reflected case, put \(M=(\eta+\gamma)/2\), \(H_1=(\eta-\gamma)/2\). Then \(q=2\sin H_1\), the normal component of \(Y-C\) is \(2\sin M\sin H_1\), and \(\delta=4k\cos M\sin H_1\). In particular
\[
 |L|=2k\cos M,\qquad LU^2=1+p-\delta-2kr\sin(\eta+\gamma).
\]
For the second identity expand \(|U-L|^2\) using \(U=Y+r(1,0)\) and \(2Y\cdot(Y-C)=q^2+\delta\).

We claim \(k<11/20\). Otherwise \(\delta/(2k)<193/1100<22/125\), so \(k<1\) gives \(\sin\eta<169/250<1/\sqrt2\). Hence \(\eta<\pi/4\), \(\gamma<\pi/6\), and \(\cos(\eta+\gamma)>\cos(5\pi/12)>1/4\); the last strict inequality follows from \(\sqrt6-\sqrt2>1\). Thus \(\cos M>\sqrt{5/8}>25/32\), and \(|L|\le d<1\) forces \(k<16/25\). Now \(\sin\eta<8/25+22/125=62/125<1/2\), and \(\sin\gamma<8/25\). Using \((433/500)^2<3/4\) and \((47/50)^2<1-(8/25)^2\) yields
\[
 \cos(\eta+\gamma)>(433/500)(47/50)-4/25
             =16351/25000>79/121.
\]
Hence \(\cos M>10/11\), and \(|L|<1\) forces \(k<11/20\), a contradiction.

Because \(r=p/(\sqrt{D^2-k^2/4}+\cos\gamma)\), and \(\sin(\eta+\gamma)\le\sin\eta+\sin\gamma=k+\delta/(2k)\), the resulting bound on \(k\) gives
\[
 \frac{2kr\sin(\eta+\gamma)}p
 <\frac{2(11/20)^2+193/1000}{19/10}
 =21/50
 <1-1/\sqrt3\le \frac{p-\delta}{p}.
\]
For the denominator, \(\cos\gamma>19/20\) because \(1-(11/40)^2>(19/20)^2\); both terms in that denominator are at least \(\cos\gamma\). The strict penultimate inequality follows from \((29/50)^2>1/3\). The original \(p>0\), so the displayed division is valid at every order and even as \(D\) approaches one. This proves \(LU>1\), contrary to the intact arm \(Q_eP_2=1\). The proof needs no marked switches and imposed no new condition on the retained minimum.

Thus in the one-over case at least one originally selected seam restores no contact. In all cases \(\mu(d)\le n'+j_s=n\). Finally the diameter has \(t\) occurrences, so is a distinct rare length. No finite computation, uncontrolled comparison with a private proof, or external priority claim is part of this result.

## Reproduction

Run **python3 -IB verify.py** and compare [replay.txt](replay.txt). These exact rational and parity-word diagnostics supplement the analytic proof, with no finite order cutoff or geometric realizability assertion.

[path]: https://github.com/blakestone-x/math/blob/56a2da17afb82989e9ee5ea1c0fc913a432a8159/Erdos-132-convex-lattice/bare-path-edge-one-occupied-all-orders-2579/theorem.md
[deletion]: https://github.com/blakestone-x/math/blob/16272f5fbd0f0cc9cb2674e95f70a389c41fad43/Erdos-132-convex-lattice/seam-deletion-zero-surplus-2597/theorem.md
[trapezoid]: https://github.com/blakestone-x/math/blob/0cb944c3065cf89875358c0bc211a51baa0b023d/Erdos-132-convex-lattice/two-diameter-stars-one-occupied-jump-2210/theorem.md
[nodoubles]: https://github.com/blakestone-x/math/blob/b0583d76673bad390c5cdf644a758f7a0061efba/Erdos-132-convex-lattice/bare-path-negative-seam-surplus-no-vacant-doubles-2605/theorem.md
[shortzero]: https://github.com/blakestone-x/math/blob/de079274a16537d8511bbe7b2af6db173cf4cd03/Erdos-132-convex-lattice/five-vertex-one-occupied-zero-seam-surplus-2601/theorem.md
