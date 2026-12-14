# The two maximum pin-and-omission rosters on a retained P8 (2894)

Let \(S\) consist of 21 distinct planar sites. Normalize the largest two realized distances to \(D>1\) and one, and call a realized distance rare if it occurs on at most 21 unordered pairs. Suppose the original diameter graph apart from isolates is one tree, with retained extreme-mate path \(P_0,\ldots,P_7\). Only strictly intermediate original fan mates (true leaves) are suppressed to describe the retained path. Let \(u\) count those original leaves and \(i\) count original diameter-isolates without a unit partner (pins). Suppose no original unit pair joins diameter-isolates.

**Theorem.** In either of the original rosters \((u,i)=(1,4)\) and \((u,i)=(2,3)\), the original set has two distinct rare distances.

The proof covers all minima in these two rosters only. It makes no assertion for another pin count, another omission count, another retained order, or general order 21.

## 1. The literal original marks and selections

Let \(m\) be the minimum and \(w=\sqrt{D^2-1/4}-\sqrt3/2\). If \(m\le w/\sqrt2\), apply [2780][small] to the original no-cut retained-eight set. Otherwise assume failure. The original common-minimum result [2793][normal] gives exactly ten realized lengths, every nondiameter rank rich with at least 22 pairs, and every selected seam of common displacement \(q=m>1/13\).

By the original cost and incidence description in [2265 §§1–2][word] and [2793 §1][normal], the number \(e\) of original active unit marks is at most seven, with five original switches and two closing legs. There are \(13-u-i=8\) original supported isolates in either roster. The number \(J\) of actual doubles is at most seven: at most five of the six internal selections by the original common-\(q\) four-run exclusion [2835][four], and at most two ordinary junctions. Since there are no cuts,
\[
                       22\le\mu(1)=e+8+J .
\]
Thus every one of the seven original active marks is present, and there are five internal selections plus both ordinary doubles. The lone unselected internal pivot must be 3 or 4; otherwise there would be a selected run of four among the six pivots. Reverse path order to take it at 3. All this uses original unit contacts, not the graph of the retained set with the other vertices deleted.

Call a retained turn group **split** when it contains multiple raw half-turns because a true fan leaf was omitted, and a **singleton** otherwise. The positive full-group half-turn at each selected pivot is the same \(a\): the near-displacement function is strictly increasing in its actual extreme-mate span at fixed \(D\). The original switch between consecutive groups uses the last raw half-turn of the first group and the first raw half-turn of the second; all these switches are unit here. If the adjacent raw half-turns are \(x,y\), the unit equality is
\[
                      8D^2\sin x\sin y\cos(x+y)=D^2-1 .
\]
Each lies in \((0,\pi/6)\) since the true full retained mate span is below one and \(D>1\). Both partial derivatives are strictly positive on that range, so the equality swaps the two values by its unique complementary involution (when defined), as in [2832 §2][method]. A block of consecutive singletons alternates its two complementary values. If selected singleton pivots in a block occupy both parities, the complementary values coincide at \(a\); every singleton in that block is \(a\), and the neighboring raw half-turn of any adjacent split is also \(a\). Such a split cannot itself be selected: its full sum strictly exceeds this positive raw half-turn.

## 2. Exhaust the original split geometry

**One split group.** It may contain one or two omissions. If selected, there would be four selected singletons. The two singleton blocks on its sides contain five pivots in total. If neither block has both selected parities they can contain at most three selected pivots, since \(\lceil l/2\rceil+\lceil r/2\rceil=3\) for \(l+r=5\). A block with both selected parities contradicts the selected split as just explained. Thus the split is the unselected pivot 3. All five singletons are selected and equal to \(a\); the adjacent selected pair at positions 1 and 2 shows \(a\) is fixed under the involution, so both boundary raw angles of the split are \(a\). The original retained full-group half-turn vector is
\[
                           (a,a,\delta,a,a,a),\qquad \delta\ge2a .
\]
Equality occurs for one omission; the additional middle raw half-turn is positive for two omissions.

**Two split groups.** Each contains exactly one omitted leaf. If only one is selected, all four singleton pivots are selected. Some two are adjacent (four vertices in at most three singleton blocks), so \(a\) is fixed. The selected split cannot touch a selected singleton. With only one other split this would require it to be at a terminal position adjacent to the unselected split; the terminal neighboring position is 2 or 5, not the actual unselected pivot 3. This is impossible.

Suppose both splits are selected. If two selected singletons are adjacent, \(a\) again is fixed, and a split cannot touch a selected singleton. An interior cluster of adjacent split positions would have two distinct singleton neighbors; both would have to be the only unselected singleton, which is impossible. Two terminal clusters would have two distinct singleton neighbors as well. The remaining possibility is the terminal cluster of split positions \(\{1,2\}\), since its sole singleton neighbor is the unselected pivot 3 (the terminal cluster at the other end would have neighbor 4). But the actual switch between unselected singleton 3 and selected singleton 4 with \(a\) fixed forces the half-turn at 3 also to be \(a\). Thus a raw half-turn of selected split 2 is \(a\), again impossible.

