# Six-component weak cut polygons with 20 original sites (3233)

Let \(S\) have \(n=25\) or \(26\) distinct planar points. Normalize its three largest lengths to \(D>1>d\). A length is rare if at most \(n\) original unordered pairs attain it. Let \(A\) consist of original diameter endpoints and \(C\) of endpoints of original unit pairs between nonactive sites (cuts). Use \(H=A\cup C\) in its original strict polygon order. A jump is a simultaneous two-coordinate advance between different edge-bearing components of the original diameter word, and is occupied if a real cut lies in its two advancing gaps.

**Theorem.** Suppose \(m\ge\sqrt{D^2-1/4}-\sqrt3/2\) for the original minimum \(m\), \(|H|=20\), at least one cut and at least one vacant jump occur, and there are exactly six edge-bearing diameter components, one with a retained path of order at least eight. Retention suppresses only strictly intermediate original fan leaves in the description. Then \(S\) has two distinct rare distances. The new assertion concerns the third-smallest active–active side case; the rank-two clause uses the published [3221][ranktwo].

## 1. Original population, arms and angle

Suppose failure. By [2199][forest] and [3200][population] the original diameter graph is a forest, \(D\) is rare and all other lengths are rich. Set \(p=D^2-1\), \(\delta=1-d^2\); then \(0<\delta<p\). There are exactly twelve distances:
\[
 \lambda_1=m<\lambda_2=\ell<\lambda_3=\tau<\cdots<\lambda_{10}=d
                  <\lambda_{11}=1<\lambda_{12}=D .
\]
No original diameter isolate is unit to two genuine mates of one active pivot (no selected seam). The population result gives \(h+q\le7\) at \(|H|=20\); here \(h=6\) and \(q\ge1\) counts the occupied jumps, so \(q=1\). At least eight retained actives in the long component and at least two actives in each of five other components give \(a=|A|\ge18\). Since \(c=|C|\ge2\) and \(a+c=20\), equality holds throughout: \(c=2\), there is exactly one actual cut \(UV\), and the original graph is a true \(P_8\) and five true bare edges. In particular there is no omitted site in the long path. Every diameter crosses the cut properly, by [1960 §1][cuts] and [2444 §1][arc]. The two open shores each have nine original actives (four from the path and one from each bare). Each component contributes a contiguous block on each shore in the original ordered diameter cells. The five vacant jumps have one original active–active side on each shore; there are no omissions, and the sole occupied jump is the only gap into which cut sites are inserted.

The low-deficit corollary of [3221][ranktwo] excludes \(\delta\le2p/3\) here and does not assume rank-two sides. By [3202 §3][smalloutside] at most one actual ordinary double is selected at each vacancy: two real doubles there would imply \(\delta<2p/3\), with no hypothesis on its leg marks. Thus \(j\le5\) for the original number of doubles. With \(b\) missing original active flags (switches and crossed vacant legs), \(w\) missing original occupied arms, and \(i\) pins (sites with no unit partner), [1960][cuts] gives
\[
 1\le\mu(1)-n=j-b-w-i,\qquad j+i\le s=n-20 .
 \tag{1}
\]
Indeed the \(2q-g-\beta-u\) term is zero: there is one occupied jump, one cut component, one multiedge diameter component, and no omission. So \(b\le4\), at least one of the five original path switches is marked, and at least one of the five vacant jumps has both true crossed legs marked (a full vacancy). These are separate pigeonhole applications to the same upper bound; neither needs extra units.

Take the three induced original diameter edges \(01,34,67\) in \(P_8\) and the five bare edges. These eight form an induced matching in the original graph. Orient two with projective angular gap at most \(\pi/8\); their crossed pairs are not diameters, so are at most one. Their sum is at least \(2D\cos(\pi/16)\) by the exchanged-head triangle inequality of [3207 §1][vacancy]. Hence
\[
     p/D^2\le\sin^2(\pi/16)<1/26,\qquad
     D^2<26/25,\qquad 0<p<1/25.                                  \tag{2}
\]
The middle strict inequality in the first comparison follows from \(\cos(\pi/8)>12/13\); the latter follows by squaring from \(\sqrt2>238/169\).

