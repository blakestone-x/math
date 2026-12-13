# Polynomial filters for five-cell derangements

**13 December 2026 · AI-assisted proof proposal · External review and priority confirmation pending**

[Six-page proof](proof.pdf) · [LaTeX](proof.tex) · [Evaluator](evaluate.py) · [Expansion and certificate](expand.py) · [Independent series checks](verify.txt)

The minimum shift span for the original five-cell derangement counts $d_N=[z^N]D_0(z)$ remains **70**, with minimum degree **603** at that span. We give a compact evaluator, a reproducible full expansion, and a classification of the minimum span under **every polynomial filter**.

## The filter theorem

Let $R$ be the primitive integer denominator, with positive leading coefficient, of the rational coordinate in the [earlier decomposition](../../proof.pdf). Its [44 coefficients](blocks.py) start at $R_0=16$ and end at $R_{43}=288$. The certificate recomputes it from the source data. For every nonzero $H\in\mathbb C[z]$ the minimum span of an eventual polynomial-coefficient recurrence for $[z^N]H(z)D_0(z)$ is

$$
70-\deg\gcd(H,R).
$$

In particular no polynomial filter reduces the span below 27. With $L$ the backward shift, $R(L)$ is the greatest constant-coefficient right factor common to all recurrences for $d$, up to scalars. For any divisor $H$ of $R$ of degree $h$, the exact [earlier frontier](../README.md) translates. A recurrence for the filtered sequence of span at most $s$ and coefficient degree at most $m$ exists exactly when

$$
s+h\ge70,\qquad m\ge10,\qquad (s+h-69)(m-9)>593.
$$

The proof first removes the rational coordinate. Six exact ranks leave at most 27 conditions on 28 lag coefficients. After triangular elimination, signed minors of a $27\times28$ matrix with the appropriate determinant scaling specify one recurrence. Interpolating at 728 integers recovers the polynomials exactly by a degree bound. Dividing out a degree-75 gcd leaves 28 polynomials $q_a$ of degree 603.

Right division by the resulting shortest recurrence proves the common factor statement. Extending the minimum span formula to arbitrary filters takes another argument. Nine exact calculations with the highest powers of $N$ show that the operator on the filtered sequence kills no nonzero sum of polynomials times exponentials with nonzero bases. Counting solutions in the kernel of $H(L)$ proves the lower bound.

## Computing the original counts

For $e_N=\sum_{j=0}^{43}R_jd_{N-j}$ the two updates, valid at every $N\ge71$, are

$$
e_N=-\frac{\sum_{a=1}^{27}q_a(N)e_{N-a}}{q_0(N)},\qquad
d_N=\frac{e_N-\sum_{j=1}^{43}R_jd_{N-j}}{16}.
$$

The [70 seeds](seeds.txt) are $d_1,\ldots,d_{70}$, one per line. They initialize $e_{44},\ldots,e_{70}$ and $d_{28},\ldots,d_{70}$. Subsequent steps retain 27 filtered values and 43 original values. The full original recurrence has coefficient polynomial in the lag variable $R(z)\sum_a q_a(N)z^a$. The program checks exact integer divisions.

The threshold $N=71$ matters. The primitive recurrence has nonzero output at all indices $8,\ldots,70$. At filtered span 27, a recurrence required to include every $N\ge27$ costs degree 647, and all its coefficients vanish at $N=27,\ldots,70$. The [earlier order-eleven equation](../../README.md) still uses fewer seeds.

## Direct evaluation and replay

Run here with Python 3.10 or later, assertions enabled, and [python-flint 0.9.0](https://pypi.org/project/python-flint/0.9.0/). For a single vector or a short forward run no expansion file is needed.

~~~sh
python3 -m pip install python-flint==0.9.0
python3 -B evaluate.py --at 71
python3 -B evaluate.py --term 100
~~~

The first command after installation prints the primitive integer coefficients in order $d_{71},\ldots,d_1$, last coefficient positive. The second prints

~~~text
563148839770157614508267193225067574465834593207105823861491
~~~

For $N\ge74$, [blocks.py](blocks.py) uses six sparse triangular systems of sizes 72, 72, 72, 72, 145 and 294, then one square solve of size 27. At $71,72,73$ the triangular pivots or raw minors can vanish. The program uses [three stored vectors](early.txt), in filtered order with first entry positive, checked against the full expansion. The [previous evaluator](../check.py) is needed only for the timing comparison.

For longer runs generate the optional 14,972,888-byte CSV locally. The 28 lines correspond to $a=0,\ldots,27$. Each contains 604 integer coefficients of $q_a$ in increasing powers of $N$. The canonical file uses LF endings and SHA-256
**4bda612cab612605ea57b12d14ae2ed195e26c1561c4ac66312fce56982d4688**.

~~~sh
python3 -B expand.py --export /tmp/d0-filter.csv | diff -u expand.txt -
python3 -B verify.py /tmp/d0-filter.csv | diff -u verify.txt -
python3 -B evaluate.py --cache /tmp/d0-filter.csv --term 1024
python3 -B timing.py /tmp/d0-filter.csv
tectonic proof.tex
~~~

- [Expansion transcript](expand.txt) covers all six ranks, 728 exact interpolation nodes, the polynomial gcd, four additional evaluations, the three early vectors, the lag gcd and nine indicial tests.
- [Verification](verify.py) uses [the independent moment expansion](../../compare.py). All 954 updates from 71 through 1024 agree. Seven direct vectors have zero residuals. Deliberately missing, reversed, shifted and perturbed coefficients, an invalid starting index and a truncated file are detected.
- [Timing comparison](timing.txt) checks every coefficient against the previous $886\times886$ solve at four indices. At $N=100$ one local run took 1.496 seconds with that solve, 0.041 seconds with triangular elimination and 0.0043 seconds with the expansion loaded. These single-run timings exclude setup and one-time expansion. They are machine-dependent.

## Scope and next question

The proof uses the preceding rational system, the [recurrence profile](../proof.pdf) for optimality and the [forward addendum](../forward.md) for the newest coefficient and starting index. The generator imports [span70.py](../span70.py) and [frontier.py](../frontier.py) for the block data and polynomial conversion. Those read [equation.py](../../equation.py), [exact.py](../../exact.py), [span.py](../../span.py) and [coefficients.txt](../../coefficients.txt). No large pencil is built by the new evaluator or expansion script. Finite series tests check implementation separately from the proof.

Removing only the simple poles initially gave 34 lag coefficients. Their expansion exposed a further factor $(z^2-1)^3$, explaining why the entire rational denominator is the useful filter. No claim of optimal running time or minimum seed count is made.

**Next question.** For a filter $H$ that does not divide $R$, what is the least coefficient degree at the minimum span $70-\deg\gcd(H,R)$?
