# Six sharp exponents after the fifteenth odd band

**13 December 2026 · AI-assisted proof proposal for review**

[27-page proof](proof.pdf) · [LaTeX source](proof.tex) · [Preceding nine stages](../obstructions/README.md)

The finite candidate from checkpoint 15 is sharp. The next exponent is

$$
\boxed{\log_{16/11}\frac{16749018724}{8173756085}=1.914661517657\ldots}
$$

with equality only at $(k,j)=(10,11)$. In row ten, $D=14$ and $(Q_{10},Q_{11},Q_{12})=(984197,129418,8305)$. The adjacent ratio is $129418^2/(984197\cdot8305)$, and the binomial base is $(12/11)(4/3)=16/11$. The $O_{16}$ edge limit is too large until this comparison has been removed. Two more finite comparisons intervene before the $O_{17}$ limit.

## Exact sequence of obstructions

For $k\ge1$ let $Q_j$ count words with $k$ copies each of $1,2,3$, with prefix counts $\#1\ge\#2\ge\#3$, avoiding $321$ as a subsequence and having $j$ adjacent strict descents. Put $D=\lfloor3k/2\rfloor-1$. We seek the largest $\eta$ for weak log-concavity of $Q_j/\binom Dj^\eta$ at selected $1\le j<D$.

Write $O_m$ for all odd-row positions $j=D-m$ in this range. Start by omitting $O_1,\ldots,O_{15}$ and the eight tests $(2,1),(4,2),(6,2),(4,3),(6,3),(8,9),(8,3),(4,1)$. Each further omission is cumulative. All coefficients and $D$ stay fixed.

| New omission | Exact exponent | Truncated value | Obstruction |
|---|---|---:|---|
| None | $\log_{16/11}(16749018724/8173756085)$ | 1.914661517657 | $(10,11)$ |
| $(10,11)$ | $\eta_{16}$ | 1.915872820055 | Limit on $O_{16}$ |
| $O_{16}$ | $\log_{13/8}(13794605/5435556)$ | 1.918230207989 | $(10,12)$ |
| $(10,12)$ | $\log_{10/7}(187671770521/94617258473)$ | 1.920108635086 | $(12,14)$ |
| $(12,14)$ | $\eta_{17}$ | 1.920340944180 | Limit on $O_{17}$ |
| $O_{17}$ | $\log_{35/26}(27287261085841/15415779211331)$ | 1.921027521640 | $(12,13)$ |

At a finite obstruction the indicated comparison is the unique equality. At a limit the inequality is strict everywhere, and minimizing sequences are precisely those eventually in the indicated band with $k\to\infty$. For $r=2m+1$ the exact limit is

$$
\eta_m=\log_{(m+1)/m}\frac{c_r^2}{c_{r-2}c_{r+2}},
\qquad c_r=\frac{d_r}{2^r r!}.
$$

Page 2 gives the four integers $d_{31},d_{33},d_{35},d_{37}$ that specify both limits. The [finite transcript](finite.txt) gives the reduced ratios. After all six new omissions every comparison is strict at $123/64$.

## Two estimates behind the stronger result

The proof separates each of the two limiting ratios and proves the remaining factor with exponent $123/64$. It uses the same two samples, signed swap identity and shifted weights as the [checkpoint 15 paper](../obstructions/proof.pdf).

- **Positive moments.** If $U$ is an integer plus a sum of independent Bernoulli variables with mean $-b$ and variance $v$, removing one summand at a time gives $\mathbb E U_+^2\ge(\sqrt{b^2+4v}-b)\mathbb E U_+/2$. Appendix H applies this to a difference of two hypergeometric counts.
- **Ties in pair orientations.** A negative orientation score forces both simultaneous-change terms to vanish. A zero score still forces the strict term to vanish. Appendix G combines these events in a single squared norm, retaining the contribution of $H+J$ even if the coefficient of the centered score changes sign.

At $k=286,t=328$ the following are upper bounds on the half-integral, all with denominator $1,600,000,000$. The three positive bounds are inconclusive. The two improvements together give the required negative sign.

| Orientation estimate | Previous moment bound | New moment bound |
|---|---:|---:|
| Previous | 745,114 | 164,094 |
| Including ties | 355,293 | −225,172 |

## Verification

- [Finite and Newton checks](finite.py) · [Transcript](finite.txt). Among 60,492 positions through row 285, the checker omits 2,103. A polynomial majorant succeeds at 58,093 ordinary and 274 adjusted positions. Exact powers settle the other 22, leaving exactly the four finite obstructions. A further 1,354 upper comparisons bridge rows 286 through 586. The unbounded edge bands use 117,430 positive Newton coefficients and two exact leading cancellations.
- [Interval checker](grid.cpp) · [Transcript](grid.txt). The central cover uses 1,591,545 outward-rounded boxes. Its worst half-integral bound is $-32066/1600000000<-0.00002$. Doubling this leaves room for the two tails, both endpoints and the signed correction, together below $0.000033$.
- [Separate diagnostics](checks.py) · [Transcript](checks.txt). A direct recursion on the words agrees through row 24. The program also recomputes the leading coefficients by grouping vacancy counts, checks 574 first-difference comparisons and tests the exact second difference and positive-moment bound in 210 sample configurations. It separately checks 9,477 conditional sign cases, including both signs and zero for the coefficient of the oriented score.

## Replay

Use 64-bit Linux with GCC, GMP development headers, Python 3.10 or later and Tectonic. Keep assertions enabled. Run the two row jobs sequentially with about three GiB free. The [row generator](rows.cpp) and [hashes](rows.sha256) are unchanged. This checkpoint reused the verified files, checked their overlap and also regenerated the complete rows through 285 with wider packing.

~~~sh
set -eo pipefail
g++ -std=c++17 -O3 -ftrapv grid.cpp -o grid
./grid | diff -u grid.txt -
g++ -std=c++17 -O3 rows.cpp -lgmp -o rows
./rows 285 855 896 > full.txt
./rows 586 204 960 > top.txt
sha256sum -c rows.sha256
python3 -B finite.py | diff -u finite.txt -
python3 -B checks.py | diff -u checks.txt -
tectonic proof.tex
~~~

## Sources and limits

[Umesh Shankar, *Avoiding patterns with three distinct letters in Canon permutations*](https://arxiv.org/html/2608.30002v2) defines the descent polynomial in (7.4) and asks about ordinary log-concavity in Conjecture 9.3. [Scott Schubr](https://research.luminaryoddities.org/all-research?edition=1&paper=upper-edge-log-concavity-for-descents-in-three-letter-ballot-words) studied the upper edge. The normalized hierarchy arose in this project. The proof incorporates the [cut encoding](../cuts/README.md), [two-sample formula](../complete/README.md), [swap identity](../normalized/README.md), [thinning](../sharp/README.md), [tilted estimates](../restricted/README.md), [shifted weight](../deeper/README.md) and [previous moment and orientation estimates](../obstructions/README.md).

This is a computer-assisted argument. Specialist review, formal verification and priority confirmation remain open. After the six additional omissions, is the sharp exponent

$$
\log_{16/11}\frac{2363320996}{1149644725}=1.923211822261\ldots\ ?
$$

The comparison at $(10,3)$ gives this upper bound, below the $O_{18}$ limit $1.924358375139\ldots$. The proved lower bound at this stage is $123/64=1.921875$.
