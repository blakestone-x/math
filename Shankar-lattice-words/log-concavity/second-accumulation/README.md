# The second accumulation of sharp descent exponents

**14 December 2026 · AI-assisted proof proposal for review**

[Ten-page proof](proof.pdf) · [LaTeX](proof.tex) · [Exact order of removal](schedule.tsv) · [First accumulation](../accumulation/README.md) · [Previous 41 stages](../beyond-omega/README.md)

**The residual offset $53$ is sharp at stage $\omega+42$.** Its limiting exponent is $1.946103283749487\ldots$ and every retained comparison is strict there. After the 608 stages from $\omega+42$ through $\omega+649$, the unique equalities alternate between even and odd rows of column $j=5$. Their exponents increase to

$$
\boxed{\lambda_5=\log_{6/5}\frac{5226826488}{3663254375}=1.949590516164873\ldots}.
$$

After taking the union of those removals, the sharp exponent at $\omega\cdot2$ is strictly higher,

$$
\boxed{\log_{17/11}\frac{26887144729}{11506828410}=1.949626499255022\ldots},
$$

with equality only at $(24,33)$. The proof gives 45 consecutive stages beginning there, through $\omega\cdot2+44$. After these 45 removals all remaining comparisons are strict at $3909/2000=1.9545$.

## Which comparisons?

Let $Q_j=Q_{k,j}$ count words with $k\ge1$ copies of each of $1,2,3$, prefix counts $\#1\ge\#2\ge\#3$, no $321$ subsequence and exactly $j$ adjacent strict descents. Put $D=\lfloor3k/2\rfloor-1$ and $r=3k-2j-2$. At $1\le j<D$ weak log-concavity of $Q_j/\binom Dj^\eta$ holds exactly when

$$
\eta\le e_{k,j}=\log_{B_{k,j}} R_{k,j},\qquad
R_{k,j}=\frac{Q_j^2}{Q_{j-1}Q_{j+1}},\qquad
B_{k,j}=\frac{(j+1)(D-j+1)}{j(D-j)}.
$$

We start after the [stage $\omega$ removal of $(12,4)$](../accumulation/README.md). Page 1 lists the full starting omissions. Each successive stage removes only the indicated comparisons. The coefficients and original degree stay fixed. At a limit stage take the union of all prior removals.

## How to find any stage in the theorem

Read the first 649 data lines of [the table](schedule.tsv), then insert the infinite sequence below for $i=0,1,2,\ldots$, then read the last 45 lines.

| Stage | Unique equality |
|---|---|
| $\omega+650+2i$ | $(602+2i,5)$ |
| $\omega+651+2i$ | $(631+2i,5)$ |

The table gives exact logarithm arguments and bases in its last two columns. Each point is the unique equality. Each offset or fixed column denotes a strict limiting exponent, removing all *remaining* comparisons in that band. A sequence approaches the sharp exponent precisely when it eventually stays in the indicated entry and, for a band, its row numbers tend to infinity.

| Stage | Entry | Exponent truncated |
|---|---|---:|
| $\omega+42$ | Offset 53 | 1.946103283749487 |
| $\omega+47$ | Column 6 | 1.946660143870531 |
| $\omega+67$ | Offset 55 | 1.947972801881736 |
| $\omega+71$ | Column 7 | 1.948160312666014 |
| $\omega+648$ | $(629,5)$ | 1.949454871225531 |
| $\omega+649$ | $(600,5)$ | 1.949454871414608 |
| $\omega+650$ | $(602,5)$ | 1.949455306267016 |
| $\omega+651$ | $(631,5)$ | 1.949455306652923 |
| $\omega\cdot2$ | $(24,33)$ | 1.949626499255022 |
| $\omega\cdot2+2$ | Offset 57 | 1.949716966397551 |
| $\omega\cdot2+4$ | $(14,5)$ | 1.949935271485124 |
| $\omega\cdot2+44$ | Offset 16 | 1.954472882022218 |

For instance, $(21,4)$ had already left at $\omega+15$ before the offset 53 step. At $(23,6)$ the column 6 limit comes before the offset 55 limit. Some small rows of column 5 survive the entire infinite sequence, as the entry at $\omega\cdot2+4$ illustrates.

