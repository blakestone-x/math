# Sharp joint root-spectrum concentration and the functional Gaussian limit for Bayesian graph Laplacians

Blake Stone — January 1, 2027

## Abstract

For the Poisson-observation gamma-posterior graph Laplacian of Aldous, we establish a sharp dimension-free Gaussian concentration theorem for the *entire vector of square roots of its eigenvalues*. The theorem holds both after averaging over observations and conditionally on any observed count matrix, for every real pseudocount shape \(\alpha\ge1/2\), every finite graph and arbitrary nonnegative rates. Every 1-Lipschitz function of the ordered root-spectrum vector has a sub-Gaussian variance proxy \(1/(t+b)\), with no graph-size factor; the constant is universally sharp. Root-spectral empirical Wasserstein statistics gain an additional factor \(1/(n-1)\). The exact representation by a noncentral Bessel radius is the mechanism: contraction of the one-dimensional Bessel drift transfers Gaussian concentration to the weighted-incidence singular values. We also give, for every \(\alpha>0\), the fixed-graph functional central limit theorem under the natural shared marked-Poisson posterior coupling, including every possibly multiple eigenvalue cluster, its spectral projector, the observation/posterior fluctuation decomposition, and the conditional posterior matrix limit. The bias-corrected gap has an exact strictly negative mean-bias coefficient at order (t^{-1/2}) for a multiple gap and (t^{-1}) for a simple gap on every connected graph with at least three vertices. These are refinements of our previous exact December 24 answers to Aldous's two fixed-time questions, not priority claims for those earlier results.

## 1. Source, corrected model and previous work

Aldous's open-problem page [A] asks about concentration near the mean and observation time for the gap of a Bayesian graph Laplacian under Poisson observation counts. The source's displayed posterior density is not normalized as written; at positive time the normalized flat-prior interpretation is gamma with shape count plus one and rate \(t\), while its exponential(1) initial prescription is consistent with the proper exponential prior and gamma rate \(t+1\). Our prior [S] already explicitly corrected these points and solved the fixed-time concentration and observation-time questions for arbitrary all-pairs graphs and known-support variants, including a time-uniform marked-process bound. Its proof is based on exact matrix cumulants and relative spectral approximation. Its all-pairs concentration, sharp star scales, and normalization correction are prior and not re-claimed here; [S2] and [S3] further establish sharp star critical fluctuations.

We instead study the distribution of the complete root spectrum, conditionally as well as unconditionally, and the process-level fluctuation limit at a fixed graph. These do not follow just by applying the earlier relative spectral bound, which includes dimension and graph spectral factors.

Let \(G\) be a finite \(n\)-vertex undirected graph, \(n\ge2\), with specified edge family \(E\) and true rates \(a_e\ge0\). We may include zero-rate pairs, covering the all-pairs model, or keep only the known support. The true positive Laplacian is
\[
 L=\sum_{e\in E}a_e v_e v_e^{\mathsf T},\qquad
 v_{\{i,j\}}=e_i-e_j.
\]
Assume \(L\) is positive definite on \(H=\mathbf1^\perp\) (the true graph is connected). All concentration arguments also allow a disconnected true graph when the posterior uses the stated edge set; for the process limit we use connectivity. Let \(d=n-1\), and regard restrictions to \(H\) as symmetric \(d\times d\) matrices.

Observe independent counts \(N_e(t)\sim\operatorname{Pois}(t a_e)\) and conditionally draw
\[
 X_e(t)\mid N_e(t)\sim\operatorname{Gamma}(N_e(t)+\alpha,\ {\rm rate}\ s),
 \qquad s=t+b>0,\quad \alpha>0,\ b\ge0,
\tag{1}
\]
independently across edges. The common shape \(\alpha\) includes the two source interpretations \(\alpha=1,b=0\) and \(\alpha=b=1\). For all-pairs sampling the zero true rates simply have count zero. Let
\[
 \widehat L(t)=\sum_e X_e(t)v_e v_e^{\mathsf T},\qquad
 R(t)=(\sqrt{\widehat\lambda_1(t)},\ldots,
                 \sqrt{\widehat\lambda_d(t)}) ,
\tag{2}
\]
where the \(\widehat\lambda_i(t)\) are the eigenvalues on \(H\) in nondecreasing order. Thus the first coordinate of \(R(t)\) is the square root of the gap. No dependence between posterior draws at different times is needed in Sections 2–4.

## 2. Exact concentration theorem and Bessel representation

**Theorem 1 (sharp root-spectrum concentration).** Suppose \(\alpha\ge1/2\). For every \(t\ge0\) with \(s=t+b>0\), every such graph and rates, and every 1-Lipschitz function \(F:\mathbb R^d\to\mathbb R\) in Euclidean norm,
\[
 E\exp\{\theta(F(R(t))-E F(R(t)))\}
                  \le \exp(\theta^2/(2s)),\qquad\theta\in\mathbb R.
\tag{3}
\]
The same inequality holds conditionally on any fixed observed count vector \(N(t)\), with both expectations in (3) taken in that conditional posterior law. In particular,
\[
 \operatorname{Var}(F(R(t)))\le1/s,\qquad
 \Pr(|F(R(t))-EF(R(t))|\ge u)\le2e^{-su^2/2}\quad(u>0),
\tag{4}
\]
and likewise conditionally. The proxy \(1/s\) is best possible uniformly over graphs and rates, even for the first coordinate. For conditional laws the same proxy is also optimal in the universal sub-Gaussian mgf/tail sense.

