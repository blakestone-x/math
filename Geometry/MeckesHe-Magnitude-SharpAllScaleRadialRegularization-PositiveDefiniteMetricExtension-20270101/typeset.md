# The exact all-scale envelope for radial magnitude regularization, including positive-definite metrics

Blake Stone — January 1, 2027

## 1. Statement

Let \(X\) be a nonempty compact metric space with basepoint \(o\in X\), metric \(d\), and
\[
 r(x)=d(o,x),\qquad R=\max_{x\in X}r(x).
\]
For \(\lambda>0\) set
\[
 d_\lambda(x,y)=d(x,y)+\lambda|r(x)-r(y)|.
 \tag{1}
\]
The metric lies between \(d\) and \((1+\lambda)d\). The earlier radial-regularization theorem used the squared-distance Hilbert representation to prove, for spaces of negative type, an exponential magnitude bound with the optimal first-order coefficient. This companion identifies the exact envelope at every scale and removes the negative-type requirement at any scale at which the original kernel is positive definite.

A metric is positive definite at scale \(t>0\) if, on every finite list of distinct points, \(Z_t=(e^{-t d(x_i,x_j)})\) is strictly positive definite. Its magnitude at this scale is the supremum
\[
 \operatorname{Mag}(X,td)=
  \sup_{\substack{x_i\in X,\ w_i\in\mathbb R\\w\ne0}}
  \frac{(\sum_iw_i)^2}{\sum_{i,j} w_iw_j e^{-t d(x_i,x_j)}} .
 \tag{2}
\]
A negative-type metric is positive definite at every positive scale, but the weaker one-scale condition suffices below.

**Theorem 1 (exact universal envelope).** Fix \(\lambda>0,t>0,R\ge0\). For every compact pointed metric space \((X,d,o)\) positive definite at \(t\), with \(R=\max_xd(o,x)\), the metric \(d_\lambda\) is again positive definite at \(t\), and
\[
 \boxed{\qquad
  1\le \operatorname{Mag}(X,t d_\lambda)
   \le F_{\lambda,R}(t)
   :=1+\frac{(1+\lambda)^2}{4\lambda}(e^{2tR}-1).
 \qquad}
 \tag{3}
\]
The upper bound is optimal for each choice of positive \(t,\lambda,R\), even over **finite** pointed negative-type metrics realized isometrically in \(\ell_1\). More precisely, for fixed \(\lambda,R>0\), there exists a sequence of finite pointed taxicab spaces \(X_N\) all of radius \(R\), independent of \(t\), for which
\[
 \operatorname{Mag}(X_N,t d_\lambda)\longrightarrow F_{\lambda,R}(t)
 \tag{4}
\]
locally uniformly for \(t\in(0,\infty)\).

The formula is stronger than the previous exponential bound. With \(k=(1+\lambda)^2/(4\lambda)\ge1\),
\[
 1+k(e^{2tR}-1)\ \le\ e^{\,2ktR}.
 \tag{5}
\]
This follows from \(s^k\ge1+k(s-1)\) for \(s=e^{2tR}\ge1\). The bound (3) has the same sharp right derivative \(2kR=R(1+\lambda)^2/(2\lambda)\) at zero, and usually a strictly smaller nonzero-scale value than (5). In particular, exact universal sharpness is no longer only a first-order result.

Every scale at which the original space is positive definite is regularized by the *same* \(d_\lambda\). Thus if it is positive definite at every positive scale, the perturbed space has finite magnitude at every scale and the one-point property, even if the original magnitude is infinite at every positive scale. If the original space is positive definite only at some scale, no additional positive-definiteness scales are asserted.

### Antecedents and novelty scope

