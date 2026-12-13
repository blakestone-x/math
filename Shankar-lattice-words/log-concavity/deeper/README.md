# Eight further sharp exponents for three-letter descent rows

**13 December 2026 · AI-assisted proof proposal for review**

[22-page manuscript](proof.pdf) · [LaTeX source](proof.tex) · [Five preceding exponents](../restricted/README.md)

After omitting the first four odd edge bands and the comparisons at $(2,1)$ and $(4,2)$, the largest admissible exponent is

$$
\boxed{\log_{6/5}(1796915573306919/1298811411973240)=1.780492019839\ldots}
$$

All remaining comparisons are strict there. The obstruction is a limit along the fifth odd edge band. The [preceding paper](../restricted/proof.pdf) gave the upper bound and a strict lower bound of $7/4$.

## Eight successive problems

Count words with $k$ copies each of $1,2,3$, with prefix counts $\#1\ge\#2\ge\#3$, avoiding the subsequence $321$. Let $Q_j$ count these words with $j$ adjacent strict descents and put $D=\lfloor3k/2\rfloor-1$. We seek the largest $\eta$ making $Q_j/\binom Dj^\eta$ weakly log-concave at every retained interior index. Write $O_m$ for all odd-row comparisons $j=D-m$ with $1\le j<D$.

Start with the six omissions above. Each further omission is cumulative. Omitting a test leaves all neighboring coefficients and the original degree in place.

| New omission | Sharp exponent, truncated | Obstruction |
|---|---:|---|
| None | 1.780492019839 | Limit on $O_5$ |
| $O_5$ | 1.808461374979 | Limit on $O_6$ |
| $O_6$ | 1.830131133959 | Limit on $O_7$ |
| $O_7$ | 1.847404221590 | Limit on $O_8$ |
| $O_8$ | 1.861492067163 | Limit on $O_9$ |
| $O_9$ | 1.866263188322 | Only equality at $(6,2)$, giving $\log_{7/4}(534361/188045)$ |
| $(6,2)$ | 1.870716983055 | Only equality at $(4,3)$, giving $\log_2(128/35)$ |
| $(4,3)$ | 1.873200024002 | Limit on $O_{10}$ |

For a limit on $O_m$ the exact answer is $\log_{(m+1)/m}(c_r^2/(c_{r-2}c_{r+2}))$ with $r=2m+1$. The leading coefficient $c_r$ of $Q_{(3k-r-2)/2}$ in $k$ is the integer $d_r$ on page 2 divided by $2^r r!$. The [transcript](finite.txt) gives each reduced rational ratio. All finite tests are strict at every limit exponent.

## What makes the proof work

Write $t=j+1$, $K=3k/2+1$, $L=K-t$, $\mu=tL/K$. In the central range the proof weights the upper neighbor by

$$
 \rho=\frac{t(t+1)}{L(L+1)}\left(1+\frac{3}{4L}\right)
$$

and the lower neighbor by its reciprocal. This extra factor changes which of two first differences is needed. Near the central cut, deleting an observation avoids a term involving a positive part. Farther out, adding an observation gives the stronger bound. The resulting weighted inequality has right side $2(1-0.945/\mu)Q_j$ and implies strictness at $15/8$ in the central region.

- [Integer comparisons and edge certificates](finite.py) classify all 60,492 interior positions through row 285. Across the two infinite bands, 117,921 Newton coefficients are positive and six leading coefficients cancel exactly. The larger lower band goes through $j=140$. [Results](finite.txt)
- [Interval checker](grid.cpp) covers the remaining indices with 835,649 boxes. The half-integral upper bound is $-33363/1600000000$. Both tails, both endpoints and the correction together cost less than $0.000033$ after doubling the integral. [Results](grid.txt)
- [Separate diagnostics](checks.py) reconstruct the rows directly from the words through $k=24$, recover nine leading coefficients by grouping the six vacancy counts, and test both first differences and the signed identity on 574 sample configurations. [Results](checks.txt)

**Boundary checks.** At $(7,3)$ the adjusted $15/8$ inequality fails, but the original comparison is strict at $11/6>\eta_6$ and that index leaves with $O_6$. Three more positions pass the power test while failing its polynomial majorant. At $k=286,t=332$ the unshifted upper estimate is positive, while the shifted estimate is negative. This last diagnostic measures the strength of the proof technique.

## Replay

Use GCC on 64-bit Linux with GMP development headers, Python 3.10 or later and Tectonic. Keep assertions enabled. Run the row jobs sequentially with about three GiB free. The [row generator](rows.cpp) and [hashes](rows.sha256) are unchanged from the [ordinary proof](../complete/README.md). This checkpoint reused the two integer files after hash and overlap checks.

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

## Sources and limits

[Umesh Shankar, *Avoiding patterns with three distinct letters in Canon permutations*](https://arxiv.org/abs/2608.30002) defines the descent refinement in equation (7.4) and asks about ordinary log-concavity in Conjecture 9.3. [Scott Schubr](https://research.luminaryoddities.org/all-research?edition=1&paper=upper-edge-log-concavity-for-descents-in-three-letter-ballot-words) studied the upper edge. The normalization questions arose in this project. The manuscript includes the [cut encoding](../cuts/README.md), [sample representation](../complete/README.md), [swap identity](../normalized/README.md), [thinning argument](../sharp/README.md) and [tilted moment estimates](../restricted/README.md) used in the proof.

The result is a computer-assisted argument. Specialist review, formal verification and priority confirmation remain open. After removing $O_{10}$ as well, we obtain strictness at $15/8$. Is the next exact value the $O_{11}$ limit

$$
\log_{12/11}\left(\frac{4350485164317641032221703632123075}{3692994598196175099201516939559312}\right)=1.883083608398\ldots\ ?
$$
