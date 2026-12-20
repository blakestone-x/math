# Even paths are locally dominated at the constant two near a regular host

**Theorem.** Fix any odd integer \(m\ge1\). Let \(W_0:[0,1]^2\to[0,1]\) be a symmetric regular graphon of positive degree \(\rho_0\), and assume its top integral-operator eigenvalue is simple. There is a number \(\delta_0=\delta_0(W_0,m)>0\) such that, for every symmetric graphon \(W\) satisfying
\[
 \|T-T_0\|_{2\to2}
       +\operatorname*{ess\,sup}_{x\in[0,1]}\left|\int_0^1 W(x,y)\,dy-\rho_0\right|
       <\delta_0,
\]
where \(T,T_0\) are the integral operators, every tree \(H\) of \(E\ge2m\) edges satisfies
\[
       t(H,W)^{1/E}\ge t(P_{m+1},W)^{1/m}.
\]
Here \(P_{m+1}\) has \(m\) edges, and the neighborhood is uniform over **all source trees** with at least \(2m\) edges at fixed \(m,W_0\), not over \(m,W_0\). The inequality is strict for a nonregular \(W\) in this neighborhood. No positivity of the non-Perron spectrum is assumed. A connected regular finite weighted matrix is a special case (represented as a step graphon). A connected regular simple base and its balanced blowups are also allowed; changing a sufficiently small fraction of incident edges at each vertex of such a blowup meets the criterion by the Schur bound. More generally it is enough that both operator-norm and uniform degree discrepancies be small; the stronger row-integral closeness is not required. The result is not a universal linear threshold for arbitrary hosts.

## 1. Source-charge variance

For a tree \(H\), put \(c_x=\deg_H(x)-2\), so \(\sum_x c_x=-2\). Let \(S_H(s)=\sum_{x,y}s^{d_H(x,y)}\) and \(V_H(s)=\sum_{x,y}c_xc_y s^{d_H(x,y)}\), with \(s^0=1\) at zero. When \(0<s<1\), grouping by levels from root \(r\) gives
\[
 \sum_xc_xs^{d_H(r,x)}=-2+\frac{1-s}{s}\sum_{x\ne r}s^{d_H(r,x)}.
\]
Indeed for level \(j\ge1\) the sum of charges is \(N_{j+1}-N_j\), where \(N_j\) is its order; the root charge is \(N_1-2\). Applying this identity twice, using symmetry and \(\sum c_x=-2\), gives
\[
 V_H(s)=4-2E\frac{1-s}{s}+
       \left(\frac{1-s}{s}\right)^2\big(S_H(s)-(E+1)\big).
\]
For a positive \(s<1\), \(S_H(s)\ge S_{P_{E+1}}(s)\): induct on \(E\), deleting a leaf whose sorted distances to the remaining vertices satisfy \(d_{(j)}\le j\), since there is a vertex at every distance up to its eccentricity. Hence \(V_H(s)\ge V_{P_{E+1}}(s)=2+2s^E\). Continuity gives this also at \(s=0\). For \(0\le s<1\) and \(E>m\),
\[
   \frac{V_H(s)-4}{E}\ \ge\ \frac{2s^E-2}{E}
            \ >\ \frac{2s^m-2}{m}.
\]
The strict comparison follows by writing \((1-s^r)/r\) as \((1-s)\) times the mean of the first \(r\) terms of a decreasing geometric progression, or directly at \(s=0\).

For any \(-1\le s<0\), \(V_H(s)\ge0\). Indeed \(s^{d_H(x,y)}\) is a covariance kernel: start with a real centered random variable of variance one at a root, and set \(X_{\rm child}=sX_{\rm parent}+\sqrt{1-s^2}\,\xi_{\rm child}\) with independent centered variance-one innovations. It follows, for odd \(m\) and \(E\ge2m\), that
\[
        \frac{V_H(s)-4}{E}\ge-\frac4E\ge-\frac2m>
        \frac{2s^m-2}{m}.
\]
Thus the difference between these two normalized variances is strictly positive on the entire interval \([-1,1)\), and for each fixed \(H,m\) its minimum on \([-1,\tau_*]\), for any fixed \(\tau_*<1\), is positive by continuity.

