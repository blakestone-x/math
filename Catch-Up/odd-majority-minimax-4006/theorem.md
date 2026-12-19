# Catch-Up on odd boards where one extra card outweighs any weight advantage

This note uses the score-minimax rules of the [consecutive-integer Catch-Up conjecture](https://we-solve.github.io/problems/the-catch-up-optimal-draw-conjecture-for-consecutive-integers/), with finite distinct positive real weights allowed. The mover picks at least once and keeps picking while strictly behind. Equality transfers the turn. Final payoff is the score difference. The opening player makes one pick. See [Isaksen, Ismail, Brams and Nealen (2015)](https://www.nealen.net/papers/catch-up-a-game-in-which-the-lead-alternates-2015.pdf) for the original game; we use the conjecture's stated rules without its alternative rule variants.

**Theorem 1.** Let \(a_1<\cdots<a_{2k+1}\) be the board. If the smallest \(k+1\) sum to more than the largest \(k\), then \(a_1\) is the unique winning opening. Moreover, the exact value can be computed with a two-pick recursion.

**Proof.** For \(0\le j\le k\), let \(D_j\) be the sum of the smallest \(j+1\) minus the sum of the largest \(j\). The latter is zero when \(j=0\). Consecutive differences are \(a_{j+2}-a_{2k+1-j}<0\) for \(j<k\), so \(D_j\ge D_k>0\). At equal card counts \(j\), the deficit \(d\) of the player to move is smaller than every remaining card: after adding any one card their total is that of \(j+1\) cards against \(j\). The residual set \(R\) is odd. Picking \(x\) passes the turn, and is called safe if \(x-d\) is at most each card in \(R\setminus\{x\}\). In particular the smallest card is safe. After a safe move the opponent may pick any \(y\) and must stop, returning initiative at equal counts with deficit \(d+y-x\). With only one card remaining the mover wins by taking it. Induction therefore guarantees the mover a strict win by always choosing safely.

If an unsafe \(x\) is chosen, the opponent can take the two smallest remaining cards \(y,z\). The first satisfies \(y<x-d\), so the opponent still trails and may take \(z\). That second pick gives the opponent one more card and a strict lead \(z-(x-d-y)<z\). If nothing remains, the opponent wins. Otherwise any single card allows the original player to catch up, after which it is the opponent's turn with equal counts. The opponent now wins by safe play. At the initial state \(d=0\) the only safe pick is \(a_1\). The one-card case is immediate.

Write \(F(R,d)\) for the mover's minimax score advantage on eligible equal-count states of the full board. Unsafe choices lose while safe choices win, so none of the former can maximize the score difference. Thus the exact score recursion is
\[
F(\{a\},d)=a-d,\qquad
F(R,d)=\max_{x\in R:\ x\le\min R+d}
   \min_{y\in R\setminus\{x\}}
   F(R\setminus\{x,y\},d+y-x)\quad(|R|\ge3).
\]
For a nonminimal \(x\) the minimum remains after its removal; for the minimal card safety is automatic. Both formulae allow tied scores, and the second keeps the same player's perspective. Under a common translation for which the translated board stays in the strict majority regime and positive, all comparisons and all equal-count deficits in this paired recursion are unchanged, while each terminal advantage translates by the same amount. Hence so does the initial value.

**Theorem 2 (equality boundary).** For \(k\ge2\), the same unique-opening conclusion holds when \(D_k=0\) and
\[
a_{k+3}-a_{k+2}\le a_2-a_1 .
\]
In particular, for integer shifts on \(a_i=M+i\), the conclusion holds whenever \(k\ge2\) and \(M\ge k^2-1\).

**Proof.** All \(D_j\) with \(j<k\) are strictly positive. A \(k+1\) against \(k\) split is always nonlosing for the majority holder; equality can only occur when that player holds precisely the smallest \(k+1\) cards. In the strict proof, every equal-count state with at least three remaining still has deficit strictly below every remaining card. Thus the safe strategy and the two-smallest reply still force a majority. A tie after the very last pick, whether single or the second of a pair, does not alter who got that majority.

Call the \(k\) largest cards upper. After opening \(a_1\), if the first reply \(y\) is not upper then equality is already impossible for the first player's eventual majority. If \(y\) is upper, take \(z\) equal to the smallest upper card other than \(y\). At that time the minimum is \(a_2\). We have \(z-y\le a_2-a_1\): when \(y\) is the smallest upper card this is the gap hypothesis, and otherwise \(z<y\). The pick is safe and gives the first player an upper card, so equality is again impossible. Finish with safe choices.

After an opening \(x\ne a_1\) in the lower group, the second player can steal the majority by the two-smallest reply. Since the first player already holds a lower card, the second player's majority cannot be exactly the whole lower group. If \(x\) is upper, the second player first takes \(a_1\), stays behind, then takes the smallest upper card \(z\) other than \(x\). By \(D_1>0\) the resulting lead \(a_1+z-x\) is positive, and by the gap condition it is at most \(a_2\). Every remaining card is at least \(a_2\), so the first player must pass after one pick. At equal counts the second player proceeds safely and already owns an upper card, prohibiting equality.

For \(a_i=M+i\), \(D_k=M+1-k^2\) and the two gaps are both one, giving the claim. For \(k=1,M=0\) the exact opening values on \(\{1,2,3\}\) are \(0,-2,0\).

Without the boundary gap assumption the conclusion can fail: on \(\{5,6,7,8,10\}\) the majority margin is zero and the exact opening values are \(0,-4,-2,0,-4\). The first player cannot force a strict win.

**Verification and scope.** Run `node check.cjs` to compare the exact one-pick minimax recurrence with the paired recursion on 360 strict-regime boards, also checking translations, 120 equality-boundary boards with the gap assumption, and consecutive boundary shifts through 15 cards. The proof, not the finite replay, gives the infinite families. No least shift is asserted. In particular the theorems do not resolve the unshifted consecutive-integer conjecture. This is a dense-board companion to the [Fibonacci and dominant-jump classification](../fibonacci-dominating-complete-outcomes-4004/theorem.md), not an external peer review or a priority claim. A targeted search for the card-count criterion did not identify an exact match.
