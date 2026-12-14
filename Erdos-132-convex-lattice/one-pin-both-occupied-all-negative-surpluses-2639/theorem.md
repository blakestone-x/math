# One pin and arbitrary negative retained surplus in the two-occupied bare path (2639)

Let a finite set of \(n\) distinct planar sites have diameter graph, apart from isolates, a bare path \(P_1,\ldots,P_t\) on \(t\ge5\) vertices and a separate edge \(AB\). Normalize the largest two distances to \(D>1\) and \(1\). A cut is a unit pair of diameter isolates. Both jumps between the two components are assumed occupied by cuts, and there is **exactly one pin**, a site with neither a diameter nor a unit partner. Let \(d\) be the third-largest distance, \(m\) the minimum, and \(\mu\) count unordered pairs. A selected seam is a noncut isolate unit to both diameter mates of a path pivot; let \(j_s\) count them. Put
\[
     \lambda=\mu(1)-n,\qquad h=j_s-\lambda,\qquad
     p=D^2-1,\quad \delta=1-d^2,\quad s=\delta/m .
\]

**Theorem.** Assume positive original unit surplus \(\lambda>0\) and retained deficit \(h\ge1\), with no upper bound on \(h\).
* If \(s+m\le\sqrt3\) and either \(h=1\) or \(t\ge5h+2\), then \(\mu(d)\le n\).
* If \(s+m>\sqrt3\), then \(\mu(m)\le n\), without the long-path assumption.

The diameter is a second distinct rare distance in both conclusions. This result uses exactly one pin and both occupied jumps; for \(h\ge2\) it does not bound the remaining shorter low-ratio path orders, and it does not allow additional pins. The \(h=1\) case is included directly by the count below (and is also covered by [2621][oneprior]). An explicit geometric example with \(h=4,t=27\) verifies the long-path range is not empty.

## 1. Original geometry, counts, and fixed baseline

Use the cut geometry of [1960][ledger], the two-occupied path word from [2621 §1][oneprior] and the local slot toolkit of [2627 §2][twoprior], rather than their deficit-specific theorems. The original scale as in [2597 §1][seam] is
\[
  D\le2/\sqrt3,\qquad d^2\ge D^2/2,\qquad 0<m<w=\sqrt{D^2-1/4}-\sqrt3/2<9/50 .
\]
Here the occupied quartet gives \(D\le\sqrt2 d\), the induced triple of diameter edges gives \(D\le2/\sqrt3\), and any selected seam has distance to its pivot below \(w\). A selected seam has precisely its two active unit supports and is not a cut endpoint. Delete all \(j_s=h+\lambda\ge h+1\) such sites. The units lost are exactly \(2j_s\), while the number of sites drops by \(j_s\). Both jumps stay occupied, the pin survives, and the supported noncut isolates left over are singles: ordinary doubles cannot be selected at an occupied jump. Let \(c,e,g\) count cut sites, noncut singles, and components of the two cut staircases, respectively. Let \(k_a,k_b\) be the missing arms and switches, with \(k=k_a+k_b\). The exact unit list gives
\[
\begin{aligned}
 n'&=n-j_s=t+2+c+e+1,\\
 \mu_{\rm ret}(1)&=c-g+(8-k_a)+(t-3-k_b)+e,\qquad
                   g+k=h+2 .
\end{aligned}                                                         \tag{1}
\]
Here \(g\ge2\). There are exactly \(g-2\) simultaneous cut-cell steps over the two jumps, without any assumption about connectedness or the number of vertices per shore. In particular \(k_b\le h\).

