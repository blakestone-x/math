# Alternating central sign flip: small and large exponents at multiplier three

Consider the remaining \(s=1,\eta=+1\) multiplier-three phase of the [integer-root note](three-integer-roots-783.md). Let \(p\ge5\) be prime, \(P=p^q,\ U=P/p\), \(q\ge1\). For \(m\ge2\) put \(n_T=3T-1\), \(b_T(k)=2^{-n_T}\binom{n_T}{k}\), and define
\[
 O_T=\sum_{k=0}^{T-1}(-1)^k b_T(k)^m,\quad
 L_T=\sum_{k=0}^{n_T}(-1)^k b_T(k)^m,\quad
 W_T=4O_T-L_T
\]
for \(T=P,U\). Then \(W_P\ne W_U\) whenever \(U=1\), \(2\le m\le4\), or \(m\ge(3U+1)\lceil\log_2(6U)\rceil\). The remaining intermediate exponents at positive parent width \(U>1\) are not classified here.

## Exponents 2 through 4

Let \(c_T=b_T(T-1)\). For odd \(T\ge5\), the alternating outer sum ends at a positive term, and from right to left the terms are decreasing. Pairing gives \((1-2^{-m})c_T^m\le O_T\le c_T^m\), since \(b_T(T-2)/c_T=(T-1)/(2T+1)<1/2\). For any positive integer \(T\), the last outer probability ratio at consecutive widths satisfies
\[
 c_{T+1}/c_T=\frac{(3T)(3T+1)(3T+2)}{8T(2T+1)(2T+2)}<27/32.
\]
The absolute full alternating sum \(|L_T|\) equals the centered kernel convolution \(F_{n_T}^{*m}(\pi)\) on the circle, where \(F_n(t)=\cos(t/2)^n\) and \(n=n_T\) is even. To bound the integral, choose the participating arguments in \([-\pi,\pi]\); their sum is congruent to \(\pi\) modulo \(2\pi\), so the sum of their absolute values is at least \(\pi\). Concavity and monotonic decrease of \(\log\cos(t/2)\) on \([0,\pi)\) bound the product by \(\cos(\pi/(2m))^{m n_T}\). For \(m=2,3,4\), this is less than \((37/40)^{m n_T}\), since \(\cos(\pi/8)=\sqrt{(2+\sqrt 2)/4}<37/40\).

For \(T\ge200\), the index \(T-1\) is a mode of the row-\(n_T\) binomial distribution at bias \(1/3\); its mass is at least \(1/(3T)\). Therefore
\[
 c_T\ge (3T)^{-1}2^{-2/3}(3/2^{5/3})^{n_T},\qquad
 |L_T|/c_T^m < [6T(185/188)^{3T-1}]^m<1.
\]
Here \(3/2^{5/3}>47/50\) follows by cubing, and \(6T(185/188)^{3T-1}<1\) is checked at \(T=200\) by integer powers and then decreases (consecutive-factor ratio \((1+1/T)(185/188)^3<1\)). For \(U\ge200\) this gives \(W_U>2c_U^m\), whereas \(|W_P|<5c_P^m\le5c_U^m(27/32)^{m(P-U)}<2c_U^m\), using \(P\ge5U\), \(m\ge2\). For odd \(5\le U<200\), the [standalone checker](verify-three-alternating-flip-783.cjs) compares the exact modulus \(|W_U|\) against
\[
 4c_U^m(27/32)^{m(5U-U)} + (37/40)^{m(15U-1)},
\]
which dominates \(|W_P|\) because \(P\ge5U\). All 294 comparisons are strict after clearing rational denominators. Thus no cancellation occurs.

## Depth one and a uniform upper bound on positive roots

Put \(x_T=\max_k b_T(k)\). At \(U=1\), the parent value is \(W_1=2(1/4)^m+(1/2)^m>2^{-m}\). By the even-row central coefficient ratio \(x_{n+2}/x_n=(n+1)/(n+2)\) in row-index notation, the child peak is at most \(x_5<1/4\), and \(|W_P|\le x_P^{m-1}<4^{-(m-1)}\le 2^{-m}\).

For \(U>1\), the term at the unique parent central index has magnitude \(x_U^m\). Every other probability is at most \((1-2/(3U+1))x_U\). If \(m\ge(3U+1)\lceil\log_2(6U)\rceil\), the sum of their \(m\)-th powers is less than \(x_U^m/2\), since \((1-2/(3U+1))^m\le \exp[-2m/(3U+1)]<1/(6U)\). Thus \(|W_U|>x_U^m/2\). Also the central coefficient ratio in row \(2h\) satisfies \((2h+1)/(2h+2)\le\sqrt{(h+1)/(h+2)}\) by squaring; telescoping gives \(x_P/x_U\le\sqrt{(3U+1)/(3P+1)}\le 1/2\). Since \(x_U\ge1/(3U)\) and the displayed lower bound on \(m\) implies \(2^{2-m}<1/(3U)\), we have \(|W_P|\le x_P^{m-1}\le (x_U/2)^{m-1}<x_U^m/2\). This excludes large exponents without claiming all positive integer phases.
