# Wide and equality selected spans without cuts: the original sole retained P6 at order 22 (2991)

On 22 distinct planar sites call a positive distance **rare** if it occurs on at most 22 unordered pairs. Normalize the two greatest realized distances to \(D>1\) and one, and let \(m\) be the minimum. A cut is an actual unit pair of diameter-isolates. A pin is a diameter-isolate with no original unit partner. Retain both extreme original diameter mates at each pivot and suppress only its strictly intermediate original true leaves. A selected seam is a diameter-isolate unit from both those actual extreme mates; its span \(x\) is their separation.

Suppose the original diameter graph is a forest with exactly two components containing edges, exactly one a nonstar. Suppose there is no cut and some actual selected seam has span \(x\).

**Theorem A.** If the nonstar retains a path of order six, there are at least two pins, and \(x^2\ge D(D-1)\), then there are two distinct rare distances.

**Theorem B.** If the nonstar retains a path of order seven or eight, there are at least three pins, and \(x^2>D(D-1)\), then there are two distinct rare distances.

The exterior component may be a single edge or a multiedge star. Theorems A and B have different span endpoints and pin thresholds. In particular B does not settle equality at retained seven or eight, nor their two-pin strict-wide cases. Neither statement covers unrestricted order 22. All lengths, sites and multiplicities remain original.

## 1. Original count, marked turns and actual positive vacancies

Assume failure. By [2965], all original nondiameter lengths are rich (at least 23 pairs), exactly ten positive lengths occur, there is only one realized length at most \(w=\sqrt{D^2-1/4}-\sqrt3/2\), and it is \(m\). For all original selections the actual shift is \(m>\max(D-1,1/13)\) and the common actual span is \(w<x<2-D\) with
\[
 m=q(D,x):=\sqrt{D^2-x^2/4}-\sqrt{1-x^2/4},\qquad
 16/15<D<7/6 .
\]
At retained order at least six the angular part of [2965, §2][2965] gives \(D<28/25\). The two-term gap above the rich original minimum from [1319] gives \(\lambda_2^2\le(2+\sqrt3)m^2<37321m^2/10000\) for the second smallest actual length.

Let \(s=0\) for an exterior single edge and \(s=1\) for a multiedge exterior star. Let \(u\) count all omitted original leaves, \(i\) pins, \(j\) all selected seams, \(b\) actual selected home pivots, \(L_0\) missing original switches, and \(J-M\) the net of actual ordinary doubles and missing crossed unit legs at the two vacancies. By original [2965, §1][2965] with no cuts,
\[
 N-22=j+J-M-(1+s)-u-i-L_0,\quad N=\mu(1),\quad j\le b+s .
\]
Each original vacancy contributes at most one to \(J-M\). Thus
\[
           u+i+L_0\le b,\qquad J-M\ge 2+u+i+L_0-b.             \tag{1}
\]
If \(u+i+L_0=b\), both actual vacancies contribute one. A vacancy contributing one has either one ordinary double and both legs unit or two doubles and exactly one leg unit. In either event choose its real ordinary side with endpoints \(H,T\), its actual double \(O\), and the other end \(K\) of the same facing home diameter so that \(KT=OH=OT=1\). The exterior support \(T\) is the endpoint of the real facing exterior diameter, not an arbitrary unit-circle point of another component. This is the local role from [2913, §1][2913]. If both vacancies are positive a specified true home end may be chosen; when just one is positive we only choose a window at that actual end.

Let \(\alpha=2\arcsin(x/(2D))\). Each home mate span, including an unselected span, is strictly below \(2-D\) by crossing an actual exterior diameter, so all full fan angles and their original atomic portions lie in \((0,\pi/3)\). An original switch, if marked, concerns the last actual atomic turn at one pivot and the first actual atomic turn at the next, even when their retained edge crosses the whole fan. This is the consecutive three-cell rule of [1964], not a replacement of a split fan's bordering mark by a retained three-edge chord. On actual bordering turns \(A,B\) its unit equation is
\[
       D^2-1=\mathcal H(A,B)
       =8D^2\sin(A/2)\sin(B/2)\cos((A+B)/2).
\]
Indeed the corresponding original three-edge end chord has square \(D^2-\mathcal H(A,B)\), by expanding the alternating diameter-vector sum. The function is strictly increasing in either variable on the actual angle domain (the derivative in \(B\) has the sign of \(\cos(B+A/2)\)). Put \(\sigma=D-1\), \(\tau=\arccos((D+1)/(2D))\). Then \(\mathcal H(\tau,\tau)=D^2-1\) and \(x^2=D\sigma\) is exactly \(\alpha=\tau\). A marked switch against an unsplit selected angle \(\alpha\) therefore has the unique companion \(v\) in its other actual atomic position; when \(\alpha>\tau\) it satisfies \(0<v<\alpha\), and when \(\alpha=\tau\) it is \(\alpha\).