In the low-ratio branch the original [2597 §1][seam] scale gives \(\delta\le p-2w^2\) and \(D+d>2\). The original one-per-unit-neighborhood test holds: for active \(U\) and \(m\le UT\le1\), there is at most one unit neighbor of \(U\) at \(d\) from \(T\). Indeed the whole unit-neighbor set at \(U\) has diameter strictly below one, and two such circle intersections would have separation at least one by \(\delta/UT+UT\le\sqrt3\). Every original \(d\)-neighbor of a selected seam is unit to its pivot, by [2597 §1][seam]; hence restoration adds at most \(j_s\) original \(d\)-pairs. If \(d\) disappears under deletion we are done. All ensuing contacts use the **original** \(d\), with the original low scale.

The count before noncut supported-to-supported and pin-to-single pairs is
\[
       (c-2+k_a)+(t+2+e+k_b)+2=n'+h+1-g.                    \tag{2}
\]
Here are the local transfers with arbitrary holes; none use a bound of two on \(k\) or on \(g-2\).

* Internal-opposite-shore contacts cost at most \(c_J-1+k_{a,J}\) in a jump with \(c_J\) cut sites. A cut-contact flanking both intervals charges a turn or one of the two sides of a simultaneous step. With \(z_1>0\) single steps and \(z_2\) simultaneous steps there are at most \(z_1-1\) turns, \(2z_2\) simultaneous flank allowances, and one end extra per end (the two rival end readings require incompatible first or last steps). Then \(c_J=2+z_1+2z_2\). If \(z_1=0\) there is no end extra. Each actual missing-arm \(d\)-cell has one separate allowance; if its distance is below \(d\) its allowance is unused. Crossed active legs require singleton shores, and the local original-scale cutoff of [2597 §2][seam] excludes the both-legged bonus there. If both arms at a path end are absent, the low endpoints block the extra there (and both crossed legs in the singleton case), so this jump saves one relative to \(c_J-1\) before counting its missing-arm cells. This is one end refund per such jump, not two; no use of a second refund at its separate-edge end is needed.
* The noninternal polygon pairs and mixed single-to-polygon pairs cost \(t+2+e+k_b\). In [2621 §2][oneprior]'s two-occupied slot geometry a cut exit must pass an **actual** arm; a missing arm is a low intervening endpoint, not an open flank. At a path end this uses its inward slot; at \(A,B\) an external cut-cut pair uses two of the joint four slots, because the reverse exit must pass the opposing actual arm, too. The \(k_b\) missing switches contribute at most their own active pair each. At path vertices high marks are extremes of the mate block, so arbitrarily many omissions cannot open a farther flank. The possible five-step pair is excluded by the two crossed outer switch marks and \(D+d>2\); an absent outer switch itself blocks that flank. Across any simultaneous cut step the exterior side inequality uses the two actual opposite witnesses, so multiple steps do not affect the angle or capacity checks. Each path column at \(U\) has capacity \(1+e_U\), where \(e_U\) is its number of singles, and the separate-edge columns have joint capacity \(2+e_A+e_B\). Each interior column has no external preset and any deficit there is available separately.
* The pin has at most two active-or-cut contacts by the **local** [2579 §5][slots] proof, using \(D\le\sqrt2d,\delta\le p\), actual cut partners and no cross-component unit marks. This is independent of the number of unmarked arcs or the disposition of its other targets.

## 2. Supported pairs and the pooled pin

For a single-single contact each single needs a bad bracket. A geometric seam bracket is strictly inside the target's \(d\)-disk unless the target is supported by its pivot; a present arm bracket is good; and a missing ordinary bracket is strict versus sites not supported on the opposite ordinary shore at **that** jump. These are the local virtual comparison and arc clipping of [2627 §2][twoprior] and [2594 §4][many]. Two genuine adjacent-pivot seam readings are excluded by the adjacent-pivot test. Thus the only supported-only types are matched path-end pairs, same separate-edge pairs, and different-component pairs across opposite shores at a jump.

