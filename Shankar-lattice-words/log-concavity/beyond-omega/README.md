# Sharp descent exponents beyond the first accumulation

**13 December 2026 · AI-assisted proof proposal for review**

[13-page proof](proof.pdf) · [LaTeX source](proof.tex) · [41 exact exponents](schedule.tsv) · [First accumulation](../accumulation/README.md)

The [checkpoint 17 candidate](../accumulation/README.md) is sharp. After all finite stages of that paper and removal of its stage $\omega$ equality $(12,4)$, the largest exponent for the retained comparisons is

$$
\boxed{\log_{30/23}\frac{348520656050}{208247892669}
=1.938133994639388\ldots}
$$

with equality only at $(19,4)$. In this row $D=27$ and $(Q_3,Q_4,Q_5)=(15734622,539338940,11046363564)$.

The proof gives **41 consecutive sharp exponents** at stages $\omega+1$ through $\omega+41$. There are 36 unique equality cases and five strict band limits. After removing all 41 entries every remaining comparison is strict at $973/500=1.946$.

## Scope

Let $Q_j=Q_{k,j}$ count words with $k\ge1$ copies of each of $1,2,3$, prefix counts $\#1\ge\#2\ge\#3$, no $321$ subsequence and exactly $j$ adjacent strict descents. Write $D=\lfloor3k/2\rfloor-1$ and $r=3k-2j-2$. For $1\le j<D$ the comparison for weak log-concavity of $Q_j/\binom Dj^\eta$ holds exactly for

$$
\eta\le e_{k,j}=\log_{B_{k,j}} R_{k,j},\qquad
R_{k,j}=\frac{Q_j^2}{Q_{j-1}Q_{j+1}},\qquad
B_{k,j}=\frac{(j+1)(D-j+1)}{j(D-j)}.
$$

Omit all comparisons at odd offsets $3,5,\ldots,45$, both offsets $6,8$ when $k\ge14$, and the following 25 individual comparisons. This combines all omissions through stage $\omega$ of [the preceding proof](../accumulation/proof.pdf).

$$
\begin{gathered}
 (2,1),(4,2),(6,2),(4,3),(6,3),(4,1),(8,3),(8,9),\\
 (10,11),(10,12),(12,14),(12,13),(10,3),(12,15),(8,2),\\
 (14,15),(8,4),(16,18),(10,4),(14,18),(12,3),\\
 (18,21),(16,17),(20,24),(12,4).
\end{gathered}
$$

Only comparisons are removed. All coefficients and the degree remain unchanged. At each step remove the unique equality, or the remaining comparisons on the stated band when the infimum is strict.

## The order of removal

The [table](schedule.tsv) gives each sharp exponent as the logarithm of its penultimate column to base its final column. Blank $k,j$ indicate the fixed-offset limit $\ell_r=\lim_{k\to\infty}e_{k,j}$ along the matching parity. The [proof](proof.pdf) lists all 41 steps on page 2 and gives a factorial formula for the limits on page 3.

| Step after $\omega$ | Obstruction | Exponent, truncated |
|---:|---|---:|
| 1 | $(19,4)$ | 1.938133994639 |
| 2 | $(22,27)$ | 1.938165144865 |
| 3 | $(24,30)$ | 1.938911494714 |
| 4 | $(26,33)$ | 1.939454069287 |
| 5 | $(16,21)$ | 1.939482081375 |
| 6 | $\ell_{47}$ after removing $(19,4)$ | 1.939591135725 |
| 14 | $\ell_{10}$ after seven new singletons | 1.940690825711 |
| 18 | $\ell_{49}$ | 1.941929943802 |
| 28 | $\ell_{51}$ after removing $(21,5)$ | 1.944094394055 |
| 39 | $\ell_{12}$ after seven new singletons | 1.945710696631 |
| 40 | $(20,27)$ | 1.945734837267 |
| 41 | $(33,5)$ | 1.945905821823 |

In particular $(19,4)$ itself belongs to the odd band $r=47$. Assigning that whole band its limiting exponent at the outset would miss the actual obstruction. At a band step every retained comparison is strict. A minimizing sequence must eventually remain on that residual band with $k\to\infty$. At each singleton it must eventually equal the displayed pair. These conditions also suffice.

## Proof and attempts to falsify it

