# Two leading coefficients for the seventh greedy Sidon term

[Proof](proof.pdf) · [Editable source](proof.tex) · [Exact verifier](check.py) · [Expected output](checks.txt) · [Sixth-term input](../sixth/README.md)

**12 December 2026. AI-assisted proof proposal for independent review.** In [§7 of *Bounds for Greedy $B_h$-Sets*](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v32i2p39/pdf/#page=12), O'Bryant asks whether the terms increase with the order. The seventh positive term decreases infinitely often. Here the sequence starts with zero, which is excluded from the index count.

## The two limits

Let $S=\{1,5,11,15,21\}$ modulo 30. We obtain

$$
\gamma_7(h)=
\begin{cases}
(46/675)h^6+O(h^5)&h\bmod30\in S,\\
(224/3375)h^6+O(h^5)&h\bmod30\notin S.
\end{cases}
$$

Each of the five classes in $S$ leads to a smaller value at the next order for all sufficiently large orders. The drop is asymptotic to $(2/1125)h^6$. Thus the lower density of strict decreases is at least $1/6$. The period of the leading coefficient is exactly 30. This constrains any eventual quasipolynomial period, which could be larger. The result leaves the sign between consecutive orders of the same leading coefficient undetermined.

## Why the leading coefficient changes

In the first six positive terms, expand each term after one in the preceding terms and divide the digit relations by $h$. On any fixed class modulo 30, this gives a limiting five-dimensional lattice. The [digit table](../sixth/digits.txt) gives five possible bases. Permuting the coefficient assigned to zero along with the first three coefficients reduces them to two cases, C and E.

A candidate at scale $th\gamma_6$ has lower digits represented by a point $x$ modulo this lattice. A collision with $m$ copies uses a lattice translate of $mx$. Its positive coordinates must sum to at most $1-mt$ and its negative magnitudes to at most one, in the limit. Page 2 proves that the largest $t$ for which this covers every point gives the correct integer scale up to $O(\gamma_6)$. The argument shifts all lower digits by a bounded amount to handle the boundary of the negative budget.

The two covering thresholds are $28/75$ and $23/60$. Both require one-copy and two-copy collisions. The verifier gives explicit points where one copy is insufficient. For each threshold it checks coverage of an entire box of real points and a separate witness showing that any increase fails. It uses exact integer arithmetic throughout.

~~~sh
python3 check.py | diff -u checks.txt -
~~~

Use Python 3.10 or later with assertions enabled. The proof uses the [fifth](../README.md) and [sixth](../sixth/README.md) term proofs. The command above checks the new covering argument. It does not replay those inputs. Build the paper with Tectonic or two passes of pdfLaTeX.

## A lower bound for every fixed index

Page 5 gives a separate application of [Kovačević and Tan's simplex packing theorem](https://arxiv.org/abs/1610.01341). Reducing a greedy prefix modulo its last term preserves the Sidon property on the preceding terms after lowering the order by a constant depending only on the index. In particular, for fixed $d\ge1$,

$$
\gamma_{d+1}(h)\ge \frac{\binom{2d}{d}}{2^d d!} h^d - O_d(h^{d-1}).
$$

This improves the leading constant $1/(d+1)!$ from the ordinary sum count and uses no computer calculation. The finite-group bound is prior work. A literature search by author, title, terms and monotonicity found no earlier resolution of the seventh-term question. External review and priority remain unconfirmed.