Write a closed shore as \(P_0=U,P_1,\ldots,P_9,P_{10}=V\), taking the opposite cyclic direction for the other shore from \(U\) to \(V\). Chords inside each open shore are low and strictly increase under proper inclusion of the interval, by [2444 §1][arc]. The same strict growth holds for proper inclusions including one cut endpoint: every active has a true opposing mate different from both cut endpoints. Such chords are at most unit. An actual active–active side therefore has rank at most three, since its span-one open interval extends strictly to span eight and there are only ten low ranks. If all sides have rank at most two, apply the finite theorem of [3221][ranktwo]. For the rest of the proof assume an actual side of rank three exists.

Whenever an interval on a closed shore contains a genuine interior \(\tau\) side and avoids the simultaneous presence of both cut endpoints, its distance at span \(k\) is **exactly** \(\lambda_{k+2}\). The lower bound is \(3+k-1\) by strict inclusion; the upper bound extends the interval to span nine with only one cut endpoint and rank at most 11. Thus any shore with a genuine interior \(\tau\) side has both span-nine unit arms, and its span-eight open extreme chord equals \(d\). The two arms lie at distinct original terminal diameter cells: in the original occupied-gap notation \(W,U,N,\ldots,R,V,S\), the \(U\)-to-\(V\) shore has real first and last actives \(N,R\), giving arms \(VN,UR\), one at each terminal \(WR,NS\). The opposite shore gives the other two. These are exactly the four original occupied arms.

At any marked switch the two genuine sideways fan chords \(x,y\) are original active–active sides of opposite shores. At any vacancy its genuine ordinary bases \(x',y'\) are also sides of opposite shores, with both crossed legs at most one. By [3207 §2][vacancy] and Ptolemy, respectively,
\[
 p=2xyv,\quad v=\cos\bigl(\arcsin(x/(2D))+\arcsin(y/(2D))\bigr)>1/2,
 \qquad p\le x'y'.                                              \tag{3}
\]
These formulas use the two signed original turns of a switch and two actual diameter diagonals of the vacancy, not a double or visible virtual extension. The first two rich-rank gaps of [1319][gap] give, for \(M=2+\sqrt3\),
\[
       \ell/m\le\sqrt M<49/25,\qquad \tau/m\le M,\qquad \tau<2\ell.
\]
For the second bound use \(\max(M^2,4M-1)=M^2\); for the third use both branches of the inequality at \(\ell\). Because \(M+M^{-1}=4\), if \(t\) is the larger side of a real switch divided by the smaller, sine addition in (3) gives
\[
 v(1-v^2)
    \le \frac{(t+2+t^{-1})p}{8D^2}<\frac3{104}.
\]
The concave function \(z-z^3\) exceeds \(3/104\) at both \(1/2\) and \(49/50\). Thus at every actual mark \(v>49/50\).

## 2. Three consecutive interior \(\tau\) sides are impossible on either shore

Suppose such a run occurs. Its four original vertices have equal consecutive sides and both span-two chords \(\lambda_4\). Strict convexity makes the two turns equal in the same direction, so these sites form a regular circular chain with positive common angular half-step \(\alpha\).

