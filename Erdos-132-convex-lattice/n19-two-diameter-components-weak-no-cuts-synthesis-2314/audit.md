# Independent proof-interface review: weak gap, no cuts, two diameter components

**PASS for synthesis 2314.** I did not author this synthesis. I previously reviewed 2302; this review checks its use here, not a second independent referee vote on that result. Internal scope review only.

Source SHA-256:

    theorem.md 1c9a6280e5c3e98b6e1e26429bceae3e05363f0d6aaf743cd155d9f5d5ad4ce9
    verify.py  43eb0a336d79149b18430cc482f03ffc04e22bc754f0b00e1e6f6c7b8eb56ebe
    replay.txt 0c53f15fe7ddb1853ed4aca30115ed0f7a86832580bdfe62e9112b7cace4b2c2

Alphabetical concatenation 261bcb9eb4d51831e2f3ec4df56c33d8dbcf463a3233e9a68fa5046cc3370d1f. The submitted replay matches. I read the six public theorem files at revision f039c2b.

1. A counterexample at nineteen satisfies 2199: it is a forest, has three ranks and satisfies the strict low-deficit inequality after normalizing the second rank. The diameter is rare by the forest count; hence $\mu(1)\ge20$. The hypothesis provides exactly two **original** nontrivial trees, not two after removal of leaves. No-cut means no unit pair between original diameter isolates.
2. Both stars, including two edges or unequal positive sizes, are covered by 2215 for $n\ge5$. Two nonstars have tree diameters at least three edges and are covered by Theorem 2 of 2302 at nineteen, with the weak equality allowed.
3. In a mixed pair, 2296 explicitly allows a full tree of diameter at least four, not just a path, and any positive star. The path restriction later in that proof is a deduction, not a hypothesis.
4. For diameter three the edge between the two centers separates the component into two rooted stars with at least one pendant on each. Two pendants give the bare four-vertex path; part 3 of 2244 applies at $n=19$ despite the title of that note. At least three pendants give the actual double star required by 2228. Its $n\ge19$, no-cut, low-deficit and rich-unit premises all hold, and its other star may be an edge.
5. No branch of the synthesis discards isolates, changes a rank or infers a particular second witness beyond the cited result. The theorem remains restricted to nineteen sites, no cuts and the closed weak threshold.

## Independent combinatorial control

Run **python3 -IB independent.py** and compare to [independent.txt](independent.txt). The supplied small checker counts category assignments, allowing the two equal-size positions to exchange roles. This is not a count of nonisomorphic forests. My check instead counts every unordered pair of unlabeled nontrivial trees with total size at most nineteen, without geometric feasibility restrictions. Rooted trees of bounded height are formed by multisets of child trees. At odd diameter the center is an edge between two rooted trees of equal height. At even diameter the unique center has at least two tallest branches, so the rooted count of that height loses the configurations with exactly one such branch. This gives 195,957 abstract pairs over the five disjoint routes. The extra vertices, if any, are isolates. The structural proof, not the diagnostic counts, establishes the geometric coverage.
