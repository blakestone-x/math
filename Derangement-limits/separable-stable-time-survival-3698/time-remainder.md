# Quantitative remainder for the second-order killed-spine time law

Under the assumptions of the companion note [theorem.md](theorem.md), the error \(o(1/\log H)\) in its displayed relative expansion may be replaced by
\[
O_\mu((\log\log H)^2/(\log H)^2).
\]
In particular the constants in both the \((\log\log H)/\log H\) and \(1/\log H\) terms are unchanged. This is still a time law in the infinite killed spine, not a second-order finite-permutation transfer.

## A scaled local limit bound for the unrestricted walk

Let \(N\) be any integer in \([H/2,H]\), and let \(f_\alpha(x)\) be the stable density with characteristic function \(e^{-\alpha\sqrt{|t|}}\), with \(\alpha=aN/H\). Then
\[
\sup_{k\in\mathbb Z}\left|H^2\nu^{*N}(k)-f_\alpha(k/H^2)\right|\le C/H.
\]
Indeed use lattice Fourier inversion with \(t\) scaled by \(H^2\). For \(|t|\le H\) one has
\[
N\log\widehat\nu(t/H^2)=-\alpha\sqrt{|t|}+O(|t|/H)
\]
and hence the integrand difference is \(O((|t|/H)e^{-c\sqrt{|t|}})\); the exponential of the error is bounded on this range and \(\widehat\nu\) is real and positive here. For \(H<|t|\le\delta H^2\) both integrands are bounded by \(C e^{-c\sqrt{|t|}}\). Away from \(\pm0\) in the unscaled interval \([-\pi,\pi]\), aperiodicity makes \(|\widehat\nu|\le r<1\), giving a scaled tail at most \(2\pi H^2r^{H/2}\); the stable integral beyond the corresponding cutoff is negligible. The absolute bound does not depend on the lattice target. The stable densities and their first derivatives are uniformly bounded for \(\alpha\in[a/2,a]\), by Fourier inversion.

## Quantitative logarithmic moment

Put \(m=\lfloor H/(\log H)^5\rfloor\), \(M=(\log H)^3\), \(N=H-m\), and define \(f_M(y)\) by clipping \(\log|y|\) to \([-\log M,\log M]\), assigning \(-\log M\) at zero. This test is \(M\)-Lipschitz. By the companion survival result, or already its harmonic proof with the bounded mean of \(Y_H\),
\[
1-S_H/S_m=O_\mu(\log\log H/\log H).
\]
On the law conditional on alive at \(m\), impose survival at \(H\) at a cost at most this times \(2\log M\) in the expectation of the clipped test. Before imposing that survival, the raw future increment is independent of \(X_m\). In its clipped test at scale \(H^2\), removing \(X_m/H^2\) costs at most \(M(\log H)^{-5}\) on \(|X_m/H^2|\le(\log H)^{-5}\). The complementary conditional probability is \(O_\mu((\log H)^{-5/2})\) by the established upper endpoint-tail bound at \(m\), since \(H^2/m^2\asymp(\log H)^{10}\). Its clipped cost is at most \(2\log M\) times that probability.

To pass from the raw increment's clipped expectation to the stable density use the scaled local limit bound. Subtract the constant \(\log M\) from the test so it vanishes off \([-M,M]\); integrating the pointwise error over \(O(MH^2)\) lattice points costs \(O(M\log M/H)\). The lattice Riemann error for \((f_M-\log M) f_\alpha\) is at most \(O(M^2/H^2)\), since the product is supported on \([-M,M]\) and has Lipschitz norm \(O(M)\). Replacing \(\alpha=aN/H\) with \(a\) changes the stable law by scaling the variable by \((N/H)^2\); the clipped log expectation changes by at most \(2|\log(N/H)|\) because clipping is 1-Lipschitz as a function of the logarithm.

Finally \(Y_H=\log(|X_H/H^2|+2/H^2)\). At the clipped level the regularization changes it by at most \(2M/H^2\). Removing the clips costs \(O_\mu(M^{-1/2})\) by the two exponential logarithmic tails; the same bound applies to the stable log. For the latter, the density is bounded at zero, and the Cauchy–Lévy product gives an upper tail \(O(R^{-1/2})\): condition on the Lévy factor \(W\), use the Cauchy bound \(\min(1,C W/R)\), then use \(\Pr(W>u)=O(u^{-1/2})\) and its truncated first moment. Integrating these bounds in logarithmic radius proves the clipping estimate. Thus
\[
\mathbb E_\mu[Y_H\mid\text{alive at }H]
 =2\log a+\gamma_{\rm E}+O_\mu((\log\log H)^2/\log H).
\]
Substitute in the harmonic expectation from the companion note. The error of its expansion of \(\mathbb E[V(X_H)\mid\text{alive at }H]\) is now \(O_\mu((\log\log H)^2)\); the square of the relative first correction in taking the reciprocal is of the asserted order. This proves the addendum. No numerical constant is evaluated.
