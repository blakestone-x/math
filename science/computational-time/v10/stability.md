# Two spectral curves survive loss of multiplicity and bounded noise

## 1. The experiment

A spectrometer may report a single peak where several eigenvalues coincide. In a rotationally symmetric model the first repeated level supplies essential information about the angular geometry. Does losing the multiplicity destroy this information?

We propose that **even unordered sets of distinct peaks suffice**. We prove a uniform Lipschitz comparison between two observation models, derive sharp deterministic recovery exponents for the metric and the potential, and give a sufficient finite sampling grid. No lower bound on the distance between a radial level and an angular level is required. They may even coincide on intervals.

Use the [model and angular reduction of release 9](../v9/balls.md), in dimension $n\ge2$ with radius normalized to one. Let $m\ge1$ be an integer. The manifold and radial potential have the form
$$
     dx^2+f(x)^2d\Omega_{n-1}^2,\qquad f(x)=xA(x),\qquad U(x).
$$
Take smooth even profiles at zero with $A(0)=1$ and on $[0,1]$ require
$$
   A\ge M^{-1},\qquad \|A\|_{C^{m+2}}\le M,\qquad \|U\|_{C^m}\le M
$$
for fixed $M>1$. Use the maximum of derivative sup norms. Put $w=A^{(n-1)/2}$ and
$$
 \begin{aligned}
  Q_0&=U+\frac{w''+(n-1)w'/x}{w},\\
  Q_\ell&=Q_0+\ell(\ell+n-2)\frac{A^{-2}-1}{x^2},\qquad \ell\ge1.
 \end{aligned}                                                     \tag{1}
$$
Each $Q_\ell$ has a uniform $C^m$ bound for fixed $\ell$. This follows by Taylor's integral remainder, using the evenness conditions. In degree $\ell$ the radial equation reduces to a flat radial Schrödinger equation in dimension $d=n+2\ell$ with potential $Q_\ell$. Indeed multiplication by $w$ flattens the radial measure and one writes the resulting amplitude as $x^\ell v$ to remove the flat centrifugal term. The energy identities hold first on interior tests and then by the point cutoff argument of release 9.

For $0<R\le1$ use eigenvalues of the Dirichlet operator $-\Delta_g+U$ on the centered ball multiplied by $R^2$. Write $E_0(R),E_1(R)$ for the scaled ground values in degrees zero and one, respectively. They are the overall first and first repeated levels. Denote the lowest Dirichlet eigenvalue of the flat unit ball of dimension $d$ by $c_d$. Fix a finite ceiling
$$
                   H>1+c_{n+2}+\sup\|Q_1\|_\infty,
$$
where the supremum is over the class. Let $\Sigma(R)$ consist of all scaled eigenvalues below $H$, with one marker at $H$. This is a finite **set**, with all labels and multiplicities erased. Clipping avoids discontinuities when levels leave the window.

**Proposed theorem.** For two models put
$$
 \eta=\sup_R d_{\rm Haus}(\Sigma(R),\widetilde\Sigma(R)),\qquad
 D=\max_{\ell=0,1}\sup_R|E_\ell(R)-\widetilde E_\ell(R)|.
$$
There is a constant $C=C(n,m,M,H)$ such that
$$
             C^{-1}D\le\eta\le CD.                                \tag{2}
$$
With differences denoted by $\Delta$, the following exponents are sharp as $\eta\downarrow0$.
$$
 \begin{aligned}
       \|\Delta A^{(j)}\|_\infty &\le C\eta^{(m+2-j)/(m+5)}
                        &&(0\le j\le m+1),\\
       \|\Delta U\|_\infty &\le C\eta^{m/(m+5)} .
 \end{aligned}                                                     \tag{3}
$$
The same sharp powers hold for the corresponding derivatives of $f$. If only the sampled radii
$$
       R_i=(i/N)^{(m+3)/2},\qquad i=1,\ldots,N
$$
are available, replace $\eta$ on the right in (3) by the maximum sampled Hausdorff distance plus $N^{-(m+3)}$. This grid suffices for the continuous-data noise rates when $N\ge\epsilon^{-1/(m+3)}$ at noise level $\epsilon$. We do not claim optimal sample complexity.

Constants depend on a priori bounds. Without a fixed common class there is no fixed window of low peaks guaranteed to work, as the [counterexample in Section 5 of the earlier paper](../v9/balls.md) illustrates. The present proof uses the forward identities of [the horn analysis](../v9/horn.md), Sections 2–4. It does not require its surjectivity argument.

## 2. A weak estimate that costs exactly three derivatives

Consider one flat radial ground curve in dimension $d\ge2$ for a real potential $Q$ with bounded $C^m$ norm. Use $t=\log R\le0$ and write $E$ for the scaled ground curve after adding one common constant $C_0$ to the two potentials so that $Q+C_0\ge0$. This adds $C_0 e^{2t}$ to each curve and does not change the difference. Let $\epsilon=\sup_{t\le0}|\Delta E|$.

Use the positive zero-energy solution
$$
 u''+(d-1)u'/x=(Q+C_0)u,\qquad u(0)=1,\quad u'(0)=0.
$$
It exists by the integral equation for $u'$ in Section 2 of the earlier ball proof. It is nondecreasing and $u'(x)/u(x)\le Cx$, by integration from zero. The horn area is $x^{d-1}u^2$. In the notation of the horn proof,
$$
   r=r_*+e^t u'(e^t)/u(e^t),\quad r_*=(d-2)/2,\qquad
   P=e^{2t}(Q(e^t)+C_0)=r'+r^2-r_*^2.                              \tag{4}
$$
From now until Section 4 primes on log-coordinate functions refer to log radius. We have $r-r_*=O(e^{2t})$, also for all its derivatives through order $m+1$, by (4) and induction. These inputs satisfy uniform bounds and growth conditions for the horn proof.

We need the following estimate. For any $b\le0$ and a test function $\phi$ on $(-\infty,b]$, set $\psi=(r+\tilde r)\phi-\phi'$. Suppose $\psi(b)=0$, $\psi,\psi',\psi''$ are integrable, $\psi,\psi'$ vanish at minus infinity and $[\phi\Delta r]_{-\infty}^b=0$. For smooth tests satisfying these conditions,
$$
    \left|\int_{-\infty}^b\phi\,\Delta P\,dt\right|
            \le C\epsilon\left(|\psi'(b)|+\sum_{j=0}^2\|\psi^{(j)}\|_1\right).
                                                                        \tag{5}
$$
The important point is linear dependence on the error in **values alone**, even when the test is the product of two eigenfunctions.

Here are details. Denote by $q=2-E'/E$ the scaled pole residue divided by the pole position. The horn proof gives positive upper and lower bounds on $q,E$, and nonnegative sequences $Y_j$ with $y_j=Y_j-Y_{j+1}\ge0$ decaying uniformly exponentially. With $S=Y_1$ and $g=E/q^2$, one has
$$
 \begin{aligned}
  r&=q(S-1/2)-q'/(2q),\qquad Y'=q\mathcal F(Y,g),\\
  \mathcal F_j(Y,g)&=g\mathbf1_{j=1}-(j+1)Y_j-3\sum_{k>j}Y_k-SY_j
                         +\sum_{i<j} y_iY_{j-i}.
 \end{aligned}                                                      \tag{6}
$$
In particular $q',E'$ are uniformly bounded. The field, its time derivative along the solution and $Y'$ decay exponentially in the sequence index, possibly with a reduced exponent, by these formulas.

Write $T=\Delta Y$, $a_i=y_i+\tilde y_i$. Then
$$
 \begin{aligned}
 (L T)_j&=-(j+1)T_j-3\sum_{k>j}T_k
                       -(\sum_i a_i)T_j+\sum_{i<j}a_i T_{j-i},\\
 T'&=q L T+\Delta E\,e_1/q-(\Delta\log E)'V,\\
 V&=\mathcal F(\tilde Y,\tilde g)-\frac{\tilde E(q+\tilde q)}{q\tilde q^2}e_1 .
 \end{aligned}
$$
Here $e_1$ is the first coordinate vector. These identities follow by subtraction using $\Delta q=-(\Delta\log E)'$. The quadratic terms in (6) subtract to the last two terms of $L T$, by telescoping the consecutive drops. Both together are dissipative, since $a_i\ge0$ and each shift has norm one. The other terms give
$$
 \langle Z,LZ\rangle\le -\sum_j(j-1/2)Z_j^2-\tfrac32(\sum_j Z_j)^2
$$
for any exponentially decaying real $Z$. Instead of estimating $\Delta q$ pointwise, use $Z=T+(\Delta\log E)V$. This satisfies
$$
       Z'=q LZ+\Delta E\,e_1/q+(\Delta\log E)(V'-q LV).
$$
The last two terms have norm at most $C\epsilon$ by exponential summability. The norm inequality with rate $\inf q/2$ integrated from the infinite past gives $\sup\|Z\|_2\le C\epsilon$, since these trajectories are bounded. Thus
$$
                       \sup|\Delta S|\le C\epsilon .                 \tag{7}
$$
This integration by parts in the tail evolution is what avoids the loss of a derivative in the nonlocal term.

Let $B=\Delta\log E$ and $W=\int_0^1(v q+(1-v)\tilde q)^{-1}\,dv$. We have $\|B\|_\infty\le C\epsilon$, and $W,W'$ are uniformly bounded. Equations (4) and (6) now yield
$$
  \int\phi\,\Delta P=\int\psi\,\Delta r,\qquad
  \Delta r=q\Delta S-(\tilde S-1/2)B'+\tfrac12(WB')' .
