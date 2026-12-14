# Strict-minimum rarity at order 23 for an original connected retained ten-path with no cut (3060)

Let \(S\) be 23 distinct planar sites, with the largest two realized lengths normalized to \(D>1\) and one. A positive length is rare when at most 23 original unordered pairs realize it. Suppose the original diameter graph, apart from isolates, is one tree whose extreme-mate reduction retains a path \(P_0,\ldots,P_9\). The reduction suppresses only strictly intermediate original true leaves and never removes a pair from a multiplicity. A pin is an original diameter-isolate with no unit partner, and a cut is an actual unit pair between diameter-isolates.

**Theorem.** If there is no cut and the original minimum \(m\) satisfies \(m<D-1\), then two different lengths are rare. There is no restriction on the number of lengths, the omitted leaves, or the pins.

This proves the stated strict-minimum branch at order 23, including an original eleven-label palette if present. It does not address equality \(m=D-1\), larger minima, another retained order, actual cuts, or unrestricted order 23.

## 1. Original counts and geometric scale

Assume failure. The original diameter graph is a tree on at most 23 original sites, so \(D\) is rare; both the unit length and the distinct minimum must be rich, with at least 24 original pairs each. In particular \(m<1\) since the strict band and the scale below give \(m<.092\).

Write \(u\) for the number of originally suppressed leaves, \(i\) for the pins, \(B=13-u-i\) for the original supported isolates, \(J\) for the actual double-supported isolates and \(e\) for the actual active unit pairs. The original geometry of [2265 §§1–2][2265], before its separate minimum hypothesis, gives the incidence facts needed here: strictly feasible supporting disks, at most two actual active unit supports per isolate, at most seven original switches and two closing legs, and an actual double at either an internal pivot or one of two ordinary gaps. With no cut, every unit pair is an active unit mark or counted by its original supported isolate, whence
\[
  24\le\mu(1)=e+B+J,\qquad e\le9,\quad J\le B.
\]
In particular \(B\ge8\) and \(u+i\le5\). Let \(j\) count the actual internal selected pivots; each has one original isolate at its genuine two-extreme unit junction, and \(j\ge J-2\). All these statements count the original incidences even when there are omitted leaves.

Put \(\sigma=D-1\), \(p=D^2-1\), and \(w=\sqrt{D^2-1/4}-\sqrt3/2\). On the true retained angular word the eight successive turns have adjacent pair sums at least \(2\tau\), \(\tau=\arccos((D+1)/(2D))\), and the two true closing legs charge at least \(2\psi\), \(\psi=\arccos(1/D)\), in their half-period. This is the original Ptolemy and closing comparison of [2849 §1][2849], not its mixed matching theorem. It applies to the actual retained extremes in a decorated path, independently of the number of original labels. Four disjoint adjacent pairs give \(8\tau+2\psi\le\pi\); the rational endpoint guards show \(D<1.092,\ w<.105\) and \(D+3m<\sqrt3\) because \(m<\sigma\). Every original actual internal selector is within \(w\) of its pivot by the near unit-circle altitude difference, irrespective of whether its displacement equals the original minimum. Thus selectors at adjacent true retained pivots are separated by at least \(D-2w>.79\).

By the strict-band order-free theorem [2900], the cases \(i\le3\) are already impossible here, with no palette hypothesis. Every minimum touching an active belongs to a pair of true sibling leaves, and there are at most \(u\) such pairs: the minimum cannot meet a diameter-isolate by the triangle inequality through an actual diameter mate since \(m<D-1\); two active endpoints must have that same unique mate by acyclicity; a sibling minimum is consecutive on the short fan arc. At most one true leaf in each fan is retained. Hence no mixed minima occur.

## 2. Four pins

For each supported isolate \(Z\) and actual unit partner \(T\), the vector \(Z-T\) strictly exposes \(Z\) on the set of original isolates because for every other isolate \(W\),
\[
  (Z-T)\cdot(Z-W)\ge |Z-W|^2/2>0
\]
by \(|WT|\le1\). In particular a supported isolate has at most three isolate minimum neighbors: the rays lie in an open semicircle and their angles are at least \(60^\circ\) apart. By the pointwise local normal comparison of [2249 §2][2249] at \(D+3m<\sqrt3\), each original pin has at most three supported neighbors at the minimum, and the pins with three such neighbors form an independent set in the pin minimum graph. These geometric comparisons do not depend on order or palette; [2900] also proves the required scalar hypotheses directly in this strict band.

Let \(C\) count minimum pairs between pins and supported isolates, \(K\) count minimum pairs within pins, and \(E_B\) count minimum pairs within supported isolates. The supported degree sum gives \(2E_B+C\le3B\). The deficient pins cover the pin-contact edges, so \(C\le3i-\tau_P\), where \(\tau_P\) is the pin graph's minimum vertex-cover size. Therefore
\[
       \mu(m)\le u+\left\lfloor (3B+C)/2\right\rfloor+K .
\]
For \(i=4\), \(u\le1\) and \(B=9-u\). Four pairwise equidistant planar points do not exist, so \(K\le5\). If \(K\le3\) use \(C\le12\); if \(K=4,5\) then \(\tau_P\ge2\) because a single vertex covers at most three of the four vertices' possible edges, so \(C\le10\). In both cases the displayed upper bound is at most 23 for \(u=0,1\), checked by exact integer arithmetic. The minimum cannot be rich.

