# A finite obstruction before the eleventh odd limit

**13 December 2026 · AI-assisted proof proposal for review**

[26-page proof](proof.pdf) · [LaTeX source](proof.tex) · [Preceding eight exponents](../deeper/README.md)

**The $O_{11}$ candidate from checkpoint 14 is false.** After all omissions through $O_{10}$, the sharp exponent is

$$
\boxed{\log_{8/5}\frac{8369449}{3456899}=1.881296340152\ldots}
$$

Equality occurs only at $(k,j)=(6,3)$. Row six has coefficients $1,65,731,2893,4729,3252,874,72,1$. At $j=3$ the adjacent ratio is $2893^2/(731\cdot4729)$ and its binomial counterpart is $8/5$. This comparison survives the omissions and fails at the proposed $O_{11}$ limit $1.883083608398\ldots$. Removing $(6,3)$ makes that limit sharp.

## Nine successive sharp exponents

For $k\ge1$, count words with $k$ copies of each of $1,2,3$, with prefix counts $\#1\ge\#2\ge\#3$, avoiding $321$ as a subsequence. Let $Q_j$ count words with $j$ adjacent strict descents and put $D=\lfloor3k/2\rfloor-1$. We require weak log-concavity of $Q_j/\binom Dj^\eta$ at selected $1\le j<D$.

Let $O_m$ consist of the odd-row tests at $j=D-m$ in this range. Start by omitting $O_1,\ldots,O_{10}$ and $(2,1),(4,2),(6,2),(4,3)$. Each new omission below is cumulative. Omitting a comparison leaves $D$ and every coefficient unchanged.

| New omission | Exact exponent | Truncated value | Obstruction |
|---|---|---:|---|
| None | $\log_{8/5}(8369449/3456899)$ | 1.881296340152 | $(6,3)$ |
| $(6,3)$ | $\eta_{11}$ | 1.883083608398 | Limit on $O_{11}$ |
| $O_{11}$ | $\eta_{12}$ | 1.891538152759 | Limit on $O_{12}$ |
| $O_{12}$ | $\eta_{13}$ | 1.898852562941 | Limit on $O_{13}$ |
| $O_{13}$ | $\log_{5/3}(826875/312862)$ | 1.902589241618 | $(8,9)$ |
| $(8,9)$ | $\eta_{14}$ | 1.905242832790 | Limit on $O_{14}$ |
| $O_{14}$ | $\log_{3/2}(92289698/42607215)$ | 1.906227935254 | $(8,3)$ |
| $(8,3)$ | $\eta_{15}$ | 1.910873661887 | Limit on $O_{15}$ |
| $O_{15}$ | $\log_{5/2}(121/21)$ | 1.911258126873 | $(4,1)$ |

At a finite obstruction only the indicated comparison is an equality. At a limit every retained test is strict, and a minimizing sequence must eventually stay in the indicated band with $k\to\infty$. For $r=2m+1$ the exact value is

$$
 \eta_m=\log_{(m+1)/m}\frac{c_r^2}{c_{r-2}c_{r+2}},
 \qquad c_r=\frac{d_r}{2^r r!}.
$$

Page 2 gives the integers $d_r$ and the [exact transcript](finite.txt) gives the reduced ratios. They come from leading coefficients of the upper columns, independently checked by grouping six vacancy counts in [checks.py](checks.py).

## How the proof works

The proof establishes strict exponent $65/34$ away from the listed obstructions. On the five limit bands it separates the limiting ratio and proves the same exponent for the factor $(j+1)/j$. The central argument compares the two neighboring entries with reciprocal weights, switching between adding and deleting observations. Three estimates sharpen the previous argument.

- **Fourier phase.** A quadratic correction to an absolute moment bound exploits the standardized mean of a sum of Bernoulli variables. Appendix E integrates a rational polynomial enclosure.
- **Conditional covariance.** Conditioning one draw to be a success gives a lower slope for the conditional mean of one positive part as the other increases. Appendix F turns the slope into a variance contribution.
- **Random pairs.** Match labels belonging to just one of two samples. After conditioning on the unordered pairs, random orientations put half a centered square on a side where both simultaneous-change terms vanish. Appendix G quantifies the saving.

[Finite checker](finite.py) · [Results](finite.txt). The check covers 60,492 positions through row 285 and 1,354 more upper comparisons through row 586. The polynomial majorant fails at 13 positions. Exact powers leave precisely the four finite obstructions. The two infinite edges have 117,712 positive Newton coefficients and five exact leading cancellations.

[Interval checker](grid.cpp) · [Results](grid.txt). The remaining region uses 1,215,982 outward-rounded boxes. Its worst half-integral upper bound is $-32617/1600000000$. Doubling this leaves room for both tails, both endpoints and the correction, together below $0.000033$.

[Separate diagnostics](checks.py) · [Results](checks.txt). The program reconstructs the original words through row 24, tests the signed identity and both first differences on 574 configurations, checks 7,562 conditional slopes and examines the orientation identities on 210 configurations. At $k=286,t=328$ the unshifted upper estimate is positive while the shifted one is negative. This diagnostic measures the strength of the estimate.

## Replay

Use 64-bit Linux with GCC, GMP development headers, Python 3.10 or later and Tectonic. Keep assertions enabled. Run the row jobs sequentially with about three GiB free. The [row generator](rows.cpp) and [hashes](rows.sha256) match the [preceding package](../deeper/README.md). This checkpoint reused those integer files after hash and overlap checks.

~~~sh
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

## Sources and scope

[Umesh Shankar, *Avoiding patterns with three distinct letters in Canon permutations*](https://arxiv.org/abs/2608.30002) asks about ordinary log-concavity of the descent polynomial in Conjecture 9.3. [Scott Schubr](https://research.luminaryoddities.org/all-research?edition=1&paper=upper-edge-log-concavity-for-descents-in-three-letter-ballot-words) studied the upper edge. The normalization questions arose in this project. The proof incorporates the [cut encoding](../cuts/README.md), [sample formula](../complete/README.md), [swap identity](../normalized/README.md), [thinning](../sharp/README.md), [tilted estimates](../restricted/README.md) and [shifted weight](../deeper/README.md).

This is a computer-assisted argument. Specialist review, formal verification and priority confirmation remain open. After omitting $(4,1)$ as well, strictness holds at $65/34$. Is the sharp exponent then

$$
\log_{16/11}\frac{16749018724}{8173756085}=1.914661517657\ldots\ ?
$$

The comparison at $(10,11)$ gives this upper bound, below the $O_{16}$ limit $1.915872820055\ldots$.
