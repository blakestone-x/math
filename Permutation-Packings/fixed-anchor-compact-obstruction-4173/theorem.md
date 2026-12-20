# The natural fixed-anchor compact normalization is not a moment sequence

**Theorem.** Fix an integer gap \(c\ge2\), an interval \(u<v\), and a continuous, nonconstant positive concave function \(V\) on \([u,v]\). Put \(f=V^c\) and \(D=v-u\). Let \(x_0=u,x_{n+1}=v\), with the \(n\) interior anchors integrated in increasing order, and define
\[
I_n=\int_{u<x_1<\cdots<x_n<v}
\prod_{i=0}^n\frac{(x_{i+1}-x_i)^{c-1}}{(c-1)!}
\prod_{i=1}^n f(x_i)\,dx_i,\qquad
C_n=\frac{(cn+c-1)!}{D^{c-1}} I_n .
\]
Then \(C_0=1\), but \((C_n)\) is not a Stieltjes moment sequence. In fact, adjacent order-two Hankel log-convexity fails at some finite order. This applies on every strict interior interval to the genuine weights \(x(1-x)^2\) for length-seven gap three and \(x(1-x)\) for length-seven gap four (multiplying the weight by a fixed positive constant only rescales the nth moment by its nth power). For \(a+b\le c\), \(V=x^{a/c}(1-x)^{b/c}\) is concave by the weighted geometric mean of the three affine positive inputs \(x,1-x,1\).

**Proof.** Set \(\tau(x)=\int_u^x V(z)\,dz\), \(L=\tau(v)\), \(U=L^c\). Positive concavity implies log-concavity, so
\[
\tau(y)-\tau(x)\ \ge\ (y-x)\sqrt{V(x)V(y)}.
\]
Indeed after rescaling the interval to \([0,1]\), the integrand is at least \(V(x)^{1-s}V(y)^s\), whose average is at least its geometric mean by Jensen. Under the change of variables \(\tau_i=\tau(x_i)\), the weight \(f(x_i)\,dx_i\) gives \(V(x_i)^{c-1}d\tau_i\). Applying the gap inequality to its two adjacent factors cancels this weight. The remaining boundary factor is \((V(u)V(v))^{-(c-1)/2}\). The Dirichlet integral over the ordered transformed positions (the \(n+1\) consecutive gaps between 0 and \(L\)) gives
\[
C_n\le A U^n,\qquad A=\left(\frac{L}{D\sqrt{V(u)V(v)}}\right)^{c-1}.
\]
Any representing probability measure on \([0,\infty)\) must therefore have support in \([0,U]\): a positive mass strictly beyond \(U\) would contradict the bound at large \(n\).

Yet the single insertion gives exactly \(C_1=D^c\mathbb E[V(u+DZ)^c]\) for \(Z\sim\operatorname{Beta}(c,c)\). For any concave function \(h\), \(\mathbb E h(Z)\ge\int_0^1h(s)\,ds\). Indeed replace \(h(s)\) by its symmetric average \((h(s)+h(1-s))/2\), increasing on \([0,1/2]\); the beta density is likewise increasing there and crosses the uniform density once, so the expectation is no smaller. Strict Jensen for the \(c\)-th power and the nonconstant \(V\) now yield \(C_1>D^c(\int_0^1 V(u+Ds)ds)^c=U\), impossible for that support. If \(C_n^2\le C_{n-1}C_{n+1}\) were true for every \(1\le n<N\), then \(C_N\ge C_1^N\). Taking any integer \(N>\log A/\log(C_1/U)\) contradicts the upper bound and locates a finite adjacent-minor failure before \(N\).

