# A terminal-occupation decoration for the unselected critical twins

Use either unselected twin BRW of 4311 from a root at 0, in integer coordinates. Let \(M_n\) be its maximum at generation n, \(p_{h,n}=P(M_n\ge h)\), and \(V_h=\sum_{n\ge0,\ n\equiv h\bmod2}2^h p_{h,n}\). Batch 4324 proves \(V_h\downarrow D_i>0\) for large h, the boundedness of all \(V_h\) for \(h\ge1\), and the second-difference bound \(0\le\Delta^2V_h\le C(h+1)2^{-h}\). Summing twice from infinity gives
\[
 0\le V_h-D_i\le C'(h+1)2^{-h}.
\]
(One can improve the defect bound after boundedness is known; not needed.)

Define a finite occupation measure on pairs (generation, tree) by restricting to aligned terminal successes:
\[
 d\Lambda_h(n,\omega)=\mathbf1_{\{n\equiv h\ (\mathrm{mod}\ 2),\,M_n(\omega)\ge h\}}\,dP(\omega).
\]
The normalization constant is \(\|\Lambda_h\|=2^{-h}V_h\). Thus the normalized law first picks a generation n with probability \(2^h p_{h,n}/V_h\), then samples the tree conditional on its terminal success at that generation. It is a time-occupation law, not the law of the first hit and not the law at a uniform large deterministic time.

Under this law let \(P_h(d)\) count all particles alive at generation n with integer gap \(d=h-X\), allowing negative gaps. Use the Polish space
\[
 \mathcal X=\{(m_d)_{d\in\mathbb Z}:m_d\in\mathbb Z_{\ge0},
                 \ \sum_d2^{-d}m_d<\infty\},
 \quad d_\mathcal X(m,m')=\min(1,\sum_d2^{-d}|m_d-m'_d|).
\]
Indeed this is the coordinate-closed integer subspace of weighted \(\ell^1\) with an equivalent bounded complete metric, and finitely supported integer sequences are dense. Every finite generation packet belongs to it.

**Theorem.** \(P_h\) converges in law as \(h\to\infty\) to a random terminal packet \(P_i^{\rm term}\in\mathcal X\), with bounded Wasserstein distance \(O((1+h)2^{-h})\). It includes *all* terminal particles of the root tree in the occupation sample, not solely the successful or high ones. Its largest overshoot \(J=-\min\{d:P_i^{\rm term}(d)>0\}\) is a nonnegative even integer with
\[
 P(J\ge2k)=4^{-k},\quad k\ge0.
\]
Moreover \(J\) is independent of the tip-centered packet \(\widehat P_i(d)=P_i^{\rm term}(d-J)\), \(d\ge0\). This independence concerns the terminal occupation limit, not the stationary selected cloud. Its scaled terminal additive mass \(\sum_d2^{-d}P_i^{\rm term}(d)\) is finite and at least one almost surely, but a finite first moment is not asserted (indeed the overshoot law precludes it). This result supplies a canonical rare terminal decoration for the twin; actual selected terminal Palm transfer and rare occupation of stationary states require further work.

## Seam marks and exact normalization

Fix integers \(h>r\ge1\), and split the tree at first ancestral hits of the seam \(h-r\), stopping each ancestral line there once. This stopped tree has expected number \(2^{-(h-r)}\) of seam vertices by first-line many-to-one: the tilted SSRW reaches the seam almost surely and the corresponding additive change is \(2^{-(h-r)}\). The count is finite almost surely by its finite expectation. The fresh subtrees from distinct seam vertices are independent conditional on the stopped genealogy, and the marked set is an antichain.

For each aligned terminal time n, mark a seam vertex if it is born at \(s\le n\) and its descendant subtree has a terminal particle at or above h at generation n (remaining duration \(n-s\)). Let \(Z_n\) be the number of such successful seam marks. Because all jumps are ±1, \(\{Z_n\ge1\}=\{M_n\ge h\}\). A seam vertex necessarily has time parity \(s\equiv h-r\), hence the allowed remaining durations have parity \(r\), even as n is summed over. Integrating over the stopped tree, the total *counting-mark occupation mass*
\[
 \sum_{n\equiv h} E Z_n
 =2^{-(h-r)}\sum_{m\equiv r} p_{r,m}
 =2^{-h}V_r.
\tag{1}
\]
All expressions use monotone summation of nonnegative terms (no disjointness of terminal success events at different times is required). If one takes the law weighted by each such mark, and records just that mark's terminal descendant packet at gaps from h, its normalized distribution is exactly \(P_r\). Indeed, conditional on each stopped seam vertex, one sums over all allowed remaining durations m, weighting the fresh subtree by the corresponding terminal success; this is the definition of the \(r\)-occupation packet.

Compare the mark-counting occupation law with the \(h\)-hit occupation law, extending the latter by choosing a uniformly random successful mark on each sampled tree/generation. Their unnormalized densities on the same marked sample space are respectively 1 and \(1/Z_n\) for \(Z_n\ge1\); the latter is dominated by the former. The mass difference is
\[
 \sum_{n\equiv h}E[(Z_n-1)_+]=2^{-h}(V_r-V_h)
 \le C 2^{-h}(r+1)2^{-r}.
\]
After normalization, they can be coupled to agree except probability at most the ratio of this difference to the smaller mass (or use the explicit common mass of the two densities). Also, the \(h\)-hit law probability that \(Z_n\ge2\) is at most that same ratio, because each multiple sample contributes at least one excess mark. Since \(V_h\ge D_i>0\) for large h (and bounded away from zero at finite positive h by its positive terminal success), both errors are \(O((r+1)2^{-r})\). Thus it suffices to compare the full packet with the mark's terminal subtree on the unique-success event; use bounded metric on all exceptional events.

