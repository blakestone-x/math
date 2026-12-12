# Explicit edit codes | 12 December 2026

[Project](../explicit-edit-codes/README.md) · [Scoreboard](../SCOREBOARD.md) · [Reproduction guide](../explicit-edit-codes/tests/README.md)

## Priority correction

Our initial literature search missed the November GitHub preprint. The claim that the leading coefficient $2t-1$ still needed an explicit construction was outdated. Eyal En Gad's [explicit-code paper, Theorem 1.1](https://github.com/eengad/deletion-codes-lean/blob/00ed87c61525c2de65b45c4d84466d63cc16f83e/paper/explicit_codes_2t_minus_1.pdf) already gives that result for every fixed $t,b,q$ in the same channel. Its [formal statement](https://github.com/eengad/deletion-codes-lean/blob/95c6d86fa53a0486dc17685242953a7ff44be4b4/DeletionCode/Explicit/Statement.lean) and [channel definition](https://github.com/eengad/deletion-codes-lean/blob/95c6d86fa53a0486dc17685242953a7ff44be4b4/DeletionCode/Burst/Channel.lean) agree with that scope. We did not independently rebuild the Lean development. It gives no verification of our proofs.

The earlier [existence result](https://arxiv.org/abs/2609.19493v2) supplies the local substring geometry and three-window reconstruction. [Bui et al., §5](https://arxiv.org/html/2610.15631v2#S5) asked about combining that work with seed recycling. [Gabrys et al.](https://arxiv.org/abs/2611.04023v1) attained the binary $2t$ coefficient with a constant additive term. [Xie and Chen, §1.3](https://arxiv.org/html/2611.16835v1#S1.SS3) asked for the explicit $2t-1$ coefficient. The subsequent November paper supersedes that target.

## Remaining contribution under review

Section 10 of En Gad's explicit-code preprint asks for a lower-order constant independent of alphabet size. Our [main paper, Corollary 2](../explicit-edit-codes/Explicit-Edit-Codes.pdf) proposes $1040t+1033$ as a sufficient multiplier of $\log_q\log_q n$. The threshold for that formula can depend on $q,t,b$. Theorem 1 gives a different simultaneous bound when $q$ and $b$ vary. The [growing-span supplement](../explicit-edit-codes/Growing-Edit-Length.pdf) separately makes the $2tb$ cost explicit when $q^b\le n$.

The [matching algorithm](../explicit-edit-codes/Matching-Local-Changes.pdf) addresses the cost question with a proposed $\widetilde O(n^t)$ time and space bound at fixed parameters on a word RAM. En Gad §8.10 gives conservative bit-operation upper bounds for his construction, including a large exponent for a core enumeration. Those are neither lower bounds nor timings. We do not infer a measured speedup or claim priority over all possible concurrent work.

## Proof checks that matter

- En Gad's explicit construction closes a linear space over the ternary field, chooses a public hash by conditional expectations and shortens rejected words. In this construction a set of substrings is closed under surviving rules. A canonical binary parity vector separates nearby accepted words. A rejection constrains a matrix whose bits carry data.
- Closing the support can produce extra conflicts. In the small experimental model, 137 rejections arose at vertices isolated in the original equal-hash graph. Coloring the original graph alone would leave a gap. Section 4 extracts witnesses in activation order for the enlarged set. Review the dependency stop, the large-block stop and recovery before the seed is known.
- Counting bad seeds alone would not give a polynomial-time encoder. The description of $R$ independent changes must fit in $rR-1$ bits, including metadata. Pivots then save $rR$ seed bits. The inverse cuts one bit earlier than the encoder. An all-failure trajectory has its own terminating representation.
- The faster proof uses a fixed payload and a bounded reservoir. Constructing a full conflict list, pairing every entry of a hash bucket, or inverting the payload index at every predecessor would defeat the claimed time bound.

## Evidence and limits

Fourteen programs reproduced their recorded outputs. The tests include an integrated restricted-catalogue experiment with both stopping cases, nested recovery to depth eight, and negative controls. The test catalogue omits the irregular-record prefilter. These experiments support inspection of the mechanisms. They do not establish the theorem for all lengths.

For $q=t=2$, $b=1$ and the hypothetical $n=2^{64}$, the conservative main parameters cost 51,419 redundant bits. The [optional compact format](../explicit-edit-codes/compact.md) yields an [arithmetic estimate](../explicit-edit-codes/tests/uniform_check.txt) of 813 bits in that same construction, with a seed still requiring about 329 billion bits. This compares formulas within this work. The compact encoder has not been implemented. There is no practical storage or latency benchmark.

## Next independent checks

Reconstruct the enlarged-system witness and compact traversal from the specifications alone. Implement a second decoder that rejects invalid descriptions before allocating storage. Compare the simultaneous alphabet bound with new manuscripts, including revisions outside arXiv. A separate research goal is to preserve every message as an unchanged prefix. The leading-coefficient gap to the packing bound remains open.
