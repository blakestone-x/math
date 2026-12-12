# Catch-Up: an exact deficit cutoff on high translates of paired sets

Let S be the union of r disjoint pairs {Aᵢ,Aᵢ+1} of positive integers ordered by
increasing base. At integer deficit d≥0 the mover is d behind, or
designated to act at a tie. Use actual multi-pick Catch-Up: at least
one pick on a turn, continue while strictly behind, and pass the
turn on reaching equality or overtaking. Exhaustion while behind
loses. These are the [Formal Conjectures rules](https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/Paper/CatchUpConjecture.lean)
with ordinary state `valueAux S 0 d false`. For d=0 they also agree
with the special first move. For r=0 the answer is draw at d=0 and
loss at d>0; no minimum or diameter is needed.

For r≥1 write L=min S, D=max S−min S. Read the bases once from
bottom to top, setting

    f₀=0,   f₁=1,
    fₖ = fₖ₋₁+1   if Aₖ−Aₖ₋₁ ≤ fₖ₋₁+1,
         fₖ₋₂     otherwise                       (2≤k≤r).

**Theorem.** If L≥max(2D,d+r), the exact outcome is:

* **Win** if d=0 and r is odd.
* **Draw** if d+r is even and d≤fᵣ.
* **Loss** otherwise.

In every win or draw, taking the largest counter is optimal. Thus a
fixed high translate with L≥2D is covered simultaneously for
0≤d≤L−r, not for unbounded d. For a consecutive interval of
length 2r every gap between bases is 2, giving fᵣ=r. For example,
bases (30,32,35,39) give f₄=4, while (30,32,36,38) give f₄=2.