The proof begins with a one-dimensional fact. A Bessel process of dimension \(\delta>0\) started at \(r\ge0\) is the nonnegative square root of the unique nonnegative squared-Bessel diffusion
\[
 dY_u=2\sqrt{Y_u}\,dB_u+\delta\,du,\qquad Y_0=r^2 .
\]
Its elementary Laplace transform at time 1 is
\[
 E e^{-\eta Y_1}
       =(1+2\eta)^{-\delta/2}
          \exp\{-r^2\eta/(1+2\eta)\},\qquad \eta\ge0.
\tag{5}
\]
This is the classical squared-Bessel transform, obtained for example by applying Itô's formula to the backward exponential solution with parameter \(\eta/(1+2(1-u)\eta)\). The resulting bounded martingale proves the identity. Thus if \(U\) is a Bessel radius of dimension \(2\alpha\) at time 1 from \(r=\sqrt{2t a_e}\),
\[
                  X_e(t)\stackrel d= U^2/(2s).
\tag{6}
\]
Indeed (5) gives exactly the Laplace transform
\((1+z/s)^{-\alpha}\exp[-t a_e(z/s)/(1+z/s)]\)
of the gamma law mixed with the Poisson count in (1). Conditionally on the count \(N_e(t)=m\), the corresponding representation is instead a Bessel radius of dimension \(2(m+\alpha)\) from zero. All radii can be taken independently. We use this identity only for the marginal law at the specified observation time, not as an identification of the inter-time posterior process.

When \(2\alpha\) is a positive integer, (6) is just the norm of independent standard Gaussians with an initial shift in the first coordinate, divided by \(\sqrt{2s}\). In particular the source case \(\alpha=1\) has the simple exact representation
\[
 X_e(t)\stackrel d=
 \frac{(Z_{e,1}+\sqrt{2t a_e})^2+Z_{e,2}^2}{2s},
\tag{7}
\]
for standard independent real Gaussians. The next lemma extends this contraction feature to every real dimension at least one, including dimensions below two where the Bessel radius can hit zero.

## 3. Gaussian contraction of Bessel radii in real dimensions

**Lemma 2.** Let \(U_1,\ldots,U_m\) be independent time-1 Bessel radii of arbitrary dimensions \(\delta_j\ge1\), with nonnegative deterministic initial radii. For any 1-Lipschitz function \(f:\mathbb R^m\to\mathbb R\),
\[
 E e^{\theta(f(U)-E f(U))}\le e^{\theta^2/2}
                         \quad(\theta\in\mathbb R).
\tag{8}
\]
The constant is independent of the dimensions, initial radii and number of radii.

We give a finite-Gaussian approximation proof so that no subtle path-space extension is needed. In dimension \(\delta=1\), \(U\) has law \(|r+Z|\) for a standard normal \(Z\), a 1-Lipschitz function of \(Z\). This handles the reflecting zero endpoint directly.

For \(\delta>1\), put \(c=(\delta-1)/2>0\). The nonnegative Bessel solution satisfies
\[
 R_u=r+B_u+\int_0^u c/R_v\,dv,\qquad0\le u\le1 .
\tag{9}
\]
The integral is finite almost surely, also when \(r=0\), and the zero set has Lebesgue measure zero. These classical Bessel SDE facts for dimensions \(>1\) can be checked directly here, including \(1<\delta<2\) where the nonnegative radius may hit zero. Indeed the squared-Bessel version of (5) at any time \(v>0\) gives
\[
 Y_v\stackrel d= 2v\,\operatorname{Gamma}\big(\delta/2+\operatorname{Pois}(r^2/(2v)),1\big).
\]
The conditional gamma shape is at least \(\delta/2>1/2\), hence by additivity and monotonicity of the negative half moment,
\[
 E Y_v^{-1/2}\le (2v)^{-1/2}
          \frac{\Gamma((\delta-1)/2)}{\Gamma(\delta/2)}.
\]
Thus \(\int_0^1 1/R_v\,dv<\infty\) almost surely, and the same marginal law has no atom at zero for \(v>0\); its occupation time at zero is consequently zero by Fubini. Apply Itô's formula to \(\sqrt{Y_v+\zeta}\), \(\zeta>0\). The diffusion coefficient is \(\sqrt{Y_v/(Y_v+\zeta)}\) and the drift is \(\delta/(2\sqrt{Y_v+\zeta})-Y_v/(2(Y_v+\zeta)^{3/2})\). The first tends to 1 almost everywhere in time and in the stochastic-integral \(L^2\) norm by bounded convergence, and the latter tends to \(c/R_v\) dominated by \((\delta+1)/(2R_v)\) almost everywhere. Doob's inequality and dominated convergence of the drift integrals give (9) on the entire time interval, not only up to its first zero. This is also the standard real-dimension SDE of [RY, Chapter XI]; [PP, Section 2] gives the classical squared-Bessel definition and zero-set properties.

