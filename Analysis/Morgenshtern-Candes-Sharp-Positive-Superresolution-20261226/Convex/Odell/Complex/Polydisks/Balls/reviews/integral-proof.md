# Alternative proof via the minimum of the associated functions · 27 December 2026

This was the first approach to the Fourier cutoff. The manuscript uses a shorter argument via a slower sequence. In the notation of the manuscript write \(\omega_i=W_{r_i}\), \(\omega=\min_i\omega_i\) and \(\nu_i(t)=\#\{k\ge1:k r_{ik}\le t\}\).

## Equivalent integral condition

The integral of \(\omega(t)/t^2\) on \([1,\infty)\) is finite if and only if \(\sum_{k\ge1}1/(kR_k)<\infty\).

In fact \(\omega_i(t)\) is the sum of \(\log(t/(k r_{ik}))\) for \(1\le k\le\nu_i(t)\). Hence \(t\omega_i'(t)=\nu_i(t)\) almost everywhere and \(\omega_i\) is locally absolutely continuous on the positive half-line. For \(n=\nu_i(t)>0\),

\[
 \omega_i(t)\ge\sum_{k=1}^n\log(n/k)\ge n-O(\log(2+n)).
\]

The first inequality uses monotonicity of \(r_{ik}\) and the second Stirling's estimate. Since \(n\le t/r_{i1}\), the negative part of \(\omega_i-\nu_i\) is integrable against \(dt/t^2\) on \([1,\infty)\). Moreover

\[
 \int_1^T(\omega_i(t)-\nu_i(t))\,dt/t^2
       =\omega_i(1)-\omega_i(T)/T\le\omega_i(1).
\]

Thus the absolute difference is integrable. Taking minima over a finite list preserves integrability of the difference. Now \(\min_i\nu_i(t)=\#\{k:kR_k\le t\}\) has integral against \(dt/t^2\) on \((0,\infty)\) equal to the stated series, with a finite contribution from \((0,1)\).

## Constructing the cutoff

Assume finiteness and put \(H(t)=\omega(t)+6\log(2+t)\). For \(j=0,1,\ldots\) take \(\lceil H(2^{j+1})/\log 2\rceil\) copies of \(2^{1-j}\). List the terms as \(a_1,a_2,\ldots\) in nonincreasing order. Their sum \(S\) is finite by monotonicity of \(H\) and its integrability against \(dt/t^2\) at infinity. Put \(L_0=1\) and \(L_k=(a_1\cdots a_k)^{-1}\). Then

\[
 \sup_k\log(t^k/L_k)=\sum_i\log^+(ta_i)\ge H(t)\quad(t\ge1)
\]

by considering the group for \(2^j\le t<2^{j+1}\). Convolve the indicator of \([-2S,2S]\) with the probability laws uniform on \([-a_i,a_i]\) for all \(i\). Their infinite convolution is the law of an absolutely convergent random series. This gives an even cutoff \(\chi\), supported on \([-3S,3S]\), equal to one on \([-S,S]\), with \(\|\chi^{(k)}\|_\infty\le L_k\). Differentiate the first \(k\) densities once each in distributions. Their derivatives are signed measures of total variations \(1/a_i\). One further undifferentiated density gives continuity, proving the classical bounds at every order.

Take \(\delta\) small enough that \(3S\delta<1/2\) and periodize the supported product \(\chi(s/\delta)P(s)\) from the paper. Since \(a_j\le S/j\), one has \(L_{k-b} b!\le S^bL_k\) for \(0\le b\le k\). Leibniz's formula and the analytic derivative bounds on \(P\) give \(\|f^{(k)}\|_\infty\le C B^kL_k\). Integration by parts at every order bounds Fourier coefficients at positive frequencies \(h\) by \(C'\exp(-H(h/B))\), increasing the constant for small frequencies. Assign the frequency to an index attaining the minimum at \(h/B\). This gives the decay required in the paper, even with power six in place of five. The radial derivative and curvature arguments then apply unchanged.
