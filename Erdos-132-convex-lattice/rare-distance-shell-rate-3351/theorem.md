# A larger power exponent for rare planar distances

**Theorem.** There are absolute \(c>0\) and \(n_0\) such that every set of \(n\ge n_0\) distinct points of the Euclidean plane determines at least \(c n^{1/3696}\) positive distances, each realized by at most \(n\) unordered pairs.

This is a short addendum to [3350][B], improving its \(1/6006\) exponent by changing its circle-size estimate. It uses [Cinna Davis's overlap estimate][D] and the quantitative scheme developed there from [Dwij Mehta's argument][M]. This result is an asymptotic power bound, not a nearly linear bound or part of [Jiacheng Shi's registered Lean proof][S] of the original two Erdős–Pach statements.

## 1. Use a pin at every other radius

Let \(P\) have \(n\) distinct points and let \(K\) count its attained rare distances. Put \(\eta=1/8\), \(J=\lfloor n^{1/3696}\rfloor\). Assume \(K\le J/2\); other values already give the theorem. Counting pairs gives \(|D(P)|\le n/2+K\), where \(D(P)\) is the set of positive distances. We claim that every circle contains \(O(n^{7/8})\) points of \(P\).

Fix a center, and call each nonempty positive-radius class a shell. Let \(s\) be the number of shells and \(M\) the maximum shell size. Assume \(M\ge C n^{7/8}\) for an absolute constant \(C\) to be chosen. The center itself, if present, is not a pin and costs at most one point. A spectrum consists of positive distances from a pin of positive radius to the points on one target shell. If that shell has \(m\) points, the spectrum has at least \((m-1)/2\) elements: for any positive distance the two distinct circles centered at the common center and the pin intersect in at most two points, and at most one target is the pin itself. For two spectra with distinct unordered pin–target radius pairs, Davis's inequality (1) bounds their intersection by
\[
O\!\left(1+n^{4/3}(mm')^{-1/3}+n^2/(mm')\right).
\]
Here \(m,m'\) count the target shells, irrespective of the populations of the pin shells. For \(m,m'\ge M/2\), denote the common bound, up to an absolute factor, by \(U=1+n^{4/3}M^{-2/3}+n^2M^{-2}\). We will use at most a constant times \(n/M\) spectra in either case. In particular, for \(f=O(n/M)\),
\[
 \frac{fU}{M}\ll \frac{n}{M^2}+\frac{n^{7/3}}{M^{8/3}}+\frac{n^3}{M^4}.
 \tag{1}
\]
For \(M\ge Cn^{7/8}\), the first and last terms tend to zero, and the middle term is at most \(C^{-8/3}\). Thus if \(C\) is sufficiently large, and then \(n\) is sufficiently large, any fixed absolute constant times the right side is as small as needed below.

If \(s\ge t:=\lceil4n/M\rceil\), choose \(t\) pins of distinct radii with the largest shell as their common target. The unordered radius pairs are distinct, even if one pin is on that shell. The sum of spectrum sizes is at least \(t(M-1)/2\), while the sum of pairwise overlaps is at most \(O(t^2U)\). By (1), the latter is at most \(tM/16\) for large absolute \(C\) and then large \(n\); elementary inclusion–exclusion from below gives more than \(n/2+K\) distances.

If \(2\le s<t\), form an own-shell spectrum for each shell of size at least \(M/2\). Also form a spectrum into the largest shell from a pin on **each** of the \(s-1\) other shells, including any whose own spectrum we omitted. All unordered radius pairs are distinct: own-shell pairs are diagonal, and the cross pairs each use the largest radius and a different smaller radius. We omit sites on shells totaling at most \((s-1)M/2\) in the own-shell sum. The own-shell spectra therefore contribute at least
\[
\frac{n-1-(s-1)M/2}{2}-\frac{s}{2}
\]
to the sum of sizes. The cross spectra contribute at least \((s-1)(M-1)/2\) more. Their joint size sum is consequently at least \(n/2+(s-1)M/4-s\). There are at most \(2s\) spectra, and (1) gives total pairwise overlap at most \(sM/32\) after enlarging the absolute constants as above. Since \(s-1\ge s/2\) and \(M\to\infty\), the union has at least \(n/2+sM/16\) elements for large \(n\). This exceeds \(n/2+K\).

If there is only one positive shell, each attained chord length contributes at most \(n\) pairs within that shell, by the degree-two circle bound. Adding the possible center can affect only its distance to the shell, so at least \((n-2)/2-1\) distinct positive lengths are rare, again a contradiction. The zero-shell case has at most one site. This proves the circle bound uniformly in the center.

## 2. Carry the new exponent through the proof

The rest of [3350][B] uses the circle bound \(O(n^{1-\eta})\) with the parameter checks below. The convex-chain argument yields \(O(n^{1-\eta/21})\); its power comes from \(b^{10}m=O(n^{1-\eta})\) with \(b\asymp(m/n)^2\). The long-edge and irregular-site estimates use \(J=o(n^\eta)\) and \(J^5=o(n^\eta)\). The label palette and pooled-conflict argument of [3350, §2][B] are independent of the value of \(\eta\), and give the same intermediate bound
\[
|E(G)|\ll n+J^{21/2}n^{(1-\epsilon)/2}\sqrt{Jn+|E(G)|},
\qquad \epsilon=\eta/21.
\]
Here \(G\) is the union of the 2-cores of the \(J\) largest-length graphs, as in [3350][B]. Since \(3696=8\cdot21\cdot22\), one has \(J^{11}\le n^{\epsilon/2}\), so the same quadratic bound gives \(|E(G)|=O(n)\). All the displayed little-oh conditions hold, including the smallest-rich-distance layer loss \(O(J(K+1)^3 n^{1-\epsilon})=o(n)\) because \(4/3696<\epsilon\). The shortest-rich-graph degree bound and core surplus argument in [3350, §3][B] then give \((J-K)/(K+1)=O(1)\). Under \(K\le J/2\) this is \(K\gg J\), proving the theorem. No new finite search is involved.

[B]: https://github.com/blakestone-x/math/blob/9bb33d17b579ab387b97048ea82cf31b692e53d2/Erdos-132-convex-lattice/rare-distance-power-rate-3350/theorem.md
[D]: https://github.com/1337isnot1337/solved-conjectures/blob/66011b0f6f3f049f730395861fbfef963a824fca/results/erdos-132-rare-distances/rate.md
[M]: https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/README.md
[S]: https://palomar-registry.org/entry.html?id=PALOMAR-2026-12-16-000044&version=1