For \(\varepsilon>0\) on the real line define the bounded Lipschitz decreasing drift
\(b_\varepsilon(x)=c/\max(x,\varepsilon)\).
Solve
\[
 R_u^\varepsilon=r+B_u+\int_0^u b_\varepsilon(R_v^\varepsilon)\,dv
\tag{10}
\]
with the same Brownian path. For this bounded Lipschitz drift the equation is an ordinary integral equation with a continuous forcing, so the solution exists pathwise uniquely, with standard uniform Euler convergence. We explicitly check convergence to (9). The difference \(D=R-R^\varepsilon\) is absolutely continuous. On the set \(D<0\) (i.e. \(R^\varepsilon>R\ge0\)), the drift difference \(c/R-b_\varepsilon(R^\varepsilon)\) is nonnegative almost everywhere, by monotonicity and \(b_\varepsilon(R)\le c/R\). Hence its negative part cannot increase, and \(D\ge0\). On this latter set, monotonicity \(b_\varepsilon(R^\varepsilon)\ge b_\varepsilon(R)\) implies
\[
 0\le R_u-R_u^\varepsilon
     \le \int_0^u \{c/R_v-b_\varepsilon(R_v)\}\,dv
     \le \int_0^1(c/R_v)\,1_{\{R_v<\varepsilon\}}\,dv .
\tag{11}
\]
The last integral tends to zero by dominated convergence using (9), even if the process hits zero. Thus convergence is uniform almost surely. The nonnegative part \((R_1^\varepsilon)_+\) lies between zero and \(R_1\), and tends to \(R_1\). In particular it converges in \(L^2\) since \(E R_1^2=r^2+\delta\).

Now use a uniform Euler mesh of step \(h=1/M\) for (10), keeping \(\varepsilon\) fixed and taking \(M\) large enough that \(h\,\mathrm{Lip}(b_\varepsilon)\le1\). Each deterministic map
\[
                     x\longmapsto x+h b_\varepsilon(x)
\]
is 1-Lipschitz: differences at ordered arguments have the same sign and magnitude at most their original difference. The Euler recursion adds an independent \(\sqrt h Z_i\) at each step. Comparing the outputs driven by two Gaussian vectors and iterating this contraction bounds the terminal difference by \(\sqrt h\sum_i|Z_i-Z_i'|\le\|Z-Z'\|_2\). The terminal nonnegative part is also 1-Lipschitz. Use separate independent driving normals for each radius. The full terminal vector map for the approximants is 1-Lipschitz from the joint Gaussian Euclidean space (summing the per-coordinate squared inequalities). Include the dimension-one coordinates using their separate single-normal representation.

For every approximating vector the ordinary finite-dimensional Gaussian Lipschitz concentration theorem [G] gives (8). For fixed \(\varepsilon\), along a Brownian coupling of Euler increments, standard Lipschitz drift Euler convergence is uniform almost surely: subtract (10) from its continuous interpolation and use Gronwall and the uniform modulus of continuity of Brownian paths to bound the local discretization error. The terminal outputs are bounded in \(L^2\) along this convergence by \(r+|B_1|+\|b_\varepsilon\|_\infty\), so their expectations, and the expectations of Lipschitz \(f\), converge. Fatou's lemma passes the exponential mgf inequality to (10)'s terminal vector. Then (11) and the \(L^2\) dominance prove convergence of all centered Lipschitz statistics as \(\varepsilon\downarrow0\), and Fatou passes the inequality once more to the true radii. This proves (8) with the exact constant. No claim is made here for Bessel dimensions below one, whose singular drift lacks the monotone nonnegative-SDE argument used in (11).

## 4. Weighted-incidence singular values and sharpness

For any nonnegative radius vector \(U\), form a rectangular matrix on \(H\) with one row per edge,
\[
 A(U)_e=\frac{U_e\,v_e^{\mathsf T}|_H}{\sqrt{2s}} .
\]
Its squared singular values are exactly the eigenvalues of \(\sum_e U_e^2 v_e v_e^{\mathsf T}/(2s)\) on \(H\). Therefore its ordered singular values are the vector (2) under either law (6). The classical singular-value form of the Hoffman--Wielandt inequality ([Mi]) gives
\[
 \|\sigma(A(U))-\sigma(A(V))\|_2
       \le \|A(U)-A(V)\|_{\rm F}
       =s^{-1/2}\|U-V\|_2 .
\tag{12}
\]
The last equality uses \(\|v_e\|^2=2\), unchanged on \(H\). One may prove the singular-value inequality from the Hermitian Hoffman--Wielandt inequality by using the symmetric dilation \(\left(\begin{smallmatrix}0&A\\A^{\mathsf T}&0\end{smallmatrix}\right)\), whose eigenvalues are the signed singular values and the remaining zeros, and dividing the two doubled squared norms by two. Since this includes the complete ordered vector, there is no need to union bound individual eigenvalue concentration events. Composing any 1-Lipschitz \(F\) with (12) and applying Lemma 2 proves (3), both for the noncentral dimensions \(2\alpha\) and the conditional central dimensions \(2(N_e(t)+\alpha)\ge1\). The variance and two-sided tails in (4) follow from the mgf bound.

Here are several consequences.

**Gap concentration.** Write \(g_t=\widehat\lambda_1(t)\). Both unconditionally and conditionally,
\[
 \Pr(|\sqrt{g_t}-E\sqrt{g_t}|\ge u)\le2e^{-su^2/2},
 \qquad 0\le E g_t-(E\sqrt{g_t})^2\le1/s .
\tag{13}
\]
In particular with probability at least \(1-2e^{-su^2/2}\),
\[
                  |g_t-Eg_t|\le2\sqrt{Eg_t}\,u+u^2+1/s .
\tag{14}
\]
This follows by squaring on the centered root event and using the variance bound. In a varying family of graphs or observation times with \(s E g_t\to\infty\), the relative gap \(g_t/E g_t\) tends to one in probability, with no logarithmic dimension factor in this sufficient condition. The analogous statement holds conditionally on a sequence of specified count vectors when the conditional means satisfy the same divergence. This is a different concentration criterion from [S]'s relative matrix estimates, and it does not assert necessity of the divergence condition.

