# An exact Catch-Up parity law with one surviving high outlier

Use the ordinary rule on a subsequent turn: the trailing player takes distinct available counters until they first meet or overtake the other score. A state below specifies the positive deficit of the player next to act, not the official one-counter opening.

**Theorem.** Let \(p\ge s+1\ge3\) be integers, \(R\) be any \(m\)-element subset of the integer interval \([L,L+W]\), and \(m\ge s+p+1\). Add one counter \(H=pL\). If
\[
 h>pW,\qquad L>h+(s+p)W,
\]
then the value at deficit \(d=sL-h\) on \(R\cup\{H\}\) is a **loss** when \(m-p+s\) is odd and a **win** when it is even. There is no draw. No subset has sum \(d\). In particular replacing \(h\) by \(h-k\) and \(h+k\) for a positive integer \(k\) gives two genuinely losing nearby deficits with no central exact sum whenever \(h-k>pW,\ L>h+k+(s+p)W\) and the losing parity holds.

## Small deficits in an arbitrary low-band subboard

Suppose \(2W<L\) and the deficit is \(0<D<L\). With an odd number of low counters, the current player can force a strict win. With at least two counters, if \(D\le W\), take the least counter \(a\). The other player's deficit \(a-D\) is positive and below the least remaining counter; their singleton \(b>a\) returns deficit \(D+b-a\in(0,2W]\). If \(D>W\), take the largest \(a\); again \(a-D\) is positive and strictly below any remaining counter. Their singleton \(b<a\) returns deficit \(D+b-a\in(0,D)\), since \(a-b\le W<D\). Iterate until the same current player takes the last counter and strictly leads. With an even positive count and \(W<D<L\), the current player instead loses: every first choice \(a\) is a strict singleton and hands over a positive deficit \(a-D<L\) on an odd count. We do not use a parity-only assertion at arbitrary small deficits on even subboards.

## Classification with the outlier

If only low counters are used, at most \(s-1\) contribute at most \((s-1)(L+W)<d\), whereas \(s\) reach at least \(sL>d\). The outlier alone exceeds \(d\). This also proves the assertion about exact subset sums.

First consider a turn that includes the outlier after \(j\) low picks, \(0\le j\le s-1\). Let \(U\in[0,jW]\) be the sum of the \(j\) offsets of these low picks above \(L\). The responder has deficit \((p-s+j)L+h+U\) on a low-only board. Exactly \(q=p-s+j+1\) low picks are forced: \(q-1\) are insufficient because \(h>pW\), and \(q\) suffice because \(h+U<L\). There are enough counters since \(m\ge s+p+1\) and \(j+q\le p+s-1\). The new deficit for the original player is \(L-h-U+V\), with \(0\le V\le qW\). It lies strictly between \(W\) and \(L\) by the two assumptions on \(h,L\). The residual cardinality \(m-j-q=m-p+s-1-2j\) is even exactly for the losing parity in the theorem. The low-band rules therefore assign the asserted value for every such first turn. In particular playing the outlier immediately suffices in the winning parity.

For losing parity it remains to defeat a turn that uses only \(s\) low counters. Its excess is \(D\in[h,h+sW]\). The responder takes the outlier, giving deficit \(pL-D\) back to the first player. Exactly \(p\) lows are forced: \(D+(p-1)W<L\) excludes \(p-1\) lows and \(p\) suffice. The resulting excess lies in \((0,D+pW]\subset(0,L)\). The responder now has \(m-s-p>0\) low counters, which is odd when \(m-p+s\) is odd, and wins by the singleton strategy.

## Scope

This is an actual minimax outcome, including arbitrary holes in the low band; it is not an arithmetic-only construction. Unlike the [old high-translation classifier](https://github.com/blakestone-x/math/commit/a2a84872b5963b6e5ee442fed3d4020f2a02b3b9), the span here is \((p-1)L\) and is not small compared with the minimum. The low-only consecutive classification was independently rediscovered during this work and is already covered by that prior batch. The theorem neither embeds these losing states in the realized [4087 first-pair obstruction](../lower-midpoint-ascent-obstruction-4087/theorem.md) nor settles the [original Catch-Up conjecture](https://mpra.ub.uni-muenchen.de/108784/). The proof was independently reconstructed from the rule, and the optional exact minimax replay (node check.cjs) covers 234 positions, returning 102 wins and 132 losses. No external referee or proof-assistant claim.