## Proof and attempts to falsify the claims

- [Exact checker](finite.py) · [Transcript](finite.txt). Of 60,492 interior tests through row 285, 3,344 were omitted at the start. The proof isolates 347 point exceptions and adds 330 later points of column 5 before the infinite sequence. With 17 strict bands this gives 694 table entries. The lower and upper edges use polynomial interpolation, the latter through offset 232. The edges and parity proof together check 134,435 positive Newton coefficients and 27 leading zeros.
- **The crossover is unique.** Every even $6\le k\le600$ satisfies $e_{k+29,5}<e_{k,5}$. From even $k=602$ onward the order is $e_{k,5}<e_{k+29,5}<e_{k+2,5}$. The first difference in this comparison changes from about $-1.89\times10^{-10}$ to $+3.86\times10^{-10}$. The proof uses degree bounds 46, 50 and 48 for three ratio comparisons, giving strict signs for all later rows.
- [Central certificate](grid.cpp) · [Main transcript](grid.txt) · [Altered grid](alt.txt). Removing one Bernoulli summand and averaging the continuity correction improves the lower bound for a positive-part second moment. At $K=30001,t=29883$ the previous estimate gives an inconclusive upper numerator $170928$ at the new target. The improved one gives $-84987$ in units of $1/1600000000$. The two covers pass 2,251,111 and 2,533,458 boxes.
- [Separate diagnostics](checks.py) · [Results](checks.txt). A direct word recursion through row 47 and interpolation at odd rows reproduce all 677 point ratios. Another logarithm series reproduces all 694 bins. Direct polynomial multiplication in powers of $k-602$ gives 141 positive coefficients for the three parity comparisons, with a tighter exponent in the shift-27 test. Finite diagnostics check the crossover through even row 1010. The 63 numerical moment examples also use exact input moments. No numerical normal probabilities are used in the proof.

## Replay

Use 64-bit Linux with GCC, GMP development headers, Python 3.10 or later and Tectonic. Keep assertions enabled. Generate the two large inputs sequentially with at least 5 GiB free, or reuse matching files. The [row recurrence](rows.cpp) is unchanged from checkpoint 18. The [hashes](rows.sha256) include the newly widened input.

~~~sh
set -eo pipefail
g++ -O3 -std=c++17 rows.cpp -lgmp -o rows
./rows 285 855 896 > full.txt
./rows 706 238 1088 > wider.txt
sha256sum -c rows.sha256
cp schedule.tsv saved.tsv
python3 -B finite.py | diff -u finite.txt -
diff -u saved.tsv schedule.tsv
python3 -B checks.py | diff -u checks.txt -
g++ -O3 -std=c++17 -ftrapv grid.cpp -o grid
./grid | diff -u grid.txt -
sed -e 's/P=32, H=20, C=160/P=39, H=22, C=192/' -e 's/>B\/120/>B\/135/' grid.cpp > alt.cpp
g++ -O3 -std=c++17 -fsanitize=undefined -fno-sanitize-recover=all alt.cpp -o alt
./alt | diff -u alt.txt -
tectonic proof.tex
~~~

## Sources, scope and next question

[Umesh Shankar](https://arxiv.org/html/2608.30002v2) defines this descent polynomial in equation (7.4) and asks about ordinary log-concavity in Conjecture 9.3. [Scott Schubr](https://research.luminaryoddities.org/all-research?edition=1&paper=upper-edge-log-concavity-for-descents-in-three-letter-ballot-words) studied the upper edge. The restricted hierarchy arose in this project. This proof uses the [six-stage manuscript](../six-stages/proof.pdf) for the column formulas, packing recurrence and sample identities, the [first accumulation](../accumulation/proof.pdf) for earlier stages and conditional bounds, and [checkpoint 18](../beyond-omega/proof.pdf) for the normal approximation, cumulant tilts and central reduction. External specialist review, formal verification and priority checks remain open.

**Is $(44,4)$ sharp at $\omega\cdot2+45$?** The upper bound from this comparison is $\log_{155/122}(2116563438732809275/1325539473563033572)=1.954746313366800\ldots$. The proved lower bound is $1.9545$.