**Path matched pairs.** At a terminal leaf/pivot the pivot's ordinary arm must be missing; its other, seam bracket is good against the leaf single, so there is only one pivot extreme. That extreme can tie at most one leaf-single, by the original unit-neighborhood test. If the leaf's arm is intact, the pivot must have a column deficit: it has no inward preset from its missing arm, and saturation with its tied single would force a tie to the same-shore cut neighbor, unit to the leaf. This and the actual leaf single are two tied unit neighbors of the leaf, impossible. If both path-end arms are missing, the one same-end strip refund in §1 pays that possible pair. Each jump has just one path end, so these payments are distinct and leave the interior columns unused.

**Separate-edge pairs.** The two \(A,B\) columns have at most four true slots in total; if \(x\) external cut pairs and \(y\) mixed contacts use them then \(2x+y\le4\), against the budget \(2+e_A+e_B\). At any one support only its two extreme singles can participate in these same-edge ties: for a given opposite target, its \(d\)-disk contains all the singles at that support, and clipping between the extremes is strict inside. And for a fixed opposite target at most one of those singles can tie, by the original unit-neighborhood test. Thus there are at most two \(AB\) ties, and **two require two distinct singles at each support**. Then the combined budget is at least six, the actual true slots at most four, a deficit of at least two, with no dependence on which arms exist. One tie likewise pays immediately if \(e_A+e_B\ge3\).

In the remaining one-tie case \(e_A=e_B=1\), joint saturation would require zero double-slot external pairs and four mixed contacts, so both singles tie both their respective adjacent cut neighbors. If any opposing arm is intact, one such cut neighbor is unit to the opposite active center; the original unit-neighborhood test against the opposite single gives the required contradiction. If **all four AB arms are missing**, refund that unit still from the combined column, not from a possibly already spent strip end. In fact the \(A\)-single \(X\) would tie at \(d\) both to its \(B\)-single partner \(Y\) and to its two cut neighbors \(C_1,C_2\) from different jumps. These three targets are pairwise within \(d\): no \(C_1C_2\) cut is possible across distinct jumps and \(Y\) is noncut. Their three rays lie in a short sector (at most \(\pi/3\)); consider the strictly intermediate target \(M\). It has a unit witness \(U\) within \(d\) of the other two targets \(F,G\). If \(M=C_j\), use its actual cut partner, which has no unit pair to the other jump's cut endpoint or to \(Y\). If \(M=Y\), use \(B\), whose arms to the two neighbors are absent. Taking \(X=0\), write \(M=\alpha F+\beta G\) for \(0<\alpha,\beta<1,\ \alpha+\beta>1\). The three squared distance comparisons give \(U\cdot F\ge |U|^2/2>0\), \(U\cdot F>U\cdot M\), and \(U\cdot G\ge U\cdot M\). Then \((1-\beta)U\cdot M\ge\alpha U\cdot F\), impossible. This is the explicit intermediate-target obstruction of [2579 §5][slots]. It proves the combined \(AB\) deficit even with no intact arms and avoids a collision with either path-end refund.

**Different-component pairs.** At a given jump their support types are the two crossed opposite-shore readings. The other bracket for a path support is a seam whose pivot cannot be the separate-edge support, so it is good. For the separate-edge support its other ordinary bracket is good against the path support of this jump, by the virtual comparison (the terminal active pairs at the two path ends are distinct). Thus each type has unique extremes on both support arcs and needs both corresponding arms missing in that jump. The two types cannot coexist: their four singles on the strictly convex active-unit intersection occur in cyclic support order; the two proposed chords, on opposite sides of the resulting quadrilateral, do not cross, whereas the singles are all noncut and mutually within \(d\), so disjoint diameters at \(d\) must cross. Let \(u\) count these different-component pairs, with no strip-end refund used for them. Because each needs two distinct missing arms at its own jump and there is at most one per jump,
\[
                   0\le u\le2,\qquad 2u\le k_a .
\]
These disjoint missing-arm keys are used here only to bound \(u\); they do not spend a separate \(d\)-allowance in the count.

