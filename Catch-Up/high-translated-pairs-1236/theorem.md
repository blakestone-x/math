# Catch-Up on high translates of paired sets: exact outcomes at deficits zero and one

Let S be the union of r≥1 disjoint pairs {a,a+1} of positive integers, with no restrictions on the spaces between pairs. Write D=max S−min S. At deficit d≥0 it is the trailing player's turn (at a tie, the designated mover's turn). Outcomes are from that mover's viewpoint.

**Theorem 1.** If min S ≥ 2D+r−1, then

| Initial deficit | r even | r odd |
|---|---|---|
| 0 | draw | win |
| 1 | loss | draw |

In particular, on [L,L+2r−1] this holds for L≥5r−3. Taking the largest counter is optimal at deficit zero. It is also a drawing opening at deficit one for odd r. For even r and deficit one **every opening loses**. At r=0 use the empty-game rule instead: draw at zero, loss at every positive deficit.

**Theorem 2.** For every integer d≥1, if

    min S ≥ max(d+1, 2D) + r−1,

the mover cannot win, and loses if d+r is odd. This does not assert a draw whenever d+r is even. The sufficient height condition is evaluated separately for each d; in particular Theorem 1 does not require a translation chosen for all d simultaneously.

Both results concern actual multi-pick Catch-Up. They do not settle the [Left to Solve draw conjecture](https://lefttosolve.com/p/CatchUp.value_of_even_mul_succ_self_div_two) for initial segments. For comparison, the [geometric-pair checkerboard theorem](https://mathematics.distributed.systems/problems/open-erdos-combinatorics.html) (Arthur Collé project, `valueAux_pairSet_exact`) treats **widely separated** pairs. At deficit one with two pairs its separated regime gives a win, the opposite outcome to Theorem 1. A common large translation is not a symmetry of the game. The height here is sufficient, not claimed necessary. No priority or machine-verification claim is made.

## 1. Two picks as a bookkeeping device

Use the [Formal Conjectures rules](https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/Paper/CatchUpConjecture.lean). At positive deficit the same player keeps picking while strictly behind; reaching equality or overtaking passes the move. At equality the mover must pick. If the set is empty, a player behind loses and a tie draws.

We group **two picks**, not two completed turns. In every state to which the strategy recurses the least counter is at least the current deficit. Thus the mover's first pick x passes the move, even on equality. The opponent takes one counter y. Put

    h=d+y−x.

If h≥0 the original mover acts next at deficit h, including at equality. If h<0 the opponent is still behind by −h and continues the very same turn. This is exactly the next state for the recursion. The parity of d+sum S is unchanged on replacing it by |h|+sum(S minus {x,y}). Odd parity forbids a draw.

## 2. A position with one distinguished pair

Distinguish two counters a<b, not necessarily adjacent, and let all remaining counters form m disjoint unit pairs. Write g=b−a and let l be the number of unit pairs lying above b. A unit pair cannot straddle a or b. Let e=1 if d+sum S is even, 0 otherwise. Throughout the following three assertions impose the sufficient bound

    min S ≥ max(d+g, 2D) + m.                               (H)

* **Upper strategy U:** if d≥g+l−e, the mover cannot win. In particular odd parity gives a loss.
* **Lower strategy T:** if a,b are the largest two counters and d=g−1, the mover can avoid losing by taking b. This is a win for even m and a draw for odd m (by parity and U respectively).
* **Lower strategy P:** if a,b are the largest two, g=1, d=1 and m is even, taking b secures a draw.

For an ordinary set of r unit pairs, distinguish the highest pair to get g=1, l=0, m=r−1. Then U covers every positive d and zero with r even, T covers zero, and P covers one with r odd. This gives both theorems. We prove the three strategies simultaneously by induction on the number of pairs. Their references to ordinary sets below are always on **smaller sets**.

With just a,b, (H) ensures a first pick passes. Taking b leaves final signed deficit d−g, while taking a leaves d+g. The mover wins, draws or loses according as d<g, d=g or d>g. For U in this base case d=g−1 would have odd parity and is excluded. For larger sets, whenever the next set is ordinary, distinguish its highest unit pair.

## 3. Lower strategies

For **T** play b. If the reply is a then h=−1; the opponent continues at deficit one on m unit pairs and cannot win by U. Against a pick y from a unit pair with partner z, we have h=y−a−1<0. The opponent continues at deficit a+1−y on the smaller set with distinguished pair z,a and no pairs above a. This deficit exceeds or equals its gap a−z because 1+z−y≥0. So U again prevents an opponent win. Here m even means odd parity and forces a strict win; if m is odd then U applies to the starting position as well, giving a draw.

For **P** play b=a+1. The reply a leaves the original mover at a tie on an even number m of unit pairs, which draws by induction. A different reply y, with partner z, leaves the opponent behind by a−y with distinguished pair z,a. The deficit is at least (a−z)−1 and parity is even, so U applies. Thus the mover avoids losing, and U at the starting position excludes a win.

## 4. Upper strategy: a reply to every opening

The responder aims to avoid losing. When the signed deficit h is nonnegative we give the original mover a smaller U position. When h is negative we instead supply a lower strategy for the responder who is still behind.

**The opening is a.** Reply b. The original mover is behind by d+g>0 on ordinary pairs.

**The opening is b.**

* For d>g reply a, leaving a positive deficit on ordinary pairs.
* For d=g and even parity reply a, leaving a tie on m even ordinary pairs.
* For d=g−1, which requires l=0 and even parity, reply a; the responder continues at deficit one on m odd unit pairs, so P applies.
* For d=g and odd parity we have l=0 and m odd. Let z be the largest counter in the ordinary pairs, and reply z. If z>a the original mover faces deficit z−a on distinguished pair a,z−1 with no pairs above it; this is one more than its gap. If z<a the responder continues at deficit a−z on the two largest remaining counters z−1,a; this is one less than their gap, so T applies.

These cover all admissible d when b is opened.

**The opening is a lower member of an ordinary pair.** Reply with its partner. The original mover's deficit rises by one while l does not increase.

**The opening is an upper member z of an ordinary pair.** If z>b, reply z−1. Then l drops by one and so does the deficit, which was at least one. If z<b and d>g+l−e, the same reply works, since the inequality has a unit of slack.

It remains to handle z<b at d=g+l−e. Reply **b** instead, leaving the original mover at h=d+b−z>0. The new distinguished pair is a,z−1 in sorted order, with gap g' and l' ordinary pairs above it.

* If z>a, then g'=z−1−a, l'≤l+(b−z), and h−g'=l−e+2(b−z)+1≥l'−e.
* If z<a, then g'=a−z+1, l'≤l+g−1, and h−g'=l−e+2g−1≥l'−e.

Thus U applies in both cases.

## 5. Why the height bound propagates

For clarity, another sufficient alternative is min S ≥ d plus the sum of the largest r−1 counters minus the sum of the smallest r−1 counters (here r=m+1). Indeed after j≤r−1 completed two-pick groups the deficit is at most d plus the sum of j absolute pair differences, bounded by that spread sum. So every first pick passes for the entire tree. The following check instead proves the stated **linear** bound (H) along the strategies.

The new diameter D' cannot increase, the new minimum cannot decrease and m drops by one. It therefore suffices to show

    |h|+g' ≤ max(d+g,2D)+1,

with g'=1 for an ordinary child. A partner reply on the distinguished pair gives |h|≤d+g. A partner reply on an ordinary pair changes the deficit by at most one in absolute size and keeps the same gap. In T and P, the nonpartner replies give |h|≤D+1 and g'≤D. In U's special d=g, odd-parity case the nonpartner reply gives |h|=|z−a|≤D and g'≤D.

Finally for z<b at the boundary d=g+l−e, if z>a then h+g'=d+g−1. If z<a then

    h+g'=2(b−z)+l−e+1 ≤ 2D+1,

since the l pairs above b use 2l distinct larger integers. This proves inheritance of (H). The bookkeeping thus respects real turns at every recursive call. This finishes the proof.

## 6. Reproduction and limits

Run `python3 check.py` with assertions enabled and compare `replay.txt`. The verifier tests the inequalities, the specific strategy choices, and an independent single-pick minimax recurrence. In particular it distinguishes [10,11,12,13] at deficit one (loss) from [20,21,100,101] at deficit one (win). A direct tied-start example is equally sharp in outcome: [1,…,10] loses, whereas [22,…,31] wins. The literal solver also finds that [21,…,30] wins, illustrating why the height is only sufficient. These checks are not needed for the proof.
