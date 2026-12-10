# Uniform Franel root-one criterion from depth two

Fix an odd prime \(p\), \(2\le a<p\), \(U=p^{q-1},P=p^q\). Use the [full-row transfer](all-full-row-prime-isolation-775.md)
\(\Delta_e(z)=S_{P,e}(z)-2^{a(P-U)z}S_{U,e}(z)\), where \(S_{T,e}(z)=\sum_k\omega(\binom{aT-1}{k})^e\langle\binom{aT-1}{k}\rangle^z\), and \(0\le e<p-1\). The normalizer here has trivial Teichmüller phase because \(p-1\mid P-U\). 

**Theorem.** At every depth \(q\ge2\), for **all** such multipliers, \(1\) is a root if and only if
\[
 \binom{a-1}{i}^{e-1}\equiv(-1)^{i(e-1)}\pmod p\qquad(0\le i<a).
\]
For **all** multipliers at every \(q\ge2\), no integer \(m\ge2\) with \(e-m\) even is a root. For every **even** multiplier at every \(q\ge2\), there is no integer root \(m\ge2\) in any branch. Thus in this case the only possible positive integer root is 1, necessarily on an odd branch. These results are uniform from depth two, rather than from a sufficiently large width depending on \(a\) as in [795](general-root-one-795.md) and [798](general-eventual-rational-798.md). The statement for general \(a\) is about integer exponents, not other rational or irrational zeros. The companion [multiplier-ten result](ten-rational-805.md) includes depth one and every rational exponent in that case.

For \(m\ge1\), work in a complex embedding of the cyclotomic coefficient field. Write \(N_T=aT-1,\ b_T(k)=2^{-N_T}\binom{N_T}{k},\ h_j=\binom{a-1}{j-1}\), \(w_j=\omega(h_j)^{e-m}\), \(s=(e-m)\bmod2\). By Lucas and the principal-part definition, a root means equality at \(T=U,P\) of
\[
 \sum_{j=1}^{a} w_j A_j(T),\qquad A_j(T)=\sum_{k=0}^{T-1}(-1)^{sk}b_T((j-1)T+k)^m .
\]
Weight and local parity are preserved by reflection since \(T\) is odd. For \(m=1\) the displayed congruences give \(w_j=(-1)^{(j-1)s}\); then the full weighted sum is constant in \(T\), being either 1 or a globally alternating binomial sum of 0. This proves sufficiency at every depth.

### Outer tips and the unsigned first moment

