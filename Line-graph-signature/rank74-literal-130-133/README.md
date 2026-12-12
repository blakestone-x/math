# Rank-74 toolkit: strict literal factors 130 through 133

## Strict literal factors 130 through 133

Let Q be a nonempty connected simple triangle-free graph of maximum degree at most four. Suppose its literal expansion is a simple subcubic graph of girth at least seven equipped with a perfect matching whose pair contraction gives Q. For a=4n(Q)−m(Q)−1 in {130,131,132,133}, the literal expansion has **36** acyclic matching edges.

Use only the verified [rank-72 literal toolkits](../rank72-literal-124-125/README.md), [small literal upgrades](../rank72-literal-small/README.md) and [factors 126–129](../rank72-literal-126-129/README.md#strict-literal-factors-126-through-129). In particular no strengthening of a127/a128/a129 from 35 is assumed. Bridge side factors sum to a and their literal witnesses glue across at most one edge. A noncut degree-four peel preserves a. At a degree-four cut vertex x in a bridgeless graph, each side meets x twice and their factors sum to a−1. Use separate literal witnesses when they suffice with x omitted, or actual Shi–Xu forest gluing when both raw ceilings rise on adding x to each side and their previous sum was one short. Proper components have spare incidence for the old a15/a19 endpoint restrictions. The exact arithmetic shows **no residual bridge or cut row** at any of these four factors.

In the final connected bridgeless subcubic stage, the possible orders n range between ceil((a+1)/3) and floor(2(a+1)/5), with rank 3n−a. Each whole subcubic shape has positive deficit 2(a+1)−5n. Use the [score-aware positive-deficit cap](../rank72-literal-124-125/README.md#score-aware-block-cap-and-singleton-crosses): known literal factors may lower the omission cap on an exact block before taking the monotone envelope and the additive block bounds. Its exact verified matching score sequences are respectively:
```
130: 43,41,39,37,36,36,36,36,36
131: 43,42,40,38,36,37,37,37,36
132: 43,41,39,37,37,37,37,37,36
133: 44,42,40,38,37,37,37,37,37
```
The source computes all ranks used and asserts nonnegative caps at every lookup. Run `node verify.js | diff -u replay.txt -`. It checks factor split and block order/rank arithmetic only, not graphs or markings.
