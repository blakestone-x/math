# The seventh Catch-Up reply has no pure exact-block proof at any size

## Statement

Consider the [Catch-Up game](https://lefttosolve.com/p/CatchUp.value_of_even_mul_succ_self_div_two) after opening 1 and a single reply r, with 2 ≤ r ≤ N. The position is

    S = {2,...,N} minus {r},    d = r−1.

At a positive deficit d, a **pure exact-block proof** picks a nonempty block X in S summing to d. For *every* w outside X larger than x = max X it must prove

    (S minus (X union {w}), w)

by the same rule. Leaves still need an exact block, now with no such w. Identical positions may be shared. There are no other leaves, outcome oracles, or restrictions on X.

**Theorem.** If N−r ≥ 6, there is no pure exact-block proof, for any N or r.

Thus even arbitrarily large instance-dependent proofs cannot go beyond the six upper replies by this rule alone. Together with the [six upper certificates](../six-upper-replies-1153/theorem.md), this gives an eventual classification by reply offset. It is a theorem about a proof method, **not** a game loss or a solution to the optimal-draw conjecture. The [exact-block rule](https://github.com/bocowgill-collaborations/catch-up-research/blob/main/CatchUp/ExactSumResiduals.lean) and its [exchange justification](https://github.com/bocowgill-collaborations/catch-up-research/blob/main/CatchUp/ExactSumLossObstruction.lean) are prior work. We reuse the finite short-step table from [batch 1156](../seventh-reply-barrier-1156/theorem.md), now with a global rank obstruction and a cumulative cost bound.

## The least-witness budget

Fix the block X at a node of a putative proof. Let H count the available counters strictly above x and let J be their sum. Follow the **least** required witness at this node and at every subsequent node until a leaf. Every one of the H counters must be used as a witness. Indeed, after the first choice all the others are strictly above the new deficit, so no exact block can use them. As long as one remains it is a required witness, and the least choice leaves every not-yet-selected one strictly above the next deficit. Such a path cannot end with any left over.

Every block after the initial one has at least two members, since the deficit is the preceding witness, already removed. Along the path the sum of all block sums is d plus the sum of all chosen witnesses. All these blocks and witnesses are disjoint. We obtain two necessary inequalities, locally at **any** node:
    
    |X| + 3H ≤ |S|,          d + 2J ≤ sum S.                     (1)

The continuation used to infer (1) need not be the path used to reach the node.

Set M = r+6. We may reduce to N=M: if N>M, remove from the proof all witness branches with w>M and restrict every remaining support to values at most M. All retained deficits are at most M, hence no retained block used a discarded counter. This gives a proof on the restricted support, including all its mandatory witnesses.

## High blocks

Assume M ≥ 85 and put U = floor(M/2). Start with deficit M−7. While the proof chooses a block with maximum x>U, we will follow a required witness w satisfying

    w = x+1+e,    e ≥ 0,          sum of e over this phase ≤ 56.   (2)

Every high block has exactly one member above U: all deficits are at most M, and the companions C of its maximum sum to d−x ≤ U. Only the maximum and the witness remove high counters. We give the details of (2) below. The phase must end at a block with maximum x≤U, since at every high block we produce a child and supports strictly shrink.

Suppose this takes k high steps. Initially there are M−2 counters. A first high block might be a singleton, but all subsequent ones have at least two members. Thus at the low block,

    |S| ≤ M−1−3k,           H ≥ M−U−1−2k.

The second inequality counts all still-present counters above U. The low block has at least two members, even if k=0 since M−7>U. By (1),

    3k ≥ 2M−3U ≥ M/2.

In particular k≥1. Its current deficit is the preceding high witness, hence at least U+1. Each high step changed the deficit by 1+e−sum C. At least k−1 distinct companions were used, all at least 2. Thus

    U+1 ≤ M−7 + k + 56 − (k−1)(k+2)/2,
    k(k−1) ≤ 2(M−U)+98 ≤ M+99.

Together with k≥M/6 this implies M²−42M−3564 ≤ 0, impossible for M≥85. This proves the large case.

## Building the path and charging the gaps

Write the moving top as m≤M. A table state (a,D,L) means:
* the deficit is m−a;
* among offsets i≥0 with m−i>U, precisely the offsets in D in this range are missing;
* all low counters in L are absent.

Counters above m are immaterial: we select just one mandatory witness, and a block summing to m−a cannot contain any of them. We may forget extra absent low counters. The starting state is R=(7,{6},empty) at m=M. A restart state is A=(2,{2,3},empty). Also allow P=(0,{0,1},{2}), called the no-two state.

Write the high maximum as x=m−j. Then j≥a, j is not in D, and the companions C sum to j−a. Selecting a present offset c<j makes w=m−c a genuine witness with excess e=j−c−1. All offsets through j being used here correspond to values above U.

* **At P**, j≥3: offsets 0,1 are absent and a companion sum of 2 is impossible. Take c=j−1 and recenter at w, giving P again with zero excess.
* **At an ordinary state**, let T=max D. If j≥T+4, take c=j−1 and recenter at x+3. The offsets j−3,j−2 were present and all old holes precede them. The only new high holes from this top down are w and x at offsets 2,3. This gives A with zero excess.
* **Short step, j≤T+3.** Use [invariant.json](invariant.json), where each row is [a,D,L,responses]. Responses are ordered by increasing j outside D from a through T+3, then lexicographically by the increasing tuple C of distinct integers at least 2 outside L summing to j−a. Each supplied offset c satisfies 0≤c<j and c not in D. With D' = D union {j,c} and L' = L union C, either (c,D',L') is a table state at the same top or c=max D'−1 and 2 is in L'. In the latter case recenter at w, giving P. These updates follow directly from the deletion of x,w and C.

The [checker](check.py) verifies all 271 short choices by enumerating subsets, including the empty subset. The table has T≤16, so all small values tracked are at most 19. This is safely below U; the table need only match the high offsets that are actually above U. After an ordinary short transition D grows by two elements. Hence the maximum cumulative excess on any consecutive string of short steps, allowing a stop after any step, is computed by a finite backward recursion: maximize zero and each edge's excess plus the child's maximum, with zero continuation on entry to P. For the second column omit edges with 2 in C.

    start        unrestricted       never consuming 2
      R                56                    4
      A                16                    0

There is at most one string starting at R. Every later string starts at A; P, once entered, persists with zero excess. The counter 2 can be consumed in at most one string, even when the table forgets its absence. Thus the total is at most max(56,4+16)=56, proving (2).

## Finite bridge and reproduction

[bridge.cpp](bridge.cpp) exhausts 8≤M≤84. It represents a support by bits at the actual counter values. For each possible block maximum in decreasing order it retains the larger counters as mandatory witnesses, accumulating H and J. It stops if either inequality (1) already fails even for a singleton, since H and J only increase as the proposed maximum decreases. The remaining members are enumerated in strictly decreasing order below the maximum to meet the exact residual sum with at most |S|−3H−1 slots. A positive remainder below 2 is impossible, as is a remainder greater than the slot count times the largest available member. For every viable block the recursion requires all larger witness children, stopping at the first failure. This checks all possible proofs by induction on support size. All shifts fit in 128 bits; sums and counts of counters fit in ordinary integers.

Run with assertions enabled and a compiler supporting unsigned 128-bit integers:

    python3 check.py
    g++ -std=c++17 -O3 bridge.cpp -o bridge
    ./bridge

Compare [symbolic.txt](symbolic.txt) and [finite.txt](finite.txt). Each finite line gives M, calls to the node search and completed candidate blocks tested. A success at any M would fail an assertion. The finite bridge evaluates the proof rule only, not optimal gameplay.
