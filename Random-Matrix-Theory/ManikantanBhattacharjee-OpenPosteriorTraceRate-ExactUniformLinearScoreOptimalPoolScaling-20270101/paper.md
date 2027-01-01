# The sharp time-uniform posterior-trace rate for adaptive Gaussian linear-score bandits

Blake Stone — January 1, 2027

## Abstract

Manikantan and Bhattacharjee explicitly leave open whether the normalized posterior trace converges to its Marchenko–Pastur prediction at rate \(d^{-1}\) for every linear-score policy with a fixed Gaussian candidate pool (arXiv:2609.30321v2, Section 8, Figure 3 discussion). We prove the uniform expected supremum bound \(C/d\) on every bounded proportional time interval, simultaneously on compact positive intervals of the resolvent parameter. In fact the bound is \(C\min\{1,(1+\log K)/d\}\) for any pool size \(K\), and this growing-pool scale is sharp for \(K\to\infty\): a policy selecting along the current Gram matrix kernel attains the matching error at any fixed proportional time less than one. The proof uses a rank-one resolvent drift, deterministic backward characteristics, and a one-dimensional Sobolev martingale estimate to avoid a logarithmic penalty from a time grid. It permits arbitrary reward feedback and random predictable directions. This resolves the stated posterior-trace question, without asserting the same rate for arbitrary direction-and-norm policies or for anisotropic observables.

## 1. Source model and theorem

Use Definitions 4.1 and 4.4 of [1]: for integer \(d,K\geq1\), round \(t\) has \(K\) independent \(N(0,I_d/d)\) candidate vectors, independent of the past \(\mathcal F_{t-1}\). A fresh independent policy seed yields an enlarged pre-pool sigma-field \(\mathcal H_t\). A linear-score policy selects a unit vector \(u_t\) measurable with respect to \(\mathcal H_t\) before seeing the current pool, then takes a candidate maximizing its inner product with \(u_t\). The subsequent feedback can be arbitrary subject to the source's fresh-pool requirement. The source's Proposition 5.4 gives exactly, conditional on \(\mathcal H_t\),
\[
 y_t:=\sqrt d\,x_t \ \stackrel{\mathrm{law}}{=}\
 M_K u_t+(I-u_tu_t^{\mathsf T})g_t,\qquad
 M_K=\max_{j\leq K} Z_j,
 \tag{1}
\]
where the \(Z_j\)'s and \(g_t\) are independent standard normal scalars and vector. We use this result, not a fresh proof of generic Gaussian selected-arm laws. Let
\[
 G_k=\sum_{t=1}^k x_tx_t^{\mathsf T},\quad G_0=0,\qquad
 H_k(\lambda)=d^{-1}\operatorname{tr}(G_k+\lambda I)^{-1}.
\]
Write \(h(s,\lambda)\) for the unique positive solution of
\[
 \lambda h^2+(\lambda+s-1)h-1=0,\quad s\geq0,\quad \lambda>0.
 \tag{2}
\]
This is the MP resolvent of [1], Eq. (5.4), in their normalization \(G_k\) and \(s=k/d\), not a normalized \(k\times k\) companion transform.

**Theorem 1.** For every \(0<\lambda_{\min}\leq\lambda_{\max}<\infty\) and \(\Gamma<\infty\), there is a constant \(C\), depending only on these displayed parameters, such that for every \(d,K\geq1\),
\[
 \sup_{\pi\text{ linear-score}}
 E_\pi\sup_{\substack{0\leq s\leq\Gamma\\
 \lambda_{\min}\leq\lambda\leq\lambda_{\max}}}
  |H_{\lfloor sd\rfloor}(\lambda)-h(s,\lambda)|
 \leq C\min\left\{1,\frac{1+\log K}{d}\right\}.
 \tag{3}
\]
The left side includes the supremum of the error in a single trajectory before expectation, not merely the maximum of individual marginal expectations.