We will use two order-neutral local exclusions already exact in public [2913, §3][2913]. The **terminals** board measures a true five-vertex window with three full and unsplit turns \(\alpha,v,\alpha\), both real bordering unit marks, both terminal pivot selectors, and the above actual \(K,H,T,O\) role at one end of that window. The **adjacent** board has \(\alpha=v=\tau\) instead, with actual selectors at one end pivot and the middle (reverse its five vertices if required). In either board the facing edge used is an actual original end of the home component, rather than the opposite end of a truncated window. The code uses only these named anchors, the ten-label bound and the first-gap estimate, and the geometric signs and genuine metric roles. It neither counts a reduced population nor requires the other positive vacancy. Unmeasured original sites, including a further selector or hidden leaf outside the measured fan window, are allowed. Cross-component active contacts and ordinary-double to active contacts exceed \(w\) by [2787] and [2797]; all needed upper bounds are one except the named original diameters. Any extra measured active diameter would close a cycle (or connect the original different components).

## 2. Strict wide: adjacent selectors pay distinct defects

Suppose \(x^2>D(D-1)\). For every pair of adjacent selected home pivots, use the missing switch at their boundary if both fans are unsplit: \(\mathcal H(\alpha,\alpha)>D^2-1\), so their actual full three-edge chord is strictly below one and the switch is absent. If at least one fan is split, charge one actual omitted original leaf at a split selected endpoint instead. No omitted leaf can be needed twice. Indeed a split selected pivot incident to two selected-selected boundaries would belong to three consecutive selected pivots with a hidden fan mate. This is impossible by [2917, Theorem A][2917], whose original hypotheses hold here: \(D<28/25<1.143\), actual \(m=q<.162\) since \(m<w\) and \(w<.137\) at \(28/25\), forest, and only ten actual labels. Each unsplit boundary uses a different switch and these are distinct from all omitted leaves. Hence if \(e_A\) counts adjacent home selection pairs,
\[
                   u+L_0\ge e_A,\qquad
                   i\le b-u-L_0\le b-e_A .
\]
The last number is the count of nonempty runs of selected pivots in a linear word of \(t-2\) positions, at most \(\lceil(t-2)/2\rceil\). We also have no original four-run by the order-neutral [2826, Theorem B][2826], since the forest has two components and common \(m>1/13\).

For **\(t=6\)**, \(i\ge2\) forces \(i=2\) and two selected runs. All these inequalities are equalities, so \(u+L_0=e_A\) and (1) makes both true vacancies positive. If \(b=2\), all original home switches are marked and no mate was suppressed. The overlapping marks propagate a four-turn alternating word. Its two selected pivots must have the same parity, since \(\alpha\ne v\); up to reversal they are \(1,3\). The true left window \(P_0,\ldots,P_4\) is the terminal board of [2913].

If \(b=3\), up to reversal the selected pivots are \(1,2,4\). There is one defect. With \(u=0\) the only missing switch is \(1|2\) (the boundary between pivots 1 and 2). With \(u=1\), all switches are marked and the omitted leaf must be at pivot 1 or 2 to avoid missing \(1|2\) in addition. Pivot 2 cannot split: its neighbor 3 has full \(v\) by the real mark \(3|4\) against the full selected \(\alpha\) at 4, so the actual switch \(2|3\) would demand a proper atom at pivot 2 to equal \(\alpha\), its whole turn. Thus the split, if present, is at pivot 1. In every case the true right window \(P_1,\ldots,P_5\) has unsplit turns \(\alpha,v,\alpha\) with actual terminal selectors, and its original facing right vacancy is positive. The same local board applies. There can be no other \(b\), since four in four positions is a forbidden run. This proves the strict-wide part of Theorem A.

## 3. Retained six at equality

Now \(x^2=D(D-1)\), so an original selected full fan turn is \(\alpha=\tau\). At any pair of adjacent selected pivots both fans must be unsplit: otherwise a bordering raw angle is strictly below \(\alpha\) and the other is at most \(\alpha\), hence their true three-edge end length exceeds one. A further diameter would close its original simple three-edge path into a cycle. With both fans unsplit the switch is actually marked by \(\mathcal H(\tau,\tau)=D^2-1\). Equation (1) and the four-run exclusion give \(2\le b\le3\) and \(u+L_0\le1\).

