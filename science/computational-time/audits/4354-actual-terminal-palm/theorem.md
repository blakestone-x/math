# Actual rare terminal Palm packet, ordinary background, and relative mass

Use the critical twins of 4311. This theorem transfers the unselected terminal-occupation packet to a genuine fixed-N selected cloud, rather than assuming stationarity-conditioned terminal excursions have the unrestricted law. Work in the initial rightmost-zero frame. Let \(L=\log_2 N\), even \(T/L^2\to b>0\), even \(K=2\log_2L+O(1)\), \(W=\sum_v2^{-j_v}\), \(Q_N=W/L^2\), \(S=W2^{-K}/L^2\). Work conditional on deterministic typical initial sequences with reciprocal-compact Q, stationary sine-weighted depth convergence, and the stationary in-probability terminal raw mass ratio of 4320 interpreted in quenched probability (i.e. along a subsequence of initial clouds for which its conditional failure probability tends to zero). The same conclusions hold in stationary probability over compact typical starts. Let \(\mathcal A=\{F_T\ge K\}\) be the actual selected rare terminal event. Choose any root J with actual terminal descendants ≥K on \(\mathcal A\). Write \(P_N\) for the full packet of actual *all* terminal particles with that initial root label, counted by integer gaps \(d=K-X\), and \(B_N=\sum_{\rm selected,\ root\ne J}2^X\) for actual other-label terminal mass. Let \(P_i^{\rm term}\) denote the [unselected terminal-occupation packet](../4351-width-rounding-and-terminal-packets/terminal-packet.md) previously proved, \(J_i=-\min\{d:P_i^{\rm term}(d)>0\}\) its even geometric overshoot, and \(\widehat P_i\) its tip-centered packet, independent of \(J_i\).

**Theorem.** Conditional on \(\mathcal A\), the pair consisting of the actual winning-root packet and actual other-label raw mass satisfies
\[
 (P_N,B_N/W)\ \Rightarrow\ (P_i^{\rm term},e^{-\kappa b}),
 \qquad
 P(\mathcal A\mid{\rm cloud})=(\kappa D_i e^{-\kappa b}+o(1))S.
\tag{1}
\]
The second identity was established by the preceding rare-terminal threshold theorem. Packet convergence is in the weighted integer \(\ell^1\) space with weight \(2^{-d}\), and bounded Wasserstein tests suffice. Also, under this rare conditioning, the maximal other-root terminal individual weight divided by \(2^K\) tends to zero in probability.

Along subsequences \(Q_N\to q>0\) and \(2^K/L^2\to\omega>0\), the actual selected relative terminal mass has the limit
\[
 W_{\rm rel}(T)\ \Rightarrow\
 \widehat A_i+2^{-J_i}e^{-\kappa b}q/\omega,\qquad
 \widehat A_i=\sum_{d\ge0}2^{-d}\widehat P_i(d).
\tag{2}
\]
This identifies a compact-start terminal rare-state kernel, not a full stationary rare-state measure: the exceptional initial clouds may still carry nonnegligible mass at the \(L^{-2}\) probability scale.

## 1. First-seam counting marks at the exact terminal generation

Fix bulk cutoff \(0<\delta<1/2\), and restrict first to initial roots with \(\delta\le j_v/L\le1-\delta\). For a fixed integer \(r\ge1\), stop their trees on first ancestral hits of seam \(u=K-r\) or narrow lower wall \(-a_-=-\lfloor L-B\log_2L\rfloor\), where fixed \(B>7\). For a seam vertex born at time s≤T, mark it if its *unrestricted* fresh subtree has a terminal descendant ≥K at time T (delay \(n=T-s\)). All initial bulk roots are below seam for large N; every narrow-lower-only terminal success from them supplies a mark, since its path must pass through seam. Fresh seam subtrees are independent conditional on the stopped tree, and success delay has parity \(r\) because initial top, T,K are even. Let \(Z\) be the number of marked seam vertices. For any bounded Lipschitz packet test \(f\), the expected mark count weighted by its own fresh subtree's entire terminal packet \(P_{\rm sub}\), normalized by \(S\), tends to
\[
 2 I_\delta V_r\, E f(P_r),\qquad
 I_\delta=\int_\delta^{1-\delta}\mathcal J_b(x)\,\nu_*(dx).
\tag{3}
\]
Here \(P_r\) is the unselected aligned terminal-occupation packet at height r and \(V_r=\sum_{n\equiv r}2^r p_{r,n}\). Indeed the expected initial-root-specific seam count at time \(T-n\) is \(2^{-j-u}\) times its tilted strip upper-exit point probability. For fixed n the latter is \(2\mathcal J_b(j/L)/L^2+o(L^{-2})\) on compatible parity uniformly on the fixed bulk, as in 4324. At all times it is \(O_\delta(L^{-2})\) by the halfline ballot bound (distance of bulk seed to seam order L). Thus tails \(n>m\) in the weighted count have relative expected absolute weight at most \(C_\delta\|f\|_\infty\sum_{n>m}2^r p_{r,n}\); this tends to zero as \(m\to\infty\) for fixed r. Taking N→∞, then truncation removal, and sine profile weak convergence proves (3). The time-occupation weighting, rather than conditioning the subtree on a single delay, is essential.

