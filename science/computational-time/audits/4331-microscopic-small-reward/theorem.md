# Exact small-reward expansion for the microscopic breakout amplitudes

Use the two [4311 offspring families](../4311-finite-height-boundary-barrier/theorem.md). Let \(\mathscr D_i=\lim_t\sum_{|v|=t}(-X_v)2^{X_v}\) be the unrestricted integer-displacement derivative limit from the [real-entrance comparison](../4327-seeded-breakouts-and-two-level-laws/theorem.md). Here \(\mathscr D_i\) is a random variable and is **not** the deterministic terminal-exceedance constant \(D_i\) of 4324. Write \(\phi_i(s)=\mathbb E e^{-s\mathscr D_i}\). Conditional on a deterministic reference scale, define \(q\)-entrant microscopic log reward \(J_{i,q}(s)=\mathbb E\log(1+s\sum_{j=1}^q\mathscr D_{i,j})\), for fixed integer \(q\ge1\) and independent copies.

**Theorem.** There exist continuous one-periodic functions \(\beta_i\) and \(\gamma_i\) such that, as \(s\downarrow0\) and with \(\theta=\log_2(1/s)\),
\[
\begin{aligned}
1-\phi_i(s)&=s\theta+s\beta_i(\theta)
                   +O(s^2(1+\theta)^2),\\
J_{i,q}(s)&=q s\theta+q s\gamma_i(\theta)
                   +O_q(s^2(1+\theta)^2),\\
\gamma_i(\theta)&=\int_0^\infty e^{-v}
       [\beta_i(\theta-\log_2v)-\log_2v]\,dv .
\end{aligned}
\]
The differences \(\beta_A-\beta_B\) and \(\gamma_A-\gamma_B\) are uniformly bounded below by a strictly positive constant. The functions need not be proved nonconstant. Both equations compare the independent microscopic limits at matching input scale and fixed shared \(q\), not actual selected speed or model-specific reference clouds at entrance.

## Initial tail and bounded remainder

Let \(B_{i,r}=2^rY_\infty^i(r)\) denote the half-line derivative limit with upper kill at integer \(r\), scaled in the original integer frame. The previous constructions give \(B_{i,r}\uparrow\mathscr D_i\) on the same full forest, with equality on the event of no unrestricted hit of \(r\). They give \(\mathbb E B_{i,r}=r\) and \(\mathbb E B_{i,r}^2\le r^2+C2^r\). For clarity, the variance bound follows by the expected full tilted visit count \(G(r,z)=2\min(r,z)\le2z\) at each distance \(z\), multiplied by \(2^{z-r}\) to return to the branching counts and then by \(4^r\) for conversion to original coordinates. The per-parent offspring harmonic-weight variance is at most \(C4^{-z}(z+1)^2\); the resulting series is bounded by \(C2^r\sum_z2^{-z}(z+1)^2 z\). Critical additive mass gives unrestricted hit probability at most \(2^{-r}\).

In particular, \(\Pr(\mathscr D_i>x)\le 2^{-r}+(r^2+C2^r)/x^2=O(1/x)\) for \(r=\lfloor\log_2 x\rfloor\), \(x\) large. One also has the reverse \(\Pr(\mathscr D_i>x)\ge c/x\). Indeed choose \(d_0>0\) with independent child derivative limit above \(d_0\) with positive probability and take \(r=\lceil\log_2(x/d_0)\rceil\). The chance of a first unrestricted hit is \((C_i+o(1))2^{-r}\). At the generation of such a hit, the full derivative decomposition implies the total future limit is at least \(2^r\) times that first hit's independent future limit. This decomposition holds simultaneously at all finite generations by the branch decomposition and vanishing full additive martingales in every individual subtree, so may be used at the random hit generation. This gives the lower tail. Only the upper estimates and nonzero derivative law are needed for the expansion.

For \(s\) small choose \(r=\lfloor\theta\rfloor\). Using \(1-e^{-x}\ge x-x^2/2\) and monotonicity \(B_{i,r}\le\mathscr D_i\), we obtain
\[
1-\phi_i(s)\ge sr-\frac{s^2}2(r^2+C2^r).
\]
On no hit of \(r\), \(B_{i,r}=\mathscr D_i\); consequently \(1-\phi_i(s)\le sr+2^{-r}\). Both bounds imply
\[
h_i(s):=\frac{1-\phi_i(s)}s-\log_2(1/s)=O(1)
\]
as \(s\downarrow0\). On compact subintervals of positive \(s\) this is continuous and bounded. For \(s\ge1\), the elementary bound \(|h_i(s)|\le 1/s+\log_2s\) suffices. In particular \(g(s)=(\phi_B(s)-\phi_A(s))/s=h_A(s)-h_B(s)\) is bounded globally: near zero by the bounded remainders, and for \(s\ge1\) already by \(|\phi_B-\phi_A|/s\le 1/s\).

## Dyadic phase and positive separation

Let \(p_i=1-\phi_i\). In each law the fixed-point branching recursion gives its child-union estimate in the form
\[
 p_i(s)=\tfrac14 p_i(2s)+p_i(s/2)-e_i(s),
 \qquad 0\le e_i(s)\le Cs^2(1+\log_2(1/s))^2
\]
for small \(s>0\). The linear coefficients are the mean bright and dark counts. The error bound follows from the pair-product bound for a union of at most eight independent child failures, each of size \(O(s(1+\log_2(1/s)))\) by the preceding remainder bound. The affine function \(\log_2(1/s)\) is harmonic on the dyadic chain, so after dividing by \(s\) the same recursion holds for \(h_i\) with coefficients \(1/2,1/2\) and error \(e_i(s)/s\).

