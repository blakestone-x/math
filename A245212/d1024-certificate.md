# Complete certificate through 1,024 odd divisors

This continuation builds on the [complete \(D\le512\) certificate](d512-certificate.md) for \(D=(b+1)(c+1)\), and on the complete [low-exponent exclusion](low-exponents-10.md) for \(b\le9\) or \(c\le10\). The new replay treats \(513\le D\le1024,\ b\ge10,\ c\ge11\). The new range has no solutions and together with the earlier certificates gives a complete proof for \(D\le1024\), with both prime bases and the dyadic exponent arbitrary. Its extra pruning uses rigorous rounding of a frozen rational candidate, not floating-point tests of the divisor identity.

Use \(A=a+1,\ B=b+1,\ C=c+1,\ t=2^A,\ r=p-1,\ X=p^b\), and \(F_0=p(rB-1),\ S_0=pr\) as in the earlier notes. The exact gap normalized after division by \(tX/r^2\) is
\[
 g=ABC r^2-C(a+1/t)(F_0+1/X)-(1-1/t)(S_0-r/X),
\]
and its first \(q\)-tail coefficient in the same normalization is
\[
 N=c(a+1/t)(F_0+1/X)+(1-1/t)(S_0-r/X).
\]
A solution has \(g>0\) and the sole possible larger prime is \(q=\lceil N/g\rceil\). The frozen gap \(g_0=ABC r^2-CaF_0-S_0\) is strictly greater than \(g\), because \(CF_0>S_0\) and \(Ca>r\). In particular \(g_0>0\) is necessary. Expanding
\[
 g_0=C\{p r B+A(p-rB)-p\}-pr
\]
implies \(A<prB/(rB-p)\le7p/6\): use \(rB-p\ge10p-11\) and \(p\ge3\). This is an extra rigorous loop cutoff beyond the general \(A\le2799\).

## Candidate rounding lemma

If \(n_0,d_0\) are integers with \(d_0\ge1\), and
\[
 |n-n_0|,\ |d-d_0|\le\epsilon<1/2,\qquad
 2\epsilon(1+|n_0|)<1,
\]
then \(|n/d-n_0/d_0|<1/d_0\), by cross-multiplication. Thus if \(n_0/d_0\) is not integral its ceiling is unchanged; if it is integral at \(k\), the only available ceilings are \(k,k+1\). Every possible ceiling is explicitly screened.

* **Freeze both corrections.** For \(A\ge128\) and \(X\ge2^{128}\), use \(d_0=g_0,\ n_0=caF_0+S_0\). The two errors \(|g-d_0|,\ |N-n_0|\) are at most \(2^{36-128}\), since \(BC\le1024,\ p\le5599,\ a\le2798\). Also \(n_0<2^{47}\). All principal numerator and denominator computations are exact machine-size integers. The used division is adjusted by integer product comparisons; these products are below \(2^{53}\).
* **Freeze only the dyadic correction.** For \(A\ge512\) and \(X<2^{128}\), work in the normalization obtained by dividing the exact integer gap and numerator by \(t\); use \(d_0=ABCX-CaH(p^b)-\sigma(p^b)\) and \(n_0=caH(p^b)+\sigma(p^b)\). The actual normalized gap is strictly below \(d_0\), so \(d_0>0\) is necessary. Here \(n_0<2^{151}\) and each perturbation is at most \(2^{139-512}\), by \(C H(p^b)\le(3/2)BC X\) and the analogous sigma bound. These smaller BigInt quotients again satisfy the lemma.
* In the remaining cases compute the exact candidate directly.

After either frozen recovery, test each possible odd integer \(q>p\) for the necessary residue equation
\[
 (at+1)H(q^c)+(t-1)\sigma(q^c)\equiv0\bmod p.
\]
For \(z=q\bmod p\ne0,1\), this is evaluated after multiplying by \((z-1)^2\): the two required numerators are \((C(z-1)-1)z^{c+1}+1\) and \((z^{c+1}-1)(z-1)\). At \(z=1\), use the integer triangular sum and \(C\); at \(z=0\), reject a candidate prime strictly larger than \(p\). These are exact small modular powers. If one of the frozen candidates passes, the verifier recovers the true candidate by exact BigInt arithmetic and asserts agreement with the candidate set. It then checks both prime-modulus conditions and the original equality as in the earlier replays.

The prior parity and small-unit filters are unchanged; this run uses \(3,5,7,11,13\) before candidate recovery. Since only prime-compatible filters are used, the final integer equality tests need no last-base primality tests if no equality survives.


## Replay

The [executable replay](verify_d1024.js) obtained the following result on Node.js:

| Stage | Exact count |
|---|---:|
| Additional ordered patterns before parity |937|
| After parity |592|
| \((a,p)\)-tuples in the resulting loop |339015312|
| After frozen gap and unit filters |54529187|
| Both tails frozen for candidate recovery |48892440|
| Only dyadic tail frozen for candidate recovery |5013216|
| Exact larger-base recoveries (all regimes) |636005|
| Actual odd \(q>p\) surviving modulo \(p\) |14300|
| After modulo \(q\), tested for exact equality |38|
| Equalities |0|

The exact search took 56.287 seconds. The verifier asserts the coverage counters and includes positive controls for the dyadic equality, last-base recovery with an odd test prime larger than the smaller base, and the modular expression against direct sums. These controls are arithmetic tests, not extra solutions in the two-odd-prime family. No classification for all \(D>1024\) is claimed.