Let \(\mathcal C_\delta\) denote a terminal success from the bulk roots in the forest killed on first contact with the narrow lower wall only. By the relative-error 4324 extension at high K (its proof gives the same per-root bulk result before summation), \(P(\mathcal C_\delta)/S\to 2D_i I_\delta\). Since \(\mathcal C_\delta\subset\{Z>0\}\), 
\[
 E(Z-1)_+=EZ-P(Z>0)
 \le (2I_\delta(V_r-D_i)+o(1))S .
\tag{4}
\]
This controls any mark-size-biased measure discrepancy, including multiple marks arising within one root, without an unnecessary factorial count.

For a fixed m restrict to marked delays ≤m. Such marked seam subtrees never encounter the lower wall for large N (bounded jumps, initial seam \(K-r\) of logarithmic height), and their entire terminal packets genuinely occur in the actual selected cloud on the common safe event
\[
 \sup_{s\le T} M_{\rm all}(s)<N2^{-a_-},
\]
with \(M_{\rm all}(s)\) unrestricted total additive mass of all roots. Its failure probability is \(O(L^{2-B})=o(S)\) on compact Q by Ville. Indeed every unrestricted particle at or above the lower wall then has rank among fewer than N at every generation; by induction any path staying above the wall is genuinely retained, not just rank matched. The marking subtree may have earlier high contacts, which do not affect this retention. Long marks have the relative-small bound stated after (3).

The actual rare event missed by the short-mark union is bounded by the discrepancy from the bulk narrow event, long marks, and the narrow label-safety failure. More explicitly, \(P(\mathcal C_\delta\setminus\{\text{short mark}\})\) is at most the expected long-mark count, and the short-mark event implies \(\mathcal A\) on safety. Also \(P(\mathcal C_\delta\setminus\mathcal A)=o(S)\) by safety, so \(P(\mathcal A\setminus\mathcal C_\delta)\) is at most \(P(\mathcal A)-P(\mathcal C_\delta)+o(S)\). By (1) rare intensity and its bulk counterpart this relative rate tends to \(2D_i(I_{(0,1)}-I_\delta)\). Further, the probability that two distinct initial roots have unrestricted terminal successes at K is \(O(S^2)\): the direct terminal bound of 4324 gives a summed root probability \(O(S)\) (weighted moment of depths bounded on typical starts), and roots are independent. Any actual terminal success is among unrestricted successes. Therefore on all good unique-short-mark events outside an \(O(S^2)\) cross-root exceptional event, the actual winner J is the mark's initial root.

## 2. Outside marked-subtree siblings

On the event of a unique short successful mark, every actual terminal particle of J outside that mark's descendant subtree splits from a chosen successful terminal path at a parent strictly below the first ancestral seam, \(x=u-z\), \(z\ge1\), on the narrow seam-stopped genealogy. Charge its normalized additive mass \(2^{X-K}\) to the corresponding ordered pair of distinct children. One child succeeds terminally at ≥K, which has probability \(p_{K-(x\pm1),\,T-s-1}\) for a parent at time s. The other contributes all its unrestricted terminal mass scaled by \(2^K\), of expected value at most \(2^{x+1-K}\). Conditional on the family the future child trees are independent; at most \(8\cdot7\) ordered child pairs. The aligned sum over remaining times of the first child's terminal success probability is at most \(C2^{x+1-K}\), by bounded \(V_\ell\), since \(K-(x\pm1)\ge r\). The expected number of parents at x,s from root \(-j\) is \(2^{-j-x}p_s^{\rm strip}(-j,x)\). Thus the sum of omitted weights over all such successful events is bounded by
\[
 \sum_{\rm bulk\ roots} C2^{-j-K}
       \sum_{z\ge1}2^{-(r+z)}
               \sup_s p_s^{\rm strip}(-j,u-z)
   =O_\delta(S 2^{-r}).
\tag{5}
\]
For \(z\le\delta L/4\) the supremum is \(\le C_\delta z/L^2\) by the one-wall reflected binomial kernel estimate (initial distances from seam order L); for larger z bound by one and use the exponential \(2^{-z}\). This proof overcounts outside siblings with their entire unrestricted future weight, so earlier high excursions outside the successful mark's ancestry do not cause a gap. On the unique-mark event each true missing sibling is included in at least one ordered MRCA charge. The success child is charged by its terminal **event probability**, not successful terminal count; uniqueness of the compared mark is why that suffices.