$$
Use (7) for the first term, integrate once in the second, and twice in the last. Only the endpoint cost bounded by $C\epsilon|\psi'(b)|$ remains besides the integrals in (5). This proves (5).

## 3. Predicting excited levels without resolving a crossing

First apply (5) with a test compactly supported inside a bounded log interval. It gives an error bounded by $C\epsilon$ times the sum of the $L^1$ norms of the first three derivatives and the test itself. In particular as $\epsilon\to0$ the two $Q$ profiles approach each other uniformly. To see this before deriving a rate, extract uniformly convergent subsequences using the $C^1$ bound. The limiting difference is zero on $(0,1)$ by (5), and at both ends by continuity.

For each fixed radial index $k$ in dimension $d$, its scaled eigenvalue curve is **Lipschitz in the scaled ground curve in sup norm**. In fact the same estimate applies to a pair of potentials if their difference satisfies (5) in the compact-test form and in the endpoint form used below. Scale the radius to one, $y=x/R$, and take the two normalized regular radial eigenfunctions $v,\tilde v$ in $L^2((0,1),y^{d-1}dy)$ at that index. Choose signs positive at the center. Their overlap is bounded below by $1/2$ for sufficiently small data differences. Indeed the scaled potentials $R^2 Q(Ry)$ lie in a compact closure in the uniform norm. Radial levels are simple, so normalized regular eigenfunctions vary continuously there. This also follows from the integral equation for the solution with central value one, since eigenvalues are continuous by the variational principle. The already proved uniform closeness of the two potentials gives the overlap claim.

