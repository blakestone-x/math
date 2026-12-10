# A108625: direct all-index proof of Peter Bala's unweighted inversion

[OEIS A108625](https://oeis.org/A108625) credits Peter Bala (October 12,
2024) with the conjecture
```
sum[k=0..n] (-1)^(n+k) binom(n,k) T(mn,k)
    = ((m+1)n)! / (((m-1)n)! (n!)²),       m ≥ 1, n ≥ 0.
```
The entry records a MultiZeilberger check for m through 10.
The formula is a direct deduction from Bala's February 26, 2024
Newton-basis expansion in the same entry. In fact, for all r,n ≥ 0,
```
sum[k=0..n] (-1)^(n+k) binom(n,k) T(r,k)
    = binom(r,n) binom(r+n,n),
```
with the usual zero convention when n > r.

**Proof.** Bala's expansion is
```
T(r,k) = sum[j=0..r] binom(r,j) binom(r+j,j) binom(k,j).
```
On substituting and interchanging the two finite sums, the coefficient
multiplying `binom(r,j) binom(r+j,j)`, for j ≤ n, is
```
sum[k=j..n] (-1)^(n+k) binom(n,k) binom(k,j)
  = binom(n,j) sum[t=0..n-j] (-1)^(n-j+t) binom(n-j,t).
```
By the binomial theorem this is 0 for j < n and 1 when j = n. For
j > n there are no summands. This proves the identity, including n = 0
and n > r. Put r = mn and expand the two binomial coefficients; the
intermediate factorial (mn)! cancels and gives Bala's stated formula.

## Attribution and scope

This is ordinary binomial inversion and is already implicit in Bala's
matrix identity A108625 = A063007 times transpose(A007318), printed
immediately before the conjecture. The proof makes the deduction
explicit; it is not a new general binomial-inversion theorem or a
claimed difficult independent discovery. It is also not the separate
Apéry-number formula in [A005259](https://oeis.org/A005259), which
includes the extra weight `binom(n+k,k)`; that formula already has a
published MultiZeilberger verification referenced by
[A376459](https://oeis.org/A376459).

Source: A108625 revision 98, oeisdata Git blob
`b95ca545f07bf086fad5929822f78e80d9beb049`,
[`seq/A108/A108625.seq`](https://github.com/oeis/oeisdata/blob/main/seq/A108/A108625.seq).
The optional Python checker computes T by the entry's alternate PARI
formula, not by the Newton expansion used in the proof:
```sh
python3 check.py | diff -u replay.txt -
```
