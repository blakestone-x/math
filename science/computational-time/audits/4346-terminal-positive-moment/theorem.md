# The terminal constant as a limiting positive first moment

Use either branching law of 4311. For integer \(j\) and \(n\ge0\), let \(g_{j,n}=2^j\Pr(M_n\ge j)\), using only the aligned parity \(n\equiv j\pmod2\). Define \(g_{j,0}=2^j\mathbf1_{j\le0}\) on the even parity. The finite-terminal recursion of 4324/4329 is
\[
g_{j,n}=\tfrac12(g_{j-1,n-1}+g_{j+1,n-1})-e_{j,n},\qquad e_{j,n}\ge0
\]
for \(n\ge1\). The mean count of plus and minus children is \(1/4,1\) respectively, and every family has at most eight children. Write \(D=\lim_{r\to\infty}V_r\) where \(V_r=\sum_{n\equiv r\ (2),\,n\ge0}g_{r,n}\), as in 4324.

**Theorem.** For any even \(T\ge0\), put
\[
U_j=\sum_{n\ge T,\ n\equiv j\ (2)}g_{j,n},\quad
E_j=\sum_{n>T,\ n\equiv j\ (2)}e_{j,n},\quad
f_j=\begin{cases}g_{j,T}&j\ \mathrm{even},\\0&j\ \mathrm{odd}.\end{cases}
\]
Let \(m_T=\sup_{x\equiv T\ (2)}g_{x,T}\) and \(P_T=\sum_{j>0} j f_j\). Then
\[
D=U_0+2P_T-2\sum_{j>0}jE_j,
\qquad
(1-28m_T)(U_0+2P_T)\le D\le U_0+2P_T.
\]
Consequently, whenever \(28m_T\le1\),
\[
(1-28m_T)2P_T\le D\le 2P_T+U_0,\qquad
D=2\lim_{\substack{T\to\infty\\T\ {\rm even}}}P_T .
\]
The identity and inequalities apply at every finite even \(T\); the last assertion is a limit theorem. They provide a new way to estimate the terminal constant, not a fine selected speed formula.

