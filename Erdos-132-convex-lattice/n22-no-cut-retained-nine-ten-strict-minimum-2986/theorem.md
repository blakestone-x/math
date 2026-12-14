# Strict-minimum rarity for original connected retained nine- and ten-paths without cuts at order 22 (2986)

Let \(S\) consist of 22 distinct planar sites. Normalize the largest two distinct lengths to \(D>1\) and one, and call a realized length rare if it occurs on at most 22 original unordered pairs. Suppose its original diameter graph, apart from isolates, is one tree whose extreme-mate reduction retains a path on \(r=9\) or \(r=10\) vertices. The reduction suppresses only strictly intermediate true leaf mates; all the original sites still count. Suppose there is no original unit pair of two diameter-isolates.

**Theorem.** If the original minimum \(m\) satisfies \(m<D-1\), two distinct realized lengths are rare. The conclusion is about either of the two stated retained orders, with all original fans and pins allowed. No equality \(m=D-1\), larger minimum, cut case, further retained order, or unrestricted order-22 conclusion is asserted.

## 1. Original unit, scale and minimum ledgers

Suppose fewer than two lengths are rare. The diameter graph makes \(D\) rare, hence the original unit and minimum each occur at least 23 times. In fact at most ten labels occur: eleven would require at least \(r-1+10\cdot23>231\) original pairs. Put
\[
 \sigma=D-1,\quad p=D^2-1,\quad
 w=\sqrt{D^2-1/4}-\sqrt3/2,\qquad p=w^2+\sqrt3w.
\]

Let \(u\) count the omitted original true leaf mates, \(i\) count pins (original isolates with no original unit partner), and \(B=22-r-u-i\) count original supported isolates. The no-cut local unit census of [2949, §§1–2] applies: there are three vertex-disjoint original diameter edges already on our retained path, so the preliminary strict interior and positive actual unit-disk arcs of that proof do not require a separate population hypothesis. There are at most \(r-3\) original switches and two closing legs that can give actual active unit pairs; thus their number \(e\le r-1\). Every supported isolate has one or two true unit partners. A double is either one of the \(r-2\) real internal selectors or one of the two ordinary inward junctions. Write \(J\) for their total and \(j\) for the internal selectors. Then
\[
 \mu(1)=e+B+J,\quad J\le B,\quad j\ge J-2,\qquad u+i\le5          \tag{1}
\]
by \(\mu(1)\ge23\); the last upper bound follows for both \(r=9\) and \(r=10\). Actual selected shifts are at most \(w\) by the elementary unit-circle formula through the two actual extreme diameter mates, which have span at most one. We do not assume shift equality or a small-palette rank spacing.

The scale arguments of [2778, Theorem B proof] and [2888, §2] are order-neutral up to the angular ceiling. In the original half-period the last retained extreme spoke and the reversal of the first spend at least \(2\psi\), with \(\psi=\arccos(1/D)\), because their exchanged heads are the two nondiametral closing legs and each is at most one. The original retained full turns \(x_l\) are positive and below \(\pi/3\) from the actual mate chords. Every adjacent pair satisfies \(x_l x_{l+1}\ge\tau^2\), \(\tau=\arccos((D+1)/(2D))\): the true retained three-edge chord is nondiametral, the alternating-vector hinge expression is at least \(p\), and log-sine concavity bounds that expression above by its value at the geometric mean as in [2778] and [2888]. For \(r=9\), the weights \((3,1,2,2,1,3)/12\) give uniform marginals \(1/4\) and \(1/3\) on the odd and even turns, so their sum is at least \(2\sqrt{12}\tau\). For \(r=10\), four disjoint adjacent pairs give at least \(8\tau\). With the wrap charge, the exact rational angle checks in [verify.py](verify.py) yield
\[
 \begin{array}{c|cc}
 r & D<& w<\\ \hline
 9 & 1.115 & .131\\
 10& 1.092 & .105
 \end{array}                                                   \tag{2}
\]
independently of \(m\). In what follows \(D+3m<\sqrt3\) in either scale because \(m<\sigma\).

Every minimum touching an active lies between two true sibling leaves and there are at most \(u\) such pairs: the strict triangle comparison through a diameter mate gives a common original mate and forbids any isolate end, and a minimum sibling chord is consecutive on the short fan arc ([2778, Theorem A] or [2106, §1]). By [2900], original \(i\le3\) already makes a second rare length in these retained orders and this strict band. Consequently \(i=4\) or \(5\); for \(i=5\), (1) forces \(u=0\); for \(i=4\), \(u\le1\).

We use two local facts about the original minimum graph on the isolates.

* Each supported site is strictly exposed by its unit support disk, so its rays to minimum neighbors lie in an open semicircle and are mutually separated by at least \(60^\circ\). Its minimum degree is at most three. All supported minimum pairs are sides of the supported convex polygon by [2249, §2], with the verified local scale \(D+3m<\sqrt3\). In particular, if \(C\) is the number of pin-to-supported minimum pairs, \(K\) the number within the pins, and \(E_B\) the number within the supported sites, then \(2E_B+C\le3B\). The same local normal argument makes supported degree at most three for each pin, and makes the pins attaining three supported contacts independent in their own minimum graph. Thus \(C\le3i-T\), where \(T\) is the minimum vertex-cover number of that pin graph, and
\[
 \mu(m)\le u+E_B+C+K
         \le u+\left\lfloor(3B+C)/2\right\rfloor+K .          \tag{3}
\]