Subtract the two weak eigenvalue equations. The scaled eigenvalue difference times the overlap equals
$$
    \int_0^1 R^2\Delta Q(Ry)v(y)\tilde v(y)y^{d-1}\,dy
       =\int_{-\infty}^b\phi(s)\Delta P(s)\,ds,
    \quad \phi(s)=y^{d-2}v(y)\tilde v(y),\quad y=e^{s-b},\quad b=\log R.
$$
Here $\phi(b)=\phi'(b)=0$. The normalized functions are uniformly bounded with $v'(y)=O(y)$ in the ordinary radius coordinate, by the regular integral equation and compactness. In the log coordinate their first three derivatives are $O(y^2)$ by the equation
$$
 v_{ss}+(d-2)v_s=y^2(R^2 Q(Ry)-E_k)v,
$$
where $E_k$ is the corresponding scaled eigenvalue. The bounds on $\phi$ and its first three derivatives thus give a uniform right side in (5) times $\epsilon$ for $d>2$. For $d=2$ the test can tend to a constant at minus infinity, but $r_* =0$ and hence $\psi,\psi',\psi''=O(y^2)$ there and $\phi\Delta r\to0$. This proves the Lipschitz claim for all $d\ge2$.

The same proof predicts **all bounded angular and radial indices** from $E_0,E_1$. Indeed (1) expresses each $Q_\ell$ as a fixed linear combination of $Q_0,Q_1$. Apply (5) separately to those two differences with the new product test in dimension $n+2\ell$. For $\ell\ge1$ the test decays exponentially and the two versions of $\psi$ both have uniform bounds. The remaining case $\ell=0$ was proved above. For large errors use the elementary bound on eigenvalue changes from the sup norm of the potential.