Extend an already regular interval \(P_L,\ldots,P_R\) containing the four sites to the left by comparing \(P_{L-1}\) to the two original anchors \(P_{R-2},P_{R-1}\). For \(t=R-L\ge3\) these spans are \(t-1,t\), and the intervals contain a genuine \(\tau\) side: when \(R\) is as early as possible, the nearer anchor already reaches the end of the first original \(\tau\) side. Neither interval includes both cut endpoints. Their prescribed distances \(\lambda_{t+1},\lambda_{t+2}\) equal the existing regular distances of those spans, using intervals inside \([L,R]\) that contain an original \(\tau\) side. The extrapolated circular preceding site and \(P_{L-1}\) have the same two anchor distances. They are on the same strict side of the anchor line, by original convexity and the corresponding circular order. There is no wrap: the existing circular order gives \(t\alpha<\pi\), and strict increase \(\sin(t\alpha)>\sin((t-1)\alpha)\) gives \(\alpha<\pi/(2t-1)\), so \((t+1)\alpha<\pi\). This proves the extension by the two-circle intersection. Reflect the index argument, using \(P_{L+1},P_{L+2}\), to extend to the right. Before each extension the regular interval includes at most one cut endpoint. These extensions prove regularity up through both real cut endpoints. If \(r\) is its radius, then \(\lambda_{k+2}=2r\sin(k\alpha)\) for \(1\le k\le9\), because there is an interval of each such span containing a true \(\tau\) side with at most one cut endpoint.