## 2. Uniform perturbation estimates

Use Lebesgue probability measure \(\mu\). Write \(T,T_0\) for the self-adjoint integral operators of \(W,W_0\). Let \(\delta\) be the sum of the two discrepancies in the theorem. The operators are compact; \(1\) is the unit Perron eigenfunction of \(T_0\) with eigenvalue \(\rho_0\). Set \(\rho\) equal to the largest eigenvalue of \(T\) and let \(f\ge0\) be a corresponding \(L^2\)-unit eigenfunction (taking absolute value in the Rayleigh quotient allows a nonnegative maximizer). For sufficiently small \(\delta\), \(|\rho-\rho_0|\le\delta\) and \(\|f-1\|_2=O_{W_0}(\delta)\): the latter follows by projecting \((\rho-T_0)f=(T-T_0)f\) onto \(1^\perp\), where the top eigenvalue is separated from \(\rho_0\), and then using normalization and nonnegative orientation. The eigenfunction equation upgrades this to \(\|f-1\|_\infty=O_{W_0}(\delta)\), since
\[
      |\rho f(x)-\rho_0|
           \le \left|\int W(x,y)\,dy-\rho_0\right|
                   +\big|\int W(x,y)(f(y)-1)\,dy\big|
           \le \delta+\|f-1\|_2 .
\]
In particular \(f\) is bounded away from zero. Write \(a=\log f,\ g=a-\mathbb E_\mu a,\ \pi=f^2\mu\), and \(K(x,dy)=W(x,y)f(y)\mu(dy)/(\rho f(x))\). This Markov operator is reversible under \(\pi\), and \(K_0=T_0/\rho_0\). The multiplication representation \(K=\rho^{-1}M_{1/f}TM_f\) and the preceding bounds give \(\|K-K_0\|_{L^2(\mu)\to L^2(\mu)}=O_{W_0}(\delta)\). Similarly \(\|f^2-1\|_\infty+\|g\|_\infty=O_{W_0}(\delta)\).

For a fixed source tree, root it arbitrarily, sample the root with law \(\pi\), and its descendants conditionally by \(K\). This is a stationary Markov tree process \(Q\), whose density relative to iid \(\mu\)-labelings is \(\rho^{-E}\prod_{uv}W(X_u,X_v)\prod_v f(X_v)^{-c_v}\), invariant under rerooting. Therefore
\[
  \log(t(H,W)/\rho^E)=\log\mathbb E_Q\exp\left(\sum_v c_v a(X_v)\right).
\]
This identity also holds when some entries of \(W\) vanish, since their maps contribute zero on both sides before taking the logarithm. The total is positive because the Markov process is a probability and \(f\) is bounded above and below.

For any centered bounded random variable \(Z\) with small sup norm, Taylor's formula about zero gives \(\log\mathbb E e^Z=\tfrac12\mathbb E Z^2+O(\|Z\|_\infty\mathbb E Z^2)\), with an absolute implicit constant. This follows by bounding the cubic exponential remainder by \(C|Z|^3\), then noting \((\mathbb EZ^2)^2\le\|Z\|_\infty^2\mathbb EZ^2\) in taking the logarithm. Apply it to the centered sum above and also to \(-2a\) centered under \(\pi\). The latter uses \(\mathbb E_\pi e^{-2a}=1\) and yields \(\mathbb E_\pi a=\operatorname{Var}_\pi(a)+O_{W_0}(\delta\operatorname{Var}_\pi(a))\). The sum's variance is at most \((\sum_v |c_v|)^2\operatorname{Var}_\pi(a)=O_H(\|g\|_2^2)\), and its centered sup norm is \(O_{H,W_0}(\delta)\).

