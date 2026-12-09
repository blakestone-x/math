# Greedy cyclic maximum insertion: density transfer and a two-deletion criterion

The greedy operation of [OEIS A371822](https://oeis.org/A371822) inserts the next largest letter into an oriented permutation circle, cuts at any point, and maximizes the sum of the numbers of distinct patterns of all lengths. [A371823](https://oeis.org/A371823) conjectures full two-deletion counts in these greedy rows. Including the empty pattern in the score adds one to every candidate and does not affect the decision. Write D(p) for this inclusive score. This note does not prove that the greedy sequence satisfies the density hypothesis below in all orders.

## An all-order quantitative insertion bound

**Theorem.** Let p be any linear permutation of size m≥1 and put N=2^m, L=ceil(log₂ m). Among the m+1 linear gaps in which the new largest letter can be inserted, some q satisfies
`D(q) ≥ 2D(p) − N(L+5)/(m+1).`
In fact the same lower bound holds for the average D(q) over those gaps. No breadth or structural assumption on p is used.

For a subset X of positions let G(X) be the largest gap between consecutive chosen positions, including sentinels 0 and m+1. If X is empty its sole gap is m+1. For each existing pattern a of p choose a representative subset X_a minimizing G(X_a), and let M_a=G(X_a). At a given insertion gap g, use these D(p) representative subsets together with the new maximum. The resulting D(p) patterns are pairwise distinct, since deleting the largest from each recovers a. The candidate also retains all D(p) old patterns.

Fix a nonempty old pattern b and let a be b with its maximum deleted. There is precisely one relative position of the maximum in b. Among the m+1 insertion gaps, the representative X_a realizes that position at exactly one interval of gaps: between the two successive members of X_a which bracket that relative position, using a sentinel when necessary. The interval has size at most M_a. In the empty case it has size m+1, as required for the length-one pattern. It follows that the sum over gaps of overlaps between the chosen extended patterns and the old pattern set is at most Σ_{b nonempty} M_{b−max}. Each b has a representative Y⊆[m], and Y minus its highest-valued index gives an occurrence of b−max. Distinct b admit distinct choices of Y. Thus the overlap sum is at most
`Σ_{∅≠Y⊆[m]} G(Y minus its highest-valued index).`

For uniformly random Y (including empty), the longest run of unselected positions has length G(Y)−1. The union bound gives probability at most m·2^(−h) for a run of length at least h. Thus E G(Y)≤L+2. For nonempty Y, let i be the position of its maximum value v, and let a,b denote the gaps to the selected neighbors immediately left and right of i, allowing either sentinel. Deleting i merges those two gaps, so the new maximum gap is at most G(Y)+min(a,b). Conditional on v, the m−v positions of higher values are forced unselected, while the choices of all lower positions remain independent fair bits. The unselected positions in the two gaps consume at most m−v forced omissions and at most two expected fair-bit failures (at most one before the first chosen lower-valued position in either direction). Therefore E[a+b|v]≤m−v+4. The unconditional weighted sum of m−v over nonempty choices is at most Σ_{h≥0} h·2^(−h−1)=1, so E[1_{Y nonempty} min(a,b)]≤5/2. The expected required gap is at most L+2+5/2≤L+5 once the empty term is conservatively included through G(Y). Dividing the overlap sum by m+1 and subtracting it from 2D(p) gives the theorem.

## Why a close pair imposes a total-score penalty

For ordinary position distance plus value distance, call this sum the Manhattan distance of the two points. Let q contain the largest inserted letter N_max and a second letter at Manhattan distance d. Omit every other letter whose position lies strictly between the two positions **or** whose value lies strictly between the two values. The omitted set has size at most d−2. From any subset of the remaining letters except the pair, adding just the first or just the second point gives identical patterns: the relative order in positions and in values both agree. In particular at least 2^(m+1−d) distinct subsets *using the new maximum* produce patterns which already occur without it. This penalty is **in addition to** any deficit the parent rotation already has among its own subsets.

The [Bevan–Homberger–Tenner breadth theorem](https://strathprints.strath.ac.uk/61550/1/Bevan_etal_JCTSA_2017_Prolific_permutations_and_permuted_packings.pdf) states that a permutation has all k-deletion patterns distinct exactly when its minimum Manhattan distance is at least k+2. Suppose an oriented parent circle has **circular** breadth at least k+2, using cyclic distance in positions and ordinary distance in values. After every cut (and deleting the new maximum), the linear parent then has breadth at least k+2. Any child failure of k-prolificity must therefore have a close pair involving the new maximum: a pair of old letters cannot have its position distance visibly decreased by insertion, compared with the parent rotation obtained by deleting the largest. Such a close pair has d≤k+1, so at least 2^(m−k) new subsets produce already-old patterns.

Let D_* be the maximum inclusive score of a parent rotation. Maximizing over all insertion-and-cut children produces score at least
`2D_* − 2^m (ceil(log₂ m)+5)/(m+1).`
Every non-k-prolific candidate has score at most
`D_* + 2^m − 2^(m−k).`
Consequently if
`D_*/2^m > 1−2^(−k) + (ceil(log₂ m)+5)/(m+1),`
**every** max-score child is k-prolific, independently of lexicographic tie-breaking. At k=2 this gives the asymptotic threshold 3/4 plus fixed slack for all sufficiently large m. In particular, a separate theorem proving that parent circles have circular breadth at least four and that a parent rotation stays uniformly above 3/4 by a fixed positive constant would imply eventual two-deletion preservation. This note proves neither separate premise. A high-scoring explicit candidate can be compared directly with the bad bound without using the average lower bound.

## Certified row 34 application without finding its exact winner

The [published exact row-33 proof](https://github.com/blakestone-x/math/blob/0e309c502d7b51c623167907bd6723055e291fab/Golden-permutation-patterns/row-33-final-shadow/README.md) gives the unique greedy winner and its nonempty score 6,617,973,188. Its word is

    13 26 5 18 31 10 23 2 15 28 7 20 33 12 25 4 17 30 9 22 14 1 27 6 19 32 11 24 16 3 29 8 21

The checker verifies that this circle has breadth **7**, taking the minimum over all 528 ordinary pairs. For example the values 26 and 29 have cyclic positional distance 4 and value difference 3. All rotations of a winning child circle are admissible candidates at that same step, so the largest parent-rotation score for the row-34 comparison is exactly 6,617,973,188, not merely a lower bound. The [published row-34 feasible bound](https://github.com/blakestone-x/math/blob/4700b14f1ac79eecfe7044af19688d8331b80c60/Golden-permutation-patterns/row-34-endpoint-lower/README.md) verifies that appending 34 to this word scores at least 13,166,277,450.

In nonempty-score convention, any row-34 candidate with a repeated two-deletion pattern then has score at most
`6,617,973,188 + 2^33 − 2^31 = 13,060,424,132.`
The certified witness exceeds this ceiling by 105,853,318. Accordingly **every** row-34 maximizing candidate has all binom(34,2)=561 two-deletion patterns, without locating the row-34 exact winner. The updated checker generates all 1,122 addresses and finds 196 bad candidates geometrically (66 of breadth two, 130 of breadth three); the direct formula excludes all of them at once. The two pattern-score values are inherited from the pinned certificates, not recomputed here.

## Independent small exact consistency checks

The [checker](a371823-insertion-density-check.js) and [receipt](a371823-insertion-density-replay.txt) independently standardize all subsets for 873 linear parents through m=6, and verify the gap-average inequality including both boundary gaps and the empty pattern. They also verify the exact replacement equality for all contexts of 26,742 close pairs over 5,912 permutations through size seven. These finite checks are illustrative checks of the general proofs, not a scan of any of the large greedy rows.