This develops the prefix argument for [deficit two](../high-translated-deficit-two-1242/theorem.md).
The earlier [high-pair proof](../high-translated-pairs-1236/theorem.md)
treated deficits zero and one. Compare the [Arthur Collé project](https://mathematics.distributed.systems/problems/open-erdos-combinatorics.html),
which uses a double-pick knockout on widely separated pairs. We use
a related double pick, a variable threshold and a separate tie
repair. The proof below is self-contained. It does not settle
the draw conjecture for initial segments, nor claim optimal height,
priority or Lean verification.

## 1. Height and a moving prefix

The total d+sum S has parity d+r. At any stage the signed score
difference plus the sum of remaining counters has invariant parity.
We work in groups of two **picks**, which need not be two turns.

On a remaining set C={c₁<...<c₂ₖ}⊆S put

    Γ(C)=(c₂−c₁)+(c₄−c₃)+... ≤ D,    Γ(∅)=0.

If B=C minus {x,y}, then

    Γ(C)+Γ(B)+|x−y|≤2D.                                      (1)

Indeed Γ is the length where the number of counters to the left is
odd. Between x and y the indicators for C and B sum to one, and
elsewhere to at most two. Integrate over the original interval.

Maintain u+Γ(C)≤L for the unsigned deficit u. Thus the first pick
x in each group passes the turn. If u>Γ(C), the mover loses:
answer x by its partner y in the adjacent sorted pairing of C.
The new deficit u+y−x is greater than Γ(B)=Γ(C)−|x−y| and still
obeys the height bound. Iterate to exhaustion. If u≤Γ(C), any
reply y preserves height by

    |u+y−x|+Γ(B)≤2D≤L.

When u+y−x≥0 the original mover acts next; if negative the
responder is still behind and continues the very same turn.
If a player is unable to catch even with all remaining counters,
modeling them as taking those counters gives the same loss.

Let Pₖ be the first k whole pairs of S. At any 2k-counter state put

    Δ(C)=sum C−sum Pₖ≥0.

Indeed C replaces missing elements of Pₖ by equally many larger ones.
For k≥1 let M=max Pₖ. The two largest elements of C are at least
M−1,M respectively. For any x,y removed,

    Δ(B)=Δ(C)−x−y+2M−1.                                      (2)

The cutoff fₖ lies in [0,k], changes by exactly one at each step
and has parity k, all by induction. When fₖ=fₖ₋₁−1, necessarily
k≥2, fₖ=fₖ₋₂ and Aₖ−Aₖ₋₁>fₖ₋₁+1. When two successive steps are
rises, Aₖ−Aₖ₋₁≤fₖ.

## 2. The loss invariant

For each parity choose a threshold sequence b:

    bₖ = 1+(k mod 2)     for odd parity,
    bₖ = fₖ+2            for even parity.

In either sequence, successive terms differ by one. If bₖ₋₁=bₖ+1,
then k≥2, bₖ₋₂=bₖ and Aₖ−Aₖ₋₁>bₖ. For odd parity this just says
k is even and the spacing is at least two. For even parity use
the down-step observation above.

At a state C let u be the current mover's deficit, with parity
chosen according to u+sum C. Under the height condition we claim

    u−Δ(C) ≥ bₖ   implies a loss.                             (3)

The two sides have the same parity since sum Pₖ has parity k.
Induct on k. An empty position satisfying (3) has positive deficit.
By §1 we can assume u≤Γ(C). After any pick x let y be the largest
remaining counter.

**Usual reply.** Answer y. For h=u+y−x,

    h−Δ(B) = u−Δ(C)+2y−2M+1.

Since y≥M−1, the increment is at least −1, and at least one if
y≥M. Thus h−Δ(B)≥bₖ₋₁ except possibly when y=M−1,
bₖ₋₁=bₖ+1 and u−Δ(C)=bₖ: any strict slack is at least two.
In the usual case h>0, so the original mover acts and loses by
induction.

**Exceptional reply.** In that exception C is exactly Pₖ with M
replaced by x≥M, possibly unchanged: y=M−1 is the largest
remaining element. Thus u=bₖ+x−M. Write z=max Pₖ₋₁. The spacing
condition gives M−z>bₖ. Take z first instead of y, staying behind
by M−bₖ−z>0. Continue with y=M−1, passing at deficit z+bₖ−1 for
the original mover. Every remaining choice w≤z−1 leaves that mover
still behind by

    u′=z+bₖ−1−w.

The child R consists of Pₖ₋₂ with w replaced by z−1, or is exactly
Pₖ₋₂ if w=z−1. Hence u′−Δ(R)=bₖ=bₖ₋₂. Also u′≤D, as z+bₖ−1≤M
and w≥L. Thus height holds. Induction gives a loss for that same
mover continuing their turn, including the empty case k=2.
This proves (3).

## 3. A signed invariant to avoid losing

Assume now even parity. Fix a **protected** player, not necessarily
the mover. Write h for the other player's score minus the protected
player's score; keep track of who acts at h=0. The protected player
acts when h>0, the other when h<0. Set

    T=h+Δ(C).

Thus T has parity k. Under |h|+Γ(C)≤L, we claim the protected
player can avoid losing if T≤fₖ, excluding this one configuration:

    k≥1,  fₖ=fₖ₋₁+1,  T=fₖ,  the other player acts,
    and C consists of Pₖ with M replaced by some X≥M.        (4)

This is a sufficient condition, not a claim that (4) always loses.
Induct on k. For k=0, h=T≤0 suffices. If h<−Γ(C), the other
player loses by §1. Otherwise |h|≤Γ(C), since h≤T≤fₖ≤k≤Γ(C).

The proposed strategy is to take the largest available counter,
subject to one adjustment below. Denote the protected pick by y,
the opposing pick by x, in whichever order they occur. The first
pick passes. The new signed deficit v and potential T′ satisfy

    v=h+x−y,       T′=v+Δ(B)=T+2(M−y)−1.                    (5)

On v=0 the player who picked first in this group acts again.
Height holds by §1. If y≥M then T′≤fₖ−1≤fₖ₋₁.
Otherwise y=M−1: the other player opened x≥M and C is Pₖ with
M replaced by x. Now T′=T+1. This is at most fₖ₋₁ unless the
last step was a rise and T=fₖ (strict slack is at least two).
That would be precisely the excluded parent (4). Moreover in
this y=M−1 case B=Pₖ₋₁, so a forbidden child would have
v=fₖ₋₁≥1 and could not have the other player acting.

**The only dangerous tie.** It remains to check whether y≥M
can produce a forbidden child. If so k≥2, T′=fₖ₋₁, the step
to fₖ₋₁ was a rise, and (5) forces y=M, T=fₖ=fₖ₋₁+1. Write
N=max Pₖ₋₁. The two successive rises give M−N≤fₖ. The largest
survivor X in B is at most M−1 because the protected player
took M as the largest available counter. By (4) for the child,

    v=fₖ₋₁−(X−N)≥0.

The other player is to act, so v=0. Necessarily X=M−1 and
M−N=fₖ. Since v=0 the other player opened x, and h+x=M.

**Repair.** After that same x, play X=M−1 instead of M. This
leaves the protected player behind by one; continue with M.
The opposing player now faces deficit M−1 and must pick some
w≤N−1, remaining behind. In fact B was Pₖ₋₁ with N replaced
by M−1, so the choices of w are precisely Pₖ₋₁ minus {N}.
After w the signed deficit and potential on R are

    h″=1+w−M<0,      Δ(R)=N−1−w,      T″=N−M=−fₖ<0.

This cannot be forbidden. Since |h″|≤D, height holds, and the
protected player avoids losing by induction on k−2. When k=2,
the other player already cannot catch with the last counter.
This proves the signed invariant.

## 4. Initial outcomes

Initially Δ(S)=0 and d+Γ(S)=d+r≤L. For even parity and d>fᵣ,
(3) applies since the difference is at least two. For d≤fᵣ in
even parity apply §3 twice, first protecting the mover with h=d,
then the other player with h=−d. Neither starts in (4): the mover
is designated even at a tie, and the other player's potential is
nonpositive while a rising cutoff is positive. Thus both can avoid
losing, so the outcome is a draw. The protected mover opens largest.

For odd parity and d>0, (3) applies directly. Finally if d=0 and
r odd, take the largest M. Against any reply x the opposing player
is still behind by M−x, on B with Δ(B)=M−1−x. The difference is
one, exactly bᵣ₋₁ in odd parity, and height holds by §1. Hence
(3) gives a loss for the opposing player. This proves the win,
including r=1.

## Checks

Run `python3 check.py` with assertions enabled. A literal minimax
enumerates nonempty completed turns: the total must reach the
deficit and, for multiple picks, omitting the largest must leave
a strict shortfall. Taking the largest last proves sufficiency.
A separate trace checks the proposed strategies against all
opposing choices on the indicated boards, including ties, replaced
top counters and both double picks. The script runs minimax on
all 341 shapes of one through five pairs with base spacings from
{2,3,4,6} at L=2D, and on eight irregular or consecutive six-pair
examples at L=2D+3. Four eight-pair examples are trace-only. All
use every integer deficit from zero through L−r. These finite tests
are supplementary, not needed in the proof.
