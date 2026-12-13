# Two sharp exponents for three-letter descent rows

**13 December 2026 · AI-assisted computer-assisted proof proposal for review**

[14-page manuscript](proof.pdf) · [LaTeX source](proof.tex) · [Audit notes](AUDIT.md) · [Earlier normalized theorem](../normalized/README.md)

For a word containing $k$ copies of each of $1,2,3$, require $\#1\ge\#2\ge\#3$ in every prefix and forbid $321$ as a subsequence. Write $Q_j$ for the count with $j$ adjacent strict descents. This is the coefficient of degree $j$ in [Shankar's equation (7.4)](https://arxiv.org/html/2608.30002v2#S7). Set $D=\lfloor3k/2\rfloor-1$ and take $1\le j<D$.

**Proposed answer.** The largest real $\eta$ for which $Q_j/\binom Dj^\eta$ is weakly log-concave in every row is $\log_3(64/15)$. We also obtain the exact answer when the one equality comparison is omitted.

| Interior comparisons required | Exponent | Status |
|---|---|---|
| Every $(k,j)$ | $\log_3(64/15)=1.320605000710\ldots$ | Sharp, with equality only at $(3,2)$ |
| All except $(3,2)$ | $\log_2(9245/3288)=1.491463020609\ldots$ | Sharp, strict everywhere and approached as odd $k\to\infty$ at $j=D-1$ |
| All except $j=D-1$ in odd rows | $3/2=1.5$ | Strict lower guarantee. Sharpness in this restricted problem remains open. |

An omission removes only the specified inequality. All adjacent comparisons still use the original coefficients. [Shankar's Conjecture 9.3](https://arxiv.org/html/2608.30002v2#S9.SS2) asks for ordinary log-concavity, corresponding to $\eta=0$. [Schubr](https://research.luminaryoddities.org/all-research?edition=1&paper=upper-edge-log-concavity-for-descents-in-three-letter-ballot-words) previously studied the upper-edge polynomials. This project previously supplied [all-row ordinary](../complete/README.md) and [strict exponent-one](../normalized/README.md) arguments. The sharp exponents are further questions of this project. Priority, external specialist review and formal verification remain open.

## Why the two constants differ

Write $R_j=Q_j^2/(Q_{j-1}Q_{j+1})$ and $B_j=(j+1)(D-j+1)/(j(D-j))$. The test is $R_j\ge B_j^\eta$. At $k=3$ the row $(1,10,16,6)$ gives $R_2=64/15$ and $B_2=3$. The second obstruction occurs at the same distance from the top in arbitrarily large odd rows. At offsets $r=3k-2j-2$ of $1,3,5$ the leading terms in $k$ are $2k$, $(43/24)k^3$, $(137/240)k^5$. Thus at $r=3$ we have $R_j\to9245/3288$ and $B_j\to2$. For all odd $k\ge5$ this column satisfies the stronger bound

$$
R_j>\frac{9245}{3288}\left(\frac{j+1}{j}\right)^{3/2}.
$$

Every interior comparison outside that column satisfies $R_j>B_j^{3/2}$.

## How the proof covers infinitely many rows

* **Finite rows.** The [integer checker](finite.py) tests the three binomial coefficients directly for 60,492 positions through $k=285$, including the isolated exception. Its [output](finite.txt) includes the leading coefficients above.
* **Infinite bands.** For $k\ge286$ use polynomiality from the [earlier manuscript](../complete/proof.pdf), pages 12–13. Positive Newton expansions cover $j\le100$ and $r\le192$ with 41,400 lower and 37,633 upper coefficients. In the special column the nominal degree-15 coefficient vanishes and all 15 remaining coefficients are positive.
* **Central region.** Put $t=j+1$, $K=3k/2+1$, $L=K-t=(r+2)/2$, $\mu=tL/K$. The remaining positions have $\mu>75$. A new coupling thins one sampled color and bounds its positive-part second moment from below. This supplies the margin for a stronger tilted inequality. The proof retains both neighbors in the surplus correction and sums the widest cells at their actual parity-dependent centers. The [interval checker](grid.cpp) bounds 4,622,686 boxes with a worst half-integral below $-0.0015$. [Strip bounds](grid.txt)
* **Diagnostics.** An [independent direct word recursion](model.py) tests the exponent bases through $k=20$. It also verifies 623 thinning laws and associated moment inequalities through $k=14$. [Output](model.txt)

## Replay

Use GCC on 64-bit Linux with GMP development headers, Python 3.10 or later and Tectonic. Keep assertions enabled. Generate the integer files sequentially with about 3 GiB free, or reuse files matching the [earlier hashes](../complete/rows.sha256).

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

After excluding the entire odd penultimate column, is the optimal exponent $\log_4 9=1.584962500721\ldots$? The $k=2$ row $(1,3,1)$ supplies that upper bound. The present argument leaves the interval from $3/2$ to $\log_4 9$.