## Omitted weighted terminal siblings

On the unique-success event, choose any successful terminal descendant of its seam mark. Every contemporaneous terminal particle outside that mark’s descendant subtree splits from the chosen successful path at a parent strictly below the first ancestral seam, at \(x=h-r-z,\ z\ge1\). Such parents are part of the seam-stopped tree. Charge the total missing weight \(\sum 2^{X-h}\) to these parent branch separations, overcounting if necessary by allowing every ordered pair of distinct children in the corresponding offspring family: one child's future subtree has a terminal particle ≥h at the specified terminal generation and the other contributes all its normalized terminal additive weight (without any restriction on its own overshoot or earlier high contacts).

For a parent at generation t, position x, conditional on its family, the independent future tree of one child at x±1 has success probability \(p_{h-(x\pm1),\, n-t-1}\). At any time delay the other child's expected normalized additive mass is exactly \(2^{x\pm1-h}\le2^{x+1-h}\), by the critical additive martingale, including delay zero. There are at most \(8\cdot7\) ordered pairs. Aligned terminal times n give exactly the aligned sum of success probabilities for the first child, because parent position parity is t and child parity t+1; the threshold \(h-(x\pm1)\ge r\ge1\). Thus the summed-over-n success probability is bounded by
\[
 \sum_{k\equiv h-(x\pm1)} p_{h-(x\pm1),k}
 \le C2^{x+1-h},
\]
using boundedness of \(V_\ell\). Expected parent visits to x in the seam-stopped tree, integrated over t, are at most \(2^{-x}2z\) by additive many-to-one and the exact halfline tilted Green function \(2\min(z,h-r)\). Combining bounds gives
\[
 \sum_{n\equiv h} E[\mathbf1_{\{Z_n=1\}}\,
          \text{missing normalized terminal weight}]
 \le C\sum_{z\ge1}2^{-x}z\,2^{2x+2-2h}
 = C' 2^{-h}2^{-r}\sum_{z\ge1}z2^{-z}.
\tag{2}
\]
The key point is that we use terminal-success *event probability* for the chosen child's branch, not expectation of a possibly huge terminal successful particle count; charging a successful path suffices on the unique event. No upper killing wall or no-earlier-hit assumption is imposed on the omitted sibling branches. Parents on the successful path before its first seam are precisely among the seam-stopped parents, so the Green bound is applicable. The event specifying that the mark is unique is dropped only for upper-bounding these nonnegative charges.

Divide (2) by the hit occupation mass \(2^{-h}V_h\). On the unique-success coupled events the weighted norm distance between full packet and marked packet is exactly the missing normalized terminal mass (all counts are nonnegative and a subtree is a subset). On the other events the metric is bounded by one. Therefore the coupling above yields
\[
 \mathcal W_{d_\mathcal X}(\mathcal L(P_h),\mathcal L(P_r))
       \le C(r+1)2^{-r}\qquad(h>r).
\]
Complete bounded Wasserstein on this Polish space gives the claimed limiting law and rate. The set of profiles with some gap \(d\le0\) is closed and open in this metric: changing whether that condition holds requires norm difference at least one. Thus the packet is nonempty with largest overshoot nonnegative in the limit. Each \(P_h\) has only even gaps, preserved by convergence, and finite \(\ell^1\) weight forces the set of occupied negative gaps to be bounded below and the maximum finite.

## Overshoot law and independence after recentering

For any \(k\ge0\) the normalized \(h\)-occupation probability of \(M_n\ge h+2k\) is exactly
\[
 2^{-2k}V_{h+2k}/V_h
\]
because time parity is unchanged. Conditional on this event, the packet with gaps measured from h has exactly the distribution of \(P_{h+2k}\) shifted by \(-2k\) in gap coordinates. The event that a packet has an occupied gap ≤−2k is open and closed in the weighted metric (changing it entails adding/removing weight at least \(2^{2k}\)); shifts are continuous linear maps on weighted \(\ell^1\). We may pass to the limit, giving the geometric overshoot tail \(4^{-k}\) and the conditional threshold-shift identity for \(P_i^{\rm term}\).

Recentering at the actual tip (shifting by the overshoot) is measurable, and locally continuous on nonempty packets with a finite maximum because their extreme occupied gaps are locally constant in this metric. It is invariant under a deterministic shift of the entire packet. Therefore its conditional law given \(J\ge2k\) is the same for every k and equals the unconditional law. Taking differences of consecutive tail events proves independence of the recentered packet from the full even integer overshoot variable. The distribution has \(E2^J=\infty\) (the point mass is \(P(J=2k)=(3/4)4^{-k}\)); accordingly no finite expectation of the unrecentered packet weight is possible, although its finite almost-sure value is guaranteed by the Polish-space limit. No assertion of a mean for the recentered packet is made here.

The construction uses prior unselected terminal upper/lower and summability (4324, with Mallein arXiv:1605.08292 as underlying terminal estimates), and the critical tilted Green identity familiar from the first-hit sibling packet 4336. Unlike the first-hit packet it is time-occupation weighted and has a genuinely nontrivial geometric overshoot. A separate selected-process rare terminal Palm comparison is needed before interpreting this law as the stationary rare-state decoration.


The occupation-mark coupling, omitted sibling weight bound, parity-shift identity, overshoot independence and complete packet metric were independently checked. No selected stationary packet identification or external peer review is claimed.