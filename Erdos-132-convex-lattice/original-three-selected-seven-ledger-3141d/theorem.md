# The three-selection ledger and the complete retained seven-path at orders 23 and 24 (3141 D)

**Abstract.** The original unit ledger forces a short dichotomy. After the pin-free case, either the number of marked switches covers three plus every suppressed leaf, or both closing legs and both ordinary junctions are present. The former alternatives use the bare and single-split charts, the latter a chart that needs no restriction on suppressed leaves. This gives an order-independent result for exactly three selections and at most eleven distances. Combining with the other selection counts covers every one-tree retained seven-path through order 24.

Let \(S\) be \(n\) distinct planar sites with largest two distinct distances \(D>1\) and one, and minimum \(m\). Write \(\mu(l)\) for the multiplicity of a realized distance among unordered pairs. A rare length has \(\mu(l)\le n\), and a failure has fewer than two distinct rare lengths. The original diameter graph apart from isolated vertices is one tree. Its vertices are active. Suppress only the true leaves strictly intermediate in each original diameter fan, retaining both extreme mates. Suppose the retained path is \(P_0,\ldots,P_6\), in path order.

An actual selection at a pivot means a diameter-isolate unit from two distinct diameter mates of the pivot. Its displacement is its distance to the pivot. Write \(b\) for the number of such selected pivots, not including ordinary junctions. All counts and contacts below use original sites.

**Theorem.** If \(b=3\) and there are at most eleven distinct distances, there are two distinct rare lengths. No order bound, minimum condition, pin count or restriction on unit pairs among isolates is assumed.

**Corollary.** If \(n\le24\), including orders 23 and 24, there are two distinct rare lengths for this entire diameter-tree class, without any condition on the number of selections or on the number of distances. This is not a result for a seven-cycle, an arbitrary path inside a larger tree, several diameter components or all planar sets.

## 1. Original sites and displacements

Suppose the theorem fails. The diameter is rare, so \(\mu(1)\ge n+1\) and every smaller distance is rich as well. Consecutive distance ratios in increasing order are at most two by [1319][1319]. The order-free **theorem** in [3128][3128] applies to exactly this original tree. If \(m<D-1\), it would require at least nineteen lengths or all five pivots selected, both excluded. Hence \(m>D-1\) and all three selections are at displacement \(m\). In particular equality \(m=D-1\) is not a remaining case.

Let \(u\) count suppressed leaves and \(i\) count pins, that is, diameter-isolates without a unit partner anywhere. A cut is an actual unit pair of diameter-isolates. The active count is \(7+u\). By the original support geometry in [2265, §§1–2][2265] and [2946, §1][2946], a selecting disk covers the entire original fan, so its tight supports are exactly \(P_{j-1},P_{j+1}\) for a selected pivot \(P_j\). The selecting isolate is unique and distinct pivots have distinct selectors. Each isolate has at most two active supports, and the only other support pairs giving two active supports are the ordinary pairs \(P_0,P_5\) and \(P_6,P_1\), each with at most one isolate. No pin can fill any of these roles.

Write \(A\) for the number of marked switches, \(0\le A\le4\). At each internal diameter edge \(P_jP_{j+1}\), \(1\le j\le4\), use the free ends of its immediately adjacent original spokes on either side. A mark means that actual pair is unit. In the bare case these are \(P_{j-1}P_{j+2}\). With suppressed leaves a switch may use a suppressed spoke, **not** a retained lag-three chord. The other possible active unit slots are the two closing legs \(P_0P_6,P_1P_5\).

If \(i=0\) and \(u\le2\), every isolate has a unit partner, possibly another isolate. Every original pivot has at most three true diameter-leaf mates: at most one retained neighbor can be a true leaf, and there are at most two suppressed leaves altogether. At least one of the three selected pivots is noncentral. The second hypothesis of [2942][2942] applies with its actual displacement \(m\), making the minimum rare, a contradiction. We retain the possibility \(i=0,\ u\ge3\) until the counts below.

## 2. A dichotomy from the unit surplus

We show that, after the preceding pin-free exclusion, either
\[
 \boxed{A\ge3+u}
 \quad\text{or}\quad
 \boxed{\text{both closing legs are unit and both ordinary junctions are actual isolates}.}       \tag{1}
\]

**No cut.** Write \(L\) for the number of unit closing legs and \(t\) for the number of actual ordinary junctions. Each is in \(\{0,1,2\}\). Since there is no cut, exactly \(n-7-u-i\) isolates have an active support, of which exactly \(3+t\) have two. The original identity of [3128, §1][3128] becomes
\[
 n+1\le\mu(1)=A+L+(n-7-u-i)+(3+t),\qquad A+L+t\ge5+u+i .
\]
Thus \(u+i\le3\). If \(L=t=2\) we have the second outcome. Otherwise \(L+t\le3\), so \(A\ge2+u+i\). Then \(u+i\le2\) since \(A\le4\), and the pin-free exclusion gives \(i\ge1\). Hence \(A\ge3+u\). In particular \(u=3,i=0\) can only reach the second outcome; no leaf bound of 2942 is being used there.

**With a cut.** Use [1960, identity (1)][1960] in the original one-tree form of [2946, §1][2946]. The unique ordinary jump is occupied. Let \(g\ge1\) count components of the cut graph on its incident isolates, and let \(k_C\ge0\) count unused outer-arm slots at that occupied jump. The straight-step defect is \(u\), since each original fan of degree \(d\ge2\) contributes \(d-2\) strictly intermediate mates. The total unused-slot count is \(k=4-A+k_C\): the occupied jump leaves no active closing-leg slots.