For a Gaussian Bayesian bandit in Definition 4.5 of [1], with prior covariance \(\tau^2 I_d\), noise variance \(\sigma^2>0\), posterior covariance \(C_k=(\tau^{-2}I+\sigma^{-2}G_k)^{-1}\), and the function \(v(s)\) of their Eq. (4.3), we have
\[
 \frac1d\operatorname{tr} C_k=\sigma^2 H_k(\sigma^2/\tau^2),
 \quad v(s)=\sigma^2 h(s,\sigma^2/\tau^2).
\]
Thus (3) proves the precise fixed-\(K\) \(O(d^{-1})\) rate in the expected supremum over \(0\leq s\leq\Gamma\). It strengthens their convergence (5.7) and answers the explicit question at the end of Section 8, which follows Figure 3(b)'s numerical uniform-trajectory comparison. The result is not a \(d^{-1}\) rate for all policies of Definition 4.1; the max-norm policy in their Proposition 7.3 is outside Definition 4.4.

**Theorem 2.** Let \(\lambda>0\) and \(s_*\in(0,1)\) be fixed. For every sequence \(K_d\to\infty\), there is an admissible linear-score policy with
\[
 \liminf_{d\to\infty}
 \frac{h(s_*,\lambda)-E H_{\lfloor s_*d\rfloor}(\lambda)}
      {\min\{1,\log K_d/d\}}>0.
 \tag{4}
\]
The constant can depend on \(\lambda,s_*\), not on the sequence \(K_d\). A single policy construction suffices: as long as the current Gram matrix has a nonzero kernel choose a pre-pool unit vector in that kernel; subsequently choose any pre-pool direction. Thus the order of (3) cannot be improved uniformly over linear-score policies as the pool grows. In particular the first-order MP prediction can fail even for linear-score policies when \(\log K\) is proportional to \(d\); a policy that continually reuses a single fixed direction is not the witness used here.

## 2. Elementary conditional estimates

Put \(L=1+\log K\). The elementary Gaussian tail union bound applied to the absolute maximum gives, for every fixed \(p\geq1\),
\[
 E|M_K|^p\leq C_p L^{p/2}.
 \tag{5}
\]
Indeed \(P(|M_K|>z)\leq \min(1,2K e^{-z^2/2})\); splitting the tail integral at a sufficiently large multiple of \(\sqrt L\) proves (5).

Throughout the proof, \(\lambda\) ranges in a fixed positive compact interval \([\ell,b_0]\), where constants may depend on \(\ell,b_0,\Gamma\) but not \(d,K,\pi\). Conditional on \(\mathcal H_{k+1}\), let \(R=(G_k+\lambda I)^{-1}\) and \(y=y_{k+1}\). Write
\[
 A=d^{-1}y^{\mathsf T}Ry,\quad B=d^{-1}y^{\mathsf T}R^2y,\quad
 C_3=d^{-1}y^{\mathsf T}R^3y,\qquad
 a_j=d^{-1}\operatorname{tr}R^j.
\]
Let \(A_1=A,A_2=B,A_3=C_3\). Using (1) and \(\|R^j\|_{\rm op}\leq\ell^{-j}\),
\[
 |E[A_j\mid\mathcal H_{k+1}]-a_j|\leq C L/d,\qquad
 E[|A_j-a_j|^2\mid\mathcal H_{k+1}]
 \leq C(d+L^2)/d^2,\quad 1\leq j\leq3.
 \tag{6}
\]
For clarity, for a deterministic symmetric \(D\) with bounded operator norm, use \(P=I-uu^{\mathsf T}\) and decompose
\[
 y^{\mathsf T}Dy-\operatorname{tr}D
  =(g^{\mathsf T}PDPg-\operatorname{tr}PDP)
   +2M_K u^{\mathsf T}DPg
   +(M_K^2-1)u^{\mathsf T}Du.
\]
The first term is conditionally centered with variance \(2\operatorname{tr}((PDP)^2)=O(d)\), the second has variance \(O(L)\), the last second moment is \(O(L^2)\), by (5). Conditional expectations of the first two vanish, and the last has absolute expectation at most \(CL\). Applying the triangle and Cauchy inequalities proves (6), without independence of the matrix \(G_k\) and the past.

