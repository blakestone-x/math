# Catch-Up: a sharp high-translate rule and legal entry after 1,2

For a nonempty finite set S of distinct positive counters write

    L=min S,    M=max S,    D=M−L.

Use [actual multi-pick Catch-Up](https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/Paper/CatchUpConjecture.lean). The mover trails by d or is designated to pick at a tie d=0. Keep picking while behind and pass on reaching equality or overtaking. Empty at equality draws; exhaustion short loses. Denote win, draw, loss for the mover by +1,0,−1. We consider 0≤d≤M throughout the classification.

**High-shape theorem.** Suppose L≥2D−1. For even |S|, define

    Γ(S)=(s₂−s₁)+(s₄−s₃)+⋯,    s₁<s₂<⋯,    Γ(∅)=0.

* For even |S| the mover **loses** when Γ(S)<d≤L, and **wins** when L<d≤M. At d=Γ(S) the mover cannot force a win.
* For odd |S|≥3 the mover **wins** throughout 0≤d≤L. On a singleton the mover wins for d<L and draws at d=L.
* The other values are determined by a translation-invariant recursion in §2. For even size and d≤L keep d fixed when translating the counters. For odd size and d>L keep d−L fixed. The threshold 2D−1 is sharp for the even loss rule and the corresponding uniform fixed-deficit translation law.