**Proof.** For each \(j\ge1\), summing the recursion over \(n>T\) with \(n\equiv j\pmod2\), the predecessor indices \(n-1\) exhaust \(n'\ge T,\ n'\equiv j-1\pmod2\). In detail, for odd \(j\) the first time is \(n=T+1\); for even \(j\) it is \(n=T+2\). The resulting equality is \(\Delta^2 U_j=2(E_j-f_j)\), with \(U_0\) included at \(j=1\). All \(U_j\) with \(j\ge0\) are finite by the terminal estimates of Mallein, Lemma 4.2 in [arXiv:1605.08292](https://arxiv.org/abs/1605.08292), applied as in 4324 (for \(j=0\), \(y=(3/2)\log(n+1)\)); the \(n=0\) term is finite too. The sequence \(U_j\) is bounded, and tends to \(D\), since \(U_j=V_j\) for \(j>T\): a terminal maximum after fewer than \(T\) steps cannot exceed \(T\). The finite initial \(f\) has no positive positions above \(T\).

For completeness an explicit source bound handles summability. The scaled union defect is at most \(2^j\) times the expected sum of all unordered pairs of child success probabilities. At \(n>T\), the nonlinear recursion is dominated by free simple symmetric averaging, hence every aligned \(g_{x,n-1}\le m_T\). Both single-child success probabilities are bounded by \(q_{\max}=2^{1-j}m_T\). Each family has at most eight children, and
\(\sum_{\ell<k}q_\ell q_k\le(7/2)q_{\max}\sum_\ell q_\ell\).
The expected sum of individual success probabilities is \(2^{-j}(g_{j-1,n-1}+g_{j+1,n-1})/2\) by the child means, so
\[
0\le e_{j,n}\le \tfrac72\,2^{-j}m_T (g_{j-1,n-1}+g_{j+1,n-1}),\quad
0\le E_j\le \tfrac72\,2^{-j}m_T(U_{j-1}+U_{j+1}).
\]
This bound is valid even at \(j=1\), since all child success probabilities are still bounded by the stated \(q_{\max}\); it does not need \(j-1\ge1\). As \(U\) is bounded, \(\sum_{j\ge1}j E_j<\infty\).

Now the exact Poisson solution on the nonnegative half-line is
\[
U_r=U_0+2\sum_{j>0}\min(r,j)(f_j-E_j),\qquad r\ge0.
\]
Indeed the series converges absolutely and defines a bounded sequence with the stated boundary value and second differences, since \(\Delta^2_r\min(r,j)=-\mathbf1_{r=j}\). The difference from \(U\) is bounded, harmonic, and zero at 0, hence zero. Sending \(r\to\infty\) gives the exact identity. Dropping the nonnegative defect contribution yields \(U_r\le U_0+2P_T\) for every \(r\ge0\). Substituting this bound in the defect estimate and summing gives \(2\sum_{j>0}jE_j\le 28m_T(U_0+2P_T)\), since \(\sum_{j\ge1}j2^{-j}=2\). This proves both inequalities.

Finally \(U_0\to0\) by summability of \(g_{0,n}\). For each fixed \(j\ge1\), \(E_j\to0\) as \(T\to\infty\), and the full-time defect bound at \(T=0\) provides an absolutely summable dominating sequence \(jE_j(0)\). Dominated convergence in the exact identity gives the asserted positive moment limit. Alternatively \(m_T\to0\): at a fixed earlier time \(t_1\), the aligned sum \(\sum_xg_{x,t_1}\) is finite (negative tail bounded geometrically and positive support at most \(t_1\)). Free simple-walk convolution gives \(m_T\le (\sum_xg_{x,t_1})/\sqrt{T-t_1}\) for \(T>t_1\), using the binomial mass bound of 4329.

## Explicit computable upper error

For any earlier even \(t_1<T\) and even \(T\ge2\), let \(u=T-t_1\), \(M_0=\sum_{x\equiv t_1}g_{x,t_1}\), \(M_1=\sum_{x\equiv t_1}x_+g_{x,t_1}\), \(A=\max\{1,\lceil(3/2)\log_2(2u+t_1)\rceil\}\). An explicit boundary bound is
\[
U_0 \le T^{-3/2}+T^{-1/2}
+\frac{1}{\sqrt{u}}\sum_{\ell\ge0}2^{-\ell/2}(A+2\ell)\left[M_1+(A+2\ell)M_0\right].
\]
The sum is a quadratic-weighted geometric series, exactly evaluable by elementary formulas (or upper-bounded by rational enclosures).

To prove the bound, for each even \(n\ge T\) compare the nonlinear recursion, dominated by the tilted simple symmetric walk, backward from 0 at time \(n\) to \(t_1\), stopping on contact with \(-a\), \(a=\lceil(3/2)\log_2 n\rceil\). Its boundary contribution is at most \(2^{-a}\le n^{-3/2}\); the killed convolution is bounded by the reflection kernel \(2xy(n-t_1)^{-3/2}\) at distances \(x=a\), \(y=j+a>0\) above the absorbing wall (4329). Thus
\[
g_{0,n}\le n^{-3/2}+2a(M_1+aM_0)(n-t_1)^{-3/2}.
\]
Summation of the wall term at even times by an integral comparison costs at most \(T^{-3/2}+T^{-1/2}\). On \(u2^\ell\le n-t_1<u2^{\ell+1}\), there are exactly \(u2^\ell/2\) even indices and \(n\le(2u+t_1)2^\ell\), so \(a\le A+2\ell\). Substitution gives the displayed geometric bound. This is not asymptotically sharp, but it requires only prior-time moments and explicit arithmetic, no unknown terminal-tail constants. Combined with finite certified \(m_T,P_T\) it gives a rigorous interval for \(D\). The bounds have not yet certified the sign of the isolated averaged two-model coefficient.

## Context
4324 established existence and strict separation of \(D_A,D_B\); 4329 computed a certified lower bound on their ratio using fixed-level terminal occupation. This proof uses their identities and published terminal bounds, and changes the numerical object to a limiting weighted spatial moment, with a computable finite-time bracket. No new external priority claim or fine-speed assertion.

The Poisson identity, aligned parity, pair-loss estimate, finite-time reflected-walk bound and explicit summation were checked independently.