# Complete bases of Bevan's all-decreasing and single-rise grids

**Theorem.** The fully occupied grid (C_0) has the following 35 basis patterns, and (C_1) the following 36. The picture signs are respectively (−−)/(−−) and (−−)/(−+), with top row first.

## C₀ basis

Size 4: `1234`.

Size 5: `34512`, `45123`.

Size 6: `246135`, `415263`, `563412`.

Size 7: `1574263`, `1574623`, `1674253`, `2574163`, `2574613`, `2674153`, `5174263`, `5174623`, `5264137`, `5264173`, `5274136`, `5274163`, `5274613`, `5364127`, `5364172`, `5374126`, `5374162`, `5624137`, `5624173`, `5724136`, `5724163`, `5724613`, `6174253`, `6274153`, `6374152`.

Size 8: `68527413`, `68572413`, `74863152`, `75863142`.

## C₁ basis

Size 5: `12435`, `12453`, `13245`, `13425`, `13452`, `23145`, `23415`, `23451`, `34521`, `45231`.

Size 6: `146325`, `146352`, `156324`, `246315`, `246351`, `256314`, `415326`, `415362`, `416325`, `416352`, `425316`, `425361`, `426315`, `426351`, `451326`, `451362`, `461325`, `461352`, `516324`, `526314`, `561324`, `562143`.

Size 7: `5741632`, `5746132`, `6375214`, `6475213`.

Every nongriddable permutation has a nongriddable subpattern of length at most sixteen for C₀ and fifteen for C₁. The exact finite certificates at those depths give the lists above. In particular, the largest actual minimal exclusions have sizes eight and seven respectively.

## Effective witness bounds and exact pruning

Use the signings of [Bevan's PP25 slide, PDF page 27](https://sites.cs.st-andrews.ac.uk/pp25/program/slides/bevan.pdf#page=27). Both C0 (all decreasing) and C1 (top --, bottom -+) have two decreasing cells on the left. Their right-top cell is also decreasing. A single left column admits exactly Av(123,3142,3412): conflicting ascent intervals either touch at a shared point, yielding 123, or are disjoint in value, whose shuffles avoiding 123 are 3142 and 3412. C0 has same right-only witnesses; C1's right-only basis is 213,231 (old right starts of ascents impose y≥u; starts of descents impose y<u; a first value with both larger and smaller followers gives exactly these triples, and if every start is extreme of its suffix the bounds cannot conflict). Thus left obstruction costs at most 4; right obstruction at most 4 or 3 respectively.

Write L_x,R_x for thresholds allowed individually on each side, and a,b for first right-feasible and last left-feasible cut. If a>b, choose a left obstruction ending at/before b+1 and right obstruction beginning at/after b+1. Every cut of the restricted pattern sees one complete obstruction, so witness size at most 8 or 7. If a≤b but no joint gridding, all relaxed cuts [a,b] have disjoint nonempty interval pairs, with constant strict orientation: L shrinks, R expands, so two consecutive opposite orderings would apply to any point in the smaller L and a point in the smaller R, a contradiction. Since cut a=0 or b=n would permit a common threshold, both outer witnesses exist. Include outer witnesses W_R from the suffix beginning a and W_L from the prefix ending b+1. These exclude all cuts before any chosen left pair ending by a, and after any chosen right pair beginning after b.

**Left below right.** Choose a left ascent P at cut a with high h equal to one plus the left upper bound. Choose a right ascent Q at a with low≥h, using the right lower bound (both C0 and C1 impose y≥low on right ascents). Every moved point between a and b is below h; a larger point after P would create 123 in the individually feasible left column at b. Hence Q is wholly after b. Fixed P,Q witness incompatibility between the positions of the two outer witnesses. Only four extra points needed.

**Left above right.** Choose a right-feasible threshold y0 at a. For every cut in [a,b], the maximum left ascent lower endpoint u(x) is strictly above y0, since u(x) is above right upper and that upper is nondecreasing from a. Therefore any ascent determining u(x) has both points above y0. In the moved band (positions a+1 through b), all values above y0 form a decreasing sequence, because this is a subsequence of the old top-right decreasing column. Thus no such ascent lies wholly in the moved band. Every new qualifying ascent must begin in the fixed prefix A of length a and end in the moved high subsequence. Its largest possible lower endpoint is achieved as soon as the first high point moves, since that high point is the largest. Therefore u(x) changes at most once. If no change, use any P at a witnessing initial u, and Q at b witnessing right upper <u. For C0 Q is an ascent whose high endpoint ≤u; for C1 it is a descent whose high endpoint ≤u. If the jump occurs at point d, choose initial left witness P0 at a and right witness Q0 at d−1; choose new left witness P1 ending at d and fixed right witness Q1 at b. Q0 begins at/after d, so the two pair regimes cover all cuts between P0 and Q1, even after all other points are deleted. This costs eight extra points. No comparison depends on the unmarked positions removed: pair inequalities use relative order only.

Hence exact basis elements have sizes at most 16 (C0), 15 (C1). The resulting bounds make the exact pruned search conclusive. Every griddable permutation remains griddable after any point deletion. Starting at the empty permutation, insert a new maximum in each possible position from every griddable parent and recurse only into griddable children. A basis element is necessarily reached, because its maximum-deleted parent is griddable, and it is reached once. For each rejected child, test all one-point deletions other than the known griddable parent. This exactly recognizes minimal failures. Standardization is unnecessary for threshold testing, because all constraints use pair comparisons and legal integer gaps.


## Completed certificates

The implementation and both complete transcripts accompany this paper. The search at depth sixteen for C₀ tested 3,400,473,344 children of the 212,529,584 griddable depth-fifteen parents; at depth fifteen for C₁ it tested 634,772,430 children. Their griddable counts agree at every depth with the separately proved generating functions. C₀ has respectively 1, 2, 3, 25 and 4 minimal exclusions of sizes four through eight, and no others. C₁ has respectively 10, 22 and 4 of sizes five through seven, and no others. Combined with the bounds, this gives the complete bases.

## Prior art

[Bevan's PP25 slide, PDF p. 27](https://sites.cs.st-andrews.ac.uk/pp25/program/slides/bevan.pdf#page=27) lists the conjectured basis cardinalities. [Waton, 2007, Theorem 4.7.5](https://research-repository.st-andrews.ac.uk/handle/10023/237) established finite basing for the all-increasing class, symmetry equivalent to C₀. [Albert–Brignall, 2016](https://dmtcs.episciences.org/1378) proved finite basing for all two-by-two monotone grids and supplied a juxtaposition framework. We use the specialized interval-bound argument above to certify these concrete lists. No priority guarantee, external peer review, or Lean formalization is asserted.