**The pin.** Every pin-tied single inserts at an occupied gap (seam insertion is excluded by the radial comparison, and there is no vacant jump). The strict blocker theorem [2631 v2][blocker] injects the distinct pin-target singles \(T\) into distinct arm slots of length strictly below \(d\). These are unused allowances already counted in the internal strip part of (2), separate from the same-end strip refund. By [2635][forest] the \(d\)-graph on the one pin and \(T\) is a forest, with at most \(|T|\) edges. Thus the entire pool is paid by those unused arm cells. No arm is charged again merely because it is a target's own missing bracket, and supported-only pairs counted in the pool need not also use their supported allowances. This application depends on one pin, not a bounded \(h\).

Combining the disjoint payments at the two path ends, separate-edge columns, and unused strip cells, the retained count is at most
\[
              \mu_{\rm ret}(d)\le n'+B_0,\qquad
              B_0=h+1-g+u=k-1+u\le h+1 .                         \tag{3}
\]
The estimate counts all \(u\) different-component pairs, so it stays an upper bound even if one is also paid in the pooled graph. Any interior-column deficits remain available before restoring the \(j_s\) seams. If \(B_0\le0\), (3) and the one-pair restoration bound give \(\mu(d)\le n\) directly. In particular, when \(h=1\), (1) gives \(k\le1\); then \(2u\le k_a\le1\) gives \(u=0\), so \(B_0\le0\) for every \(t\ge5\).

## 3. Long-path restoration

It remains to consider \(B_0\ge1\). If the total interior-column deficit is at least \(B_0\), subtract it in (3) and restore at most \(j_s\) pairs. Otherwise there are at most \(B_0-1\) deficient interior columns. Of the \(t-5\) neighboring interior pairs \(P_v,P_{v+1}\) (\(v=3,\ldots,t-3\)), a deficient column spoils at most two, and a missing switch at most three of the pairs requiring the marks with indices \(v-2,v-1,v\). The number spoiled is thus at most
\[
\begin{aligned}
 2(B_0-1)+3k_b
 &=2(k-2+u)+3k_b\\
 &\le 3k_a+5k_b-4 \le 5k-4 \le 5h-4.
\end{aligned}
\]
Here the first inequality is precisely \(2u\le k_a\) and the last is \(g\ge2\) in (1). Since \(t\ge5h+2\) gives \(t-5\ge5h-3\), at least one neighboring pair is saturated with all three switches marked.

Here is the exact restoration gain of this local window, using [2597 §2][seam]. The marked three-edge identity and its monotonicity make the four successive half-turns alternate \(\alpha,\beta,\alpha,\beta\); saturation at the two interior supports gives
\[
     \delta=4D\sin\beta\{\sin(\alpha+\beta)-D\sin\beta\}
           =4D\sin\alpha\{\sin(\alpha+\beta)-D\sin\alpha\}.
\]
The difference has factor \((\sin\beta-\sin\alpha)\) times
\(\sin(\alpha+\beta)-D(\sin\beta+\sin\alpha)<0\), so \(\alpha=\beta\). With \(s_0=\sin^2\alpha,c_0=\cos\alpha\) the marked formula gives \(D=1/(1-4s_0)\), \(p=8D^2s_0(1-2s_0)\), and
\[
       \frac12-\frac{\delta}{p}
         =\frac{c_0(c_0-1/D)}{1-2s_0}\ge 3c_0s_0>p/6.
\]
In particular this is a **global scale** inequality triggered by one local window. For any selected seam, even outside that window, take its own pivot at zero, diameter mates \(D(c,\pm\sqrt{1-c^2})\) and seam \((r,0)\), where \(0<r<w<p/\sqrt3\) and \(p=2Dcr-r^2\). Any original \(d\)-neighbor would have unit radius at the pivot and be within one of both its mates (for an active candidate all three targets are across an actual cut from the pivot). The two disks give first coordinate at least \(D/(2c)\ge D/2\). Its squared deficit to the seam is at least \(Dr-r^2\ge p/2-r^2/2>p/2-p^2/6>\delta\), contradicting a tie. Thus all restored seams add zero original \(d\)-pairs. Now (3) and \(j_s\ge h+1\ge B_0\) finish the low branch.