Use bounded Lipschitz \(f\) in the weighted space. On unique short marks the actual full root packet differs from the mark subtree packet by exactly the extra nonnegative outside-sibling profile. Its expected bounded metric difference is bounded by (5). On multiple marks use the bounded test and (4); the difference between counting-mark and unique-event weighted tests is also controlled by the excess count (and probability of multiple, each giving ≥1 excess). On long marks, safety failures, or missed bulk marks use the stated small probability/expected count. Consequently, after first \(N\to\infty\), then \(m\to\infty\), then \(r\to\infty\) at fixed δ, then \(\delta\downarrow0\),
\[
 \frac{E[f(P_N)1_\mathcal A\mid{\rm cloud}]}S
 \longrightarrow 2D_i I_{(0,1)}\,E f(P_i^{\rm term})
 =\kappa D_i e^{-\kappa b} E f(P_i^{\rm term}).
\tag{6}
\]
Here we used \(V_r\to D_i\), the proved terminal occupation packet Cauchy convergence, and the sine-integrated exit flux. This proves actual full winning-root packet convergence in the stated conditional law. A macroscopic starting-depth restriction can be inserted by restricting bulk roots to its continuity set in the same calculation.

## 3. Actual ordinary background at deterministic terminal time

We prove
\[
 P\big(\mathcal A,\ |B_N/W-e^{-\kappa b}|>\epsilon\ \big|\ {\rm cloud}\big)=o(S).
\tag{7}
\]
Use narrow and wide lower walls \(a_\pm=\lfloor L\pm B\log_2 L\rfloor\), with upper wall \(H=K+\lceil\log_2 L\rceil\) (any integer, parity unimportant for the kill). Work on the same full forest. At the fixed terminal T the expected raw mass of the wide killed forest minus narrow killed forest, for *any specified subset of the roots*, is \(o(W)\), uniformly in the subset. The raw lower-wall comparison of 4340 applies directly: charge the difference to ancestral first contacts with the narrow lower wall, including initial roots between walls. Total expected additive mass at those first contacts is at most W by the tilted stopping-line identity. Contacts at or before \(T-\eta L^2\) have subsequent lower-wide survival factor \(O((a_+-a_-)/(\sqrt\eta L))=o(1)\) for fixed η, by one-wall survival; the upper wall can be dropped. Late contacts have expected injected raw mass per generation ≤\(C_b W/L^2\) uniformly, by the pointwise ballot bound for first contact with the narrow wall at times at least \(bL^2/2\). Summing gives \(C_b\eta W\), then let η↓0. This is deterministic-time control and not a raw supremum convergence claim.

For actual selected paths that hit the deep (wide) lower wall by T, charge their terminal raw mass to their first such selected contact (including initial deep seeds). At most N per generation and each has additive mass ≤\(2^{-a_+}\); its unrestricted future expectation equals its own weight, so the expected total of this terminal remainder normalized by W is at most \((T+1)N2^{-a_+}/W=O(L^{-B})=o(S)\). Together with the narrow good-retention failure \(O(L^{2-B})=o(S)\), these are global absolute probability errors via Markov, requiring no independence. If only the roots other than a fixed j are considered, their upper-hit failure has probability at most \(W2^{-H}=O(L^{-1})=o(1)\), depending only on those roots. On the complement of all these errors, actual terminal mass of labels other than j is between their common narrow and wide killed forests, with the lower-deep remainder as above.

