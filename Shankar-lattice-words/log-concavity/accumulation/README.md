# The first accumulation of sharp descent exponents

**13 December 2026 · AI-assisted proof proposal for review**

[13-page proof](proof.pdf) · [LaTeX source](proof.tex) · [Rank table](schedule.tsv) · [Previous six stages](../six-stages/README.md)

The [checkpoint 16 candidate](../six-stages/README.md) is sharp. The next exponent is

$$
\boxed{\log_{16/11}\frac{2363320996}{1149644725}=1.923211822261425\ldots}
$$

with equality only at $(k,j)=(10,3)$. In row ten, $D=14$ and $(Q_2,Q_3,Q_4)=(9837,145842,1051825)$. The next comparison to obstruct a higher exponent is $(14,17)$, before the limit of the eighteenth odd band.

The same proof determines **every finite stage** of cumulative removal and the first stage after their union. Two even-row families explain why the sequence has an accumulation point.

## Problem and initial omissions

Let $Q_{k,j}$ count words with $k\ge1$ copies of each of $1,2,3$, with prefix counts $\#1\ge\#2\ge\#3$, avoiding $321$ as a subsequence and having exactly $j$ adjacent strict descents. Set $D=\lfloor3k/2\rfloor-1$ and write $Q_j=Q_{k,j}$. The largest exponent for weak log-concavity of $Q_j/\binom Dj^\eta$ at retained $1\le j<D$ is the infimum of

$$
e_{k,j}=\log_{B_{k,j}}\frac{Q_j^2}{Q_{j-1}Q_{j+1}},
\qquad B_{k,j}=\frac{(j+1)(D-j+1)}{j(D-j)}.
$$

Write $O_m$ for the odd-row positions $j=D-m$. Start by omitting $O_1,\ldots,O_{17}$ and the twelve tests

$$
\begin{gathered}
 (2,1),(4,2),(6,2),(4,3),(6,3),(8,9),(8,3),(4,1),\\
 (10,11),(10,12),(12,14),(12,13).
\end{gathered}
$$

Only comparisons are removed. The degree and every coefficient stay fixed. At each subsequent step remove the unique equality or the indicated band giving a strict infimum. Count rank 1 from this starting point.

## All ranks

The following milestones use $r=3k-2j-2$. Write $\ell_r$ for the limit of $e_{k,j}$ as $k\to\infty$ with $r$ fixed. Page 3 gives its exact factorial sum. The [logarithm certificate](schedule.txt) gives the reduced ratios.

| Rank | Sharp obstruction | Exponent, truncated |
|---:|---|---:|
| 1 | $(10,3)$ | 1.923211822261 |
| 2 | $(14,17)$ | 1.923413360292 |
| 3 | $O_{18}$, limit $\ell_{37}$ | 1.924358375139 |
| 4 | $(16,20)$ | 1.925648652690 |
| 5 | $(14,16)$ | 1.925872519933 |
| 7 | $O_{19}$, limit $\ell_{39}$ | 1.927990027447 |
| 17 | $O_{20}$, limit $\ell_{41}$ | 1.931288921503 |
| 38 | $O_{21}$, limit $\ell_{43}$ | 1.934298788025 |
| 546 | Residual even band at $j=D-4$, limit $\ell_8$ | 1.936324492986 |
| 1,527 | $O_{22}$, limit $\ell_{45}$ | 1.937056016984 |
| 27,103 | $(20,24)$ | 1.937112606566 |
| $\omega$ | $(12,4)$ | 1.937118017389 |

The [rank table](schedule.tsv) gives all 472 finite ranks outside the family $(2n,3n-4)$, $n\ge7$. For any unlisted positive integer rank $i$, let $b$ be the number of listed ranks smaller than $i$. Its unique equality is $(2n,3n-4)$ for $n=6+i-b$, and its exact exponent is $e_{2n,3n-4}$. The table's final column counts earlier entries of this family.

At each band stage the inequality is strict at every retained position. A sequence of comparisons approaches the sharp value exactly when it is eventually in that band with $k\to\infty$. At each singleton stage a minimizing sequence is eventually the unique equality.

## Why one family stops and another continues

**Fourth band.** A finite scan through row 285 suggests that $e_{2n,3n-5}$ might keep increasing toward its limit from below. The apparent trend fails. For $7\le n\le460$ all 454 exponents are below $\ell_8$. At $n=461$ the family crosses its limit and stays strictly above it. The separation is small enough to matter for the removal rule.

| Test | Exponent, truncated |
|---|---:|
| $k=920$ | 1.936324491281970 |
| $\ell_8=\log_{5/4}(303562336005/197060079832)$ | 1.936324492986369 |
| $k=922$ | 1.936324494964089 |

The first 454 comparisons therefore enter individually. The rest form a strict limiting band at rank 546.

