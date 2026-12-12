# The first omitted Franel digit at three

Let \(a=1,\ p=3\), and \(D_q(z)=H_q(z)-R_q^zH_{q-1}(z)\) on the odd
branch. The [sharp base transfer](prime-three.md) gives
\(D_q\in3^{3q-1}\mathbb Z_3\langle z\rangle\). Its first omitted
digit is the following polynomial in \(\mathbb F_3[z]\):
\[
 3^{-(3q-1)}D_q(z)\equiv
 \begin{cases}
 z-z^2,&q=1,\\
 z-z^4,&q\ge2.
 \end{cases}
\]
The two polynomials have the same values on \(\mathbb F_3\), but are
different as coefficientwise congruences. For any positive odd literal
exponent the first residual digit is one in the class \(2\bmod3\) and
zero in the other two classes.

## High-degree cutoff at each scale

Use the scale induction from the [prime-three proof](prime-three.md), at
fixed amplitude \(3^q\) and width \(3^s\). Its linear, quadratic and
cubic coefficient valuations are at least \(q+2s-1,\ 2q+s-1,\ 3q-1\),
respectively. In the base scale \(s=1\), degrees \(\ge4\)
already vanish modulo \(3^{3q}\), because the exponential argument
has valuation at least \(q\) and \(jq-v_3(j!)\ge3q\) for \(j\ge4\).

On passing from scale \(s-1\) to \(s\), let \(d=q-s+1\ge1\).
The newly included parent log \(W\) has valuation at least \(d\).
The coefficients in \(\exp(zW)\) of degrees \(\ge4,\ge3,\ge2,\ge1\)
have valuation at least \(3d,3d-1,2d,d\), respectively, by the
factorial valuation bound at three. Therefore coefficients of degree
at least five in the product are divisible by \(3^{3q}\): the linear
coefficient has bound \(q+2(s-1)-1\) before multiplication, the
quadratic coefficient has bound \(2q+s-2\), and the cubic and
any quartic coefficient have bound \(3q-1\). In these four cases
the claimed lower bound follows by adding the respective exponential
bound. For degree four itself, the only possible new term below
\(3^{3q}\) is linear times cubic when \(d=1\), i.e. at the top
scale \(s=q\). In fact for \(d\ge2\) this term has valuation at
least \(3q+d-2\), and the quadratic times degree two and cubic
times degree one always have valuation at least \(3q\).
This proves the degree assertion and isolates the sole quartic term.
Multiplication by \(R_q^z\) does not affect the digit at top scale:
the whole top residual is divisible by \(3^{3q-1}\).

## Computing the quartic

Take \(q\ge2\), \(U=3^{q-1}\), and let \(S_j\) be the signed
harmonic \(u(k)\)-sum of the prime-three proof on the \(j\)-th
aligned interval of length \(U\) for \(j=0,1,2\), starting its sign
with plus. Write \(E_m\) for the inverse-\(m\)th-power sum of the
even units in \([1,U-1]\) and \(F_m\) for the full unit sum.
Expanding aligned shifts of reciprocal denominators gives
\[
 F_1\equiv-UE_2\bmod U^2,\quad F_2\equiv2E_2\bmod U,\quad
 S_j-S_0\equiv UE_2(j^2+j)\bmod U^2 .
\]
For the third formula, the preceding \(j\) complete blocks
sum to \(jF_1-U F_2\sum_{h=0}^{j-1}h\) modulo \(U^2\); the
even terminal part differs from \(E_1\) by \(-jUE_2\).
Both enter the signed \(u\)-sum with a minus sign. The prime-three
harmonic calculation gives \(E_2\equiv U/3\bmod U\).

At base amplitude \(U\), the exact derivative at zero is \(\log M(U)\)
from the normalized signed central quotient. Expanding its alternating
log product in the first block gives
\[
 \log M(U)\equiv U S_0-\tfrac12 U^2E_2-\tfrac13 U^3E_3\bmod U^3.
\]
The omitted log terms have valuation at least \(3v_3(U)\) for
degrees at least four. Also \(E_3\equiv2\bmod3\), by writing even
units as \(2h\), discarding whole blocks of length three, and
using the final single \(h\equiv1\bmod3\).
The log on the left divided by \(U^3/3\) equals one modulo three.
The quadratic and cubic contributions on the right each equal one
on that scale, so \(S_0/(U^2/3)\equiv2\), and by the shift relation
\(S_1/(U^2/3)\equiv1\).

At top scale with amplitude \(3U\), the \(j\)-th subblock first
moment is \(3U S_j\bmod3^{3q-2}\) by the aligned log estimate.
Its leading residue at \(3^{3q-3}\) is therefore \(S_j/(U^2/3)\).
The newly included parent log has
\(W_j/3\equiv-\sum_{h=1}^j h^{-1}\bmod3\), which vanishes at
\(j=0,2\) and equals \(-1\) at \(j=1\). Thus only \(j=1\)
contributes a quartic term. Its external sign is minus, and
\((W_1^3/6)/3^2\equiv(-1)^3/2\equiv1\bmod3\).
The resulting normalized quartic coefficient is \(-1\).

Finally both the exact normalized central quotient and its exact
log derivative give leading digit one, so the answer polynomial
has value one at \(2\) and derivative one at zero. Its values at
zero and one are zero by the sign sum and the ordinary binomial
theorem. The coefficient of \(z^4\) is zero at \(q=1\) and \(-1\)
thereafter. These data determine the polynomial: the difference
after fixing the quartic term would be a cubic with a double root
at zero and roots at one and two. This gives the two formulas above. ∎
