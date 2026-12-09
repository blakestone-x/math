# The complete first omitted digit in the multiplier-one Franel tower

Let \(p\ge5\), \(q\ge1\), and \(a=1\), and let \(D_q(z)=H_q(z)-R_q^zH_{q-1}(z)\)
on an odd-character branch. With \(B_j\) the Bernoulli numbers, the full
coefficientwise congruence is
\[
 \frac{D_q(z)}{p^{3q}}
 \equiv \frac{B_{p-3}}{48}\,z(z-1)(3z-4)
 \pmod{p\mathbb Z_p\langle z\rangle}.
\]
This is valid for every odd character; at multiplier one all the odd
interpolants coincide because the Teichmüller factors are \(\pm1\).

For a non-Wolstenholme prime, the literal odd-power discrepancy has exact
valuation \(3q\) except when the exponent is \(0,1,\) or \(4/3\bmod p\),
when at least one additional digit is gained. For a Wolstenholme prime
the entire multiplier-one series, not just a selected exponent class,
has at least one extra digit at every depth. No assertion about the
first subsequent nonzero digit is made.

## A cubic degree bound

We refine the degree bookkeeping of the [full cubic transfer proof](full-cubic-precision.md)
without recomputing its harmonic invariant. Use its scale width \(p^s\)
and residual \(D_s(i)\), at fixed amplitude \(p^q\), \(s\le q\).
At \(s=1\) the parent log \(w_1\) vanishes and the child logarithm has
valuation at least \(q\). Hence the coefficients of degree \(j\ge4\)
vanish modulo \(p^{3q+1}\): \(jq-v_p(j!)\ge3q+1\) for \(p\ge5\).
Assume the same degree bound at the previous scale. From the already
proved scale theorem, the valuations of the linear, quadratic, and
cubic coefficients are respectively at least
\[
 q+2(s-1),\qquad 2q+s-1,\qquad 3q .
\]
The cubic bound follows from the degree-two expression modulo \(p^{3q}\).
The increment of parent log \(W_J\) on each subblock has valuation at least
\(d=q-s+1\). The coefficients in its exponential of degrees at least
three, two, or one have valuations at least \(3d,2d,d\), respectively.
Thus each contribution of degree at least four from multiplying the
first three coefficients by the exponential has valuation at least
\(3q+d\ge3q+1\); the previous higher coefficients already vanish.
This proves the degree bound on the next scale. At the top scale and
at \(a=1\), \(D_q(z)\) is the residual just studied multiplied by
\(R_q^z\equiv1\bmod p\), which does not change the first omitted digit,
since the top residual is divisible by \(p^{3q}\).

## Four data determining the cubic

Let \(C=B_{p-3}/12\) in \(\mathbb F_p\), and call the unknown digit
polynomial \(P(z)=p^{-3q}D_q(z)\bmod p\).
The alternating digit sum gives \(P(0)=0\); the ordinary binomial
theorem gives \(P(1)=0\). By the [all-depth central quotient calculation](sharpness-all-depths.md),
\(P(2)=C\). It also evaluates the linear coefficient: the
[first-jet proof](first-jet-depth-two.md) gives the exact alternating
binomial product \(\binom{p^q-1}{(p^q-1)/2}/4^{(p^q-1)/2}\).
Taking principal logs, subtracting the parent level, and subtracting
\(\log R_q\) yields precisely \(\log M(p^q)\), where \(M\) is the signed
normalized central quotient. Thus \(P'(0)=C\) as well. In this
step \(H_{q-1}(0)=1\), so there is no additional multiplier in
the derivative of \(R_q^zH_{q-1}(z)\).

The unique cubic with those four data is \(Cz(z-1)(3z-4)/4\).
Uniqueness holds because the difference has a double zero at zero
and zeros at one and two, all distinct in \(\mathbb F_p\).
The three residues listed above are also distinct for every \(p\ge5\).
For a positive odd \(r\), specialize the branch \(e\equiv r\bmod(p-1)\)
and evaluate at \(z=r\) to obtain the literal conclusion. ∎
