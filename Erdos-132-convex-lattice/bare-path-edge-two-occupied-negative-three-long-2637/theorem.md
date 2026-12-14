# Both occupied jumps at retained minus three: long bare paths (2637)

Let the nontrivial diameter graph of \(n\) distinct planar sites be a bare path \(P_1,\ldots,P_t\) on \(t\ge5\) vertices and a separate edge \(AB\). Normalize the three largest distances to \(D>1>d\), and let \(m\) be the minimum. An inactive unit pair is a cut; both jumps between the two components are assumed occupied by cuts. A selected seam is a noncut isolate unit to both diameter mates of a common path pivot. Write \(j_s\) for its number, \(\mu\) for unordered multiplicity, \(\lambda=\mu(1)-n\), and assume at least one pin (a site with neither a diameter nor a unit partner). Put
\[
 p=D^2-1,\qquad \delta=1-d^2,\qquad s=\delta/m,\qquad
 w=\sqrt{D^2-1/4}-\sqrt3/2 .
\]

**Theorem.** Suppose \(\lambda=j_s-3>0\).
* If \(s+m\le\sqrt3\) and \(t\ge17\), then \(\mu(d)\le n\).
* If \(s+m>\sqrt3\) and either \(t\ge9\) or there are at most three pins, then \(\mu(m)\le n\).

Thus the diameter and the designated distinct distance are rare in these scopes. There is no cutoff on \(n\), the cut shores, hull size or distance palette. The residual structural rows for smaller \(t\) below are **not** claimed excluded. No result is asserted for a different retained surplus, other diameter graph, or a vacant jump.

## 1. Word, scale and exact rows

Use [2627 §§1–2, before its deficit-specific contact inventory][base] and the public two-occupied cut toolkit there. The original cut geometry gives \(D\le2/\sqrt3,\ D\le\sqrt2d,\ m<w<9/50\). Each selected seam is at the one inward unit junction of its two mates, since the other unit intersection is farther than one from its pivot. There are at most \(t-2\) of these sites. Removing them leaves both cuts, their arms, all switches, and the pins untouched, removes exactly \(2j_s\) unit pairs, and leaves no noncut ordinary double. In particular \(j_s\ge4\) and an eligible path must have \(t\ge6\).

