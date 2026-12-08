# A full-space obstruction around a 551-word code core

A binary code in \(J(32,15)\) consists of length-32, weight-15 words. Here the required minimum Hamming distance is 12. Let \(C\) be the 551-word intersection of the [seven 646-word AppleLamps checkpoints](https://github.com/AppleLamps/codeword-research/tree/755b0e740e0ad8ada5997c80ab3225344c732f9c/results/a32.12.15-646-checkpoints). The checker embeds \(C\) verbatim; its canonical sorted hexadecimal SHA-256 is
`b5f6092222433c2ce7bf08032ed6aa8828af126207d7882ad1782225b267ecdb`.

**Exact conditional optimum.** Any weight-15 distance-12 code retaining at least 550 words of \(C\) has size at most **646**. Equality is attained by the source codes. This is a search in the whole Johnson space, with no affine, symmetry, or candidate-family restriction. It does **not** give an unrestricted upper bound of 646: a larger code could omit two or more of these specific words.

## Exhaustive reduction

For a word \(x\), label the elements of \(C\) with distance less than 12 from \(x\) its blockers. Enumerate all \(\binom{32}{15}=565{,}722{,}720\) words by splitting into two 16-bit halves with total weight 15. For each upper half the lower halves of the needed weight are filtered using the exact sum of the two half distances. The order of exclusions affects runtime only. Retain all words with at most one blocker. There are 1,049 survivors: 551 words of \(C\), 224 non-core words with no blocker, and 274 non-core words with exactly one blocker. Partition one-blocker words by their unique blocker.

Form the conflict graph on the 224 zero-blocker words by putting an edge whenever a pair is at distance less than 12. This graph has 573 edges. Its exact independence number is 95. Thus retaining all 551 core words permits exactly 646 in total.

If exactly one core word is omitted, at most 95 added words can come from the zero-blocker pool; all other added words must come from the single group blocked by the omitted core word. A 647-word code would need 97 added words, including a compatible subset of at least two of these one-blockers. There are 78 such compatible subsets across the groups. For each subset \(S\), discard its conflicting vertices from the zero-blocker graph and compute the remaining maximum independent set. In every case \(|S|+\alpha\le96\), which proves the claimed conditional optimum.

The exact independent-set recurrence splits on including or excluding a chosen vertex. It also uses connected components, includes degree-zero or degree-one vertices when present, and excludes a vertex \(v\) if the closed neighborhood of an adjacent vertex \(u\) is a subset of that of \(v\). The last rule is justified by exchanging \(v\) for \(u\) in any independent set containing \(v\). These reductions preserve the exact optimum.

## Replay

Run `python3 verify_550_core.py` with Node.js installed; no packages or network access are needed. To verify the provenance and the equality witnesses, pass a local directory containing the seven pinned checkpoint files. The replay checks each is a valid 646-code and their intersection is exactly the embedded core. The unrestricted lower and upper bounds are unchanged.

A [stronger two-deletion theorem](two-deletion-core-obstruction.md) gives the same exact optimum while retaining at least 549 core words.
