# Catch-Up: can either player force a translated paired endgame?

The outcome theorems of [batch 1236](https://github.com/blakestone-x/math/blob/cfffb6254f83e125a1c81faa11d54e62baf1bd72/Catch-Up/high-translated-pairs-1236/theorem.md) cover nonempty unions of disjoint unit pairs under two sufficient height conditions. Here we classify whether **either designated player can force a visit to any such position** from a tied start on [1,N], with the target allowed to depend on the play.

Use the [actual Catch-Up rules](https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/Paper/CatchUpConjecture.lean). We may count the initial state or a state after any individual pick, including during the same player's multi-pick turn. We allow either player to be the mover at the target. This generous reachability objective is not the ordinary win/draw objective.

Write S={s₁<⋯<s₂ᵣ} for the remaining counters, required to form r≥1 disjoint pairs {a,a+1}. Set m=min S, D=max S−m, and let d be the absolute score difference. Consider the two targets separately:

* **Main height:** m≥max(d+1,2D)+r−1. At d=0,1 this is just m≥2D+r−1.
* **Spread height:** m≥d plus the sum of the largest r−1 counters minus the sum of the smallest r−1 counters, with empty sums zero.

**Theorem.** For N≥1 the complete reachability table is:

| Target | First player can force a visit exactly for | Second player can force a visit exactly for |
|---|---|---|
| Main height | N=3 | no N |
| Spread height | N=2,3,5 | N=2,4 |

The main height is therefore avoidable by either player from N=4 onward; **even the union** of these two targets is avoidable by either player from N=6 onward. The ordinary paired states are in scope, not every auxiliary distinguished-gap position used in batch 1236. The avoiding player may sacrifice the score. This rules out relying on a forced visit against all legal replies, not a strategy that wins or draws when the opponent avoids the target. It does not settle the [initial-segment conjecture](https://lefttosolve.com/p/CatchUp.value_of_even_mul_succ_self_div_two).

## Weighted parity obstruction

Call the parity of N strong, and the other parity weak. For a set T let B(T) be the **sum of its strong counters minus the sum of its weak counters**, not a cardinality difference. Then B([1,N])=ceil(N/2) by pairing from the top. Each surviving unit pair contributes +1 or −1 to B(S), so B(S)≤r.

Let the designated player seeking a visit be the attacker. The defender, whenever due to pick, takes the **largest remaining weak counter** if there is one; otherwise play arbitrarily. At a paired target some weak counter survives. Thus the defender has not used the fallback at any prior pick. Write A for the sum of weak counters already taken by the attacker. The signed lead of the attacker is exactly

    score(attacker) − score(defender) = ceil(N/2) − B(S) + 2A.        (1)

Indeed all removed strong counters were taken by the attacker, and each weak counter taken by the attacker rather than the defender moves the lead up by twice its value.

Even an arbitrary order of weak picks gives lead ≥ceil(N/2)−r. For example, at the main height m≥2D+r−1≥5r−3 and N≥m+2r−1, hence 7r≤N+4. This already gives lead ≥2 for N≥5, excluding deficit zero and one. At N=4 that weaker policy can fail: the first player as defender may take 1, the second takes 2, leaving {3,4} at deficit one.

The largest-first order controls all deficits. Every weak counter below m must have been taken by the attacker, since a larger weak counter still survives. In particular A≥m−2 if m≥3, using just the weak member of {m−2,m−1}. Consequently

    ceil(N/2)+2A ≥ m+1    for N≥4,
    ceil(N/2)+2A ≥ m+2    for N≥6.

For m≥3 these follow by substitution. For m=1 they are immediate. For m=2 and N even the weak 1 is charged to A; for N odd use ceil(N/2)≥3 or ≥4 respectively. Thus (1) proves

    d ≥ m−r+1    for N≥4,
    d ≥ m−r+2    for N≥6.

The main height requires d≤m−r. For the spread height with r≥2 the difference of the indicated sums is at least (r−1)(r+1)≥r, by comparing corresponding ranks, so this too requires d≤m−r. When r=1 the spread height requires d≤m, which the stronger inequality excludes from N=6 on.

## Small cases and sharpness

* N=1 has no pair. At N=2 the initial pair {1,2} satisfies only the spread height, so either player meets that objective at time zero.
* At N=3 the first player can take 1 to leave {2,3} at deficit one, meeting both heights. If the second player seeks the visit, the first can instead open 2, leaving no unit pair.
* At N=4 the second player can force the spread height: answer the opening with its mate in the partition {1,2}, {3,4}. The remaining pair has deficit one, even if the responder is still behind. Against a first-player attacker, the second player instead removes the middle of the three remaining counters, leaving nonconsecutive extremes.
* At N=5 the first player opens 1. Any reply from {2,3,4,5} passes the move back. Take its mate in {2,3}, {4,5}. The remaining pair has deficit zero or two, at most its minimum. Against a second-player attacker, the first player opens 1 and, after the reply, removes the middle of the three remaining counters. The intermediate set {2,3,4,5} at deficit one fails the spread height (it requires m≥4).

These strategies account for every entry of the table. In particular, seeing a paired state on a legal line and forcing one against every legal response are different questions.

## Reproduction

Run `python3 check.py` with assertions enabled and compare `replay.txt`. One test enumerates reachable prefixes with a fixed parity policy and both absolute scores. A separate reachability minimax uses only the current gap, remaining mask and mover, with neither player constrained to the proposed policy. Both test the two player roles through N=12; the proof does not require the computation.
