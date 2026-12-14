# Far supported pairs exclude one pin or three intermediate leaves on a retained P10 (2853)

Let \(S\) be 21 distinct planar sites, with its two largest realized distances normalized to \(D>1\) and one. A realized length is rare if it occurs on at most 21 unordered pairs. Put \(m=\min_{X\ne Y}|XY|\) and \(w=\sqrt{D^2-1/4}-\sqrt3/2\). Suppose the original diameter graph apart from isolates is one tree, and its retained extreme-mate path has **exactly ten** vertices. The suppression used to describe that path removes only strictly intermediate original mates, each a true leaf, and does not change any multiplicity. Call an isolate a pin when it has no original unit partner. Assume there is no actual unit pair of diameter-isolates (no cut).

**Theorem.** If there is exactly one pin, or at least three strictly intermediate mates are suppressed, then two distinct lengths in the original set are rare.

The proof below is for \(m>w/\sqrt2\). The complementary small band has \(m<D-1\) and is already the retained-order-at-least-ten conclusion of [2778][small]: \(w<2(D-1)/\sqrt3\) follows by substituting \(2(D-1)/\sqrt3\) in \(w^2+\sqrt3w=D^2-1\). The result does not cover all pin counts for one or two suppressed sites, other retained orders, or arbitrary order 21.

## 1. Original mixed and boundary counts

Assume failure in the stated normal band. The original reductions of [2793, §1][normal] give a forest, exactly ten actual ranks, a selected seam with actual displacement \(q=m>1/13\), and \(m<w\). In particular \(D>16/15\) by \(D^2-1=w^2+\sqrt3w\). The diameter is rare, so both the original unit and minimum occur on at least 22 pairs.

Write \(u\) for the number of suppressed original leaves, \(i\) for pins, \(A=10+u\) for original actives, \(I=21-A=11-u\) for original isolates, and \(B=I-i\) for supported isolates. The original no-cut unit ledger [2793, §1][normal] gives \(A+u+2i\le19\), so \(u+i\le4\) and \(B\ge7\). Neither the original \(A\) nor the actual \(I\) changes on describing the retained path. By [2849][matching] all mixed minimum pairs are a matching, **including those meeting pins**. There are at most \(\min(A,I)\) of them.

By [2787][siblings] an active–active minimum joins true sibling leaves. Such contacts in any fan are between consecutive true leaves of the short diameter-circle arc (a skipped leaf would split its subtended angle into two at least as large as the minimum angle). At most one retained leaf can belong to a given fan in a nonstar retained tree, so the number of sibling minimum pairs is at most \(u\). Indeed a fan of \(s\ge1\) true leaves has at most \(s-1\) such pairs, and at least \(s-1\) of those leaves were suppressed.

The local support-normal arguments of [2249, §2][support] make the supported isolates strict vertices of their convex hull, put all their mutual minimum contacts on its boundary sides, and give at most three supported minimum contacts to any one pin. Its relevant numerical condition \(D+3m<\sqrt3\) holds below. There is no claim here that a pin lies on the supported hull. For \(i=0,1\) write \(G_0=0,G_1=3\) for the maximum additional minimum pairs from pins to supported isolates or other pins. If \(f\) of the \(B\) supported boundary sides are not minimum, then
\[
                 \mu(m)\le\min(A,I)+u+B-f+G_i.                \tag{1}
\]
In the theorem's cases only \(i=0,1\) is relevant: \(u\ge3\) implies \(i\le1\), and the other branch stipulates \(i=1\). For \(u\ge3\), (1) alone gives \(\mu(m)\le22-u-i+G_i\le21\).

## 2. Distinct far pairs when the supported boundary is nearly all minimum

The connected angular proof of [2849, §1][matching] provides the wrap debit \(2\psi\), \(\psi=\arccos(1/D)\), and adjacent turn products at least \(\tau^2\), \(\tau=\arccos((D+1)/(2D))\). Pair the eight turns in adjacent pairs to obtain \(8\tau+2\psi\le\pi\). At \(D=1.092\), alternating cosine lower bounds through degree six give \(\tau>.291\) and \(\psi>.413\); \(8(.291)+2(.413)=3.154>22/7\). Hence \(D<1.092,\ m<w<.105\). These rational guards also give \(D+3m<\sqrt3\) and \(D>10m\), the latter from \(D>16/15>10(.105)\).

It remains to take \(i=1\) and \(u=0,1,2\). The original minimum richness and (1) force \(f=0,1\) for \(u=0,1\), and \(f=0\) for \(u=2\). Since at most \(u+B-f+G_i\) minimum pairs are not mixed, there are at least \(22-u-B+f-G_i\) mixed minimum pairs. At most \(i\) use a pin and at most \(u\) use a suppressed active (by the actual matching). Thus at least
\[
                     k=22-B-G_i-i-2u+f
\]
retained actives have distinct minimum matched **supported** partners. A \(k\)-subset of the ten vertices of the retained path induces at least \(E=\max(0,2k-11)\) original diameter edges: deleting any absent vertex removes at most two of its nine edges. Each of these edges gives a distinct pair of supported partners, at distance at least \(D-2m>8m\) by the triangle inequality. This requires at least \(E\) far pairs among the supported sites.

If \(f=0\) or 1, the supported boundary contains a spanning path whose \(B-1\) successive edges all have length \(m\). Two vertices at Euclidean distance greater than \(8m\) must have index difference at least nine along this path, independently of the order of their active partners. There are at most \(\max(0,B-9)\max(0,B-8)/2\) such pairs. The exact five cases are
\[
\begin{array}{c|c|c|c|c|c}
 u & f & B & k & E & \text{far-pair capacity}\\ \hline
 0&0&10&8&5&1\\
 0&1&10&9&7&1\\
 1&0&9&7&3&0\\
 1&1&9&8&5&0\\
 2&0&8&6&1&0
\end{array}
\]
Every row violates its capacity. In particular a full minimum cycle was treated just by opening it at any side; no assumption of circular or matched-partner order is needed. The contradiction proves the theorem.

The proof is analytic. Run \(\texttt{python3 -IB verify.py}\) and compare [replay.txt](replay.txt) for the scalar guards and exact five integer rows; no geometric search is used.

[normal]: https://github.com/blakestone-x/math/blob/b1fb7a55243b636c58522271b1115691ac9feabb/Erdos-132-convex-lattice/connected-short-rank-band-2793/theorem.md
[matching]: https://github.com/blakestone-x/math/blob/21566dda63a1ea2a9e77cf4dfeb414da819c5d4a/Erdos-132-convex-lattice/connected-long-mixed-matching-2849/theorem.md
[siblings]: https://github.com/blakestone-x/math/blob/2952889e87aef4c835b8914ae5425f59e0cc34af/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
[support]: https://github.com/blakestone-x/math/blob/142b8a38a600782577065ec4c939a86139518692/Erdos-132-convex-lattice/n19-bare-six-vertex-diameter-path-rarity-2249/theorem.md
[small]: https://github.com/blakestone-x/math/blob/b744d09d8d0fcc20ed7489d0ebc9488f0fb4f52b/Erdos-132-convex-lattice/strong-minimum-contact-and-p9-2778/theorem.md
