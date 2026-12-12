# Near-linear count of exceptional prime/multiplier pairs at any fixed Franel depth

For **each** \(q\ge2\), the number of pairs \(a<p\le X\) at which **any** branch has a positive integer root \(m\ge2\) is
\[
                             O_\epsilon(X^{1+\epsilon})
\]
for every \(\epsilon>0\). The constant can be chosen independently of the fixed depth. Thus the formerly unrestricted depth-two case has zero density among prime/multiplier pairs, of which there are asymptotically \(X^2/(2\log X)\). This is a count of **pairs**, not a density-zero assertion for their projection onto the multipliers at depth two. Taking the union over *all* depths is different: the [higher-depth multiplicity theorem](diophantine-sparsity.md) gives \(O(X^{0.719})\) possible \(a\) at \(q\ge3\), hence the combined all-\(q\ge2\) pair count is \(O(X^{1.719})\). We do not claim the near-linear bound for the unrestricted union.

## A sharp universal resonance center

Use the notation of [the depth-two one-exponent theorem](depth-two-one-exponent.md) and [the Diophantine bound](diophantine-sparsity.md): \(U=p^{q-1},\ A=aU,\ n=A-1,\ W=A/m,\ t=k/a,\ G=\cos(\pi/(2m)),\ R=e^{-D(t)},\ \lambda=m\log(R/G)>0\). At any residual root, \(a>301,\ \sqrt p<m<\pi a/(2k),\ 1.5<mt<\pi/2\). Uniformly as \(p\to\infty\),
\[
 F=aU\lambda-\tfrac12\log(aU/m)
  =C_0+O\!\left(\frac1{\sqrt{a p}}+\frac{\log p}{p}\right),
 \qquad C_0=\log\!\left(\sqrt{\pi/2}\cosh(\pi/2)\right).
                                                               \tag{1}
\]
The approximating constant is about 1.145747. There is no assumption that any such roots actually exist.

**Tip and last block.** By (1) of the Diophantine theorem, after division by \(a\),
\[
 |mt-\pi/2|\ll(m/a)(9+\log U)/U+1/m^4\ll (\log p)/p.
\]
Since \(m t^3\ll1/m^2<1/p\), the same holds with \(m\operatorname{atanh}t\) in place of \(mt\). For \(x_U\) the normalized peak and \(c\) the last normalized tip, the exact midpoint estimate (3) of the one-exponent theorem gives
\[
 E=\log(x_U^m R^{mA}/c^m)=\pi/2+O((\log p)/p).
\]
Let \(B_j\) be the positive alternating sum of the \(m\)-th probability powers on that last block, \(J=jU\), and \(\rho=(J/(A-J))^m=e^{-2m\operatorname{atanh}t}\). The \(r\)-step backward ratio divided by \(\rho^r\) is the product over \(s=1,\ldots,r\) of \([(1-s/J)/(1+s/(A-J))]^m\). For \(r<U\) these factors lie in \([0,1]\); their aggregate deficiency is at most \(m(1/J+1/(A-J))r(r+1)/2\), by \(1-z^m\le m(1-z)\) and \(1-\prod z_i\le\sum(1-z_i)\). Since \(\rho<e^{-3}\) and \(J,A-J\) are comparable to \(A\), summing the geometric comparison gives the explicit error
\[
 \left|B_j/c^m-\frac1{1+\rho}\right|
 \le \frac{\rho^U}{1-\rho}
   + m(1/J+1/(A-J))\frac{\rho}{(1-\rho)^3}=O(1/U).
\]
As in the one-exponent proof, the last nonzero outer correction in the transfer has absolute coefficient **four**; the sum of earlier corrections relative to \(c^m\) is \(O(e^{-2m})\) and the child-tip ratio is at most \(e^{-m(p-1)U/(2a)}\). The ordinary child/parent Fourier moment ratio is at most \(G^{ma(P-U)}=O(e^{-c p})\) for \(P=pU\), by \(a/m>1/2\). The signs of those two ordinary moments do not affect a relative error this small. Thus the absolute ordinary parent \(J_U\) satisfies
\[
                J_U/c^m=4/(1+e^{-\pi})+O((\log p)/p).             \tag{2}
\]