## 4. Strict high ratio with one pin

Use the original-set part of [2621 §3][oneprior], not its retained-minus-one theorem. The original geometry used there is just both occupied jumps, a selected seam (hence \(m\le w\)), and \(s+m>\sqrt3\); its incidence equation is used only at its last pin-count step. Specifically:
* [2106 §1][min] gives no internal active minimum pairs and active degree at most one (this bare path has no sibling leaves). The high ratio gives \(D-d>m\), so any inactive minimum neighbor of an active sees every diameter mate at unit distance. No pin can do so and every interior active minimum neighbor must be its selected seam. The four degree-one actives give the bound \(j_s+4\) on active-to-supported minimum pairs.
* Any minimum pair of supported inactive sites shares a support, by the two-squared-distance subtraction and \(s>D\). Any two of the supports of a multiply supported site have distance at most \(d\) by the two cut words. The exact two-circle high-ratio estimate in that section makes the site isolated in the supported minimum graph. Singleton groups have at most group size minus one on their short unit arcs. The \(j_s\) seams and a cut's two endpoints in **each** jump yield distinct debits (an endpoint is paid by isolation or by its singleton group; the mate keys are different). If \(b'\) counts supported inactive sites, their internal minimum edges are at most \(b'-j_s-4\).
* The supported minimum neighbors of the pin lie in a strict semicircle by the same high-ratio cone estimate and are spaced at least \(\pi/3\). Thus there are at most three. There is no pin–pin pair.

Consequently \(\mu(m)\le(j_s+4)+(b'-j_s-4)+3=b'+3<n\). This uses the explicit one-pin hypothesis and no retained-deficit premise from 2621. The diameter has \(t<n\) pairs in either branch.

## 5. Exact nonvacuity construction in the long-path range

Take the vertices of a regular \(41\)-gon in **diameter-cycle order** \(j\), so vertex \(j\) has polar bearing \(2\pi(20j)/41\). Let \(\theta=\pi/82\) and outer radius \(R=1/(2\cos3\theta)\). Then precisely index steps \(\pm1\) (modulo 41) are diametral with \(D=2R\cos\theta>1\), and precisely steps \(\pm3\) are unit. Indeed the respective circular index displacements are \(\pm20,\pm19\), the two largest chord ranks. Keep the path \(j=0,\ldots,26\), the separate edge \(33,34\), and the isolated cut pairs \((28,31)\) and \((36,39)\). Their possible diameter neighbors are all omitted, so these last four vertices are inactive. There are 24 path switches, the two cuts, and exactly four unit arms
\[
                 (28,25),\quad (31,34),\quad (36,33),\quad (39,1).
\]
These counts are by modular step \(\pm3\), and all other kept-outer distances below the diameter are at most one. The two cuts occupy different jumps: their path-side arms are at different terminal ends (\(25\) and \(1\)), which cannot belong to the same jump in the bare-path word.

For each of the pivots \(j=2,\ldots,6\) add an inward seam site on its radial ray at the same radius \(r\), characterized by
\[
                  R^2+r^2+2Rr\cos(2\theta)=1.
\]
The left side is increasing in \(r\ge0\); at zero it is below one, and at \(r=R\) it is \(D^2>1\). Moreover \(r<1/2\): evaluating at \(1/2\) and multiplying by \(4\cos^2(3\theta)\), the excess over one has sign
\(1+2\cos(3\theta)\cos(2\theta)-3\cos^2(3\theta)>0\).
Each inward site is unit exactly to its two outer diameter mates (the closest outer bearings to its opposite radial direction), and below one to every other outer vertex. Two inward sites are separated by at most \(2r<1\). Thus these are five selected seams, each adds just two units, and the diameter graph does not change.

The unselected inward junction at pivot \(j=10\) has positive clearance from every existing site: a common lower bound for all distances in the limiting configuration is
\(\gamma_0=\min\{R-r,\,2r\sin(\pi/41)\}>0\), by the radial difference across the two rings and the least angular spacing within each. Put the sole pin slightly inward on that same radial ray, at radius \(r-\epsilon>0\). The two opposite outer mates maximize its distances to the entire outer polygon, and their common squared distance is strictly less than one, by the same increasing-in-radius calculation. Its distances to the inward sites are below \(2r<1\). Thus it has no additional unit or diameter partners, and no equality among sites occurs when \(\epsilon<\gamma_0/2\). Its two opposite-mate distances tend to one from below, so \(d\to1\), with \(\delta\le 2\epsilon(r+R\cos(2\theta))\). Also \(m\ge\gamma_0/2\) by the clearance and \(m\le R-r+\epsilon<R<1\) by the pivot at \(j=10\). Choosing \(\epsilon\) sufficiently small makes \(\delta/m<\sqrt3-1\), proving the strict low ratio. The only diameter edges remain the path and the separate edge. Now
\[
   t=27,\ n=39,\ j_s=5,\quad \mu(1)=24+2+4+10=40,\quad
   \lambda=1,\ h=4,\quad 27\ge 5\cdot4+2.
\]
This is an existence proof using exact chord indices and a strict continuity margin, not a numerical assertion about a near-equality. It does not purport to fix the smallest possible order.

[ledger]: https://github.com/blakestone-x/math/blob/c8303516951ceb2230b7bd448097150b82eee3ff/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[min]: https://github.com/blakestone-x/math/blob/0cb944c3065cf89875358c0bc211a51baa0b023d/Erdos-132-convex-lattice/minimum-distance-rarity-supported-forests-2106/theorem.md
[slots]: https://github.com/blakestone-x/math/blob/56a2da17afb82989e9ee5ea1c0fc913a432a8159/Erdos-132-convex-lattice/bare-path-edge-one-occupied-all-orders-2579/theorem.md
[many]: https://github.com/blakestone-x/math/blob/0cb944c3065cf89875358c0bc211a51baa0b023d/Erdos-132-convex-lattice/many-multiedge-trees-arbitrary-cuts-no-seam-2594/theorem.md
[seam]: https://github.com/blakestone-x/math/blob/16272f5fbd0f0cc9cb2674e95f70a389c41fad43/Erdos-132-convex-lattice/seam-deletion-zero-surplus-2597/theorem.md
[oneprior]: https://github.com/blakestone-x/math/blob/4eeee61fb49dc9fc486cbe7db5e8c7b09a675b18/Erdos-132-convex-lattice/bare-path-edge-two-occupied-negative-one-surplus-2621/theorem.md
[twoprior]: https://github.com/blakestone-x/math/blob/7b2fa6a6b74ba298ce7b93690437da56a8ee9771/Erdos-132-convex-lattice/bare-path-edge-two-occupied-negative-two-surplus-2627/theorem.md
[blocker]: https://github.com/blakestone-x/math/blob/1da650963684bd0c448780e385c2ecd90287e526/Erdos-132-convex-lattice/occupied-jump-pooled-pin-target-blocker-2631/theorem.md
[forest]: https://github.com/blakestone-x/math/blob/e8d7a254faabf12c0d020390c2d6a6dd9687d51f/Erdos-132-convex-lattice/cut-open-third-distance-pool-forest-2635/theorem.md

## Reproduction

Run \(\texttt{python3 -IB verify.py}\) and compare to \(\texttt{replay.txt}\). The checks count exact arm/payment roles, validate the monotone window arithmetic and the fixture's modular diameter/second-distance classes and surplus. The proof supplies geometric realizability of the fixture and the all-orders argument; the diagnostic is not a finite geometric exclusion. No priority or global Erdős #132 claim is made.