Only boundedly many indices can contribute below $H$, uniformly over the class. The scaled radial kinetic energy is nonnegative, scaled $U$ is bounded below by $-M$ and the angular contribution is at least $\ell(\ell+n-2)/M^2$. This bounds $\ell$. For each such degree (1) and comparison with the free radial levels bound the radial index. Pair levels by these indices and clip at $H$. The Hausdorff distance between the resulting sets is at most the largest paired difference. This proves $\eta\le CD$.

### Removing the labels

Conversely the least peak gives $E_0$ to within $\eta$. The preceding argument gives every relevant radial level within $C\eta$ of its counterpart at every radius. Write $\alpha=E_1$, $\tilde\alpha=\tilde E_1$. In each model the next **nonradial** spectral value above $\alpha$ is uniformly separated from it. The next degree-one radial index is separated by simplicity and compactness. Every higher degree is separated by the uniform lower bound on its excess angular energy over degree one. This comparison of lowest levels uses the common form core away from the pole. Also $\alpha<H-1$. Among radial values near this window there is a uniform gap between distinct radial indices, again by simplicity and compactness. Take a common positive gap bound $\gamma\le1$ for these assertions, enlarging the radial window to $H+1$ if necessary.

Suppose $|\alpha-\tilde\alpha|<\gamma/4$ at some radius, but this difference exceeds $\eta$. For small $\eta$ the only possible peak of the second model within $\eta$ of $\alpha$ is radial. Likewise $\tilde\alpha$ must be near a radial peak of the first model. These two radial indices must be the same, since the corresponding radial levels match within $C\eta$ and distinct indices are separated by $\gamma$. Hence
$$
                  |\alpha-\tilde\alpha|\le(2+C)\eta .
$$
At radius zero both limits equal $c_{n+2}$. By continuity the difference can never reach $\gamma/4$ when $(2+C)\eta<\gamma/4$. This proves (2), with the large-error case again following from boundedness. The proof does not use a transversality assumption at any crossing.

## 4. Recovery in physical distance

We spell out how (5) handles the pole without dividing a uniform error by $x^2$ at zero. If $Q$ has bounded $C^m$ norm, we claim
$$
     \|\Delta Q\|_\infty\le C\epsilon^{m/(m+3)}.                  \tag{8}
$$
At $x\ge h$ use a smooth signed kernel $K$ compactly supported inside $(x-h/2,x-h/4)$, reproducing evaluation at $x$ on polynomials through degree $m-1$. For $x<h$ use support in $(h,2h)$ with evaluation at $x$. Assume $0<h<1/3$. Such kernels satisfy $\|K^{(k)}\|_1\le C h^{-k}$ uniformly. Scale to a fixed interval and multiply a fixed positive interior bump by a polynomial, solving the moment equations by the invertible weighted Gram matrix. Evaluation takes place at a bounded rescaled distance in both cases.

Use $\phi(s)=y^{-1}K(y)$, $y=e^s$, in (5) to average $\Delta Q$ in the physical variable. Its first three derivative norms and its own norm in $L^1(ds)$ sum to at most $C X^{-2}(X/h)^3\le C h^{-3}$ where $X=\max(x,h)$. Taylor's theorem thus bounds $\Delta Q(x)$ by $C(\epsilon h^{-3}+h^m)$. Choose $h=\epsilon^{1/(m+3)}$ to obtain (8).

The additional smoothness of the metric is crucial. Set
$$
           F=x^2(Q_1-Q_0)=(n-1)(A^{-2}-1).