Write \(s=2^{-n-z}\), \(z\in[0,1]\). Abbreviate \(h_{i,n}(z)=h_i(2^{-n-z})\). Thus the absolute second differences of \(h_{i,n}\) are bounded by \(C(1+n)^2 2^{-n}\), uniformly in \(z\). First differences then converge uniformly as \(n\to\infty\) by summability; because each sequence \(h_{i,n}(z)\) is bounded, its limiting first difference is zero. Therefore its first-difference tail is bounded by \(\sum_{\ell\ge n}C(1+\ell)^2 2^{-\ell}\). Summing a second time gives uniform convergence \(h_{i,n}(z)\to\beta_i(z)\) and uniform error \(O((1+n)^2 2^{-n})\). Each \(h_{i,n}\) is continuous in \(z\), and \(h_{i,n}(1)=h_{i,n+1}(0)\), so the limiting function is continuous on the phase circle. This proves the first expansion with its claimed uniform error.

For strict positivity of \(\beta_A-\beta_B\), the 4311 generating-operator order and its fixed-point application give \(\phi_B(s)-\phi_A(s)>0\) for every \(s>0\); strictness comes from nonconstant law B and the exact generating square gap \((\phi_B(2s)-\phi_B(s/2)^4)^2/56>0\). Compare law A's generating operator at the B inputs versus the A inputs, then add the nonnegative square operator gap at B inputs. Each partial derivative of that generating operator, throughout the line segment between the input pairs, is at least its corresponding mean child count times \(1-C s(1+\log_2(1/s))\), because it is a sum of products of up to seven other Laplace inputs, each at least \(1-C's(1+\log_2(1/s))\). Dividing by \(s\) gives, for \(g_n(z)=g(2^{-n-z})\),
\[
 g_n(z)\ge(1-\epsilon_n)\,(g_{n-1}(z)+g_{n+1}(z))/2,\qquad
 0\le \epsilon_n\le C(1+n)2^{-n}
\]
at all sufficiently large integer \(n\), uniformly in \(z\). Start a simple symmetric walk at \(n>B\), stop on hitting \(B\), and iterate the inequality up to finite horizons. Since \(g_n\ge0\) and the walk hits \(B\) a.s., keeping only paths already stopped and passing to the limit gives \(g_n(z)\ge g_B(z)\,\mathbb E_n\prod_{\ell<\tau_B}(1-\epsilon_{S_\ell})\). The killed half-line Green bound at level \(j>B\) is at most \(2(j-B)\), uniformly in the start. The product lower bound \( \prod (1-u)\ge1-\sum u \) shows this expectation is at least \(1-\sum_{j>B}2(j-B)\epsilon_j\ge1/2\) for large fixed \(B\). As \(g_B\) is continuous and strictly positive on \([0,1]\), it has a positive minimum there. Taking \(n\to\infty\) gives the desired uniform lower bound on \(\beta_A-\beta_B\).

## Integrating to log reward, and fixed \(q\)

Use the nonnegative integral \(\log(1+x)=\int_0^\infty e^{-v}(1-e^{-vx})\,dv/v\), and independence to replace \(e^{-vx}\) by \(\phi_i(sv)^q\) in expectation. For \(sv\) in a fixed small interval, the elementary expansion \(1-\phi_i(sv)^q=q(1-\phi_i(sv))+O_q((1-\phi_i(sv))^2)\) and the first theorem expansion yield integrand
\[
q s e^{-v}[\theta+\beta_i(\theta-\log_2v)-\log_2v]
+O_q(s^2e^{-v}v[1+\theta+|\log_2v|]^2).
\]
The error integrates to \(O_q(s^2(1+\theta)^2)\) since \(\int_0^\infty e^{-v}v(1+|\log v|)^2\,dv<\infty\). On the omitted region \(sv\) beyond a fixed small constant, the actual integrand is bounded by \(e^{-v}/v\), while the displayed first-order terms there also have exponentially small tails by boundedness of \(\beta_i\). This gives the second expansion. The convolution defining \(\gamma_i\) is finite and continuous periodic by boundedness and continuity of \(\beta_i\) and integrability of \(\log v\) against the unit exponential density. Its difference is uniformly positive because the exponential density integrates to one and \(\beta_A-\beta_B\) is uniformly positive.

This distinguishes the order-\(s\) microscopic rewards without assuming nonlattice smoothing or analytically identifying the periodic functions. No inference to the actual selected long-run correction is made.

**Prior work and audit.** [Buraczewski–Iksanov–Mallein, Theorem 6.5 and Remarks 6.7 and 6.9](https://arxiv.org/abs/2002.05215) study derivative-martingale Laplace asymptotics, including an arithmetic periodic remainder relative to a renewal function. The integer displacement normalization here differs from the physical one by a factor of log 2. The claims here are the explicit error bound for the two laws, the corresponding logarithmic-kernel expansion, and the strict uniform separation at their common phase. No claim that the phase functions are nonconstant, or that arithmetic periodicity is new. The dyadic summation, positivity estimate, and log integral passed independent internal audit.
