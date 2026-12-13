# Five sharp exponents for three-letter descent rows

**13 December 2026 · AI-assisted proof proposal for review**

[17-page manuscript](proof.pdf) · [LaTeX source](proof.tex) · [Audit notes](AUDIT.md) · [Earlier sharp exponents](../sharp/README.md)

Let $Q_j$ count words with $k$ copies of each of $1,2,3$, with $\#1\ge\#2\ge\#3$ in every prefix, avoiding the subsequence $321$ and having $j$ adjacent strict descents. Set $D=\lfloor3k/2\rfloor-1$. The problem is to maximize $\eta$ such that $Q_j/\binom Dj^\eta$ is weakly log-concave at every required interior position.

**After omitting the penultimate comparison of every odd row, the sharp exponent is $\log_4 9=\log_2 3$.** Equality holds only at $(k,j)=(2,1)$. At all other retained positions the inequality is strict even at the larger exponent in the second line below.

Let $O_m$ denote all interior pairs $(k,j)$ with $k$ odd and $j=D-m$. The first column lists **all omissions** in each problem. Omitted comparisons leave both neighboring tests and their input coefficients unchanged.

| Comparisons omitted | Largest exponent | Approximation | Obstruction |
|---|---|---:|---|
| $O_1$ | $\log_4 9$ | 1.584963 | Only equality at $(2,1)$ |
| $O_1,(2,1)$ | $\log_{3/2}(12612768/6555995)$ | 1.613776 | Limit on $O_2$ |
| $O_1,O_2,(2,1)$ | $\log_{4/3}(2789469147/1715044912)$ | 1.690797 | Limit on $O_3$ |
| $O_1,O_2,O_3,(2,1)$ | $\log_2(147/44)$ | 1.740241 | Only equality at $(4,2)$ |
| $O_1,O_2,O_3,(2,1),(4,2)$ | $\log_{5/4}(2748504776380/1862834171643)$ | 1.743084 | Limit on $O_4$ |

The limit cases are strict everywhere at their sharp exponents. Removing $O_4$ in the last line gives strictness at $7/4$.

## Proof and checks

Write $R_j=Q_j^2/(Q_{j-1}Q_{j+1})$ and $B_j=(j+1)(D-j+1)/(j(D-j))$. The normalized comparison is $R_j\ge B_j^\eta$. On $O_m$, $B_j=((m+1)/m)((j+1)/j)$. For $m=2,3,4$ the ratio inside the corresponding logarithm comes from the three leading edge coefficients at offsets $r-2,r,r+2$, where $r=3k-2j-2=2m+1$. The proof gives the stronger adjusted estimate $R_j>(\lim R_j)((j+1)/j)^{7/4}$ there except at $(3,1)$, where a separate exact test suffices.

* The [finite checker](finite.py) classifies 60,492 comparisons through $285$, certifies all logarithm orderings by rational bounds and checks 41,400 lower and 37,615 upper positive Newton coefficients plus three leading cancellations. [Recorded results](finite.txt)
* Outside the two infinite edge bands the effective sample size $\mu$ exceeds $75$. An exponential change of measure bounds ties, strict tails and a truncated second moment of the difference of two sampled counts. The [interval checker](grid.cpp) covers 4,526,212 boxes. The [worst half-integral bound](grid.txt) is below $-0.0004$. Including both tails, the endpoints and the surplus leaves the comparison strictly negative.
* The [separate diagnostics](model.py) recover the words through $k=24$, compute the leading coefficients directly from six vacancies and test 21,878 conditional states. [Recorded results](model.txt)

[Shankar, equation (7.4) and Conjecture 9.3](https://arxiv.org/html/2608.30002v2) concerns the descent polynomial and ordinary log-concavity. [Schubr](https://research.luminaryoddities.org/all-research?edition=1&paper=upper-edge-log-concavity-for-descents-in-three-letter-ballot-words) studied the upper edge. The normalization questions arose in this project. We use the [cut representation and polynomial bounds](../complete/proof.pdf), [sample swaps](../normalized/proof.pdf) and [thinning argument](../sharp/proof.pdf). Specialist review, formal verification and priority confirmation remain open.

## Replay

Use GCC on 64-bit Linux with GMP development headers, Python 3.10 or later and Tectonic. Keep assertions enabled. Generate the two row files sequentially with about 3 GiB free, or reuse files matching the [published hashes](../complete/rows.sha256).

~~~sh
g++ -std=c++17 -O3 -ftrapv grid.cpp -o grid
./grid | diff -u grid.txt -
python3 -B model.py | diff -u model.txt -
g++ -std=c++17 -O3 ../complete/rows.cpp -lgmp -o rows
./rows 285 855 896 > full.txt
./rows 586 204 960 > top.txt
sha256sum -c ../complete/rows.sha256
python3 -B finite.py | diff -u finite.txt -
tectonic proof.tex
~~~

## Next question

After the last line and the additional omission of $O_4$, is the sharp exponent $\log_{6/5}(1796915573306919/1298811411973240)=1.780492\ldots$? This upper bound comes from $O_5$. The proposed proof gives $7/4$ in this remaining problem.