**Third band.** The proof gives a strictly positive derivative polynomial for $\log R-1.9\log B$ along the family $(2n,3n-4)$ for $n\ge7$, after clearing positive denominators. Here $R=Q_j^2/(Q_{j-1}Q_{j+1})$. Since $\log B$ decreases and the difference starts positive, $e_{2n,3n-4}$ increases strictly. From rank 27,104 onward the equalities run consecutively through this family, starting at $n=26{,}638$. Thus the first accumulation of the finite-stage sharp exponents is

$$
\ell_6=\log_{4/3}\frac{230151292}{131823465}=1.937114948126060\ldots .
$$

**After all finite ranks.** At stage $\omega$ the entire increasing family has already been removed. The sharp exponent jumps to

$$
\log_{35/26}\frac{3779767188659}{2125168589844}=1.937118017389784\ldots,
$$

with equality only at $(12,4)$. Omitting this comparison as well gives strictness at $31/16=1.9375$.

## Proof and checks

- [Exact finite calculations](finite.py) and [transcript](finite.txt) classify all 60,492 positions through row 285. The initial omissions account for 2,381 and the two reserved even bands account for 272. Of the rest, 57,148 pass ordinary tests and 678 pass adjusted tests. Exactly thirteen exceptional positions remain, including $(12,4)$. The unbounded columns use 80,360 positive lower differences, 41,629 ordinary upper differences and 430 adjusted upper differences with five leading cancellations. The crossing at 922 uses 19 further positive differences and a leading cancellation.
- [Rank verifier](schedule.py) and [transcript](schedule.txt) use rational logarithm intervals, a grouped vacancy sum and bisection against the increasing family. The [rank table](schedule.tsv) regenerates from this script. Each count is certified by testing the two neighboring insertion positions, or the first position at the lower boundary.
- [Central certificate](grid.cpp) and [transcript](grid.txt) cover the remaining infinite region with 2,776,576 outward-rounded boxes. The worst half-integral bound is $-32812/1600000000$. The proof uses separate exponential tilts for probability, first moment and second moment, a conditional mean penalty, and sharper Fourier phase estimates. At $(k,t)=(286,326)$ the phase improvement alone still leaves the bound positive. The full estimate gives $-339367/1600000000$.
- [Scalar constants](constants.py) and [transcript](constants.txt) check the rational inequalities in the new estimates. [Independent diagnostics](checks.py) and [transcript](checks.txt) rebuild the words through row 30, test both first differences in 574 sample configurations and the exact second difference in 210. They also check 3,059 conditional penalty inequalities and 9,477 sign cases.

## Reproduction

Use 64-bit Linux, GCC with GMP development headers, Python 3.10 or later and Tectonic. Keep assertions enabled. Run the row jobs sequentially with about three GiB free. This checkpoint reused the two matching [checkpoint 16 files](../six-stages/rows.sha256) and generated a wider extension through row 622 with the unchanged [row generator](rows.cpp). The [hashes](rows.sha256) and overlap tests guard the inputs.

~~~sh
set -eo pipefail
g++ -std=c++17 -O3 rows.cpp -lgmp -o rows
./rows 285 855 896 > full.txt
./rows 586 204 960 > top.txt
./rows 622 210 1024 > extend.txt
sha256sum -c rows.sha256
python3 -B finite.py | diff -u finite.txt -
python3 -B constants.py | diff -u constants.txt -
python3 -B checks.py | diff -u checks.txt -
cp schedule.tsv saved.tsv
python3 -B schedule.py | diff -u schedule.txt -
diff -u saved.tsv schedule.tsv
g++ -std=c++17 -O3 -ftrapv grid.cpp -o grid
./grid | diff -u grid.txt -
tectonic proof.tex
~~~

## Sources, limits and next question

[Umesh Shankar, *Avoiding patterns with three distinct letters in Canon permutations*](https://arxiv.org/html/2608.30002v2) defines the descent polynomial in (7.4) and poses ordinary log-concavity in Conjecture 9.3. [Scott Schubr](https://research.luminaryoddities.org/all-research?edition=1&paper=upper-edge-log-concavity-for-descents-in-three-letter-ballot-words) studied the upper edge. This project introduced the restricted normalization questions. The [checkpoint 16 proof](../six-stages/proof.pdf) supplies the cut representation, polynomiality, signed swaps, pair orientations and tail estimates used here. These computer-assisted proof proposals await specialist review, formal verification and priority confirmation.

After the stage at $\omega$ and removal of $(12,4)$, is the next exact exponent

$$
\log_{30/23}\frac{348520656050}{208247892669}=1.938133994639388\ldots\ ?
$$

The comparison at $(19,4)$ gives this upper bound, below the next odd limit $\ell_{47}=1.939591135725844\ldots$. The proved lower bound at this stage is $31/16$.
