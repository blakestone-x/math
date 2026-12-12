# Big Math Research · 12 December 2026 · Checkpoint 04

[Results index](../SCOREBOARD.md) · [Research queue](../RESEARCH_PLAN.md) · [Previous checkpoint](Big-Math-Research-2026-12-12-03.md)

## Local transversals through rank 30

**The strongest results of this run are two proposed exact values, $t(21)=4$ and $t(26)=5$, for unrestricted uniform families in [Erdős problem 616](https://erdosproblems.ai/problems/616).** They give the [table through rank 30](../Erdos-616/README.md) together with the earlier bounds. The [small-rank analysis](https://api.scinet.pub/f/e18b081e-6e0d-4664-a08e-3f2013f0897a) identified 21 as the first gap. [Erdős, Hajnal and Tuza](https://doi.org/10.1016/0097-3165(91)90074-Q) supply the core constructions. The two exceptional upper bounds are the computer-assisted part of this table.

| Rank | Points allowed in the local test | Points sufficient to hit every edge | Proof and replay |
|---:|---:|---:|---|
| 21 | 60 | 4 | [Manuscript](../Erdos-616-rank-21/proof.pdf) · [Certificate and code](../Erdos-616-rank-21/README.md) |
| 26 | 75 | 5 | [Manuscript](../Erdos-616-rank-26/proof.pdf) · [Certificate and code](../Erdos-616-rank-26/README.md) · [Verifier tests](../Erdos-616-rank-26/audit/README.md) |

For either rank, a family requiring one more point has a witness of failure on at most seven edges spanning at most the indicated number of points. Both constants are sharp separately. At rank 26, for example, all 26-subsets of 31 points need six points to meet them, even though any six members intersect. The constructions and full quantifiers are on the first page of each manuscript.

### What forced the obstruction

If every $x$ points can be avoided, covering one edge by six sets of at most $x$ points gives an empty intersection on at most seven edges when $r=5x+1$. Count repetitions of points in a smallest such family. The local union bound forces a quartet. At rank 21 the [replay](../Erdos-616-rank-21/replay.txt) excludes all 355 labeled possibilities via 9,673 exclusions of five-edge configurations and 34 quartet deletions. It checked 3,556,196 overlap assignments. Regenerating the events gave identical uncompressed bytes.

At rank 26 the same approach encountered a genuine limitation. The first phase of the [certificate](../Erdos-616-rank-26/replay.txt) checked 219,245,477 overlap assignments but still left 835 labeled quartets. A pair of minimum intersection forces two added edges with different singleton traces. At the local cutoff the repetition budget is exhausted exactly, so their outside parts are disjoint. This leaves just nine possible quartet types. Five are already excluded by phase one.

The four remaining types require simultaneous consistency. Choose an edge avoiding a specified five-set. Its trace splits each old cell, so every retained avoidance request must still have an answer after each feasible split. The recursive checker reached nine labels for the balanced type $(3,3)$. The local hypothesis is used only for subfamilies of at most seven edges. A whole request may be dropped in an expensive branch, but a partially enumerated list can never be used to prove impossibility.

Both rank checkers rejected damaged inputs. Separate tests of the recursive checker compared masks with direct set intersections and enumerated all allowable refinements for 2,000 small test cases under an undefined-behavior sanitizer. The [general vertex bound](../Erdos-616-rank-26/geometry.md) is independent of the computation.

**Next problem.** Decide $6\le t(31)\le7$. A counterexample to the lower value needs at least 181 vertices. The same minimum-pair argument forces one of twelve quartet types. Generate the required traces for every small pair intersection early, before expanding arbitrary fifth edges. Seek a structural replacement for the last balanced-case computation.

## Other Erdős results

### Projective specialization of #616

For edges consisting of all projective points of $m$-dimensional vector subspaces, we get the [classification for every prime power and every $m\ge3$](../Erdos-616-binary-flats/proof.pdf). The three binary dimensions expressly excluded from [Yi Yu's abstract](https://aixiv.online/abs/2612.01467) give **3, 15 and 31** for $m=5,7,9$. Other parameter ranges are presented as recoveries. The case $m=5$ is an exception to the usual formula. The [sharp cutoff](../Erdos-616-binary-flats/cutoff/README.md) in ambient dimension eight is 98 for the transition from three to two. At 97 a [nine-edge example is minimal](../Erdos-616-binary-flats/cutoff/minimum.md).

A degree-only union bound for the binary packing in dimension ten was too weak. Counting moves separately in the two directions between subspaces that avoid a fixed set and those that meet it gives an overall failure bound below $1/60000$. The [packing lemma](../Erdos-616-binary-flats/packing.md) is existential. Its numerical inequalities were checked exactly. Finding a small explicit packing with the same guarantee is open here.

### Nine-vertex windows in #614

The [proposed asymptotic](../Erdos-614-nine-vertices/README.md) is $\binom n2-f(n,7)\sim(n/2)^{4/3}$, with upper error $O(n)$ and a bipartite stability theorem. Short even cycles can occur. The [proof](../Erdos-614-nine-vertices/proof.pdf) controls repeated three-edge paths by bounding six-cycles locally and then counting triangles among unique endpoint pairs. The [finite checks](../Erdos-614-nine-vertices/verification.txt) include all 32,768 labeled graphs on six vertices. They test counting identities.

[Shmalo's abstract](https://aixiv.online/abs/2612.03601) gives the order for $k=7$. The full preprint was inaccessible during the comparison, so the priority of the leading constant was not established. The constructions show a linear surplus with coefficient $1/3$ on a subsequence. Determine whether that coefficient is the best possible upper error as well.

### Distinct multiples in #709 and #711

The [proposed proof](../Erdos-709-711-progressions/proof.pdf) gives a full matching in every interval of $\lceil Cn^{1/3}\rceil M$ consecutive integers for arbitrary distinct positive divisors with maximum $M$. On $1,\ldots,n$ this gives $O(n^{4/3})$. The earlier [Chen–Korsky path count](https://arxiv.org/abs/2607.26450) incurs a subpower factor. A direct divisor-count estimate can also depend on $M$. We split by prime valuations, keeping disjoint sets of available integers and paying for their loss through concavity. The [all-length argument](../Erdos-709-711-progressions/README.md) includes an early stopping rule and a sieve for the surviving three-term progressions.

The [fixed-length supplement](../Erdos-709-711-progressions/fixed-length/README.md) gives exact formulas for clustered moduli via sums of projection sizes. The exact two-block matching formula is prior work of [van Doorn, Li and Tang](https://arxiv.org/abs/2603.28636). Neither the correct growth of the multiplier in #709 nor the near-linear interval target in #711 follows from these results.

## Six advances in existing projects

| Project | Result and boundary |
|---|---|
| [Sun's circular labels](../Sun-binary-quadratics/README.md) | In every binary dimension $d\ge4$, exactly the maps $Lx+c$ with $L\ne I$ work. Pure quadratics with nonzero leading coefficient work precisely at $d=2$ and $d\ge4$. Construction and reduction extend the earlier finite certificates. |
| [Gray–Fibonacci](../A265387/accumulation/README.md) | Infinitely many ratio limits for each recurrence from any positive seed pair. A separate backward argument controls the two expansions of a dyadic number. The [effective bounds](../A265387/accumulation/effective.md) do not determine the cardinality of the limit set. |
| [Constant-weight codes](../constant-weight-extensions/README.md) | Integer certificates improve 36 upper bounds displayed in [Brouwer's tables](https://aeb.win.tue.nl/codes/Andw.html), including 573 to 564 at $(32,12,11)$. Two counts agree on 981 averages. No claim of global records. |
| [Krizek A245212](../A245212-small-dyadic/README.md) | For four prime factors the proof excludes all exponents of two from two through nine, with no bound imposed on the odd variables. Interval pruning leaves 76,654 final tests and zero hits. Together with the earlier exclusions a four-prime counterexample must be divisible by 1024 and coprime to three. |
| [Franel sums](../Franel-higher-limits/README.md) | A binary expansion through every fixed order for both parities. For odd pairs the corrected approximation $2U_q-U_{q+1}$ has error of exact valuation $2q-4$ from $q=5$. Convergence of the full series is a separate question. |
| [Shifted Hankel determinants](../Shallit-Hankel/extensions/README.md) | **Attribution correction.** [Cora and Jeffrey Shallit](https://arxiv.org/abs/2612.10148v2) solved Problem 43 and announced the seven-letter word. Our proof shows its determinants avoid divisibility by 121 at even shifts and 9 at odd shifts. Six letters remain a target. |

All papers are AI-assisted research drafts. Internal reviews, exact replays and finite diagnostics are distinguished in the linked projects. There is no claim of independent external acceptance, formal proof-assistant verification of this batch, or priority over all recent work.

## Publication record

[Circles, ratios and codes](https://github.com/blakestone-x/math/commit/29956f12b96683dddeb8aae773c5be786d3919d5) · [Divisor sums, Franel and Hankel](https://github.com/blakestone-x/math/commit/3db429c650ceb1102d8e09b7d6909ab5815d7883) · [Rank 21](https://github.com/blakestone-x/math/commit/3da35252635e9a734639be743c12180621070869) · [Projective flats and #614](https://github.com/blakestone-x/math/commit/6a07dd24148d4b676e43ab5caf25ec315c4c6d21) · [Distinct multiples and cutoff](https://github.com/blakestone-x/math/commit/bc7db192b0a79dd86ab11542bca4f524376457ea) · [Fixed-length intervals](https://github.com/blakestone-x/math/commit/b7c230c0ed68b5ab9f5edf508df942814e854b42) · [Rank 26](https://github.com/blakestone-x/math/commit/26fbddceca4b0985744e2b3ee6a83c520dbb09d2) · [Table and audit](https://github.com/blakestone-x/math/commit/10c41c293ea5e0483e52ee3b6d3a65d9da725bd6)
