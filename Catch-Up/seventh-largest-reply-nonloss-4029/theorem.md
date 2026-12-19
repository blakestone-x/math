# The seventh-largest reply after opening 1 never forces a loss in Catch-Up

**Theorem.** On the ordinary consecutive board \(\{1,\ldots,N\}\) for every integer \(N\ge8\), if the first player opens with \(1\) and the second replies \(N-6\), the first player can avoid a loss. Equivalently the state on \([2,N]\setminus\{N-6\}\) at deficit \(N-7\) is nonlosing. No parity or smaller-board outcome assumption is needed. This is a single reply family, not a proof of the initial draw conjecture.

Use the [original score-minimax convention](https://we-solve.github.io/problems/the-catch-up-optimal-draw-conjecture-for-consecutive-integers/), including that a turn ends upon catching up exactly. Exact-sum exchange and the reserve and midpoint ideas are from [Cowgill and collaborators](https://github.com/bocowgill-collaborations/catch-up-research/blob/main/results/lower-ray-endpoints.md); the proof below gives the needed arguments directly. The maintained endpoint list covers through fifth-largest in its stated scope, and [4026](../sixth-largest-reply-nonloss-4026/theorem.md) treats sixth-largest. No Lean port or priority claim is made.

Here a state is *losing* if the mover's optimal score difference is negative. A player who is winning can force a strictly positive score difference from a state. When a winning or losing continuation is deduced after a pick, the sign is always from the new mover's perspective.

## The three reductions

1. **Exact-sum exclusion.** If an available positive block \(A\) sums to the deficit \(d\), a losing state has a losing child with deficit \(w\) on \(S\setminus(A\cup\{w\})\) for some \(w>\max A\). Taking \(A\) ties, so if the original mover loses, the rival must have a winning opening \(w\) from the tied board. The following state then loses. If \(w< c=\max A\), the original mover could instead take all of \(A\setminus\{c\}\), then \(w\), then \(c\), transferring that same losing state to the rival because the final lead is \(w\). All prefixes before \(c\) stay strictly behind. Distinctness excludes \(w=c\). Thus nonloss of every larger child proves parent nonloss.
2. **Reserve exchange.** Suppose the prior losing state is \((C,d)\), and at the actual board the rival begins a turn on \(C\cup\{r\}\) at deficit \(a>0\), with \(r+a=d\) and \(r\notin C\). For any completed rival turn \(Y\subset C\) of sum \(s\ne d\), taking the reserve \(r\) is a winning reply. If \(s<d\), the same \(Y\) could be taken in the losing state \((C,d)\) while staying behind, so \((C\setminus Y,d-s)\) loses. In the actual game \(r\) catches and passes exactly that state to the rival. If \(s>d\), the same \(Y\) is legal as a completed turn at deficit \(d\) (all prefixes before its last pick were below \(a<d\)). Thus the resulting state \((C\setminus Y,s-d)\) is winning for the next mover. In the actual game the reserve does not catch, and leaves this winning state to the same player. These arguments allow exhaustion with the terminal state value specified by the rules.
3. **Midpoint.** If \((C,d_2)\) is losing and an available block of sum \(h=(d_1+d_2)/2\), \(d_1<d_2\), can legally catch at its last card from deficit \(d_1\), then the mover at deficit \(d_1\) can win. At deficit \(d_2\) the block does not catch, so the remaining state at deficit \(d_2-h\) is losing. At \(d_1\) the block passes that state to the rival since \(h-d_1=d_2-h\).

## The uniform argument

Set \(m=N-8\), and first suppose \(m\ge23\). After the opening and seventh-largest reply, the first player can tie with \(m+1=N-7\). By exact-sum exclusion applied to the original state with this singleton block, it is enough to prove nonloss of the six states after a rival opening \(m+w\), \(w=3,4,5,6,7,8\), on
\[
  ([2,m]\cup\{m+3,m+4,m+5,m+6,m+7,m+8\})\setminus\{m+w\},
  \qquad\text{deficit }m+w .
\]
Five of these states, \(w=3,5,6,7,8\), have purely exact-sum forests of sizes \(155,114,36,7,4\), respectively.

At the remaining \(w=4\) state, put \(S=[2,m]\cup\{m+3,m+5,m+6,m+7,m+8\}\). If it loses, exact-sum exclusion on the alternative block \(\{4,m\}\) implies a losing child among \(m+3,m+5,m+6,m+7,m+8\). Four deeper forests, with sizes \(38,12,5,23\), exclude the children \(m+5,m+6,m+7,m+8\). Hence
\[
(C,m+3) \text{ loses},\qquad C=S\setminus\{4,m,m+3\}.
\]
Instead take \(m+3\) then \(4\) at deficit \(m+4\). This is a legal turn and gives the rival the board \(C\cup\{m\}\) at deficit \(3\). The rival cannot exhaust all cards without catching. Any full rival turn is either a singleton of size at least \(3\) or starts with \(2\) and has exactly one more pick. A turn avoiding the reserve \(m\) cannot sum to \(m+3\): the singleton \(m+3\) is absent, and the second card in a turn starting with \(2\) would have to be \(m+1\), also absent. So the reserve exchange with \(r=m\), \(a=3\), \(d=m+3\) covers every turn avoiding the reserve.

If the rival takes \(m\) outright, the first player is at deficit \(m-3\) on \(C\), and the midpoint block \(2,m-2\) sums to \(m\). It catches on its second pick. If the rival takes \(2\) then \(m\), the first player's deficit is \(m-1\) on \(C\setminus\{2\}\). The losing state \((C,m+3)\) also gives a losing state on \(C\setminus\{2\}\) at deficit \(m+1\), by taking \(2\) without catching. The midpoint block \(3,m-3\) applies there. These are all possibilities; each contradicts loss at \(w=4\).

## Exact certificates and remaining finite sizes

The [standalone verifier](check.cjs) embeds the nine forests and validates each one recursively. A node records a high counter \(m+c\), a subset of small counters in \([2,15]\), and one child for every available offset larger than \(c\). The high offsets are drawn from \(\{-7,-6,\ldots,0,3,\ldots,8\}\). For \(m\ge23\) all fixed small counters are strictly below the high band, and every omitted counter in the actual interval \([2,m]\) is strictly below the band too. Thus the block checks are exact identities in \(m\) and no larger child is omitted. At the deeper roots the deletions of \(4\), \(m\), and the chosen opening are included. Exact forest counts are asserted to make reproduction straightforward; neither the failed \(w=4\) search nor a search over only part of its possible turns is used as evidence.

The remaining sizes \(8\le N\le30\) are resolved by the ordinary exact one-pick minimax recursion, using thresholds \(0,1\). At exhaustion the score difference is \(-d\); when \(x<d\), continue with deficit \(d-x\), and otherwise pass to the successor with deficit \(x-d\), negating the threshold test at \(1-t\) because the scores are integers. The verifier checks nonloss at each of these sizes. The largest finite run used over 12 million memoized states, so a Node runtime with room for a large heap is needed. Run `node --max-old-space-size=4096 check.cjs` for the full certificate or `node check.cjs --affine-only` for just the symbolic part.

The symbolic forests were independently regenerated from the exact-sum recursion, reproducing all nine node counts. A separate cold pass reconstructed both midpoint replies and the reserve exchange and reran the finite range from the original scoring rules. In particular the isolated upper continuation at N=9 is losing but the seventh reply itself is nonlosing; the uniform argument is not being used at that size.
