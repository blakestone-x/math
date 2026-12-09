# A sparse exact histogram for every deletion level of greedy insertion

Use the [batch 728 setting](Fathom-proof-batch-2026-12-09-728utc.md):
a parent circle on \(1,\ldots,m\) with circular Manhattan breadth
at least \(k+2\), \(m\ge2k+1\), and \(N=m+1\). For each insertion gap
\(g\) and cut \(c\), write \(L_k(g,c)\) for the deficit in distinct
standardized \(k\)-deletion patterns, relative to \(\binom Nk\).

**Theorem.** At any insertion gap, at most three old values can
contribute to the deficit for any choice of cut, and three can occur
simultaneously. The entire histogram of \(L_k\) over the \(mN\)
indexed children is given by a sparse expression with at most
\(7k(k+1)\) nonempty-subset contributions, independent of \(m\)
once the top \(k\) positions are known.

## Three-source packing

After inserting \(N\) at \(g\), let \(x_i\) be the signed shortest
circular displacement from \(N\) to old value \(m-i\), for
\(0\le i<k\). A value is eligible when \(|x_i|\le k-i\); the relevant
short path is then unique since \(N\ge2k+2\). Only eligible values
can contribute for any cut, by the single-child formula in batch 728.

For every eligible value define
\[
 u_i=i+x_i,\quad v_i=i-x_i.
\]
Both coordinates belong to \([-k,k]\), and \(u_i+v_i=2i\ge0\).
For distinct eligible values,
\[
 \max(|u_i-u_j|,|v_i-v_j|)
 =|i-j|+|x_i-x_j|\ \ge\ k+2 .
\]
Indeed \(|x_i-x_j|\) is the length of one path between their
positions on the child circle (read the common short-path
coordinate through 0 if necessary). Suppressing \(N\) cannot
increase the length of that path, so the old breadth applies.
Assign zero to the nonnegative sign. The sign boxes
\((+,+),(+,-),(-,+)\) are the only possible ones; each has
maximum-coordinate diameter at most \(k\). There is at most
one eligible value in each box.

The bound is sharp. On the circle with entries
\(1+(7t\bmod25),\ t=0,\ldots,24\), take \(k=5\) and insert before
position \(t=11\). The three eligible pairs \((i,x_i)\) are
\((0,-4),(1,4),(4,-1)\). Their weights are \(21,1,1\), respectively,
and 18 of the 26 cuts keep all three short paths. This parent has
breadth at least 7; for value differences \(1,2,3,4,5\), the
short circular distances are \(7,11,4,3,10\), respectively
(use \(7^{-1}=18\bmod25\)). At difference 6 or more the breadth
bound follows from position distance at least 1.

## Sparse histogram formula

For a gap \(g\) write \(A_g\) for its eligible indices. For each
\(i\in A_g\), put \(h_i=|x_i|\) and
\(w_i=\binom{m-i-h_i}{k-i-h_i}\). For a nonempty \(S\subseteq A_g\),
let \(\ell_S,r_S\) be the largest included left and right short
path lengths, using zero if none. Then
\[
 \sum_{g,c} z^{L_k(g,c)}
 =mN+\sum_{g:A_g\ne\varnothing}\ 
       \sum_{\varnothing\ne S\subseteq A_g}
       (N-\ell_S-r_S)\prod_{i\in S}(z^{w_i}-1).
\]
For a cut \(c\), the source \(i\) contributes \(w_i\) if and only if
the cut avoids its short path. Thus \(z^{L_k(g,c)}\) is the product
of \(1+(z^{w_i}-1)\) over sources whose short path survives,
with factor 1 for inactive ones. Expand and count the cuts
simultaneously avoiding the selected paths. Paths on one side
are nested; the longest left and right paths are disjoint in
edges. Their union has \(\ell_S+r_S\) edges, giving the formula.

There are at most \(2(k-i)\) eligible gaps for each old value \(m-i\),
and at most \(2^3-1=7\) terms per such gap. This is a bound on
sparse term count, not bit complexity or a claim that the
total-pattern greedy optimum is determined.

The [exact checker](../verify/greedy-sparse-pgf-735.js) compares full
histograms on 4,162,954 indexed children from 1,931 admissible
parent/parameter choices, plus 1,146 additional literal
standardization checks at (k=4). It recovers the sharp
three-source example above. See the
[replay](../verify/greedy-sparse-pgf-735.replay.txt).
