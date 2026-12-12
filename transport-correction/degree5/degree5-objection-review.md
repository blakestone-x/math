# Independent objection review of the degree-five correction package

## Verdict

I found no defect in the construction or in the directed certificate. Conditional
on the companion existence and normalization argument, the package proves

$$
c_*<-2.445.
$$

The exact program reran byte for byte. Its outward-rounded endpoint is
\(-2.445492758\ldots\), leaving a margin of about \(4.9\cdot10^{-4}\) to the
stated decimal. A separate symbolic integration and high-precision quadrature
give \(-2.4457937219886\ldots\). The latter is a diagnostic and is not needed
for the certificate.

## Reconstruction before code comparison

For a clamped profile,

$$
E_k(w)=\int_0^1(k^{-2}w''^2+2w'^2+k^2w^2)
      =\int_0^1(w''/k-kw)^2.
$$

Thus the definition

$$
d_k=\frac18\int_0^1(w_k''/k-kw_k)^2
$$

charges \(8d_k\) for one profile. The construction uses a profile and its
reflection, so its contribution to \(E/16\) is \(d_k\). Direct symbolic
integration independently reproduces all fifteen nonexponential coefficients
and all fifteen exponential coefficients in the two checker dictionaries. All
exponential coefficients are strictly negative. The central profile
\(2\sqrt6\,z^2(1-z)^2\) at radius five contributes exactly
\(247/1500=6\cdot247/(250\cdot36)\) to \(E/16\).

Squaring the two wall profiles gives

$$
\frac qr=4r^3(1-r)^4\{P(r)^2S_5(r)+P(1-r)^2S_5(1-r)+6\}=V(r).
$$

This checks both the factor four and the central constant six. At
\(r=t/n\), \(P(r)\to1\), the finite omissions disappear and the same-wall
Riemann sum tends to \(1-G(t)\). With molecular floor
\(\lambda/n=9/(16n)\), \(T=\log(n/\lambda)\). Combining two walls gives

$$
\lim(P(T)-4T)
=2\{E_0+A_0+I_\lambda-\log2-2\log(16/9)\}.
$$

The conversion \(c_*=\lim(P-4T)/8-3\log2\) therefore yields exactly the
displayed endpoint formula. I found no missing wall, energy, or molecular
normalization factor.

## Directed arithmetic

I checked the certificate directions separately.

1. The table called \(L\) is a lower exponential table and \(U\) an upper
   table. Since each retained exponential coefficient is negative,
   multiplying it by \(Q^k/U_{2N}^k\le e^{-2k}\) gives an upper energy
   contribution. Dropping later negative exponential terms is also safe.
2. The harmonic term uses
   \(H_N-\log N>\gamma\). Hence
   \(-17\log2+\sum_{k=5}^N1/k\) is an upper bound for
   \(\gamma-H_4\). Every positive inverse-power tail is bounded by its
   decreasing integral. Negative inverse-power tails are discarded.
3. Exact Bernstein controls on each eighth of \([0,1]\) prove \(P'>0\).
   I independently rebuilt these controls. The factor

   $$
   4r^3S_5(r)=(r/\sinh r)^3e^{-7r}
   \{(5-4e^{-2r})^2+e^{-2r}\}/2
   $$

   is bounded below using the correct endpoint for every monotone factor.
   The bracket decreases as \(e^{-2r}\) increases. The reflected contribution
   also uses the correct reversed interval.
4. On the first cell,
   \(\log(1/V)\le4r/(1-r)+3r^2+7r<14r\) at this mesh size, so the special
   \(14/N\) allowance is safe. On later cells a lower bound for \(V\) gives
   an upper bound for \(V^{-1}-1\). Dividing by the left endpoint when that
   upper bound is nonnegative and by the right endpoint when it is negative
   preserves the upper direction.
5. The inner integrand is left-summed with an upper bound for \(G\). Above
   eight,
   \(-18/265+82e^{-16}\) is an upper bound for the remaining subtracted
   integral because \(18/265<\log(137/128)\). Lower logarithm bounds are
   required wherever the endpoint formula has a negative log coefficient,
   and those are the bounds used.

All final comparisons are between exact integers or rational numbers.

## Reproduction

The reruns match the supplied transcripts exactly.

| File | SHA-256 |
|---|---|
| certify_degree5.py | 006875d8d3fdb0c8ee10c4c947c48ddaf3f993ffadebc793c0933241ec378d4d |
| check_degree5.py | e303f525833c209a4e8a4d997df1582e7245f3883d963140c2dad5e421abbbb1 |

The exact output is in objection-certify-replay.txt. The symbolic and numerical
output is in objection-check-replay.txt.

## Remaining weak link

The arithmetic certificate proves the endpoint for the explicit trial. It
does not independently prove convergence of the correction constant. The
inner-outer passage still uses the companion limit argument, including uniform
control while the fixed cutoff \(M\) is sent to infinity after \(n\). For this
polynomial \(P\), boundedness and \(P(t/n)\to1\) supply the same domination as
the earlier trial, and I found no new obstruction. A formal proof assistant
has not checked either the asymptotic passage or the finite rational program.
