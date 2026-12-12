# Erdős #616 at rank 21 — a proposed exact answer

*Blake Stone math project · 12 December 2026 · Computer-assisted proof proposal with AI assistance awaiting independent review*

[Five-page proof](proof.pdf) · [Editable TeX](proof.tex) · [Certificate](proof.events.gz) · [Verifier](replay.cpp) · [Recorded replay](replay.txt) · [Search program](generate.cpp)

**Proposed theorem.** Every family of 21-element sets with transversal number at least five has a nonempty subfamily of at most **seven** sets with empty intersection and union size at most **60**. Both constants are sharp separately. There is no bound on the total number of sets or vertices.

Consequently the answer to [Erdős problem 616](https://erdosproblems.ai/problems/616) at $r=21$ is $t(21)=4$. Under the hypothesis that every nonempty subfamily on at most $3r-3=60$ vertices has a common vertex, four vertices suffice to meet all the sets. Four are sometimes necessary.

## Why the finite obstruction suffices

Suppose every four vertices can be avoided by some edge. Cover one edge by six four-sets and avoid each. Thus a minimum family with empty intersection has size $k\le7$. Covering a pair intersection of size $p$ in the same way gives $k\le2+\lceil p/4\rceil$. Counting repetitions in a minimum family forces $k=4$ under the putative local condition. The proof on page 2 explains why this reduction preserves the sharp seven-edge bound.

There are 355 labeled patterns for an empty-intersection quartet that satisfy the preliminary inequalities, or 34 up to permutations. Every triple cell has size at most four, so there must be an edge avoiding a whole triple cell. There are 50,953 candidate traces of this fifth edge, summed over one representative per quartet class. The fifth edge can coincide with an earlier edge.

The crucial step is to demand a **sixth edge** avoiding four specified vertices after the fifth trace has been chosen. The four vertices include a complete starting triple cell, so that the sixth edge also comes from the candidate list. The verifier tries every possible overlap between the fifth and sixth edges in each cell, including an unrestricted overlap outside the starting union up to the available sizes. When none works it excludes this five-edge pattern under every relabeling.

The exclusions propagate between different starting quartets. A calculation confined to one quartet at a time had left surviving patterns. The certificate uses 9,673 five-edge exclusions and 34 quartet deletions. The replay tests 3,556,196 assignments of overlap counts. No quartet survives.

## Reproduce the proof

Use a C++17 compiler and gzip. The verifier uses the standard library. It does not call or include the search program.

```sh
c++ -O3 -std=c++17 replay.cpp -o replay
gzip -dc proof.events.gz > proof.events
./replay < proof.events > observed.txt
cmp observed.txt replay.txt
```

The verifier reconstructs the starting list by enumerating intersection sizes and inverting the resulting sums to obtain cells. The search program uses the opposite direction, choosing cells first. It can regenerate the certificate from scratch.

```sh
c++ -O3 -std=c++17 generate.cpp -o generate
./generate > regenerated.events
cmp regenerated.events proof.events
```

The SHA-256 digest of the uncompressed event file is `9cb9b363cfc30baa30078b034e61dc05a2cad519663985cc4ae8e4e18f0815a8`. The verifier checks the logic of the events directly. It does not rely on this digest or a precomputed target count.

Two negative controls should both return nonzero. The first tries to delete a quartet before any supporting exclusions. The second removes the penultimate event.

```sh
sed -n '153p' proof.events | ./replay
sed '9706d' proof.events | ./replay
```

### Reading the certificate

Each line starts with an event letter followed by the 14 cell sizes of an ordered quartet. Cells are numbered 1 through 14 by adding the membership bits $1,2,4,8$ of the four edges. Mask 15 is empty. Mask 0 lies outside the union.

- **Q** deletes this quartet up to permutation. The verifier must find no remaining fifth-edge candidate.
- **E** adds 14 counts for the proposed fifth edge in these cells and then four mask numbers for the points to avoid. Bit 16 indicates membership in the fifth edge. Repetitions mean distinct points in the same cell. The verifier checks the capacities, the whole-triple condition and the impossibility of a sixth edge avoiding those points.

For example, the first line ends with `7 30 30 30`. It asks for one point in the first three edges outside the fifth, and three points in edges two, three, four and five. The first point exhausts cell 7. The order of events matters because exclusions may use only previously established exclusions.

The tables store every labeled permutation. For the five-edge patterns the 25 pair, triple and fourfold intersection counts are sufficient because individual sizes are 21 and the common intersection is empty. Membership in the exclusion set is tested by exact equality of the entire byte string. The main audit points are equation (3) on page 4, the projection of six labels onto five and the restriction on a ban that forces the sixth edge to lie in the candidate list.

## Context and limits

[Erdős, Hajnal and Tuza (1991)](https://doi.org/10.1016/0097-3165(91)90074-Q) supplied the core constructions and the upper bound $\lceil r/5\rceil$. The [rounding matters](https://erdosproblems.ai/wiki/problems/extremal_graph_theory/E0616). An [August 2026 analysis](https://api.scinet.pub/f/e18b081e-6e0d-4664-a08e-3f2013f0897a) points out that the full construction covers ranks 11 and 16 and places the first remaining gap at 21. The [effective upper bound reported by Cinna Davis](https://itsdavis.com/solved-conjectures/results/erdos-616-local-transversals/proof/) still gives five at rank 21.

Page 1 verifies the lower examples directly. All 21-subsets of 25 points show why six edges cannot suffice. The core construction on 13 points with nine core points and twelve private points per edge shows why 59 vertices cannot suffice.

This result concerns rank 21. It leaves the asymptotic coefficient and the general extremal function unresolved. See the [table through rank 30](../Erdos-616/README.md). The [rank 26 follow-up](../Erdos-616-rank-26/README.md) obtains $t(26)=5$ by refining simultaneous avoidance requests. Its [minimum-pair lemma](../Erdos-616-rank-26/geometry.md) works across a range of ranks. No proof assistant has verified the argument, and no priority claim is made.
