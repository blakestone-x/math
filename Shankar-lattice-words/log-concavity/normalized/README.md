# Ultra-log-concavity of three-letter descent rows

**13 December 2026 · AI-assisted proof proposal for review**

[12-page manuscript](proof.pdf) · [LaTeX source](proof.tex) · [Audit handoff](AUDIT.md) · [Earlier ordinary theorem](../complete/README.md)

For a word with $k$ copies each of $1,2,3$, require $\#1\ge\#2\ge\#3$ in every prefix and forbid $321$ as a subsequence. Let $Q_j$ count such words with $j$ adjacent strict descents and set $D=\lfloor3k/2\rfloor-1$.

**Proposed theorem.** For every $k\ge1$ the row has support $0\le j\le D$, and $Q_j/\binom Dj$ is strictly log-concave at every interior index. Equivalently,

$$
j(D-j)Q_j^2>(j+1)(D-j+1)Q_{j-1}Q_{j+1}.
$$

[Umesh Shankar's Conjecture 9.3](https://arxiv.org/html/2608.30002v2#S9.SS2) asks for ordinary log-concavity. [Scott Schubr, edition 3](https://research.luminaryoddities.org/LO-2026-0306/v/3) reported eventual ordinary log-concavity. This project's [fixed-cut theorem](../cuts/README.md) concerns individual cuts. The [earlier normalized ranges](../paired-marks/README.md) left a finite gap, and the [all-row argument](../complete/proof.pdf) addressed ordinary log-concavity. The proposed result here gives the stronger normalization for the sum over cuts, with no remaining row gap. Priority, formal verification and independent specialist review remain open.

## What changes in the proof

At fixed cut, the enlarged counts from the [earlier paper](../complete/proof.tex) are a product of two binomials times a positive-part moment of two independent samples. Compare adding one object to each sample and deleting one from each. Subtract the effects of swapping one sampled and one unsampled object in each population separately. Each swap preserves the law. The four operations cancel all linear terms in the second difference of the moment.

The exact identity on page 3 leaves two boundary terms and two products. Both signs occur in the boundary terms. A quadratic bound controls them even when one observed difference is zero. Second moments control the other two products. Restoring the exact binomial ratios gives a tilted additive inequality whose sum over all cuts implies the required normalization by the arithmetic–geometric mean inequality.

Set $t=j+1$, $K=3k/2+1$, $L=K-t$, $\mu=tL/K$ and $r=3k-2j-2$. The identity $L=(r+2)/2$ includes the correction from the previous run.

| Region | Check |
|---|---|
| $\mu\ge75$ | [Interval checker](grid.cpp) covers all parameter boxes, with [60 strip bounds](grid.txt). The manuscript treats the tails, binary endpoints and exact correction. |
| $k\le285$ | [Finite checker](finite.py) compares all 60,492 interior positions to the binomially normalized inequality. |
| $k\ge286$, $j\le100$ | 41,200 positive Newton coefficients in two parities. |
| $k\ge286$, $r\le192$ | 37,436 positive Newton coefficients in steps of two. [Recorded finite checks](finite.txt) |
| Diagnostics | [Independent word and sample calculations](model.py) compare 920 exact second differences and test all original rows through 16. [Output](model.txt) |

Outside the last two infinite bands, $k\ge286$ gives $K\ge430$, $t\ge102$ and $L\ge97.5$. Thus $\mu\ge97(1-97/430)>75$. The finite checks prove the infinite edge claims only in conjunction with the polynomial degree bounds in the manuscript.

## Replay

Use GCC on 64-bit Linux with GMP development headers, Python 3.10 or later and Tectonic. Keep assertions enabled. Generate the two files of integer rows sequentially with about 3 GiB free, or reuse rows matching the [earlier hashes](../complete/rows.sha256). The [enumerator](../complete/rows.cpp) is unchanged.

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

What is the largest real $\eta$ for which $Q_j/\binom Dj^\eta$ is weakly log-concave in every row? For $k=3$ the row is $(1,10,16,6)$. At $j=2$ the square-to-neighbor ratio is $64/15$ and the binomial ratio is $3$. This forces $\eta\le\log(64/15)/\log 3$. The proof above gives $\eta=1$. It leaves the sharp exponent open.