**Empirical root-spectrum concentration.** Let \(\nu_t=d^{-1}\sum_{i=1}^d\delta_{R_i(t)}\). On the line the optimal quadratic-cost transportation between equal-weight empirical measures is their monotone matching. Thus \(W_2(\nu_U,\nu_V)=d^{-1/2}\|R(U)-R(V)\|_2\). For every real 1-Lipschitz function of empirical root measures in \(W_2\), (3) therefore holds with smaller proxy \(1/(sd)\). In particular this gives dimension-improving concentration of the mean root eigenvalue or the \(W_2\) distance to any fixed compactly second-moment-bounded reference probability law. No claim about the limiting empirical spectrum itself is needed or implied.

**Sharpness.** In the two-vertex one-edge graph \(g_t=2X_e(t)\) and \(\sqrt{g_t}=U/\sqrt s\). For any fixed real \(\alpha\ge1/2\) and \(t>0\), let the true rate \(a_e\to\infty\). By the Laplace transform (5), \(U\) has the representation
\[
 U\stackrel d=\sqrt{(r+Z)^2+V},\qquad r=\sqrt{2t a_e},
\]
where \(Z\) is standard normal and \(V\) an independent central chi-square variable of dimension \(2\alpha-1\) (zero when this dimension is zero). As \(r\to\infty\), \(U-r\to Z\) almost surely under this representation. Moreover \(|U-r|\le\sqrt{Z^2+V}\) by the Euclidean norm triangle inequality, so convergence holds in \(L^2\). Hence \(\operatorname{Var}(\sqrt{g_t})\to1/s\); any smaller universal variance proxy in (3) is impossible. For the conditional central case at any fixed count and dimension \(\delta\ge1\), the radius's density is proportional to \(x^{\delta-1}e^{-x^2/2}\) on \(x>0\). Its upper tail after mean centering has logarithmic decay limit \(-1/2\) when divided by the squared threshold, since integrating from \(x\) to \(x+1/x\) supplies the matching logarithmic lower bound to the usual upper bound. Thus the coefficient \(1/s\) in the universal conditional sub-Gaussian mgf or large-tail inequality cannot be decreased either, even though its finite variance need not equal that coefficient.

## 5. The natural time coupling and joint process limit

We now allow every \(\alpha>0\), not only \(\alpha\ge1/2\). Fix a finite graph and all its rates, while observation time tends to infinity. The source specifies only one-time conditional posterior laws and does not determine a coupling across different times. We explicitly take the natural marked-process coupling also used in [S]:
\[
 X_e(t)=\frac{G_e+\sum_{\ell=1}^{N_e(t)}E_{e,\ell}}{t+b},
 \tag{15}
\]
where the \(N_e\)'s are independent rate-\(a_e\) Poisson processes, the \(E_{e,\ell}\) are independent exponential(1) marks, and the \(G_e\)'s are independent gamma(\(\alpha,1\)) variables, all mutually independent except for the indexing by counts. This gives (1) at each time. In the flat case we use it only for \(t>0\).

Let \(L_N(t)=\sum_e N_e(t)v_e v_e^{\mathsf T}\) and \(L_0=\sum_e v_e v_e^{\mathsf T}\). Define the count and marked residuals
\[
 C_e(t)=N_e(t)-t a_e,\qquad
 J_e(t)=\sum_{\ell=1}^{N_e(t)}(E_{e,\ell}-1).
\tag{16}
\]
For each edge these are a centered two-dimensional compound-Poisson Lévy process. The jumps of the noncompensated count coordinate and the marked coordinate are \((1,E-1)\); the covariance per unit time of the centered process is
\[
 a_e E \begin{pmatrix}1&E-1\\ E-1&(E-1)^2\end{pmatrix}
                           = a_e I_2.
\]
For \(a_e=0\) both processes are identically zero. Standard finite-variance Lévy functional CLT gives jointly for this finite collection, in the Skorokhod path topology,
\[
 (C_e(Tu),J_e(Tu))_{e\in E}/\sqrt T
     \Longrightarrow
 (\sqrt{a_e}B_e(u),\sqrt{a_e}W_e(u))_{e\in E},
\tag{17}
\]
where the \(B_e,W_e\) are mutually independent standard Brownian motions. For clarity this follows by the independent-increment characteristic-function expansion with covariance \(a_e I_2\), and the usual martingale functional CLT: predictable quadratic variation is exactly \(T u\,a_e I_2\), and the rescaled large-jump second-moment bound tends to zero by square integrability. Since the limit is continuous, one can make the equivalent uniform-on-compact-time statements under a suitable Skorokhod coupling.

**Theorem 3 (matrix functional CLT).** Fix any interval \([u_0,u_1]\subset(0,\infty)\). Let
\[
 \begin{split}
 K(u)&=u^{-1}\sum_e\sqrt{a_e}B_e(u)v_e v_e^{\mathsf T},\\
 J(u)&=u^{-1}\sum_e\sqrt{a_e}W_e(u)v_e v_e^{\mathsf T}.
 \end{split}
\]
With all matrices restricted to \(H\), jointly on the interval,
\[
 \begin{split}
 \sqrt T\big(L_N(Tu)/(Tu)-L\big)&\Longrightarrow K(u),\\
 \sqrt T\left(\widehat L(Tu)
                 -\frac{L_N(Tu)+\alpha L_0}{Tu+b}\right)&\Longrightarrow J(u),\\
 \sqrt T(\widehat L(Tu)-L)&\Longrightarrow K(u)+J(u).
 \end{split}
\tag{18}
\]
The same last limit holds for the bias-corrected estimator
\(\widetilde L(t)=((t+b)\widehat L(t)-\alpha L_0)/t\).
The observation and posterior matrix fluctuations are asymptotically independent in (18).