Consider the root-deleted cap-N selected process initialized by all roots except j (at N−1 particles and subsequently cap N). It depends only on those other unrestricted trees. Its terminal raw mass has the same narrow/wide bracket: on full-sup safety for those other roots it retains the narrow labels, its own upper hit is controlled by the same upper event, and its own deep lower charge has the same uniform normalized expected bound. In the unconditional comparison to the original process, the probability of full upper contact at H is also o(1). The unselected raw mass of omitted root j at T has expectation \(2^{-j}\le1\), giving o(W) in probability uniformly in j. Comparing the wide/narrow bracket gaps of all roots and of the other-root subset therefore shows that the deleted-process terminal raw ratio differs from the nominal original actual raw ratio by \(o_P(1)\), with a conditional error bound uniform in j on compact Q. In particular the root-deleted conditional failure probability for a given positive tolerance is at most \(e_N+o(1)\), with \(e_N\to0\) in stationary probability from the original 4320 raw ratio theorem at T (use a slightly smaller tolerance for the original ratio).

To transfer these estimates to rare conditioning, let \(E_j\) be the unrestricted terminal success event at K from root j. It depends only on j's tree, and any actual winner j implies \(E_j\). The sum of its probabilities is \(O(S)\) as in the rare threshold theorem. The other-root upper-hit event, their wide-minus-narrow gap test, deleted process deep/safety remainder, and deleted-process raw-ratio failure test all depend only on the other trees, independent of \(E_j\). Their uniform probabilities are \(o(1)+e_N\) for fixed tolerance. Multiply by \(P(E_j)\) and sum; the result is \(o(S)\). Add the global absolute error probabilities of the actual process already bounded by \(o(S)\). This proves (7) from the common bracket. The reasoning avoids indexing the deleted process by a winner chosen after observing other roots before using independence: it instead bounds every j separately by its unrestricted success event, then sums.

## 4. Maximal background weight and actual relative mass

For any fixed integer A>0, conditional on the rare actual terminal event and choice of winner, the probability that another root has some actual terminal descendant ≥\(K-A\) is at most
\[
 \frac{\sum_{j\ne k}P(E_j(K))P(E_k(K-A))}
      {P(\mathcal A)}
 =O(S\,2^A)=o(1),
\]
with direct terminal Mallein probability bounds at the two thresholds (round to compatible parity if necessary). Thus in probability under rare conditioning, maximal terminal individual other-root weight divided by \(2^K\) tends to zero, since A can be arbitrarily large. In particular another root reaching K is negligible and the actual maximum is that of the winning packet with probability tending to one.

The map from a nonempty packet in the weighted space to its largest overshoot and total normalized mass is continuous: the largest overshoot is locally constant (adding/removing an occupied gap at or above the tip requires positive norm), and the sum is continuous in the weighted norm. Via (6),(7) and Slutsky, actual terminal mass normalized by \(2^K\) is asymptotic to \(e^{-\kappa b}q/\omega+\sum_d2^{-d}P_i^{\rm term}(d)\), and its maximum height minus K tends to \(J_i\). This proves (2). Independence of \(J_i\) and the tip-centered packet is the exact property of the unselected terminal occupation law proved earlier; it is inherited here by the limit, not asserted at finite N.

The observation also gives the rare conditional preselection Jensen-gap functional if desired. Let \(B_*=2^{-J_i}e^{-\kappa b}q/\omega\), \(A_*=\widehat A_i\), and let \(Y_{d,\ell}\) be independent copies of the one-family additive multiplier (shared two-point law of the twins). Then the one-step conditional reproduction Jensen gap at the actual terminal cloud tends jointly with the marks to
\[
 \mathcal D(\widehat P_i,B_*)
 =-E_Y\log\left(\frac{B_*+\sum_{d,\ell\le\widehat P_i(d)}2^{-d}Y_{d,\ell}}
                            {A_*+B_*}\right).
\]
Indeed the background maximal normalized individual weight vanishes and its weighted sum of independent bounded mean-one multipliers converges in mean square to its background weight; the weight vector of the winning packet converges in weighted norm, and bounded multipliers and the uniform logarithm bounds \([1/2,4]\) allow conditional expectation convergence. This is a reproduction-only Jensen functional; the selection trimming in such rare states is a separate quantity.

No unconditional stationary rare measure, nor full expectation of the Jensen functional without compact-start restrictions, follows from (1)–(2). In particular starting-cloud exceptions cannot merely be discarded under an \(L^2\)-scaled stationary measure. Those contributions and a fine speed correction remain open.


An independent cold audit reconstructed the rare-scale mark intensity and excess, whole-family missing-weight charge, deterministic-time root-deleted background argument, vanishing individual other-label weight and Jensen functional. The theorem is conditional on the explicitly stated compact typical starts. No external peer review or fine-speed claim.