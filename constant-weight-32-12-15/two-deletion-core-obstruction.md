# A 549-of-551 obstruction to extending seven length-32 checkpoints

**Claim (computer-assisted, conditional).** Let `C` be the intersection of the seven 646-word checkpoints named in the accompanying verifier. If a binary length-32, constant-weight-15 code of minimum Hamming distance at least 12 contains at least 549 words of `C`, then it has size at most 646. Equality is attained. No upper bound of 646 on the unrestricted problem is asserted.

## The fixed core

The [source checkpoints](https://github.com/AppleLamps/codeword-research/tree/755b0e740e0ad8ada5997c80ab3225344c732f9c/results/a32.12.15-646-checkpoints) are from the AppleLamps/codeword-research project. The seven files are the Antigravity replay checkpoint, the AB/K3 checkpoint and the five K2 checkpoints. They share exactly 551 distinct words. Their intersection is embedded in the verifier for offline reproduction. Its SHA-256 is `b5f6092222433c2ce7bf08032ed6aa8828af126207d7882ad1782225b267ecdb`, hashing the ascending sequence as eight lowercase hexadecimal digits and LF per word.

For a weight-15 word outside `C`, a *blocker* is a member of `C` at distance below 12. Partition the 32 coordinates into two groups of 16. Enumerate all 65,536 high halves and exactly the low halves of weight 15 minus the high-half weight. This covers all 565,722,720 ambient words once. Count blockers by adding Hamming distances of the halves. Discarding candidates after their third blocker leaves the zero-, one- and two-blocker lists unchanged. Excluding the core itself gives exactly 224 zero-blockers, 274 one-blockers and 1,647 two-blockers. The canonical hash of the zero-blockers is `852ef6d02c063ed6590b255cfea2f9dd9bc66059b9483359a5732116c76856cd`.

Join zero-blockers whose distance is below 12. The resulting conflict graph has 573 edges. Its maximum independent set has size 95, so a code containing the whole core has size at most 551 + 95 = 646. The verifier computes the independence number by exact recursion. For a split vertex, one branch discards it; the other selects it and deletes its closed neighborhood. Components can be solved separately. A vertex of degree zero or one can always be selected by exchange. If the closed neighborhood of `u` is contained in that of an adjacent `v`, then `v` can be discarded: replace `v` by `u` in any solution containing `v`. These identities use no numerical optimization, tolerance or external solver.

## Relaxing one core word

Suppose the code omits just one core word `c`. All its outside words lie in the zero-blocker list or have unique blocker `c`. To reach size 647, it needs at least 97 outside words, at least two with unique blocker `c`. For each of the 551 possible choices of `c`, enumerate every mutually compatible subset `S` of two or more one-blockers with unique blocker `c`. There are just 78 such subsets across all choices. From the zero-blocker graph discard all vertices conflicting with `S`; call the induced graph `G_S`. The verifier checks exactly that `|S| + α(G_S) ≤ 96` for all 78. Choosing as `S` the full one-blocker portion of any proposed size-647 code gives a contradiction. Each source checkpoint proves attainability without deleting a core word.

## Relaxing two core words

If exactly two core words are absent, reaching 647 needs at least 98 outside words, at least three with blockers. For each of the 151,525 unordered removal pairs, form the list of all noncore words with nonempty blocker set contained in that pair. Even the longest such list has only ten words. Enumerate all mutually compatible subsets `S` of size at least three: 28,371 subsets across all pairs, counted separately where they occur. The maximum extension in the zero-blocker graph is again its independence number on the vertices compatible with `S`. The verifier proves `|S| + α(G_S) ≤ 97` in every case. For speed it first partitions the available graph into cliques greedily: any independent set uses at most one vertex of each clique. Where this bound is insufficient (12,836 cases), exact independence recursion gives the required upper bound. Taking `S` to be the entire nonzero-blocker portion of any purported extension excludes size 647.

**Scope.** Arbitrarily many of the remaining 95 words can be exchanged, and the verifier searches outside any affine parent code. An improvement over 646 must omit at least three of the 551 specified common words; it need not resemble these checkpoints at all. This is a search exclusion, not a new unrestricted lower or upper bound.

**Reproduction.** Run `python3 verify_549_core.py` with Python 3.10+ and Node.js on PATH, no packages required. Optionally pass the directory of the seven pinned checkpoint files to verify the intersection and the seven witness codes. The two-deletion graph stage took about 2 min 38 s on the review machine.


A clean independent replay with all seven pinned sources validated the 28,371 compatible subsets and finished in 172 seconds. For a quicker replay of the weaker one-deletion result, see [verify_550_core.py](verify_550_core.py).
