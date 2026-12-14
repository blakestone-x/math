# Induced two-component windows inside a single diameter tree (3029)

Let \(S\) be a finite set of distinct planar sites with greatest two distances \(D>1\) and one, and let \(n=|S|\). A distance is rare if at most \(n\) original unordered pairs realize it. Suppose the original diameter graph apart from isolates is one tree. Suppress only strictly intermediate original true leaf mates to describe the retained path \(P_0,\ldots,P_{r-1}\). Let \(u\) count the omitted leaves, \(i\) the diameter-isolates without any original unit partner (pins), and \(b\) the selected internal pivots. A selected pivot \(k\) has an original diameter-isolate unit from both \(P_{k-1}\) and \(P_{k+1}\). A cut is an actual unit pair of diameter-isolates.

**Theorem.** Suppose \(n\ge21\) and at most ten lengths are realized. In a failure to have two distinct rare distances:

1. \(r\ge11\) is impossible, even with cuts. This is an alternative route to the retained-order conclusion of [2958].
2. At \(r=10\), even with cuts, \(b\le2\). For \(b=2\) one selected pivot is in \(\{1,2,3\}\), the other in \(\{6,7,8\}\).
3. At \(r=10\) without cuts, \(i\ge1\), \(u+i\le2\). In the decorated case \(u\ge1\), necessarily \(u=i=1\), \(b=2\) with the separated positions in part 2, all nine original active unit candidates are marked, both ordinary doubles occur, and the unique omitted leaf is **not** at pivot 3 or 6. All selected displacements equal the original minimum \(m>D-1\), and their spans \(x\) satisfy \(x^2\ge D(D-1)\).
4. At \(r=9\) without cuts, there cannot be omitted true leaves at **both** pivots 3 and 5. A leaf at 3 allows at most one selection among \(4,5,6,7\), and a leaf at 5 allows at most one among \(1,2,3,4\).

At orders 21 and 22 the ten-length assumption is unnecessary for these conclusions. In particular, for original order 22 with \(r=10\) and no cuts, even the bare case is excluded by public prior results, so the saturated one-omission alternatives in part 3 are necessary. This is not their elimination or an unrestricted order-22 result.

## 1. Only transfer local ranks

Consider any induced subgraph of the original diameter graph consisting of a bare path and a disjoint edge, together with original selecting isolates for internal pivots of this smaller path. Require that the two actual neighboring path sites at each such pivot are its two original unit supports. It does **not** matter that the edge was in the same original tree, or that unmeasured diameter mates existed in the original set. The retained path of this measured subset is the literal bare path. Its largest distance is \(D\) and its second largest is exactly one: the unit support pairs remain and no larger nondiameter length can appear. The original selectors remain diameter-isolates with unchanged displacements.

There are two useful obstructions.

* **Eight-path plus edge, one selection of displacement \(q\ge1/13\).** The local part of [3011] forces ten distinct lengths above \(1/5\) on the eight vertices and their selector. Its scale argument gives \(q<.09\). Thus the original set already has at least eleven distinct lengths.
* **Seven-path plus edge, two distinct selections of maximum displacement \(Q\ge1/13\).** The local part of [3018] forces nine distinct lengths above \(2Q\) on the seven vertices and their two selectors. In the original set the tree makes \(D\) rare. In a failure every nondiameter length is rich, i.e. occurs more than \(n\) times. If the original minimum is below \(Q\), it and \(Q\) give two lengths at most \(2Q\). Otherwise \(Q\) is a rich original minimum and its successor is below \(2Q\) by [1319]. Again there must be at least eleven original lengths.

Neither step transfers a rarity assertion or pair quota from the measured subset. Only the existence and values of original lengths are used. This also explains why one may not take an adjacent edge still joined by a diameter to the measured path.

For the original failure considered here, [2689] at \(n=21\) and [2949] at larger orders give an actual selected seam. By [2946, §5][2946] every original selected displacement exceeds \(1/13\). By the original fan and support argument of [2265, §§1–2][2265], **before** the separate weak-gap assumption in its theorem is used, intermediate true leaf mates cannot be unit supports of an isolate. The extreme mates survive and the retained tree is an induced path. The active disk boundary has no triple junction and each selected corner has its own actual site. Thus the selections are at genuine retained pivots and distinct selected pivots have distinct selecting isolates.

## 2. Long paths

For any eleven consecutive path vertices, temporarily numbered 0 through 10, take these induced choices:

| Measured path | Other edge | Usable selected pivots |
|---|---|---|
| \(0,\ldots,7\) | \(9,10\) | \(1,\ldots,6\) |
| \(3,\ldots,10\) | \(0,1\) | \(4,\ldots,9\) |

In either row one original path vertex is skipped between the two components. The usable positions cover every internal pivot of the eleven-vertex block. For \(r\ge11\), any actual selected pivot and its two neighbors fit inside such a block. The eight-path obstruction proves part 1 without applying an order-21 census to another order.

At retained ten use instead:

| Measured path | Other edge | Usable selected pivots |
|---|---|---|
| \(0,\ldots,6\) | \(8,9\) | \(1,\ldots,5\) |
| \(3,\ldots,9\) | \(0,1\) | \(4,\ldots,8\) |

Each usable interval contains at most one selection by the seven-path obstruction. Their union covers all eight pivots, so \(b\le2\). If two occur, neither can be in the overlap \(\{4,5\}\), since that would put both in one interval. This proves part 2.

## 3. The actual no-cut count

