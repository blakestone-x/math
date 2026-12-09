# The sharp modulus at the prime three

For every \(q\ge1,\ a\ge1\), the odd-character block transfer at \(p=3\)
holds coefficientwise modulo \(3^{3q-1}\) after dividing the entries of each
aligned top block by their common top binomial \(\binom{a-1}b\).
For literal positive odd powers the same congruence holds without dividing.
The exponent \(3q-1\) is optimal at every depth: for \(a=1\) and every
positive odd \(r\equiv2\bmod3\), the leading digit of the residual at
\(3^{3q-1}\) is one.

## Harmonic estimates at \(p=3\)

Use the notation and scale induction of the [cubic transfer proof](full-cubic-precision.md).
For \(T=3^s\), the unit inverse-square sum is divisible by \(3^{s-1}\)
rather than \(3^s\). In fact \(F_2(T)\equiv2\cdot3^{s-1}\bmod T\):
the value mod \(3\) is 2, and for \(T=3U,\ U\ge3\), lifting residues \(u+jU\)
with \(j=0,1,2\) gives \(F_2(3U)\equiv3F_2(U)\bmod3U\). The linear term
contains \(6U\), and higher terms are divisible by \(U^2\).
The even half also vanishes mod \(3^{s-1}\), by pairing with the odd
half under negation. Pairing reciprocals in a full aligned interval and
expanding the shift gives zero mod \(3^{2s-1}\); likewise the even-half
reciprocal sum is independent of the aligned shift at that precision.

Cai's [Theorem 2](https://www.impan.pl/shop/en/publication/transaction/download/product/83800)
at \(T=3^s\) has modulus \(T^3/3\). The signed product argument equating the
first moment to the principal logarithm of \(2^{T-T/3}\) still works at
that modulus: quadratic terms use the just-proved inverse-square
divisibility, and degree at least three has valuation at least \(3s-1\)
even with the logarithm denominator. Consequently on an aligned block
\(I\) of width \(3^s\),
\[
 \mathcal S_I u\in3^{2s-1}\mathbb Z_3,\qquad
 \mathcal S_I B_2\in3^{s-1}\mathbb Z_3.
\]
For the quadratic harmonic invariant \(K_s(i)\), we obtain
\(K_s(i)\equiv K_s(0)\bmod3^{s-1}\). Indeed the square term of the
translation still changes by a multiple of \(3^s\), since
\(2s-1\ge s\). The constant part of \(h_s\) contributes valuation
at least \(2s-1-(s-1)=s\). For a suffix starting at \(t\) with
\(l=v_3(t)\), the signed \(u\)-sum has valuation at least \(2l-1\);
its change after translation by \(iT\) has valuation at least
\(s+l-1\) by the signed \(B_2\) estimate. Dividing by the shifted
denominator loses \(l\); changing the reciprocal loses at most
\(2l-s\). Thus each mixed difference has valuation at least \(s-1\).
All terms are integral (a suffix of valuation \(2l-1\) is divided
by a number of valuation \(l\ge1\)).

## One-digit-loss scale induction

Let \(Q=v_3(a3^q)\ge q\). For every \(s\le q\) the aligned first moment
satisfies
\[
 M_s\equiv (a3^q)\mathcal S_I u\bmod3^{2Q+s-1},\qquad
 M_s\in3^{Q+2s-1}\mathbb Z_3 .
\]
The quadratic log term uses \(\mathcal S_I B_2\); higher log terms are
multiples of \(3^{3Q-1}\). Induct simultaneously that
\(K_s\in3^{s-1}\mathbb Z_3\) and
\(D_s\equiv zM_s+z^2(a3^q)^2K_s\bmod3^{3Q-1}\).
For \(s=1\), exponential degrees \(j\ge3\) have
\(jQ-v_3(j!)\ge3Q-1\). In the induction step the newly added parent
log \(W\) has valuation at least \(d_0=Q-s+1\), and its difference
from the linearized log has valuation at least \(2d_0\).
All terms of degree two or higher in its exponential also have
valuation at least \(2d_0\) since \(d_0\ge1\).
Multiplying the subblock first and second moments therefore kills
the same cubic errors as before, now at
\((Q+2(s-1)-1)+2d_0=3Q-1\) and
\((2Q+s-2)+d_0=3Q-1\). Replacing the two factors in the quadratic
cross term incurs the same error, by the first-moment congruence.
This proves the stated expansion. Evaluating at the whole row
\(q=s,a=1,z=1\) yields zero identically by the binomial theorem and
forces \(K_s(0)\in3^{s-1}\mathbb Z_3\), since the first moment at
that amplitude is divisible by \(3^{3s-1}\). Translation propagates
the assertion, closing the simultaneous induction. At scale \(s=q\)
all terms have valuation at least \(3q-1\), and the same protected
common-top-factor argument as in the [arbitrary multiplier proof](arbitrary-multiplier.md)
returns the desired normalized interpolation. The argument in fact gives
\(3q-1+v_3(a)\) on each normalized block. As at the other odd primes, absorbing
\(v_3(a)\) into the depth also yields full-row precision \(3(q+v_3(a))-1\).

## Sharpness for literal odd exponents

For \(a=1\), use the [exact signed central quotient](sharpness-all-depths.md)
\(M(P)=\prod_{v\ {\rm even},\,3\nmid v}(1-P/v)^2/(1-2P/v)\), \(P=3^q\).
The logarithm of each factor has leading term \(x^2\) for \(x=P/v\),
the cubic term is \(2x^3\), and all terms of degree at least four
are divisible by \(P^3\), since \(nq-v_3(n)\ge3q\) for \(n\ge4\).
Thus
\[
 \log M(P)\equiv P^2 E_2(P)\equiv 3^{3q-1}\pmod{3^{3q}}.
\]
Here \(E_2(P)\equiv F_2(P)/2\equiv3^{q-1}\bmod P\), again by negation
and the unit sum above. Exponentiating preserves the leading digit.
The signed central value and the normalizing power of two are both
one mod \(3\). So the normalized transfer residual divided by
\(3^{3q-1}\) equals one mod \(3\) at \(z=2\), and therefore at
every \(z\equiv2\bmod3\) by the coefficientwise divisibility.
At positive odd \(z=r\) this is precisely the ordinary literal
odd-power sum. ∎
