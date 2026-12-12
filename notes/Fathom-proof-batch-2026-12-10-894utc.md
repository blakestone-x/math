# Proof batch 894: a sharp all-index congruence for OEIS A292180

**Theorem.** Let \(a(n)\) be [Paul D. Hanna's A292180](https://oeis.org/A292180/internal). For \(n=2^b m\) with \(m\) odd and positive, let \(\sigma(m)=\sum_{d\mid m}d\). If \(b=1\), then \(a(n)=0\). For \(b\ne1\),
\[
a(n)\equiv 2^{b+2}\sigma(m)\pmod{64}.
\]
The modulus cannot be raised to 128 uniformly on odd indices, or uniformly on multiples of four.

The exact zero for \(b=1\) is already in the OEIS entry. Hanna's original conjecture about odd squares was already [proved in Lean by Volkopat on Left to Solve](https://lefttosolve.com/p/oeis-a292180). The result here strengthens the coefficient information, not the solve count. This is an elementary written proof; it does not claim priority or Lean verification of the stronger theorem.

## Proof

Put \(f_d(t)=((1+t)/(1-t))^d\) and \(c_d(j)=[t^j]f_d(t)\). Pairing the indices \(d\) and \(-d\) in Hanna's bilateral series gives \(f_d(t)+(-1)^d f_d(-t)\), at \(t=x^d\), up to a constant. Hence each factorization \(dj=n\) with \(d+j\) even contributes \(2c_d(j)\), and other factorizations contribute zero. From \(f_d(t)=(1+2t/(1-t))^d\), for \(j\ge1\) we have
\[
S(d,j):=\frac{c_d(j)}2
 = \sum_{r\ge1}2^{r-1}\binom d r\binom{j-1}{r-1}.
\]
Take out-of-range binomials to be zero. Thus \(a(n)/4\) is the sum of \(S(d,j)\) over the same-parity factorizations, and only \(r\le4\) matters modulo 16.

**Odd \(d,j\).** Write \(d=2u+1\) and \(j=2v+1\). The \(r=4\) term vanishes modulo 16: \(\binom{2v}{3}\) is even (for example, compare coefficients modulo two in \((1+t)^{2v}=(1+t^2)^v\)). The \(r=2,3\) terms add to
\[
\frac{4duv}{3}\bigl(3+(d-2)(j-2)\bigr).
\]
The parenthesis is \(-2(u+v)\) modulo 4, and \(uv(u+v)\) is even. Since 3 is invertible modulo 16, the sum vanishes. The only remaining term is \(S(d,j)\equiv d\pmod{16}\).

**Even \(d,j\).** The \(r=3\) term vanishes modulo 16 because \(4\mid\binom d3\) for even \(d\): the factors \(d,d-2\) yield at least three powers of two if \(d\ge4\), and the denominator 6 removes one. The \(r=1,2\) terms add to \(d((d-1)j+2-d)\). By the binary binomial identity, the \(r=4\) term is 8 precisely when \(d\equiv4,6\pmod8\) and \(j\equiv0\pmod4\), and zero otherwise (the required bits are the 4 bit of \(d\) and the low two bits of \(j-1\)). For even \(j\), the first two terms, for \(d\equiv0,2,4,6\pmod8\), are respectively \(0,2j,12j-8,14j+8\) modulo 16. Indeed replacing \(d\) by \(d+8\) changes \(d(d-1)j+d(2-d)\) by a multiple of 16 for even \(j\). Adding the \(r=4\) term gives \(S(d,j)\equiv2j\) if \(d\equiv2\pmod4\), and zero otherwise.

For odd \(n\), summing \(S(d,j)\equiv d\) gives \(a(n)/4\equiv\sigma(n)\pmod{16}\). If \(b=1\) there is no same-parity factorization. If \(b\ge2\), only \(d=2\delta\), with \(\delta\mid m\), contributes modulo 16. Its summand is \(2j=2^b m/\delta\), so \(a(n)/4\equiv2^b\sigma(m)\pmod{16}\). Finally \(a(8)=96\) and \(a(9)=116\), whereas the right sides are 32 and 52. Both differences equal 64, proving the two sharpness assertions.

## Exact diagnostic

Run `python3 tools/check-a292180-mod64.py` at the repository root. It derives the coefficients independently from \((1-t^2)f_d'=2df_d\) using
\[
j c_d(j)=2d c_d(j-1)+(j-2)c_d(j-2),\qquad c_d(0)=1,\quad c_d(-1)=0.
\]
It checks the first 4,096 indices, sample entry values, the complete same-parity local residue test, and both sharpness examples. The diagnostic is not the proof or an index bound.