Assume now \(r=9\) or \(10\), with no cut. By [2962] the pin-free case is impossible, so \(i\ge1\). Let \(e\le r-1\) count active unit pairs and \(J\le b+2\) actual doubles. The active candidate bound is the original \(r-3\) switches and two closing legs in [2265, §1][2265], **including** any switch between true raw spokes beside a split. The two-support enumeration of [2265, §2][2265] gives at most one double per internal selection and at most two ordinary doubles. Hence the exact original count is
\[
 n+1\le\mu(1)=e+(n-r-u-i)+J,\qquad
              r+1+u+i\le e+J\le r+1+b .
\]
Here we use the unit count, not the later conclusion there under \(m\ge w\). Thus \(u+i\le b\).

At \(r=10\), \(b\le2\). With \(u\ge1\), all inequalities are equalities and \((u,i,b,e,J)=(1,1,2,9,4)\). In particular both original ordinary doubles and all nine actual active unit candidates occur. Write \(w=\sqrt{D^2-1/4}-\sqrt3/2\). The one-pin conclusion of [2962] now gives \(m>w/\sqrt2\) and every selected span satisfies \(x^2\ge D(D-1)\). Therefore [2946] gives the common actual displacement \(m>D-1\).

If the one omitted leaf \(L\) were at pivot 3, measure the actual path
\[
                         L,P_3,P_4,\ldots,P_9
\]
and the edge \(P_0P_1\), leaving out \(P_2\). The leaf has only its original diameter mate \(P_3\), so this is an induced eight-path plus disjoint edge. The selected pivot in \(\{6,7,8\}\) keeps **both** original supports. We do not require a selector at pivot 3 after changing its measured neighbor. The eight-path obstruction applies. The reversed argument at pivot 6 uses \(P_0,\ldots,P_6,L\) and \(P_8P_9\) with the left selection. This proves part 3. The remaining six possible leaf positions and nine selector pairs are necessary roles only, not assertions of realizability.

At \(r=9\), if an omitted leaf \(L\) is at 3 then \(L,P_3,\ldots,P_8\) is a seven-path separated from \(P_0P_1\), with original pivots \(4,\ldots,7\) unaffected. The reversed choice at 5 is \(P_0,\ldots,P_5,L\) with \(P_7P_8\), retaining all supports of pivots \(1,\ldots,4\). Each of the two stated intervals then contains at most one selection. If both omissions occur they cover all pivots, forcing \(b\le2\), contrary to \(b\ge u+i\ge3\). This proves part 4 regardless of additional true leaves.

## 4. Order-specific qualifications and reproduction

At \(n=21,22\) and \(r\ge9\), at least eight diameter pairs and ten further rich lengths would require \(8+10(n+1)>\binom n2\) pairs. Thus a failure here has at most ten lengths automatically. At order 22 the bare retained ten-path with no cuts is covered by [2986] for \(m<D-1\) and [2993] for \(m\ge D-1\), with precisely the original population. No claim at another order is imported from those two results.

Run `sha256sum -c 3029.sha256` and `python3 -IB verify.py | diff -u replay.txt -`. The short checker verifies the induced edge sets, unchanged support roles, masks and saturated ledger. In the decorated ledger the only needed range is \(1\le u,i\le2\) after \(u+i\le b\le2\); the checker includes a larger range. The geometric inputs are the local theorems of [3011] and [3018], not new placement searches.

[1319]: https://github.com/blakestone-x/math/blob/679e446f12ad18f83039a92e270f0a33454f5549/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[2265]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2689]: https://github.com/blakestone-x/math/blob/9734c335a79aefbf5816e050a2e60e42f6da9ca7/Erdos-132-convex-lattice/twentyone-one-two-components-no-seam-2689/theorem.md
[2946]: https://github.com/blakestone-x/math/blob/4542eb9ce520bd9e2eaee64645f421f5c3096495/Erdos-132-convex-lattice/all-order-connected-selected-minimum-transfer-2946/theorem.md
[2949]: https://github.com/blakestone-x/math/blob/585a942ac7d5a92ca35e6b0deb41fb8307b18a1c/Erdos-132-convex-lattice/beyond-order-21-original-seam-presence-2949/theorem.md
[2958]: https://github.com/blakestone-x/math/blob/f7d289bb51d83aec99c48e0d8a3634a9faf61c0d/Erdos-132-convex-lattice/order-free-connected-retained-eleven-2958/theorem.md
[2962]: https://github.com/blakestone-x/math/blob/3b3a3c0655ca99f5d10a1cbdeb39533175ba73b2/Erdos-132-convex-lattice/order-free-connected-pin-free-one-pin-2962/theorem.md
[2986]: https://github.com/blakestone-x/math/blob/5743bd141d481ea75b8ddeb38887254fe3d546f5/Erdos-132-convex-lattice/n22-no-cut-retained-nine-ten-strict-minimum-2986/theorem.md
[2993]: https://github.com/blakestone-x/math/blob/ec1a3bf0e374c172a0a17c00d76b7bbf8b1895f6/Erdos-132-convex-lattice/n22-bare-p10-no-cut-normal-2993/theorem.md
[3011]: https://github.com/blakestone-x/math/blob/6bf3cebb2dc810cbfaac40ba28cec1d7c208ae9c/Erdos-132-convex-lattice/selected-eight-path-ten-lengths-3011/theorem.md
[3018]: https://github.com/blakestone-x/math/blob/3184284940e0f89587b465041f552dfa1845c44d/Erdos-132-convex-lattice/selected-seven-path-nine-lengths-3018/theorem.md