Let \(j_E\) count isolates with two active supports and no incident cut. As in [2946][2946], \(j_E\le3\). Indeed, an actual cut line separates the endpoints of either ordinary support pair. The two unit edges from a noncut double at an ordinary pair would both have to cross that cut, putting both supports on the opposite side from the same site. Thus every counted double is an actual internal selector, even if other selectors are cut endpoints and not counted. Now
\[
      1\le\mu(1)-n=j_E+1-g-i-u-k,
      \qquad g+i+u+k\le j_E\le3 .
\]
Therefore \(u+i\le2\), forcing \(i\ge1\) by the pin-free exclusion. Since \(g\ge1\), we have \(4-A\le k\le1-u\), which is the first outcome. This did not assume the cut graph is connected or a matching.

## 3. Exhaustion

In either outcome all three selected pivots carry distinct original selecting isolates at displacement \(m\), and the original palette satisfies the ratio bound.

* If \(A\ge3+u\) then \(u\le1\). At \(u=0\) the tree is the bare seven-path with at least three marked switches. [3141 B][3141B] gives at least twelve distances or exactly eleven with \(n\le16\). The latter cannot be a failure: six diameter pairs and ten rich lengths would require \(6+10(n+1)\le\binom n2\), hence \(n\ge23\).
* At \(u=1\) in the first outcome, all four **original** switches are marked and exactly one fan has one suppressed leaf. [3141 A][3141A] applies at any of the five pivots and gives at least twelve distances.
* In the second outcome the two specified ordinary isolates are distinct from each other and from the three selectors by their different active support pairs. The two closing legs are actual unit distances. [3141 C][3141C] requires neither a mark pattern nor a restriction on the suppressed leaves. It gives at least twelve distances.

Each possibility contradicts the hypotheses of a failure. This proves the theorem. \(\square\)

## 4. Finite-order synthesis

Suppose \(n\le24\) and this one-tree retained seven-path is a failure. Because the diameter has at least six pairs and every lower length is rich, twelve lengths would require \(6+11(n+1)>\binom n2\) pairs. There are at most eleven lengths.

| Actual selected pivot count | Exclusion |
|---|---|
| \(0,1\) | [3132][3132], including its cited zero-selection case. |
| \(2\) | [3137, two-selection corollary][3137], including cases with cuts. |
| \(3\) | The theorem above. |
| \(4,5\) | [3128, order-at-most-24 corollary][3128] gives common displacement \(m\). Choose four. The retained path is induced and the selecting sites remain original diameter-isolates. [3131][3131] with the ratio bound of [1319][1319] gives at least twelve lengths. |

These are all possibilities. The last row uses the **order bound**, unlike the three-selection theorem itself. No all-order conclusion for unrestricted selection count is inferred here. \(\square\)

**Ledger cross-check.** The [short checker](verify.py) counts aggregate nonnegative integer tuples meeting the displayed surplus inequalities, not geometric realizations. The bounds \(u,i\le3,\ A\le4,\ L,t\le2\), or \(g,j_E,k_C\le3\) with \(g\ge1\) in the cut case, follow from those same inequalities and definitions. It routes the pin-free test first, then both closings and both ordinary junctions in the no-cut case, then the switch-count alternatives.

| Ledger | Tuples | Pin-free | A | B | C |
|---|---:|---:|---:|---:|---:|
| No cut | 54 | 32 | 2 | 9 | 11 |
| Cut | 28 | 21 | 1 | 6 | 0 |

Run `python3 -IB verify.py | cmp - replay.txt` for the [transcript](replay.txt). This check supplements the inequalities; it does not replace the separate geometric certificates. See the [pinned antecedents](antecedents.tsv).

[1319]: https://github.com/blakestone-x/math/blob/679e446f12ad18f83039a92e270f0a33454f5549/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[1960]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[2265]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2942]: https://github.com/blakestone-x/math/blob/2a082ee200de011904d69098308e9e36b9e30ad5/Erdos-132-convex-lattice/original-pinfree-retained-seven-2942/theorem.md
[2946]: https://github.com/blakestone-x/math/blob/2a082ee200de011904d69098308e9e36b9e30ad5/Erdos-132-convex-lattice/all-order-connected-selected-minimum-transfer-2946/theorem.md
[3128]: https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Erdos-132-convex-lattice/connected-seven-selected-common-minimum-3128/theorem.md
[3131]: https://github.com/blakestone-x/math/blob/fe91fda3145a75955ace8d71a31ff82082090cef/Erdos-132-convex-lattice/seven-four-common-selection-rank-gap-3131/theorem.md
[3132]: https://github.com/blakestone-x/math/blob/c20cfbcc064bccdd1435dbf530fb44ca61c6793b/Erdos-132-convex-lattice/connected-seven-single-selected-pivot-3132/theorem.md
[3137]: https://github.com/blakestone-x/math/blob/727253ca8a19b6ce4d0bff5948b39ba898f409ef/Erdos-132-convex-lattice/connected-seven-complementary-two-selectors-3137/theorem.md
[3141A]: https://github.com/blakestone-x/math/blob/f7f255890ababbba4d8871c0acb5c1f028742910/Erdos-132-convex-lattice/three-minimum-selected-single-terminal-split-3141a/theorem.md
[3141B]: https://github.com/blakestone-x/math/blob/5baefc31931ff69673389c86d7047f21cceb8adc/Erdos-132-convex-lattice/three-minimum-selections-bare-seven-completion-3141b/theorem.md
[3141C]: https://github.com/blakestone-x/math/blob/b55c036204e6a1425620965f40c3b3eaa3a84d30/Erdos-132-convex-lattice/three-minimum-selections-ordinary-closings-3141c/theorem.md