**Match the Gaussian *curvature*, on both sides.** In the two primary lifts of [the bisection saddle calculation](no-common-bisection.md), set \(\theta_0=\pi/m\), \(\phi(s)=\log\cos(s/2)\), and on \(\sum_i y_i=0\) let \(B=n\sum_i(\phi(\theta_0+y_i)-\phi(\theta_0)-\phi'(\theta_0)y_i)\) and \(B_0=-n\sum y_i^2/(8G^2)\). On the principal angle domain, both are bounded above by \(B_*=-n\sum y_i^2/8\), since \(\phi''\le-1/4\). Hence on \(\max |y_i|\le1/2\),
\[
  |e^B-e^{B_0}|\le e^{B_*}|B-B_0|,\quad
  |B-B_0|\ll n\sum_i(\theta_0|y_i|^3+|y_i|^4).
\]
The latter is the two-sided Taylor remainder from the same third-derivative bound as in the bisection proof. The Gaussian \(e^{B_*}\) on the hyperplane has coordinate variances at most \(4/n\), so the expected rightmost penalty is \(O(n^{-1/2}+m/n)\). Outside the cube the integrands, extended by zero if necessary for the original principal domain, are bounded by \(e^{B_*}\); the lost relative mass is \(O(m e^{-c n})\). The mass of \(e^{B_0}\) is \(G^{m-1}\) times that of \(e^{B_*}\), bounded below by an absolute positive fraction since \(G^{-m}\le2\). Each of the two primary integrals is therefore its **curvature-corrected** Gaussian main term with relative error \(O(n^{-1/2}+m/n)\). The other odd lifts together contribute relatively \(O(e^{-c n/m})\) by the lift bounds of [811](resonance-third-depth.md): their weights are majorized relative to a main peak by \(\sum_{s\ge1}2e^{-s(s+1)\pi^2 n/(2m)}\).

Multiplying the Gaussian integral by its normalizing constants as in the bisection proof gives
\[
 \frac{J_U}{x_U^m G^{mA}\sqrt W}
 = \sqrt{2\pi}\,G^{-1}\,[1+O(n^{-1/2}+m/n)].
\]
Indeed each lift gives \(G^{mn}(\sqrt{2/(\pi n)})^m\sqrt{\pi n/(2m)}\,G^{m-1}\); Wallis replaces the base by \(x_U\) with relative error \(O(m/n)\), and \(n/A=1-1/A\). This matching curvature is necessary: comparing only against the global curvature on the upper side leaves an avoidable \(O(1/m)\) error. Now \(G^{-1}=1+O(1/m^2)=1+O(1/p)\), \(n^{-1/2}\ll(ap)^{-1/2}\), \(m/n\ll1/p\). Combine this estimate, (2) and \(E\) using
\[
 e^F=\frac{J_U}{x_U^mG^{mA}\sqrt W}\,\frac{e^E}{J_U/c^m}
\]
to get (1).

## Count prime windows without a short-interval prime theorem

Fix \(d=q-1\ge1\), and sum first over \(Y\le p<2Y,\ 1\le a<2Y\). By the Diophantine estimate
\[
 0<\pi a/2-km\ll m(9+\log(p^d))/p^d+a/m^4\ll\log Y,
\]
since \(m<2a<4Y,\ m^2>p\), uniformly in \(d\). For each \(a\), the possible **integers** \(km\) lie in one interval containing \(O(\log Y)\) numbers of size \(O(Y)\); each has \(O_\epsilon(Y^\epsilon)\) positive divisors. Thus the total number of \((k,m)\) profiles per \(a\) is \(O_\epsilon(Y^\epsilon)\), absorbing the logarithm via an arbitrarily smaller divisor exponent.

For such a fixed \(a,k,m,d\), the rate \(\gamma=a\lambda\) is fixed and positive. As a function of a real \(z\) in \([Y,2Y]\),
\[
 f(z)=\gamma z^d-\tfrac12\log(a z^d/m),\quad
 f'(z)=\frac d z\left[f(z)+\tfrac12\log(a z^d/m)-\tfrac12\right].
\]
All candidate primes have \(|f(z)-C_0|\ll (aY)^{-1/2}+(\log Y)/Y\). At points in this band \(f'(z)\gg(\log Y)/Y\), uniformly in \(d\): \(a/m>1/2\), and \(z^d\ge Y\). Its intersection with \([Y,2Y]\) is an interval (or empty), since \(f'\) changes sign at most once, from negative to positive, and is positive throughout the band. The band's length is consequently
\[
 O\!\left(1+\frac{\sqrt{Y/a}}{\log Y}\right).
\]
This bounds the number of **integers** in it too, with an absolute constant; one does not need a uniform prime theorem at subunit scales. Summing over \(a\le2Y\) uses \(\sum_{a\le2Y}a^{-1/2}=O(\sqrt Y)\), yielding \(O_\epsilon(Y^{1+\epsilon})\). Dyadic summation finishes the proof. We used no lower bound on \(a/Y\) and no independence assumption. This does not exclude particular surviving pairs or classify depth-one roots.

[Exact geometric-block regression](verify-pair-sparsity.cjs) / [output](pair-sparsity.out).