# No 647-word code within four omissions of the 614-word checkpoint core

Let \(K\) be the intersection of the five 646-word [AppleLamps checkpoints](https://github.com/AppleLamps/codeword-research/tree/755b0e740e0ad8ada5997c80ab3225344c732f9c/results/a32.12.15-646-checkpoints), as in [batch 800](core614-two-trades-800.md). The problem is binary length 32, constant weight 15, minimum Hamming distance 12.

**Theorem (exact computer-assisted certificate).** Any such code containing at least 610 words of \(K\) has size at most 646. Exactly **34,989,888** size-646 codes attain this bound within that scope. This is not a global bound or a new size record.

## Candidate completeness and search pruning

A noncore word is available after omitting \(S\subseteq K\) exactly when all its blockers, meaning core words at distance below 12, belong to \(S\). Two independent complete scans of the \(\binom{32}{15}=565{,}722{,}720\) words agree, candidate by candidate and blocker by blocker. There are respectively **64, 43, 386, 1,386, 3,382** candidates with exactly zero through four blockers. The zero-blocker conflict graph has independence number 32 and 125,568 maximum independent sets, agreeing with batch 800.

For a code of size at least 646 with fewer than five omissions, its actual omission set must be a union of the blocker sets of the chosen noncore words, once all smaller omission numbers are verified not to support a 647 code. Otherwise some omitted core word blocks none of the chosen noncore words, so it can be put back to obtain a code of size at least 647 at the smaller omission number. This gives an induction starting at zero omissions. The verifier generates the exact closure under union of blocker sets of sizes at most four, discarding unions above four; any union can be built by successively adding sets that grow it. Each candidate omission set of size \(r\) that unlocks fewer than \(r\) positive-blocker words can also be discarded, since the retained core and zero-blocker part total at most \(646-r\).

For each remaining omission set, the checker explicitly branches over all mutually compatible subsets of its positive-blocker words. For each selected subset it removes incompatible zero-blocker vertices. It solves the resulting induced graph by exact include/exclude with component decomposition, multiplying counts across components and summing on equal optima. It checks the independence number of every queried induced zero-blocker graph independently via bipartite maximum matching. A code is counted only for its actual omitted set, so different rows and omission sets cannot double-count.

| Omissions | Unions before candidate-count test | Unions tested | Tying omission sets | Size-646 codes |
|---:|---:|---:|---:|---:|
| 0 | 1 | 1 | 1 | 125,568 |
| 1 | 40 | 40 | 20 | 1,054,176 |
| 2 | 1,160 | 831 | 169 | 4,172,784 |
| 3 | 26,932 | 13,043 | 854 | 10,500,336 |
| 4 | 542,677 | 182,392 | 2,997 | 19,137,024 |

The union pruning reduces the tested set counts even in batch 800's range, and the earlier exact optimum counts agree. None of the new checked sets attains 647.

## Replay

Reconstruct the sorted core using batch 800's pinned inputs and checker with the environment variable EMIT_CORE=core.hex. Its SHA-256 is aabbc7b7ebda6b63c495ce6ef1781b63e131b0d5ae0ddfe46da5f1ca2db9498f. Compile each C++ file with C++20 and optimization, with assertions enabled. Run the [high-bit bank/XOR scan](verify-core-four-bank-801.cpp) and the [recursive subset/intersection scan](verify-core-four-tuple-801.cpp) with core.hex as their sole argument. Redirect their standard outputs to candidates.txt and tuple.txt and compare after sorting with LC_ALL=C. Both print format: hexadecimal word, then zero-based blocker indices in ascending order. The sorted SHA-256 is d669519e48e5968bd5d89d17ef941b128e5abcbfae529333b0e8e862f26e6fc0.

Run the [union and independent-set checker](verify-core-four-trades-801.cpp) with core.hex candidates.txt. It also recomputes each supplied word's blocker set. See the [recorded replay](core-four-trades-801.out).