This paper strengthens the universal radial regularization with its previously proved sharp first-order coefficient in the [preceding manuscript](https://github.com/blakestone-x/math/blob/792f32c187c62a40a99fc04a36b411728a18ef27/Geometry/MeckesHe-Magnitude-UniversalSharpNearIsometricRadialRegularization-AffineConvexTransition-20270101/paper.md). The basic magnitude variational formula and positive-definite kernel viewpoint are classical; see M. W. Meckes, *Positive definite metric spaces*, Positivity 17 (2013), 733--757, [arXiv:1012.5863](https://arxiv.org/abs/1012.5863). Z. He, *A compact convex L1 set with finite magnitude and infinite Holmes--Thompson width*, December 10, 2026, [WRS-P006993-v1](https://worldresearchstate.com/research/papers/WRS-P006993/v/1/), already refutes Meckes's earlier finite-volume converse using fixed-mass products of simplices and a spherical Schoenberg bound. V. S. Pendyala, *Thirteen Results in Magnitude Theory*, [2610.13958](https://borowiecki.dev/pdf/2610.13958), §3, treats maximal signed distance energy and its spherical Schoenberg representation and exponential magnitude estimate for negative-type spaces. These are credited ingredients and distinct scopes. The present contribution determines the full pointwise sharp envelope for (1), proves sharpness with finite approximants uniformly in the scale parameter, and extends the same universal metric operation to positive-definite spaces without requiring an all-scale negative-type representation.

## 2. The interval kernel and its exact potential

Fix \(t,\lambda,R>0\), put \(a=\lambda t\), and consider the real exponential kernel
\[
 k(s,u)=e^{-a|s-u|}\qquad(0\le s,u\le R).
\]
For \(g(s)=e^{ts}\), define the finite signed measure
\[
 \begin{split}
 d\mu(s)
 &=\frac{a^2-t^2}{2a}\,g(s)\,ds\quad(0<s<R),\\
 \mu(\{0\})&=\frac{g(0)-g'(0)/a}{2},\\
 \mu(\{R\})&=\frac{g(R)+g'(R)/a}{2}.
 \end{split}
 \tag{6}
\]
The masses and density may be signed. In particular the sign of \(a-t\) matters; this is not a probability-weight argument.

This measure satisfies
\[
 \int_{[0,R]} k(s,u)\,d\mu(u)=g(s)\qquad(0\le s\le R).
 \tag{7}
\]
For a direct verification, put \(h(s)=\int k(s,u)d\mu(u)\). The distributional identity \((-\partial_s^2+a^2)e^{-a|s-u|}=2a\delta_u\) on the real line gives \((-\partial_s^2+a^2)h=(a^2-t^2)g=(-\partial_s^2+a^2)g\) in the interior. The one-sided derivative identities for \(h\) at the interval endpoints are
\[
 h'(0+)=a h(0)-2a\mu(\{0\}),\qquad
 h'(R-)=-a h(R)+2a\mu(\{R\}).
\]
By the definitions in (6), the same inhomogeneous boundary identities are satisfied by \(g\). Therefore \(h-g\) satisfies the homogeneous differential equation and homogeneous boundary conditions \(f'(0)=af(0)\) and \(f'(R)=-af(R)\). Writing \(f=A_0e^{as}+B_0e^{-as}\), the first condition forces \(B_0=0\) and the second forces \(A_0=0\). This proves (7), including endpoints by continuity.

The energy of \(\mu\) is
\[
 \begin{split}
 C&:=\iint k(s,u)\,d\mu(s)\,d\mu(u)=\int g\,d\mu\\
  &=\frac{g(0)^2+g(R)^2}{2}
       +\frac1{2a}\int_0^R(g'(s)^2+a^2g(s)^2)\,ds\\
  &=\frac{1+e^{2tR}}2+
          \frac{1+\lambda^2}{4\lambda}(e^{2tR}-1)
   =1+\frac{(1+\lambda)^2}{4\lambda}(e^{2tR}-1).
 \end{split}
 \tag{8}
\]
The integration-by-parts identity in the second line follows by adding the two endpoint contributions in (6) to the integral of \(g(a^2g-g'')/(2a)\); the boundary derivative terms cancel exactly. In particular \(C=F_{\lambda,R}(t)>0\).

This is also the squared norm of \(g\) in the reproducing-kernel Hilbert space of the interval exponential kernel: (7) expresses \(g\) as the kernel integral of \(\mu\), and (8) is that integral's Hilbert norm squared. We use only the explicit potential and finite approximations below, so no regularity theorem about restrictions of infinite kernel Hilbert spaces is needed.

## 3. General positive-definite upper bound

The kernel of the new metric is the product
\[
 e^{-t d_\lambda(x,y)}
       =e^{-t d(x,y)} k(r(x),r(y)).
 \tag{9}
\]
Both factors give positive semidefinite matrices on every finite list; the second may have repeated radii. The first is strictly positive definite on distinct \(x_i\). More explicitly, if its least eigenvalue is \(\delta>0\), then the Schur product order gives
\(Z_t\circ K\ \succeq\ \delta I\circ K=\delta I\), since \(K\succeq0\) and its diagonal is one. Thus (9) is strictly positive definite.

Consider the product kernel on \(X\times[0,R]\) given by
\[
 {\cal Z}((x,s),(y,u))=e^{-t d(x,y)} k(s,u).
 \tag{10}
\]
It is positive semidefinite by the Schur product of the two Gram matrices (allowing repeated points of either coordinate). The new metric kernel is its restriction to the graph \(s=r(x)\).

Place the signed measure \(\mu\) of (6) along the external interval \(\{o\}\times[0,R]\) in this product space. It need not be supported on the graph. Its kernel potential at a graph point is, by (7),
\[
 \int {\cal Z}((x,r(x)),(o,u))\,d\mu(u)
    =e^{-t r(x)}g(r(x))=1 ,
 \tag{11}
\]
and its own energy is \(C\) by (8) since \(d(o,o)=0\).

For any finite signed weights \(w_i\) on graph points, the Gram Cauchy--Schwarz inequality for the positive semidefinite kernel now gives
\[
 \left(\sum_i w_i\right)^2
 \le C\sum_{i,j}w_iw_j e^{-t d_\lambda(x_i,x_j)}.
 \tag{12}
\]
To justify use of the interval measure in this inequality solely from finite Gram positivity, replace \(\mu\) on each member of a finite Borel partition of the compact interval by its total mass at a selected point, with mesh tending to zero. The total variation of the replacements is at most \(\|\mu\|_{\rm TV}\). By uniform continuity of \(k\) on its compact square, the double energies converge to (8), and each graph potential converges to (11). Apply the finite Gram inequality before taking the limit. This proves (12) and hence the upper bound in (3) by (2). The lower bound follows from a one-point subset. If \(R=0\), the space consists of one point and (3) is equality, so the degenerate interval needs no separate potential formula.

The metric and compact topology are unchanged up to the claimed distortion because (1) adds a nonnegative pseudometric bounded by \(\lambda d\) by the reverse triangle inequality. This proves the entire upper-bound assertion even if the original positive-definiteness only holds at the given \(t\).

## 4. Optimality at every scale

The sharpness construction uses the same interval potential, now as a target for attainable signed weights.

### 4.1. A finite radial grid

Let \(0=s_0<s_1<\cdots<s_m=R\) be any finite grid and set
\[
 K_{jk}=k(s_j,s_k),\qquad g_j=e^{t s_j}.
\]
Define
\[
 C_{\{s_j\}}(t)=
    \sup_{u\ne0}\frac{(\sum_j u_j g_j)^2}{\sum_{j,k}u_j u_k K_{jk}}
    =g^{\mathsf T}K^{-1}g .
 \tag{13}
\]
Here the distinct-point interval kernel is strictly positive definite, and equality is attained with \(u=K^{-1}g\). The equality is just Cauchy--Schwarz in the \(K\)-inner product. The upper bound \(C_{\{s_j\}}(t)\le C\) follows from (7)--(8) by the same Gram Cauchy--Schwarz argument. For grids with mesh tending to zero,
\[
 C_{\{s_j\}}(t)\longrightarrow C .
 \tag{14}
\]
Indeed replace \(\mu\) on small interval cells by atoms at grid points as above. The resulting weights \(u_j\) give numerator tending to \((\int g d\mu)^2=C^2\) and denominator tending to \(C>0\); (13) is at least their ratio. This yields the liminf inequality, completing (14).

For completeness, (14) is uniform over \(t\) in every fixed compact subinterval \([\tau,T]\) of \((0,\infty)\), for fixed \(\lambda,R\). The explicit interval masses and density in (6) depend continuously on \(t\) there, with uniformly bounded total variation. The functions \(g_t\) and \(k_t\) are uniformly equicontinuous on their compact parameter domains. The same atomic replacements thus give both scalar convergence estimates uniformly in \(t\); the exact energies \(C(t)\ge1\) are uniformly bounded above on \([\tau,T]\). Ratios converge uniformly, and the pointwise upper bound is already exact. No rate of inversion of a changing-size kernel matrix is used.

### 4.2. A taxicab star realizes the radial grid in the limit

For integers \(N\ge1\), define the finite metric space
\[
 X_{m,N}=\{0\}\cup
     \{s_j e_i:1\le j\le m,\ 1\le i\le N\}\subset\ell_1^N
\]
with original taxicab metric and basepoint \(o=0\). Its radius is \(R\), and it has negative type. Under (1), the metric between different-ray points in shells \(j,k>0\) is
\[
 d_\lambda(s_j e_i,s_k e_{i'})
     =s_j+s_k+\lambda|s_j-s_k|\quad(i\ne i').
\]
For points on the same ray it is \((1+\lambda)|s_j-s_k|\). When either shell is the center the first distance formula gives the exact distance as well.

Take any shell weights \(w_j\), with \(w_0\) on the center and \(w_j/N\) on the \(N\) vertices of shell \(j>0\). They give a signed competitor in (2) with mass \(\sum_j w_j\). The kernel energy equals
\[
 \begin{split}
 {\cal E}_{m,N}
 &=\sum_{j,k=0}^m w_jw_k e^{-t(s_j+s_k)}k(s_j,s_k)\\
 &\quad+\frac1N\sum_{j,k=1}^m w_jw_k
  \bigl(e^{-(1+\lambda)t|s_j-s_k|}
      -e^{-t(s_j+s_k)}k(s_j,s_k)\bigr).
 \end{split}
 \tag{15}
\]
The second line is a genuine signed correction; its absolute value is bounded by \(N^{-1}(\sum_j|w_j|)^2\). Hence for each fixed grid and signed weights \(w_j\), its energy tends to that of the first line as \(N\to\infty\).

Set \(w_j=u_j g_j\), so \(w_j e^{-t s_j}=u_j\). Then the limiting Rayleigh ratio in (15) is exactly that of (13). In particular fix a maximizing \(u=K^{-1}g\) in (13); it is nonzero and its limiting denominator is positive. Taking \(N\to\infty\),
\[
 \liminf_{N\to\infty}\operatorname{Mag}(X_{m,N},t d_\lambda)
 \ge C_{\{s_j\}}(t).
 \tag{16}
\]
Combining (14), (16), and the universal upper bound establishes optimality at each positive scale, already over finite taxicab metrics.

### 4.3. One sequence works locally uniformly in scale

Choose successively finer equal grids \(\{s_j=jR/m\}_{j=0}^m\), and an integer \(N_m\to\infty\) sufficiently fast as follows. Work on \(I_m=[1/m,m]\) (for \(m=1\) it is the singleton \(\{1\}\)). Use the grid-atomic replacements of the explicit interval measure from the proof of (14), so the shell weights \(w_j(t)=u_j(t)e^{t s_j}\) are well-defined for every \(t\in I_m\). At fixed \(m\), their total variation sum is bounded uniformly on \(I_m\) because the explicit signed measures (6) have bounded total variation there and \(e^{ts}\le e^{mR}\). Choose \(N_m\) so large that the absolute signed correction in (15) is at most \(1/m\) uniformly on \(I_m\). This is possible using the displayed bound on that correction. The choices of grids and integers depend on \(\lambda,R,m\) but do not depend on a subsequently chosen \(t\).

For each fixed \([\tau,T]\subset(0,\infty)\), eventually \([\tau,T]\subset I_m\); the grid-atomic replacements converge in the two required kernel scalar expressions uniformly on \([\tau,T]\), by the proof of (14). The signed correction in (15) tends to zero uniformly as well. The resulting Rayleigh ratios therefore tend uniformly to \(C(t)\) there, since \(C(t)\ge1\). The upper bound (3) sandwiches the actual magnitudes between these ratios and \(C(t)\). Taking \(X_m=X_{m,N_m}\) proves (4) and the stronger locally uniform sharpness assertion.

The construction proves a supremum over finite negative-type spaces of fixed basepoint radius, not attainment of the universal bound by a single compact space at every \(t\). For \(R=0\) the one-point space attains it trivially.

## 5. Scope

The preceding radial-regularization theorem is retained as the conceptual squared-distance spherical mechanism for negative type, and its affine graph specialization to positive compact convex \(L_1\) sets still applies. The present exact all-scale estimate depends only on a positive-definite kernel at the given scale and an explicit one-dimensional interval potential. It neither presumes scale monotonicity nor changes the original counterexample priority already established by He. No statement is made that a metric failing positive definiteness at a scale must become positive definite there after this perturbation.

The sharp universal coefficient is a function of the basepoint radius \(R\) and the allowed multiplicative perturbation parameter \(\lambda\); choices of a different supplied basepoint may improve an instance-specific bound. Sharpness in (4) is for this radial-augmentation operation, not for every possible \(1+\lambda\)-distortion modification of a metric.