Therefore the three selected singletons contain no adjacent pair. On the left of the unselected pivot 3 they can occupy at most one of \(1,2\), and on its right only \(\{4,6\}\) can pay two. The two remaining literal possibilities are:
* selected singletons \(\{2,4,6\}\), selected splits \(\{1,5\}\);
* selected singletons \(\{1,4,6\}\), selected splits \(\{2,5\}\).

Write \(b\) for the complement of \(a\). Since split 5 is bordered by singleton pivots 4 and 6 at \(a\), both its original raw half-turns are \(b\), and \(a=2b\). Unselected singleton 3 is adjacent to selected singleton 4, so it has half-turn \(b\). In the second possibility the two original raw half-turns of split 2 are then \(b\) and \(a\), from neighboring singleton pivots 1 and 3 respectively. Their sum exceeds \(a\), impossible. The first possibility leaves exactly the original full-turn word above with \(\delta=b\) and \(a=2b\).

## 3. The two actual closing legs cannot both be unit

Orient the original retained diameter directions as \(V_k=(-1)^k(P_{k+1}-P_k)/D\) with \(V_0=1\), positively swept before the end of the original forward half-period. Put \(x=e^{2\mathrm i a}\) and \(y=e^{2\mathrm i\delta}\). The remaining ordered word gives
\[
      (V_0,\ldots,V_6)=(1,x,x^2,x^2y,x^3y,x^4y,x^5y).
\]
The two actual closing legs \(P_0P_6\) and \(P_1P_7\), divided by \(D\) and oriented along the indicated path direction, are
\[
        L_e=(1-x)(1+x^3y)+x^2(1-y),\qquad
        L_o=(x-1)(x+x^2y+x^4y).
\]
These identities are sums of the original successive retained diameter vectors; no extra mark is inferred from a suppressed mate. Since \(x\ne1\), equality of their magnitudes requires equality of the factors after division by \(1-x\) and \(x-1\). For the even leg the resulting magnitude is
\[
                 E(\delta)=2\cos(3a+\delta)+\frac{\sin\delta}{\sin a};
\]
indeed the complex factor is \(e^{\mathrm i(3a+\delta)} E(\delta)\). It is positive because \(5a+\delta<\pi/2\) by the true forward half-period. For the odd leg the factor is \(O=x+x^2y+x^4y\).

If \(\delta\ge2a\), then \(a<\pi/14\). On \(2a\le t\le\delta\), \(\cos t>\sin(5a)>\sin(3a)>2\sin a\), since \(5a<\pi/2\) and \(a<\pi/6\). Thus \(E'(t)=-2\sin(3a+t)+\cos t/\sin a>0\). Moreover,
\[
 \begin{split}
      E(2a)&=2\cos(5a)+2\cos a=4\cos(3a)\cos(2a)
              >1+2\cos(2a),\\
      |O|&\le 1+2\cos(2a).
 \end{split}
\]
For the strict inequality, \(\pi/14<11/49\) gives \(\cos(2a)>.9008,\ \cos(3a)>.7816\); the exact product \(2(.9008)(2(.7816)-1)>1\) suffices. The two cosines are bounded below by the alternating Taylor polynomial through degree six at the corresponding rational upper angles. This contradicts equality of the closing magnitudes.

For the exceptional two-split word, put \(t=e^{2\mathrm i b}\), so \(a=2b,\ \delta=b,\ x=t^2,\ y=t\). Now \(11b<\pi/2\). The odd factor is \(O=t^2+t^5+t^9\) and its real projection along \(t^5\) is \(1+\cos(6b)+\cos(8b)=1+2\cos(7b)\cos b\). The even magnitude is \(E(b)=2\cos(7b)+1/(2\cos b)\). The projection minus \(E(b)\) is
\[
                    1-\frac{1}{2\cos b}-2\cos(7b)(1-\cos b)>0
\]
because \(\cos b>.98\), which follows from \(b<\pi/22<1/6\) and \(1-b^2/2\le\cos b\). In fact the displayed difference is bounded below by \(2\cos b-1-1/(2\cos b)\), positive at \(.98\) and increasing. Thus \(|O|>E(b)\), the opposite strict inequality but the same contradiction to the two actual unit marks.

The proof is analytic. [verify.py](verify.py) reproduces the exact unit/selection and exceptional parity lists and rational trigonometric guards, not an interval search or numerical root test.

    sha256sum -c 2894.sha256
    python3 -IB verify.py | diff -u replay.txt -

[small]: https://github.com/blakestone-x/math/blob/952335c6ca00a93f5e2d7a2d666d965c8c22f276/Erdos-132-convex-lattice/retained-p8-no-cut-small-minimum-2780/theorem.md
[normal]: https://github.com/blakestone-x/math/blob/b1fb7a55243b636c58522271b1115691ac9feabb/Erdos-132-convex-lattice/connected-short-rank-band-2793/theorem.md
[word]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[four]: https://github.com/blakestone-x/math/blob/7d9ad96abf334997b3dcfe7ca163d3053887ac63/Erdos-132-convex-lattice/four-seam-run-sharp-fourteen-synthesis-2835/theorem.md
[method]: https://github.com/blakestone-x/math/blob/073b39ab8612faa8204886a46186bca286defa75/Erdos-132-convex-lattice/n21-bare-p8-no-cut-2832/theorem.md
