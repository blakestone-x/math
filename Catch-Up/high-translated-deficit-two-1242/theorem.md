# Catch-Up at deficit two: an exact four-counter block criterion

Use the notation, actual Catch-Up rules and strategies U, T, P of
[the high-pair theorem](../high-translated-pairs-1236/theorem.md). At a positive integer deficit d the
trailing player picks until reaching or overtaking the other score;
at a tie the designated player must pick. Taking the last counters
while still short loses. Outcomes are from the current mover's viewpoint.

Write S as r disjoint positive integer pairs {Aᵢ,Aᵢ+1} in increasing
order, numbered from 1 at the bottom. Write D=max S−min S.

Call a block **touching** if Aᵢ₊₁=Aᵢ+2 for an **odd** i<r.
Thus we inspect the first and second pairs, then the third and fourth,
and so on, never the second and third.

**Theorem 1 (exact deficit two).** For r≥1 and min S≥2D+r−1,
the game at deficit two draws exactly when r is even and some block
touches. In every other case the mover loses. In the draw case taking
the largest counter is optimal.

Thus high intervals of length divisible by four draw at deficit two.
For example, the four pair bases (30,33,35,38) give a loss despite
the middle contact, whereas (30,32,35,38) give a draw.

**Theorem 2 (no touching block, larger deficits).** If no block touches,
d≥2 and d+r is even, then min S≥max(2D,d+r) suffices for a loss.
This uses its own height condition. For odd d+r the earlier U strategy
already gives a loss under min S≥max(2D,d+1)+r−1.

