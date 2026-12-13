# Three-row lattice words and pattern avoidance

**12 December 2026.** AI-assisted proof proposals for review.

- **9.1 and 9.4** · [Real zeros and compatible paths](real-roots.pdf) · [LaTeX](real-roots.tex) · [Exact checks](check-paths.py) · [Expected output](path-checks.txt)
- **9.2 and 9.5** · [Transcendence and a moment counterexample](proof.pdf) · [LaTeX](proof.tex) · [Exact checks](verify.py) · [Expected output](verification.txt)

- **9.3 fixed cuts** · [Ultra-log-concavity in every cut fiber](log-concavity/cuts/README.md) · [Proof](log-concavity/cuts/cut.pdf) · [Exact checks](log-concavity/cuts/check-cut.py).
- **9.3 quantitative partial theorem** · [Strict normalized log-concavity](log-concavity/README.md) for every $k\le164$, the first 34 and last 15 interior positions, two growing edge bands and an explicit central region.
- **9.3 complete ordinary theorem** · [Strict log-concavity in every row](log-concavity/complete/README.md), a proposed positive answer to Conjecture 9.3 for all $k\ge1$.
- **9.3 normalized strengthening** · [Paired-mark and edge estimates](log-concavity/paired-marks/README.md). Strict log-concavity after division by $\binom{\lfloor3k/2\rfloor-1}{j}$ remains open.

## Four answers

The source is Umesh Shankar, [*Avoiding patterns with three distinct letters in Canon permutations*](https://arxiv.org/abs/2608.30002), using the numbering of the text with conjectures in §9. Consider words with $k$ copies of each of $1,2,3$ and with prefix counts weakly decreasing in letter order. Write $Q_k$ for the count avoiding $321$ as a subsequence and $B_k$ for the count in which all ones precede all threes. Take $Q_0=B_0=1$.

| Claim | Answer | Argument |
|---|---|---|
| 9.1 · Does the descent polynomial on the $231$-avoiding class have only real zeros? | Yes, with $k$ simple negative roots for $k\ge3$. | A ballot convolution expresses the polynomial as a quadratic differential operator applied to a shifted Jacobi polynomial after a change of variable and scaling. |
| 9.2 · Is the series for $Q_k$ transcendental? | Yes, even over $\mathbb C(z)$ | The three binomials of Shankar's Theorem 8.1 have independent Gaussian factors after a linear change of indices. The allowed triples fill one parity class. |
| 9.4 · Is there a fixed path model for the $321$-avoiding class? | Yes, three Dyck paths of semilength $k$. | The steps for each shared two locate an insertion vertex and test avoidance. The paths recover $b,c,r$. |
| 9.5 · Are both sequences Stieltjes moment sequences? | **No.** Only $B_k$ is. | Shankar's Theorem 7.2 gives a mixture of two products of beta variables for $B_k$. The $Q_k$ violate positivity of an integrated square. |

## Descent zeros and the path construction

The real-rootedness argument uses the sign of the differential operator at each comparison root. The sign bound applies uniformly from $k=12$. An integer table on page 3 covers the smaller degrees. The proof for 9.4 uses the path alternative in the question. For general pairwise reconstruction see [Fleischmann et al.](https://pmc.ncbi.nlm.nih.gov/articles/PMC7247882/). [Li's related work](https://crabresearch.com/research/canon-permutation-rigidity-descents?lang=en) also studies the three-letter decomposition.

Run with Python 3.10 or later and assertions enabled.

```sh
python3 check-paths.py | diff -u path-checks.txt -
```

This checks every entry of the sign table, compares the closed form to a direct descent count through $k=50$, and round-trips all compatible triples through $k=5$. The two latter tests are diagnostics. Build the manuscript with two passes of `pdflatex real-roots.tex`.

## Growth and transcendence

$$
Q_k\sim\frac{2\cdot8^k}{\pi k},
\qquad \sum_{k\ge0}Q_k z^k\sim\frac2\pi\log\frac1{1-8z}
\quad(z\uparrow1/8).
$$

In a polynomial relation, every coefficient vanishing at $1/8$ still tends to zero after multiplication by any fixed power of this logarithm. That leaves an uncancelled highest power with a nonvanishing coefficient. The calculation must retain both the factor $1/4$ from the three binomial lengths and the factor $1/2$ from the lattice density. The finite tests do not enter this proof.

The sequence for $k\ge1$ is [OEIS A284733](https://oeis.org/A284733), row three in Table 1 of [Anderson, Egge, Riehl, Ryan, Steinke and Vaughan](https://arxiv.org/abs/1605.06825). Shankar already gives the exact sum and D-finiteness. The asymptotic and transcendence concern this specific row.

## Exact counterexample

For $L(t^k)=Q_k$, the polynomial coefficient lists on page 3 give

$$
L(P^2)=-10\,402\,228,\qquad L(tR^2)=-897\,320.
$$

The first rules out even a Hamburger representation. The second uses one fewer term and rules out a Stieltjes representation. The leading Hankel determinants are negative at orders 13 and 12 for shifts zero and one respectively. All smaller **leading** determinants at each of those shifts are positive. Checking only the order-seven matrix in the source cannot detect this failure.

Run the moment checks from this directory with Python 3.9 or later and assertions enabled.

```sh
python3 verify.py | diff -u verification.txt -
```

The direct prefix recursion tracks the three letter counts and whether a $32$ has appeared. It forbids appending a one after such a pair for $Q$ and after any three for $B$. This reproduces every input through $k=24$ independently of the ballot formulas. The program checks the beta moments as exact fractions, both quadratic forms by direct summation and the determinants by integer elimination. The small coefficients were obtained by fixing a monic leading term and rounding successively in a triangular completion of squares. Only their direct evaluations matter.

To rebuild the paper, run `pdflatex proof.tex` twice in a TeX Live installation with the Palatino fonts.

## Scope and follow-up

The formulas for the two sequences are prior work. A literature search using the author, title, conjecture numbers, rectangular-poset formulation and numerical terms found no earlier resolution of these four questions. Priority, formal verification and independent human review are unconfirmed. One next question is whether the descent counts in the $321$-avoiding class are log-concave for every $k$ (Shankar 9.3). Neither the univariate asymptotic nor the negative Hankel forms decide this.