## 3. Five pins: actual exposed sites on the contact walk

Now \(u=0\), \(B=8\), and \(\mu(m)\ge24\) original minimum pairs all lie on the 13 original isolates. The minimum graph is a planar equal-disk contact graph: straight minimum segments cannot cross properly since two of their shorter half-segments at the crossing have endpoints closer than \(m\), with strict triangle inequality. They cannot overlap without two distinct sites less than \(m\) apart. Equivalently the interiors of the radius-\(m/2\) disks are disjoint. The Harborth cap on a component of size \(v\) is
\[
         c(v)=\lfloor3v-\sqrt{12v-3}\rfloor
\]
as invoked in [2778 Theorem A][2778]. Exact integer enumeration of all partitions of 13 shows that 24 or more contacts require one component of size 13 or a 12-site component and one singleton.

For a connected component of size \(v\) with at least 24 edges, its outer face walk has at most \(3v-3-24\) edges, counting bridges twice, by Euler and bounded faces of size at least three. Thus in the two cases the outer walk on the main component has length at most \(12m\) or \(9m\), respectively. Any globally strictly exposed supported site in the component appears on that outer walk, and between any two such sites its two directed subwalks give total length at least twice their direct separation. These perimeter bounds concern the original inactive contact graph, not one on a point-deleted counterexample.

The unit ledger gives \(J\ge7\), so \(j\ge5\). In the connected case at least five of the eight internal pivot positions have actual selectors in the main component. If a singleton is present and \(j\ge6\), at least five again remain. In either situation two of the five pivot indices are adjacent since a path on eight vertices has independence size four.

The remaining situation has a singleton and exactly five internal selectors. Then \(J=7\) and both ordinary junctions are genuinely present with supports \(P_0,P_9\) and \(P_1,P_8\). Here the local four-point estimate of [2602 §2][2602] applies to two facing actual diameters as follows. Put \(W,N,R,S'=P_0,P_9,P_1,P_8\), in this cyclic order by reversing the retained convex order (an even-increasing row followed by an odd-increasing one). The original diameters are \(WR=P_0P_1\) and \(NS'=P_9P_8\). Their exchanged chords \(WS'=P_0P_8\) and \(NR=P_9P_1\) are the actual two closing legs and are both at most one. The two ordinary bases \(WN=P_0P_9\) and \(RS'=P_1P_8\) are strictly below one since neither is an original active unit candidate, and the sites occupy their actual inward unit junctions by the original support-circle order. The local scalar restriction \(p<1/3\) follows from \(D<1.092\). Thus these two original supported junctions are separated by at least
\[
                1-\frac{p}{2\sqrt3}>.94 .
\]
Only the local four-point bound on their separation is used, not any inference about second ranks or counts from the multi-component theorem of [2602]. The outer walk on the 12-site component has total length at most \(9m<.94\), so it cannot contain both strictly exposed junctions. One is the singleton, leaving all five internal selectors in the main component. Again two adjacent pivots have their actual selectors there.

For all cases the two resulting exposed selectors have separation \(D-2w>.79\) as a lower bound, so the outer walk has length greater than \(1.58\). But its upper bound is \(12m<12(.092)<1.58\), contradiction. Thus the minimum is rare in the original set.

## Scope and replay

The order-22 predecessor [2986] uses related local contact estimates but not these order-23 counts. All unit and minimum quotas here are the original 24; no order-22 rarity transfer, no cutoff in the number of distinct labels, and no claim about the normal band is used. Run `sha256sum -c 3060.sha256` and `python3 -IB verify.py | diff -u replay.txt -`. The short exact verifier checks only rational margins, contact caps, admissible component partitions and adjacency; the geometric steps are analytic. Immutable public pins are listed in sources.tsv.

[2249]: https://github.com/blakestone-x/math/blob/142b8a38a600782577065ec4c939a86139518692/Erdos-132-convex-lattice/n19-bare-six-vertex-diameter-path-rarity-2249/theorem.md
[2265]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2602]: https://github.com/blakestone-x/math/blob/a396ac9b32f22a9c0dfcaeff4039136c0118790d/Erdos-132-convex-lattice/multiedge-forest-seam-transfer-zero-surplus-2602/theorem.md
[2778]: https://github.com/blakestone-x/math/blob/b744d09d8d0fcc20ed7489d0ebc9488f0fb4f52b/Erdos-132-convex-lattice/strong-minimum-contact-and-p9-2778/theorem.md
[2849]: https://github.com/blakestone-x/math/blob/21566dda63a1ea2a9e77cf4dfeb414da819c5d4a/Erdos-132-convex-lattice/connected-long-mixed-matching-2849/theorem.md
[2900]: https://github.com/blakestone-x/math/blob/c3e151c6abeda471e4cb31aa399d1c5aa4e96733/Erdos-132-convex-lattice/all-order-connected-no-cut-short-minimum-2900/theorem.md
[2986]: https://github.com/blakestone-x/math/blob/5743bd141d481ea75b8ddeb38887254fe3d546f5/Erdos-132-convex-lattice/n22-no-cut-retained-nine-ten-strict-minimum-2986/theorem.md