$$
This has a uniform $C^{m+2}$ bound although each individual potential has only a $C^m$ bound. Use the same kernel construction to reproduce derivative $j$ at $x$ on polynomials through degree $m+1$. This costs an extra factor $h^{-j}$ in all kernel bounds. Now use $\phi(s)=y K(y)$ in the two instances of (5) and subtract. The terms with the spectral shift cancel in differences. We obtain
$$
       \|\Delta F^{(j)}\|_\infty
           \le C(D h^{-3-j}+h^{m+2-j}).
$$
Choosing $h=D^{1/(m+5)}$ and solving for $A$ proves the first estimate of (3), by the chain rule and $A$ bounded above and below. Multiplication by $x$ gives the estimate for $f$. Equation (1) now proves the estimate for $U$ using (8) for $Q_0$ and $\|\Delta w'/x\|_\infty\le\|\Delta w''\|_\infty$ from $w'(0)=0$. This completes the upper estimates.

## 5. Finite sampling

For a scaled radial ground curve in either dimension $d=n,n+2$, we have the uniform bounds, in $t=\log R$,
$$
      |\partial_t^j(E(t)-c_d)|\le C e^{2t},\qquad 0\le j\le m+3.     \tag{9}
$$
The harmless common shift has the same bounds. Here are details of the gain of three derivatives at small radii.

In the compact operator representation of [the horn proof](../v9/horn.md), translate the endpoint to zero. On $s<a<0$ the integral kernel and trace vector are
$$
      K_t(s,a)=\exp\left(a-\int_s^a[1+r(t+v)]\,dv\right),
       \qquad p_t(s)=\exp\left(-\int_s^0[1+r(t+v)]\,dv\right).
$$
The kernel vanishes elsewhere. Both differ from the corresponding constant-$r_*$ objects by $O(e^{2t})$ in Hilbert–Schmidt and vector norm, since the integral of $|r(t+v)-r_*|$ on the whole negative half-line is $O(e^{2t})$. The same estimates hold for derivatives through order $m+1$ by (4), differentiating under the integrals using exponential domination. The kernel norm gives $E=\|K_t\|^{-2}$ and the meromorphic response is
$$
     -z\langle p_t,(1-zK_t K_t^*)^{-1}p_t\rangle.
$$
The simple first pole, its residue and its regular Laurent term have the same derivative estimates relative to the constant input. Indeed on a fixed small circle about the free first pole for sufficiently negative $t$, the resolvent and its derivatives differ from the free ones by $O(e^{2t})$ by differentiation of the inverse. Contour integration gives the residue and the pole via its first moment. Inserting one factor $(z-E)^{-1}$ gives the regular Laurent term $B_1$. On the remaining compact range use circles centered at each actual pole with a uniform small radius and fixed during local differentiation, by the uniform gap and positive residue. This gives (9) through $m+1$ for $E$, and the same estimates relative to their free values for $q$ and $B_1$. Now $q'=q(q-2r-2B_1)$ gives the estimate through $m+2$ for $q$. Finally $E'=(2-q)E$ gives (9). These are forward estimates, independent of the global range claim in release 9.

Let $\eta_N$ be the sampled distance and $\epsilon_N=\eta_N+N^{-(m+3)}$. For either curve its values at the log grid determine it up to $O(\epsilon_N)$ on the whole half-line whenever the corresponding grid differences are $O(\epsilon_N)$. Indeed for $R<R_1$ use (9) at order zero. Between nodes $i,i+1$ interpolate using $m+3$ consecutive nearby nodes including these two. For $N\ge m+3$ their log spacings are comparable to $1/i$ up to constants depending on $m$, and the Lagrange weights stay bounded. The derivative in the remainder is $O((i/N)^{m+3})$ by (9). Hence the interpolation error is $O(N^{-(m+3)})$.

Apply this first to the lowest peaks and predict the radial levels as in Section 3 with error $O(\epsilon_N)$. At any node where $|\alpha-\tilde\alpha|<\gamma/4$ the peak comparison in that section gives an $O(\epsilon_N)$ difference. At the first node this proximity holds by (9). It propagates from node to node because each angular ground curve changes by at most $C/N$ between consecutive nodes, by integrating (9). Here take $N$ sufficiently large and $\epsilon_N$ sufficiently small, absorbing the remaining cases into the constants. Thus the degree-one ground difference is $O(\epsilon_N)$ at every node and finally on the continuum by interpolation. Section 4 proves the sampled version of (3).