* On \(a\) isolates, the minimum graph is a planar equal-disk contact graph with contact bound \(c(a)=\lfloor3a-\sqrt{12a-3}\rfloor\) for \(a\ge1\), \(c(0)=0\), by Harborth as used in [2778, Theorem A]. Its edges cannot cross properly or overlap: the two shorter half-edges at a crossing would have endpoints closer than the minimum, and an intervening site on an edge would also be closer. In any connected component on \(v\ge3\) sites and \(E\) edges its outer face walk has at most \(3v-3-E\) edges, counting bridges twice. This is Euler with all bounded faces of length at least three. Every globally strictly exposed site in that component is visited by the walk; its length is at least twice the distance between any two such sites, by the two subwalks. Exact component-size contact sums will be checked below.

If two **adjacent retained pivots** have their actual selectors, those selectors are strictly exposed supported sites and are at distance at least \(D-2w\) by the actual diameter between the pivots. From (2), \(D-2w>.853\) at \(r=9\) and \(D-2w>.79\) at \(r=10\). At \(r=9\) use that \(D-2w(D)=D-2(\sqrt{D^2-1/4}-\sqrt3/2)\) is strictly decreasing in \(D\), so the lower comparison at \(D=1.115\) is valid.

We will also use a separate local fact at \(r=9,u=0\): if both ordinary double junctions are selected then their distance exceeds \(.92\). Indeed the two original facing diameters are \(WR=P_7P_8\) and \(NS=P_0P_1\), with \(W,N,R,S\) in that strict cyclic order; the exchanged lengths \(WS=P_7P_1,\ NR=P_0P_8\) are at most one and the two ordinary bases \(WN=P_7P_0,\ RS=P_8P_1\) strictly below one by the original marks (they are neither among the candidate switch pairs nor the closing legs). Both selecting sites are the true inward junctions by the positive retained disk arcs. This is exactly the local four-point comparison of [2602, §2], also used on a single tree in [2780, §3]: it gives separation at least \(1-p/(2\sqrt3)>.92\). Here \(p<1.115^2-1<1/3\), so that local numerical scale holds. No component-count hypothesis from the global theorem of [2602] is applied.

## 2. Retained nine

Here \(B=13-u-i\). First \(i=4\), so \(B=9-u\) with \(u=0\) or one. By no four equidistant planar points, \(K\le5\); for \(K\ge4\) a minimum cover has size at least two, since a single vertex in a four-vertex graph covers at most three edges. For \(K\le3\), use \(C\le12\) in (3); for \(K=4\), use \(C\le10\). In either case \(\mu(m)\le22\) for both \(u=0,1\). Thus \(K=5\), so the pin graph is \(K_4\) minus an edge, and \(C\le10\). For \(u=1\), (3) forces \(C=10\). For \(u=0\), it forces \(C\ge9\).

If \(C=10\), exactly two pins have three supported minimum contacts each: a cover of size at least two must lose at least one contact at each covered vertex, and total loss is two. They are the unique nonadjacent pair of the \(K_4\) minus an edge, so they are the two opposite apices of equilateral triangles on the shared pin base. The local rhombus contradiction in [2749, §2] applies **after** its original occupancy count: the support rays at the upper apex and its two pin neighbors force any common normal arc shorter than \(120^\circ\) to contain the upward perpendicular to their base, and the lower apex forces the opposite direction. Here \(D+(2+\sqrt3)m<\sqrt3\) by (2) and \(m<D-1\), so the common short arc exists. For clarity, at the upper apex the two pin rays have angles \(-120^\circ,-60^\circ\), and the three supported rays must be separated by \(60^\circ\) in the upper semicircle. The first and last outward normals lie strictly in the corresponding bisector cells within \((-30^\circ,90^\circ)\) and \((90^\circ,210^\circ)\); their span in that lift is below \(240^\circ\), so any containing shorter-than-\(120^\circ\) arc contains \(90^\circ\). At the other apex it must contain \(270^\circ\). The six normal distances are bounded by \(D+(2+\sqrt3)m\) because the two apices are \(\sqrt3\,m\) apart and each ray is length \(m\). This excludes the case without using a cut or an order-21 pin cutoff.

In the remaining \(u=0,C=9,K=5\) case, \(\mu(m)=E_B+C+K\ge23\) forces \(E_B=9=B\), i.e. the entire supported boundary is a minimum cycle. From (1), \(23\le e+B+J\le8+9+J\) forces \(J\ge6,\ j\ge4\). If \(j\ge5\), two of the seven internal pivots are adjacent, and this boundary has perimeter at least \(2(D-2w)>1.706\). Otherwise \(j=4\) and both ordinary doubles are present; their separation \(>.92\) requires perimeter \(>1.84\). Either is incompatible with perimeter \(9m<9(.115)\).

