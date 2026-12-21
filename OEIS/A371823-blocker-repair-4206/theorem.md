# A finite repair deadline and permanent-seam constraint for greedy two-deletion defects

Let \(p_n\) be the actual linear word at row \(n\) of any fixed-seed maximum-insertion greedy trajectory with cyclic shifts allowed, maximizing all distinct standardized subsequences, with arbitrary maximizing ties. This includes the intended trajectory of [OEIS A371822](https://oeis.org/A371822); the test in [A371823](https://oeis.org/A371823) asks that all two-deletion outputs be different. Throughout work at sizes \(n\ge5\).

A **circular blocker** is a pair of distinct labels whose value distance plus shorter circular position distance is at most \(3\). Its **support** is the set of cyclic edges between those labels on the shorter arc. The support is unambiguous and has one or two edges. Inserting another maximum changes the support of an existing blocker only by subdividing its edges or repairing it (permanently making it cease to be a blocker). Two blockers are **incompatible** when their supports are disjoint.

**Theorem.** There is a finite \(L\), depending on the greedy trajectory but not on \(n\), such that for every row \(n\ge5\):

1. If two blockers are incompatible at row \(n\), at least one of those very two pairs is repaired by row \(n+L\). The statement permits no replacement of the pair by a different birth witness.
2. The blockers present at \(n\) that are still blockers at \(n+L\) already have a common support edge at row \(n\), and there are at most three of them. If \(b\) blockers are present at \(n\) and \(s\) is the maximum number of their supports through a single edge, at least \(b-s\) of the original \(b\) blockers are repaired by row \(n+L\).
3. There are at most three pairs that, once born, remain circular blockers forever. If there is any such pair, their support edges eventually stabilize and have a nonempty common intersection consisting of one or two cyclic edges, between fixed original labels. On a natural-density-one set of rows the actual greedy cut belongs to this fixed intersection. If there are at least two permanent pairs, that intersection is a single fixed edge.
4. If three permanent pairs occur, the four endpoint labels in the eventual seam frame have the form
\[
        v+3e,\ v\ \big|\ v+2e,\ v-e,\qquad e\in\{-1,1\}
\]
in circle order, where the bar is the unique good seam for those pairs. This means that the endpoint values are four of five consecutive integers, with \(v+e\) missing from the literal frame. Three is sharp for general nested insertion circles with density-one good cuts, without requiring score-maximizing addresses.

This does not eliminate an isolated new blocker, prove that persistent blockers are possible in the greedy trajectory, or solve A371823.

## Fixed-circle certificate

By [Bevan–Homberger–Tenner, Theorem 2.25 of v3](https://arxiv.org/html/1608.06931v3#S2.Thmtheorem25), failure of the two-deletion test is equivalent to linear breadth at most three. Any pair that can cause such a failure is a circular blocker. Its longer cyclic route has length at least three (since \(n\ge5\)), so its linear gap causes failure exactly when the cut does **not** split its shorter route. Thus the valid cuts are precisely the intersection of all blocker supports (every cut is valid if there are no blockers). In particular this condition tests the actual row, not the existence of an unspecified maximizing recut.

On a circle of \(n\ge5\) edge indices, any pairwise-intersecting family of one- or two-edge contiguous sets has a common edge. If a singleton occurs, all contain it. Otherwise take an adjacent two-edge set \(\{e_0,e_1\}\). If no common edge exists, there is a set containing \(e_0\) but not \(e_1\), necessarily \(\{e_{-1},e_0\}\), and one containing \(e_1\) but not \(e_0\), necessarily \(\{e_1,e_2\}\). Those are disjoint. Finally at most three distinct blocker supports can contain a prescribed edge, as they must equal that singleton, that edge and its clockwise neighbor, or that edge and its counterclockwise neighbor. A support uniquely identifies its pair of endpoint labels.

## Dynamic argument

Cyclic shifts do not affect supports as cyclic edges with label identities. When a new maximum is inserted, the two routes between any old pair have lengths that cannot decrease. While a pair remains a blocker it therefore uses the same direction, following the subdivided support of its ancestor. Subdivision preserves disjointness of old supports, even when they have a shared endpoint. Repaired pairs never become short again.

The interval corollary of [2461](../A371823-single-defect-forward-birth-2461/theorem.md) gives \(O_{\rm path}(T/\log(2+T))\) actual failed rows in **every** interval of \(T\) rows for this trajectory. Thus choose a fixed \(L\) so that there can be no fully failed interval of length \(L+1\), near the origin or at a late starting index (enlarging \(L\) if necessary). If an incompatible pair at \(n\) both survive to \(n+L\), their supports remain disjoint on every intervening row. Every cut fails there, a contradiction. This proves (1). Apply it pairwise to the blockers surviving the next \(L\) insertions and use the intersection lemma, proving (2). In particular the theorem concerns absolute insertion times, not density-only times.

Any finite set of permanent pairs occurs together and survives another \(L\) steps, so (2) limits the full set of permanent pairs to three. For a permanent pair its support can be split only finitely often (at most one permitted subdivision), before a stable length below the fixed threshold is reached. After all permanent supports stabilize, the proved intersection is a nonempty set of at most two fixed edges. Two distinct supports cannot share both edges. Every good row must use one of the intersection's edges, and the actual rows are good on a natural-density-one set by the same interval estimate, proving (3).

With three permanent pairs, write the four surrounding labels as \(a,b\mid c,d\). The three allowed supports must all occur, so \(|b-c|\le2\), \(|a-c|=1\), and \(|b-d|=1\). At a good row, also \(|a-b|\ge3\) and \(|c-d|\ge3\), since those adjacent pairs do not cross the seam. Equality in both triangle inequalities forces \(|b-c|=2\), with \(a\) one step past \(c\) away from \(b\), and \(d\) one step past \(b\) away from \(c\). This is exactly the stated frame.

For sharpness without the greedy score constraint, start at the word \(4,1,8,11,6,9,3,7,10,5,2\), cut between \(2\) and \(4\). It has linear breadth at least four and the only circular blockers are the three pairs supported around this cut. Freeze the three local cyclic edges in their supports. Each insertion of a new maximum can produce a new circular blocker only with the two preceding values. For the preceding value its four cyclic gaps within two insertion steps are forbidden; for the second preceding value only its two incident gaps are forbidden. Together with the three frozen edges this forbids at most nine gaps. There is an allowed gap at every order, and insertion there preserves all three original blockers without introducing any others. Keep the same cut. This proves sharpness as an insertion-circle statement, not as a greedy example.

## Proof-first scope and reproduction

The universal conjecture remains open in this work. The [merged Lean reduction](https://github.com/lefttosolve2/open-math-agents/blob/d6842330128fa78e5e4c4ddb0cc68509ed0d5abf/reductions/oeis-a371823.R1.lean), implemented by @bdharris26 and crediting the earlier note #579278, proves the implication from the two local distance bounds, not their maintenance. [3142](../A371823-terminal-bins-density-one-deletion-3142/theorem.md) concerns density-one prolificity and [3153](../A371823-pivot-density-bridge-3153/theorem.md) concerns a conditional limiting-density test; [2650](../A371823-two-sided-birth-windows-2650/theorem.md) guarantees nearby births not required to be the failing pair. Here the finite repair deadline follows from 2461 plus the circular cut certificate and applies to the exact incompatible pairs. No novelty priority or outside review is claimed.

Run `node check.cjs` for exhaustive small words and insertion updates, and a sharp non-greedy infinite construction replay.


## Stronger consequence when a permanent blocker exists

Fix an eventual stable support of a permanent blocker, and let \(J\) be the largest label incident to any of its edges. Every circular blocker born at an order \(n>J+2\) has endpoints among \(n,n-1,n-2\). (No old pair can be born, since distances only increase.) It is disjoint in edges from the permanent support: any one- or two-edge path traversing an edge of that support must have at least one endpoint equal to one endpoint of the traversed edge, whose labels are at most \(J\). Thus **every sufficiently late newly born circular blocker, when any permanent blocker exists, is repaired within \(L\) steps of its own birth**. While alive it makes failure unavoidable for *every* recut. It cannot linger indefinitely behind subsequent changes of the actual seam.

There are only finitely many pairs born at or before this cutoff. Those that are not permanent are eventually all repaired. Consequently after a further finite cutoff every surviving circular blocker is either one of the at most three permanent pairs or is a true small birth from the preceding \(L\) insertions. Away from the intervals of those temporary births the good cuts are exactly the fixed permanent intersection, and within such intervals there are no good cuts. This is an exact circular address restriction, stronger than only a nearby birth witness. It is conditional on the existence of a permanent blocker and does not show that one exists or preclude a finite or infinite sequence of short-lived births.


## Two long-lived generations must meet at the unique allowed split

More generally, let a blocker \(A\) be born at order \(a\) and let a new blocker \(B\) be born at order \(b\ge a+3\). If both are still blockers at \(b+L\), then \(A\) had an allowed subdivision at order \(b\) or \(b-1\). In particular this generational overlap can occur for at most two such later birth orders \(b\) for the fixed pair \(A\), and at most one \(B\) at each order.

Indeed, \(A\) and \(B\) must overlap at \(b\) by the repair theorem. Traversing the overlapping edge forces at least one endpoint of \(B\) to be a vertex on \(A\)'s short arc. The old endpoints of \(A\) have values at most \(a\le b-3\), too small for \(B\), so the shared endpoint of \(B\) is the one possible subdivision vertex \(s\) of \(A\). The neighbors of \(s\) still are the old endpoints of \(A\), since \(A\)'s now length-two support has no further subdivisions available. Therefore \(B\) is not an adjacent pair: its positional distance must be exactly two, and its value difference exactly one. Thus \(B=\{s-1,s\}\) or \(\{s,s+1\}\), at birth \(b=s\) or \(b=s+1\), respectively. This argument applies even when \(A\) is not permanent.

Exact replay: 46,200 words, 362,760 cuts, 4,920 independent two-deletion mask checks, 40,200 child insertions, 240 successive sharp fixture rows and 7,384 old/new overlap checks.

**Independent internal audit.** Checked the inherited uniform-in-start interval bound in 2461, the exact Helly/cut criterion, survival under subdivision, rigidity at a common seam, and compatibility of separated birth generations. Replayed the exact counts in the companion checker. No external peer review.