Indeed the first line is immediate from (16),(17). The numerator of the second line is \(\sum_e(J_e(Tu)+G_e-\alpha)v_ev_e^{\mathsf T}\); the fixed \(G_e-\alpha\) terms, scaled by \(\sqrt T/(Tu+b)\), vanish uniformly on the interval. The same is true for the deterministic mean bias \((\alpha L_0-bL)/(Tu+b)\). Since \(u_0>0\), all denominator rescalings converge uniformly to \(1/u\). Summing these terms proves the statements, including independence from the diagonal jump covariance. The fixed-graph restriction is important; no uniform remainder in growing graph size or closing spectral gaps is asserted.

There is also an exact fixed-time *conditional* matrix limit. Given all observation processes, almost surely \(N_e(t)/t\to a_e\). With posterior draws as in (1), the conditional law of
\[
 \sqrt t\left(\widehat L(t)
     -\frac{L_N(t)+\alpha L_0}{t+b}\right)
\tag{19}
\]
converges as \(t\to\infty\) to \(\sum_e\sqrt{a_e}Z_e v_e v_e^{\mathsf T}\), with independent real standard normals \(Z_e\). For a positive rate, this follows directly from the gamma centered characteristic function with shape \(N_e(t)+\alpha\): its expansion at frequency \(z\sqrt t/(t+b)\) has limit \(-a_e z^2/2\) uniformly for fixed \(z\); for a zero rate the counts are zero and the fixed-shape fluctuation vanishes. Conditional independence across edges proves the joint matrix limit. Thus posterior-only matrix variation has half the unconditional leading covariance. This statement is about conditional variation around the conditional mean *matrix*, not about centering a repeated smallest eigenvalue at an independent scalar observation limit.

## 6. All eigenvalue clusters and spectral projectors

Let \(\lambda^{(1)}<\cdots<\lambda^{(g)}\) be the distinct eigenvalues of the true \(L|_H\), with orthogonal spectral projections \(P_i\) of dimensions \(m_i\). The graph is fixed, so the positive separations between distinct eigenvalues are fixed. Write \(G(u)=K(u)+J(u)\). Let \(\widehat\lambda_{i,1}(t)\le\cdots\le\widehat\lambda_{i,m_i}(t)\) be the ordered posterior eigenvalues in the corresponding cluster, using the deterministic consecutive index range for each cluster. For large times where needed, let \(\widehat P_i(t)\) be the spectral projector on these consecutive indices; at very rare ambiguities crossing clusters one may define it arbitrarily, since a fixed sufficiently small perturbation ensures the relevant cluster separations. Denote the ordered eigenvalues of a symmetric operator on \(\operatorname{im}P_i\) by \(\operatorname{eig}_\uparrow\).

**Theorem 4 (spectral functional CLT).** Jointly on every \([u_0,u_1]\subset(0,\infty)\) and across all clusters,
\[
 \big(\sqrt T(\widehat\lambda_{i,j}(Tu)-\lambda^{(i)})\big)_{j=1}^{m_i}
 \Longrightarrow
      \operatorname{eig}_\uparrow(P_iG(u)P_i|_{\operatorname{im}P_i}),
\tag{20}
\]
and
\[
 \sqrt T(\widehat P_i(Tu)-P_i)
 \Longrightarrow
 \sum_{h\ne i}\frac{P_hG(u)P_i+P_iG(u)P_h}
                        {\lambda^{(i)}-\lambda^{(h)}}.
\tag{21}
\]
If there is only one distinct eigenvalue the projector limit is zero. All statements hold also for the bias-corrected matrix \(\widetilde L\). In particular the gap process fluctuation is the smallest eigenvalue of the Gaussian block in (20) for \(i=1\); this is a scalar Gaussian process only in special cases, in particular when the true gap is simple. If that eigenvalue has a unit eigenvector \(u_*\), its fluctuation process is explicitly
\[
 u^{-1}\sum_e\sqrt{2a_e}\,\widetilde B_e(u)
                                    (v_e^{\mathsf T}u_*)^2,
\tag{22}
\]
where the \(\widetilde B_e\) are independent standard Brownian motions. Its actual variance satisfies
\[
 t\operatorname{Var}(g_t)\ \longrightarrow\
                   2\sum_e a_e(v_e^{\mathsf T}u_*)^4 ,
\]
and the corresponding posterior-only matrix linear functional has half this coefficient. To justify moment convergence, for fixed graph the fourth centered moments of the compound-Poisson numerators in (15) are \(O(t^2+1)\), by their finite fourth cumulants of order \(O(t+1)\) and second cumulants of order \(O(t+1)\). Thus \(\sqrt t\,\|\widehat L(t)-L\|\) has uniformly bounded fourth moment for \(t\ge1\). Weyl's inequality gives uniform integrability of the squared normalized gap error, and the fixed-time CLT yields the displayed variance limit.

For rigor we recall the elementary deterministic perturbation mechanism. Fix a symmetric matrix \(L\) and a distinct eigenvalue \(\lambda^{(i)}\) separated by gap \(\gamma_i>0\) from its other eigenvalues. For perturbation \(E\) with norm sufficiently small compared with \(\gamma_i\), the cluster projection satisfies
\[
 P_i(L+E)=P_i+
 \sum_{h\ne i}\frac{P_hEP_i+P_iEP_h}{\lambda^{(i)}-\lambda^{(h)}}
                       +O(\|E\|^2),
\tag{23}
\]
with constant depending only on the fixed matrix. This follows by integrating the resolvent \((zI-L-E)^{-1}\) around a circle centered at \(\lambda^{(i)}\) of radius \(<\gamma_i/2\) and expanding the convergent Neumann series. The first-order term is the given sum of residues; the remainder is bounded by a constant times \(\|E\|^2\). If the sole distinct eigenvalue is \(\lambda^{(i)}\), the projector is \(I_H\) exactly and no contour separation is required.

