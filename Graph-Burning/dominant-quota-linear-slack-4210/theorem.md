# Exact unequal quotas with a dominant count and only linear subset slack

Take the arithmetic pool \([1,n]\) with \(h\) holes removed, \(m=n-h\) entries, and \(c\ge2\) labeled bins. The same conclusion applies to capacities \(2t+2x-1\), for any nonnegative integer shift \(t\), by adding the fixed shift to each count. Let integer counts \(q_i\) sum to \(m\), and integer index sums \(s_i\) sum to the live index total. Write \(L_A(q),U_A(q)\) for the sums of the smallest and largest \(q\) live entries. Take \(\ell=256c^2\), \(n\ge512c(h+4\ell c+4)\), and suppose one anchor bin has count at least \(3m/5\) while every other bin has count at least \(2\ell\). For each nonempty set \(S\) of nonanchor bins, put \(q_S=\sum_{i\in S}q_i,\ s_S=\sum_{i\in S}s_i\). It suffices that
\[
 L_A(q_S)+2\ell|S|n\le s_S\le U_A(q_S)-2\ell|S|n.
\]
There is then an exact integral partition with all prescribed counts and sums. This is a sufficient regime, not a decision criterion for all arbitrary shifted demands.

## Reserve the window without disturbing either extreme

Use the repair method of [4205](../bounded-ratio-exact-4205/theorem.md), with a centered window of width \(W=\lfloor n/(16c)\rfloor\) and midpoint \(p\). Reserve its live entries for the anchor except for \(2\ell\) guards per nonanchor bin, all at distance at most \(W/8\) from \(p\). There are enough live positions even after the holes, and the anchor count exceeds the entire window. Call the exterior pool \(F\). For \(S\) avoiding the anchor, \(q_S\le2m/5\le2n/5\). Its \(q_S\) smallest and largest entries of \(A\) are outside the window: the \(q_S\)-th smallest is at most \(q_S+h\), the corresponding reflected bound holds at the top, and \(h\le n/(512c)\). Both extrema of any smaller count are likewise unchanged in \(F\).

Let \(u=2\ell|S|\), \(v=q_S-u\), and let \(s'_S\) subtract the chosen guards. Their aggregate sum lies between 0 and \(un\). Thus
\[
 s'_S\ge L_A(q_S)+un-un\ge L_F(v),\qquad
 s'_S\le U_A(q_S)-un\le U_F(v).
\]
The last inequality uses \(U_A(q_S)-U_A(v)\le un\). All inequalities for groups containing the anchor follow by taking complements and subtracting from the exterior total. The sums and counts after reservation therefore meet the fractional extremal characterization: ordering colors by coefficients of any linear functional realizes its maximum by assigning sorted values in consecutive chunks, and all nested group bounds then follow by telescoping. Separation gives a fractional assignment, as in [Hoory–Kotlar](https://arxiv.org/abs/2605.06071) and 4205.

At a basic fractional point at most \(2c-2\) items split. Round those on their support by integral flow, preserving every count, with sum error at most \(2cn\) per color. Split each error into \(\ell\) corrections of magnitude at most \(\lfloor W/4\rfloor\). For each original guard pair of sum \(s\), take a new unused pair from the anchor window of sum \(s\) plus that correction, returning the old pair to the anchor. Since the guard pair was central, every requested pair sum has at least \(W/4-2\) disjoint possible pairs in the window before exclusions. At most \(h+4\ell c\) positions have to be excluded, counting holes, all original guards and previous repairs. The stated size guard makes the new pair exist, and the accumulated swaps repair all nonanchor sums while preserving counts. The anchor follows by total conservation.

## Affine guarded feasibility and separation

With fixed binary counts, each required extreme can be written by finitely many affine branches in the hole locations. If the \(q\)-th surviving index is \(q+j\), use the branch with exactly \(j\) holes at or before that rank, requiring that the rank itself is live. Its lower sum is the constant \((q+j)(q+j+1)/2\) minus the sum of those holes, and its upper analogue follows by reflection; count zero gives sum zero. Known affine hole and lower-demand constraints can therefore be included with the \(s_i\) as extra integer variables. For fixed shift, mass is \((2t-1)q_i+2s_i\); the guarded regime is an exact FPT decision by fixed-dimensional ILP in the bin count, hole count and ambient dimension. It is not an exact rejection rule when the guards themselves fail. If the holes are variables, the total index sum is \(n(n+1)/2\) minus the sum of all holes.

For example \(c=3\) and no holes, take counts \(12\ell,12\ell,n-24\ell\) and first two sums \(3\ell n\) each, with the third determined. For sufficiently large \(n\) the displayed guard holds for each of the three nonanchor groups. The small-group mean is \(n/4\), not near the overall mean; its extreme slack is only \(O(n)\), so a sufficient guard requiring a positive \(n\log n\) slack for every proper group cannot apply eventually. Set \(t=n^2\) or larger if an arbitrarily high shifted example is desired. This separates the guard from the earlier logarithmic robust certificate [4192](../interior-unequal-partitions-4192/theorem.md) and the bounded-shift argument 4205. It does not resolve the general fixed-count allocation left by [4207](../one-gap-per-thread-4207/theorem.md).

**Reproduction and audit.** Independently checked the extremal rank inequalities in both directions, fractional characterization, guard count, and affine projection (including the zero count). The checker replays 66 grouped extreme tests and 107,520 exact guard swaps with holes. No external peer review.