* **Two selectors.** Necessarily \(i=2,\ u=L_0=0\) and both true vacancies are positive. Equality propagates from a selected angle through the real marks, so all four full turns are \(\alpha\). Every selector pair except \(\{1,4\}\) lies in one of the two true-end five-vertex windows (the untruncated terminal edge of that end is retained). Such a pair is the terminal or adjacent local board above. The remaining pair \(\{1,4\}\) uses the new \(\mathrm{terminal}\) chart.
* **Three selectors with no home defect.** The home word again has all four turns \(\alpha\) (an exterior omission cannot change the four actual home turns). At least one actual vacancy is positive by (1), since \(i\ge2\) and \(b=3\). Either true-end window contains at least two of the three home selectors. Choose the positive end, and apply the appropriate local board.
* **Three selectors with one missing home switch.** There is no omission, and both actual vacancies are positive by (1). The one unselected full angle is \(\alpha\) if it has a marked neighboring selector. Otherwise it is the terminal pivot separated by the missing switch; all other angles equal \(\alpha\) and the opposite window has only real full marks, so the free turn is unmeasured. Use the indicated actual positive-end window.
* **Three selectors with one omitted home leaf.** All original switches are marked and both vacancies are positive. A split at a selected pivot with a selected neighbor was already excluded. If a selected split has neither neighbor selected, the sole unselected pivot forces the split to be terminal, with that neighbor unselected; the latter's other switch to an unsplit selected pivot forces its turn \(\alpha\), so the bordering proper atom at the selected split would have to be \(\alpha\), impossible. Thus the split is unselected. For a terminal split, use the opposite unmodified end window. For an interior split, reverse to pivot 2. Both its real bordering atoms equal \(\alpha\), by the two real marks to the unsplit selected neighbors, so its full turn is \(2\alpha\) and its original omitted leaf is on the midpoint spoke. The original selectors are \(1,3,4\); use the new \(\mathrm{hidden}\) chart.

The candidates "no home defect" and "one outside defect" have the same measured roles. No hypothetical mark at a split fan, unsupported outside end, or dropped original separator is used for a numeric boundary condition.

### The two directed equality boards

The new `verify.js` uses only \(D\in[16/15,28/25]\), \(\xi\in[-1,1]\); set \(x=\sqrt{D(D-1)}\) exactly and \(m=q(D,x)\). Use \(P_0=0\) and first lifted diameter direction \(1\) in complex coordinates. For \(\mathrm{terminal}\) use full angles \(\alpha,\alpha,\alpha,\alpha\); for \(\mathrm{hidden}\) use \(\alpha,2\alpha,\alpha,\alpha\). With consecutive bearings \(\phi_j\), \(P_{j+1}-P_j=(-1)^jD e^{\mathrm i\phi_j}\). At a selected pivot \(j\), its two spoke rays are \((-1)^j e^{\mathrm i\phi_{j-1}}\) and \((-1)^j e^{\mathrm i\phi_j}\); its actual selecting isolate is displaced from \(P_j\) by \(m\) along their inward bisector. At pivot 2 in hidden mode the real omitted leaf uses the same midpoint ray at radius \(D\). The initial sine and cosine are those of \(\alpha/2\), hence interval multiplication gives each bearing without floating-point trigonometry.

At either chosen real terminal edge, let \(K,H\) be either assignment of its endpoints. The positive-vacancy witness belongs to the signed atlas
\[
 T=K+(\xi,\pm\sqrt{1-\xi^2}),\qquad
 O=\frac{H+T}{2}\ \pm\sqrt{|HT|^{-2}-\tfrac14}\,R(T-H),
\]
where \(R\) is the counterclockwise right-angle rotation and both signs at \(O\) are kept independently of \(T\). Here \(w<HT\le1\), so no coincident circle-center degeneracy is discarded. The list includes representatives \(m,D,1,x\). For the other measured active–active distances there is no short pair: the only original possible extra leaf at pivot 2 is unpaired with another true leaf of its pivot among the measured names, and the endpoint leaves are at different pivots. A nonnamed measured active–seam \(m\) would make another active have both supports of that seam as diameter mates by [2797], forcing a four-cycle. All such remaining measured lengths exceed \(w\) and are at most one; seam pairs are at least \(m\) and at most one. Actual exterior \(T\)-to-home sites and ordinary \(O\)-to-active sites have the already stated original role bounds. The code weakens strict endpoint inequalities to closed intervals.

