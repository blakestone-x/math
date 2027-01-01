# Rooted Ising cumulants on arbitrary covers of a cactus

1 January 2027 · Blake Stone math repository · AI-assisted research with Codex

**Proposed theorem.** In every finite cover of a cactus, every zero-field signed spin cumulant of even order increases weakly when one mark is fixed at a chosen lift and the others are summed over their fibers. The increase is strict for every list, including lists with repetitions, exactly when the chosen lift lies in a component covering the base more than once. The permutations around the cycles can have arbitrary order and need not commute.

The same statement holds if **each block carrying nontrivial transport is a cycle**. Other blocks can be arbitrary. A cycle of two parallel edges is allowed. All pair interactions are positive and finite. We also prove closure under attaching any graph with trivial transport at a single vertex.

[Proof](proof.md) · [Exact checks](check.py) · [Recorded results](checks.txt) · [Scope and earlier approaches](notes.md)

## What this settles

This proves the indicated cases of [Watanabe, Conjecture 12.5 and equation (12.4)](https://arxiv.org/pdf/2612.02542v2), including the pointwise comparison at one lift and every even order. The [previous block proof](../Watanabe-Rooted-Lee-Yang-Moments-Locality-and-Covers-20261226/blocks/cactus.md) reached arbitrary cycle lengths for pointwise imaginary magnetization. Its coefficient argument allowed at most three sheets in each permutation orbit. The proof here removes that restriction for **cumulants**.

The key operation is to eliminate the last vertex of a pendant cycle. The two incident edges go to the same vertex downstairs. Upstairs the two ends can differ, leaving a positive bond between lifts of that vertex. Deleting this bond can only lower the signed cumulants. Replacing one mark by its conditional mean and then recovering repeated marks makes the argument work for every order.

[Left to Solve](https://lefttosolve.com/p/lee-yang-first-zero-covering-conjecture) asks about the first zero for **all** finite covers. For cacti the first-zero inequality was already proved by Watanabe. Our [separate rank-seven paper](../Lee-Yang-Covers-Rank-Seven-20270101/manuscript/review.pdf) addresses another class of bases. This result concerns zero-field cumulants. The general first-zero question, general rooted cumulant question and long-orbit strong-field moment comparison remain open in this work.

## Checks

Run `python -B check.py` with Python 3.10 or newer and the standard library. The script compares 46,700 rooted cumulants on connected examples and 1,280 on a trivial cover, using integer arithmetic after clearing powers of the partition functions. It tests all root lifts, counts multisets of other marks once and includes repetitions. It checks all even orders through eight on two examples and through six on the rest.

The examples include noncommuting four-cycles, a five-cycle acting with a four-cycle, and a complete four-vertex block with trivial transport. The checks confirm specific examples. The argument for unbounded order is analytic and does not require them.
