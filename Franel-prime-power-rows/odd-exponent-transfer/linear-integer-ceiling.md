# A depth-independent linear ceiling for integer Franel roots

Fix \(2\le a<p\), an odd prime \(p\), and \(q\ge1\), and write \(U=p^{q-1},P=pU\). Use the branch \(\Delta_e\) of the [full-row Teichmüller transfer](all-full-row-prime-isolation-775.md).

**Theorem.** At every multiplier, prime, depth and branch in this range, any **positive integer** root \(m\) satisfies \(m<3a\). At depth one and every \(a\ge9\), the stronger bound \(z<a/2\) holds even for **positive rational** roots \(z\in\mathbb Z_p\). In particular 1 is not being excluded in general. This is not a classification of the surviving exponents or of irrational roots. The [previous general ceiling](bertrand-franel-801.md) grows like \(aU\log(aU)\); the new integer cutoff does not grow with depth or prime.

### Depth one: one or two central entries, with their actual phases

Write \(N_T=aT-1,\ b_T(k)=2^{-N_T}\binom{N_T}{k}\), \(x_T=\max b_T(k)=u_{\lfloor aT/2\rfloor}\) where \(u_h=4^{-h}\binom{2h}{h}\). At a rational root the sums of magnitudes \(b_T(k)^z\) with their algebraic phases must agree at \(T=U,P\) in a complex embedding after normalization, with equal binomial entries having equal phase (see the [real-bound argument](bertrand-franel-801.md#an-effective-real-bound-on-the-exponent)). In particular two equal central coefficients **add**, they cannot cancel. For ordinary integers this is also immediate from the Lucas phase formula. At depth one the parent is row \(a-1\). Going \(k\ge1\) steps away from the nearest central entry, the probability ratio to its peak is at most \(\exp(-2k^2/a)\). Indeed at odd \(a\) the successive backward ratios are \((a/2-i+1/2)/(a/2+i-1/2)\), \(1\le i\le k\), whose logarithms sum to at most \(-2k^2/a\) by \(\log((1+t)/(1-t))\ge2t\). At even \(a\) the ratios are \((a/2-i)/(a/2+i)\), giving the stronger \(-2k(k+1)/a\).

If \(z\ge a/2\), the entire noncentral magnitude is at most \(2x_1^z\sum_{k\ge1} e^{-k^2}<4x_1^z/5\). For the numerical inequality use \(e^{-1}<3/8\) and \(k^2\ge4+3(k-2)\) at \(k\ge2\). Thus the parent modulus exceeds \(x_1^z/5\). For \(z\ge1\) the child modulus is at most \(x_P^{z-1}\). The central-probability inequality \(u_{t+1}^2/u_t^2\le(2t+1)/(2t+3)\) gives
\[
 (x_P/x_1)^2\le\frac{2\lfloor a/2\rfloor+1}{2\lfloor aP/2\rfloor+1}
 \le\frac{a+1}{aP}\le1/a .
\]
Since \(x_1\ge1/a\), the ratio of the child bound to \(x_1^z\) is at most \(a^{1-(z-1)/2}\le9^{-3/4}<1/5\) at every \(a\ge9,\ z\ge a/2\), including the nonintegral endpoint. For \(2\le a<9,\ m\ge3a\) the same reasoning gives noncentral parent fraction at most \(2\sum_{k\ge1}e^{-6k^2}<1/2\), while \(a^{1-(m-1)/2}\le2^{-3/2}<1/2\). This completes the depth-one assertion.

### Higher depths: reduce to the ordinary alternating gap

At \(q\ge2\), [batch 805](uniform-integer-depth-two-805.md) already excludes every \(m\ge2\) for even \(a\), and all unsigned local parities at odd \(a\). Take \(a=2b+1\ge3,\ e-m\) odd and integer \(m\ge3a\). Put \(N=N_U=aU-1\) and \(x=x_U\). The ordinary globally alternating normalized moment at width \(T\) has sign \((-1)^{N_T/2}\) and magnitude \(J_T=f_T^{*m}(\pi)\) for \(f_T(t)=\cos(t/2)^{N_T}\), normalized Haar measure on the \(2\pi\)-circle. This is the centered Fourier coefficient identity of [797](seven-complete-797.md); since \(N_T\) is even the convolution integrand is nonnegative. When the \(m\) angles sum to \(\pi\bmod 2\pi\), their representatives in \([-\pi,\pi]\) have sum of squares at least \(\pi^2/m\). As \(\cos(t/2)\le e^{-t^2/8}\), pointwise comparison in the integral gives \(J_P\le e^{-\pi^2 a(P-U)/(8m)}J_U\). Whichever the two center signs, the ordinary parent-minus-child gap \(L\) therefore satisfies
\[
 |L|\ge J_U-J_P\ge \frac{J_U}{1+m/[a(P-U)]},
\]
using \(\pi^2>8,\ 1-e^{-v}\ge v/(1+v)\).

For each of the \(b\) strictly left-of-center length-\(U\) blocks use its tip \(c_j=b_U(jU-1)\). Each signed alternating block difference (parent minus child) has modulus at most \(c_j^m\): at each width it is a positive odd-length alternating sum of increasing terms bounded by its tip, and the child tip does not exceed the parent tip by 805. Subtract the central phase times the ordinary global alternating difference, with global sign chosen to cancel the whole central block. Each remaining coefficient differs by at most 2 in modulus, and reflection doubles those outer terms. Hence the total correction is at most \(4\sum_{j=1}^b c_j^m<5c_b^m\), using \(c_{j-1}/c_j\le(b/(b+1))^U<e^{-2}\) from binomial ratios as \(U>a\). The last tip is \((U+1)/2\) steps from the center and obeys
\[
 c_b/x\le\exp[-2((U+1)/2)^2/(aU)]<e^{-U/(2a)}
\]
by the same odd-row-length probability ratio used above. Thus it suffices to prove \(|L|>5c_b^m\). No real-phase assumption is needed.

### Cube-section lower bound for the alternating Fourier moment

Let \(d=3/\sqrt{N}\) and \(I=[\pi/m-d,\pi/m+d]\). Here \(N\ge14\) and \(m\ge9\). For this part assume \(3/\sqrt N+\pi/m\le1\), so \(|t|\le1\) on \(I\). The small profiles outside this domain are treated separately below.

Let \(Y_1,\ldots,Y_m\) be independent uniform variables on \([-d,d]\), and \(h_m\) the density of their sum. Symmetry and unimodality of iterated interval convolutions imply \(h_m(0)\ge1/(2md)\) from the total mass and support. For completeness, convolution of an even decreasing density with a symmetric uniform is still even decreasing on the positive half-line: differentiate its integral over the moving interval and compare endpoint distances. On the slice \(\sum Y_i=0\), the one-variable density is proportional to \(h_{m-1}(-y)\) on \([-d,d]\), so it is symmetric and \(\mathbb E(Y_i^2\mid \sum Y_i=0)\le d^2/3\). The second moment bound follows by negative correlation of the decreasing weight with \(y^2\) under the uniform law on \([0,d]\). This slice law can equivalently be defined by integration in the first \(m-1\) coordinates with \(Y_m=-\sum_{i<m}Y_i\); its unnormalized volume there is exactly \((2d)^m h_m(0)\). No Euclidean surface-measure Jacobian is dropped.

Restrict the convolution integral to \(\theta_i=\pi/m+Y_i\in I\) with ordinary sum exactly \(\pi\). This is one Euclidean lift contributing to the circular convolution: the first \(m-1\) angles are integrated in \([-\pi,\pi]\) and the corresponding last one is also in \(I\). Other lifts contribute nonnegative integrands. For \(|t|\le1\), \(\log\cos(t/2)\ge\log(1-t^2/8)\ge-t^2/7\). Multiply the \(m\) lower bounds and apply Jensen on this slice. Since each \(Y_i\) has mean zero and second moment at most \(d^2/3\), one obtains
\[
 \begin{split}
 J_U&\ge (2\pi)^{1-m}(2d)^m h_m(0)
 \exp[-(N/7)(\pi^2/m + m d^2/3)]\\
 &\ge \frac{\pi\sqrt N}{3m}
 \left(\frac{3}{\pi\sqrt N}\right)^m
 \exp[-N\pi^2/(7m)-3m/7].
 \end{split}
\]
Since \(N\) is even, \(x=(2/\pi)\int_0^{\pi/2}\cos(t)^N\,dt\le\sqrt{2/(\pi N)}\) by \(\cos(t)\le e^{-t^2/2}\). Combining all bounds gives
\[
 \frac{|L|}{5c_b^m}>
 \frac{\pi\sqrt N}{15m(1+m/[a(P-U)])}\,B^m,\qquad
 B=\frac{31}{40}\exp\!\left(\frac{43}{126}\frac Ua\right).
\]
Indeed \(3e^{-3/7}/\sqrt{2\pi}>31/40\) (use \(\sqrt{2\pi}<2.51\) and \(e^{3/7}\le1+3/7+(3/7)^2/[2(1-1/7)]=43/28\)); and
\(U/(2a)-N\pi^2/(7m^2)>(1/2-10/63)U/a=(43/126)U/a\).

### Exact edges and scope of the small-angle restriction

For \(a\ge5\), \(N\ge34,\ m\ge15\), hence \(d+\pi/m<1\) immediately. For \(a=3\), if \(U\ge 9\), \(N\ge26,\ m\ge9\) imply \(d+\pi/m<1\). The only possibilities left are \(a=3,\ U=5,7,\ P=U^2\). Here \(d+\pi/m<1\) holds once \(m\ge16\) (at \(U=5\) use \(3/\sqrt{14}+\pi/16<1\)). The finite instances \(9\le m\le15,\ U=5,7\) are covered by direct exact comparison of \(|L|\) and \(5c_b^m\) in the checker. These do not use the angular minorant outside its domain. Alternatively the complete all-depth multiplier-three theorem already covers them.

For all the profiles where the angular minorant applies the following table gives rational numbers less than \(B\). For \(a\ge5\), \(\sqrt N>a,\ a(P-U)\ge a^3\), so at \(m=3a\) the desired lower bound exceeds 1 if \(B^{3a}>15(1+3/a^2)\). The endpoint for \(a\ge11\) follows at 11 and is monotone in \(a\). At \(a=3\) use \(\pi\sqrt N>11,\ a(P-U)\ge60\) and the condition \(11B^9>135(1+9/60)\). In every row the lower bound stays above 1 for all larger \(m\), since the denominator \(m(1+m/c)\) grows by a factor at most \((1+1/m)^2\) and the tabulated base exceeds that factor at the starting \(m\).
 
| \(a\) | lower bound used for \(U/a\) | lower base |
|---|---:|---:|
|3|5/3|27/20|
|5|7/5|49/40|
|7|11/7|5/4|
|9|11/9|7/6|
|\(\ge11\)|1|109/100|

The [integer checker](verify-linear-integer-ceiling.cjs) proves the table by the degree-four positive Taylor lower bound for the exponential, tests the small-angle exceptions exactly, and independently compares literal alternating parent/child binomial sums with the stated tail majorant on other bounded profiles. [Recorded output](linear-integer-ceiling.out). The universal linear bound follows from the proof, not extrapolation.
