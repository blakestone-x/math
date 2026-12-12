# Big Math Research · 12 December 2026 · Checkpoint 05

[Rank 31](../Erdos-616-rank-31/README.md) · [Second verification of 21 and 26](../Erdos-616/verification/README.md) · [Prior checkpoint](Big-Math-Research-2026-12-12-04.md) · [Scoreboard](../SCOREBOARD.md)

## What we can claim

We give computer-assisted proofs for two exact cases of Erdős #616, $t(21)=4$ and $t(26)=5$. They were proposed in the previous checkpoint. This checkpoint adds a second implementation. The corresponding table is complete [through rank 30](../Erdos-616/README.md). At rank 31 we prove necessary conditions and have no example requiring seven points. No claim here settles the whole numbered problem.

All new results below are AI-assisted proof proposals for external scrutiny. An exact certificate proves only what its mathematical reduction and checker establish. Independent human review, proof-assistant certification and priority are not claimed.

## 1. A single mandatory type at rank 31

In the terminology of [Erdős, Hajnal and Tuza](https://doi.org/10.1016/0097-3165(91)90074-Q), a transversal is a set meeting every edge. The [problem](https://erdosproblems.ai/problems/616) requires every nonempty subfamily covering at most $3r-3$ points to have common intersection. See the [earlier small-rank analysis](https://api.scinet.pub/f/e18b081e-6e0d-4664-a08e-3f2013f0897a) and [Davis's general bound](https://itsdavis.com/solved-conjectures/results/erdos-616-local-transversals/proof/).

At rank 31 we even allow the test to stop after seven edges. Suppose no six points meet every edge. A minimum pair $A,B$ meets in seven points. For each point choose an edge meeting the pair intersection there alone. These seven companions have disjoint 18-point parts outside $A\cup B$. For any two companions $C,D$ the numbers $|A\cap C\cap D|,|B\cap C\cap D|$ determine the entire four-edge diagram.

- [Ten of twelve types are impossible](../Erdos-616-rank-31/README.md). The [certificate](../Erdos-616-rank-31/proof.events.gz) and its [checker](../Erdos-616-rank-31/check.cpp) include three stages of exclusions, six recursive tests and a [short exchange obstruction](../Erdos-616-rank-31/argument.md). The two remaining possibilities are $(3,4)$ up to order and $(4,4)$.
- [Type $(3,4)$ must occur in every nonempty component](../Erdos-616-rank-31/forced-34.md) of the graph defined there. In a component with only $(4,4)$, two systems of missing pairs force the Fano plane. All neighboring systems then use the same sixteen points. The [first implementation](../Erdos-616-rank-31/fano.py) rules out all 36 possibilities. A [second enumeration](../Erdos-616-rank-31/fan_audit.py) using a cyclic difference set eliminates 24 in one simultaneous round and 12 in two. This does not forbid isolated occurrences of $(4,4)$ alongside $(3,4)$.
- [At least 199 vertices are necessary](../Erdos-616-rank-31/exteriors.md), rising to 200 if any $(4,4)$ occurs. A first comparison of two groups raised the previous minimum of 181 to 191. A stronger pivot test forbids two simultaneous omissions. Thus we can add contributions from both sides without double counting. Comparing all three groups around a triangle gives $3(N-181)\ge54+c$, where $c$ counts the choices of type $(4,4)$ in these groups.
- The [catalog](../Erdos-616-rank-31/catalog.md) has 2,784 one-sided projected classes. Merely requiring a complementary overlap graph at equality leaves 2,061. This is a finite relaxation. It supplies no realizability result.

**Verification.** The extended [C++ program](../Erdos-616-rank-31/pivots.cpp) replayed the original certificate from scratch, reproducing the earlier output before testing 91 prescribed traces. It refuted all 29 exceptions to the additional rule. The [full output](../Erdos-616-rank-31/final-results.txt) includes 395,660,318 first-phase overlap assignments. The first attempts with short request lists stalled. Retaining more requests changed four of the remaining cases. An audit corrected a count in the explanation of the full exchange. The forced trace meets $D$ in eight points. The needed upper bound comes from $A,D,F$.

For ranks 21 and 26 the new [cell-based checker](../Erdos-616/verification/cells.cpp) reproduced 3,556,196 and 219,245,477 first-phase assignments and all nine rank-26 exclusions. The [test script](../Erdos-616/verification/check.sh) rejects a deleted event, a premature deletion and an overfilled cell. Both implementations share the underlying mathematics.

**Decisive next question.** Can a single $(3,4)$ quartet extend to all required companions? Begin at a minimum pair $A,B$ with companions $C,D$ of that type. Now $C,D$ are themselves a minimum pair. Couple the seven avoidance choices at $C,D$ with those at $A,B$. Keep point identities across all four lines and enforce both hits from the pivot test. Excluding $(3,4)$ alone would prove $t(31)=6$.

## 2. Other results and their scope

### Erdős #614, nine-vertex windows

Put $g(n)=\binom n2-f(n,7)$ and $D=(n/2)^{1/3}$. [Shmalo's v1 source, Section 3](https://github.com/yspennstate/erdos614/blob/a122a23fdf0e7046beb768b16292589263094e1e/erdos614.tex) gives the order at $k=7$. The [prior project proof](../Erdos-614-nine-vertices/proof.pdf) gives the leading term $D^4$. The [new paper](../Erdos-614-nine-vertices/linear-error/proof.pdf) proves for large $n$ that $g(n)<(n/2)(1+\rho)$ with $\rho^3+\rho+2=n/2$. Thus

$$
1/3\le\limsup_{n\to\infty}\frac{g(n)-D^4}{n}\le1/2.
$$

The upper proof groups six-cycles by their three-edge paths and uses a variance estimate. An incidence-matrix obstruction rules out equality in a bipartite core. The [four-graph supplement](../Erdos-614-nine-vertices/linear-error/four-graphs.md) isolates the exclusions needed. The [finite checks](../Erdos-614-nine-vertices/linear-error/verification.txt) test the local counts. The sharp coefficient is open.

### Distinct multiples, Erdős #709 and #711

The [general matching result](../Erdos-709-711-progressions/README.md) supplies an upper bound of order $n^{1/3}$ on the multiplier in [#709](https://www.erdosproblems.com/709). For [#711](https://www.erdosproblems.com/711) the new bound for matching all integers through $n$ is

$$
F(n)\ll n^{4/3}/(\log(2n))^{1/3}.
$$

[Chen and Korsky v2](https://arxiv.org/abs/2607.26450v2) give this scale for the primes. The [weighted splitting proof](../Erdos-709-711-progressions/log-saving/README.md) gives the high branch an extra factor $p^{1/4}$, then counts rough quotients in a terminal family. The requested near-linear bound is open. The second question in #711 already has van Doorn's solution.

[Ordered projections](../Erdos-709-711-progressions/clusters/README.md) exploit rank changes over windows of columns and the [Katz–Tao estimate](https://arxiv.org/pdf/math/0102135). This saves a power over $1/3$ with relative width $n^{-1/4}$. [Residue alignment](../Erdos-709-711-progressions/residues/README.md) gives exponent $169/588$ in one reduced class modulo $q\ge n^{29/100}$. Unrestricted moduli can repeat values across columns. Splitting into too many clusters spends the gain.

### Projective families

The [classification](../Erdos-616-binary-flats/README.md) gives 3, 15 and 31 in binary dimensions 5, 7 and 9, the exceptions to the scope stated in [Yi Yu's indexed abstract](https://aixiv.online/abs/2612.01467). The comparison is limited to the stated scope. The [new sharp packing cutoffs](../Erdos-616-binary-flats/packing-cutoffs/README.md) in dimensions 7–10 are 385, 779, 1,677 and 3,365. The proof counts the fibers above a quotient by independent private points. Restricting incidences with dual two-spaces gives [cutoffs 1,693 and 3,557](../Erdos-616-binary-flats/packing-cutoffs/capped.md) in dimensions 9 and 10. Probabilistic examples still attain transversal number 31 there. These are sharp universal cutoffs for the stated packing classes. The maximum transversal number could persist longer.

### Two additional complete results in their stated scope

- [Binary affine circles](../Sun-binary-quadratics/affine-counts.pdf). Let $Q=2^d$. Uniformly over binary linear $L\ne I$, the logarithm of the number of directed cycles $S$ with $S+L$ a permutation is of order $Q\log Q$. The lower coefficient is at least $1/32$ asymptotically, or $1/5$ for singular operators. The proof combines a nilpotent lift, cycle joining and the [complete mapping asymptotic of Eberhard, Manners and Mrazović](https://doi.org/10.1016/j.aim.2022.108423). The [finite count](../Sun-binary-quadratics/counting.md) also gives an explicit exponential lower bound starting at dimension ten. The leading coefficient is open.
- [Gray–Fibonacci limits](../A265387/accumulation/gray-limits.pdf). For both [A265385](https://oeis.org/A265385) and [A265387](https://oeis.org/A265387), all positive seeds and every progression of indices, normalization by the next power of two gives continuum many accumulation points. This remains true for all finite differences. A [finite interpolation argument](../A265387/accumulation/interpolation.md) uses two possible slopes of the 2-adic valuations of differences. The [finite-window obstruction](../A265387/accumulation/filters.md) explains why the proof cannot simply be transferred to consecutive ratios, whose limit sets are known here to be infinite. This extension concerns a different normalization from the original growth question.

The supplied diagnostics were rerun against the recorded outputs. In the asymptotic papers they illustrate or check particular steps. The unbounded conclusions depend on the mathematical arguments and their cited inputs.
