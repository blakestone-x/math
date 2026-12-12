# Catch-Up: odd-rank pruning and two single-prefix layers

This is a reduction for irregular boards in the [all-deficit rule, §2](../all-deficit-paired-prefix-classifier-1556/theorem.md). No pairing hypothesis on the bottom prefix is needed. The two boundary layers below require just **one** even-board value, regardless of the number of possible first-turn subsets.

Use [actual multi-pick Catch-Up](https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/Paper/CatchUpConjecture.lean). At deficit d≥0 the designated mover picks at least once, keeps picking while behind and passes on equality or overtaking. Exhaustion short loses and exhaustion at equality draws. Let V(S,d) be +1,0,−1 for a win, draw or loss for that mover.

## 1. A screen for arbitrary high shapes

Let S consist of n distinct positive integers s₁<⋯<sₙ and suppose

    L=min S ≥ 2D−1,      D=max S−min S.

Write T=sum S and let B_i,C_i be sums of its i smallest and i largest counters respectively, with B₀=C₀=0. For an even set U with increasing list u₁,…,u₂ᵣ write

    Γ(U) = Σ_j (u₂ⱼ − u₂ⱼ₋₁).

For 0<d<T set q=min{i:B_i≥d}. Consider the branch

    n−q odd,       E=C_{q−1}−d < 0.

Then every first turn lasts exactly q picks. Put 2r=n−q+1, P={s₁,…,s₂ᵣ}, K=Γ(P)+E. The following rule is exact:

* If K<0, the mover loses.
* For K≥0, put b=⌊K/2⌋. Maximize V(U,t) over the 2r-element subsets U satisfying

      A(U) = Σ_j (u₂ⱼ₋₁ − s₂ⱼ₋₁) ≤ b,        t=−E+sum U−sum P.

  There are at most

      q · 2^b · Σ_{a=0}^b p(a)  ≤  n · 2^b · Σ_{a=0}^b p(a)

  candidates, where p(a) is the integer partition number and p(0)=1.
* For K=0 or 1, the maximum is exactly **V(P,Γ(P)−K)**. Taking the largest q−1 counters first is optimal.

These are upper bounds on the number of remainder values to compute, **not** on the cost of the calls to V. In particular one-prefix reduction does not say the whole minimax problem has constant cost.

**Proof of the screen.** Every q−1 picks total at most C_{q−1}<d, and every q picks total at least B_q≥d. Thus each complement of a proposed U is a legal first q−1 picks in any order, with the same mover still behind by t as displayed. This includes q=1, with no picks yet. Appending min U gives q picks, so 0<t≤min U. Every nonempty subset inherits the height condition since its span does not increase and its minimum does not decrease.

As sum U−Γ(U) is twice the sum of the odd ranks,

    t−Γ(U) = 2A(U)−K.

By [the high-shape loss rule, §1](../sharp-high-translation-and-entry-1542/theorem.md), t>Γ(U) therefore gives a loss, not just failure of a sufficient winning test. Since A(U)≥0, this proves the first two assertions about the maximum; P survives for K≥0.

**Enumeration.** If the original indices of the odd ranks are 2j−1+δ_j, then 0≤δ₁≤⋯≤δᵣ≤q−1: between successive odd ranks at least one counter survives. Distinct integer labels give Σδ_j≤A(U). List the nondecreasing shifts of sum at most b, at most Σ_{a=0}^b p(a) possibilities by deleting initial zeros (pad back to length r). For fixed shifts there are 1+δ_{j+1}−δ_j choices for the even counter between two successive odd ranks and q−δᵣ choices for the last one. Their product is at most q·2^b since 1+z≤2^z for nonnegative integer z and δᵣ−δ₁≤b. This bounds even the list before filtering by actual label displacement. It also describes direct enumeration without visiting all subsets.

## 2. Why one remainder suffices at K=0,1

Here is an even-board lemma, independent of how a board is reached. Suppose U has 2r≥2 counters, minimum m, span F, m≥2F−1, and deficit

    t=Γ(U)−K,     K∈{0,1}.

Then only the largest first pick can possibly avoid a loss. Moreover the value is independent of the last counter when all earlier counters and K are fixed and the respective boards are high.

For two counters t is the gap or one less. At any deficit at most the smaller counter, picking the larger gives a win, draw or loss as the deficit is below, equal to or above the gap; picking the smaller loses. Thus the two boundary values are 0 and +1 respectively, including a possible tie at the start.

