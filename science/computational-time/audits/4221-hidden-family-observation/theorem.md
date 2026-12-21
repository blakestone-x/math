# Observation budgets for hidden branching families

Use the two offspring models of [release 8](../v8/indistinguishable.md). These results concern exact finite laws and statistical distinguishability. Nothing here relies on either proposed asymptotic speed law.

Fix \(M\ge2\), put \(B=2M\) and \(q=1/(B-1)\). The bounded model has mass \(1-q\) at family size 1 and \(q\) at \(B\). The alternative has the same mass at 1, mass \(a\) at \(M\), mass \(q-a-P\) at \(B\), and tail total \(P\) on sizes \(j>B+1\). The tail is chosen as in the cited construction, preserving the mean family size (hence the mean offspring measure with the common independent displacement). Let \(d=a+P\).

## Exact coupling for adaptive interacting experiments below the cap

Each family puts all its children at one common jump. Impose canonical order by position, then parent order, then rank within the family. Any canonical leading prefix of length at most \(M\) in any collection of freshly drawn families is determined by \(\min(J,M)\) for each family, its jump and the parent ordering: removing within-family children of rank \(>M\) cannot affect any such leading prefix. The two laws of \(\min(J,M)\) agree.

Thus an adaptive algorithm can allocate observations to several interacting populations, move or restart retained parents, and vary future capacities, provided all queries to fresh children factor through the canonical clipped prefixes and decisions depend only on past retained histories and common external randomness. Couple jumps and clipped counts on corresponding fresh draws, then induct on the operations, preserving positions, parent identities and canonical retained ranks. Multiple such queries of the same batch are allowed if each is a function of the same clipped data. This does not cover discarding the first \(M\) siblings and then querying the next \(M\), resampling a query from unretained offspring, or reordering before truncation based on hidden labels. It strengthens the exact finite observation model rather than any proposed speed comparison.

## Finite raw draws and stopping rules

For one full family-size draw, the total variation distance is exactly \(d\). On the old support \(\{1,B\}\) each alternative mass is no larger than the bounded mass, and the alternative puts mass \(d\) off that support. For \(T\) independent full draws the overlap is exactly \((1-d)^T\), since on the product of the old supports the new product probabilities are pointwise no larger. Thus
\[
 \operatorname{TV}(\text{full draw transcripts})=1-(1-d)^T.
\]
Any adaptive observation using at most \(T\) fresh family draws cannot have larger total variation, by coupling each fresh draw independently with agreement probability \(1-d\) and using the same external random choices. The upper bound is attained by observing all \(T\) full family sizes. Under equal prior weights its best testing success probability is \(1-\tfrac12(1-d)^T\).

The first directly informative clipped count is \(M+1\). For one parent observing \(\min(J,M+1)\), the extra mass at \(M\) is exactly \(a\), and all larger families collapse to \(M+1\); hence the same formulas hold with \(a\) for these one-parent probes. This is not an upper bound for probes allowed to see unclipped counts.

There is also no uniformly reliable test over the indicated tail class merely by allowing adaptive time. Suppose a procedure stops after a finite number \(S\) of raw family draws almost surely under the bounded law. Couple null and alternative through their first disagreement. For every \(T\), the total variation of their decisions, counting nontermination as its own outcome, is at most
\[
 \Pr_{\rm bounded}(S>T)+1-(1-d)^T.
\]
If the compared draws agree and the bounded procedure stops by \(T\), the coupled alternative makes the same decision. If \(\mathbb E_{\rm bounded}S<\infty\), predictable summation in this coupling also bounds the chance of any disagreement before bounded stopping by \(d\,\mathbb E_{\rm bounded}S\). The event \(S\ge j\) is determined before the \(j\)-th draw so the common maximal coupling's mismatch event at that draw has unconditional pre-draw probability \(d\).

For the release 8 family with fixed marked-tail parameters \((c,\alpha)\) and onset index \(m\), tail first moment \(D=2c m^{-\alpha}\), and \(P\le D/j_m\), we have \(a=(D-BP)/(B-M)\sim D/M\) and \(d\sim D/M\); both tend to zero as the onset recedes. To make the decision distance as small as desired, first choose \(T\) from the bounded-law stopping tail, then recede the alternative's onset while preserving its prescribed asymptotic. Thus an almost-surely finite procedure at the null cannot uniformly have low false-positive probability there and high power over all these alternatives. This is different from exact forever indistinguishability under a fixed clipped ceiling for a fixed pair.

**Scope.** Ordered branching-selection couplings are standard; see [Mallein](https://arxiv.org/abs/1503.03762). The extension here is the precise adaptive filtration limitation and the finite/stopping-budget distinction for the same-mean hidden-family models. The original conditional speed separation is not verified by this observation argument. Internal exact-law review; the checker replays 2,880 exact product probabilities. No claim of outside priority.
