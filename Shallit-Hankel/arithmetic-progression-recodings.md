# Arithmetic-progression obstructions among the residual ternary recodings

For the signed eight-letter word \(d=7c+3Tc\) in Cora Shallit and Jeffrey Shallit's [construction](https://arxiv.org/abs/2612.10148), encode recodings as color digits at the sorted alphabet \((-10,-7,-4,-3,3,4,7,10)\). Consider the 40 residual codes from the previous arbitrary-value obstructions.

**Proposition (exact finite certificates for a whole numeric family).** Each color code has three possible choices for the middle color of a three-term arithmetic-progression alphabet. Of these 120 pairs of code and middle color, the certificate supplies 52 that force a zero Hankel determinant for every arithmetic progression with that middle color, irrespective of the offset or nonzero step. The 52 cases meet 36 distinct codes. The five codes
```text
00122201 01100212 01120210 01122200 01210202
```
are excluded on every three-term arithmetic-progression alphabet, because all three choices of middle color are covered. These codes are not excluded on arbitrary three distinct numbers.

**Exact verification.** For a code and a fixed middle color \(m\), let \(z_n\) assign 0 to \(m\), \(-1\) to \((m+1)\bmod3\), and 1 to \((m+2)\bmod3\). Every progression with this middle color is \(w_n=A+Bz_n\), with \(B\ne0\) allowed to have either sign. Subtract preceding rows and columns, in descending order, in the Hankel matrix of \(w\). Its only surviving constant contribution from \(A\) is the top-left entry. Expanding in this entry yields
\[
 H_r(w;s)=B^r H_r(z;s)+A B^{r-1}H_{r-1}(\Delta^2 z;s),
\]
where \(\Delta^2 z_j=z_{j+2}-2z_{j+1}+z_j\). The companion script \(\texttt{verify_shallit_recode_extensions.js}\) explicitly encodes all 52 pairs and their witness coordinates; each has order at most 15 and shift at most 92 (zero-based). It evaluates both coefficients by exact BigInt Bareiss elimination, also checking \(H_r(1+z;s)=0\) to replay one independent translate directly. Since both coefficients are zero, the result holds for the whole continuous affine family of values, not only three equally spaced integers or a finite search over offsets. No claim is made that the 68 remaining code/middle-color pairs work indefinitely.
