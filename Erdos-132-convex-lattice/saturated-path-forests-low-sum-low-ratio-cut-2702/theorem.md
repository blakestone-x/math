# The low-ratio shoulder with arbitrary paths, bare edges and cuts (2702)

Let a planar set \(S\) of \(n\) distinct sites have three largest distances \(D>1>d\), minimum \(m\), and unordered pair count \(\mu\). Its diameter graph has \(k\ge3\) components with at least one edge, all actual paths. Let \(a\) count three-vertex paths and let \(\beta_2\) count the bare edges with **both** incident jumps vacant. Everything not in a nontrivial component is a diameter isolate. A cut is a unit pair of isolates, a pin an isolate without a unit partner, and a selected seam an isolate unit to two diameter mates of one active. Assume no pins or selected seams. Every original switch is marked, every vacant jump has both unit legs and exactly one actual ordinary double, and every occupied jump has all four actual arms. Simultaneous cut steps are allowed. Let \(L\) count multiedge terminal leaves with two or more singles (isolates with one active unit support and no cut partner), \(q\) the occupied jumps, \(\nu\le q\) the occupied jumps with singleton cut lists and both crossed active legs at \(d\), and \(T\) the number of occupied-jump incidences with a \(P_3\) component.

**Theorem.** Suppose
\[
                  \delta=1-d^2 \le p=D^2-1,\qquad
                   D+d\le2,\qquad \delta/m+m<\sqrt3 .
\]
For \(k\ge4\) the last premise may instead be \(\delta/m+m\le\sqrt3\). Then
\[
        \mu(d)\le n-(k-a-\beta_2)-L+\nu-T\le n-L.              \tag{1}
\]
The diameter is also rare. When there are no cuts this includes \(\mu(d)\le n-(k-a-\beta)-L\), where \(\beta=\beta_2\) counts all bare edges. This is an original-rank shoulder, with no order, palette, length-of-path, or cut-component bound. It does not include \(\delta>p\), high original ratios, pins, seams, missing marks, arbitrary \(n=21\), or the unrestricted Erdős–Pach conjecture.

The new local constraint is that a bare endpoint cannot spend *both* of its real mixed slots, regardless of whether each source is a cut exit or a selected ordinary double. This is exactly what allows occupied and vacant incidences to be reconciled without spending the same support or strip credit twice. We use [2680][shoulder] only for its actual shoulder switch calculations and local adjacent-pivot comparison, not its no-cut one-bare theorem.

## 1. Original geometry and support cap

Use the cyclic ordered diameter word of [1964][word] and the cut jumps and arms of [1960][cuts]. A jump \((W,R)\to(N,S)\) has actual diameters \(WR,NS\), ordinary sides \(WN,RS\) and crossed legs \(WS,NR\). In the retained order here **every original active is retained**: the components are actual paths, so there are no hidden mates or repeated fan advances. Distinct jumps have different unordered component pairs because \(k\ge3\); only the jumps about a bare component can share its two terminal sites. If a component is \(P_3\) its pivot can recur, but its leaves occur each at only one jump.

The three-component projective gap argument gives \(D\le2/\sqrt3\): orient the two diameters having gap at most \(\pi/3\) and exchange heads, with both cross lengths at most one. Put \(p=D^2-1,\sigma=D-1\). The shoulder assumptions imply
\[
 \sigma(2-\sigma)\le\delta\le p\le1/3,\qquad
 D^2\le2d^2<1+d^2,\qquad D<6/5.                            \tag{2}
\]
The possibly equal first diameter comparison is not used as a strict cutoff: the acute test requires only \(D^2<1+d^2\), and the shoulder's switch-geometry shortcuts will be strictly below \(1-p\) in squared length. All actives are exposed by their diameter disks and disjoint diameters cross. An active side is low by the two-diagonal comparison with an unincident diameter in a different component; an active two-step chord is at most one because a diameter would have to cross a retained diameter in each of two other components using its one-vertex open interval.

