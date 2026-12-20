# Rooted high-density transfer for minimum degree six

For graph G mark one vertex r and forbid it to act (it can be seeded or forced). Write F_k for the number of failed seeds of size k. The endpoint-rooted path has \(\binom{n-k}{k}\) failed seeds. If every eligible vertex has degree at least six, then \(F_k\ge\binom{n-k}{k}\) through \(k\le .457n\), with no assumption on r's degree. Moreover, under that same eligible-minimum-degree condition, if G admits a random blue set S with independent vertex probability \(p\le.82\), and a random proper subset \(T\subseteq S\) all of whose subsets fail under the rooted rule, with \(\mathbb E|T|\ge .502n\), then the same bound holds at every rank. Consequently the no-four-cycle, sparse-low-four-cycle, and bounded-overlap six-factor theorems 4068–4070 all hold with any suppressed actor. In these applications every subset is already stalled without suppression. No assertion for graphs not meeting these conditions.

## Rooted low band

Use notation and exact certificate steps of [4063](https://github.com/blakestone-x/math/blob/473160b06e6acd28f6b8cd4f348427466bf03dd0/Zero-Forcing/high-girth-degree-six-4063/theorem.md), restricting eligible certificate events to vertices other than r. The fort need only be rooted-failed. Bounding certificate count or expected certificates by n times the same degree-six expression is still conservative; exact first-actor union may instead use \(n-1\).

For \(r_0=k/n\le1/12\), the transfer of [4045](https://github.com/blakestone-x/math/blob/main/Zero-Forcing/linear-coefficient-band-min-degree-three-4045/theorem.md) uses only the path failed fraction bound \(e^{-k^2/n}\), which also holds for the rooted benchmark because every factor \(1-k/(n-i)\le e^{-k/n}\). All certificate estimates in that proof are unchanged or improved with degrees ≥6 at eligible vertices and no certificate at the root.

For \(r_0\le.457\) use \(f(t)=\log((1-r_0-t)/(1-t))\). The rooted ratio is the left Riemann product \(\exp(\sum_{i=0}^{k-1} f(i/n))\). Since f is decreasing, this is at most
\[
 e^{-nE(r_0)} e^{f(0)-f(r_0)}
 = e^{-nE(r_0)}(1-r_0)^2/(1-2r_0) .
\]
The factor is increasing, at most \(5/4\) for \(r_0\le.30\) and at most \(7/2\) for \(r_0\le.457\). For \(n\ge300\), the two Harris–KL windows from 4063 have both log margins \(>.005\) with \(e^{300(.005)}>9/4\), enough for the factor \(5/4\) and the Chernoff subtraction. The seven deletion windows from 4063 have identical margins and Markov numerators (the finite-order correction decreases above 300). Their exact checks give \(q e^{300g}>7/2\) in every row, enough for the rooted benchmark. For \(7\le n<300\), use the exact first-actor union bound with \(n-1\) eligible vertices followed as needed by the identical hypergeometric deletion estimate, now measuring against \(\binom{n-k}{k}\). The checker tests 15,240 and 5,100 cases respectively, exhausting \(1\le k\le .457n\). Order one is immediate, and no orders two through six meet the eligible degree condition.

## Rooted high band

The ordinary Jensen count proof also works directly with rooted failure:
\[
 p^k F_k \ge \mathbb E\binom{|T|}{k}\ge \binom{.502n}{k}.
\]
Write \(\mu=.502\), use the pessimistic \(p_0=.82\), and \(L_k=\binom{\mu n}{k}/[p_0^k\binom{n-k}{k}]\). The only nontrivial high ranks are \(k>.457n\), \(2k\le n\). At successive ranks both with positive path failure,
\[
 \frac{L_{k+1}}{L_k}=\frac{(\mu n-k)(n-k)}{p_0(n-2k)(n-2k-1)}
 \ge \frac{n-k}{2p_0(n-2k)}>1 .
\]
Thus it is enough to test \(k_0=\lfloor .457n\rfloor+1\). At orders \(n\ge300\), \(r_0=k_0/n\in(.457,.461]\) and each denominator path factor \(n-k_0-i\le(.543-i/n)n\). The decreasing logarithmic function \(g(t)=\log((.502-t)/[.82(.543-t)])\) gives the same left Riemann integral comparison as 4068. The integral from 0 to \(r_0\) is concave and positive at .457 and .461 by exact outward-log checks. For \(7\le n<300\), the checker directly verifies the 290 starting ranks with positive path target. No graph enumeration is needed.

Proof dependencies, no-force scope, and exact check distinguish the rooted theorem from the ordinary one. The only code here is deterministic arithmetic. Independent internal audit rederived both Riemann transfers, all low/high hypotheses, and replayed 20,630 exact finite parameter cases. Run `node check.cjs`. The full rooted and ordinary comparisons remain open.