The covariance at source distance \(d\) equals \(\langle g,K^dg\rangle_\pi-(\mathbb E_\pi g)^2\), by rerooting. Since \(d\) stays bounded in a fixed source tree, replacing the inner product and operator by \(\mu,K_0^d\) costs \(O_{H,W_0}(\delta\|g\|_2^2)\); also \(|\mathbb E_\pi g|=O_{W_0}(\delta\|g\|_2)\) because \(\mathbb E_\mu g=0\). Putting these inequalities together and using \(\sum c_v=-2\) shows uniformly for \(W\) in the neighborhood,
\[
 \log(t(H,W)/\rho^E)=
 \tfrac12\left[\sum_{u,v}c_uc_v\langle g,K_0^{d_H(u,v)}g\rangle_\mu
                         -4\|g\|_2^2\right]+O_{H,W_0}(\delta\|g\|_2^2).
\]
This error estimate involves the square of the eigenfunction variation itself, not merely \(\delta^2\), and permits first-order or higher-order degree perturbations of arbitrarily small relative size.

## 3. All fixed sources in a neighborhood, then all large sources

The spectrum of \(K_0\) on \(1^\perp\) is contained in \([-1,\tau_*]\) for some \(\tau_*<1\), since the top eigenvalue one is simple and isolated. Expand \(g\) spectrally there (including any kernel, or equivalently use its spectral measure). In the difference of per-edge tree and path logarithms, the \(\log\rho\) terms cancel. The quadratic coefficient at each spectral value \(s\) is half of \((V_H(s)-4)/E-(2s^m-2)/m\), bounded below by a positive constant for each fixed source \(H\) with \(E\ge2m\) by Section 1. The error estimate therefore proves strict inequality near \(W_0\) whenever \(g\ne0\). If \(g=0\), normalization gives \(f=1\), hence \(W\) regular, and both densities per edge equal \(\rho\).

To make the neighborhood uniform over the size of the source, first fix a smaller common neighborhood of \(W_0\) where the upper non-Perron spectral ratio of \(T\), truncated below at zero, is at most a common \(\tau_1<1\) and where \(\|f\|_\infty\le2\). The elementary host-side Perron criterion, whose proof applies here unchanged, then handles
\[
     E\ \ge\ C m,\qquad C=\max\left(2,\frac{4(1+\log 2)}{1-\tau_1^m}\right).
\]
For clarity, this criterion follows by Jensen from the likelihood identity: \(t(H,W)\ge\rho^E\exp[-D]\), with \(D=\int f^2\log(f^2)\,d\mu\le4(1+\log\|f\|_\infty)(1-A)\) for \(A=(\int f)^2\). The entropy bound is Taylor's upper bound for \(x^2\log x^2-x^2+1\) at 1. The odd path spectral moment satisfies \(t(P_{m+1},W)/\rho^m\le A+\tau_1^m(1-A)\), ignoring negative odd powers. For \(A<1\) this last quantity is strictly below \(\exp[-(1-A)(1-\tau_1^m)]\), giving strict inequality at the specified bound. The finitely many source isomorphism types with \(2m\le E<Cm\) left over are covered by taking the minimum of their neighborhoods from the quadratic comparison. This proves the claimed uniform result.

Primary background: [Behague–Crudele–Noel–Simbaqueba](https://arxiv.org/abs/2305.16542) formulates the eventual tree/path question; the stationary tree entropy mechanism here is standard. The companion host-spectral calculation addresses separated hosts for a general linear constant; the new conclusion here achieves the coefficient two in a full neighborhood and includes negative spectrum. Targeted searches did not find this combination, and no claim of priority or external review is made. Nothing asserts a uniform neighborhood in \(m\), a comparison for arbitrary hosts at coefficient two, or that degree-uniformity can be dropped in favor of the cut metric alone.


The signed covariance comparison, graphon likelihood, perturbation remainder and uniform quantifiers were independently checked internally. No external peer review or universal constant-two theorem is claimed.