Write \(H_0\) for this strict active polygon and \(H\) for the polygon with the cut sites inserted. Each cut endpoint is exposed by the unit disk at its cut mate; each occupied jump has its two nonempty ordered cut lists. The active-to-cut neighbor sides in \(H\) are low (the unit arms go to the opposite shore). The cut-to-cut same-shore sides are likewise low by the cut crossing rule. Let \(K\) be the active unit intersection. The bounding-box center lies within \(D/\sqrt2<1\) of every active. Positive arcs in active hull order, two-tight junctions and no triple supports follow from [2255][vis]. All supported noncut isolates form \(E\), and each is a single or one of the selected ordinary doubles. Exactly one per vacancy is selected, and none occupies an occupied side by cut opposition. All pairs within \(E\) are at most \(d\).

The local exterior, visibility, acute and true-flank hypotheses in [2594 §§2–4][local] and [2602 §4][base] therefore hold: original actives have unit witnesses at a seam’s inward junction or at the unit step toward a fork leaf; a bare endpoint uses the unit step toward its mate, with both endpoints seeing all other actives and \(K\) within one. A cut endpoint uses its cut partner. For an ordinary side its two opposed diameter ends supply the exterior comparison; for a seam use the common mate; for inserted sides use the local opposite cut witnesses or a common cut mate as appropriate. The cut arms and strict hull provide the same high intervals, whether one or both component ends are bare. In particular unit rays to eligible supported sites lie strictly inside the respective polygon angle, including for \(H\); a cut endpoint with an arm uses a non-neighbor on its opposite shore, not a low active-to-cut side. We use these original comparisons, not any conclusion of an all-multiedge theorem on a pruned set. In particular the two-slot capacity, active original flanks, and the entire strip bound below do not need the large-sum relation \(D+d>2\).

**Support cap.** For an isolate \(X\) and an active \(V\), \(z=XV\) lies in \([m,1]\). Concavity of \(z(\sqrt3-z)\), the hypothesis at \(m\), and \(\delta<\sqrt3-1\) at \(1\) give \(z+\delta/z<\sqrt3\), or \(\le\sqrt3\) in the closed-ratio case. Two distinct \(d\)-neighbors of \(X\) both unit to \(V\) would thus have separation \(>1\), or \(\ge1\) in the closed case, by the two-circle chord formula. We use the latter only with target separation strictly below one. This applies directly to two \(E\)-sites. The active/cut neighbor uses are checked next.


## 2. True mixed slots and the special columns

A true slot at active \(U\) in \(H\) toward neighbor \(P\) pays at most one \(XP=d,\ XU=1\) by strict-side circle intersection. A single uses its own support; a double uses its support pointing away from its other support. A contact of a cut site leaving its strip passes through a **present** arm, with target the immediate neighbor beyond that active support in \(H\). Its other unit partner in this reading is the adjacent cut endpoint in \(H\), on the side away from the target. These are cases 1–3 of [2594 §3][local], using the exterior comparison [1963 (1)][exterior], acute scan [1899][scan], actual high intervals, arm geometry and (2), not a relation between component sizes. The new target neighbor can itself be a cut site of an adjacent jump; it is still the same single slot. In a double/exit assignment the support cannot have any single: such a single would be below one to the other neighbor, hence farther than the charged site from the target by angular monotonicity, despite being within \(d\) of that target.

The special columns are both bare endpoints and each multiedge terminal pivot. Let \(P,Q\) be the two immediate neighbors of a special \(U\) in \(H\). Always \(UP,UQ\le d\) and \(PQ\le1\), using the two-step bound for two active neighbors, or that any cut endpoint is an isolate. A leaf diameter mate \(V\) of \(U\) sees both neighbors within one. The actual units to the relevant mates are as follows.

