# A sharp width condition for the unique Catch-Up opener

Let \(a_1<\cdots<a_n\) be distinct positive real card weights and \(n\ge3\) be odd. We use the [standard score-minimax formulation](https://we-solve.github.io/problems/the-catch-up-optimal-draw-conjecture-for-consecutive-integers/), from [Isaksen, Ismail, Brams and Nealen (2015)](https://www.nealen.net/papers/catch-up-a-game-in-which-the-lead-alternates-2015.pdf): players must pick at least once per turn and continue picking while strictly behind; equality passes the turn. The opening is one pick. Define \(W=a_n-a_1\) and \(g=a_2-a_1\).

**Theorem.** If \(a_1\ge 2W-g\), then \(a_1\) is the unique winning opener, and every other opener loses. In particular \(a_1\ge2W\) is sufficient, and no smaller universal constant times \(W\) is sufficient on all odd distinct boards. On the shifted consecutive board \(M+1,\ldots,M+2k+1\) this guarantees the unique winning move \(M+1\) for integer \(M\ge4k-2\), rather than requiring a quadratic translation as in the [card-count argument](../odd-majority-minimax-4006/theorem.md). One card is immediate.

**Inductive winning strategy.** Consider any state in which the remaining set \(R\) has odd size and the active player's deficit \(d\) is strictly below \(m=\min R\). Equal personal card counts are not needed. At one card the active player wins. Otherwise take the largest \(x\in R\) with \(x\le m+d\). Such a pick exists and ends the turn because \(x\ge m>d\). The opponent catches up with any single \(y\), including when equality occurs. The active player returns with \(R'=R\setminus\{x,y\}\) and \(d'=d+y-x\ge0\).

If \(x=\max R\) then \(d'\le d<\min R'\). Otherwise let \(v\) be the next card after \(x\) in \(R\). Since \(v>m+d\), we have \(d'<v-x+y-m\). If \(x>m\), then \(x\ge a_2\), and
\[
v-x+y-m\le (W-g)+W\le a_1\le\min R'.
\]
If \(x=m\), then \(v\) is the second smallest card of \(R\); since \(y-m\le W\le a_1\le m\), we have \(v-x+y-m\le v\le\min R'\). Thus the invariant continues in all cases, and a smallest opening wins by starting from \(d=0\).

**Why a larger opening loses.** If the first player opens with \(x>a_1\), let the opponent take the two smallest remaining cards \(y=a_1\), then \(z\). After \(y\) the opponent trails; after \(z\) the opponent leads by \(L=z-(x-y)>0\) because \(z>a_1\ge W\ge x-y\). Also \(L<z\). With three cards the game ends there. Otherwise the first player must pass after taking one \(t>z\), and the opponent has an odd set left and deficit
\[
t-L=t-z+x-y<2W-g\le a_1.
\]
For the strict inequality, \(z\ge a_2\), \(t\le a_n\), and \(x-y\le W\). Equality would require both \(t=a_n\) and \(x=a_n\), impossible. The opponent now wins by the same inductive strategy.

**Sharpness of the width coefficient.** For integer \(W\ge5\), let \(a=2W-5\) and take
\[
(a,b,c,d,e)=a+(0,1,2,W-2,W).
\]
These have spread \(W\), minimum-to-spread ratio \(2-5/W\), and \(a+b+c=d+e\). Following opening \(a\), the opponent replies \(d\), leaving deficit \(W-2\). If the first player chooses \(b\) or \(c\), the opponent answers \(e\) and leaves the remaining low card to the first player, forcing a tie. If the first player chooses \(e\), the opponent's deficit is \(a+2\); taking \(b=a+1\) then \(c\) leaves the opponent strictly ahead at termination. The smallest opening therefore is not winning. Taking arbitrarily large \(W\) refutes any putative sufficient universal constant less than 2.

This theorem does not establish a sharp translation for consecutive boards (a separate restricted family), nor solve their unshifted draw conjecture. A targeted search against the original papers and the problem listing found no matching sharp width statement; no priority claim is made. The exact original-game check in `check.cjs` provides finite sanity tests without being used in the proof.