For \(j<a/2\) put \(c_{T,j}=b_T(jT-1)\). Its ratio at consecutive integer widths satisfies
\[
 c_{T+1,j}/c_{T,j}\le r_j=
 \frac{a^a}{2^a j^j(a-j)^{a-j}}=\exp[-aD(j/a)],
\]
where \(D(x)=x\log(2x)+(1-x)\log(2(1-x))\). Indeed after extracting the slopes in the factorial ratio, the numerator has offsets \(k/a,\ 0\le k<a\), and denominator \(k/j,\ 0\le k<j\) together with \(k/(a-j),\ 1\le k\le a-j\). At \(0\le y<1\) the denominator count of offsets \(\le y\) is at most \(1+\lfloor ay\rfloor\), the numerator count. The sorted denominator offsets dominate. Also \(D''(x)\ge4,\ D(1/2)=D'(1/2)=0\), so \(r_j\le\exp(-1/(2a))\), improved to \(\exp(-2/a)\) for even \(a\).

At \(q\ge2\), \(a+1\le p\le U,\ P\le U^2,\ P-U\ge aU\). An unsigned outer first moment has parent mass at least \(c_{U,j}\) and child mass at most \(P c_{P,j}\). Their ratio (child over parent) is at most \(U^2e^{-U/2}<1\) for \(U\ge11\) by monotonicity from 11. If \(a\) is even the improved bound \(U^2 e^{-2U}<1\) suffices for all \(U\). For odd \(a\ge3,\ U<11\), the only \((p,U,a)\) are \((5,5,3),(7,7,3),(7,7,5)\); the checker verifies \(P r_{\lfloor a/2\rfloor}^{P-U}<1\) in each. Thus every outer parent-minus-child difference is strictly positive. In unsigned parity at 1, the ordinary total is constant; reflection and subtraction of the central phase \(w_c\) (the middle two phases coincide for even \(a\)) reduce root equality to \(\sum_{\rm outer,left}(w_j-w_c)(A_j(U)-A_j(P))=0\). A convex combination with positive weights of points on the unit circle equals a point on the unit circle only if all are equal. Hence all phases are 1, since \(w_1=1\); when there are no outer blocks the conclusion is immediate.

### Signed first moment, odd multipliers: use a favorable conjugate

Let \(a=2b+1,\ s=m=1\). For \(1\le i<a\) define \(B_i(T)=2^{-N_T}\binom{N_T-1}{iT-1}\), and \(B_0=B_a=0\). The alternating binomial prefix formula gives \(A_j=B_{j-1}+B_j\). Both boundary coefficients and binomials are symmetric under \(i\mapsto a-i\); hence a root implies
\[
 \sum_{i=1}^{b}(w_i+w_{i+1})\delta_i=0,\qquad
 \delta_i=B_i(U)-B_i(P).
\]
Since \(B_i(T)=c_{T,i}(a-i)T/(aT-1)\), its child-to-parent ratio is at most \(r_i^{P-U}\le e^{-U/2}<1/2\), and \(B_i(U)/2<\delta_i\le B_i(U)\). For successive boundaries up to \(b\), the \(U\) backward binomial ratios in row \(aU-2\) are bounded by \((iU-1)/((a-i)U)<i/(a-i)\). Therefore \(B_{i-1}(U)/B_i(U)\le((a-1)/(a+1))^U<e^{-2}\), by \(\log((1+x)/(1-x))\ge2x\) and \(U>a\).

Suppose \(i\) is the last nonzero coefficient. Some cyclotomic conjugate of \(w_i+w_{i+1}\) has modulus at least 1: otherwise its nonzero integral norm would have magnitude strictly less than 1. Take this embedding of the *whole equation*. All other conjugate coefficients still have magnitude at most 2. But \(2\sum_{j<i}\delta_j\le 2B_i(U)/(e^2-1)<B_i(U)/2<\delta_i\). This is impossible. Thus all adjacent phases are opposite, giving the claimed congruences. Using the integral norm instead of the smallest spacing of complex phases is what removes the width threshold.

### Even multipliers, signed parity for all \(m\ge1\)

Write \(a=2b,\ x_T=b_T(bT-1)\). On the left half let \(H_T=\sum_{k=0}^{bT-1}(-1)^k b_T(bT-1-k)^m=\sum_{j=1}^b(-1)^{b-j} A_j(T)\) with signed local parity. The [odd-row Fourier half-moment bound in batch 787](four-rational-complete-787.md#alternating-local-parity) gives \(H_U-H_P\ge(x_U^m-x_P^m)/2\). Its proof applies verbatim: the kernel on the circle of period \(4\pi\) is \(\cos(t/2)^{N_T}\) with odd \(N_T\), the two central frequencies are \(\pm1/2\), and \(N_P>N_U\). There is no multiplier restriction in that argument. At \(a=2\) there is no correction and the gap is strict. At \(a=4\) the complete result is already in batch 787. Assume \(a\ge6\), hence \(p\ge7\). The ratios for the normalized even central probabilities \(u_h=4^{-h}\binom{2h}{h}\) satisfy \((u_{h+1}/u_h)^2\le(2h+1)/(2h+3)\). Since \(x_T=u_{bT}\), it follows that \(x_P/x_U\le\sqrt{(aU+1)/(aP+1)}<2/5\). Thus \(H_U-H_P>3x_U^m/10\).

Subtract the central phase times this difference from the weighted left-half difference. The absolute correction is at most \(2\sum_{j<b}c_{U,j}^m\): at signed local parity the alternating odd-length increasing left block lies in \([0,c_{T,j}^m]\), and \(c_{P,j}\le c_{U,j}\). The last outer tip satisfies
\[
 c_{U,b-1}/x_U=\prod_{i=1}^{U}\frac{bU-i}{bU+i}
 \le\exp[-(U+1)/(b+1)]\le e^{-2}.
\]
Here \(2i/(bU+i)\ge 2i/((b+1)U)\) and \(U\ge2b+1\). Successive outer tip ratios to the left are at most \(((b-1)/(b+1))^U<e^{-4}\), again by the binomial backward ratios and the logarithmic inequality above. As \(e^2>7,\ e^4>50\), the entire correction is at most \(2e^{-2}x_U^m/(1-e^{-4})<100x_U^m/343<3x_U^m/10\). This rules out signed roots for every \(m\ge1\); in particular the alternating criterion at 1 is impossible for even \(a\), as indeed its reflected endpoint equations would require opposite phases for two equal entries.

### Even multipliers, unsigned parity for \(m\ge2\)

For \(a=2\) the single phase gives strict decrease of the ordinary moment by strict convexity under binomial averaging. For \(a\ge4\), \(p\ge5\). Set \(S_T=\sum_k b_T(k)^m\). Jensen with weights \(b_U(k)\) gives \(S_U\ge(\sum b_U(k)^2)^{m-1}\), where \(\sum b_U(k)^2=u_{N_U}\) by Vandermonde; also \(S_P\le x_P^{m-1}\). The central-probability ratio estimate just used gives \(x_P/u_{N_U}\le\sqrt{(2N_U+1)/(aP+1)}<\sqrt{2/p}\); here \(bP>N_U\). Thus \(S_P<2S_U/3\).

Under weights proportional to \(b_U(k)^2\), \(k\) is hypergeometric with variance \(N_U^2/[4(2N_U-1)]\le N_U/6\). Outside the two central blocks the deviation from the mean \(N_U/2\) exceeds \(U\). Chebyshev therefore bounds their exterior mass by \(N_U/(6U^2)<1/6\), since \(U>a\). Raising the power \(m\) from 2 cannot enlarge the exterior fraction because all interior probabilities are at least all exterior ones. The center phases coincide, so the modulus of the twisted parent exceeds \(2S_U/3\) by the reverse triangle inequality. It exceeds the entire child bound. This finishes the proof.

### Odd multipliers, unsigned parity for \(m\ge2\)

In fact unsigned higher moments are excluded at **every** multiplier, even when there is only one central block. For odd \(a\ge3\) let \(h=N_U/2\). Write \(f(i)=\binom{2h}{h+i}^2/\binom{2h}{h}^2\) for \(|i|\le h\), and zero otherwise. Let \(g(i)=\exp[-4i^2/(aU)]\) on all of \(\mathbb Z\). The ratio \(f(i)/g(i)\) decreases with \(|i|\): for \(1\le i\le h\),
\[
 \frac{f(i)}{f(i-1)}=
 \left(\frac{aU/2-(i-1/2)}{aU/2+(i-1/2)}\right)^2
 \le \exp[-4(2i-1)/(aU)]=\frac{g(i)}{g(i-1)} .
\]
Thus the normalized \(f\)-mass outside any symmetric central interval is at most the normalized \(g\)-mass there (cross-multiply and compare each inside/outside pair). Write \(c=4/(aU)\), \(d=(U+1)/2\). The Gaussian \(e^{-ct^2}\) is convex for \(t\ge d-1/2=U/2\), because \(2ct^2\ge2U/a>1\). The midpoint integral bound gives \(\sum_{i\ge d}g(i)\le\int_{U/2}^\infty e^{-ct^2}\,dt\). The Gaussian Poisson summation formula gives \(\sum_{i\in\mathbb Z}g(i)=\sqrt{\pi/c}\sum_{k\in\mathbb Z} e^{-\pi^2k^2/c}\ge\sqrt{\pi/c}\). Consequently the exterior mass fraction is at most
\[
 \frac{2}{\sqrt\pi}\int_{\sqrt{U/a}}^\infty e^{-v^2}\,dv
 <\frac{e^{-U/a}}{\sqrt{\pi U/a}},
\]
by bounding the integrand by \(v e^{-v^2}/\sqrt{U/a}\). At \(p\ge7\) this is below \(7/32\) since \(U>a,\ \exp(1)>8/3,\sqrt\pi>12/7\). At \(p=5\) we have \(a=3\) and \(U/a\ge5/3\), so the bound is below \(1/8\) (already \(e^{3/2}>4,\sqrt{(5/3)\pi}>2\)). These are bounds for the squared-mass distribution; they continue to hold for all \(m\ge2\) by monotonicity of interior relative to exterior mass.

The argument with Jensen and Vandermonde now gives \(S_P/S_U\le(x_P/u_{N_U})^{m-1}<\sqrt{2/p}\) with \(x_P=u_{N_P/2}\). The twisted parent has modulus exceeding \(9S_U/16\) at \(p\ge7\), and \(3S_U/4\) at \(p=5\); both exceed \(S_P\). Hence no unsigned root with \(m\ge2\) exists in this case either. This does not exclude signed higher moments at odd multipliers in general.
