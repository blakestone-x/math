# Catch-Up: preserving an equal split can forbid every nonlosing move

Use the [standard score-minimax rules](https://we-solve.github.io/problems/the-catch-up-optimal-draw-conjecture-for-consecutive-integers/). A state allows an equal split if its remaining cards can be divided between the two players to make their final scores equal, without considering turn legality. A next pick preserves an equal split if at least one such division assigns that card to the current actor. Say an actor has a feasible action if the next pick preserves an equal split in this sense.

**Theorem.** For every \(N\ge11\) with \(N\equiv0,3\pmod4\), on the ordinary board \(\{1,\ldots,N\}\) there exists a play starting with 1, reaching a turn boundary with a possible equal split and at which every feasible action is strictly losing, whereas at least one infeasible action is strictly winning. The reachable histories are not claimed forceable or optimal. In particular, this does not decide the initial minimax draw conjecture; it refutes a universal local nonloss rule based on preserving mere equal-split feasibility.

## Exact boundary states

For \(N=11\), take the legal moves \(1,3,4,7,10\). Each passes the turn. The scores after them in first-player/second-player order are \((1,0),(1,3),(5,3),(5,10),(15,10)\). The second player is next and trails by 5. Her target for equality is \(33-10=23\); the only subset of the remainder with sum 23 is \(\{6,8,9\}\).

For \(N=12\), take the legal moves \(1,3,10,5,6,4\), with the second player making the fourth and fifth picks in the same turn. The successive scores are \((1,0),(1,3),(11,3),(11,8),(11,14),(15,14)\). The second player is next and trails by 1. Her target for equality is \(39-14=25\); the only subset of the remainder with sum 25 is \(\{2,11,12\}\).

The action values are final score differences from the current player's perspective, fixing the next pick before reverting to optimal play:

| \(N\) | Cards in increasing order | Exact action values in that order | Equal-split preserving picks |
|---|---|---|---|
| 11 | \(2,5,6,8,9,11\) | \(+2,-2,-2,-2,-2,-2\) | \(6,8,9\) |
| 12 | \(2,7,8,9,11,12\) | \(-4,+2,+2,-4,-4,-4\) | \(2,11,12\) |

For finite verification, at state \((R,d)\) the exact score value is \(V(\varnothing,d)=-d\), and the value of a pick \(x\) is \(V(R\setminus\{x\},d-x)\) if \(x<d\), else \(-V(R\setminus\{x\},x-d)\); maximize over all picks. To independently check by complete turn subsets, a singleton \(\{x\}\) is a legal completed turn if \(x\ge d\). A set \(X\) of at least two cards with sum \(s\) is a legal completed turn iff \(s\ge d\) and \(s-\max X<d\): the necessity applies to the actual last pick, and sufficiency follows by putting the largest card last, since positive preceding prefixes are all at most \(s-\max X\). If the entire board sums to less than \(d\), exhaustion gives score difference \(\sum R-d\). Both recurrences, the entire equal-split subset lists, and the legal paths are checked by the companion stand-alone JavaScript certificate; no search in \(N\) is used in the infinite statement.

## Lifting to all larger sizes in the same residue class

Start with 1. The second player trails by 1. Partition the cards above the relevant base size (11 or 12) into consecutive four-blocks. For each block \((a,a+1,a+2,a+3)\), select \(a,a+1,a+3,a+2\), beginning with the second player. The successive mover leads are \(a-1,2,a+1,1\), all strictly positive. These picks add \(2a+3\) to each player's score, and the second player is next and still trails by 1. Exactly the base remainder then remains, and the remaining base path reaches its stated six-card position. A common addition to both scores changes neither the attainable equal-split subsets nor the payoff and legality. Consequently the table certifies ordinary boards of every asserted size. It does not imply that either initial player can force these histories.

Independent cold audit replayed the original two-score minimax rules, subset targets, and legal padding separately. See [replay](check.cjs); run `node check.cjs`.