Define the rank-one decrement
\[
 F_k(\lambda)=\frac{B}{1+A}.
\]
Sherman–Morrison gives the exact identity
\[
 H_{k+1}(\lambda)-H_k(\lambda)=-\frac{F_k(\lambda)}d .
 \tag{7}
\]
Positivity of \(R\) gives
\[
 A\geq0,\quad 0\leq B\leq A/\ell,\quad 0\leq C_3\leq A/\ell^2;
 \tag{8}
\]
the analogous inequalities hold for \(a_1,a_2,a_3\). In particular \(F_k\) and its derivative
\[
 F_k'(\lambda)=-\frac{2C_3}{1+A}+\frac{B^2}{(1+A)^2}
 \tag{9}
\]
are bounded uniformly, for arbitrary \(y\). The functions \(f(A,B)=B/(1+A)\) and \(g(A,B,C_3)\) in (9) are uniformly Lipschitz on the convex cone (8). This follows by differentiating rationally: the derivatives in \(A\) contain \(B/(1+A)^2\), \(C_3/(1+A)^2\), or \(B^2/(1+A)^3\), each bounded by (8), and the other derivatives are bounded directly. The Hessian of \(f\) is also bounded there, since \(f_{AA}=2B/(1+A)^3\), \(f_{AB}=-(1+A)^{-2}\), and \(f_{BB}=0\).