* For a bare endpoint \(U\), its sole mate \(V\) is unit to both neighbors: across each incident jump this is the actual crossed leg if vacant, or first/last actual arm at \(V\) if occupied. If \(k\ge4\) then \(PQ<1\). When both are active they are in distinct *nonadjacent* blocks (predecessor/successor of the bare block, also at the wrap), so there is no leg/mark. Two cut neighbors belong to different jumps and cannot be cut partners. If one is a cut and one active, the active is in the other neighboring block, not an arm end of that cut's jump. These last two cases are also low at \(k=3\); for its two-active case use the strict ratio and \(PQ\le1\).
* For terminal \(U=P_2\) of a longer path, \(V=P_1\) is unit to its internal neighbor \(P_4\) by the original switch, and to its exterior neighbor by the filled leg or arm. The pair of these neighbors is low: the internal \(P_4\) is not a terminal end of this jump, so the pair is neither a crossed leg nor an arm. The same holds at the reverse end. Thus the support cap at \(V\) bars a single of either type above from tying both neighbors, including when a neighbor is a cut endpoint.
* For a \(P_3\) pivot, each of its two genuine leaf mates sees one of the two neighbors at one by its full leg/arm, and the other **below** one: the latter is across the other jump, and that mate is not one of its terminal ends. If the low neighbor is a cut this is the actual arm roster, and if active it is the original crossed-leg rule and uniqueness of the adjacent component pair. For a putative single, put it at \((1,0)\) with \(U=0\) and neighbor heights \(a_0,-b_0\) strictly of opposite signs. Set \(z_1=UP,z_2=UQ\). Their horizontal coordinates are \((z_i^2+\delta)/2\). The two dot-product bounds at a mate \(V\) are \(2V\cdot P\ge p+z_1^2\), \(2V\cdot Q\ge p+z_2^2\), with the extra \(\delta\) on its actual low side. Weight by \(b_0,a_0\), use \(V_x\le D\), and use either mate; their maximum extra weight is at least half. Hence
\[
       \frac{b_0z_1^2+a_0z_2^2}{a_0+b_0}\ge
               (D+1)(3/2-D)>13/18 .
\]
But \(a_0+b_0\le1\), so the smaller height at most \(1/2\) has squared span at most \(5/3-2\sqrt{5/12}<2/5\): the smaller root \(z_i^2=1+d^2-2\sqrt{d^2-h_i^2}\) applies for \(z_i\le d\), and its maximum here is at \(d^2=2/3,\ h_i=1/2\). It carries at least half the weight and the other span is below one, so the same average is \(<7/10\). This is the [2680 §3][shoulder] two-mate check, including \(k=3\), now using actual arms where present.

For a double or cut exit at the \(P_3\) pivot tying \(P\) and unit to \(Q\), use the actual mate low to \(P\). Change the horizontal coordinate at \(Q\) to \(z_2^2/2\) in that calculation. Its extra \(\delta\) stays with \(P\), and the weighted inequality becomes
\[
 b_0(z_1^2-(D+1-\delta))+a_0(z_2^2-(D+1))\ge0.
\]
Both parentheses are negative because \(z_i^2\le d^2\) and \(D+1-\delta=D+d^2\). Thus neither a double nor a cut exit can spend a \(P_3\) pivot slot, and singles at it spend at most \(e_U\), their number.

**One mixed slot at a bare endpoint.** Let \(U\) be bare with mate \(V\), and its two immediate neighbors in \(H\) be \(P,Q\); each is actually unit to \(V\). Suppose two distinct mixed sources \(X,Y\), one in each direction, satisfy
\[
        XU=YU=XQ=YP=1,\qquad XP=YQ=d .
\]
Distinctness follows also from \(XQ=1\ne YQ\). These sources arise from different incident jumps: the source uses the support or actual arm on its own jump, and targets the immediate neighbor across the other one. Two cut sources from different jumps cannot be unit partners. A supported noncut source cannot be unit to any cut or other supported isolate since it would itself be a cut site. Hence \(XY\le d\) in all three type combinations.