In particular we extend [batch 1246](../high-translated-cutoff-1246/theorem.md) on disjoint adjacent pairs from L≥max(2D,d+r) to **all** 0≤d≤M at L≥2D−1, with a change to a win above L. The earlier gap argument for adjacent pairs is also discussed in the [Arthur Collé project](https://mathematics.distributed.systems/problems/open-erdos-combinatorics.html). Our translation here moves the counters, not merely both players' scores. The new response in §1 sometimes abandons the current sorted pairing.

**Entry theorem.** Let S⊆[1,N] be nonempty, L≥12 and N≤2L−3. Write H=[1,N] minus S. A handoff on S with deficit d≥0 occurs on some legal line starting with opening 1 and reply 2 **if and only if**

    d ≤ max H    and    d ≡ sum H (mod 2).                         (1)

Consequently for every high shape with L≥max(12,2D−1) there is a single even-total initial board [1,N] on which every classified deficit compatible with parity occurs after 1,2. This is **existence of histories**, not forced entry, a strategy for those first moves, or a solution of the [initial draw conjecture](https://lefttosolve.com/p/CatchUp.value_of_even_mul_succ_self_div_two). Compare the avoidance distinction in [1241](../paired-region-avoidance-1241/theorem.md).

## 1. A response across the boundary of a pair

On an even set B of minimum m and span E with m≥2E−1, suppose

    Γ(B) ≤ u ≤ m.

We show that the opponent can avoid losing and wins if the left inequality is strict. The mover's first pick x passes, even if x=u. For a responding pick y put

    h=u+y−x,    C=B minus {x,y}.

We arrange h≥Γ(C), strictly if u>Γ(B), and h≤min C when C is nonempty. Then y passes, even at equality, so either the same invariant holds for the original mover on fewer counters or exhaustion gives the claim. Every nonempty subset inherits the height bound.

Ordinarily use the partner y of x in the sorted adjacent pairing. Then Γ(C)=Γ(B)−|y−x|, giving the lower bound. The only issue is C nonempty with h>min C. This requires x to be the smaller element of its pair. It cannot be the global minimum, since then u≤x and h≤y<min C. Thus the board contains, consecutively in sorted order,

    …, w,z, x,y, …,

with {w,z} and {x,y} two pairs, and min C=m. Write a=x−z, b=y−x. The problem occurs only when u>m−b.

**Fallback:** respond with z instead. On B′=B minus {z,x}, the former two pairs become {w,y}, so

    Γ(B′)=Γ(B)+a,    h′=u−a ≤ m ≤ min B′.

The unpaired gap a contributes to E−Γ(B); moreover Γ(B)−b≥1 because another pair exists. Therefore

    Γ(B)+b+2a ≤ 2E−(Γ(B)−b) ≤ 2E−1 ≤ m.

It follows that h′>m−b−a≥Γ(B)+a=Γ(B′). This proves the invariant, including legality of the fallback.

## 2. All shapes, both parities of size

If |S| is odd and at least three, then for d<D open with L. The opponent faces deficit L−d≥D on an even subset of span at most D−1, with deficit below its minimum. This loses by §1. For D≤d≤L open with M: now D≤M−d≤L, and the even subset again has span at most D−1. The same argument applies. The singleton statement follows by one pick.

For even size and d>L take L, staying behind by d−L≤D on an odd subset whose minimum is strictly above D since L≥2D−1 and D≥1. Thus the same mover wins, also when just one counter is left.

Here is the exact recursion on the remaining cases. Write V(S,d) for the outcome; let ε(t)=1 for t≥0 and −1 otherwise.

**Even size, d≤L.** Use §1 for d>Γ(S). For a two-counter board the outcome below the gap D is a win by taking the larger counter, and at D it is a draw by that pick and §1. Otherwise, with at least four counters and d≤Γ(S), use

    V(S,d) = max_x min_{y≠x} ε(h) V(S minus {x,y}, |h|),
    h=d+y−x.                                                      (2)

The first pick x passes, the opponent picks y, and the original mover acts again just when h≥0. Negative h means the opponent is still picking in the same turn. Since at least one intervening gap is outside the sorted pairs, Γ(S)≤D−1. Thus |h|≤2D−1≤L, within the even branch on the child. All terms of (2), including the decision to use §1, depend only on the relative offsets and d. This proves the fixed-d translation law inductively for any two translates satisfying the height and respective deficit conditions. It does not require a common smaller height bound on d+Γ.

**Odd size, d>L.** There are at least three counters. Use

    V(S,d) = max_x −ε(x−d) V(S minus {x}, |x−d|).

Equality passes; a smaller x leaves the same mover picking. Here |x−d|≤D≤L, so each child is in the even fixed-deficit branch. The result depends only on the relative offsets and d−L. This completes the recursion.

**Paired corollary.** Suppose S consists of r≥1 disjoint adjacent pairs {A_i,A_i+1} in increasing order. Put f₀=0, f₁=1 and for i≥2 use

    f_i = f_{i−1}+1  if A_i−A_{i−1}≤f_{i−1}+1,
          f_{i−2}    otherwise.

At L≥2D−1 the result for d≤L is a win at d=0 with odd r, a draw if d+r is even and d≤f_r, and a loss otherwise. Indeed shift the entire board upward until its new minimum is at least max(2D,d+r) and apply 1246 at unchanged d. The spacings and the value are unchanged. For L<d≤M the result instead is always a win by the short first pick L. No claim of unchanged optimal moves under translation is needed.

## 3. Sharpness for uniform translation

For any integer D≥3 set m=2D−2 and

    S={m,m+1,m+D−1,m+D},    d=m.

The mover draws despite d>Γ(S)=2. Open m+D−1. The opponent trails by D−1. Answering m or m+1 leaves the mover on a two-counter board at exactly its gap, respectively D−1 or D, hence a draw. Answering m+D leaves deficit m+1 on {m,m+1}, a win by taking m then m+1. For the reverse bound, if the mover opens m or m+1, answer with the other of those two: on the upper pair the mover faces m+1 or m−1, strictly above gap 1 and at most its minimum. If the mover opens m+D answer m+D−1, leaving m−1 on the lower pair, also a loss. All two-counter conclusions use only the elementary comparison of the deficit to the gap when the deficit is at most the smaller counter: taking the larger is best, with outcome win, draw or loss as the deficit is below, equal to or above the gap.

Translate by just one while keeping d=m. The height is now 2D−1 and §1 gives a loss. Thus even among adjacent-pair boards the uniform height cannot be lowered by one.

## 4. Entry from 1,2

Necessity of (1) follows from score parity and the last pick: the excess passed to the other player cannot exceed that pick. For sufficiency reserve a short ending. We first arrange a score difference q≤2 using all other holes, with the trailing player to act or a designated mover at equality. The endings are listed as individual picks; each passes the turn.

* d=0: arrange q=1 and take 4 then 3, passing deficits 3 then 0.
* d=1: arrange q=2 and take 3.
* 2≤d≤L−2: arrange q=1 and take d+1.
* d≥L−1: put x=max H and a=x−d. Then 0≤a≤N−L+1≤L−2. If a≤2 arrange q=a and take x. If a≥3 arrange q=0 and take a then x, passing deficits a then d.

All reserved counters are distinct holes exceeding 2. At most one member of [5,L−1] is reserved. If R is the set of holes before this ending, then sum R has parity q by (1) and the displayed choices.

**Balancing lemma.** The numbers in [5,L−1] with at most one omission realize as signed sums all integers of the correct parity through absolute value 2L−1, and through 2L+1 without omission. For L=12 the radii of consecutive correct-parity coverage about zero are

    omission:   none   5   6   7   8   9  10  11
    radius:       46  25  36  23  30  27  24  35.

This tiny calculation is obtained from {0} by replacing the current set Z with (Z+v) union (Z−v) for each retained v=5,…,11. On increasing L to L+1, omitting the new L leaves the old complete block, sufficient by its stronger bound. Otherwise shift the old correct-parity interval both ways by L. They overlap in their common parity and cover at least through 3L−2 in absolute value (the old radius is at least 2L−2), enough even for the stronger bound 2L+3.

Assign counter 1 to player A and 2 to player B. Assign the rest of R outside [5,L−1] in any order to the side with the lower assigned sum, breaking ties arbitrarily. The imbalance stays at most N. The signed adjustment required to make A's assigned sum exceed B's by q is therefore at most N+2≤2L−1 in absolute value. Its parity is the sum of the unassigned block modulo two. The lemma supplies the required assignment.

Start play with A taking 1 and B taking 2. Next let each mover pick from their assigned counters until reaching or overtaking the other score, passing also at equality. This cannot get stuck before R is exhausted. If the designated mover has finished their assignment and the other has not, the other still has at least three points to take, while the final assigned totals differ by at most two. The designated mover would be strictly ahead, impossible. Thus play reaches the prescribed q. It may be mid-turn when q>0, but the reserved ending is legal from that very pick and ends at a handoff. This proves (1).

**Common even-total host.** Given S with L≥max(12,2D−1), take the least integer N>M congruent to 0 or 3 modulo four. Then N≤M+3≤(3L+7)/2≤2L−3 for L≥13; at L=12, M≤18 gives N≤19 directly. The initial total is even and N itself is a hole. Thus every d∈[0,M] with d+sum S even is realized after 1,2.

For example on [1,20] the individual picks

    1, 2, 3, 4, 6, 8, 7, 9, 12, 10, 15, 11, 5, 20

leave S={13,14,16,17,18,19} with deficit 15. The mover wins by starting with 13 and continuing on the odd board. Conversely on [1,19] the picks

    1, 2, 3, 4, 5, 7, 6, 8, 9, 10, 19, 11, 12

leave [13,18] at deficit 11, a loss by §1. Both are outside the deficit range of 1246. Neither line asserts that earlier choices were optimal.

## Checks

Run `python3 check.py` with assertions enabled and compare `replay.txt`. The checker includes a literal single-pick minimax, the translated recursion, fallback replies, sharpness examples, the signed-sum base table and legal opening histories. No priority or machine-formalization claim is made.
