# Rank-72 toolkit: strict literal factors 126 through 129

## Strict literal factors 126 through 129

Let Q be a nonempty connected simple triangle-free graph of maximum degree at most four, with a literal expansion that is a simple subcubic graph of girth at least seven equipped with a perfect matching whose pair contraction gives Q. If a=4n(Q)−m(Q)−1 is 126, 127, 128 or 129, the expansion has **35** acyclic matching edges.

Use the [rank-70 literal toolbox](../rank70-literal-122-125/README.md), with its prior a124/a125 scores of 34 only. Nothing from a possible stronger score of 35 at a124 or a125 is assumed. Bridge side factors sum to a; a noncut degree-four peel preserves a; at a degree-four cut x in a bridgeless quotient the two sides meet x twice each and their factors sum to a−1, with including x raising either side by two. Ordinary literal gluing applies with x omitted, or actual Shi–Xu forest gluing if the two raw ceilings are one short and both rise on adding x. All proper sides have a spare incidence for the inherited a15/a19 upper-size exclusions.

The exact arithmetic table covers all bridge splits and all cut splits except (11,114) at a126. A factor-11 side is a square by the degree and Mantel bounds. Keep three of its pairs along a path, omitting one x-neighbor; the other side with x included has a116→32. There is at most one attachment of the little forest, giving 35. There are no residual cuts at a127, a128 or a129.

In the final connected bridgeless subcubic branch n ranges from ceil((a+1)/3) to floor(2(a+1)/5) and the rank is 3n−a. The [published enhanced positive-deficit literal block cap](../rank58-o70-o80/README.md#the-a100-improvement) works at every order for a126 because 2(a+1)−5n≥4, and gives 41,39,37,35,35,35,35,35. At a127–129 the original block cap suffices, respectively giving 42,40,38,36,35,35,35,35,35; 42,41,39,37,36,35,35,35,35; and 42,40,38,36,36,36,35,35,35. The verifier explicitly evaluates every rank up to at least 27 and rejects missing or negative-sentinel cap entries, including the cubic n52 endpoint at a129.

Run `node verify.js | diff -u replay.txt -`. It checks only arithmetic factor splits and subcubic order/rank states, not graph or marking types.
