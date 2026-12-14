# Strict-minimum rarity at order 23 for an original connected retained nine-path with no cut (3064)

Let \(S\) be 23 distinct planar sites with its two largest realized lengths normalized to \(D>1\) and one. A realized length is rare if it occurs on at most 23 original unordered pairs. Suppose the original diameter graph apart from isolates is one tree, whose extreme-mate reduction retains \(P_0,\ldots,P_8\). Only strictly intermediate original true leaves are suppressed in describing the path, not in the counts. A pin is an original isolate with no unit partner; a cut is an actual unit pair between isolates.

**Theorem.** If there is no cut and the original minimum \(m<D-1\), then two distinct lengths in \(S\) are rare. The number of original lengths is unrestricted. In particular the proof permits an original eleven-label failure candidate. It does not address equality, larger minima, cuts, other retained orders, or unrestricted order 23.

## 1. Original count and scalar geometry

Assume failure. The original diameter tree makes \(D\) rare, so the original unit and minimum each occur on at least 24 pairs. Let \(u\) count the original omitted true leaves, \(i\) the pins, \(B=14-u-i\) the supported isolates, \(J\) actual double-supported isolates, and \(e\) original active unit marks. The true support ledger of [2265 §§1–2][2265], before the separate minimum hypothesis of that source, gives
\[
 24\le\mu(1)=e+B+J,\qquad e\le8,\quad J\le B,\quad j\ge J-2,
\]
where \(j\) counts actual selected internal pivots. Indeed every double is the inward unit junction at one of the seven actual retained internal pivots or at one of two ordinary gaps. No palette or lower-displacement condition is used. Thus \(B\ge8,\ u+i\le6\). The order-free strict-minimum theorem [2900] excludes \(i\le3\): all remaining pairs \((u,i)\) are \((0,4),(1,4),(2,4),(0,5),(1,5),(0,6)\).

The induced retained \(P_9\) has its true diameter \(D\) and no chords larger than one. Apply the sharp \(P_9\) ratio bound [3055] on this actual nine-point path, to obtain \(D<D_0=1.11381473\). This use does not require that the original second label occur on that path: the theorem bounds sequences whose every nonedge is at most one. Write \(w=\sqrt{D^2-1/4}-\sqrt3/2\). Its defining equation \(w^2+\sqrt3w=D^2-1\) shows \(w>D-1>m\) by substitution at \(D-1\). The rational scalar checks give
\[
 w(D_0)<.12926,\quad D+(2+\sqrt3)m<\sqrt3,\quad
 15(D-1)<2(D-2w),\quad
 1-\frac{D^2-1}{2\sqrt3}>.92>6m .
\]
For the third guard, \(D-2w(D)\) decreases and \(D-1\) increases, so the checked strict inequality at \(D_0\) suffices. At adjacent true selected pivots the actual selectors have separation at least \(D-2w\) by the two genuine near unit-circle displacements from their pivots. If a set of at least four internal selections has no adjacent indices among \(1,\ldots,7\), it contains exactly the four positions \(1,3,5,7\). The two end selectors at 1 and 7 are more than \(5w\) apart by [3047] on that actual induced path. Its local even-span-six theorem requires no diameter floor, minimum, or palette restriction; the two true inward junctions meet its hypotheses.

Whenever the path is bare and both ordinary doubles actually occur, they are separated by more than \(.92\). Use just the local estimate of [2602 §2][2602] as in [2986]: put \(W,N,R,S'=P_7,P_0,P_8,P_1\) in cyclic order by the true two rows (even increasing, then odd increasing). The facing diameters are \(WR=P_7P_8\), \(NS'=P_0P_1\); the exchanged legs \(WS'=P_7P_1,NR=P_0P_8\) are the two actual closing legs, both at most one. The ordinary bases \(WN=P_7P_0,RS'=P_8P_1\) are strictly subunit since neither is an active mark, and their actual junctions are inward in the unit-disk order. With \(D^2-1<1/3\), the local formula lower-bounds their separation by \(1-(D^2-1)/(2\sqrt3)>.92\). No multi-component or population conclusion is transferred.

