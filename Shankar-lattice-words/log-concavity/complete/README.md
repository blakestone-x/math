# Strict log-concavity for all three-letter descent rows

12 December 2026 · AI-assisted proof proposal for independent review

[Fourteen-page manuscript](proof.pdf) · [Editable source](proof.tex) · [Earlier paired-mark estimate](../paired-marks/README.md) · [Fixed-cut theorem](../cuts/README.md)

**Proposed answer to [Shankar's Conjecture 9.3](https://arxiv.org/html/2608.30002v2#S9.SS2) — yes.** Let $Q_j$ count words with $k$ copies each of $1,2,3$, weakly decreasing prefix counts in letter order, no $321$ subsequence, and exactly $j$ adjacent strict descents. For every $k\ge1$ the support is $0\le j\le\lfloor 3k/2\rfloor-1$ and the proposed theorem proves

$$Q_j^2>Q_{j-1}Q_{j+1}$$

at every interior index. The stronger question about strict log-concavity after division by $\binom{\lfloor3k/2\rfloor-1}j$ remains open here.

[Scott Schubr, edition 3](https://research.luminaryoddities.org/LO-2026-0306/v/3) previously reported eventual ordinary log-concavity and direct checks through 192. The preceding project manuscript proved a normalized estimate for $k\ge41\cdot10^{18}$ and other ranges. The present proposal uses neither asymptotic threshold. External priority, specialist review and formal verification remain unconfirmed.

## How the gap closes

Put $t=j+1$, $K=3k/2+1$, $L=K-t$, $\mu=tL/K$, $r=3k-2j-2$. The proof combines the following overlapping ranges.

| Range | Evidence in the proof |
|---|---|
| $\mu\ge75$ | Averaged inequality across cuts and an integer interval certificate |
| $k\le285$ | Complete integer rows from a word recursion |
| $k\ge286,\ j\le100$ | Positive Newton coefficients of the adjacent difference, degree at most $4j+2$ |
| $k\ge286,\ r\le192$ | Positive Newton coefficients in steps of two, degree at most $2r$ |

The upper offset gives **$L=(r+2)/2$**. This corrects the conversion in the first working draft. In the remaining range $K\ge430$, $t\ge102$ and $L\ge97.5$. The weaker bounds $t,L\ge97$ already give $\mu\ge97(1-97/430)>75$.

## Main steps

1. Enlarge the path families at fixed number of twos before the last one. Remove just the requirement of a negative height in the middle. The surplus over all cuts telescopes to a difference of two binomial products. Each enlarged cut retains a Lorentzian inequality.
2. The enlarged counts are weighted products of two independent samples without replacement. Adding or deleting one observation from both samples compares adjacent coefficients. Reversing swaps between sampled and unsampled objects bounds the error from small positive ballot differences.
3. The proof averages the errors using exact binomial weights over cuts. Bounds for absolute moments control the mass near the middle. Swapping two observed color counts gives a separate estimate for the tails. The [integer interval program](grid.cpp) bounds the integral of the resulting step function on a compact interval. Pages 11–12 bound the rest and pay for the exact surplus.
4. The remaining ranges use the polynomial degree bounds of the [earlier edge proof](../README.md), rederived on page 12. Complete and truncated rows supply the needed interpolation data. Only the first 586 rows are required, with full rows through 285.

The original paired-mark transport has boundary terms with missing parents. The preceding audit found 20,044 missing positive rates on its small test set. A global argument based solely on those local moves would overlook this mass. The present proof instead removes the crossing test before the two-sample comparison and accounts for the surplus exactly. Arbitrary nonnegative mixtures of the old cut polynomials can fail log-concavity. The binomial cut weights in this argument are essential.

## Replay

Use GCC on 64-bit Linux, GMP development headers and Python 3.10 or later, with assertions enabled. Run sequentially with about 3 GiB of free memory. The two row files are generated locally and checked by hash. They contain hexadecimal coefficients in descending order of degree, with a zero for the first potential degree and the row number in decimal.

~~~sh
g++ -std=c++17 -O2 -ftrapv grid.cpp -o grid
./grid | diff -u grid.txt -
python3 -B model.py | diff -u model.txt -
g++ -std=c++17 -O3 rows.cpp -lgmp -o rows
./rows 285 855 896 > full.txt
./rows 586 204 960 > top.txt
sha256sum -c rows.sha256
python3 -B finite.py | diff -u finite.txt -
tectonic proof.tex
~~~

| Program | Recorded check |
|---|---|
| [Interval arithmetic](grid.cpp) | [All 30 parameter strips](grid.txt) |
| [Independent small-word and two-sample tests](model.py) | [Diagnostic through 16](model.txt) |
| [Exact rows](rows.cpp) | [SHA-256 digests](rows.sha256) |
| [Newton coefficients and elementary constants](finite.py) | [Expected output](finite.txt) |

The small-word comparison is a diagnostic. The infinite theorem depends on the proof of the combinatorial correspondences, the analytic estimates and the interval and polynomial certificates. A further question is whether a sharper within-cut inequality can recover the full binomial normalization.