Now \(i=5,u=0,B=8\). Equation (1) gives \(J\ge7\), hence at least five internal selectors. The minimum graph on the 13 original isolates has at least 23 edges (no active sibling pair). The exact Harborth partition check in [verify.py](verify.py) shows it is connected or has exactly a 12-site component and a singleton: no other partition allows 23 edges. In the connected case the original outer walk has at most \(3(13)-3-23=13\) edges and visits any adjacent pair of selected pivots' supported isolates. Its length cannot be both at least \(2(D-2w)>1.706\) and at most \(13m<1.495\).

In the \(12+1\) case the outer walk of the 12-site component has at most \(3(12)-3-23=10\) edges. If at most one ordinary double exists, there are at least six internal selectors, so losing at most one outside site leaves at least five inside. If both ordinary doubles exist, their distance \(>.92\) exceeds \(10m/2\), so they cannot both lie on that outer component; both are exposed. At least one occupies the singleton, leaving **all** at least five internal selectors in the main component. Thus in both cases two adjacent retained pivot selectors again force the impossible walk length. This proves retained nine.

## 3. Retained ten

By the reductions above, \(i\ge4\) and \(u\le1\). If \(u=1\), the isolate count is 11 and the original active sibling count at most one, so [2778, Theorem A] bounds \(\mu(m)\le1+c(11)=22\). Now \(u=0\) and there are twelve isolates. If \(i=4\), \(B=8\). Using (3) and the same choices \(C\le12\) for \(K\le3\) or \(C\le10\) for \(K=4,5\) gives \(\mu(m)\le22\) even in the largest case \(K=5\).

If \(i=5\), \(B=7\). Equation (1) gives \(23\le e+B+J\le9+7+7=23\), so \(J=7\) and there are at least five internal selectors. The twelve-isolate graph has at least 23 minimum edges and is connected, since every proper component-size partition of twelve allows at most 21 by Harborth. The outer walk has at most \(3(12)-3-23=10\) edges; it visits the supported sites for two adjacent among the at least five of eight selected pivots. Its length is at least \(2(D-2w)>1.58\), but at most \(10m<.92\), impossible.

The integer/angle diagnostic [verify.py](verify.py) verifies the closed endpoint estimates, finite pin arithmetic and component partitions. It uses exact arithmetic and is not a search for planar configurations.

~~~sh
set -o pipefail
python3 -B verify.py | diff -u replay.txt -
~~~

[2106, §1]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/minimum-distance-rarity-supported-forests-2106/theorem.md
[2249, §2]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/n19-bare-six-vertex-diameter-path-rarity-2249/theorem.md
[2602, §2]: https://github.com/blakestone-x/math/blob/a396ac9b32f22a9c0dfcaeff4039136c0118790d/Erdos-132-convex-lattice/multiedge-forest-seam-transfer-zero-surplus-2602/theorem.md
[2749, §2]: https://github.com/blakestone-x/math/blob/5bffe2306e33902b1a9415ce4dd96ac32eb930ec/Erdos-132-convex-lattice/retained-p8-actual-cut-2749/theorem.md
[2778, Theorem A]: https://github.com/blakestone-x/math/blob/b744d09d8d0fcc20ed7489d0ebc9488f0fb4f52b/Erdos-132-convex-lattice/strong-minimum-contact-and-p9-2778/theorem.md
[2778, Theorem B proof]: https://github.com/blakestone-x/math/blob/b744d09d8d0fcc20ed7489d0ebc9488f0fb4f52b/Erdos-132-convex-lattice/strong-minimum-contact-and-p9-2778/theorem.md
[2778]: https://github.com/blakestone-x/math/blob/b744d09d8d0fcc20ed7489d0ebc9488f0fb4f52b/Erdos-132-convex-lattice/strong-minimum-contact-and-p9-2778/theorem.md
[2780, §3]: https://github.com/blakestone-x/math/blob/952335c6ca00a93f5e2d7a2d666d965c8c22f276/Erdos-132-convex-lattice/retained-p8-no-cut-small-minimum-2780/theorem.md
[2888, §2]: https://github.com/blakestone-x/math/blob/57cf5cec71556689aa54c1ff9b96a9a2fbb7778c/Erdos-132-convex-lattice/n21-bare-p10-no-cut-all-pin-counts-2888/theorem.md
[2888]: https://github.com/blakestone-x/math/blob/57cf5cec71556689aa54c1ff9b96a9a2fbb7778c/Erdos-132-convex-lattice/n21-bare-p10-no-cut-all-pin-counts-2888/theorem.md
[2900]: https://github.com/blakestone-x/math/blob/c3e151c6abeda471e4cb31aa399d1c5aa4e96733/Erdos-132-convex-lattice/all-order-connected-no-cut-short-minimum-2900/theorem.md
[2949, §§1–2]: https://github.com/blakestone-x/math/blob/585a942ac7d5a92ca35e6b0deb41fb8307b18a1c/Erdos-132-convex-lattice/beyond-order-21-original-seam-presence-2949/theorem.md
