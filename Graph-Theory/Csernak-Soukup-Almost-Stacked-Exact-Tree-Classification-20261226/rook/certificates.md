# Path certificates for square boards

## A choice of starts

Use the notation of §1 of the [main argument](rook.md). There are initially $P$ source pairs and a set $S$ of odd cells, with $z=k^2-|S|=2P-1$. Each sweep consumes the set-aside pebbles of a path and reduces the number of pairs by at most one. Every sweep leaves at least one pair.

Suppose a part $T\subseteq S$ admits paths through exactly its cells starting at each cell of a set $X$. Let $q$ be a lower bound for the current number of pairs.

* If $q\ge2$, it suffices that $X$ meet **more than $k-q$ rows or more than $k-q$ columns**. Two sources on a common line permit any start. Otherwise the pairs occupy at least $q$ distinct rows and at least $q$ distinct columns. On the side with the stated bound, some line meeting $X$ must then contain a source. If that source is at the chosen start, merge it with any second source at a common neighbor to get the sweep going. Otherwise the source can move directly to the start.
* If $q=1$, it suffices that every board cell have a neighbor in $X$. Then even a lone pair can start directly.

Thus, for $q\ge2$, a nonempty row part of size at least $k-q+1$ can always be swept. Its possible starts meet that many columns. At $q=k-1$ **any path of at least two cells** works, since reversing it gives two distinct starts. Two rows sharing a column of odd cells can be combined into a path by ending the first row and beginning the second in that column.

## An independent finite check for sides three, four and five

For a fixed board $S$, a certificate partitions $S$ into an ordered list of parts $T_1,\ldots,T_m$, with $m\le P$. Each part comes with one or more paths, each visiting the part exactly once. For $T_j$, apply the choice-of-starts test to the list of first cells with $q=P-j+1$. This suffices by induction regardless of where previous sweeps left their pairs. In particular this check covers source pairs of arbitrary multiplicity, including pairs on odd cells. The empty board has an empty certificate.

[The verification program](verify_small_rooks.py) generates these witnesses and checks them independently of the search. The checker tests each partition and each path directly in coordinates, then checks the sufficient condition on the starts. The program needs only Python 3.10 or later and its standard library.

```sh
python3 verify_small_rooks.py
```

For a separate replay, export JSON and run the checker without the search.

```sh
python3 verify_small_rooks.py --save small-rooks.json
python3 verify_small_rooks.py --check small-rooks.json
```

The JSON is keyed by side length. Each record consists of the list of cells of $S$ and the ordered groups of alternative paths, with cell $ki+j$ representing row $i$ and column $j$ indexed from zero. The search tries components, rows, columns and individual lines separated from the rest. It uses limited backtracking to find paths. A missed witness would terminate the run with an error.

**Exhaustiveness.** Row and column permutations preserve adjacency and the entire sweep test. To count the boards certified by each witness, the checker takes every column permutation of its zero-one matrix and sorts the rows. Distinct resulting matrices describe disjoint row-permutation classes. A sorted matrix with row multiplicities $m_1,\ldots,m_b$ represents $k!/\prod_i m_i!$ boards. The checker rejects overlaps between representatives and sums these counts. Every counted board has odd complement. Toggling one fixed cell interchanges the two parities, so attaining $2^{k^2-1}$ boards proves exhaustive coverage.

| Side | Witnesses up to row and column permutations | Distinct sorted matrices | Labeled boards | Individual paths checked |
|---:|---:|---:|---:|---:|
| 3 | 18 | 60 | 256 | 31 |
| 4 | 144 | 1,920 | 32,768 | 224 |
| 5 | 2,812 | 188,496 | 16,777,216 | 3,508 |

The computation checks these three finite cases independently of the case analysis. The universal proof uses no search. The Lean arithmetic file for the main argument covers selected inequalities there. The path certificates and the full graph theorem have not been formalized in Lean.