Write \(c,e,i\) for cut sites, noncut singles, and pins, respectively; \(g\) for the number of cut components; \(k_a,k_b\) for missing arms and switches; and \(k=k_a+k_b\). Put \(n'=n-j_s=t+2+c+e+i\). Counting the \(c-g\) cuts, \(8-k_a\) arms, \(t-3-k_b\) switches and \(e\) singles gives
\[
                 g+i+k=6,\qquad g\ge2,\quad 1\le i\le4.                \tag{1}
\]
A jump with \(g_J\) components has exactly \(g_J-1\) simultaneous steps in the ordered cut cells, so there are \(g-2\) such steps in total. If \(g=2\) both staircases are connected; if \(g=3\) only one step in one jump is simultaneous. All ends, even at singleton shores, are distinct arm roles.

For the low branch the original [2597 §1][seam] inequalities give \(\delta\le p-2w^2,\ D+d>2\). They also give the original unit-neighborhood test: a site \(T\) with \(UT\in[m,1]\) sees at most one unit neighbor of active \(U\) at \(d\); and every original \(d\)-neighbor of a selected seam is unit to its pivot. Thus at most one original pair at \(d\) is restored per seam. Count only retained pairs of the original length \(d\); if it disappears after deletion the conclusion follows immediately.

Before pin–pin, pin–single, and single–single pairs, the retained contact budget is
\[
          (c-2+k_a)+(t+2+e+k_b)+2i=n'+4-g .                            \tag{2}
\]
Here the constituent bounds use the following **local** rules of [2627 §2][base], which continue with up to three mark defects or simultaneous steps because:
* A cut's high interval is consecutive and only extended by its actual arms. An unmarked end is low and blocks any farther exit. On a simultaneous step its two different opposite partners supply the exterior witnesses; this comparison is per side and independent of the number of other steps.
* Per strip there are at most one unit of upper allowance per missing arm, one per turn, two per simultaneous step, and one extra at either end. The two extra readings at an end require incompatible single steps. The low-ratio two-leg singleton bonus is excluded by the original scale [2597 §2][seam]; a missing arm blocks its own leg. This gives \(c_J-1+k_{a,J}\) for a strip with \(c_J\) cut sites, with each unused missing-arm allowance independently removable. If both arms at one end fail, one further unit is saved: with some single steps, the extra at that end is absent; with no single steps the two-step-side count alone is \(c_J-2\); and at a singleton cut both crossed legs are blocked. This saving is separate from any strictly sub-\(d\) arm allowance.
* The outside slots are the four inward path slots at the terminal vertices and the paired exterior slots at \(A,B\). A missing arm cannot create an alternative exit; a missing switch merely allows its own one cell at \(d\); two active five-step flanks force the two outer units, contrary to \(D+d>2\). The outside budget has \(1+e_U\) at each path support \(U\), with \(e_U\) its number of singles, and \(2+e_A+e_B\) jointly at the separate edge, since an external cut exit there uses two slots. Each unsaturated interior column saves a unit and has no preset exit. Missing outer arms do not change the two inward neighbor slots at any interior path site.
* The pin-to-\(H\) bound is two by the local [2579 §5][one] proof (actual cut partners, \(\delta\le p,D\le\sqrt2d\), and no cross-component unit marks), independent of the number of pins.

The supported-only pairs and pin pairs are accounted separately below; in particular a cell cannot be reported as a savings if it was never budgeted.

## 2. Supported pairs, pooled pin targets and the simultaneous-step refund

### Supported-only contacts not pooled

Use the short unit-arc brackets and occupied missing ordinary comparison in [2627 §2][base]. Each contact of two noncut singles needs a bad bracket on both sides. With seam bounds on both it would be a genuine adjacent-pivot pair, impossible by [2579 §4 test 1][one]. A bad ordinary bracket requires the corresponding missing arm and an opposite-shore support at that same jump.

The only within-path supported pair is a terminal leaf/pivot tie, requiring the pivot arm missing. Its pivot extreme is unique and it ties at most one leaf-single by the original unit-neighborhood bound. If the leaf's arm is intact, the pivot has no preset and saturation would use both slots of that single. The cut neighbor in its near-side slot and the actual leaf-single are both unit to the leaf, so two ties at \(d\) are impossible; this saves a terminal column. If the leaf arm is also missing, refund its sole such pair by the above same-end strip saving instead. The two terminal pivots are different and neither debit uses an interior column.

A separate-edge supported pair needs a missing arm at **each** of \(A,B\), whether at one jump or split. With at most three arm failures at least one of those supports has just one missing arm and hence one relevant extreme, so there is at most one tie by the original unit-neighborhood bound at the opposite support. It spends the combined \(A,B\) column: saturation with singles at both forces exactly one at each, no double-slot exterior pair and all four mixed slots. Any intact opposing arm at one of the ends then makes its cut neighbor and the corresponding opposite single two ties in the same unit neighborhood. There is such an intact arm since no row has four missing arms. This debit is distinct from the path columns and same-end strip cells.

A different-component pair requires two failed opposite-shore arms at the same jump: at another jump the path support is not an opposite terminal center, so a separate-edge single's other ordinary bracket is good against it. At that jump, its two opposite-shore ports are each unique extremes (the path-side other seam is good, and the separate-edge other ordinary bound is good). The two possible cross pairs cannot both occur: their participants lie on the strict boundary of the active unit intersection in order of the four supports, so the two disjoint cross-pair chords would be opposite sides, noncrossing. All remaining sites here are noncuts, so all distances among them are at most \(d\); their disjoint diameter edges would have to cross. There is therefore at most one such pair per jump and at most one in total, since a qualifying jump uses two of the at most three holes. If this jump is connected with just two failed arms there, the cross type is excluded altogether. Its two complementary intact arms put opposite cut vertices on the two middle support arcs of one open boundary arc between the hypothetical contacts (the cut vertices cannot have second active arms at their other, missing endpoints); hence on the same side of the single-single \(d\)-chord. But their connected cut graph must assign its shores to opposite half-planes of that chord, since each unit cut crosses it, a contradiction. The half-lens crossing fact used here is proved next. In a connected jump, an unpaid cross tie therefore requires all three holes to be arms of that jump. In a disconnected jump we simply allow one unpaid cross tie.

### Pin targets and the pooled forest

For a pin-\(d\)-single tie, the radius-\(d\) disk at the pin strictly exposes the target \(X\). It inserts beyond an ordinary side: a seam side is excluded by the inward-pivot radial test of [2627 §2][base]. Choose names \((W,G,N)\), \((R,L,S)\) at its jump so insertion is beyond \(WN\) with support at \(R\) (reverse end and shore as needed). The mark order gives this support as \(R\) or \(S\); crossing every cut puts an \(R\)-single before \(G_1\). Since \(XL_1\) crosses \(WG_1\), at \(O=L_1=0\) write \(X=\alpha W+\beta G_1\) with \(\alpha,\beta>0,\alpha+\beta>1\). We have \(OG_1=1\) and \(OX\le d\) for the noncut \(X\). If \(OW\ge d\), the pin \(Y\) satisfies
\[
       2Y\cdot W\ge|Y|^2,\qquad 2Y\cdot G_1\ge |Y|^2+1-d^2,
\]
so \(2Y\cdot X>|Y|^2\) and \(YX<d\), contradiction. Thus the blocker arm \(WL_1\) is strictly below \(d\).

For completeness, this is a debit per distinct target, not per pin incidence. Along \(X\)'s active-unit supporting arc on the unit circle at \(R\), there is an outside branch away from the pin disk up to a geometric junction. A radius-\(d\) disk intersects a unit circle in a single arc shorter than \(\pi\); the supporting arc is also shorter than \(\pi\), so departure from its \(d\)-boundary cannot reenter before the endpoint, even in the tangent case. All branch points lie outside the active polygon but in its active unit intersection, where every active vertex stays exposed; hence they insert beyond the same unique side \(WN\) by continuity. A virtual inserting unit segment crosses every disjoint diameter by strict diagonal sum and its other endpoint being within one of all actives. The two diameters \(WR,NS\) of the jump restrict the two supports of the endpoint junction to \(R,S\): a different active support would have to be strictly in the opposite empty gap, whereas \(W,N\) would each fail one of these crossings. The endpoint is the unique inward intersection \(J(RS)\), since the outward one would insert beyond the side \(RS\) instead. Thus \(X\) is the unique actual extreme single at \(R\) toward this junction, regardless of the particular pin: every later point of the branch lies outside its disk. Its own arm \(RG_1\) is also missing: if present, the strict convex cyclic order at \(R\) puts \(RL_1,RS,RX,RG_1\) in that order within its interior angle. The last two points, at unit distance from \(R\), also lie within the unit disk at \(S\), so the bearing of \(RG_1\) is no later than the unique inward junction on its arc. Thus \(G_1\) would lie on the branch strictly beyond \(X\) toward \(J(RS)\), outside the pin disk (this is the actual-arm bracket of [2594 §4][poolprior]). It need not be strictly below \(d\). The blocker \(WL_1\) uniquely names the end, support and direction, including singleton shores and the two occurrences of the separate edge, whose cut lists differ. Distinct target singles therefore inject into distinct unused arm allowances. In particular a target requires the two arms at one diameter end to be missing, and cannot occur with at most one arm hole.

Define \(T\) to be the set of all pin-tied noncut singles. Both jumps are occupied, and the seam-side radial test above excludes any other insertion. All pairs of \(I\cup T\), including \(T\)-\(T\), are at most \(d\): the sites are inactive and never form a unit cut. If a pair in this pool is at \(d\), both endpoints of **every actual unit cut** have all four cross distances to it at most \(d\). In the common lens of a pair at \(d\) each closed half of the line has diameter \(d\): after scaling to centers 0,1 the upper arcs \((1-\cos u,\sin u),(\cos v,\sin v)\), \(u,v\in[0,\pi/3]\), have cross squared distance \(3-2(\cos u+\cos v)+2\cos(u+v)\le1\); same-arc and interior points follow by convexity. Thus the unit cut's ends lie in opposite open halves, and the longitudinal lens interval gives proper intersection strictly between both centers (only the centers attain the extremes). The cut line separates the endpoints of each pool edge. The cut-open pool forest theorem [2635][forest] now gives at most \(i+|T|-1\) edges including isolates. Its input here is exactly the noncut inactive set \(I\cup T\), with the four strict-crossing memberships just checked. The term \(|T|\) is paid once by the strict blockers just proved, never using the own arm as a second allowance. In particular when \(i=1\) the entire pool is paid, and with \(i=2\) it costs at most one further unit. Supported-only pairs having both ends in \(T\) may be counted here or in their separate allowances, but are not needed in both.

### Use of a simultaneous step by pin–pin chords

When \(k_a\le1\), any pin \(d\)-chord has **both thresholds interior** at its chosen jump. Both pins are strictly exposed by the other's \(d\)-disk, and all unit edges and diameters cross their chord since their endpoints lie in its common \(d\)-lens. Thus it is an opening of one pair of opposite ordinary gaps, by the sorted diameter order (which only uses crossing diameters). One shore has both end arms intact, so its pin is strictly between first and last cut sites, or an end arm would fail to cross. The first-first and last-last cells must cross and have matching before/after status, giving the other shore's threshold interior as well. No cut vertex is on the chord, since it is an endpoint of an actual unit cut which crosses properly. Nor is an active vertex on its line, because its diameter also crosses properly. A marked arm may only cross the chord in relative interiors, not create an equality threshold at a vertex.

If the thresholds are after \(G_a,L_b\), the unique move between before-before and after-after cells is
\((G_a,L_b)\to(G_{a+1},L_{b+1})\), a simultaneous step. Every listed index occurs, and a mixed threshold cell would not cross. In strict cyclic order the pins sit between \(G_a,G_{a+1}\) and \(L_b,L_{b+1}\), respectively. The two endpoints \(G_a,L_{b+1}\) lie on one open side of their chord, the two \(G_{a+1},L_b\) on the other. Neither flank is at \(d\): for each four-site comparison the pin chord is at \(d\), the candidate flank would be at \(d\), and all four pin-to-cut-end cross lengths are at most \(d\) since the pins are unsupported. The two disjoint diameter edges of this four-point set would have to cross, whereas the flank stays on one side. These are precisely the two noncut cut-to-cut cells given the two potential-flank allowances for **that** simultaneous step in the strip's \(2z_2\) term of (2). Neither is an active arm or an exterior pair, so both refunds are available independently of any such allowance.

Thus for \(g=2,k_a\le1\) no pin pairs are possible, since both jumps are connected. For \(g=3,i\ge2\) equation (1) gives \(k_a\le1\); if a pin pair exists it incurs the uniquely available simultaneous step, refunding both flank allowances, enough to pay its entire pin graph (which is a forest on at most three vertices). When \(g=2,i=2,k_a=2\) the same threshold proof forbids a pin pair unless both failures are paired at one end of the **same** jump. Indeed if one threshold is exterior at the start (or end), all cells force the other threshold exterior at its corresponding start (or end); this requires the failure of both start (or both end) arms. Otherwise both thresholds are interior, impossible in a connected staircase. This is independent of whether the two jumps share the separate-edge endpoints.

## 3. Exact low-ratio overruns and restoration

Combining the budgets gives the following upper bounds \(b\) on \(\mu_{\rm ret}(d)-n'\) **before** using any interior-column slack. They include all nonnegative rows \(g+i+k=6\).
\[
\begin{array}{c|c|c|c|l}
g&i&k&b&\text{extra conditions and debit}\\\hline
5&1&0&-1&\text{no pin or supported extras}\\
4&1&1&0&\text{single-arm matching paid}\\
4&2&0&1&\text{one pin pair allowed}\\
3&1&2&2&\text{pool paid, at most one unpaid cross}\\
3&2&1&1&\text{step refund pays the pin pair}\\
3&3&0&1&\text{step refund pays up to two forest edges}\\
2&4&0&2&\text{connected, no pin pair}\\
2&3&1&2&\text{connected, no pin pair, matching paid}\\
2&2&2&2&\text{unless both path arms at one end are missing}\\
2&2&2&3&\text{paired path arms only; strip refund cancels unmatched tie}\\
2&1&3&2&\text{unless both path arms and one bare-edge arm fail at one jump}\\
2&1&3&3&\text{both path arms and one bare-edge arm at one jump}
\end{array}
\]
Here the \(g=3,i=1,k=2\) cross exception can occur only in a disconnected jump; the pool with one pin is paid by its blockers in every such case. In the paired \(g=2,i=2\) row the pooled forest costs at most one extra after paying its targets, the same-end strip refund pays the sole potentially unmatched path tie, and there is no different-component cross tie with both holes at the same diameter end. In the other \(g=2,i=2\) row two holes split across the jumps cannot cause a pin pair or two pin brackets lost at the same end, and a two-hole cross in a connected jump was ruled out. The combined AB rebate and other path rebates are distinct. In the \(g=2,i=1\) row the pool is always paid; with at most two failed arms at a given jump its connected cross tie is excluded, and any paired missing path tie is absorbed by that jump's strip saving. If there are three arm holes in one jump we may leave its one cross tie unpaid even if a strip allowance could save it. Crucially **every \(b=3\) row has no missing switch**.

If the available exterior-independent interior-column deficits reach \(b\), no special restoration is needed. With all interior columns saturated, each selected seam at an interior pivot has no original \(d\)-pair. Indeed [2609 §4][adj] gives adjacent virtual seam junctions strictly within \(d\) from one another under \(\delta\le p-2w^2\), independently of marks/selection. They bracket all pivot singles. The only other candidates unit at that pivot are its marked active flank switches: no cut arm or ordinary double is there. A flank would steal a true slot of the adjacent support, which is itself interior whenever the flank index exists, and a saturated such column has its only single using both slots. This is an original-geometry argument as in [2616 §4][interior] and [2627][base], not a new rank assumption after deletion. Since \(j_s\ge4\) and there are only two terminal pivots, at least two selected seams are interior. Thus when \(b\le2\), zero interior deficits still suffices.

There is a stronger restoration test from **any** consecutive pair of saturated interior columns whose corresponding three switches are marked. For columns \(P_h,P_{h+1}\), the switches have initial indices \(h-2,h-1,h\). Their angles alternate on the four pivots of this short block by the marked three-edge identity and its strict monotonicity, with two successive half-turns \(\alpha,\beta\). Saturation gives the two [2597 §2][seam] local expressions
\[
 \delta=4D\sin\beta(\sin(\alpha+\beta)-D\sin\beta),\qquad
 \delta=4D\sin\alpha(\sin(\alpha+\beta)-D\sin\alpha).
\]
The difference factors as \((\sin\beta-\sin\alpha)\big(\sin(\alpha+\beta)-D(\sin\alpha+\sin\beta)\big)\); the latter factor is negative. Hence \(\alpha=\beta\). For \(s_0=\sin^2\alpha,\ c_0=\cos\alpha\), the marked identity gives \(D=1/(1-4s_0)\) and \(p=8D^2s_0(1-2s_0)\). Substitution yields the global bound
\[
     \frac12-\frac{\delta}{p}
       =\frac{c_0(c_0-1/D)}{1-2s_0}\ge 3c_0s_0>p/6 .
\]
This implies that **every** original seam, even outside this block, restores zero. At its pivot \(O=0\) write its own mate directions \(D(c,\pm\sqrt{1-c^2})\) and its radius \(r<w<p/\sqrt3\), so \(p=2Dcr-r^2\). A would-be \(d\)-neighbor is unit to \(O\) and within one of both mates (inactive automatically, active by the same-side cut lens for these opposite-row targets). Its first coordinate is at least \(D/(2c)\ge D/2\); the seam distance has deficit at least \(Dr-r^2\ge p/2-r^2/2>p/2-p^2/6>\delta\), contradiction. The block proof needs no other regularity of the path.

There are exactly \(t-5\) possible neighboring interior pairs \(h=3,\ldots,t-3\). Each insufficient interior column can spoil at most two of them; each unmarked switch can spoil at most three. When \(b=3\) there are no missing switches, so with at most two unsaturated columns such a pair exists already for \(t\ge10\). When \(b\le2\) the remaining case has exactly one unit of interior deficit, hence at most one unsaturated column and at most three missing switches. These remove at most \(2+9=11\) pairs, leaving one when \(t\ge17\). With the block all \(j_s\ge4\) seams restore zero, more than enough for \(b\le3\). This completes the low-ratio proof.

## 4. High ratio and the small-path residual

For \(s+m>\sqrt3\), use the local original-set counts of [2627 §3][base]: \(e_m(\mathcal A,\mathcal A)=e_m(\mathcal A,\mathcal I)=0\), \(e_m(\mathcal A,\mathcal B)\le j_s+4\), and \(e_m(\mathcal B,\mathcal B)\le b'-j_s-4\) with \(b'=|\mathcal B|\). Their proof uses the absence of sibling leaves, the strict ratio, and the **four distinct chosen cut endpoints**, not the retained deficit. The local saturation independence proof of [2619 §3][high] has the same inputs here, so \(e_m(\mathcal B,\mathcal I)+e_I\le 3i+e_I-\tau_I\), where \(e_I,\tau_I\) count edges and minimum vertex-cover size in the pin **minimum** graph. Therefore \(\mu(m)\le n\) when \(2i+e_I-\tau_I\le t+2\). For \(i\le3\) the left side is at most seven. For \(i=4\) there cannot be six minimum edges (four mutually equidistant points do not lie in the plane); with at least four edges a cover needs at least two vertices, hence \(e_I-\tau_I\le3\). The left side is at most eleven and \(t\ge9\) suffices.

Here is the precise **remaining scope of this argument**, not an exclusion or a realizability list. Eligibility forces \(t\ge6\).
* In the strict high branch a remaining case must have \(i=4,\ 6\le t\le8,\ e_I-\tau_I>t-6\).
* In the low branch with bound \(b\le2\), a remaining case has \(b=2,\ 6\le t\le16\), exactly one unit of interior deficit (at a pivot \(P_h\)), no consecutive saturated triple-marked window, and exactly \(j_s=4\) selected seams. Both terminal seams must be selected and the two selected interior seams must be at \(P_{h-1},P_{h+1}\), with both their switches to the \(P_h\) slots marked: otherwise at least one selected interior seam is already zero by the adjacent virtual comparison and saturated other slots. The needed range \(4\le h\le t-3\) follows from both being interior.
* In the low branch with bound \(b=3\), a remaining case has \(6\le t\le9\), all switches marked, one or two units of interior deficit and no neighboring saturated interior pair. The only rows with this bound are the paired-path-end \(g=2,i=2,k_a=2\) row or the \(g=2,i=1,k_a=3\) row with both path arms and one bare-edge arm missing in the same jump in the displayed table. The proof makes no numerical infeasibility claim for the residual.

The diameter has \(t<n\) pairs. No conclusion about global Erdős #132, the no-cut sector, or larger retained deficits is asserted.

[base]: https://github.com/blakestone-x/math/blob/7b2fa6a6b74ba298ce7b93690437da56a8ee9771/Erdos-132-convex-lattice/bare-path-edge-two-occupied-negative-two-surplus-2627/theorem.md
[one]: https://github.com/blakestone-x/math/blob/56a2da17afb82989e9ee5ea1c0fc913a432a8159/Erdos-132-convex-lattice/bare-path-edge-one-occupied-all-orders-2579/theorem.md
[seam]: https://github.com/blakestone-x/math/blob/16272f5fbd0f0cc9cb2674e95f70a389c41fad43/Erdos-132-convex-lattice/seam-deletion-zero-surplus-2597/theorem.md
[poolprior]: https://github.com/blakestone-x/math/blob/0cb944c3065cf89875358c0bc211a51baa0b023d/Erdos-132-convex-lattice/many-multiedge-trees-arbitrary-cuts-no-seam-2594/theorem.md
[adj]: https://github.com/blakestone-x/math/blob/2f132939b896b042b51e614617d324c74d8100df/Erdos-132-convex-lattice/bare-path-edge-negative-retained-surplus-full-arms-legs-2609/theorem.md
[interior]: https://github.com/blakestone-x/math/blob/7f9344f41561207fb5cfae68c726cfb62be04296/Erdos-132-convex-lattice/bare-path-edge-negative-retained-surplus-arbitrary-marks-2616/theorem.md
[high]: https://github.com/blakestone-x/math/blob/d07f63b0a7256cf1cd27b1017f08220943ad2d96/Erdos-132-convex-lattice/bare-path-edge-high-ratio-minimum-rarity-2619/theorem.md
[forest]: https://github.com/blakestone-x/math/blob/e8d7a254faabf12c0d020390c2d6a6dd9687d51f/Erdos-132-convex-lattice/cut-open-third-distance-pool-forest-2635/theorem.md

## Reproduction

Run \(\texttt{python3 -IB verify.py}\) and compare stdout to \(\texttt{replay.txt}\). The exact finite diagnostic checks nonnegative incidence rows, arm-role boards, simultaneous-threshold sides, marked-window endpoint counts, and the high four-pin margin. These are consistency checks on the analytic proof, not numerical exclusions of the small-path residual or assumed geometric realizations.