## 2. Minimum contacts with four pins

An original minimum touching an active site lies on a pair of true sibling leaves, because \(m<D-1\) forces each diameter mate to be shared and the diameter graph is a tree. Such a minimum is consecutive in its short fan; as at most one true leaf in a fan is retained there are at most \(u\) active minimum pairs. There is no mixed active–isolate minimum. These order-free arguments and bounds are also in [2900].

For supported \(Z\) choose an actual support \(T\). The unit vector \(N_Z=Z-T\) strictly exposes \(Z\) among original isolates, since \(N_Z\cdot(Z-W)\ge |Z-W|^2/2>0\) for any other original isolate \(W\). Its rays to minimum neighbors lie in an open semicircle and are separated by at least \(60^\circ\), so there are at most three. A supported minimum edge belongs to the supported convex boundary, and two adjacent pins cannot both have three supported minimum contacts, by the order-free local [2249 §2][2249] normal arguments at the verified \(D+3m<\sqrt3\).

These statements apply also within the vertex set of any one minimum-contact component: take supports in the original set, and count only neighbors which are in the component. For \(B'\) supported sites, \(C\) minimum pairs between pins and supported sites, and \(K\) pin–pin minimum pairs in the population being counted, write \(E_B\) for its supported–supported minimum pairs. Then
\[
 E_B\le B',\quad 2E_B+C\le3B',\qquad
 E_B+C+K\le\left\lfloor(3B'+C)/2\right\rfloor+K.
\]
For four pins, \(K\le5\) since no four planar sites are equidistant. If \(K\le2\) use \(C\le12\); if \(K=3\) use \(C\le11\) since some pin on an edge is deficient. For \(K=4,5\), use \(C\le10\), since the deficient pins cover the edges and one vertex can cover at most three.

The joint value \(K=5,\ C=10\) is impossible, both globally and for any component with four pins. Indeed the pin contact graph is \(K_4\) minus one edge, the two opposing apices of equilateral triangles on the shared base being the nonadjacent pair. The supported-degree deficits sum to two, and degree-three pins are independent, so exactly these two apices have three supported neighbors each. The following local comparison, as in [2986 §2][2986], does not use its old population. Set the base horizontal. At the upper apex the pin rays have bearings \(-120^\circ,-60^\circ\); the three supported rays are in \([0^\circ,180^\circ]\), separated by at least \(60^\circ\). For a supported contact its exposing normal lies in the open angle cell of its own ray relative to all rays at the apex: for equal-radius rays this is comparison of their dot products. The first and last supported normals thus lie in \((-30^\circ,90^\circ)\) and \((90^\circ,210^\circ)\), respectively, by adjacent bisectors and the three \(60^\circ\)-separated positions. Their separation in this lift is below \(240^\circ\), so any arc shorter than \(120^\circ\) containing them must pass through \(90^\circ\). The lower apex gives the opposite \(270^\circ\) condition. But those six supported points are mutually at distance at most \((2+\sqrt3)m\), so their normal differences have norm at most \(D+(2+\sqrt3)m<\sqrt3\) (by the distances between their actual supports). All minor separations are below \(120^\circ\), hence they lie in one common arc below \(120^\circ\): lift all about one direction into \((-120^\circ,120^\circ)\), whose extreme separation is below \(240^\circ\); the strict minor bound forces their spread below \(120^\circ\). This contradiction proves the joint exclusion.

For global \(i=4\), \(B'=B=10-u\). With \(K\le3\) the supported-degree bound plus the \(u\) active pairs gives at most 23. With \(K=4\) it still gives at most 23 for \(u\ge1\), and for \(u=0\) the simpler \(E_B\le B\) implies that richness could only occur with \(C=10\) and \(E_B=B\). With \(K=5\) the joint exclusion gives \(C\le9\); richness now also requires \(E_B=B\). These last cases have a full supported minimum cycle of perimeter \(Bm\le10m\). The ledger gives \(j\ge4+u\). If there are at least five internal selectors, some are adjacent, so the cycle would have perimeter at least \(2(D-2w)>15m\). Otherwise \(u=0,j=4\), and the original count forces both ordinary doubles. Their separation \(>.92>6m\) requires perimeter \(>12m\). Thus four pins are excluded.

## 3. General contact-component tests for five or six pins

The inactive minimum graph is a planar contact graph of equal disks with disjoint interiors. In its straight drawing minimum segments cannot cross properly, by strict triangle inequality on the nearer halves at the crossing, and cannot overlap since that puts two distinct sites closer than \(m\). A component of size \(v\) has at most \(c(v)=\lfloor3v-\sqrt{12v-3}\rfloor\) contacts by Harborth, as in [2778 Theorem A][2778]. If it has \(E\) contacts, its outer face walk has at most \(3v-3-E\) edges for \(v\ge3\) by Euler, counting bridges twice. Any of its originally supported sites is strictly exposed, hence incident to this outer walk. Two such sites have separation at most half the walk's length using the two subwalks.

The walk bounds imply:
* If the main walk has at most 15 edges, it cannot contain selectors of adjacent pivots, since \(2(D-2w)>15m\).
* If the main walk has at most 10 edges, it cannot contain four internal selectors. Either there is an adjacent pair, or the four positions are \(1,3,5,7\) and their end gap exceeds \(5w>5m\).
* In the bare case no walk of at most 12 edges can contain both ordinary doubles, since their separation is \(>.92>6m\).

A component that is an equilateral contact triangle has at most two original supported sites: the three vertex exposing normal sectors are consecutive open \(120^\circ\) sectors, and an arc shorter than \(120^\circ\) cannot meet all three. If all were supported, the normals would fit in such an arc as above by \(D+m<\sqrt3\). A four-site component with five contacts contains a contact triangle, so it has at most three supported sites.

For \(u=1,i=5\), there are 13 isolates and at least 23 isolate contacts. The exact Harborth partition check leaves only a connected component or sizes \(12+1\), with main walk at most 13 or 10 edges. Here \(B=8\) and \(j\ge6\), so at least five stay in the main one, including adjacent pivots, impossible.

All remaining cases have \(u=0\) and 14 isolates, with at least 24 contacts. The exact partitions and upper bounds on the main (largest) walk are:
\[
\begin{array}{c|rrrrrrr}
\text{component sizes}&14&13+1&12+2&12+1+1&11+3&10+4&7+7\\
\text{main walk cap}&15&12&10&9&9&8&6 .
\end{array}
\]
For each row its cap follows by paying the Harborth maximum of all other components before bounding the main edge count from below. The checker exhausts the integer partitions, including both equal components in \(7+7\).

Here \(i=5\) gives \(j\ge5\); \(i=6\) gives \(j\ge6\). The connected case has adjacent selections. In \(13+1\), if \(j\ge6\) there are still at least five in the main component; if \(j=5\) then \(J\ge7\) forces both ordinary doubles, and one is the singleton by their separation. Thus all five are in the main component again. For \(12+2\) or \(12+1+1\), \(j\ge6\) gives at least four in the main component, while \(j=5\) gives both ordinary doubles, at least one outside, and again at least four internal in the main component. For \(11+3\) the small component is necessarily a contact triangle (saturated Harborth). It has at most two supported sites; if \(j\ge6\) this leaves four in the main component, and if \(j=5\) at least one ordinary double occupies an outside slot, also leaving four. All these contradict the walk caps.

In \(10+4\) each component attains its Harborth cap (19 and 5). The small component has at most three supported sites. If \(j\ge7\) the main component contains at least four internal selectors; if \(j=6\) and both ordinary doubles occur, at least one is outside, with the same conclusion. For \(i=6\), \(j=6\) does force both ordinary doubles since \(J\ge8\), so only \(i=5\) remains. The case \(j=5\) gives both ordinary doubles, with at least one outside. In either residual case, if fewer than four internal selectors occur in the main component, the small component contains at least three actual roles: for \(j=5\), one ordinary and at least two internal; for \(j=6\) with at most one ordinary, at least three internal. It therefore contains exactly three originally supported sites and one pin. The main component then has \(B'=6\) supported and four pins. At least 19 contacts are required there. The bounds in §2 give strictly below 19 for \(K\le2,C\le12\), \(K=3,C\le11\), \(K=4,C\le10\), or \(K=5,C\le9\). The only remaining \(K=5,C=10\) is excluded by the same local opposing-apex argument already proved within the component. Thus \(10+4\) is impossible.

## 4. The two seven-site components

In \(7+7\), each component must have 12 contacts. Such a connected component is 2-connected: a cut vertex would split it into induced pieces meeting only at that vertex, totaling eight counted sites between them, and the sum of their two Harborth caps is below 12 for every split into two sizes at least two. Here the pieces may take unions of the components left by deleting the vertex. Hence its outer boundary is a simple polygon of \(\ell\le6\) edges. It has six bounded faces. Their total boundary length in edges is \(24-\ell\), so at least \(\ell\) are triangles (each nontriangle uses at least one more edge than three). If \(\ell\le5\), the area is at least \(\ell\sqrt3 m^2/4\) from those equilateral faces, greater than \(\ell^2m^2/(4\pi)\) since \(\pi\sqrt3>5\), contradicting the planar isoperimetric inequality for outer perimeter \(\ell m\). Thus \(\ell=6\) and all bounded faces are equilateral triangles. The single interior vertex has incident angle \(60^\circ\) from each triangle, hence degree six reaching all other vertices. These are the regular hexagon around its center.

The center is not exposed and cannot be supported. At the six rim vertices a strictly exposing normal for the original isolates must belong to the corresponding open \(60^\circ\) normal sector of this hexagon. All supported normals in one such component fit in one arc shorter than \(120^\circ\), since the component diameter is \(2m\) and \(D+2m<\sqrt3\). This meets at most three of those sectors, so the two components have at most six supported sites altogether, contradicting the original \(B\ge8\).

The strict short-minimum branch is exhausted.

## Reproduction and scope

Run `sha256sum -c 3064.sha256` and `python3 -IB verify.py | diff -u replay.txt -`. The exact rational script checks scalar margins, four-pin arithmetic, all actual component-size contact capacities and the small index assertion. All geometry holds for the original points, not a classification or computed multiplicity on a smaller set. No ten-label restriction or unverified packet is invoked.

[2249]: https://github.com/blakestone-x/math/blob/142b8a38a600782577065ec4c939a86139518692/Erdos-132-convex-lattice/n19-bare-six-vertex-diameter-path-rarity-2249/theorem.md
[2265]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2602]: https://github.com/blakestone-x/math/blob/a396ac9b32f22a9c0dfcaeff4039136c0118790d/Erdos-132-convex-lattice/multiedge-forest-seam-transfer-zero-surplus-2602/theorem.md
[2778]: https://github.com/blakestone-x/math/blob/b744d09d8d0fcc20ed7489d0ebc9488f0fb4f52b/Erdos-132-convex-lattice/strong-minimum-contact-and-p9-2778/theorem.md
[2900]: https://github.com/blakestone-x/math/blob/c3e151c6abeda471e4cb31aa399d1c5aa4e96733/Erdos-132-convex-lattice/all-order-connected-no-cut-short-minimum-2900/theorem.md
[2986]: https://github.com/blakestone-x/math/blob/5743bd141d481ea75b8ddeb38887254fe3d546f5/Erdos-132-convex-lattice/n22-no-cut-retained-nine-ten-strict-minimum-2986/theorem.md
[3047]: https://github.com/blakestone-x/math/blob/64b4ae125275bab076ef079e724b10606b3fc1e3/Erdos-132-convex-lattice/sharp-same-row-selector-separation-3047/theorem.md
[3055]: https://github.com/blakestone-x/math/blob/e10426bede68a52dc9f0df8520f66baa08d2bd78/Erdos-132-convex-lattice/sharp-odd-path-diameter-ratio-3055/theorem.md
