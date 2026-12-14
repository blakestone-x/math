# One pin and no ordinary doubles at a single occupied bare-path jump (2643)

Let \(S\) be \(n\) distinct planar sites. Apart from isolates its diameter graph is the bare path \(P_1,\ldots,P_t\) on \(t\ge5\) vertices and a separate edge \(AB\). Normalize the greatest two distances to \(D>1\) and \(1\), write \(d\) for the third, \(m\) for the minimum, and \(\mu\) for unordered multiplicity. A cut is a unit pair of diameter isolates. The two jumps are the opposed gap pairs between the path and the edge in the diameter list; exactly **one** jump is occupied by cuts. There is exactly **one pin**, a site with neither a unit nor a diameter partner. There is **no ordinary double** at the vacant jump, i.e. no isolate unit to both active ends of either vacant ordinary side. A selected seam is an isolate unit to the two diameter mates of a path pivot. Let \(j_s\) count these sites and put
\[
 p=D^2-1,\qquad \delta=1-d^2,\qquad \lambda=\mu(1)-n,\qquad h=j_s-\lambda.
\]
Assume \(\lambda>0\) and \(h\ge1\). Write \(\ell\) for the number of missing unit legs at the vacancy and \(g\) for the number of connected components of the cut graph on its endpoints.

**Theorem.**
* If \(\delta/m+m>\sqrt3\), the minimum has at most \(n\) pairs, with no extra condition on \(t,\ell,g,\lambda\).
* If \(\delta/m+m\le\sqrt3\), the third distance has at most \(n\) pairs when \(h=1\), or when \(t\ge5h+1\) and at least one of \(\ell\le1,\ g\ge2,\ \lambda\ge2\) holds.

The diameter is also rare. For \(h=1\) in the second branch use [2616][arb]; the new low-ratio statement is the higher-deficit long-path layer. In particular the low-ratio argument does not close the residual \(g=1,\lambda=1,\ell=2\) at any \(h\), nor the shorter orders at \(h\ge2\). No inference is made with ordinary doubles, multiple pins, other diameter graphs, or no cut. Section 5 gives explicit unbounded examples with no vacant legs, \(g\ge2\), and \(\lambda=1\).

## 1. Original scale and retained counts

Orient the path toward the vacant jump. Write \(W=P_t,\ R=P_{t-1}\), so the vacancy sides are \(WA,RB\), with legs \(WB,RA\). The occupied closed lists, in the notation of [2579 (1)][slots], are
\[
                 (A,G,P_a),\qquad (B,L,P_b),
          \qquad \{a,b\}=\{1,2\},
\]
with first and last cut cells \(G_1L_1,G_eL_e\). The available arms are \(AL_1,BG_1,P_aL_e,P_bG_e\). Its corresponding active word puts \(P_b,\ldots,W,A,G,P_a,\ldots,R,B,L\) in cyclic order, with the path row indices increasing by two. Thus a fixed cut separates \(W,A\) from \(R,B\), regardless of its cell or component. Here active means diameter endpoint. Let \(H_0\) be the active polygon, \(H\) the polygon including the cut endpoints, and \(K\) the intersection of the closed unit disks at all active centers.

For the strict high branch, use the **explicit sufficient test** of [2619][high], not its retained-minus-one theorem. Its hypotheses are the original one-occupied bare path plus edge, a selected seam and strict high ratio. The selected seam exists since \(j_s=h+\lambda\ge2\). In its test \(2i+e_I-\tau_I\le t+j\), \(i=1,j=0\) and the two pin-graph counters vanish. Hence the minimum is rare. All minimum assertions concern the original set.

Henceforth use the original low-ratio scale of [2597 §1][delete], valid before its retained-surplus specialization. In particular
\[
 D\le2/\sqrt3,\quad D\le\sqrt2d,\quad D+d>2,\qquad
 m<w=\sqrt{D^2-1/4}-\sqrt3/2,\qquad \delta\le p-2w^2 .
\]
The strict inequality \(m<w\) comes from any selected seam. Each selected seam has exactly two unit supports and no cut partner. Every original \(d\)-neighbor of a selected seam at \(U\) is unit to \(U\), and there is at most one. More generally the original [2597 §1][delete] comparison says an active \(U\) has at most one unit neighbor at \(d\) from a tested site \(T\) with \(m\le UT\le1\): the whole unit-neighbor set at \(U\) has diameter below one and two such circle intersections would be separated by at least one. These original-set facts use no retained-surplus premise.