## 6. Sharpness and minimax interpretation

All exponents in (3) can be attained by a perturbation in one thin shell near the outermost radius. Start with $A=1$ and $U=0$. Take a fixed nonzero nonnegative smooth function $\chi$ supported in $(1/4,3/4)$ and put
$$
   \widetilde A=1-\beta h^{m+2}\chi((1-x)/h),\qquad
   \widetilde U=-\frac{\widetilde w''+(n-1)\widetilde w'/x}{\widetilde w}.
$$
For fixed sufficiently small $\beta>0$ and small $h$, all class bounds hold. The radial potential $Q_0$ stays exactly zero. Every fixed angular potential changes by $O(h^{m+2})$ supported in $[1-h,1]$. The sup differences of the $j$-th derivatives of $A$ and $f$ are of order $h^{m+2-j}$. The potential difference is of order $h^m$ since the leading term is a nonzero multiple of $h^m\chi''((1-x)/h)$.

For $R\le1-h$ the operators agree. For $R>1-h$ and any relevant angular and radial indices, subtract the two normalized flat equations as in Section 3. Uniform closeness gives overlap at least $1/2$ in absolute value. Each normalized radial factor is bounded by $C(R-x)$ on the shell up to the boundary because it vanishes at $R$, $R$ is bounded away from zero and the normalized first derivatives are uniformly bounded. The integral therefore costs $O(h^{m+2}h^3)$, including the shell width and both vanishing factors. Pairing and clipping give $\eta\le C h^{m+5}$. This proves sharpness even if each peak in the fixed window were individually labeled. The restriction to a fixed window matters.

For deterministic errors of Hausdorff size at most $\epsilon$, an estimator can select any admissible model consistent with the data within that tolerance. Two such models have distance at most $2\epsilon$. The estimates prove the upper minimax rates both for continuous observations and for the stated sufficiently fine grid. No efficient search algorithm is claimed. For a lower bound take $h=c\epsilon^{1/(m+5)}$ in the construction, with $c$ small. The two data sets are within $\epsilon$ even using all radii. The first model's exact observations are admissible for either truth, so one error is at least half the parameter separation by the triangle inequality. In particular for $m=1$ the sharp sup norm exponents are $1/2$ for the warping function and $1/6$ for the potential. These are rates over the specified bounded classes, with no probabilistic measurement assumptions.

This is a proposed proof for independent review. It uses an entire radius family with a common known center. It does not address the usual fixed-domain inverse spectral problem. It also leaves open the optimal tradeoff between the number of radii and attainable accuracy.

## 7. Two diagnostics

[The test script](stability_check.py) first uses dimension three, $A=(1+40x^2)^{-1/2}$ with the compensating potential that gives $Q_0=0$. Thus $Q_\ell=40\ell(\ell+1)$. At 403 scaled radii, including the radius-zero limit and two exact crossings with radial overtones, it erases multiplicities, clips at 120 and perturbs peaks by at most $0.002$. A simple continuation using the known radial spectrum in this control example recovers the angular ground curve with maximum sampled error $0.0019$. This checks a special case of peak tracking, without a general algorithm for estimating radial levels in noise.

The second diagnostic puts $Q_0=0$, $Q_1=2h^3\chi((1-x)/h)$ with a smooth bump and uses $A=(1+x^2 Q_1/2)^{-1/2}$. The first angular energy at radius one is computed by shooting through the shell. The smallest two widths tested, $0.04$ and $0.03$, give an effective power $5.9956$ for the energy shift, near the prediction of six. Dividing by $h^6$ should give $4c_5\int t^2\chi(t)\,dt$ in the limit. Indeed the product of the two normalized radial factors divided by squared boundary distance tends uniformly on the shell to the squared free boundary derivative $2c_5$, by continuity of the normalized initial-value solutions and the endpoint derivative of $c_5/R^2$. These finite floating-point checks do not certify the inequalities.