The claims concern translated sets, not the initial-segment draw
conjecture. We use the two-pick idea from the high-pair theorem;
compare also the double-pick knockout for widely separated pairs
in the [Arthur Collé project](https://mathematics.distributed.systems/problems/open-erdos-combinatorics.html).
Our loss proof below instead tracks a prefix with some counters
replaced by larger ones. No priority or Lean verification claim.

## 1. Two auxiliary positions

As in the high-pair theorem, allow a distinguished pair a<b with
gap g=b−a, alongside m ordinary unit pairs. Require the height

    min S ≥ max(d+g,2D)+m.                                  (H)

Let l count the ordinary pairs above b. In even parity (d+sum S
even), U says that the mover cannot win if d≥g+l−1. In odd
parity the corresponding threshold is g+l. For ordinary
sets U excludes a win at every positive deficit in its height
range. In a two-pick group x,y put h=d+y−x. The original mover
acts at h if h≥0, and otherwise the responder continues at −h.
Parity is preserved, including when h=0.

**Lower lemma.** If a,b are the largest two and 0≤d<g, the mover
can avoid losing by taking b. With only a,b this wins. Otherwise
the reply a leaves the responder behind by g−d>0 on ordinary pairs.
A reply y from a unit pair, with partner z, leaves the responder
behind by b−y−d≥a+1−y≥a−z, the new gap on z,a with no pairs
above a. Both positions are nonwinning by U. These child heights
follow as for T: for the reply a, |h|+1≤g+1; otherwise |h|≤D
and the new gap is at most D.

**Upper lemma.** Suppose b is largest, g≥3, m is even, and d=g−2.
Suppose either some ordinary pair lies between a and b, or the
ordinary pairs alone draw at deficit two. Then the mover cannot win.
Parity is even. The hypotheses force m≥2.

* For opening a respond b, giving positive deficit on ordinary pairs.
* For opening b, if the ordinary pairs draw at two, respond a;
  the responder continues at that deficit. Otherwise, take the
  largest ordinary counter z>a. The original mover acts at z−a−2≥0,
  exactly one below the gap z−1−a of the new distinguished pair a,z−1.
  It has no pairs above it. Apply U, even if the deficit is zero.
* For the lower member of an ordinary pair, respond with its
  partner. The deficit becomes g−1, so U applies.
* For the upper member z of an ordinary pair, respond b. The new
  deficit h=d+b−z is positive. Let g′ be the gap on a,z−1 (in
  sorted order), and l′ the number of ordinary pairs above both.
  If z>a then h−g′=2(b−z)−1 and l′≤b−z.
  If z<a then h−g′=2g−3 and l′≤g−1.
  Either way h≥g′+l′−1, as U requires.

For (H) it suffices to check |h|+g′≤2D+1, using g′=1 for
ordinary children, because m drops by one. Partner responses have
this bound. Opening b and responding z>a gives h=g′−1.
For opening z and responding b, h+g′ equals d+g−1 if z>a
and 2(b−z)−1 if z<a. These verify the remaining bounds.

## 2. Draw when r is even and a block touches

Assume r even with a touching block. By U there is no win. We prove nonloss by induction on even r.
Take the largest counter x. If the response is x−1, the mover
faces deficit one on an odd number r−1 of unit pairs, a draw by P. Otherwise
the response y belongs to a lower pair with partner z. The child
has distinguished pair z,x−1, gap g=x−1−z and m=r−2 ordinary
pairs. Its deficit |2+y−x| is at most D and g≤D, so (H) holds.
The ordinary child after x−1 also meets (H).

If y is the lower member, the responder continues at deficit
x−y−2=g, a nonwin by U. For an upper member y, now g=x−y≥2.

* If g=2, the original mover plays at a tie on the two top
  counters z,x−1 and the lower pairs. The lower lemma applies.
* If g≥3, the responder continues at g−2. If there are pairs
  between z and x−1, the upper lemma applies immediately.
  Otherwise y is the upper member of the second highest pair.
  Since g≥3, the touching odd block must be among the bottom r−2
  pairs, which thus draw at two by induction. The upper lemma
  applies again.

For r=2 this last induction call cannot occur. The height for every
inductive ordinary subset follows from decreasing diameter and size
and nondecreasing minimum. This proves the draw direction.

## 3. A height safeguard for the loss strategy

Assume now that no block touches, and write L=min S. We prove
Theorem 2 first. Use the original diameter D throughout, including
on subsets. For any even-size set C of remaining counters write

    Γ(C) = (c₂−c₁)+(c₄−c₃)+... ≤ D,   c₁<c₂<...,

with Γ(∅)=0. If x,y are distinct elements and B=C minus {x,y}, then

    Γ(C)+Γ(B)+|x−y| ≤ 2D.                                  (1)

Indeed Γ measures the length where the count of counters to the
left is odd. Between x and y the two parities are opposite; elsewhere
the two indicators sum to at most two. Integrate over the original
interval of length D.

Maintain d+Γ(C)≤L. In particular each opening pick passes the turn.
If d>Γ(C), the mover loses: answer any pick x with its partner y
in the sorted pairing of C. The mover again acts at h=d+y−x>Γ(B),
and h+Γ(B)≤d+Γ(C), because Γ(B)=Γ(C)−|x−y|. Iterate to an empty
set with positive deficit. This case includes C empty from the start.

If instead d≤Γ(C), *any* response y gives

    |d+y−x|+Γ(B) ≤ 2D ≤ L

by (1). This also protects the first pick of a continuing responder.
We use it below when a response consists of two picks.

## 4. The replacement invariant

Take a prefix P of k whole pairs of the original S, with k≥0.
For k>0 let M=max P. The actual position C⊆S has 2k counters, obtained
by deleting some counters from P and inserting just as many counters
strictly larger than M. For k=0 take C=P=∅. Write

    Δ = sum C − sum P ≥ 0,       bₖ = 2+(k mod 2).

We prove a loss whenever

    d+Γ(C) ≤ L,    d+sum C even,    d ≥ bₖ+Δ.              (2)

Initially C=P=S, Γ(S)=r and d≥2 has the parity of r, so these
conditions hold. Induct on k. The case k=0 is immediate, and §3
disposes of d>Γ(C). Hence suppose d≤Γ(C). The first pick x passes.
Let y be the largest remaining counter.

**Ordinary response.** If we answer with y, delete the top pair M−1,M
from P to get the next prefix P′. The set B=C minus {x,y} still has
the required form: every survivor outside P′ is larger than all of P′.
For k=1 both sets are empty. Put Δ′=sum B−sum P′. Then

    h−Δ′ = (d−Δ) + 2y−2M+1,       h=d+y−x.                (3)

The second largest counter of C is at least M−1, so y≥M−1.
When y≥M the increment is at least one, enough because bₖ₋₁≤bₖ+1.
Even when y=M−1 the increment −1 suffices for odd k. For even k
it suffices if d−Δ>bₖ, since d−Δ has the parity of sum P,
namely k, so strict slack is at least two. In all these cases
h≥bₖ₋₁+Δ′>0 and the original mover again acts. Parity and height
propagate by §§1,3, so induction gives a loss.

**Exceptional response.** The remaining case is k even and positive,
y=M−1 and d−Δ=2. Only x can be at least M, and one counter must be.
Thus C consists exactly of P with M replaced by x≥M, possibly
unchanged. In particular d=2+x−M. Let z be the upper member of
the second highest pair of P. Because k−1 is odd and no block
touches, z≤M−3.

Instead of y, take z first. The responder is still behind by

    x−d−z=M−2−z≥1,

so continues the same turn, now taking y=M−1. This passes the turn
at deficit z+1 for the original mover. Every remaining counter w
satisfies w≤z−1, so the original mover will still be behind
after any first pick (or loses immediately if unable to catch). At this point the deficit is

    d′=z+1−w.

Drop the last four counters from P to get P″. The new position C″
equals P″ if w=z−1; otherwise w was replaced by z−1. Either way

    Δ″=sum C″−sum P″=z−1−w,       d′=2+Δ″.

This is exactly the required threshold for k−2. If k=2, taking
w exhausts the set at a loss (equivalently, the immediate inability
to catch already loses). Otherwise the original mover continues
at d′. Parity is unchanged after four picks. The height holds since
d′≤D and Γ(C″)≤D: indeed z+1≤M and w≥L. This finishes induction.

Theorem 2 follows. For Theorem 1, when r is even and d=2 we have
r≥2 and 2D+r−1≥max(2D,r+2), so the no-touch loss applies. When
r is odd, U and parity already prove a loss for r≥3. For r=1 the
pair {A,A+1}, A≥2, loses directly: either opening reaches or passes
two and the other counter leaves the opponent strictly ahead.

## Reproduction

Run `python3 check.py` with assertions enabled. The independent
minimax enumerates completed turns as nonempty subsets: the total
must reach the deficit and, for multiple picks, omitting the largest
must leave a strict shortfall. Placing the largest last proves
sufficiency. It checks the classification and several irregular
shapes. A second check traces the loss strategy, including its
height, replacement and actual-turn conditions. These checks are
supplementary, not needed in the proof.
