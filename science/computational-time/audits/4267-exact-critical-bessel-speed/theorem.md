# The exact inverse-square crossover for branching selection

## Theorem

Consider the \(N\)-particle branching-selection walk of [4266](../4266-heavy-family-speed/theorem.md). Each parent produces an independent copy of a finite nonempty displacement family \((X_i)_{i=1}^J\); within-family dependence is arbitrary. Assume \(1<\mathbb EJ<\infty\), the displacement log-Laplace function is finite near a positive boundary tilt \(\theta\), and the negative part of the best child displacement has finite second moment. Use \(v,Y,B,Q\) as in 4266: \(Y_i=\theta(v-X_i)\), \(B=\sum_i e^{-Y_i}\), and \(Q(G)=\mathbb E\sum_i e^{-Y_i}G(\mathrm{family},i)\). In particular \(QY=0\), \(Q\) has a two-sided exponential moment in \(Y\), and we assume \(D=QY^2/2>0\).

If \(F(t)=Q(\log B>t)\sim c/t^2\) for \(c>0\), then, writing \(v_N\) for the selected speed,
\[
 \lim_{N\to\infty}(\log N)^2\,\theta(v-v_N)
 =\Lambda(c)
 =D\, j_{\sqrt{1/4+c/D},\,1}^{\,2}.
\]
Here \(j_{\nu,1}\) is the first positive zero of \(J_\nu\), and \(\Lambda(c)\) is the lowest Dirichlet energy
\[
 \inf_{\substack{g\in H^1_0(0,1)\\ \int_0^1g^2=1}}
 \int_0^1 \left(D|g'|^2+\frac{c}{s^2}g^2\right)\,ds .
\]
The two inequalities arise from different offspring cuts. A position-dependent deterministic population profile provides one direction. In the other, the nonlinear probability that a single family reaches a profile is bounded by one even for families with arbitrarily many children. The two limits have reflected inverse-square potentials, so their lowest energies coincide.

This closes the critical regime left between the bounds in 4266. The negligible-tail regime is the classical coefficient \(D\pi^2\) (Mallein's sufficiency, credited in [4259](../4259-leading-law-tail-criterion/theorem.md)); the dominant regularly varying regime \(t^2F(t)\to\infty\) is \(\theta(v-v_N)\sim F(\log N)\) by 4266. The present theorem assumes the specified tail equivalent; it does not give a next-order speed term.

## 1. A variable offspring cap gives the upper deficit bound

Fix \(0<\alpha<1\) and \(\epsilon>0\). Put \(L=\log N\), \(h=L^{-5}\), \(w=h\lfloor\alpha L/h\rfloor\), \(\ell=w/\alpha\), and \(M=C\log L\) so that \(Q(|Y|>M)=o(L^{-10})\). Use nodes \(x_i=ih\in(0,w)\). At source \(x_i\) retain only families with \(\log B\le T_i=L-x_i-2M-100\log L\) and marks with \(|Y|\le M\). Relative to a new strip origin translated by \(-a\), the actual centered jump \(-Y\) is rounded down to \(Z=h\lfloor(a-Y)/h\rfloor\).

For target \(x_j\) use the comparison counting measure \(\mu_j\) obtained by imposing the single cutoff \(T_j-M-1\) and the same jump filter. A contributing source must have \(|x_i-x_j|\le M+1\) for large \(N\), so its actual cap is no smaller than the comparison cap. Conversely the contribution from each parent to target \(j\) is bounded by \(U_j=\lceil\exp(L-x_j-99\log L)\rceil\), since the source cap bounds its total count by \(\exp(T_i+M)\). Both facts follow from the support of \(Z\) and \(\sum_i e^{-Y_i}=B\).

Let \(s=x_j/\ell\), \(V(s)=(c+\epsilon)/(1-s)^2\) on \([0,\alpha]\). The marked lost mass \(q_j\) under the comparison cut is at most \(V(s)/L^2\) uniformly for sufficiently large \(L\): its mass cutoff is \((1-s)L+O(\log L)\) and uniformly at least a positive multiple of \(L\). The jump filter is negligible. Uniformly, lost absolute marked moments of orders \(r=1,2\) are \(O(L^{-2}\log^r L)\), by splitting at a sufficiently large multiple of \(\log L\) and using the exponential moment on the tail.

Take the lowest Dirichlet eigenvalue \(\lambda\) of \(-D\partial_s^2+V\) on \([0,\alpha]\) and a positive eigenfunction \(g\). The smooth ODE and uniqueness give \(g'(0)>0\), \(g'(\alpha)<0\). Let
\[
 a=(\lambda+\epsilon)/L^2,\qquad
 \phi(s)=g(s)-A(\log L/L)s(\alpha-s)
\]
for fixed sufficiently large \(A\). Extend \(g\) smoothly a little past the endpoints. For large \(L\), \(\phi\) is positive inside, uniformly bounded below there by a positive constant times the distance to the endpoints, and nonpositive on each accessed outside sliver of width \((M+1)/\ell\). Its derivatives through order three are uniformly bounded; the bound can be chosen independent of fixed \(A\) once \(L\) is large enough.

Use \(p_i=e^{-x_i}\phi(x_i/\ell)\) on the nodes and zero outside. The comparison convolution at \(x_j\), after division by \(e^{-x_j}\), is bounded below by
\[
 \int e^Z \phi(s-Z/\ell)\,\mu_j(dZ).
\]
Clipping outside increases the convolution because the accessed exterior extension is nonpositive. Under the weighted measure \(e^Z\mu_j(dZ)\), the mass is \(1+a-q_j+O(h+L^{-4})\) by \(Z=a-Y+O(h)\). The first \(Z\)-moment is \(O(L^{-2}\log L+h)\), the second is \(2D+O(L^{-2}\log^2 L+h)\), and the third absolute moment is bounded. These follow from \(QY=0\), the lost moment bounds, and \(e^{Z+Y}=e^{a+O(h)}\). Taylor expansion gives the lower estimate
\[
 \phi(s)+L^{-2}\big[(\lambda+\epsilon-V)\phi+D\phi''\big]
       -O(\log L/L^3).
\]
The bracket is \(\epsilon g + A(\log L/L)[(\lambda+\epsilon-V)\xi+D\xi'']\) with \(\xi=-s(\alpha-s)\). The coefficient of \(A\) is \(2D>0\) at both endpoints and stays \(\ge D\) on fixed endpoint neighborhoods. Choosing \(A\) large absorbs the absolute Taylor error there. In the remaining compact interior use half the strictly positive \(\epsilon g\) margin to absorb the vanishing errors. Thus the convolution is at least \((1+\epsilon/(2L^2))p_j\) everywhere after restoring the exponential factor, as \(\phi\le g\).

Set \(n_i=\lfloor Np_i/\sum p_i\rfloor\), so the virtual profile includes at most \(N\) particles. From \(\sum p_i=O(1/h)\) and the linear endpoint bound, \(n_j\ge C_0 N e^{-x_j}h^2/L-1\). In particular \(n_j/U_j\ge L^{80}\) for large \(L\), uniformly in \(j\). In comparing means, first use the common law \(\mu_j\) at the target, then the floor error costs at most \(\mathbb EJ\) since distinct source nodes use distinct jump sizes. The actual mean exceeds \(n_j\) by a positive constant times \(n_j/L^2\). Independent parent contributions bounded by \(U_j\) therefore give total failure probability \(o(N^{-b})\) for each fixed \(b>0\), by the multiplicative lower-tail bound in 4266 and a union bound over nodes. The matched-parent reset and rank domination of 4266 apply without change, including its conditional Cauchy–Schwarz loss estimate. They give \(\theta(v-v_N)\le a+o(L^{-2})\).

Send \(\epsilon\downarrow0\), using the Rayleigh formula and uniform convergence of the bounded potentials on fixed \([0,\alpha]\). Then send \(\alpha\uparrow1\). Extending trial functions by zero yields decreasing lowest energies; compactly supported smooth tests on \((0,1)\) show their limit is the lowest energy with potential \(c/(1-s)^2\). Compactly supported smooth tests suffice by density in \(H^1_0\) and the one-dimensional Hardy bound \(\int_0^1 g^2/(1-s)^2\le4\int_0^1 |g'|^2\), which follows by integration by parts and Cauchy–Schwarz for compactly supported tests, then by approximation. Reflection gives \(\limsup L^2\theta(v-v_N)\le\Lambda(c)\).

## 2. A nonlinear family estimate gives the lower deficit bound

Fix \(\delta>0\) and \(0<\eta<c\). On \([0,1]\), use the regular potential \(V(s)=(c-\eta)/(s+\delta)^2\), its lowest Dirichlet eigenvalue \(\lambda\), and a positive lowest eigenfunction \(g\). Fix \(0<\epsilon<\lambda\). Using \(L,M\) as above, choose
\[
 w=L+10\log L,\quad P=2M+2,\quad W=w+2P,\quad
 s(x)=(x+P)/W,\quad a=(\lambda-\epsilon)/W^2.
\]
Let \(u(s)=g(s)+A(\log W/W)s(1-s)\) for a fixed sufficiently large \(A\), and put
\[
 f(x)=\begin{cases}
    1 & x<0,\\
    e^{-x}u(s(x))/u(s(0)) & 0\le x\le w,\\
    0 & x>w.
 \end{cases}
\]
For large \(N\), \(u\) is bounded above and below by positive multiples of distance to the endpoints and has uniformly bounded first three derivatives. Thus \(e^{-x}u(s(x))\) is decreasing on the extended accessible interval \([-M-1,w+M+1]\), because the logarithmic derivative is \(-1+u'(s(x))/(Wu(s(x)))<0\) there. In particular \(0\le f\le1\). On that interval clipping outside \([0,w]\) only decreases the profile relative to the smooth extension; globally \(f(x)\le C(W/P)e^{-x}\).

Use the operator
\[
 {\cal T} f(x)=\mathbb E\big[1-\prod_{i=1}^J(1-f(x+Y_i-a))\big].
\]
At \(x\in[0,w]\), split original families at \(t=x+\delta W\). Families with \(\log B>t\) contribute at most their probability, since the product expression lies in \([0,1]\). Under multiplication by \(e^x u(s(0))\), this contribution is at most
\[
 e^x u(s(0))\,e^{-t}F(t)=u(s(0))e^{-\delta W}F(t).
\]
For the other families use the sum bound on the product expression. The scaled cost from \(|Y|>M\) is \(O(Q(|Y|>M))\) by the global exponential envelope. For the remaining marks compare with the padded continuation and reweight to obtain the scaled upper bound
\[
 e^a Q\big[u(s(x)+(Y-a)/W);\ \log B\le t,\ |Y|\le M\big]
 +O(Q(|Y|>M)+e^{-\delta W}).
\]
Uniformly \(q_x=F(t)=O(W^{-2})\) and \(q_x\ge V(s(x))/W^2\): \(t=(s(x)+\delta)W-P\le(s(x)+\delta)W\) and tends uniformly to infinity. The same exponential splitting gives lost marked moments \(O(W^{-2}\log^r W)\) for \(r=1,2\). Now Taylor expansion, with \(QY=0\) and bounded third moment, gives the upper estimate
\[
 u(s)+W^{-2}\big[(\lambda-\epsilon-V)u+D u''\big]+O(\log W/W^3).
\]
The bracket is \(-\epsilon g+A(\log W/W)[(\lambda-\epsilon-V)\zeta-2D]\), where \(\zeta=s(1-s)\). Its correction coefficient is \(-2D\) at both endpoints. Choose \(A\) large enough to absorb the absolute error near the endpoints, and use \(-\epsilon g\) away from them. The Taylor error constant can be chosen independently of fixed \(A\) once \(A\log W/W\le1\). Consequently \({\cal T}f\le f\) on \([0,w]\), and to its left this is automatic. To its right the global envelope gives \({\cal T}f(x)\le C(W/P)e^{-x+a}\) by the sum bound and \(\mathbb EB=1\).

For scaled positions \(z_i\) in the frame translating at \(\theta v-a\) per step, use the integrated functional of [4259](../4259-leading-law-tail-criterion/theorem.md),
\[
 {\cal A}(z)=\int_{\mathbb R}\left[1-\prod_i(1-f(t-z_i))-\mathbf 1_{\{t<0\}}\right]dt .
\]
It is between \(\max z_i\) and \(\max z_i+w\). By independence of different parents, the one-generation product replaces each \(f\) by \({\cal T}f\). Selection can only decrease the integrand. Telescoping the change in the product over parents bounds the conditional expected increment by
\(N\int({\cal T}f-f)_+ = O(N(W/P)e^{-w})=o(L^{-2})\).
The established mean speed convergence for fixed \(N\) therefore yields \(\theta(v-v_N)\ge a-o(L^{-2})\), with \(W/L\to1\).

Let \(\epsilon\downarrow0\). As \(\delta,\eta\downarrow0\) along decreasing positive sequences, the regular potentials increase to \(c/s^2\). Their lowest energies are bounded above by \(\Lambda(c)\); normalized minimizing eigenfunctions are bounded in \(H^1_0(0,1)\). Compactness in \(L^2\), weak lower semicontinuity and Fatou for the nonnegative potential terms show that the limit of the energies is \(\Lambda(c)\). This proves the matching lower bound.

## A bounded-jump example

Let \(R\) be a probability law on positive integers, with mass at some \(j>1\), satisfying \(R(\log J>t)\sim c/t^2\). Such a law can be obtained by giving \(\log J\) this tail up to rounding, starting above any fixed large cutoff. Put \(m=(\mathbb E_R[1/J])^{-1}\), and let the original offspring count have law \(\mathbb P(J=j)=mR(j)/j\). Independently, choose \(Y\in\{-b,b\}\) with probabilities \(e^y/(2m)\) for values \(y\), where \(\cosh b=m\), and give all children the same displacement \(X=-Y\). Then \(\theta=1\), \(v=0\), the marked law of \(J\) is \(R\), the marked \(Y\) is a symmetric sign times \(b\), and \(B=Je^{-Y}\). Its marked log-mass tail is the required one, while all jumps are bounded. Thus the change from the classical coefficient can arise from family size alone, without heavy jumps.

## 3. Identification and audit

For \(\nu=\sqrt{1/4+c/D}\), set \(f_*(s)=\sqrt{s}\,J_\nu(j_{\nu,1}s)\). [Bessel's equation and its small-argument behavior](https://dlmf.nist.gov/10.2), with [the standard first-zero convention](https://dlmf.nist.gov/10.21), give \(-Df_*''+(c/s^2)f_*=Dj_{\nu,1}^2 f_*\), finite energy, zero endpoint values and positivity in \((0,1)\). Integration by parts on compactly supported tests gives the ground-state identity \(E[g]-Dj_{\nu,1}^2\|g\|_2^2=D\int f_*^2|(g/f_*)'|^2\ge0\). Density gives the lower variational bound, and \(f_*\) itself, or smooth endpoint cutoffs of it, attains the matching Rayleigh value.

Separate cold audits reconstructed the two speed inequalities, including endpoint corrections, the matched-parent renewal, the orientation of the product functional, and the singular variational limits. This is an analytical model theorem, not numerical evidence or external peer review. Prior-art check December 21, 2026: [Bérard–Gouéré, arXiv:0811.2782v3](https://arxiv.org/abs/0811.2782) for rank coupling; [Mallein, arXiv:1503.03762v2](https://arxiv.org/abs/1503.03762) for the negligible-family-tail regime. Our targeted check did not locate this critical family-mass coefficient; no priority assertion.
