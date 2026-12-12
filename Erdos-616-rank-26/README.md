# Erdős #616 at rank 26

12 December 2026 · Blake Stone math project · Computer-assisted proof proposal for review

[Six-page manuscript](proof.pdf) · [TeX](proof.tex) · [General vertex bound](geometry.md) · [Compressed certificate](proof.events.gz) · [Verifier](replay.cpp) · [Expected replay](replay.txt)

**Proposed theorem.** Every family of 26-element sets that needs at least six vertices to meet all its members contains a nonempty subfamily of at most **seven** members with empty intersection and union size at most **75**. Both bounds are sharp separately. There is no restriction on the number of edges or vertices in the original family.

It follows that $t(26)=5$ for [Erdős problem 616](https://erdosproblems.ai/problems/616). Every family satisfying the local condition at this rank admits a five-point transversal. The core construction of [Erdős, Hajnal and Tuza](https://doi.org/10.1016/0097-3165(91)90074-Q) needs all five. Page 1 checks this and both sharpness examples directly.

[Table through rank 30](../Erdos-616/README.md) · [Independent tests of intersection keys and trace splitting](audit/README.md)

## Why a finite calculation suffices

The [rank 21 proof](../Erdos-616-rank-21/README.md) propagates exclusions between ordered four-edge families with empty intersection. Call these quartets. At rank 26 the starting list has 1,459 labeled quartets in 116 permutation classes and 741,396 possible traces of a fifth edge, summed over one representative per class. Checking five-point avoidance against sixth edges removes 44 classes. Stopping there would leave 835 labeled quartets.

1. A pair of edges with smallest intersection forces a specific kind of quartet. It has two singleton triple intersections. All cells are fixed by two integers $1\le i\le j\le5$ with $i+j\ge6$. This leaves **nine** types. Five have already been excluded.
2. For each remaining type, specify five points that some edge must avoid. After choosing a possible trace of that edge, split the cells according to the new membership bit. Other five-point requests must still have answers in this same refinement. Trying the feasible splits rules out every option for a required request. This reaches nine labels in the last case. It uses only avoidance and previously derived restrictions, including the original seven-edge test.

| Type | Traces available at this step | Answers to the chosen request | Maximum labels examined |
|---|---:|---:|---:|
| $(2,4)$ | 1,561 | 9 | 8 |
| $(4,4)$ | 893 | 1 | 8 |
| $(3,4)$ | 1,923 | 13 | 8 |
| $(3,3)$ | 2,428 | 11 | 9 |

The last test checks every permutation of all nine required types. Other quartet types can remain on the list.

## Reproduce the result

With a C++17 compiler and gzip, run the following in this directory.

```sh
c++ -O3 -std=c++17 replay.cpp -o replay
gzip -dc proof.events.gz > proof.events
./replay < proof.events > observed.txt
cmp observed.txt replay.txt
```

The uncompressed certificate has SHA-256 digest `991a9496031b20184df9189d0eccd0afe64838d403221ddb4abe2caa2d61766b`. It contains 44,231 five-edge exclusions and 44 quartet eliminations. The checker reconstructs the census, tests 219,245,477 overlap assignments during replay and performs the recursive part itself. All string keys are compared in full.

Two negative controls should each exit with failure after zero verified events. They attempt an unjustified quartet removal and a five-point request exceeding one cell's capacity.

```sh
sed -n '2096p' proof.events | ./replay
sed -n '1s/ 7 11 29 30 14$/ 7 7 7 7 7/p' proof.events | ./replay
```

### Audit guide

- The masks and inequalities appear on pages 2–4. Every first-phase event begins with a letter and fourteen cell counts in mask order. For Q, five masks specify points the next edge must avoid. For E, another fourteen counts give a fifth edge, then five masks specify points to avoid, with bit 16 marking membership in that edge.
- In the second phase, `Node::derive` enumerates possible locations for each requested point after a split. `Node::split` checks all ways the answering edge could intersect the new label, including its overlap outside the previous union. `Node::possible` checks new pairs, triples, quartets and five-edge sublists.
- The search drops entire expensive requests and accepts unresolved branches at the depth limit. Both choices weaken the test. No partial list is used to reject a branch. A single request with every answer refuted suffices to reject its parent.

## Scope and next question

The [small-rank analysis](https://api.scinet.pub/f/e18b081e-6e0d-4664-a08e-3f2013f0897a) explains the first gap at 21. [Davis's general bound](https://itsdavis.com/solved-conjectures/results/erdos-616-local-transversals/proof/) still permits six at rank 26. We make no priority claim. External review and proof-assistant verification remain outstanding.

The [general reduction](geometry.md) treats ranks $5x+1+\delta$ with $0\le2\delta<x$. At $5x+1$ a putative family needing $x+1$ vertices must occupy at least $3x^2+12x+1$ points. For rank 31, decide whether the same method gives $t(31)=6$. A structural replacement for the final balanced case would help it scale.