Span nine equals unit, and the actual span-ten cut also equals unit. Thus \(\sin(9\alpha)=\sin(10\alpha)\), and \(10\alpha<\pi\) gives \(\alpha=\pi/19\). The chain is a portion of a regular 19-gon. By [2444 §1][arc], on the opposite shore there is a true active pivot \(Q\) with two consecutive actual diameter mates \(P_t,P_{t+1}\) in this open shore, \(1\le t\le8\). Indeed the original nonstar has a \(P_4\), internal vertices available on each shore, and original crossing order ensures consecutive mates. The virtual regular vertex at index \(t+10\) modulo 19 is at distance one to both mates; it is on the same inner side of their line as \(Q\) and is opposite their short midpoint. Since \(QP_t=QP_{t+1}=D>1\), the actual equal-radius solution on this branch has radial distance \(r'>r\). For example, place the mate line at abscissa \(r\cos\alpha>0\) with the regular center at zero: its two equal-circle solutions have radial-axis abscissas \(r\cos\alpha\pm\sqrt{D^2-r^2\sin^2\alpha}\); only the minus sign is inside the mate line and it is smaller than the regular vertex's abscissa \(-r\).

The regular index steps to that virtual vertex, on the left exterior list \(P_0,\ldots,P_{t-1}\), run from \(9-t\) to 8; on the right exterior list \(P_{10},\ldots,P_{t+2}\) they run from \(t\) to 8. At least one contains both 7 and 8, including \(t=1,8\). For those actual regular-chain targets the squared distances to \(Q\) are \((r'-r)^2+(r'/r)\lambda_{j+2}^2\) for \(j=7,8\). They are strictly larger than the corresponding regular distances \(\lambda_9,\lambda_{10}\), strictly increase, and are below \(D\) (only the two genuine mates on the chain circle are at \(D\)). Hence they must be exactly \(\lambda_{10},\lambda_{11}\). Their increments over the regular squared lengths increase with \(j\) by the displayed affine formula. But
\[
 \lambda_{j+3}^2-\lambda_{j+2}^2
      =4r^2\sin(\pi/19)\sin((2j+1)\pi/19),\qquad j=7,8,
\]
strictly decreases, since \(\sin(15\pi/19)=\sin(4\pi/19)>\sin(2\pi/19)=\sin(17\pi/19)\). This contradiction uses only actual pair ranks; the virtual comparison vertex is not counted.

## 3. Exactly one \(\tau\) shore

If both arms at a true terminal of the unique cut are present, put the cut endpoints at \((0,0),(1,0)\). For the adjacent actual same-shore sides \(a_0,b_0<1\), the actual terminal diameter has ends \((a_0^2/2,a_0\sqrt{1-a_0^2/4})\) and \((1-b_0^2/2,-b_0\sqrt{1-b_0^2/4})\), up to reflection. Thus
\[
  p=a_0^2b_0^2/2+2a_0b_0\sqrt{1-a_0^2/4}\sqrt{1-b_0^2/4}\ge2m^2.
 \tag{4}
\]
The expression is increasing in each variable in \((0,1)\) and equals \(2m^2\) at \(m,m\).

If exactly one shore has an actual interior \(\tau\) side, Ptolemy at any vacancy gives \(p\le\tau\ell\). A marked \(\tau\) side would give \(p\ge2\tau m v>\tau\ell\), contradicting this. Any marked first-two type other than \(m,m\) gives \(p>\ell^2\) by \(2v>\ell/m\), forcing **every** vacancy to have its \(\tau\) base on the same shore. The five vacancies form a linear sequence of physical jumps after opening the component cycle at the occupied gap. At most one of the four interior components on that sequence is nonbare; there are therefore two consecutive internal bare components. Their three successive actual vacancy bases are consecutive sides on the shore of all the \(\tau\) bases, contradicting §2. Thus all real marks are \(m,m\), and one such mark exists. Equation (3) now gives \(p=2m^2-m^4/D^2<2m^2\). Because of (4) there is no full arm pair at either terminal. The two forced arms from the \(\tau\) shore occupy one at each terminal, so exactly these two arms are present (\(w=2\)). This also rules out \(w=0,1\) in this case. Crucially the original common-support ratio used in [3221][ranktwo] holds **verbatim**:
\[
                   \delta/m+m<3m<1 ,
 \tag{5}
\]
since \(m^2<p<1/25\).

We now use the **local h6 role certificate** in [3221][ranktwo], not its rank-two theorem on this configuration. For clarity its complete inputs apply as follows.
* The sole original profile is \(h=6,R=8,T=0,u=0,c=2,g=1\), with five genuine bare components. Equation (1) with \(w=2\) is exactly its original \(j\ge3+b+i\), \(j\le\min(5,s-i)\), \(s\in\{5,6\}\). Each terminal has exactly one arm; the lone strip has at most \(1+w=3\) original \(d\)-pairs (two missing arms and at most one active crossed leg; such a leg needs both real arms on its scan by [3207 §4][vacancy]).
* The original high-block flanks, strict mate comparison in each sum sign, and three optional low-sum active exclusions used in [3221][ranktwo] and [3215 §2][ranktwo21] depend on the actual diameter cells and actual filled unit flags, \(\delta<p\), and (for the low-sum exclusions) \(d\le2-D\). They do not depend on whether a low side is rank two or rank three. Every original side is low; \(D^2<2d^2<1+d^2\) by (2) and \(\delta<p\). In the low sign the reciprocal bare chart takes two full adjacent vacancies, the marked terminal chart takes a true full vacancy and true first switch, and the five-cell chart takes five consecutive alternating diameter cells with all three original marks. These local tests never relabel a low side as \(m\) or \(\ell\).
* No pin can have a supported target in \(F=S\setminus H\), for the same original local tests of [3221][ranktwo] and [2678 §5][pins]: \(j\ge3+b+i\) and \(j+i\le s\le6\) give \(i\le1\), and \(i=1\) gives \(b\le1\). Vacant insertion needs both genuine crossed legs missing. Occupied insertion needs both actual arms absent at the relevant terminal, impossible here. A seam insertion has the real radial pivot obstruction even without marks. Pins keep their at most two real polygon contacts [3202 §1][smalloutside].
* In the joint outside graph, supported sources nominate their actual immediate flank slots; cut exits need their real arms and use the same slots. Every polygon site has the original unit covering witness used there: a cut site has its actual mate, and a retained active the unit step towards a true leaf mate or the original inner seam junction. Those local visibility and scan comparisons in [3207 §4][vacancy] use actual roles, not any rank-two palette. Ordered cut, active and isolate brackets, actual support mates, and the disjoint-edge diameter crossing rules are original, not rank-side comparisons. In particular (5) is the exact common-support hypothesis used to delete an isolate flank when its source has an actual \(F\)-partner sharing a unit center with the target. A pin is not given a virtual unit support. There are no hidden-to-isolate charges in this profile.

Thus the h6 rows of the unmodified [published verifier](verify-3221.py), run on these literal original roles, bound the strip, active and joint outside counts together by \(n\). Neither a rank-two numeric scale weaker than (5), nor a rank-two classification of profiles, is imported. The remaining finite count is the exact same enumeration of six occupied-jump positions, actual marks and arms, and all \(s\)-site outside roles, so it gives \(\mu(d)\le n\), a contradiction.

## 4. Both shores have an interior \(\tau\) side

Now all four original arms and both original same-shore extreme chords \(d\) are forced by §1. Use the actual singleton reflection of [3214 §4][matching21], whose local proof is unchanged by 9/9 rather than 9/10 shore sizes: label the opposite original shores \(X_1,\ldots,X_9\) and \(Y_1,\ldots,Y_9\) from \(U\) toward \(V\). The true terminal diameter cells have pairs \(X_1Y_9,X_9Y_1\); the opposite pairs \(X_1X_9,Y_1Y_9\) are the just-forced \(d\) chords. The perpendicular bisector of \(X_1Y_1\) reflects \(X_9\) to \(Y_9\), since they are on the same strict side of the line through the two anchors and have reversed prescribed distances \(d,D\) to them. The same bisector is that of \(X_9Y_9\); the actual arms place \(U,V\) on it. Thus the true cut line reflects the extremes and the same two adjacent lengths \(a,b\) occur at each shore's boundary, in the same order from \(U\) to \(V\). Each is one of \(m,\ell,\tau\) because the nine-step prefix to the opposite extreme consists of nine distinct distances through unit. The two original types at a terminal are \(a,b\), and direct substitution in (4) gives
\[
         p=2ab\cos\bigl(\arcsin(a/2)-\arcsin(b/2)\bigr).
 \tag{6}
\]

At least one vacancy is not \(\tau,\tau\), since otherwise the five vacancy sides on either shore give the impossible run of §2. Consequently \(p\le\tau\ell\). A genuine marked \(\tau\) would again contradict this bound. A marked \(m,m\) violates (4). The marked type is therefore \(m,\ell\) or \(\ell,\ell\), so \(p>\ell^2\) and every vacancy has at least one \(\tau\) side.

We need a sharp comparison even if \(a\) or \(b\) were \(\tau\). For any actual marked type \(x,y\), put \(B=xy\), \(A_0=ab\). If \(B\le A_0\), comparison of (3) and (6) gives \(B/A_0>\sqrt3/2\), since both cut angles are in \((0,\pi/6)\). Also \((a-b)^2\le2A_0\) by their ratio bound \(M+M^{-1}=4\). Hence the cut angle difference in absolute value is at most \(\sqrt{2A_0/3}\), by the derivative of \(\arcsin(a/2)\) on \((0,1)\). The mark's angle sum is at least \(\sqrt B/D>\sqrt{2A_0/3}\), using \(D^2<26/25\) and \(\sqrt3/2>(2/3)(26/25)\). Its cosine is strictly smaller, contradicting \(B/A_0\le1\) in the same comparison. Thus **\(ab<xy\)**. If \(x,y=m,\ell\), it forces \(a=b=m\), so \(p=2m^2\) and \(\ell/m=1/v\). If \(x,y=\ell,\ell\), it gives \(p>2(49/50)\ell^2\) by (3). In either case, \(p\le\tau\ell\) and (2) imply
\[
 \tau/\ell>19/10,\qquad \ell/D<29/200,\qquad
 \tau/D<29/100,\qquad m/D<7/50 .                               \tag{7}
\]
For the first type \(p/\ell^2=2v^2>2(49/50)^2\) and \((\ell/D)^2<(50/49)^2/52\); for the second \(p/\ell^2>2(49/50)\) and \((\ell/D)^2<25/(49\cdot26)\). The remaining two bounds follow from \(\tau<2\ell\) and \(p\ge2m^2\). In particular at least one boundary side \(a,b\) on each shore is not \(\tau\), also directly from \(ab<xy\le\ell^2\).

For a real vacancy side \(BX=z\) with actual opposite base of length \(z'\) and true opposing terminal diameter \(BA\), the inward cosine \(r_z=\cos\angle ABX\) is positive and satisfies
\[
                  r_z \le z/(2D)+z'/D .
 \tag{8}
\]
To verify it, take \(B=(0,0),X=(z,0)\). The corresponding real mate of \(X\) has first coordinate at most \((z^2-p)/(2z)\), since its cross-leg distance to \(B\) is at most one. The true mate \(A\) of \(B\) has first coordinate at most \(z'\) more and at least \((z^2+p)/(2z)>0\), from \(AX\le1\). This holds with no assumed mark. At a bare component between two vacant jumps, its predecessor and successor on a shore lie on opposite sides of its unique real diameter, by the strict original convex order. Thus the exterior turn between the two directed bases is \(\arcsin r_z+\arcsin r_{z''}\), with the signs adding. It is immaterial whether that diameter line equals any cut line.

Two successive vacancies around such a true bare cannot both have a \(\tau\) base on the same shore. Otherwise the intervening span-two chord is \(\lambda_4\), and by (7)–(8) each cosine is less than \(3\tau/(2D)<87/200\). Hence that chord is greater than \(2\tau\sqrt{1-(87/200)^2}>7\tau/4\). On this shore take the maximal successive \(\tau\) run containing one of these actual interior sides, and proceed toward a closed endpoint whose real boundary side is not \(\tau\). At the end of the run in this direction the last \(\tau\) side is still interior and is adjacent to a side of length at most \(\ell\). Indeed all sides of the closed shore have rank at most three, including endpoint sides by the nine-step prefix, and the non-\(\tau\) endpoint side cannot lie inside the run. This interval also has rank four, even if it touches one cut endpoint. But its length is at most \(\tau+\ell<(29/19)\tau<7\tau/4\). This proves the claimed incompatibility.

Open the original component cycle at the occupied gap. The five vacancies form at most two runs connected through bare components, since there is only one nonbare component. Call a vacancy mixed if exactly one base is \(\tau\). Any \(\tau,\tau\) vacancy must be in a singleton run by the incompatibility just proved. Thus among the five vacancies there is a run of **three consecutive mixed vacancies** linked by two real bare components, and in it the \(\tau\) side alternates. This statement covers an occupied gap touching the long path (one run), and each internal position of the long path (the two runs).

At least one vacancy is full by (1). A full \(\tau,\tau\) would give \(p=\tau^2\), contradicting \(p\le\tau\ell\). For any full mixed vacancy whose actual smaller base is \(r\in\{m,\ell\}\), the exact two-diagonal, two-unit-leg computation gives \(p=\tau r\), as in [3207 §3][vacancy]: put its \(\tau\) base at \((0,0),(\tau,0)\); the opposing mates have first coordinates \((\tau^2+p)/(2\tau),(\tau^2-p)/(2\tau)\) and equal heights on the same side, so their distance is \(p/\tau\). Fix the \(r\) given by a full mixed vacancy. If \(r=\ell\), then every mixed vacancy must have smaller base \(\ell\) and be full, by Ptolemy at that vacancy with both actual crossed legs at most one. All its inward cosines are then exactly \((\tau+\ell)/(2D)<9/40\).

If \(r=m\), then \(m>(49/50)\ell\): for a marked \(m,\ell\) this follows from \(\ell/m=1/v\), and for a marked \(\ell,\ell\) it follows from \(p>2(49/50)\ell^2\), \(p=\tau m<2\ell m\). A mixed vacancy with smaller base \(m\) is full, and its two inward cosines are \(r_0=(\tau+m)/(2D)<43/200\). At any mixed vacancy with smaller base \(\ell\), put \(\Delta=\ell-m>0\). The two actual crossed legs have squared deficits \(\varepsilon_0,\varepsilon_1\ge0\), and \(\varepsilon_0+\varepsilon_1\le2\tau\Delta\) by Ptolemy and the geometric–arithmetic mean inequality. At each projection let \(\varepsilon_z\) be the deficit of its specific crossed leg \(AX\) at the far endpoint of the side in (8); whichever actual leg it is, \(0\le\varepsilon_z\le2\tau\Delta\). Thus
\[
         r_z=\frac{p+z^2+\varepsilon_z}{2Dz}.
\]
With \(p=\tau m\) and \(z=\tau\) this is at most \(r_0+\Delta/D\); with \(z=\ell\) it is at most \(r_0+2\Delta/D\), since \(\Delta(1-\tau/\ell)/(2D)\) is the change in the no-deficit term. By (7), \(\Delta/D<(1/50)(29/200)\), so again every inward cosine of a mixed vacancy is below \(9/40\).

Among the three consecutive mixed vacancies found above, one shore has order \(\tau,\text{small},\tau\), while the other has \(\text{small},\tau,\text{small}\). Each real small side is at least \((49/50)\ell\) and at most \(\ell\) in either full-vacancy comparison case. On the former shore, project the sum of the three directed base vectors onto the middle base direction. The adjacent two real bare turns have cosine strictly greater than \(1-2(9/40)^2=719/800\); hence the long–short–long span is greater than \(2(719/800)\tau+(49/50)\ell\). The other span is at most \(\tau+2\ell\) by the triangle inequality. The former exceeds the latter because \((319/400)(19/10)+49/50>2\). But both actual span-three chords contain a genuine \(\tau\) side, so both are exactly \(\lambda_5\) by §1. This is the final contradiction.

All three-rank possibilities on the original active sides have now been treated, without assuming lengths for a nonexistent cut site or replacing the original point set. Along with published [3221][ranktwo] for rank-two sides, the diameter and a smaller original length are rare as claimed. \(\square\)

**Reproduction.** Run `sha256sum -c 3233.sha256` and `python3 -IB verify.py | diff -u replay.txt -`. The script checks rational gates, rank intervals, rotation witnesses and alternating-tag coverage, then replays the unmodified pinned 3221 integer role check, retaining its exact h6 rows. The geometric necessities are proved above; the finite checks do not sample coordinates.

## Immutable references

[gap]: https://github.com/blakestone-x/math/blob/114c4c97454ba20ffe02f6a3525f88db32a4c3d2/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[cuts]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[forest]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[arc]: https://github.com/blakestone-x/math/blob/69eb0dbf2d9943493f015c15bd0cde166675f3ee/Erdos-132-convex-lattice/nonstar-diameter-forests-cut-arc-rank-bound-2444/theorem.md
[pins]: https://github.com/blakestone-x/math/blob/114c4c97454ba20ffe02f6a3525f88db32a4c3d2/Erdos-132-convex-lattice/arbitrary-cuts-pins-bare-hidden-seam-transfer-2678/theorem.md
[population]: https://github.com/blakestone-x/math/blob/41d24f55552971f4358527d16a55f9ca24ae2e69/Erdos-132-convex-lattice/weak-long-retained-path-population-3200/theorem.md
[smalloutside]: https://github.com/blakestone-x/math/blob/b507504edcc0303cd21f00f89fc274e2890ed5db/Erdos-132-convex-lattice/small-outside-population-third-rank-3202/theorem.md
[vacancy]: https://github.com/blakestone-x/math/blob/fe2397f45dd11f61a0b3d7bd1dd8974bed48110a/Erdos-132-convex-lattice/saturated-weak-cut-polygon-with-vacancy-3207/theorem.md
[matching21]: https://github.com/blakestone-x/math/blob/044fa782bb1d6124ef6746adcaf8400321a9e48d/Erdos-132-convex-lattice/matching-cut-polygon-21-vacancy-orders25-and26-3214/theorem.md
[ranktwo21]: https://github.com/blakestone-x/math/blob/4c0e68d7724daf263a8b8f811d2b6ec561256baf/Erdos-132-convex-lattice/single-cut-rank-two-weak-polygon-21-orders25-and26-3215/theorem.md
[ranktwo]: https://github.com/blakestone-x/math/blob/fa6222660285ff071729502f41e448b6bd8e11a3/Erdos-132-convex-lattice/rank-two-cut-polygon-20-orders25-and26-3221/theorem.md