It follows from first-order Taylor expansion of \(f\) around \((a_1,a_2)\) and (6) that
\[
 E[F_k(\lambda)\mid\mathcal H_{k+1}]
 =\frac{a_2}{1+a_1}+O\left(\frac Ld+\frac{L^2}{d^2}\right).
 \tag{10}
\]
The \(O(d^{-1})\) term from the second moment is included since \(L\geq1\). All errors are deterministic bounds, uniform conditionally on the pre-pool data. Since both sides are uniformly bounded, for all sizes \(K\) the error in (10) is at most
\[
 C\,\min\{1,L/d\}.
 \tag{11}
\]
The Lipschitz bounds, (6), and boundedness in (8)–(9) also give
\[
 \begin{split}
 \operatorname{Var}(F_k(\lambda)\mid\mathcal H_{k+1})
 &\leq C V_{d,K},\\
 \operatorname{Var}(F_k'(\lambda)\mid\mathcal H_{k+1})
 &\leq C V_{d,K},\qquad
 V_{d,K}=\min\{1,d^{-1}+L^2/d^2\}.
 \end{split}
 \tag{12}
\]
Here a variance is bounded by the mean square deviation from the same rational function evaluated at the trace vector. The result is uniform for all feedback histories; no future matrix or look-ahead direction is present in the conditioning.

## 3. Deterministic characteristics and a uniform martingale

The natural first-order drift of (7) is
\[
 d^{-1}\frac{\partial_\lambda H_k(\lambda)}{1+H_k(\lambda)},
 \qquad \partial_\lambda H_k=-a_2.
 \tag{13}
\]
Use the deterministic characteristic with label \(\alpha>0\),
\[
 \lambda(s,\alpha)=\alpha-\frac{s}{1+1/\alpha},
 \qquad h_0(\alpha)=\alpha^{-1}.
 \tag{14}
\]
As long as \(\lambda(s,\alpha)>0\), substitution in (2) verifies
\[
 h(s,\lambda(s,\alpha))=h_0(\alpha).
 \tag{15}
\]
We will only use the positive part of each characteristic. To obtain a global martingale on a fixed compact label interval, set
\[
 J=[\lambda_{\min},\lambda_{\max}+\Gamma+1],\quad
 \ell=\lambda_{\min}/2,\quad
 \bar\lambda_k(\alpha)=\max\{\ell,\lambda(k/d,\alpha)\}.
 \tag{16}
\]
The clamp is only an extension for the stochastic estimates; the deterministic characteristic evolution is not continued through it. The functions \(\bar\lambda_k\) are uniformly Lipschitz in \(\alpha\), with Lipschitz constant bounded by \(1+\Gamma/(1+\lambda_{\min})^2\) for \(k\leq\lfloor \Gamma d\rfloor\). All their values lie in a fixed positive compact interval.

For \(k<\lfloor \Gamma d\rfloor\), define the random continuous function
\[
 \xi_{k+1}(\alpha)=-d^{-1}\left[
       F_k(\bar\lambda_k(\alpha))
       -E(F_k(\bar\lambda_k(\alpha))\mid\mathcal H_{k+1})
                              \right],
 \qquad \alpha\in J .
 \tag{17}
\]
It lies in the Sobolev Hilbert space \(H^1(J)\) almost surely. In fact \(\bar\lambda_k\) is deterministic Lipschitz, and \(F_k,F_k'\) are deterministically bounded. Conditional expectations can be taken as continuous functions using the explicit conditional law (1), and differentiated under the conditional integral using its bounded derivative (9), followed by the ordinary Lipschitz chain rule almost everywhere on \(J\). Therefore (12) for \(F_k\) and \(F_k'\) gives
\[
 E[\|\xi_{k+1}\|_{H^1(J)}^2\mid\mathcal H_{k+1}]
 \leq C d^{-2} V_{d,K}.
 \tag{18}
\]
Also \(E[\xi_{k+1}\mid\mathcal F_k]=0\) in this Hilbert space: first the conditional mean given \(\mathcal H_{k+1}\) is zero, including for the weak derivative by the preceding differentiation, and then use the tower property. This establishes the martingale property for the actual histories, even when the fresh seed chooses a random direction.

Let \(S_k=\sum_{j=1}^k\xi_j\). Hilbert-valued martingale orthogonality and Doob's \(L^2\) inequality for the norm, followed by the continuous one-dimensional Sobolev embedding \(H^1(J)\hookrightarrow C(J)\), give
\[
 E\sup_{k\leq\lfloor\Gamma d\rfloor}
       \sup_{\alpha\in J}|S_k(\alpha)|
 \leq C\sqrt{V_{d,K}/d}.
 \tag{19}
\]
The bound follows directly from \(E\|S_N\|_{H^1}^2=\sum E\|\xi_j\|_{H^1}^2\), \(N\leq\Gamma d\). For reference the elementary Sobolev bound on an interval of positive fixed length is
\(\sup_J|f|\leq |J|^{-1/2}\|f\|_2+|J|^{1/2}\|f'\|_2\), by choosing a point with \(|f|\leq |J|^{-1/2}\|f\|_2\) and using the fundamental theorem of calculus. Thus (19) does not use a finite time-net union bound or a logarithmic factor.

This martingale estimate works on the whole deterministic extended interval \(J\); it is not necessary to prove a stochastic process estimate with a label-dependent stopping indicator. We simply use the prefix before a given label encounters the clamp.

## 4. Proof of the uniform rate

For each label \(\alpha\) and each \(k\) before its characteristic hits \(\ell\), put
\[
 e_k(\alpha)=H_k(\lambda(k/d,\alpha))-h_0(\alpha).
\]
Initially \(e_0=0\). For a step whose two endpoints are above the clamp, Taylor expansion in \(\lambda\) yields
\[
 \begin{split}
 H_{k+1}(\lambda((k+1)/d,\alpha))
 &= H_k(\lambda(k/d,\alpha))
    -\frac{c_\alpha}{d}\partial_\lambda H_k(\lambda(k/d,\alpha))\\
 &\quad -\frac1d F_k(\lambda(k/d,\alpha))+O(d^{-2}),
 \end{split}
 \tag{20}
\]
where \(c_\alpha=(1+h_0(\alpha))^{-1}\). Indeed the resolvent trace second derivative is \(2a_3\leq2\ell^{-3}\), and \(F_k'\) is uniformly bounded by (9), so replacing the updated parameter in (7) by the old one costs only \(O(d^{-2})\), pathwise.

Apply (10)–(11), substitute (17) and \(\partial_\lambda H_k=-a_2\) into (20). The result is
\[
 e_{k+1}-e_k
  =\frac1d\partial_\lambda H_k
       \left[\frac1{1+H_k}-\frac1{1+h_0}\right]
       +\xi_{k+1}(\alpha)+\delta_k(\alpha),
 \qquad |\delta_k|\leq C d^{-1}\min\{1,L/d\}+Cd^{-2}.
 \tag{21}
\]
All the resolvent quantities on the right use the old parameter. Both \(H_k\) and \(h_0\) are nonnegative, and the bracket is Lipschitz in their difference. Thus the first term has absolute value at most \(C|e_k|/d\).

Summing (21) and applying the elementary discrete Gronwall inequality, uniformly over every prefix before the clamp,
\[
 \sup_{\substack{\alpha\in J,\ k\leq\lfloor\Gamma d\rfloor\\
                 \lambda(k/d,\alpha)\geq\ell}}
 |e_k(\alpha)|
 \leq C\left[
  \sup_{j\leq\lfloor\Gamma d\rfloor,\,\alpha\in J}|S_j(\alpha)|
  +\min\{1,L/d\}+d^{-1}\right].
 \tag{22}
\]
For equality at the clamp use continuity, or include the last step with its endpoint exactly \(\ell\); the proof of (20) remains valid there. The monotonicity in time in (14) ensures that all preceding steps are in the permitted prefix.

For any \(0\leq s=k/d\leq\Gamma\) and any \(\lambda\in[\lambda_{\min},\lambda_{\max}]\), the unique positive solution \(\alpha\) of
\(\alpha-s\alpha/(1+\alpha)=\lambda\) lies in \([\lambda,\lambda+s]\subset J\). Existence and uniqueness also follow from the quadratic
\[
 \alpha^2+(1-\lambda-s)\alpha-\lambda=0
\]
having exactly one positive root. Therefore this target has a non-clamped characteristic, and by (15) its error equals \(e_k(\alpha)\). Taking expectations in (22), using (19), proves the grid-time version of (3) because
\[
 \sqrt{V_{d,K}/d}
 \leq C\min\{1,L/d\},
\]
as seen from \(\sqrt{d^{-1}+L^2/d^2}/\sqrt d\leq d^{-1}+L/d^{3/2}\) when \(L\leq d\), and the trivial other regime. Finally \(h(s,\lambda)\) is uniformly Lipschitz in \(s\) on the displayed compact parameter range. Differentiate (2), or use the explicit square-root formula, whose discriminant is at least \(4\lambda_{\min}\). Replacing \(s\) by \(\lfloor sd\rfloor/d\) incurs \(O(d^{-1})\). This proves (3) for the complete continuum time interval.

In particular (3) holds for every fixed pool size and any sequence of learned, random or deterministic directions specified by the source's Definition 4.4. No special regularity of the posterior mean learning trajectory is required.

## 5. Matching growing-pool lower bound

Fix \(s_*\in(0,1)\), \(N=\lfloor s_*d\rfloor\) and a target \(\lambda>0\). Choose \(u_{k+1}\) from the kernel of \(G_k\) whenever \(k<N\): the rank is at most \(k<d\). To make it measurable, use the orthogonal projection onto that kernel, project the first coordinate vector having a nonzero projection, normalize and use it. The kernel projection is a Borel function of the finite matrix, for example the limit of \(\epsilon(G_k+\epsilon I)^{-1}\) as \(\epsilon\downarrow0\). Thus this construction respects Definition 4.4 before the current pool is seen.

Take the unique characteristic label \(\alpha\) from Section 4 for time \(N/d\) and \(\lambda\). All its parameters lie in \([\lambda,\lambda+s_*+1]\), strictly positive. In the pre-pool conditional law \(u=u_{k+1}\) is a kernel eigenvector, so \(Ru=u/\lambda_k\), where \(\lambda_k=\lambda(k/d,\alpha)\). The rank-one decrement in (7) can now be written, with \(z=M_K^2/d\),
\[
 f_k(z)=\frac{b_\perp+z/\lambda_k^2}{1+a_\perp+z/\lambda_k},
 \qquad
 a_\perp=d^{-1}g^{\mathsf T}PRPg,\quad
 b_\perp=d^{-1}g^{\mathsf T}PR^2Pg,\quad P=I-uu^{\mathsf T}.
 \tag{23}
\]
The perpendicular Gaussian and the maximum score are independent. Since \(b_\perp\leq a_\perp/\lambda_k\),
\[
 f_k'(z)=\frac{(1+a_\perp)/\lambda_k^2-b_\perp/\lambda_k}
                 {(1+a_\perp+z/\lambda_k)^2}
 \geq \frac{1}{\lambda_k^2(1+a_\perp+z/\lambda_k)^2}>0 .
 \tag{24}
\]

For \(K\geq2\), \(M_K^2\) stochastically dominates a standard normal square \(Z^2\). Indeed for \(x=\Phi(t)\geq1/2\), \(t\geq0\), the distribution function of \(|M_K|\) is \(x^K-(1-x)^K\). It equals \(2x-1\) for \(K=2\), and decreases as \(K\) increases, since its decrement from \(K\) to \(K+1\) is \(x^K(1-x)-(1-x)^Kx\geq0\). Use the monotone quantile coupling \(M_K^2\geq Z^2\), independent of the perpendicular Gaussian. The conditional expected increment relative to an ordinary Gaussian column is
\[
 {\cal D}_k
  = E[f_k(M_K^2/d)-f_k(Z^2/d)\mid \mathcal H_{k+1}]\geq0 .
 \tag{25}
\]
There is a constant \(c>0\) depending only on \(\lambda,s_*\), uniform over the conditional data and \(k<N\), with, whenever \(K\to\infty,d\to\infty\),
\[
 {\cal D}_k\geq c\min\{1,\log K/d\}.
 \tag{26}
\]
Here is a direct proof including very large \(K\). By the elementary Gaussian lower tail estimate \(P(Z>t)\geq c_0 t^{-1} e^{-t^2/2}\) for \(t\geq1\) (integrate its density from \(t\) to \(t+t^{-1}\)), we have \(P(M_K^2\geq \log K)\to1\) as \(K\to\infty\), since \(P(M_K<\sqrt{\log K})=\Phi(\sqrt{\log K})^K\to0\). Choose a fixed number \(B_0>0\) with \(P(Z^2\leq B_0)>3/4\). Under the coupling the event \(M_K^2\geq\log K,\ Z^2\leq B_0\) has probability at least \(1/2\) for all sufficiently large \(K\), by the union bound, independent of \(d\). Also \(E[a_\perp\mid\mathcal H_{k+1}]\leq1/\lambda\); Markov gives \(a_\perp\leq2/\lambda\) with probability at least \(1/2\), independently of the preceding event. Let \(q=\min\{1,\log K/d\}\). For \(K,d\) sufficiently large, \(B_0/d\leq q/2\), since both \(\min(d,\log K)\to\infty\). On the intersection event, the interval between \(Z^2/d\) and \(M_K^2/d\) contains \([q/2,q]\). Formula (24) bounds \(f_k'\) below by a fixed positive constant on that interval because \(q\leq1\), \(a_\perp\leq2/\lambda\), and \(\lambda_k\in[\lambda,\lambda+s_*+1]\). The gain is at least \(c_1q\) there, and nonnegative everywhere else. Averaging proves (26). In particular no moment estimate for a very large maximum is needed to prove this lower bound.

For the ordinary independent Gaussian column, (10) with \(K=1\) gives conditional expectation of the decrement \(a_2/(1+a_1)+O(d^{-1})\); this is valid conditionally on the same \(G_k,u\) because \(Zu+Pg\) is standard Gaussian. Hence the selected conditional expectation in the current policy is exactly that Gaussian expectation plus \({\cal D}_k\). Applying (20) at the one fixed characteristic label and keeping the sign of the drift gives
\[
 e_{k+1}=(1+b_k/d)e_k-{\cal D}_k/d+\xi_{k+1}+\epsilon_k,\quad
 b_k=\frac{-\partial_\lambda H_k}{(1+H_k)(1+h_0)},
 \quad 0\leq b_k\leq C,\quad |\epsilon_k|\leq C d^{-2}.
 \tag{27}
\]
Here \(e_0=0\), the martingale differences are defined as in (17) with the actual selected law, and
\[
 E\max_{j\leq N}\left|\sum_{i=1}^j\xi_i\right|
 \leq C\sqrt{V_{d,K}/d}
 \tag{28}
\]
by the scalar version of Doob (or (19)). The sign in (27) is important: the deterministic multiplicative coefficient is \(1+b_k/d\geq1\), not a contracting coefficient.

To control the possible positive contribution of \(e_k\) in the expected drift, put \(S_k=\sum_{i=1}^k\xi_i\) and \(R_k=e_k-S_k\). From (27) and \({\cal D}_k\geq0\),
\[
 R_{k+1}\leq (1+b_k/d)R_k+(b_k/d)S_k+Cd^{-2}.
\]
A pathwise induction, using \(0\leq b_k\leq C\), bounds
\[
 \max_{j\leq N}e_j^+
 \leq C\left[\max_{j\leq N}|S_j|+d^{-1}\right].
 \tag{29}
\]
For instance substitute the running maximum of \(|S|\) on the right and iterate the scalar linear inequality with multiplier at most \(1+C/d\). No stochastic independence of the multipliers and the martingale is assumed.

Sum (27), take expectations, and use (26),(28),(29). Since \(N/d\to s_*>0\),
\[
 E e_N\leq
 C\left[\sqrt{V_{d,K}/d}+d^{-1}\right]
 -c\,\min\{1,\log K/d\}.
 \tag{30}
\]
If \(K=K_d\to\infty\), the first term is \(o(\min\{1,\log K/d\})\): when \(\log K\leq d\), it is \(O(d^{-1}+(1+\log K)d^{-3/2})\), and otherwise it is \(O(d^{-1/2})\). By (15) the centered quantity \(e_N\) equals \(H_N(\lambda)-h(N/d,\lambda)\). Since \(h\) is Lipschitz in time, its difference from \(h(s_*,\lambda)\) is \(O(d^{-1})\), also negligible. Equation (30) proves (4).

This witnesses a sharp macroscopic obstruction at exponentially growing \(K_d\) using directions continually chosen in unused Gram directions, without making any claim about the exact empirical spectral law of this policy.

## 6. Scope and relation to the literature

[1] S. Manikantan and A. Bhattacharjee, *Adaptive Random Matrices in Gaussian Bandits: Spectral Universality and Selection-Induced Outliers*, arXiv:2609.30321v2, https://arxiv.org/html/2609.30321v2 . Actual Definition 4.4 specifies that the direction is chosen before the fresh pool; Proposition 5.4 Eq. (5.5) is the conditional selected-vector law (1). We use their Definition 4.5 and Eqs. (4.2),(4.3),(5.4) for the Bayesian posterior and MP normalization. Actual Section 8 discussion immediately preceding Figure 3 explicitly leaves open the \(d^{-1}\) posterior-trace rate for every linear-score policy, after reporting that order empirically for fixed \(K\). Theorem 5.6 Eq. (5.7) is the expected time-supremum convergence without that rate. Our theorem directly resolves that rate question. Their Proposition 7.3 max-norm policy sharpness and all-policy coupling have different scope and are retained.

[2] S. Manikantan and A. Bhattacharjee, *Exact Bayes Regret and Asymptotic Optimality in High-Dimensional Gaussian Bandits*, arXiv:2609.28718v2, https://arxiv.org/html/2609.28718v2 . Actual Corollary 4.3 Eq. (4.2) gives the \(d^{-1/2}\) posterior trace bound for arbitrary policies at fixed proportional time; Corollary 4.4 Eq. (4.4) gives a time-uniform \(O(d^{-1/4})\) bound using a grid. The exact conditional Gaussian posterior and its deterministic mean-square prediction are their antecedents. Our result improves the trace rate under the restricted linear-score class of [1], not the full arbitrary-policy class, and does not by itself improve every regret or posterior mean fluctuation bound.

The Sherman–Morrison identity, scalar resolvent transport characteristic, Gaussian quadratic-form estimates, Hilbert-valued martingale orthogonality, Doob inequality and one-dimensional Sobolev embedding are standard. The central point is their combination with the *conditional* rank-one disturbance of arbitrary predictable linear-score feedback, which gives order \(d^{-2}\) conditional trace drift error and order \(d^{-3}\) conditional variance per step at bounded pool size, and a uniform characteristic-label estimate. Current targeted searches for the stated open rate found [1] and the adjacent arbitrary-policy result [2], not a solution of the \(d^{-1}\) rate in (3). No novelty is asserted for the standard analytic and probabilistic ingredients, nor for the independent Wishart model. The proof requires independent Gaussian candidates within each pool as in Definition 4.4; the separate general dependent-pool theorem of [1] does not supply (1) automatically. No rate at \(\lambda=0\), complex spectral boundary, extreme eigenvalues or arbitrary anisotropic quadratic forms is asserted.
