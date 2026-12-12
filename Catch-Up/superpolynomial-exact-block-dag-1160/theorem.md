# Superpolynomial size for exact-block Catch-Up proofs, even with position sharing

## Scope and result

In the [Catch-Up game](https://lefttosolve.com/p/CatchUp.value_of_even_mul_succ_self_div_two), after opening 1 and a reply r with `2 ≤ r ≤ N`, the remaining set is `{2,...,N} minus {r}` and the current deficit is r−1. Put `t=N−r` and `W=r+5`.

An *exact-block proof* at (S,d) chooses a nonempty block X in S with sum d. For **every** available w outside X greater than max X, the proof includes a child
```
(S minus (X union {w}), w).
```
A leaf still needs an exact block, and that block must have no required child. Identical positions may be shared. Proofs may depend on the instance and may use arbitrary blocks. No other rule, semantic pruning or special terminal evaluations are included.

**Theorem.** If `t ≥ 6`, for every positive integer p, any such proof has at least
```
(W / H_p)^p distinct positions,    H_p = (512 p)^(p+1).
```
Consequently it needs at least `exp(Ω((log r)^2 / log log r))` distinct positions as r grows, uniformly in t. The statement is conditional on the existence of such a proof. It does not give a game loss, does not rule out other proof methods, and does not settle the optimal-draw conjecture.

The [exact-sum residual rule](https://github.com/bocowgill-collaborations/catch-up-research/blob/main/CatchUp/ExactSumResiduals.lean) and its [exchange argument](https://github.com/bocowgill-collaborations/catch-up-research/blob/main/CatchUp/ExactSumLossObstruction.lean) are prior work. To recall soundness, taking the block exactly in a losing position would give the opponent a winning tied game. A winning opening there must exceed max X: otherwise the original player can take X except its maximum, then the opening counter, then the maximum, giving the opponent the same losing state. This proves the rule by induction. Cowgill's [earlier explicit-strategy lower bound](https://github.com/bocowgill-collaborations/catch-up-research/blob/main/results/legacy-findings.md#cu-l035--exponential-explicit-certificate-lower-bound) concerns full atomic strategies from an initial game. Here the objects are different: they are trees or DAGs built solely by the compressed exact-block inference, at specified post-reply positions.

## A window invariant

We use states (a,D,L), with D a nonempty set of missing high offsets, T=max D, and L a set of absent small counters. A position has a protected window of width V and top M if:
* M ≥ V, the deficit is M−a, and among counters M−i for 0 ≤ i < V precisely the offsets in D are missing;
* all counters are distinct integers at least 2; those in L are absent.

Additional counters outside the window are arbitrary. All chosen witnesses below will be at most M, and the tops of the child windows will never increase. An exact block cannot use a counter larger than M, since its sum is M−a. These facts will keep selected branches disjoint even in a DAG.

Use the 148 ordinary states in [invariant.json](invariant.json), including
```
R = (7,{6},{}),      B = (6,{6},{}),
A = (2,{2,3},{}),   A4 = (2,{2,6},{}),
```
and also the special state P=(0,{0,1},{2}). In every ordinary state, T ≤ 16, 0 ≤ a ≤ T+1, and L is contained in {2,...,19}. The initial position has state R at M=r+6, V=W, because t ≥ 6. Only large widths will need the invariant.

For every ordinary state, each integer j in [a,T+3] outside D, and each set C of distinct integers at least 2 outside L summing to j−a, the table gives an integer c in [0,j) outside D. For
```
D' = D union {j,c},     L' = L union C,
```
either (c,D',L') is another ordinary state or c=max D'−1 and 2 belongs to L'. To check this finite assertion, [check.py](check.py) exhausts those choices using combinations of {2,...,j−a} outside L, including the empty choice for sum zero. Each row stores `[a,D,L,responses]` in increasing j and then lexicographic C order. Run `python3 check.py` with assertions enabled; see [replay.txt](replay.txt). All 468 choices are covered, 321 by the second alternative. For P any such j must be at least 3 and we take c=j−1, giving the second alternative.

## Two response operations

Suppose V ≥ 256. Given the proof's block, write `max X=M−j`; all other members of X together sum to j−a, so j ≥ a. Any available offset c < j is a required witness because M−c exceeds max X.

**Short move, j ≤ T+3.** Here j ≤ 19. No other member of the block can disturb the first V−20 high offsets. Apply the table with C the other members, using the indicated c. In the ordinary alternative keep top M and width V−40. In the second alternative recenter at M−c and use P with width V−40: exactly the first two offsets are missing in this new window, 2 is absent, and c ≤ 18. Both operations preserve the required deficit.

**Jump, T+4 ≤ j ≤ V/3.** Choose c=j−1 and recenter at M−(j−3) with width V−2j. This produces A: the only holes in the new window are at offsets 2 and 3. Indeed all old holes precede the new window, its smallest value is at least j+4, and the remaining block members sum to at most j. When j ≥ T+7 there is a second choice: take c=j−4 and recenter at M−(j−6), again with width V−2j. The same reasoning gives A4; the removed offsets relative to the new top are exactly 2 and 6. Critically, the counter M−(j−4) removed by this second choice lies strictly **above** the first child's new top.

## Branching after a bounded prefix

Fix p and start at any protected window of width U > H_p. Below we select only some of the mandatory children, always within the current window, and never increase the top. First follow a single child while j ≤ 22 using the preceding operations. There are at most 22 such moves in succession. Indeed, except possibly on the first move, the deficit is the previous witness, already removed, so an exact block cannot be a singleton. Each nonsingleton move here consumes a fresh counter in {2,...,22} in addition to its maximum. These values are distinct across moves. The argument uses the actual support, not just the tracked L, which may have been reset. The width loss is at most 44 per move, so all widths are ample and no such node is a leaf.

We therefore reach a node of width `V ≥ U−968` with j ≥ 23. In particular j ≥ T+7.

* If `j ≤ U/(8p)`, then j ≤ V/3. Keep the two jump children above. Each has width `V−2j ≥ U(1−1/(2p))`, since U ≥ 3872p. They cannot merge in the selected continuation: the first child retains the second witness above its new top and never touches it again. The second child has deleted it permanently.
* If `j > U/(8p)`, let `m=floor(U/(256p))`. For each i from 0 to m−1 choose `c_i=T+7+7i` and recenter at `M−(c_i−6)` with width m. The last old offset in any such window is at most `T+8m−7 < U/(8p) < j` and is below V. All window offsets are greater than T, so none are old holes. No member of X can occur there. Each child thus has state B. If i < k, the witness at c_i is deleted in branch i but lies above branch k's new top and remains there forever. The selected descendants of these m children are pairwise disjoint as positions. This argument also applies when max X itself is below the entire current window.

## Counting the selected positions

By induction on the integer width U, a protected position has a selected subtree with at least `(U/H_p)^p` distinct positions, preserving all counters above its top. For U ≤ H_p, use the root alone. Otherwise follow the bounded prefix and make the split just described. All new widths are strictly smaller. In the first case the induction gives at least
```
2 (1−1/(2p))^p (U/H_p)^p ≥ (U/H_p)^p
```
by Bernoulli's inequality. In the second case the count is at least `m (m/H_p)^p`; since `m ≥ U/(512p)` and `U ≥ (512p)^(p+1)`, this again suffices. The retained-witness argument prevents any overcount from sharing. If a position has more than one proof, one may fix any of them once at that position, since supports decrease strictly along edges.

Finally take `p=floor(log W/(4 log log W))` for large W. Then `log H_p=(p+1)log(512p) ≤ (log W)/2` eventually. The stated growth bound follows.
