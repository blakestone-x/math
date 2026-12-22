# Haar phase of terminal-packet Peano entropy and periodic homogeneous cancellation

Dec22. Use the two twins, terminal tip occupation packet \(\mu_i\) with raw mass \(A\ge1\), fresh total marked mass \(\widetilde A\in[A/2,4A]\), \(E[\widetilde A|P]=A\). As in immutable 4355's dyadic-identity.md,
\[
\frac{3D_i}{4}\sum_{k\in\mathbb Z}2^{u-k}\,E_\mu j(P,2^{u-k})=1
\quad (u\in[0,1]),\qquad
j(P,B)=\ln(B+A)-E[\ln(B+\widetilde A)|P].
\]
Also \(H(P)=E[\widetilde A\ln\widetilde A|P]-A\ln A=\int_0^\infty j(P,B)dB\) and \(E_\mu H=4\ln2/(3D_i)\). All these are exact unrestricted terminal-occupation identities. No finite \(EA\) is assumed.

**New theorem.** Define the nonnegative conditional Peano kernel
\[
K_P(s)=E[(\widetilde A-s)_+|P]-(A-s)_+,\quad s>0,
\]
and its averaged finite entropy measure \(\rho(ds)=E_\mu K_P(s)\,ds/s\). Then
\[
\boxed{\text{the pushforward of }\rho\text{ under }s\mapsto\log_2s\bmod1
\text{ is }(E_\mu H)\times\text{Haar measure}.}
\tag{1}
\]
In particular for any \(C^2\) period-one real function g and any phase φ, the weighted homogeneous periodic functional has zero conditional averaged increment:
\[
\boxed{E_\mu\left[E_Y[\widetilde A\,g(\phi+\log_2\widetilde A)\mid P]
-A\,g(\phi+\log_2 A)\right]=0 .}
\tag{2}
\]
Interpret as expectation of the conditional signed difference, not the difference of two possibly divergent ordinary expectations. This gives exact entropy-phase neutrality for each marked twin, including arbitrarily large terminal packets.

## Proof

Conditional convexity gives \(K_P(s)\ge0\) and it vanishes outside \([A/2,4A]\): below both possible arguments the hinge functions are affine with equal mean, above both zero. For any twice continuously differentiable f on that compact positive interval,
\[
E[f(\widetilde A)|P]-f(A)=\int_0^\infty f''(s)K_P(s)\,ds
\tag{3}
\]
by integrating the hinge representation \(f(x)=f(a_0)+(x-a_0)f'(a_0)+\int_{a_0}^{b_0}(x-s)_+ f''(s)ds\), with interval endpoints \(a_0=A/2,b_0=4A\). The affine terms cancel by conditional mean. Applying (3) to \(f(x)=x\ln x\) proves \(\int K_P(s)ds/s=H(P)\), and applying to \(f(x)=-\ln(B+x)\) proves \(j(P,B)=\int K_P(s)/(B+s)^2 ds\). Nonnegative Tonelli shows \(\rho\) finite of total \(E_\mu H\) and
\[
B\,E_\mu j(P,B)=\int \frac{Bs}{(B+s)^2}\,\rho(ds)
               =\int \sigma(\ln B-\ln s)\,\rho(ds),\qquad
\sigma(x)=\frac{e^x}{(1+e^x)^2}.
\]
For the periodized kernel \(k(u)=\sum_{m\in\mathbb Z}\sigma((u-m)\ln2)\), the positive series converges uniformly by exponential tails; it is continuous and period one. The pointwise dyadic identity above exactly states
\[
\int k(u-\log_2s)\rho(ds)=4/(3D_i)
\quad\text{for every }u\in[0,1].
\]
Let \(\bar\rho\) be the claimed phase pushforward. On the unit circle this is convolution \(k*\bar\rho\) constant. For integer n its Fourier coefficient is \(\hat k(n)\hat{\bar\rho}(n)\), with justified Fubini by finite measure and bounded kernel. All Fourier coefficients of k are nonzero:
\[
\hat k(n)=\frac1{\ln2}\int_\mathbb R e^{-2\pi i n x/\ln2}\sigma(x)\,dx
=\frac1{\ln2}\int_0^\infty\frac{y^{-2\pi i n/\ln2}}{(1+y)^2}\,dy
=\frac{\Gamma(1-i\xi)\Gamma(1+i\xi)}{\ln2}
=\frac{\pi\xi}{\ln2\,\sinh(\pi\xi)},
\quad \xi=2\pi n/\ln2,
\]
with value \(1/\ln2\) at n=0. The integral is Euler's beta integral at parameters \(1\pm i\xi\), followed by the gamma recurrence/reflection formula; it is positive at every real ξ (including 0 by continuity). Hence all nonzero Fourier coefficients of \(\bar\rho\) vanish. Finite measures on the circle are determined by trigonometric polynomial tests, dense in continuous functions, so \(\bar\rho\) is uniform with mass \(\rho((0,\infty))=E_\mu H\). This proves (1).

For (2), take \(f(s)=s g(\phi+\log_2 s)\); then
\[
f''(s)=\frac1s\left[\frac{g'(\phi+\log_2s)}{\ln2}
                  +\frac{g''(\phi+\log_2s)}{(\ln2)^2}\right].
\]
Its conditional increment from (3) has absolute value at most a constant times H(P), integrable, so Fubini against ρ is legitimate in the signed sense. The phase measure (1) makes the final integral equal \(E_\mu H\) times the circular mean of the derivative combination, exactly zero by periodicity.

A second consequence concerns background B itself rather than total A+B. The two finite nonnegative measures \(E j(P,B)dB\) and \(-B E \partial_B j(P,B)dB\) on \(B>0\) each push to \((EH)\) times Haar under \(\log_2B\bmod1\). For the first this is immediate from the original dyadic sum and \(dB=(\ln2)B\,d\log_2 B\). For the second, \(j'(B)=1/(B+A)-E[1/(B+\widetilde A)]\le0\) by convex reciprocal, with \(\int -B j'(B)dB=H(P)\) by integration by parts (fixed P, boundary \(B j(B)\to0\) at both ends via variance Taylor). Against a smooth periodic test g, integration by parts gives
\[
\int_0^\infty g(\log_2B)(-B j'(B))dB
=\int_0^\infty [g(\log_2B)+g'(\log_2B)/\ln2]j(B)dB .
\]
Conditional absolute bounds and finite entropy justify averaging; Haar for first measure kills g' and gives claimed phase for second by smooth density. This concerns background phase \(\log_2 B\), not old total phase \(\log_2(A+B)\); it does not by itself make the previous nonlinear canonical \(I_g\) phase-independent.

Potential application: candidate center \(h+g(h)\) smooth periodic offset has intermediate singular log motion extra coefficient proportional to the conditional expectation in (2), so its phase-dependent leading log term must vanish exactly. This matches phase-neutrality suggested by actual stationary positive projection comparison, now proven directly from unrestricted entropy. Absolute \(L^{-3}\) speed or canonical phase correction remains open.

Prior-art context: exact dyadic identity in repo 4355 (pinned 35e021db59e06bbc8376a76c2993ad7eb0e37bda); Euler beta/gamma identity classical. No matching phase-resolved Peano entropy statement is claimed externally established.

Independent reconstruction verified the nonnegative Peano representation, periodized logistic convolution, nonzero Fourier coefficients, conditional signed cancellation and background-phase integration by parts. This does not prove phase invariance of the old total mass or the constant-order speed correction.
