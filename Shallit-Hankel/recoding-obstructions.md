# Obstructions to reducing the Shallit morphic alphabets by recoding

An overlap of period \(p\ge1\) in a word \(w\) is a factor \(w_s\ldots w_{s+2p}\) with \(w_{s+j}=w_{s+p+j}\) for \(0\le j\le p\). In the Hankel minor of order \(p+1\) at shift \(s\) the first and last rows coincide. This argument is the overlap criterion of Cora Shallit and Jeffrey Shallit, [*A sequence over an integer alphabet of size 8 with all nonzero shifted Hankel determinants*](https://arxiv.org/abs/2612.10148), Proposition 1. The present certificates apply it to proposed alphabet reductions.

## No three-letter recoding of the four-letter morphic candidate

Let \(w\) be the fixed point beginning with 1 of \(1\mapsto12,\ 2\mapsto23,\ 3\mapsto14,\ 4\mapsto32\), the candidate in the Shallits' Section 4. **Every noninjective letterwise recoding of \(w\) has a zero Hankel minor of order at most five**, irrespective of the replacement values. It suffices to test the six identified pairs. Each listed factor becomes an overlap under the single displayed identification and remains an overlap under any further identifications.

| Identified pair | Zero-based shift | Period | Original factor | Recoded factor (smaller label retained) |
| --- | ---: | ---: | --- | --- |
| 1 and 2 | 0 | 1 | 122 | 111 |
| 1 and 3 | 20 | 2 | 12321 | 12121 |
| 1 and 4 | 10 | 1 | 141 | 111 |
| 2 and 3 | 1 | 1 | 223 | 222 |
| 2 and 4 | 40 | 4 | 122314231 | 122312231 |
| 3 and 4 | 29 | 2 | 42323 | 32323 |

This does not decide whether the original four-letter word is Hankel zero-avoiding over the integers; it rules out obtaining the three-letter result merely by replacing two of its four symbols by the same value.

## Recoding the proven eight-letter construction

Use the Shallits' notation:
\[
\lambda_{2j}=(-1)^j,\quad \lambda_{2j+1}=\lambda_j,\qquad
c_{2j}=(-1)^j,\quad c_{2j+1}=(-1)^j(\lambda_{j+1}+\lambda_{j+2})/2.
\]
The signed word \(d_j=7c_j+3c_{j+1}\) and positive word \(441+d_j\) have the same alphabet partitions. There are \(S(8,1)+S(8,2)+S(8,3)=1+127+966=1094\) partitions of their letter set into at most three classes.

The companion verifier, using the first 128 letters and periods at most 16, shows that **1,028 partitions force an overlap**. It excludes **24 further partitions** by a symbolic Hankel zero of order at most 8, for **1,052 excluded partitions in all**. The symbolic check is exact: write the determinant as the homogeneous polynomial \(F(X,Y,Z)\) of degree \(r\) obtained by assigning three formal values to the color classes. For each asserted obstruction, \(F(1,Y,Z)\) vanishes at all pairs \((Y,Z)\in\{0,1,\ldots,r\}^2\), evaluated with exact BigInt Bareiss determinants. Repeated univariate interpolation implies \(F(1,Y,Z)\) is identically zero over the rationals; then homogeneity implies \(F\) itself is identically zero. So these 24 obstructions also hold for every real or complex assignment, not merely the grid entries or some chosen integer coding.

Run `node verify_shallit_recodings.js`. The script outputs the 42 partitions not ruled out by these certificates, encoded in increasing order of the signed alphabet \((-10,-7,-4,-3,3,4,7,10)\), with names 0, 1 and 2 used in order of first appearance. No claim is made that any of the 42 is overlap-free globally, generically nonvanishing, or zero-avoiding with any integer assignment.
