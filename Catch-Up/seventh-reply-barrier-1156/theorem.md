# An exact-block barrier at the seventh-largest Catch-Up reply

## What is, and is not, ruled out

Use the [Catch-Up rules](https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/Paper/CatchUpConjecture.lean). After opening 1 and reply r, where 2 ≤ r ≤ N, the current mover is behind by r−1 with counters `{2,...,N} minus {r}`. Write t=N−r. This note concerns the proof rule in Cowgill's [exact-sum residual lemma](https://github.com/bocowgill-collaborations/catch-up-research/blob/main/CatchUp/ExactSumResiduals.lean). Its [upper-only obstruction](https://github.com/bocowgill-collaborations/catch-up-research/blob/main/results/legacy-findings.md#cu-l038--uniform-upper-only-exact-sum-descent-fails) restricts which residual witnesses can appear. Here all witnesses are allowed, including lower intruders, and there is no constraint on the block except exactness.

An **exact-block tree** for a position (S,d) with positive deficit chooses a nonempty subset X of S summing to d. For *each* w in S outside X larger than max X, the tree must include a child for
```
(S minus (X union {w}), w).
```
A leaf is permitted precisely when its chosen block has no such w. No extra terminal rule, outcome oracle, or semantic restriction on the witnesses is included. Such a finite tree proves nonloss: if the position lost, taking X exactly would leave a winning tied game for the other player. A winning opening w there must exceed max X, since otherwise taking X except its maximum, then w, then that maximum would give the opponent the same losing position. This is the prior exchange argument. The converse is not assumed.

**Theorem.** If t ≥ 6 and W=r+5 ≥ 256, every exact-block proof for the displayed position has a path with at least
```
1 + floor(log_4(W/256))
```
edges, and requires at least `(W−255)/54` distinct child positions, even if identical positions are shared in a directed acyclic graph. This is uniform in N and r. In particular, for *each fixed t ≥ 6*, no bounded-depth exact-block argument handles arbitrarily large N, even if its blocks depend on N. Together with the six upper-reply certificates, this pins down exactly the offsets admitting bounded-depth proofs for all sufficiently large N.

The result concerns proof complexity, **not** a loss in the game. It neither excludes a growing family of concrete trees nor precludes using other game arguments. It does not resolve the [optimal-draw conjecture](https://lefttosolve.com/p/CatchUp.value_of_even_mul_succ_self_div_two).

## The finite response table

The state symbols are triples (a,D,L). Here D is a finite nonempty set of missing high offsets, T=max D, a is a deficit offset, and L lists small counters known absent. Include the 76 states in [invariant.json](invariant.json), in particular
```
R = (7,{6},{}),    A = (2,{2,3},{}),    B = (6,{6},{}).
```
Also include the special state P=(0,{0,1},{2}). Every ordinary state has 0 ≤ a ≤ T+1, 0 ≤ T ≤ 16, and L contained in {2,...,19}.

For each ordinary state, each j in [a,T+3] outside D, and every set C of distinct integers ≥2 outside L summing to j−a (allow the empty set), the table supplies c in [0,j) outside D such that
```
(c, D union {j,c}, L union C)
```
is another table state or is a **no-two transition**: c=max(D union {j,c})−1 and 2 belongs to L union C. The [checker](check.py) verifies these claims directly by enumerating subsets of {2,...,j−a} outside L. Each JSON row is `[a,D,L,responses]`; responses are in increasing j, then lexicographic C. There are 271 short choices, 195 with a no-two response. This is a finite coverage check, not an experiment with a search cutoff. For P, an available j in this short range must satisfy j ≥ 3 since 2 is absent, so c=j−1 always gives a no-two transition.

Run `python3 check.py` with assertions enabled and compare [replay.txt](replay.txt). The rest of the argument, including all longer choices, is analytic.

## Protected windows for arbitrary concrete blocks

A position has a protected window of width W if for some top M ≥ W and one of the states above:
* the deficit is M−a;
* among the counters M−i, 0 ≤ i < W, exactly the offsets in D are missing;
* all counters are distinct integers at least 2, and those in L are absent.

Counters outside the window need not form an interval. In particular counters above M do not affect the response argument: they cannot be in an exact block and extra witnesses may be ignored when selecting one required child. At the initial position take M=r+6, W=r+5 and state R. The condition t ≥ 6 ensures that all needed counters through M are present except r.

We show that for W ≥ 256, *every* exact block has a required child with another protected window of width at least floor(W/4). Put `max X=M−j`, so j ≥ a and the sum of the remaining members C of X is j−a. A witness chosen at offset c<j, if present, exceeds the entire block. Consider three exhaustive cases.

1. **Short: j ≤ T+3.** Here j ≤ 19. The other block members C are all at most 19, so none can disturb the first W−20 offsets. The table supplies a witness c with the specified transition. For an ordinary transition keep M and take width W−40. For a no-two transition recenter the top at M−c and use P with width W−40: the new offsets 0 and 1 are missing and none of the later protected offsets is missing. This is valid since c ≤ 18, and 2 is absent. For P itself use the same no-two recentering after choosing c=j−1.

2. **Intermediate: T+4 ≤ j ≤ W/3.** Choose c=j−1. Recenter at M−(j−3) with width W−2j. The old offsets j−3,j−2 were available; j−1,j are exactly the new removals there. All old holes are before this new window. Even its smallest value is at least j+4, whereas C sums to at most j. The child therefore has state A and width at least W/3.

3. **Long: j > W/3.** Choose c=T+7. Recenter at M−(T+1) with width floor(W/4). All old offsets in this window exceed T but are at most T+floor(W/4) < j, using W ≥ 256. Thus no member of X lies in it, regardless of how many counters X contains. The witness is exactly its offset 6. The child has state B.

Every step uses a genuine witness outside X. It need not be a winning opening in actual play: all such witnesses are mandatory branches of the proof rule. The width estimate ensures at least the asserted number of edges by repeatedly selecting a protected child until the width first drops below 256. In particular the proof cannot terminate at any protected node of width at least 256.

For the size bound let k be the number of required children at a selected node. At least `min(j,W)−17` offsets before the block maximum are available in the window, and k ≥ 1. On a short step the width drop is 40. On an intermediate step it is `2j ≤ 2(k+17) ≤ 36k`. On a long step it is at most `W ≤ 3 min(j,W) ≤ 3(k+17) ≤ 54k`. Summing the drops to width at most 255 proves the bound on the sum of the k's. Within a sibling family all remaining sets differ, and sibling families along this path have strictly decreasing remaining-set sizes. Thus the count is valid even with sharing.

## Why this also rules out every fixed high/low template

In the symbolic language, large counters are N minus fixed nonnegative offsets and small counters are fixed positive constants (here at least 2). A node with deficit N−a uses one large counter N−j together with any unused small set summing to j−a, and must certify every remaining larger witness. Any finite such tree specializes to bounded-depth concrete trees for all sufficiently large N: take N large enough to separate the finitely many offsets and constants. Therefore the concrete lower bound already rules it out for t ≥ 6. It also rules out a bounded-depth choice from arbitrarily many such templates, and does not require concrete blocks to have that symbolic form.