Delete the \(j_s\) seam sites. Write \(n'=n-j_s\), retaining all cuts, marks, and the pin. If \(d\) disappears its original multiplicity is already at most \(j_s<n\). All pairs hereafter are compared at the **original** \(d\). Write \(c\) for the cut endpoints, \(e\) for the noncut singles, \(k_a\) for missing occupied arms, and \(k_b\) for missing switches. A single has exactly one unit support, which is active. The no-cut-partner unit sites left over are singles, because the only possible other doubles would be on a vacant ordinary side; an occupied-side double would need both its unit arms to cross a cut separating its two supports. With \(2j_s\) units deleted, the exact [2579 (3)][slots] census gives
\[
 \begin{aligned}
 n'&=t+3+c+e,\\
 \mu_{\rm ret}(1)&=(t-3-k_b)+(2-\ell)+(4-k_a)+(c-g)+e,\\
 h&=g+k_a+k_b+\ell .
 \end{aligned}                                                     \tag{1}
\]

## 2. Baseline before supported pairs

Before supported-to-supported or pin-to-single contacts, the retained count is bounded by
\[
        (c-1+k_a)+(t+2+e+\ell+k_b)+2=n'+h-g.              \tag{2}
\]
We use the exact six-slot table of [2579 (5)][slots], with the missing-mark transfers of [2616 §2][arb]. The following explains their independence from the number of holes.

* **Strip.** Inside the occupied opposed lists a noncut contact between cut vertices charges a turn or one of the two sides of a simultaneous step. For \(z_1\) single steps, \(z_2=g-1\) simultaneous steps, \(c=2+z_1+2z_2\). If \(z_1>0\), there are at most \(z_1-1\) turns, \(2z_2\) flank contacts and one extra at each end. The two possible further contacts at an end require incompatible first or last steps. For \(z_1=0\) no end extra exists. Crossed active legs require singleton shores by the high-flank condition and at most one such contact is possible by the original low-scale comparison of [2597 §2][delete] (or a missing arm blocks that route). Add one allowance for each missing occupied arm. When both arms at the occupied path end are missing, the low first intervening sites block the end extra in both directions (or both crossed legs in the singleton case), improving this bound by one. We will use **only** this one end refund. The allowance for any specific missing arm of length strictly below \(d\) is separately unused.
* **Exterior and mixed.** A cut exit beyond its opposite list requires its actual arm, and retains exactly the table's indicated one-support slot. The exterior comparison at a simultaneous step uses the actual two opposite cut partners, not a consecutive single-step assumption. A missing leg or switch contributes at most its own possible \(d\)-pair. A five-step path pair would need both outer switches marked, then contradict strict diagonal sum and \(D+d>2\); an unmarked outer switch would already block the flank. Farther pairs have an intervening low visible vertex. At each active \(U\), two true neighbor slots are shared by contacts to its \(e_U\) singles and table entries using an actual high partner. A table preset needs an empty single list: the actual unit partner also sees the opposite neighbor at one, so a single on the strict inner unit arc would be farther from the target by angular monotonicity, despite seeing it within \(d\). Thus \(U\) costs at most \(1+e_U\); equality when a single participates requires exactly one single tying both neighbors. In particular \(W\to A,A\to W,R\to B,B\to R\) have no preset, and no interior column \(P_3,\ldots,P_{t-2}\) has a preset.
* **Pin to \(H\).** The local [2579 §5][slots] cap is two. Its active-target exclusion needs \(D\le\sqrt2d,\ \delta\le p\) and the cross-component unit marks forming a subset of the matching \(WB,RA\). Its cut-target exclusion uses actual cut partners. Neither bound needs a full staircase or surplus condition.

## 3. Pay the pooled pin and supported pairs

### The pin and the two vacant blockers

Let \(T\) be the distinct singles at \(d\) from the sole pin \(Y\). Its \(d\)-disk contains all actual sites, so each \(X\in T\) is strictly exposed by that disk. In particular \(X\) is exterior to \(H_0\) and is inserted beyond just one side: two consecutive visible sides would hide their common active vertex, which remains strictly exposed by its diameter mate. A collinear insertion on a side is not strict, and an extension would destroy endpoint exposure. The seam radial test of [2631 §1][blocker] excludes a seam insertion. Occupied-side insertions already inject by that theorem into distinct occupied-arm slots of length \(<d\).

For a vacant insertion, suppose first it is beyond \(WA\). The two active diameters \(WR,AB\) restrict its unit support to \(R\) or \(B\): the unit arm crosses every disjoint diameter by strict diagonal sum in the convex order, and the two requisite opposite arcs intersect only in the other ordinary side, with no other active vertex. The same test holds for virtual points of \(K\) exterior to \(H_0\), since each still sees every active within one. Suppose the support is \(R\); the other reading inverts the roles. By strict convex order \(BX\) crosses \(WA\) properly. Since \(X\) is a single, \(BX\le d\), and \(BA=D\). Set \(B=0\) and express \(X=\alpha W+\beta A\), where \(\alpha,\beta>0,\alpha+\beta>1\). If \(BW\ge d\), the pin bounds to \(W,A\) give
\[
       2Y\cdot W\ge |Y|^2,\qquad
       2Y\cdot A\ge |Y|^2+D^2-d^2.
\]
Consequently \(2Y\cdot X>|Y|^2\) and \(|YX|^2<|X|^2\le d^2\), impossible. Thus the vacant blocker is \(WB<d\); the other support reading beyond \(WA\) yields \(RA<d\). Reversal gives the corresponding blockers beyond \(RB\). These are precisely below-\(d\) **missing leg position** allowances in (2), not new slots.

For clarity there are three distinct cut-crossing facts ensuring the vacant assignment is injective for one pin.

1. The unit arm from \(X\) to its active support crosses any fixed original cut. Its endpoints and the cut endpoints are strictly convex-position sites: \(X\) is exposed by the pin disk, the support by its diameter mate, and the cut endpoints by unit disks at their partners. If their two unit chords did not cross, strict diagonal sum would contradict that each new diagonal is at most one (the cut endpoints are inactive). The support is on the opposite active row from the insertion. In the cyclic row order of §1 the two roles beyond \(WA\) therefore lie on the \(W,A\) side of the cut, and the two roles beyond \(RB\) on the \(R,B\) side.
2. Every \(d\)-chord from \(Y\) to \(T\) crosses that same cut properly by the half-lens argument of [2635][forest]: every cut endpoint is within \(d\) of both chord endpoints; a closed half of their \(d\)-lens has diameter \(d\), so the unit cut endpoints are in opposite strict half-planes. The lens projections stay in the strip between the chord endpoints, so the intersection is proper.
3. In particular the targets of \(Y\) occur on at most one of the two vacant shores. This is essential: opposite shores can give the **same** nominal blocker (e.g. \(WB\) for an \(R\)-single beyond \(WA\) and an \(A\)-single beyond \(RB\)). On one shore the two supporting centers give different legs.

For either support/shore type there is at most one actual target, the support-arc extreme toward the inward ordinary junction. In detail, the \(d\)-disk of the pin clips the unit support circle in a short closed arc (or a singleton) because \(d<1\). From \(X\) there is a direction along the supporting arc of \(K\) to its endpoint in which every later site, including that endpoint, is strictly outside the pin disk. All these points remain outside \(H_0\), since the disk contains \(H_0\), and hence beyond the same side by continuity. At the endpoint the crossing tests above restrict the second support to the other opposite center; being beyond a different side, it is on the inward side of its supported ordinary side and is the unique such junction. At tangency any outside branch must end at that same junction, so there cannot be a second direction giving an independent extreme. All actual singles are within the pin disk, so no actual single lies beyond \(X\) before this junction. This is an extreme of the actual list, not a choice per pin incidence.

Therefore distinct members of \(T\) have distinct blockers, with occupied arm keys disjoint from vacancy leg keys. The \(d\)-graph on \(\{Y\}\cup T\) is a forest by [2635][forest]; all sites are noncut isolates and all mutual distances are at most \(d\). It has at most \(|T|\) edges, each paid by one of the distinct unused allowances in (2). No path-end strip refund or active column deficit is used in this payment. It is safe below to count a supported pair again as an overestimate.

### Matched path ends and the separate edge

Every contact between two singles requires a bad bracket at both supports by short-arc clipping. An ordinary bracket can be bad only against a single on the opposite shore of its jump by the local [2594 (7)][many] comparison as transferred in [2616 §2][arb]. It uses the active two-step bound, retained unit witnesses, exterior comparison and acute angle \(D^2<1+d^2\), not the all-multiedge theorem. An actual occupied arm is a good ordinary bracket; a seam bracket is good unless the partner is supported at its pivot. The two genuine adjacent-pivot case is excluded by [2579 §4, test 1][slots] with \(\delta\le p,\ D<6/5\). Thus the only types are the two matched path-end support pairs, \(AB\), and different-component support pairs across opposite shores of a jump. In particular if exactly one bad bracket is a seam, the other support is its pivot, and the bad ordinary bracket there identifies its matched terminal leaf. The two terminal active pairs are disjoint.

At the occupied path end, its pivot arm must be missing, since its other seam bracket is good against the matched leaf single. Thus only the pivot extreme can tie, at most once by the original common-unit-support cap at that leaf. If the leaf arm is full, saturation would make the pivot single tie the same-row cut neighbor, which is unit to the leaf, because the pivot's own occupied preset is absent. This conflicts with its actual leaf-single target under the same cap, so spend a pivot column deficit. If both arms are missing, the single occupied path-end refund of §2 pays the tie instead. These debits do not spend a pin blocker.

At vacancy the matched pair \(WR\) has only one extreme at \(R\) toward its ordinary bracket (its other seam has a different pivot), and that extreme can tie at most one \(W\)-single. If \(RA=1\), saturation at \(W\) would force the tied single there to tie \(A\) in the open \(W\to A\) slot. Then \(A\) and the \(R\)-single are two \(d\)-targets unit at \(R\), impossible. Reflect for \(WB=1\) with the \(R\to B\) slot. When both legs are missing, allow this one tie unpaid. Write \(\nu\le {\bf1}_{\ell=2}\) for the unpaid count.

For \(AB\) singles only extremes at each support can tie, and each actual single can tie at most one at the opposite support by the same cap. Two \(AB\) ties thus require two distinct singles at each center. The two columns' combined budget \(2+e_A+e_B\) against four true slots covers two such ties, or one if \(e_A+e_B\ge3\). For one tie with \(e_A=e_B=1\), joint saturation would force the \(A\)-single \(X_A\) to tie \(W,G_1\), and the \(B\)-single \(Y_B\) to tie \(R,L_1\). If any one of \(WB,BG_1,RA,AL_1\) is unit, \(X_A\) or \(Y_B\) has two targets unit at the opposite support, impossible.

If all four are missing, consider the three \(d\)-targets \(W,G_1,Y_B\) of \(X_A\). They are pairwise within \(d\): \(W,G_1\) are nonarm sites on the same row and \(Y_B\) has sole support \(B\). Their rays occupy a sector of width at most \(\pi/3\). For the strictly intermediate target \(M\), choose a witness \(U\) at distance at least one from \(M\) and within \(d\) of each of the other two targets \(F,G\). If \(M=W\), take its diameter mate \(R\), which has no occupied arm at \(G_1\) and is not a support of \(Y_B\). If \(M=G_1\), take its actual cut partner \(L_1\), which has no occupied arm to \(W\) and is not unit to \(Y_B\). If \(M=Y_B\), take \(B\), since both \(WB,BG_1\) are unmarked. With \(X_A=0\) we have \(M=\alpha F+\beta G\) with \(0<\alpha,\beta<1,\alpha+\beta>1\). The three squared distance bounds give \(U\cdot F\ge|U|^2/2>0,\ U\cdot F>U\cdot M,\ U\cdot G\ge U\cdot M\); then \((1-\beta)U\cdot M\ge\alpha U\cdot F>(1-\beta)U\cdot M\), contradiction. Thus the \(AB\) tie is paid from its own columns even with all four holes. This debit does not share a path-end column or strip allowance.

### Different-component pairs

At either jump the two proposed opposite-shore types have unique extremes at both supports: the other path bracket is good against the separate-edge support, and the other \(A\) or \(B\) bracket is good against this path support because the two jumps have disjoint terminal path pairs. The two types cannot coexist. Their four supported singles would be distinct in the cyclic support order on the strictly convex \(K\) boundary, and their proposed \(d\)-chords would be disjoint opposite sides rather than crossing diagonals; all six distances are at most \(d\), contradicting strict crossing of disjoint diameter chords. Let \(u_O,u_V\) be the resulting counts at the occupied and vacant jump, separately at most one. An occupied type requires both its arms missing, so \(2u_O\le k_a\). We pay none of these pairs from an additional slot.

The total retained bound, with every interior-column deficit still available, is therefore
\[
       \mu_{\rm ret}(d)\le n'+B_0,\qquad
       B_0=h-g+u_O+u_V+\nu.                                     \tag{3}
\]

## 4. Long-path restoration

If \(B_0\le0\), restore at most \(j_s\) pairs and finish. Otherwise \(B_0\le j_s\) in the stated low-ratio scope: if \(\ell\le1\) or \(g\ge2\), then \(B_0\le h+1\le j_s\); when \(\lambda\ge2\), use \(B_0\le h+2\le j_s\). If the sum of interior-column deficits is at least \(B_0\), subtract it in (3) and again restore at most \(j_s\). Otherwise there are at most \(B_0-1\) deficient interior columns. Among the \(t-5\) adjacent interior pairs \(P_v,P_{v+1}\), \(3\le v\le t-3\), each deficient column spoils at most two and each unmarked switch at most three of the pairs requiring the three switches with indices \(v-2,v-1,v\). By (1) and \(2u_O\le k_a,\ u_V\le1\), at most
\[
 \begin{aligned}
 2(B_0-1)+3k_b
    &\le 3k_a+5k_b+2\ell+2\nu\\
    &\le 5(h-g)-3\ell+2\nu
     \le 5h-5
 \end{aligned}
\]
windows are spoiled; the last inequality uses \(\nu\le{\bf1}_{\ell=2}\) and \(g\ge1\). Since \(t\ge5h+1\), at least one adjacent pair is saturated with all three switches marked.

Use the **local marked window computation** of [2639 v2 §3][window]. To check scope, adjacent half-turns with their marked three-edge chords first give alternation \(\alpha,\beta,\alpha,\beta\) by the monotone marked identity. The two saturated columns have exactly one single each tying its two path neighbors. Their two deficit formulas factor to force \(\alpha=\beta\), since \(\sin(\alpha+\beta)-D(\sin\alpha+\sin\beta)<0\). This gives the same strict global inequality \(\delta<p/2-p^2/6\) as in that computation. No occupied-arm, vacancy, or pin-count premise enters those five path roles or the deficit formulas. For the global restoration step, a \(d\)-candidate for a seam is unit to its pivot. If active, it and both diameter mates of the pivot are on the opposite side of any fixed cut from the pivot, so the candidate is within one of both mates; if inactive those two distance bounds are automatic. Those are exactly the disk hypotheses of the last squared-distance calculation in 2639 §3, in which the seam radius \(r<w<p/\sqrt3\) forces deficit \(>p/2-p^2/6\). Thus every selected seam restores zero original \(d\)-pairs. Now (3) is \(\mu(d)\le n'+B_0\le n\).

## 5. Exact unbounded low-ratio controls

Choose any integer \(g\ge2\), set \(h=g+4,\ t=5h+3,\ f=5g+1,\ N=t+f+5\) (odd). Use the regular \(N\)-gon in diameter-cycle index order, polar bearing \(2\pi ((N-1)/2)i/N\) at index \(i\); scale step \(\pm3\) to unit. Keeping indices \(0,\ldots,t-1\) and \(t+f,t+f+1\) gives the path and separate edge. Include \(g\) cut pairs
\[
                  (t+1+5q,\ t+4+5q),\qquad 0\le q<g .
\]
Precisely cyclic steps \(\pm1\) are diameter and precisely cyclic steps \(\pm3\) are unit: their physical displacements have principal residues \(\pm(N-1)/2\) and \(\pm(N-3)/2\). The cut sites are all diameter isolates by their gaps. The only outer unit pairs are the \(t-3\) path switches, the \(g\) stated disjoint cuts, and the two arms \((t+1,t-2),(t+5g-1,t+5g+2)\), by the actual step-3 inventory. The wrap interval between the separate edge and path has three omitted indices, hence no vacant leg is unit.

To locate the cut shores, between the terminal path pair \(t-2,t-1\) and the separate-edge pair \(t+f,t+f+1\), match indices of the same parity. Along either matched interval advancing two in diameter index moves backward by one physical polygon vertex. There is no intermediate active index in either progression; these are therefore consecutive sides in the active polygon. Each cut has opposite-parity ends strictly between these terminal pairs, so it inserts one per shore of this jump. The other two ordinary arcs are the same-parity intervals across the wrap, using lifted path indices \(N,N+1\); they are empty of cut sites. Thus exactly one jump is occupied and the cut graph has \(g\) components.

Let \(\theta=\pi/(2N)\). The outer radius is \(R_0=1/(2\cos3\theta)\). Add \(h+1\) seam sites at inward radius \(r\) along pivots \(i=2,\ldots,h+2\), where \(R_0^2+r^2+2R_0r\cos2\theta=1\). As in the exact radial comparison of [2639 v2 §5][window], \(0<r<1/2<R_0<1\): at \(r=1/2\) the excess has sign \(1+2\cos3\theta\cos2\theta-3\cos^23\theta>0\), while at \(r=0\) its value is \(R_0^2<1\) and the defining function strictly increases. Each seam's only unit neighbors are the two closest antipodal outer vertices, namely its two path diameter mates; all other outer distances are below one, and all inward pairs are below \(2r<1\). All these pivots are strictly interior and away from the transition arms.

At the unused different pivot \(h+4\), put the sole pin slightly inward from radius \(r\), at \(r-\epsilon>0\). Its largest outer distance is strictly below one and tends to one; its inward distances stay below one as well. At \(\epsilon=0\) the prospective site's clearance and every existing clearance are bounded below by \(\gamma=\min(R_0-r,2r\sin(\pi/N))>0\). Choose \(\epsilon<\gamma/2\); then \(m\ge\gamma/2\) and \(m\le R_0-r+\epsilon<R_0<1\). Since \(d\to1\) as \(\epsilon\to0^+\), a sufficiently small positive \(\epsilon\) gives the strict low ratio. The fixture has no ordinary double, and the pin has no unit partner. Its retained count is \(t+2g+3\) with \(t+g-1\) unit pairs, so retained surplus equals \(-g-4=-h\). Restoring the \(h+1\) seams gives \(\lambda=1\), while \(t=5h+3\ge5h+1\). This establishes geometric nonvacuity for unbounded \(h\), including the \(\ell=2\) and \(g\ge2\) part.

## Reproduction

Run **python3 -IB verify.py** and compare to **replay.txt**. The checks are for finite role, arithmetic and modular inventories. The proof, not the code, supplies the continuous geometry and unbounded statement. No priority claim or full Erdős #132 resolution is asserted.

[slots]: https://github.com/blakestone-x/math/blob/56a2da17afb82989e9ee5ea1c0fc913a432a8159/Erdos-132-convex-lattice/bare-path-edge-one-occupied-all-orders-2579/theorem.md
[delete]: https://github.com/blakestone-x/math/blob/16272f5fbd0f0cc9cb2674e95f70a389c41fad43/Erdos-132-convex-lattice/seam-deletion-zero-surplus-2597/theorem.md
[arb]: https://github.com/blakestone-x/math/blob/7f9344f41561207fb5cfae68c726cfb62be04296/Erdos-132-convex-lattice/bare-path-edge-negative-retained-surplus-arbitrary-marks-2616/theorem.md
[high]: https://github.com/blakestone-x/math/blob/d07f63b0a7256cf1cd27b1017f08220943ad2d96/Erdos-132-convex-lattice/bare-path-edge-high-ratio-minimum-rarity-2619/theorem.md
[many]: https://github.com/blakestone-x/math/blob/0cb944c3065cf89875358c0bc211a51baa0b023d/Erdos-132-convex-lattice/many-multiedge-trees-arbitrary-cuts-no-seam-2594/theorem.md
[blocker]: https://github.com/blakestone-x/math/blob/1da650963684bd0c448780e385c2ecd90287e526/Erdos-132-convex-lattice/occupied-jump-pooled-pin-target-blocker-2631/theorem.md
[forest]: https://github.com/blakestone-x/math/blob/e8d7a254faabf12c0d020390c2d6a6dd9687d51f/Erdos-132-convex-lattice/cut-open-third-distance-pool-forest-2635/theorem.md
[window]: https://github.com/blakestone-x/math/blob/a2ceea9a526bd81386422e8aa74fa101db7b3366/Erdos-132-convex-lattice/one-pin-both-occupied-all-negative-surpluses-2639/theorem.md