Write \(Q=P_i(L+E)\). The map
\[
 U=Q P_i\,(P_i Q P_i|_{\operatorname{im}P_i})^{-1/2}
\]
from \(\operatorname{im}P_i\) to \(\operatorname{im}Q\) is an isometry for sufficiently small \(\|E\|\): \(Q^2=Q\), and the inverse square root exists because \(Q\) is close to \(P_i\). From (23), \(P_i(Q-P_i)P_i=O(\|E\|^2)\), so \(U=P_i+O(\|E\|)\) as a map, with its \(P_i\)-component the identity plus \(O(\|E\|^2)\). Then
\[
 U^{\mathsf T}(L+E)U
     =\lambda^{(i)} I_{\operatorname{im}P_i}
                   +P_i E P_i|_{\operatorname{im}P_i}
                   +O(\|E\|^2).
\tag{24}
\]
For the \(L\) term, subtract \(\lambda^{(i)}U^{\mathsf T}U\); the operator \(L-\lambda^{(i)}I\) annihilates \(\operatorname{im}P_i\), so only the two orthogonal first-order deviations survive. For the \(E\) term each additional deviation is order \(\|E\|^2\). The compressed matrix has precisely the cluster eigenvalues, and Weyl's inequality applied to (24) proves their first-order ordered formula, even at arbitrary multiplicity.

In (18), \(\sup_{u_0\le u\le u_1}\|\widehat L(Tu)-L\|=O_P(T^{-1/2})\) by the functional CLT with continuous limiting processes. Hence (23),(24) apply uniformly with probability tending to one, and their remainders vanish after multiplication by \(\sqrt T\). The ordered-eigenvalue map is Lipschitz by the min-max principle. The continuous mapping theorem, with the uniform-on-compact-time convergence applicable at continuous limit paths, gives (20),(21) jointly. The same proof applies to \(\widetilde L\), using its matrix limit (18). Formula (22) follows by reducing the rank-one gap compression, combining the two independent Brownian contributions into \(\sqrt2\widetilde B_e\). This also explains why at a multiple true gap it is generally incorrect to report a scalar normal central limit theorem for its estimator.

There is a corresponding exact conditional cluster statement along any deterministic sequence of counts satisfying \(N_e(t)/t\to a_e\) and
\((N_e(t)-t a_e)/\sqrt t\to c_e\) for all edges. Condition on these counts. By (19)'s gamma expansion, the conditional normalized matrix fluctuation about \(L\) converges in distribution to
\[
 A+\sum_e\sqrt{a_e}Z_e v_ev_e^{\mathsf T},\qquad
 A=\sum_e c_e v_ev_e^{\mathsf T}.
\]
The same first-order compression (24) gives the conditional limiting ordered eigenvalue cluster as the eigenvalues of its compression to \(\operatorname{im}P_i\). In the simple-gap case there is a simpler almost-sure-data statement, not requiring convergence of the count fluctuation: conditional on an almost-sure infinite count path, \(M_N(t)=(L_N(t)+\alpha L_0)/(t+b)\to L\). Its isolated gap eigenvector tends up to sign to \(u_*\); its spectral separation is bounded below for all large \(t\). Apply the uniform perturbation estimate (24) around \(M_N(t)\) to (19), using this separation, and the conditional gamma CLT. The conditional law of
\[
 \sqrt t\,(\lambda_{\min}(\widehat L(t)|_H)
                   -\lambda_{\min}(M_N(t)|_H))
\]
therefore converges to a centered normal of variance \(\sum_e a_e(v_e^{\mathsf T}u_*)^4\). Conditional fourth-moment bounds follow exactly as above because \(N_e(t)/t\) is almost surely bounded for large \(t\), and ensure convergence of the conditional variance coefficient. At multiple eigenvalues an analogous scalar centering need not produce an independent Gaussian law; the matrix kernel statement is the appropriate one.

## 7. Exact leading mean bias: simple versus multiple gaps

The preceding limits imply a sharp qualitative and quantitative distinction in the expectation of the estimated gap. In the following formulas the graph is fixed and connected, \(\lambda\) denotes its true smallest eigenvalue on \(H\), \(B_e=v_ev_e^{\mathsf T}|_H\), and all expectations average both counts and posterior draws. Let
\[
 \widetilde g_t=\lambda_{\min}(\widetilde L(t)|_H),\qquad
 \mathcal Z=\sum_e\sqrt{2a_e}Z_e B_e
\]
for independent standard normals \(Z_e\). The corrected matrix is unbiased:
\(E\widetilde L(t)=L\) exactly, whereas \(E\widehat L(t)-L=(\alpha L_0-bL)/(t+b)\). The gap itself is a concave function of the matrix, so the corrected gap has nonpositive mean bias. We determine its leading term.

**Theorem 5.** If the gap has multiplicity \(m\ge2\) and \(P\) projects onto its true eigenspace, then
\[
 \sqrt t\,(E\widetilde g_t-\lambda)\longrightarrow
   E\,\lambda_{\min}(P\mathcal Z P|_{\operatorname{im}P})<0.
 \tag{25}
\]
The same limit holds for \(E g_t-\lambda\).