- [Finite and edge computation](finite.py) · [Transcript](finite.txt). Out of 60,492 comparisons through row 285, there are 3,344 prior omissions, 56,452 ordinary passes, 660 adjusted passes and 36 exceptions. Rational logarithm bounds separate every rank. For the two unbounded edges the checks give 80,360 positive lower differences, 41,266 positive ordinary upper differences, 358 positive adjusted upper differences and five exact leading cancellations.
- [Central computation](grid.cpp) · [Transcript](grid.txt) · [Scalar bounds](constants.py) · [Checks](constants.txt). Pages 5–7 prove uniform normal approximations for absolute moments and sign probabilities of integer translates of Bernoulli sums, and use their third cumulants in exponential tilting. A separate sign restriction improves the second difference. At $K=856,t=752$ retaining just the new tilt estimates leaves an inconclusive upper numerator of $185744$. Using all three improvements gives $-418849$ in units of $1/1600000000$.
- The two margins in the central proof depend on whether the correction can contribute. The main cover checks 1,395,301 boxes. Its largest half-integral upper bound is $-4950/1600000000$ overall and $-36846/1600000000$ where a correction is possible. An [altered grid](alt.txt) with different subdivisions, center threshold and undefined-behavior checks passes 1,611,643 boxes.
- [Independent diagnostics](checks.py) · [Transcript](checks.txt). Direct word enumeration through row 34 reproduces every singleton and checks its obstruction by exact powers. A covariance estimate passes 162 two-sample cases in its stated range. Removing its size condition produces 141 failures, starting at $(x,y,t)=(1,1,3)$. The last 90 numerical comparisons check Gaussian errors against exact hypergeometric input moments. These floating-point diagnostics are separate from the proof.

## Reproduction

Use 64-bit Linux, GCC with GMP development headers, Python 3.10 or later and Tectonic. Keep assertions enabled. This run reused the three inputs matching the [checkpoint 17 hashes](../accumulation/rows.sha256), checking all overlapping entries. To regenerate, run the first three row jobs sequentially with about three GiB free.

~~~sh
set -eo pipefail
g++ -O3 -std=c++17 rows.cpp -lgmp -o rows
./rows 285 855 896 > full.txt
./rows 586 204 960 > top.txt
./rows 622 210 1024 > extend.txt
sha256sum -c rows.sha256
cp schedule.tsv saved.tsv
python3 -B finite.py | diff -u finite.txt -
diff -u saved.tsv schedule.tsv
python3 -B constants.py | diff -u constants.txt -
python3 -B checks.py | diff -u checks.txt -
g++ -O3 -std=c++17 -ftrapv grid.cpp -o grid
./grid | diff -u grid.txt -
sed -e 's/P=32, H=20, C=160/P=39, H=22, C=192/' -e 's/>B\/120/>B\/135/' grid.cpp > alt.cpp
g++ -O3 -std=c++17 -fsanitize=undefined -fno-sanitize-recover=all alt.cpp -o alt
./alt | diff -u alt.txt -
tectonic proof.tex
~~~

## Sources, limits and next question

[Umesh Shankar](https://arxiv.org/html/2608.30002v2) defines the descent polynomial in equation (7.4) and asks about ordinary log-concavity in Conjecture 9.3. [Scott Schubr](https://research.luminaryoddities.org/all-research?edition=1&paper=upper-edge-log-concavity-for-descents-in-three-letter-ballot-words) studied the upper edge. The restricted hierarchy arose in this project. The proof depends on the [six-stage manuscript](../six-stages/proof.pdf) for the column formulas, recurrence, random samples, swaps and orientation bounds, and on the [accumulation manuscript](../accumulation/proof.pdf) for prior ranks, conditional estimates and the central reduction. Specialist review, formal verification and priority checks remain open.

**Is the residual offset $r=53$ sharp at step 42?** Its limit gives the upper bound $1.946103283749487\ldots$ after $(21,4)$ was removed at step 15. The proved lower bound is $1.946$.

An attempted extension to $1.947$ encounters a real obstruction. The fixed $j=6$ column has limiting exponent $\log_{7/6}(181465200875/134422109536)=1.946660143870531\ldots$. The lower-column leading coefficients in [the transcript](finite.txt) also give the $j=5$ limit $\log_{6/5}(5226826488/3663254375)=1.949590516164873\ldots$. Could this latter column give a second accumulation of individual sharp stages? The limits alone do not settle their position in the hierarchy.