**Sharper exponential-scale identity.** Write \(\tau_i-\tau_{i-1}=d_i\) and \(R(x,y)=(y-x)\sqrt{V(x)V(y)}/(\tau(y)-\tau(x))\le1\). Then \(C_n/(A U^n)\) is the expectation of the product of the \(n+1\) consecutive \(R^{c-1}\) under \((d_i/L)\sim\operatorname{Dirichlet}(c,\ldots,c)\). If \(V\) is positive \(C^2\) on the interval, \(-\log R(x,y)\le K(y-x)^2\le K'(\tau(y)-\tau(x))^2\), by linear interpolation of \(\log V\) (uniform quadratic remainder) and the bounded second derivative of the log integral of the exponential of that linear interpolation on a unit interval. More explicitly that log integral, centered by the average of the two endpoint logs, is \(\log\int_{-1/2}^{1/2}e^{hr}dr\), which is bounded by \(h^2/8\) using its second derivative, a variance at most \(1/4\). Consequently \(C_n=A U^n(1-O_V(1/n))\), since \(\mathbb E\sum d_i^2=L^2(c+1)/(c(n+1)+1)\) and \(1-e^{-x}\le x\). Only the upper bound is needed for failure; no priority claim for the prefactor.

**Source and exact scope.** This \(I_n/I_0\), up to interval affine normalization and geometric rescaling, is the fixed-boundary \(G_n\) in [Davis's from-zero paper, equations (3)–(4)](https://itsdavis.com/solved-conjectures/results/blitvic-kammoun-steingrimsson-overlap-one/from-zero/). Its [kernel note](https://itsdavis.com/solved-conjectures/results/blitvic-kammoun-steingrimsson-overlap-one/kernel/) proves log-concavity of the *unscaled* \(G_n\) and exponential coefficient growth, not Stieltjes positivity of the compact-factorial scale above. The raw counts have the larger factorial, e.g. \((6n+7)!\) for length seven. Also Davis's positive compact third-order transfer uses the \((3n+1)!\) normalization of an integral with both first and last effective anchors variable in the interval; its integrand carries endpoint \(f\)-weights. Neither that transfer nor the repo's finite compact laws after integrating outside anchors is contradicted. For the case with variable effective anchors see also [Davis, overlap one through length six, §2](https://itsdavis.com/solved-conjectures/results/blitvic-kammoun-steingrimsson-overlap-one/six/). This only rules out the direct attempt to condition on both endpoints and prove a positive compact law for this particular factorial scale before averaging. Proof-first checks: [BKS Part II, Conjecture 10.6](https://arxiv.org/html/2611.12829v1), Davis's through-six, kernel, and long-pattern claims, and public repo batches 4167–4168. No equivalent fixed-anchor failure was located in the checked statements; no priority or all-orders original-moment claim.


## Short intervals: every fixed adjacent Hankel determinant has the wrong sign

For smooth positive \(V\), fix an interior point \(u\) with \(g'(u)^2-2g''(u)>0\), where \(g=\log V\). This condition holds at every \(0<u<1\) for either physical length-seven weight. Let the right endpoint \(v=u+D\) approach \(u\) from above. For each fixed index \(n\ge1\), the adjacent determinant \(C_{n-1}C_{n+1}-C_n^2\) is strictly negative for all sufficiently small \(D>0\). Therefore for any finite number of indices one can make all those Hankel tests fail simultaneously on a genuine physical interior interval.

For a gap \(x<y\) with transformed length \(d=\tau(y)-\tau(x)\), expand with \(h=\log((\tau^{-1})')\). The ratio \(R(x,y)\) is the average of \(e^h\) on the transformed subinterval divided by the geometric mean of its endpoint values. Taylor at the transformed midpoint gives
\[
\log R=-\lambda d^2+O(Dd^2),\qquad
\lambda=\frac{g'(u)^2-2g''(u)}{24\,V(u)^2}.
\]
Indeed the log of the average equals the midpoint value of \(h\) plus \((h''+h'^2)d^2/24+O(d^3)\), while the average of endpoint \(h\) values adds \(h''d^2/8+O(d^3)\). Use \(h'^2-2h''=(2g''-g'^2)/V^2\), and derivatives within \(O(D)\) of their values at \(u\), say for \(V\) positive \(C^3\). Summing gaps and using Dirichlet second moments in the preceding identity, including expansion of the product once (quadratic error \(O(D^4)\)), gives
\[
\log C_n=n\log U+\log A-\frac{\kappa D^2}{c(n+1)+1}+O_n(D^3),\qquad
\kappa=\frac{(c^2-1)(g'(u)^2-2g''(u))}{24}>0.
\]
In \(\log(C_{n-1}C_{n+1}/C_n^2)\) the first two terms cancel. The second difference of \(1/b_n\), \(b_n=c(n+1)+1\), is \(2c^2/[b_n(b_n^2-c^2)]>0\), so the remaining leading term is strictly negative.

**Constant case and verification.** If V is constant, the distortion equals one and C_n=U^n, so the same compact normalization gives the point mass at U. Continuity excludes a function differing from a constant only at endpoints. Internal cold review checked the beta and Dirichlet constants, support bound, finite minor failure, and distinctions from fixed-boundary positive results with a different factorial. No external peer review is claimed.
