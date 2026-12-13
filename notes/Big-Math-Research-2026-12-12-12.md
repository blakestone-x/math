# Big Math Research checkpoint 12

**12 December 2026 · three complete answers and three quantitative advances · external review pending**

Six GPT-6.3 Astra/xhigh agents attacked the six sharp questions left by checkpoint 11. Separate agents hostile-reviewed every package. A greedy-term referee found a genuine inward-rounding error in the first finite coverage proof. The author replaced both real-coordinate cuts by outward ceilings and reran all 80 batches. Two reviewers independently checked the corrected code and classifications before publication. No original transcript or theorem from the faulty run is used below.

## Complete answer: every ninth greedy term and every decrease

The [finite classification](../Greedy-Bh/ninth/finite/README.md), joined to the checkpoint-11 tail theorem, determines $\gamma_9(h)$ for every positive order and classifies every decrease:

$$
h\in\{111,131,135,151,155\}+30\mathbb Z_{\ge0}
\quad\text{or}\quad h\in E,
$$

where [the explicit finite set](../Greedy-Bh/ninth/finite/additional.txt) $E$ has 433 elements, begins at 127 and ends at 19,708. The residue rule is exact from 19,709, sharply. The degree-eight continuation has 7,284 finite value exceptions and becomes exact at the previously sharp order 23,324.

Every integer skipped between the eighth and ninth terms needs at most two uncancelled copies in a collision; two are first necessary at order 8. The sharp thresholds for the continuation tests are 342, 359 and 1,014 as specified in the manuscript.

The corrected coverage uses 10,781,092 shared boxes and 1,575,283,637 individual boxes over all 23,211 previously missing orders, with zero fallback points. The two independent reviews reproduce the target values, all 19,358 two-copy witnesses, the five infinite rays, 433 extra decreases and each sharp threshold.

## Complete answer: the sharp normalized Shankar exponent

For Shankar's three-letter descent row, put $D=\lfloor3k/2\rfloor-1$. The [sharp-exponent theorem](../Shankar-lattice-words/log-concavity/sharp/README.md) proves that the largest real $\eta$ for which

$$
Q_j/\binom Dj^\eta
$$

is weakly log-concave in every row is

$$
\eta_1=\log_3(64/15)=1.320605000710\ldots.
$$

Equality occurs only at $(k,j)=(3,2)$. If that single comparison is omitted, the sharp exponent is

$$
\eta_2=\log_2(9245/3288)=1.491463020609\ldots,
$$

approached by the penultimate comparison in odd rows. Outside that entire odd penultimate column, strict exponent $3/2$ holds.

The proof combines exact finite rows, positive Newton expansions, a thinning coupling and a 4,622,686-box interval certificate. An independent 4,850,951-box enclosure and separate thinning/vacancy calculations found no blocker.

## Complete answer: minimal differential order of the derangement series

The [equation package](../Derangement-limits/transcendental/d-finite/equation/README.md) proves that the derangement series $D_0$ of the five-cell class has minimal homogeneous differential order **11** over $\mathbb C(z)$, attained over $\mathbb Q(z)$. A compact $12\times12$ determinant generates the scalar operator; its primitive expansion has maximum polynomial degree 727 and determines all coefficients from nine seeds.

Exact elimination, lower-order obstruction minors, direct counts through length 50 and an independent expansion through degree 1,024 passed. The explicit operator yields a coefficient recurrence of shift span 725. A separate reviewed [dimension argument](../Derangement-limits/transcendental/d-finite/equation/span-bound.md) proves that some polynomial recurrence has span at most 145 and coefficient degree at most 1,580. The minimum shift span remains open.

## Tree ties: the second ineffective step becomes effective

The [effective-on-quadrics theorem](../Tree-transmission/ties/arithmetic/effective/README.md) replaces the second use of Schmidt's Subspace Theorem by an explicit bound. If a tie satisfies a nonzero integral relation of degree at most two and coefficient height $H$ in the doubled cutoff coordinates, then

$$
K\le2^{3300}H^{356}.
$$

The earlier census therefore proves that 27 and 86 are the only ties on every such relation of height at most $2^{36}$. Any later tie must avoid every quadratic relation of height at most $K^{1/450}$. All 88 cubic-surface cases were checked exactly. The first Schmidt step still gives no effective height for its covering quadrics, so the global list remains open.

## A369303: a smaller window and a compression obstruction

The [window theorem](../A369303/windows/README.md) reduces each leading-8 decision trial from fewer than $10^{49}$ outputs to fewer than $10^{30}$ outputs at scale $10^{33}$, using only 90 global request cutoffs. Conversely, every genuine clean-start simulation at boundaries 2 through 8 needs more than $10^{24}$ outputs.

Two artificial clean starts have identical anonymous residue/request histograms modulo every prescribed power of ten but different surviving holes. This rules out a broad class of residue-histogram compressions without applying the counterexample to genuine fixed-seed histories. The seed-independent leading-8 bit remains unknown.

## Erdős #614: clipped scores and a middle-edge constraint

The [clipped-score theorem](../Erdos-614-fifteen-vertices/clipped-scores/README.md) improves the negative $n^{14/15}$ multiplier in the $k=13$ upper bound from $4/\rho=1.71145\ldots$ to

$$
\frac{47}{25}=1.88.
$$

The proof pairs each branch score with its reversal and applies a quadrilateral inequality to clipped subsets before the tournament estimate. It also proves a necessary colored-triangle inequality coupling the two prefix systems at their actual common middle edge. Independent incidence, tournament and direct-graph checks passed. The limsup linear-coefficient interval remains $[2/5,11/20]$.

## Sharp next questions

1. Determine whether an integer skipped between the ninth and tenth greedy terms ever requires three uncancelled copies.
2. After excluding the entire odd penultimate Shankar column, decide whether $\log_4 9$ is the sharp exponent.
3. Determine the minimum coefficient-recurrence shift span for $D_0$.
4. Make the first tree Subspace-Theorem step effective or force a low-height quadratic relation.
5. Find a symbolic representation retaining the A369303 hole identity while evaluating the new finite windows.
6. Convert the common-middle-edge colored-triangle inequality into a fixed improvement of the $11/20$ linear coefficient in Erdős #614.

No external submission, correspondence or announcement was made in this run.