For 2r≥4 at least one positive gap lies outside the pairing, so Γ(U)≤F−1. The first pick x passes since t≤m. After a reply y put

    h=t+y−x,     W=U minus {x,y}.

If h≥0 the original mover acts on W with deficit h, also when h=0. If h<0 the responder is still picking, behind by −h. Thus the original mover's continuation value is V(W,h) for h≥0 and −V(W,−h) for h<0. In both cases |h|≤2F−1≤m≤min W, so the child lies in the fixed-deficit high-shape kernel of [1542, §2](../sharp-high-translation-and-entry-1542/theorem.md).

* If x has odd rank, answer with the even partner y immediately above. Then h−Γ(W)=2(y−x)−K>0.
* If x has even rank below the maximum, answer with the next **even** rank y. Write the two consecutive pairs as (w,x),(z,y). In W they become (w,z); therefore h−Γ(W)=2(y−z)−K>0.

Both replies pass and give an actual loss for the original mover. Thus the maximum x must be optimal, even when all choices lose. For this x and any reply y, W and h are independent of the value of x since Γ(U)−x is fixed. All replies are legal and the signed continuation values agree, proving the lemma.

For the screen at K=0,1 we have b=0. All odd ranks of U coincide with P and the intervening even ranks are forced. Only its largest element can vary, and t=Γ(U)−K holds exactly. The lemma proves the one-prefix assertion.

**Four counters.** If the three successive gaps are a,b,c>0 (here b denotes the middle gap), the value at Γ=a+c is a draw if a≥b, otherwise a loss. At Γ−1 it is a win if a>b, otherwise a loss. Indeed after the maximum pick the three replies in increasing order give

    reply rank     h          child gap
        1         −b−K             b
        2          a−b−K           a+b
        3          a−K             a

For K=0 the first and third give draws; for K=1 both win for the original mover. The middle deficit has absolute value strictly less than a+b since 2a>K and 2b+K>0. Hence the player who acts next wins there: the original mover exactly when a≥b+K. Taking the minimum over replies proves both tests.

## 3. Scope and examples

On S={25,27,28,31,33,34,35}, d=37, we have q=2, E=−2, K=4. Leaving P by taking 35 loses at deficit 2; leaving U=P minus {34} plus {35} by taking 34 instead draws at deficit 3. The exact full value is a draw. These finite claims are checked by both recurrences in the [checker](odd-rank-check.py). Thus using P alone is not a general rule. No claim about K=2,3 is required here.

On the even-total initial board [1,35] the following two lines of legal turns both leave deficit 27 after opening 1 and reply 2. Brackets group picks in a single turn. Players A and B alternate brackets, starting with A.

    [1] [2] [3] [19] [4,5,6,7] [28] [9,10,11] [29] [12,13] [30]
    [14,15] [31] [16,17] [32] [18,24] [33] [26] [34] [27] [8] [35]

    [1] [2] [3] [18] [4,5,6,7] [28] [9,10,11] [29] [12,13] [30]
    [14,15] [31] [16,17] [32] [19,22] [33] [26] [34] [27] [8] [35]

The scores A:B are 273:246 and 272:245, respectively, with B to move. The remainders are {20,21,22,23,25} and {20,21,23,24,25}. In each q=2, E=−2, Γ(P)=2 and K=0. B draws in the first position since a=b=1, but loses in the second since a=1<b=2. These are possible histories, not forced entry or a strategy from the initial board.

## 4. Replay

Run `python3 -B odd-rank-check.py` with assertions enabled and compare [the receipt](odd-rank-replay.txt). The verification uses independent one-pick and whole-turn minimax recurrences. For a whole turn at positive deficit, a selected nonempty set can complete the turn exactly when its total reaches the deficit but removing its maximum drops the total below it; take that maximum last. At a tie use a singleton. Terminal shortages and equality are handled directly.

For each subset S of [20,29] containing 20 with at least three counters, and each q with n−q odd, test

    C_{q−1}<d≤min(C_{q−1}+Γ(P)+2, B_q, T−1).

This covers 6,527 positions including 4,798 with deficit above the maximum. The displacement test drops 70,126 of 81,804 remainders. A second scan checks all even shapes of span 1 through 10 at the sharp height 2D−1 on both layers, including tied handoffs and same-turn continuations. The examples and every bracket of both histories are checked separately. These finite ranges are regression checks, not the basis of the general reduction.
