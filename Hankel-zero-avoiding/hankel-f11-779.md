# Sharp three-letter shifted-Hankel cutoff over the prime field of order 11

**Theorem.** Every length-45 word over at most three elements of $\mathbb F_{11}$ has a zero shifted Hankel determinant. The bound is sharp: length 44 is possible, and exactly two scaling classes of alphabets attain it. The theorem also applies to any three-element integer alphabet reduced modulo 11: within any 45 consecutive positions some determinant is divisible by 11, but that integer determinant need not be zero.

A finite word is called admissible if, for every odd-length factor $w_i,\ldots,w_{i+2n-2}$, the determinant $\det(w_{i+r+s})_{0\le r,s<n}$ is nonzero. A zero letter fails at order 1, and any word using fewer than three nonzero letters is included in a three-letter alphabet. Multiplying the alphabet by a nonzero scalar multiplies each order-$n$ determinant by the $n$-th power of that scalar, so preserves admissibility and counts. The 120 nonzero triples partition into the following twelve scaling classes of size ten. A nontrivial scalar stabilizing a triple would have order dividing both 3 and 10, which is impossible; the verifier also checks the orbits explicitly.

| Alphabet representative | Maximum length | Longest words | Admissible prefix visits |
|---|---:|---:|---:|
| 1, 2, 3 | 41 | 4 | 2,666,040 |
| 1, 2, 4 | 40 | 2 | 645,065 |
| 1, 2, 5 | 42 | 1 | 2,032,010 |
| 1, 2, 7 | 44 | 1 | 3,325,676 |
| 1, 2, 8 | 43 | 2 | 3,753,207 |
| 1, 2, 9 | 38 | 12 | 499,218 |
| 1, 2, 10 | 37 | 2 | 301,207 |
| 1, 3, 4 | 42 | 1 | 230,251 |
| 1, 3, 5 | 42 | 1 | 371,221 |
| 1, 3, 8 | 44 | 5 | 972,726 |
| 1, 3, 10 | 37 | 4 | 297,387 |
| 1, 5, 7 | 38 | 4 | 201,290 |

The final column counts all admissible prefixes in that search, including the empty word. For $\{1,2,7\}$, one longest word encoded by digits $0,1,2$ in the displayed alphabet order is **02010221100101221020011002012210100112201020**.

## Exhaustion and verification

If $E_n(t)$ denotes the determinant of order $n$ ending at $t$, the new constraints on appending a letter are exactly
$$
E_1(t)=w_t,\quad E_0(t)=1,\quad
E_n(t)=\frac{E_{n-1}(t-2)E_{n-1}(t)-E_{n-1}(t-1)^2}{E_{n-2}(t-2)}.
$$
The denominator belongs to the admissible prefix or has order zero. Testing all odd suffixes and retaining precisely the surviving extensions enumerates the entire language by induction. The certificate halts with an error if either search reaches its resource guard; it does not interpret a cutoff as exhaustion.

A second implementation traverses by forbidden letters rather than trial extensions. Write the new suffix determinant of order $n$ as $A_n(x-r_n)$ in the new letter $x$, with $A_1=1,r_1=0$. For $L=E_{n-1}(t-2)$, $M=E_{n-1}(t-1)$, $D=E_{n-2}(t-2)$, substitution gives
$$
A_n=L A_{n-1}/D,\qquad r_n=r_{n-1}+M^2/(L A_{n-1}).
$$
All $A_n$ are nonzero. Remove $r_n$ from the alphabet if it is present; a letter survives exactly if it has not been removed by the last feasible order. The implementations agree on all length profiles, maximum counts and first longest words, after 15,295,298 visits each. As a separate determinant implementation, direct Gaussian elimination verifies the first longest word in each class, over 5,225 shifted matrices in total.

Run the [Node.js verifier](verify-hankel-f11-779.cjs); the [replay](hankel-f11-779.txt) includes all twelve sample longest words. This extends the single-prime unit-certificate obstruction in [batch 778](https://github.com/blakestone-x/math/blob/e66b343c8d6ae6e7584e9976971555e112823fbe/notes/Fathom-proof-batch-2026-12-10-778utc.md) from primes 5 and 7 to prime 11. It says nothing about switching primes by order, about prime-power tests, or about integer nonvanishing. See [Cora and Jeffrey Shallit](https://arxiv.org/html/2612.10148v1) for the broader zero-avoiding problem.