Families of disjoint directed length-square enclosures give necessary actual rank counts (eleven total, or nine above the upper second-rank bound, contradict the ten actual ranks). All roots and products are directed integer enclosures at scale \(2^{24}\), with exact BigInt fallbacks where needed. Each surviving sign bit passes to both closed children, with every permitted sign at \(O\) reconsidered. No width exhaustion is a rejecting leaf. The exact result is 6,879 boxes (depth 16) for the bare terminal case and 4,417 (depth 12) for the actual hidden interior case, zero unresolved. That finishes Theorem A.

## 4. Separate strict-wide high-pin statement for retained seven and eight

Here \(i\ge3\) and \(\alpha>\tau\). Section 2 forces exactly three selected runs, \(i=3\), \(u+L_0=e_A\), and two actual positive vacancies by (1). For \(t=7\) the only pattern is \(10101\); all home marks are present and no mate is omitted. The real left window \(P_0,\ldots,P_4\) has terminal selections at 1 and 3, with the companion \(v\) in its center. It is the local terminal board.

For \(t=8\), with \(b=3\) there is no defect and the four possible independent triples reduce to \(\{1,3,5\}\) or \(\{2,4,6\}\): all turns alternate and the selected turns must share one parity. Use the true left or right window respectively. With \(b=4\) the three-run masks in six positions are \(110101\), \(101101\), \(101011\). There is just one defect, either the missing original switch at the unique adjacent selected pair, or a leaf suppressed in one of its two fans. In \(110101\), the left pair is at 1 and 2; the true right window \(P_3,\ldots,P_7\) is unaffected and has terminal selectors 4 and 6. The case \(101011\) is its reversal. In \(101101\), the unique adjacent pair is at 3 and 4; if a leaf is suppressed choose the window which avoids its affected pivot (right for a split at 3, left for a split at 4). If the switch is missing, both windows avoid that boundary. In either window the two terminal selectors and their two actual unit marks give the three turns \(\alpha,v,\alpha\), and the corresponding true vacancy is positive. The 2913 terminals test applies. With \(b\ge5\) there are at most two runs in six positions, already impossible. This proves Theorem B without claiming high-pin equality for these lengths.

## Reproduction

Run `sha256sum -c 2991.sha256`, `python3 -IB roster.py | diff -u roster-replay.txt -` and `node verify.js | diff -u replay.txt -`. The directed board source has a literal `source-delta.diff` from the exact public 2913 source: the same verification primitives and the ordinary-vacancy wrapper with the actual new terminal sides, specialized to the two original P6 equality shapes. Authenticate the unchanged 2913 source and replay through `antecedents.tsv`; the old local adjacent/terminal charts can be replayed through its published standalone command, no publication of any old global n=22 theorem required. The discrete roster script confirms only finite ledger/selector counts; the analytic reductions above justify geometry. All antecedents are public and immutable; no other candidate freeze is an input.

[1319]: https://github.com/blakestone-x/math/blob/679e446f12ad18f83039a92e270f0a33454f5549/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[1964]: https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[2787]: https://github.com/blakestone-x/math/blob/2952889e87aef4c835b8914ae5425f59e0cc34af/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
[2797]: https://github.com/blakestone-x/math/blob/7810ba93e64926682c548e518363c7e95f4073e2/Erdos-132-convex-lattice/short-mixed-support-matching-2797/theorem.md
[2826]: https://github.com/blakestone-x/math/blob/868b99e5f580e9d6e53f61c77550a2640707d94d/Erdos-132-convex-lattice/two-component-selected-run-cap-2826/theorem.md
[2913]: https://github.com/blakestone-x/math/blob/8fad863a0fd92c067d9275ff6c6de06f3711a7ee/Erdos-132-convex-lattice/n21-no-cut-p5-positive-vacancy-2913/theorem.md
[2917]: https://github.com/blakestone-x/math/blob/7698ab69c2aa3db29bdb7e067fa8a8b9bfdb634f/Erdos-132-convex-lattice/hidden-mate-selected-triple-plateau-2917/theorem.md
[2965]: https://github.com/blakestone-x/math/blob/94c0745c2ba1ae9232c6998b49ca1d3962dcf921/Erdos-132-convex-lattice/n22-one-nonstar-normal-form-2965/theorem.md