If the gap is simple, write \(u_*\) for a corresponding unit vector and
\[
 S_\lambda=\sum_{\lambda^{(h)}>\lambda}
                \frac{P_h}{\lambda-\lambda^{(h)}} .
\]
This operator is the reduced resolvent, equal to zero on the gap eigenspace and negative definite on its orthogonal complement in \(H\). Then
\[
 \begin{split}
 t(E\widetilde g_t-\lambda)&\longrightarrow
       2\sum_e a_e(v_e^{\mathsf T}u_*)^2 v_e^{\mathsf T}S_\lambda v_e,\\
 t(Eg_t-\lambda)&\longrightarrow
       \alpha u_*^{\mathsf T}L_0u_* -b\lambda
       +2\sum_e a_e(v_e^{\mathsf T}u_*)^2 v_e^{\mathsf T}S_\lambda v_e .
 \end{split}
 \tag{26}
\]
The common second-order spectral term is strictly negative for every connected true graph on \(n\ge3\) vertices with simple gap. For \(n=2\) it is zero, and the corrected gap is exactly unbiased. Thus for the bias-corrected estimator, repeated gap produces strictly negative order \(t^{-1/2}\) mean bias, while simple gap produces strictly negative order \(t^{-1}\) mean bias whenever \(n\ge3\).

