# Fathom proof batch 778: sharp shifted-Hankel bound for cube-root alphabets

**Scope.** This is a finite computational theorem over every field containing a primitive cube root. A separate calculation treats all three-letter alphabets over the two prime fields of orders 5 and 7. Neither calculation settles the three-integer-letter problem.

## 1. The cube-root alphabet

For a finite word $w$, call it admissible if, for every factor $w_i,\ldots,w_{i+2n-2}$ of odd length, its order-$n$ Hankel determinant $\det(w_{i+r+s})_{0\le r,s<n}$ is nonzero. Let $K$ be a field, $\zeta\in K$ have order 3, and $a\in K^\times$. For the alphabet $a\{1,\zeta,\zeta^2\}$:

| Characteristic | Maximum length | Number of words at the maximum |
| --- | ---: | ---: |
| $0$ or $p\notin\{3,7,13,19,43,61\}$ | 15 | 18 |
| $7$ | 11 | 18 |
| $13,19,43,61$ | 15 | 9 |

There is no primitive cube root in characteristic 3. The table counts labeled words, with reversal not factored out. Scaling preserves admissibility because each order-$n$ determinant is multiplied by $a^n$.

**Exact search.** First work in the Eisenstein ring $R=\mathbb{Z}[X]/(X^2+X+1)$, encoding letter $j$ by $X^j$. Start with the empty word and extend every retained prefix by each letter. The only untested factors are the suffixes of odd length. For $E_n(t)$ the order-$n$ determinant of the factor ending at $t$, condensation gives
$$
E_n(t)E_{n-2}(t-2)=E_{n-1}(t-2)E_{n-1}(t)-E_{n-1}(t-1)^2 .
$$
Here $E_0=1$ and $E_1(t)=w_t$. The denominator is in the already admissible prefix (or is 1). The suffix checks proceed by increasing order, rejecting at the first zero. Induction on prefix length proves completeness. The certificate separately constructs the suffix matrices and tests them in decreasing order by row-pivoted fraction-free Bareiss elimination, agreeing on every level count and on the complete set of longest words. Arithmetic is exact: $(b,c)$ represents $b+cX$, its conjugate is $(b-c,-c)$, its norm is $b^2-bc+c^2$, and exact division multiplies by the denominator's conjugate and divides both integer coordinates by the norm.

Survivor counts at lengths 0 through 16 are **1, 3, 9, 18, 36, 54, 90, 90, 108, 126, 162, 126, 126, 90, 72, 18, 0**. At length 15 the two orbits under reversal and all six letter permutations have representatives **001101121101100** and **010110100110112**, with orbit sizes 6 and 12. Global multiplication by $X$ and conjugation generate all permutations; reversal conjugates the Hankel matrix by the reversing permutation matrix. These operations preserve zero versus nonzero in $R$.

**Specialization.** Any factor determinant vanishing in $R$ still vanishes after $X\mapsto\zeta$, so no field can gain additional admissible words. In characteristic zero this map is injective, since the minimal polynomial over $\mathbb Q$ is $X^2+X+1$. For a nonzero determinant $d\in R$, its reduction in positive characteristic is nonzero if the characteristic does not divide its norm $d\bar d$. The norm set of determinants occurring in retained words is exactly
$$
\{1,3,9,27,81,189,243,1701,5103,19683,41553,59049,133407,1222533\}.
$$
The prime support is $\{3,7,13,19,43,61\}$. At the remaining characteristics 7, 13, 19, 43, 61 the certificate recomputes the complete search over the prime fields, with $\zeta=2,3,7,6,13$, respectively, confirming by direct Gaussian elimination. The other root relabels 1 and 2 in the digit encoding; passing to a larger field does not change whether a determinant of letters from the prime field is zero. At the four exceptional characteristics with maximum 15, three of the original six words and six of the original twelve survive. For the selected roots the nine labeled survivors agree exactly, as checked by the certificate.

## 2. All three-letter alphabets over the two small prime fields

Any alphabet containing zero can use only its nonzero letters in an admissible word. An alphabet of at most two nonzero letters is contained in a nonzero three-letter alphabet in these fields. Classify the triples up to multiplication by a nonzero scalar. The following disjoint scaling orbit sizes cover all four triples in $\mathbb F_5^\times$ and all twenty in $\mathbb F_7^\times$.

| Field | Representative | Orbit size | Maximum length | Longest words |
| --- | --- | ---: | ---: | ---: |
| $\mathbb F_5$ | $\{1,2,3\}$ | 4 | 17 | 2 |
| $\mathbb F_7$ | $\{1,2,3\}$ | 6 | 27 | 2 |
| $\mathbb F_7$ | $\{1,2,4\}$ | 2 | 11 | 18 |
| $\mathbb F_7$ | $\{1,2,5\}$ | 6 | 26 | 10 |
| $\mathbb F_7$ | $\{1,2,6\}$ | 6 | 24 | 4 |

The two search methods agree again. Hence any integer word on at most three letters has a shifted Hankel determinant divisible by 5 by length 18, and one divisible by 7 by length 28 (not necessarily the same determinant). No single-prime proof that certifies *every* determinant is a unit can work at either prime. This leaves nonzero multiples of the prime, prime-power methods, and varying-prime methods entirely possible.

## Reproduction and context

Run the [standalone certificate](../Hankel-zero-avoiding/verify-hankel-cube-alphabet-778.cjs) with Node.js; see [the captured output](../Hankel-zero-avoiding/hankel-cube-alphabet-778.txt). The two algorithms are different and agree on counts and extremal sets; their correctness also uses the elementary exhaustive prefix argument above. This is not a proof-assistant formalization.

The binary bound comes from [Cora and Jeffrey Shallit, §1](https://arxiv.org/html/2612.10148v1#S1), with a sharp binary classification in [batch 771](https://github.com/blakestone-x/math/blob/4f60f713073fdae817baf9b48a781aed317cd79d/notes/Fathom-proof-batch-2026-12-09-771utc.md). Compare [Claudemir Cavalcante's Dakota lift](https://zenodo.org/records/21728308), which uses a different alphabet. No literature priority is claimed here.
