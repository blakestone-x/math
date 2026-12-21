# Distinct Schwarzschild-ended potentials separate at a finite threshold order

This is a refinement of the [one-mode zero-frequency inverse theorem](../v1/source/sequence.tex). Keep its hypotheses: a regular nondegenerate horizon with exponential left decay of the mode potential, and an exact positive-mass Schwarzschild far end. Compare the same Maxwell mode \(\ell\ge1\), or the same minimally coupled massless scalar mode \(\ell\ge0\), with usual transmission probabilities \(\Gamma_1,\Gamma_2\). Their masses are not supplied.

**Theorem.** If the corresponding radial potentials do not agree up to tortoise translation, then as \(k\downarrow0\) their probability difference has a nonzero first term of the form \(C k^a\) or \(C k^a\log(1/k)\), with finite integer \(a\). Thus if \(|\Gamma_1(k_j)-\Gamma_2(k_j)|=o(k_j^q)\) for every positive integer \(q\) on any positive sequence \(k_j\to0\), the masses and corresponding potentials agree (after canonical tail alignment). With two distinct scalar degrees or one scalar and one Maxwell mode, applying this result to each mode gives the same metric uniqueness as the draft. A single mode generally specifies only its radial potential.

This is pairwise asymptotic separation. It supplies no uniform power, lower bound on \(|C|\), noise threshold, or inversion method from finite precision.

## Separate mass and align the right halves

Use the independently audited real-axis law in [realaxis.tex](../v1/source/realaxis.tex):
\[
 \Gamma_i(k)=A_i^{-2}k^{2\ell+2}
       [1+2\pi M_i k+o(k)] .
\]
If \(A_1\ne A_2\), the difference starts at \(k^{2\ell+2}\). If \(A_1=A_2\) but \(M_1\ne M_2\), it starts at \(k^{2\ell+3}\). Otherwise align the exact Schwarzschild ends and choose common matching location \(X\) sufficiently far out. The newly proved statement uses the exact-tail case of the draft, not its more general finite-mass radial hypotheses.

For left Jost solutions put \(p_i=f_{-,i}(X,k)\) and \(z_i=f_{-,i}'/p_i\). Their \(k=0\) denominators are nonzero at sufficiently large \(X\), by absence of a bounded zero mode and the growing zero component. With \(s=k^2\), \(B_i=|p_i|^2\), \(d_i=\operatorname{Re}z_i\), the left \(B_i,d_i\) are real analytic in \(s\), \(B_i(0)>0\), and \(\operatorname{Im}z_i=-k/B_i\) by flux. Write \(u+iv=f_+'(X,k)/f_+(X,k)\) for the common right logarithmic derivative. The audited threshold calculation of [sequence.tex](../v1/source/sequence.tex) gives
\[
 u=P(s)+\gamma s^{\ell+1}\log(1/k)+o(s^{\ell+1}\log(1/k)),
 \qquad v^2=O(s^{2\ell+1}),
\]
with \(\gamma>0\) and \(P\) a real polynomial of degree at most \(\ell\). The matching location can be chosen so \(|f_+(X,k)|^2\sim g(X)^2 k^{-2\ell}\) with \(g(X)\ne0\), by the same zero-frequency Darboux normalization.

## Compare the first nonzero left coefficient

Use
\[
 H_i(s,U,V)=B_i(s)((U-d_i(s))^2+V)+s/B_i(s).
\]
The Wronskian identity is \(|W_i|^2=|f_+|^2(H_i(s,u,v^2)+2kv)\). If the analytic pairs \((B_i,d_i)\) coincide, flux recovers identical left Weyl data near zero. Exponential left decay gives analytic Jost data there; identity continuation and the standard [half-line Borg–Marchenko theorem](https://annals.math.princeton.edu/1999/150-03/p07) give identical left potentials. No continuation of measured phaseless ordinates into complex frequency is required.

Otherwise let \(N\) be the first Taylor order where either component differs, and write \(H=s^{-N}(H_1-H_2)\), extended analytically at zero. If \(H(0,u(0),0)=0\), then \(H_U(0,u(0),0)\ne0\). For \(N=0\), simultaneous zeros would give equality of \(B_i y_i^2\) and \(B_i y_i\), with \(y_i=u(0)-d_i(0)\ne0\), implying agreement of both components at zero. For \(N>0\), the two zeros would be \(b y^2-2B y d=0\), \(2b y-2B d=0\), with \(b,d\) the first differences' coefficients and \(B>0,\ y\ne0\), forcing both coefficients zero.

Expand the analytic function \(H\) around \((s,P(s),0)\). Since \(v^2=O(s^{\ell+1})\) even for the monopole, and the square of the \(u-P(s)\) term is of smaller order,
\[
 H(s,u,v^2)=H(s,P(s),0)+H_U(0,u(0),0)\gamma s^{\ell+1}\log(1/k)
                   +o(s^{\ell+1}\log(1/k)).
\]
If the analytic first term has a nonzero coefficient at some \(s^j,\ j\le\ell\), its first such coefficient dominates. Otherwise its constant is zero, so the nonzero logarithmic coefficient dominates. Hence \(H_1-H_2\) starts at a power \(s^{N+j}\), \(0\le j\le\ell\), or at \(s^{N+\ell+1}\log(1/k)\). Finally
\[
 \Gamma_1-\Gamma_2
 =-\frac{\Gamma_1\Gamma_2 |f_+|^2}{4k^2}\,[H_1(s,u,v^2)-H_2(s,u,v^2)].
\]
The prefactor has a nonzero constant times \(k^{2\ell+2}\) asymptotic, proving the theorem. As a finite-order corollary for aligned masses, if the probability difference is \(o(k^{4\ell+4+2R}\log(1/k))\) along any positive sequence tending to zero, then the Taylor coefficients of **both** left functions \(B,d\) agree through order \(R\). These are pair-specific statements, not stable reconstruction in a noise model.

**Verification and prior art.** A fresh cold reader independently audited the real-frequency mass extraction and logarithmic transfer in the exact Schwarzschild case, and reconstructed the power-versus-log comparison including \(\ell=0\). Standard [Hryniv–Mykytyuk](https://ems.press/content/serial-article-files/33792) full-axis factorization is not needed here; [Völkel–Konoplya–Kokkotas](https://arxiv.org/abs/1902.07611) concerns approximate inverse greybody reconstruction, not this exact pairwise flat-data result. The main spectral threshold expansions are imported from the cited draft; internal review is not outside validation. An exact arithmetic script checks the first-coefficient nondegeneracy.