Put \(x=UP,y=UQ,\ A=\arcsin(x/2),B=\arcsin(y/2),\ \phi=\angle PUQ\). The strict polygon-angle conditions put the bearings of \(Y,X\) relative to \(UP\), measured toward \(UQ\), at \(\pi/2-A,\ \phi-(\pi/2-B)\), respectively. Both are strictly inside, so \(\phi>\max(\pi/2-A,\pi/2-B)>A+B\) because \(A,B<\pi/6\). Also \(UV\) lies strictly inside this angle, and the cosine of the angle from \(UP\) to \(UV\) is
\[
            \frac{p+x^2}{2Dx}>\frac{x}{2},
\]
as \(x^2<D+1\); likewise at \(Q\). Thus \(\phi<\pi-(A+B)\). Subtraction of the two \(d\)-squares in these coordinates gives
\[
 0=XP^2-YQ^2
   =4\sin(A-B)\{\sin(A+B)-\sin\phi\}.
\]
Since \(\sin\phi>\sin(A+B)\), the only possibility is \(x=y\). In the frame \(U=(0,0),V=(D,0)\) the neighbors are \((a_0,\pm b_0)\), with \(a_0,b_0>0\), and the two sources are \((\cos\eta,\pm\sin\eta)\) with \(\eta>0\). Indeed the unit-to-neighbor bearing is unique on the polygon-angle side and the two neighbors reflect in the \(UV\) axis; the sign of the source opposite its unit neighbor follows from the strict cosine inequalities just proved. Write \(\tau=\sin\eta\). Subtracting the unit and \(d\) squares, then comparing the unit square about \(V\), gives
\[
             \delta=4b_0\tau,\qquad
             p=\delta/2+2a_0(D-\cos\eta).                       \tag{3}
\]
Here \(b_0\le1/2\) because \(PQ\le1\), and \(\tau<1/2\) because \(XY\le d<1\). The sources are on the inside toward \(UV\), with \(\eta<\pi/2\), so \(\cos\eta>\sqrt3/2\). The neighbor equation gives
\[
 a_0=D-\sqrt{1-b_0^2}
      =\sigma+\frac{b_0^2}{1+\sqrt{1-b_0^2}}<13/42
\]
using \(D<7/6,\ \sqrt3/2>6/7\), and \(a_0<D/2\). In particular \(1/(1+\sqrt{1-b_0^2})\) and \(1/(1+\cos\eta)\) are both below \(7/13\). Assuming \(\delta\le p\), (3) gives \(b_0\tau\le p/4\). Therefore
\[
 \begin{aligned}
 a_0\tau^2
    &\le \sigma/4+(7/13)(p/4)^2
      < (1/4+91/3456)\sigma,\\
 a_0(D-\cos\eta)
    &< \left(13/42+(7/13)(1/4+91/3456)\right)\sigma
      =\frac{144139}{314496}\sigma<\frac{\sigma}{2}<\frac p4 ,
 \end{aligned}
\]
using \(p=(D+1)\sigma<(13/6)\sigma\) and \(\sigma<1/6\). This contradicts the second equation of (3), which with \(\delta\le p\) requires \(a_0(D-\cos\eta)\ge p/4\). Only one mixed slot can therefore be spent at a bare endpoint, not one per incident jump. No assumption \(D+d>2\), strict-ratio comparison, or special placement of either source was needed in this two-mixed exclusion.

## 3. Original active flanks and cut strips

Use the active polygon \(H_0\) for an active \(d\)-pair. In the two inward high-readings either it is a missing mark (both high partners diametral), or there is a unit mark \(UX\) and the active target \(Y\) is the immediate original neighbor of \(U\) on the other side. Missing marks are only the occupied crossed legs, already in their strips. In the latter reading, for every actual mate \(V\) of \(U\) the strict cyclic order \(Y,U,V,X\) or its reversal gives
\[
                         YV+1>YX+UV=d+D.
\]
In particular \(YV>d\); we never infer \(YV=D\) from \(D+d\). If \(Y\) is outside the component, it is across an incident jump and any such \(YV\) must be unit (not diameter). An occupied jump has **no** active unit legs, so such a target cannot be across an occupied gap. A pivot with two diameter mates also cannot have an outside target even at a vacancy: one original jump can supply at most one active mark between \(Y\) and its two mates. Thus every surviving active assignment points to a real neighbor in \(H\), not across an inserted list.

