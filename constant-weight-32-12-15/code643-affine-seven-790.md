# Seven-deletion optimality of the 643-word code in its fixed affine hull

Let \(C\) be the 643-word, weight-15, distance-12 code in [the pinned certificate](code643.txt), and \(H\) its binary affine hull. If a compatible code \(C'\subset H\) contains at least 636 words of \(C\), then \(|C'|\le643\). Thus no strict gain is possible with at most seven deletions if all added words come from this fixed affine hull. This is not a global bound, a claim about outside-hull additions, or a new code-size record.

The hull has dimension 20 and its weight-15 layer contains 285,139 words. The numbers of outside-seed words with 0 through 7 conflicting seed words are
\[
 0,\ 6,\ 171,\ 978,\ 4065,\ 10892,\ 21196,\ 30137.
\]
The exact compatible set counts, requiring the actual blocker union to fit the budget, are below. Every compatible set is tested for strict gain, not just counted.

| Deletions | Size 1 | Size 2 | Size 3 | Size 4 | Size 5 | Size 6 | Size 7 | Size 8 |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 6 | 37,308 | 1,524,919 | 2,390,492 | 407,486 | 10,358 | 67 | 0 | n/a |
| 7 | 67,445 | 7,823,091 | 27,552,020 | 12,016,747 | 891,855 | 16,166 | 85 | 0 |

For each candidate \(x\in H\setminus C\) of weight 15 let \(B(x)\subset C\) comprise the words at distance less than 12. A proposed internally compatible set \(X\) can be added if all words of \(\bigcup_{x\in X}B(x)\) are removed. It yields strict gain exactly when its size exceeds this union's size. No set with gain and budget \(b\) escapes by having size \(>b+1\), since any \(b+1\) members of such a set already give gain. The 67 and 85 maximal-size feasible additions in the respective rows yield distinct neutral exchanges; no conclusion about global optimality or about arbitrary eight-deletion moves follows.

## Exhaustion
The descending-order checker generates the affine layer by Gray-code traversal. It sorts candidates by descending blocker cardinality and uses inverted postings to find compatible root pairs fitting the budget. In particular, at a root already using the entire budget it retrieves buckets for **all** subsets of the root's blockers that can occur, not just the full blocker set. It recursively filters suffix candidates for compatibility with each chosen word and tests the literal cumulative union. Each set is generated once by the fixed root index and the fixed suffix order after that root. The independent six-deletion replay uses basis doubling, ascending blocker order, and typed overlap counters without exact blocker-subset buckets. The independent seven-deletion replay also builds the layer by basis doubling, then materializes the full graph of 7,823,091 feasible pairs and separately traverses that graph with literal cumulative blocker checks. Both assert the seed's input digest and reproduce every count and the lack of strict gain.

## Four or five further deletions from each original five-for-five neighbor

Batch 786 found 46 neutral neighbors of the original seed, each made with five deletions and five additions. Starting at any of those **specific 46 codes**, no gain is possible with at most five further deletions inside the same original affine hull. This does not cover all moves involving ten deletions from the original seed.

For a follow-up budget (b), any outside word eligible against the neighbor must have had at most (b+5) original blockers, since only five could disappear. Regenerate those original words, include the five outgoing seed words, and exclude incumbents. Subtract removed blockers, add conflicts with the five incoming words, and run a compatible-set enumeration on the new blocker lists. The checkers also reconstruct the original 46 neutral neighbors. The four-deletion check uses literal root-pair union comparisons; the five-deletion check uses subset buckets and postings. Neither relies on a heuristic shortlist.

| Follow-up deletions | Candidate appearances | Max per neighbor | Pairs | Triples | Quadruples | Quintuples | Sextuples |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 4 | 212,674 | 5,245 | 947,176 | 231,336 | 4,140 | 0 | n/a |
| 5 | 666,000 | 15,995 | 8,651,808 | 6,515,551 | 572,002 | 4,902 | 0 |

No examined set strictly exceeds its blocker union.


Replays: [descending six](verify-code643-affine-six-790.cjs), [six output](code643-affine-six-790.out), [descending seven](verify-code643-affine-seven-790.cjs), [seven output](code643-affine-seven-790.out), [independent ascending six](verify-code643-affine-ascending-790.cjs), [six output](code643-ascending-six-790.out), [independent seven pair graph](verify-code643-affine-seven-graph-790.cjs), [seven output](code643-affine-seven-graph-790.out), [neutral-neighbor budget four](verify-code643-neutral-four-790.cjs) and [output](code643-neutral-four-790.out), [budget five](verify-code643-neutral-five-790.cjs) and [output](code643-neutral-five-790.out). All checkers use the unchanged pinned seed.
