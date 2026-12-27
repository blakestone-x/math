# Pinned distances on rows and branching graphs

[42-page review draft](rows-and-branches.pdf) · [LaTeX](proofs.tex) · [Project index](../README.md) · 27 December 2026

These are AI-assisted proof candidates for independent review. Let $P$ be a set of $n$ points in the plane, $D_x(P)$ the number of positive distances from $x$ into $P$, and $L=\log(2n)$. For a fixed connected simple graph with $v$ vertices and $k$ bridges, count labeled lists of edge lengths from injective drawings. The target lower bound is $\gg_G n^{v-1}/L^{k/2}$.

**Two gaps remain.** We have no proof that every planar set contains a pin with $\gg n/\sqrt L$ distances. We also lack the graph bound for all graphs on arbitrary planar sets. A pooled count of length lists does not exhibit a single pin with many distances. None of the estimates below removes that distinction.

## Results on pins

| Target set | Proposed conclusion | Proof |
|---|---|---|
| Covered by $R\le n^{1/2-\delta}$ arithmetic progressions of at most $n^C$ terms, in arbitrary directions | At least $n/8$ distances from every point of the plane except at most $2(R-1)^2$ locations. Any dense family of drawings has $\gg n^{v-1}$ lists. | [Exterior pins](few-progressions.md) |
| Thick rows along one direction with the row origins on any transverse line, at arbitrary levels | $\sum_x D_x(P)\gg n^2/\sqrt L$ | [Oblique rows](oblique.md) and [simultaneous specialization](oblique-specialize.md) |
| Thick horizontal rows with independent rational shifts whose denominators have at most $B$ distinct prime factors | Same aggregate bound, with no bound on the individual exponents beyond the denominator size | [Squarefree case](rows-more.md) and [prime powers](rows-powers.md) |

Here $C,\delta,\alpha,B$ are fixed positive parameters. On a thick row there are $m_j\ge n^\alpha$ integer labels within an interval of length $C m_j$. The oblique case requires the union of the integer labels to have diameter at most $n^C$. The rational-shift case requires total horizontal span and each denominator at most $n^C$. All statements allow similarities. The two row hypotheses are different. For example the oblique case permits irrational shifts tied to the heights.

The progression proof uses elementary conics, ideal divisibility and a weighted count of bisector intersections. It stands independently of the proposed global distinct-distance and hinge arguments. The row proofs use the cited arithmetic lemmas, including the split-prime estimate and the one-band sieve. For those rows the same order of pinned distances holds outside any prescribed small fixed fraction of pins, with a constant depending on that fraction. [Graph assembly, §4](../pinned-604-additive-sets/extensions.md) gives the target on these sets for every tree, and for all fixed connected graphs with the additional bridgeless drawing input.

## What changes for graphs with long branches

Contract each component left after deleting the bridges and put the bridges back. Suppose the resulting tree has at most three leaves. This includes paths of any fixed length and three branches of different lengths meeting at a single component. When a fixed positive fraction of the points is already in the slowly growing arithmetic box of [the main argument](spider.md), the proposed lower bound has the exact exponent $k/2$. A matching upper bound forces a positive fraction into a box of bounded parameter and degree.

The [three-arm calculation](star-new.md) illustrates the method. The [general proof](spider.md) bounds the paired comparison operator on $L^p$ for $4/3<p<4$. One tests rare lengths at a single end, then carries the resulting count through intervening components. See also the [scale check](scale.md). For four bridges in series this reaches the exponent $2$ inside the box. For arbitrary sets compare the separate [longer-path argument](../hinge-transfer/next/longer.md) with exponent $2+\epsilon$ at four bridges.

**Dependencies.** The box argument depends on the specified geometric, arithmetic and entropy estimates in [Liam Price, version 1](https://hexagonmath.org/2612.03581v1) ([PDF](https://hexagonmath.org/pdf/2612.03581v1), [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)) and the linked repository drafts. Price's preprint is AI-generated. The inputs have not been independently certified. Neither its ordinary distance statement nor its inverse conclusion alone would justify this argument.

The [separate weighted incidence estimate](better-norm.md) addresses part of the earlier reduction to an arithmetic box. It requires a consistent order of matched endpoints. Interchanging the two target endpoints in the motion test amounts to a partial transpose, which can change the operator norm. The final section identifies the uses that still need both orders. Even within a box the present propagation proof leaves four or more leaves untreated in general.

## Reproduction

Run each Python script with assertions enabled, using Python 3.10 or later. The corresponding text files record the expected output.

| Script | Checks |
|---|---|
| [check_progressions.py](check_progressions.py) · [output](progressions-results.txt) | Conic ranks, weighted bisectors and split-prime allocations |
| [check_oblique.py](check_oblique.py) · [output](oblique-results.txt) | Correspondence polynomials, branch cases, negative orders and Gaussian examples |
| [check_powers.py](check_powers.py) · [output](powers-results.txt) | Choice of origins, negative-order differences, rotation lists and reversed sieve |
| [check_star_new.py](check_star_new.py) · [output](star-new-results.txt) | Coincident and distinct attachments and selection by degree |
| [check_spider.py](check_spider.py) · [output](spider-results.txt) | Propagation versus direct enumeration and exact exponent arithmetic |

The finite checks do not establish the asymptotic estimates or validate the cited manuscripts. The review draft collects the nine notes, with links to their individual sources. To rebuild it, run pdflatex twice on [proofs.tex](proofs.tex), then run [cover.py](cover.py) with ReportLab and pypdf installed.