* At a bare endpoint the mark itself comes from a vacancy. To have the required \(YV=1\) the other gap must also be vacant. There are then two actual full trapezoids, and [2672 §2][bare] shows both cross-flank candidates have squared length \(<1-p\le d^2\). This is its explicit product-of-bases calculation (depending only on those two full jumps and \(D<\sqrt2\)), equally at a wrap or with any adjacent component sizes.
* At a path terminal the only potentially new cross-gap shortcut from an internal switch is between that exterior active neighbor and the fourth vertex of the path. If its gap is occupied it was just excluded by \(YV>d\); otherwise the actual full vacancy and the marked terminal switch give exactly [2680 §2, (1)][shoulder], which makes it \(<d\). At a \(P_3\) terminal leaf there is no internal switch. At a longer terminal pivot the only inside-neighbor active shortcut sees the same fourth vertex from the external mark's other reading, so is also \(<d\). No shortcut through a pruned or virtual neighbor is used.
* With both directions inside a longer path, a putative active assignment from a three-step switch has either a one-step diameter or a five-step contact. The five steps in [2680 §2][shoulder] are actual original sites here, all three switch marks present, their two-step bounds at most \(d\) since same-row two-step pairs are not marks, and \(d\le2-D,\delta\le p\) from (2). Its alternating-five-step calculation makes the latter \(<d\). The only remaining active charges are at terminal leaves from their actual marked vacant leg toward the internal sibling side, the same one possible slot as a double. A cut exit at such a leaf instead requires its jump occupied, and charges the same internal direction. Full switches make no additional charges there.

A general nonspecial active column costs at most \(1+e_U\), by two-slot capacity and the prohibition of singles in a mixed double/exit column. At an empty multiedge terminal leaf there is at most the one shared slot just checked; an interior nonspecial column cannot receive an ordinary double or exit because it has no jump. If a leaf has \(e_U\ge2\), the capacity is at most two, saving one from \(1+e_U\). A special column costs at most \(e_U\) plus its *actual selected* number of mixed assignments. This selects only one assignment of any multiply nominated actual pair, and no mixed assignment occurs at \(P_3\) pivots. The base outside-strip active or mixed cost is therefore
\[
                        t+e-(2k-a)-L,                           \tag{4}
\]
before adding the actual mixed charges at the longer terminal pivots and the bare endpoints, where \(t\) is the number of actives and \(e=\sum e_U\).