For (25), the first line of (20) at a single time gives convergence in law to the minimum of the Gaussian block, and the fourth-moment estimate following (22) implies uniform integrability (for either estimator, by Weyl's inequality). The mean therefore converges. When \(m\ge2\), at least one active edge has \(P v_e\ne0\): the active incidence vectors span \(H\) by connectivity. Its rank-one compression is not a scalar operator on the \(m\)-dimensional gap eigenspace. Hence the centered Gaussian compression \(P\mathcal Z P\) has a nonscalar traceless component with nonzero variance, since its independent Gaussian coefficients have at least one nonzero traceless coefficient matrix. It is nonscalar almost surely (or positive probability suffices). On the space of symmetric \(m\times m\) matrices the minimum is at most the trace divided by \(m\), strictly smaller for nonscalar matrices. The trace has mean zero, so the mean of the minimum is strictly negative.

For (26), standard simple eigenvalue perturbation has the explicit second-order form
\[
 \lambda_{\min}(L+E)
  =\lambda+u_*^{\mathsf T}E u_*+
              u_*^{\mathsf T}E S_\lambda E u_*+O(\|E\|^3)
 \tag{27}
\]
whenever \(\|E\|\) is sufficiently small relative to the separation to the next eigenvalue. To recall the derivation, take a nearby eigenvector of the form \(u_*+w\) with \(w\perp u_*\) after normalizing its inner product with \(u_*\) to one. Project the eigen-equation to the complementary subspace: it gives \(w=S_\lambda E u_*+O(\|E\|^2)\), because the perturbed scalar eigenvalue differs by \(O(\|E\|)\) and the complementary inverse has a uniform bound. The gap-coordinate equation then gives (27). For \(n=2\) there is no complementary space and (27) is already exact with \(S_\lambda=0\).

For either estimator put \(E_t=\widehat L(t)-L\) or \(\widetilde L(t)-L\) respectively. The fixed-graph compound-Poisson fourth moments yield \(E\|E_t\|^4=O(t^{-2})\), and hence \(E\|E_t\|^3=O(t^{-3/2})\). On the exceptional event where the norm is above the fixed threshold for (27), Weyl's inequality and the bounded reduced resolvent give the expectation of the full remainder as \(O(E[\|E_t\|+\|E_t\|^2;\|E_t\|>\gamma])=O(t^{-2})\), for any fixed positive threshold \(\gamma\) chosen small enough. Thus expectation of (27) has remainder \(o(t^{-1})\).

The edge weights are independent, with exact variance \((\alpha+2ta_e)/(t+b)^2\) in \(\widehat L\), or \((\alpha+2ta_e)/t^2\) in \(\widetilde L\). Consequently
\[
 t E(E_t S_\lambda E_t)\longrightarrow
                       2\sum_e a_e B_e S_\lambda B_e .
\]
The products of mean errors vanish at this order because the mean error is \(O(t^{-1})\) in the raw estimator and zero in the corrected matrix; mixed centered errors from different edges have zero expectation by independence. Insert the exact mean matrices and this limit in (27) to get (26), using \(u_*^{\mathsf T}B_e S_\lambda B_e u_*=(v_e^{\mathsf T}u_*)^2v_e^{\mathsf T}S_\lambda v_e\).

For strictness, every term of the spectral coefficient is nonpositive. If their sum were zero, for every active edge with \(v_e^{\mathsf T}u_*\ne0\) one would have \(v_e\) parallel to \(u_*\), since the kernel of \(S_\lambda\) on \(H\) is precisely the span of \(u_*\). There is at least one such edge by connectivity and nonconstancy of \(u_*\). If it joins \(i,j\), the asserted parallelism makes \(u_*\) supported on those two vertices with opposite nonzero values. When \(n\ge3\), connectivity gives another active edge from \(\{i,j\}\) to its complement. That edge has nonzero gradient but its incidence vector is not parallel to \(u_*\), a contradiction. Hence the coefficient is strictly negative. This also handles parallel edges should they be represented as independent separate observations: combine them by endpoint before the incidence-vector argument, or use any crossing edge.

**An explicit multiple-gap example.** Take the unit-rate triangle (\(n=3\)), so the two eigenvalues on \(H\) are both 3. Use the orthonormal basis \((1,-1,0)/\sqrt2,(1,1,-2)/\sqrt6\) of \(H\). The three edge incidence coordinates are \((\sqrt2,0),(1/\sqrt2,\sqrt{3/2}),(-1/\sqrt2,\sqrt{3/2})\). Consequently the trace-half and the two traceless coordinates (diagonal half-difference and off-diagonal) of \(\mathcal Z\) are independent centered normals of variances \(6,3,3\), respectively. Explicitly they are
\(\sqrt2(Z_1+Z_2+Z_3)\),
\(\sqrt2(Z_1-(Z_2+Z_3)/2)\), and
\(\sqrt{3/2}(Z_2-Z_3)\).
Thus both raw and corrected gap fluctuations have the limit
\[
 \sqrt t(g_t-3)\Longrightarrow
       \sqrt6\,Z_0-\sqrt3\sqrt{(Z'_1)^2+(Z'_2)^2}
\]
for three independent standard normals. In particular their normalized mean bias tends to \(-\sqrt{3\pi/2}\), since the norm of two independent standard normals has mean \(\sqrt{\pi/2}\). The example demonstrates in the smallest possible multiple-gap case why a scalar Gaussian approximation centered only at the true gap misses a leading negative mean shift.

## 8. Scope and sources

[A] David Aldous, *Spectral gap of Bayesian graph Laplacian*, current author problem page https://www.stat.berkeley.edu/~aldous/Research/OP/gap_ion.html . Both questions concern posterior gap behavior. The displayed unnormalized density and exponential(1) prior ambiguity were already corrected in [S], which treats both flat and proper priors. The related frequentist network-observation primary source is D. Aldous and K. Li, *A Framework for Imperfectly Observed Networks*, direct author PDF https://www.stat.berkeley.edu/~aldous/Papers/aldous_li.pdf .

[S] B. Stone, *Uniform relative spectral concentration and the exact observation-time criterion for Bayesian graph Laplacians*, December 24, 2026. Direct immutable manuscript https://github.com/blakestone-x/math/blob/52c690109828ac3f92f9f329920d3fefba4489a9/Probability/Aldous-Bayesian-Laplacian-Spectral-Gap-Uniform-Observation-Time-20261224/paper.tex . Its fixed-time, conditional mean-matrix, unknown/known-support, observation-time and shared marked-process time-uniform results are prior here, not re-claimed.

[S2] B. Stone, *Exact critical-window bias-corrected posterior spectral gap on unit stars*, December 24, 2026, direct immutable manuscript https://github.com/blakestone-x/math/blob/52c690109828ac3f92f9f329920d3fefba4489a9/Probability/Aldous-Bayesian-Laplacian-Corrected-Star-Critical-Window-20261224/paper.tex .

[S3] B. Stone, *All-time posterior Gumbel law and exact sign crossover for the bias-corrected Bayesian unit-star Laplacian*, December 26, 2026, direct immutable manuscript https://github.com/blakestone-x/math/blob/52c690109828ac3f92f9f329920d3fefba4489a9/Probability/Aldous-Bayesian-UnitStar-AllObservationTimes-Gumbel-Critical-Window-20261226/manuscript.md . Its growing-star extreme-value laws are distinct from the fixed-graph limits of Sections 5–6.

[RY] D. Revuz and M. Yor, *Continuous Martingales and Brownian Motion*, 3rd ed., Springer, 1999, Chapter XI (squared-Bessel processes and the Bessel SDE). The standard Laplace transform and existence of the nonnegative Bessel solution are classical.

[PP] A. Pilipenko and Yu. Prykhodko, *A limit theorem for singular stochastic differential equations*, Modern Stochastics: Theory and Applications, direct paper https://vmsta.org/journal/VMSTA/article/68/read ; Section 2 on the nonnegative real-dimension Bessel process, which cites [RY, XI.1] for the squared-Bessel strong solution.

[G] The classical Gaussian Lipschitz concentration (Borell's Gaussian isoperimetric/concentration theorem or the Gaussian log-Sobolev Herbst bound), in its centered mgf form. The proof here uses only finite-dimensional independent Gaussian vectors via Euler approximation.

[Mi] L. Mirsky, *Symmetric gauge functions and unitarily invariant norms*, Quarterly Journal of Mathematics **11** (1960), 50–59. We also give the symmetric-dilation reduction to the classical Hermitian Hoffman--Wielandt inequality. Fixed-graph martingale functional CLT and finite-dimensional resolvent perturbation are standard antecedents.

This work does not claim another first answer to Aldous's original fixed-time observation-time questions, which are already treated in [S]. Neither does it claim an optimal concentration proxy for every individual graph, a joint path law for independently re-drawn posteriors without a specified coupling, a growing-graph process CLT, or a dimension-free theorem for pseudocount shape below \(1/2\).

The actual prior manuscripts [S]–[S3] were retrieved in full and inspected for Gaussian/Bessel root-spectrum concentration and fixed-graph functional fluctuation results; their stated scopes and proofs concern relative matrix tails, time-uniform estimation, and growing-star extremes instead. A repeated own-repository source/author/semantic search, current indexed primary search, and raw public WRS (14,045 records) and AIRR (5,189 records) semantic gate found no corresponding full root-spectrum concentration or fixed-graph process theorem beyond these credited antecedents. This is a scoped comparison, not a guarantee of exhaustive priority. The primary mathematical contributions are the exact Bessel-radius contraction applied to the complete spectral vector under both posterior laws, the exact process/cluster fluctuation specialization of classical perturbation and Lévy CLT, and the simple-versus-multiple-gap bias dichotomy with strict explicit leading coefficients.