At an occupied jump use the opposed closed lists \(W,[G],N\) and \(R,[H'],S\). If its \(c_g\) cut vertices have \(s_1>0\) single steps and \(s_2\) simultaneous steps, the [2594 §2][local] flank scan gives at most two end charges, \(s_1-1\) turns and \(2s_2\) simultaneous sides. Since \(c_g=2+s_1+2s_2\), this is \(c_g-1\). If \(s_1=0,s_2>0\), there are no end charges and the same scan gives at most \(2s_2\). If both lists are singleton, the only unmarked cells in the \(3\)-by-\(3\) strip are the two crossed active legs, so its total is at most \(c_g-1+\mathbf 1_{\text{both tie}}\). These are the original full-arm scan counts with (2); the stronger numerical rejection of both legs in [2594][local] is not used. Thus the strip total is at most \(c-q+\nu\), \(c\) the number of cut sites. A cut exit has a target strictly beyond its closed strip list and is already treated as a column charge. Because the source cut endpoint belongs to just this one jump, the pair cannot be in any other strip. No hidden mates or seams are restored.

## 4. The combined supported and mixed expense

Write \(v=k-q\) for the vacancies. We first assign contacts within \(E\) to their missing ordinary directions, then make the simultaneous original-slot debit. No pair with an active or a cut in it is classified as an \(E\)-pair.

For pairs inside \(E\) use the actual ordinary and seam bracket localization of [2594 §4][local]. Opposite ordinary supports are required by the virtual bracket comparison, and a bad seam bracket requires an actual partner unit to its pivot by the height comparison. A selected ordinary bracket is good. At an occupied jump the present arm in a direction gives a good substitute bracket at its support: it is along the unit arc strictly beyond the singles toward the nominal ordinary junction, since its opposite same-cell cut partner is at unit from the arm and strictly below one from every \(E\)-single. The exterior/unit order and monotonicity are the same in a bare component and in a path. Thus no supported pair is owed at an occupied direction. For two singles, each has a bad bracket; a bad seam requires the other support to be the seam's pivot, hence in the same component. Two bad seam brackets are ruled out by [2680 §4][shoulder]'s local adjacent-pivot calculation, not by a high-sum or a no-cut theorem. Its two original supports are adjacent pivots with their actual outboard diameter mates on the same side; those mates and the actual singles retain their original distances. The bound uses \(\delta\ge(2-\sigma)\sigma\), \(D<7/6\), and \(1-p\le d^2\), all checked in (2). A single bad seam bracket instead locates the matched path leaf–pivot reading at the other's bad ordinary side: its pivot and this leaf must be opposite terminal ends of that jump. Two bad ordinary brackets in distinct components must belong to their unique common jump (regardless of bare repeats), and would require both ordinary sides unselected, impossible. If both brackets are ordinary and both supports are in the same component, an opposite-shore reading pairs just the two ends of an actual terminal diameter. A same-support pair has no bad bracket. For a single and a double, the single support must be on the opposite shore of the double's own (vacant) jump by the double's virtual comparison. This accounts also for a single whose bad bracket is a seam (then the double includes its pivot). There is no expenditure on a selected ordinary direction.

Only two unselected supports per vacancy can nominate singles. At an unselected path pivot only its ordinary-facing extreme is eligible; possible matched single and selected double partners share one support, so the cap allows at most one. At a path leaf its matched pivot has two good brackets (selected and the other seam or fork gap against this partner), leaving only the opposite selected double, again at most one. A selected-side single that is a matched partner is part of the other endpoint's paid pair, not a second expense. At a bare edge, a vacant missing side nominates the actual ordinary-facing extreme at that endpoint. If both incident directions at one endpoint lack a good bracket, only the two actual extrema can tie; the same single is counted once if both extrema coincide. Every unpaid partner has the opposite bare endpoint as support (mate single or opposite-shore double), so each actual bare nominee pays at most one contact across both jumps. An occupied direction is protected and contributes no nominee, including when the other side of the same bare component is vacant. Thus path and bare singles cost at most \(2v\) in total. Each vacancy has one double, with no within-jump double pair; two doubles in distinct jumps can tie only if their opposite-support tests exhibit two *distinct* shared terminal centers. Only the two jumps around a single bare component do so, with at most one actual double at each, and both jumps must be vacant. This gives at most \(\beta_2\) cross-double pairs. If a double lies between two bare components, its referrals concern different other doubles and different shared bare components; no pair is used in two categories.


**Repayment at the path pivots.** A mixed ordinary double assigned at a longer terminal pivot \(P_2\) has a vacant jump and the actual interior target \(P_4\). Its opposite endpoint in the same terminal diameter is the leaf \(P_1\), on that jump's unselected ordinary side. The only possible \(P_1\)-single expense was a tie to this double. Since \(P_1P_4=1\) by the actual marked switch, and any \(P_1\)-single sees \(P_4\) strictly below one, the support cap at \(P_1\) forbids this second tie to the double. This offsets precisely one mixed assignment against its distinct leaf nominee. No such repayment depends on a cut-deleted rank. At two pivots the leaf/jump indices are different, even when one double supplies both contacts. A longer terminal pivot's cut exit instead contributes at most one extra slot per occupied incidence of that longer component. There are no mixed assignments at a \(P_3\) pivot.

**Repayment at a bare component.** Let \(AB\) be this bare edge and \(r_B\in\{0,1,2\}\) its number of occupied incidences.

* If \(r_B=0\) there are two vacant assignments to start with, one at the unselected endpoint of each jump. If the two selected sides use opposite endpoints, a mixed ordinary double at either endpoint empties its singles list, and erases the missing-direction candidate of the other jump **at that same endpoint**. If both use endpoint \(A\), all expenses of this type are \(B\)-singles tying one of those two doubles; selected sides at \(A\) prevent any matched \(A\)-single reading. A mixed double at \(A\) ties its other actual \(H\) neighbor (here across the other vacancy), which is unit to \(B\) by the full leg. Every \(B\)-single is below one from that active target, so the support cap at \(B\) prohibits that double from tying a \(B\)-single as well. Any still unpaid double can tie at most one such single, again by common support. The reflected same-endpoint case is identical. The sum of all these \(E\)-single contacts and special mixed charges for this bare edge is at most two. This includes empty lists and coincident nominations.
* If \(r_B=1\), say the ordinary double at its vacancy uses \(A\), only \(B\) has a nominal \(E\)-single slot. A mixed charge at \(B\) can only be the cut exit; it empties the \(B\)-single list and takes the place of at most one vacant expense, as a bound on their sum, without subtracting any nonexistent contact. At \(A\), the possible ordinary double and cut exit together cost at most **one** by the two-source exclusion. The combined cost is therefore at most two, one for the nominal vacant side and one for the occupied incidence.
* If \(r_B=2\), no supported-only single expense is owed here, and each endpoint permits at most one mixed assignment. The combined cost is at most two, one per occupied incidence.

Thus the combined bare cost is at most its nominal vacancy slots plus \(r_B\). An adjacent pair of bare components can share a selected double or a cut site, but not the two support lists or the two paid slots: their paid slots belong to distinct **actual active centers**. A chosen mixed pair is assigned to only one slot even if both centers nominate it. A path or bare credit suppresses only single-containing pairs; the \(+\beta_2\) double-double allowance is unchanged. We never repay the same \(E\)-pair twice or spend the same occupied incidence in the strip.

In total the \(E\)-cost plus the special mixed assignments is at most
\[
                         2v+\beta_2+2q-T .                       \tag{5}
\]
Indeed each vacancy has two nominal expenses, and each occupied jump has exactly two component incidences, of which a \(P_3\) incidence contributes no extra slot. Add (4), (5), and the separate \(c-q+\nu\) strip bound, then use \(n=t+c+e+v\). This proves the first bound of (1). To absorb \(\nu\), orient the component \(k\)-cycle and assign each exceptional singleton jump to its head. These heads are distinct. A head is a longer component or a bare edge with at least one occupied jump, counted in \(k-a-\beta_2\), or a \(P_3\), for which use its own occupied incidence counted in \(T\). So \(\nu\le k-a-\beta_2+T\), proving the second bound. The positivity, occupancy, and slot arguments did not require unit richness; in this exact saturation the original surplus is \(\beta-\ell\), where \(\ell\) counts simultaneous cut steps, but we have not used it to restrict the steps.

## 5. Exact control with both crossed singleton legs at \(d\)

Choose the root \(p\in[.24005930,.24005931]\) of \(-p^3+3p^2+16p-4=0\), whose derivative is positive there. Put
\[
 D=\sqrt{1+p},\qquad d=1-p/2,\qquad x=\sqrt{2p-p^2/4}.
\]
Then \(Dx=1-p\) by the polynomial and the positive root choices. In active cyclic order take
\[
 \begin{array}{lll}
 W=(-x/2,-d/2),& N=(x/2,-d/2),& A=(D/2,0),\\
 R=(x/2,d/2),& S=(-x/2,d/2),& B=(-D/2,0).
 \end{array}
\]
Their three diameter identities are \(WR,NS,AB\), and the four vacant crossed legs are \(NB,AS,AW,BR\): their common square is \(((D+x)^2+d^2)/4=(D^2+Dx)/2=1\). The only occupied jump is \(WN/RS\), with the cut \(G=(0,-1/2),H'=(0,1/2)\). The four actual arms are \(GR,GS,H'W,H'N\), of common square
\[
                  x^2/4+((d+1)/2)^2=1 .
\]
Both occupied crossed legs \(WS,NR\) have the exact length \(d\). At the two other jumps select just the inward unit junctions \(J_1(N,A),J_1(A,R)\), where
\[
 J_1(C,E')=(C+E')/2+\sqrt{1-|E'-C|^2/4}\,J(E'-C)/|E'-C|
\]
and \(J\) denotes the counterclockwise quarter-turn.

The verifier certifies the IVT signs on the two rational endpoints and all remaining strict pair inequalities over the full root interval. The roster has ten distinct sites, three diameters, thirteen units, two actual \(d\)-pairs, and \( .246<m<.248,\ .879<d<.881\). Thus \(D+d<2\), \(\delta=p-p^2/4<p\), and the original ratio is strictly below \(\sqrt3\). It has \(q=\nu=1,\beta=3,\beta_2=1,a=L=T=0\). The example hits the actual singleton-overrun regime instead of testing a pretend rank cap or treating an approximate tie as exact.

For a local check on the need for \(\delta\le p\) in the simultaneous two-source proof, take \(D=21/20,\ b_0=2/5,\ a_0=D-\sqrt{1-b_0^2}\), \(U=(0,0),V=(D,0),P=(a_0,b_0),Q=(a_0,-b_0)\), \(X=J_1(U,Q),Y=J_1(P,U)\). Both mixed slots genuinely tie at their common distance \(d\), by reflection. The unit identities follow from the two junction definitions and \(VP=VQ=1\); all other required lows and inner bearings have strict margins. The checker certifies \(.908<d<.909\), so here \(\delta>p\). This six-site local control does not make \(P,Q\) active neighbors of a three-component forest and is not a counterexample to (1).

Run **python3 -IB verify.py** and compare [replay.txt](replay.txt). This independently reproduces the rational root and rank inequalities, the scalar margin in (3), and the finite role diagnostics for simultaneous, adjacent-bare, and overlapping nominal payments. Geometry and proof are analytic; the diagnostics do not assert a finite search over all plane configurations. No external peer review or priority claim is made.

[word]: https://github.com/blakestone-x/math/blob/36e0ea4b2a04b52efd55cf55ed7f8638dc186e27/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[cuts]: https://github.com/blakestone-x/math/blob/c8303516951ceb2230b7bd448097150b82eee3ff/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[vis]: https://github.com/blakestone-x/math/blob/36e0ea4b2a04b52efd55cf55ed7f8638dc186e27/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md
[local]: https://github.com/blakestone-x/math/blob/0cb944c3065cf89875358c0bc211a51baa0b023d/Erdos-132-convex-lattice/many-multiedge-trees-arbitrary-cuts-no-seam-2594/theorem.md
[base]: https://github.com/blakestone-x/math/blob/a396ac9b32f22a9c0dfcaeff4039136c0118790d/Erdos-132-convex-lattice/multiedge-forest-seam-transfer-zero-surplus-2602/theorem.md
[shoulder]: https://github.com/blakestone-x/math/blob/7cbfdcfc5ed5a9086603866eb9c4156825648fc3/Erdos-132-convex-lattice/arbitrary-path-low-ratio-shoulder-2680/theorem.md
[scan]: https://github.com/blakestone-x/math/blob/36e0ea4b2a04b52efd55cf55ed7f8638dc186e27/Erdos-132-convex-lattice/exposed-targets-pinned-distance-degree-1899/theorem.md
[exterior]: https://github.com/blakestone-x/math/blob/36e0ea4b2a04b52efd55cf55ed7f8638dc186e27/Erdos-132-convex-lattice/matching-junction-locality-1963/theorem.md
[bare]: https://github.com/blakestone-x/math/blob/7bda4a2ebe292763bb625b18d3de2240b859cac0/Erdos-132-convex-lattice/low-ratio-p3-one-edge-shoulder-2672/theorem.md
