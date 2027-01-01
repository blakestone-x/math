# Exact thermodynamic-limit entropy pressure for the strongly damped self-consistent anharmonic reservoir chain

Blake Stone — 1 January 2027

## Abstract and statement

For the one-dimensional strongly damped uniformly convex chain of Bonetto–Lebowitz–Lukkarinen–Olla [1], with a Langevin reservoir at **every** site and the fixed-small-bias self-consistent temperature profile constructed in [2], we prove its long-time entropy-production fluctuation theorem at the thermodynamic scale. The exact result is a quadratic macroscopic scaled cumulant generating function for arbitrary fixed real tilts, both in the order of first taking long time at a fixed volume, then volume, and along simultaneous long observations. The proof strengthens the earlier finite-length-proportional-time central limit theorem [3] to a uniform logarithmic moment estimate over arbitrarily long times. The key is an exponential **pathwise**, not just moment-wise, localization of the current in independent Gaussian noise blocks, followed by a convergent connected-set expansion for a weakly tilted finite-dependence current array. We also establish both-direction Rényi comparison of the full stationary law to the reversible inhomogeneous Gibbs reference, sufficient to control the actual stationary time-reversal likelihood endpoints, and prove existence and equality of the fixed-volume current and entropy pressures by a positive-kernel theorem. This is not a boundary-only Hamiltonian heat chain or a result at arbitrary temperature bias.

Use the exact notation and assumptions of [1–4]. There are \(n+1=2N+1\) sites \(0,\ldots,n\), the even smooth on-site and bond potentials are uniformly strictly convex with bounded Hessians and bounded higher derivatives, quadratic at infinity. Write \(U(q)\) for the total position potential with the fixed boundary half-bonds as in [3, equation (1)]. The dynamics is
\[
 dq_i=p_i dt,\qquad
 dp_i=-\partial_iU(q)dt-\gamma p_i dt+\sqrt{2\gamma T_i}\,dB_i .
\]
The friction satisfies \(\gamma^2>K\), where K bounds \(\nabla^2U\). Use the fixed positive macroscopic bias \(T_l=T_0+\delta/2,T_r=T_0-\delta/2\) with \(\delta\le\delta_0\) in the proven branch of [2]. Define \(\beta_i=1/T_i\), \(g_i=\beta_{i+1}-\beta_i\), \(j_i=-\frac12(p_i+p_{i+1})V'(q_{i+1}-q_i)\), and let \(\mu_n\) be the stationary law. The previous results give
\[
 \max_i|g_i|\le C/n,\quad E_{\mu_n}j_i=J_n,\quad
 nJ_n\to I_\delta=\int_{T_r}^{T_l}\kappa(s)\,ds .
\]
Write \(m=I_\delta(\beta_r-\beta_l)>0\). Let
\[
 B_n(t)=\int_0^t\sum_{i=0}^{n-1} g_i j_i(X_s)\,ds,\qquad
 S_n(t)=\log\frac{d{\mathbb P}_{n,t}}
                   {d({\mathbb P}_{n,t}\circ\Theta_t^{-1})},
\]
where \({\mathbb P}_{n,t}\) is the actual stationary path law, and \(\Theta_t\) reverses time and flips all momenta. \(S_n(t)\) is evaluated on the forward path. The exact Gibbs reference \(\rho_n\) of [4] and [3, equation (27)] give
\[
 S_n(t)=B_n(t)+r_n(X_0)-r_n({\cal R}X_t),
 \qquad r_n=\log(d\mu_n/d\rho_n),\quad{\cal R}(q,p)=(q,-p).
 \tag{1}
\]

**Theorem.** For each finite \(\Lambda\), all sufficiently large n (depending on \(\Lambda\)) have finite long-time entropy and bulk pressures for \(|\lambda|\le\Lambda\), with a common value:
\[
 e_n(\lambda)=\lim_{t\to\infty}t^{-1}\log E e^{-\lambda S_n(t)}
    =\lim_{t\to\infty}t^{-1}\log E e^{-\lambda B_n(t)}.
 \tag{2}
\]
The finite entropy pressure obeys the exact symmetry \(e_n(\lambda)=e_n(1-\lambda)\) wherever both arguments are in the guaranteed range. Locally uniformly in \(\lambda\in\mathbb R\),
\[
 \boxed{\lim_{n\to\infty}n e_n(\lambda)=m\lambda(\lambda-1).} \tag{3}
\]
More strongly, along any sequence \(t=t_n\to\infty\),
\[
 \frac n{t_n}\log E e^{-\lambda B_n(t_n)}
        \longrightarrow m\lambda(\lambda-1)                \tag{4}
\]
locally uniformly in real λ. For the full entropy \(S_n(t_n)\) the same holds whenever \(t_n/n\to\infty\). In that regime the laws of \(n S_n(t_n)/t_n\) and \(n B_n(t_n)/t_n\) each satisfy the large-deviation principle at speed \(t_n/n\), with good rate function
\[
 I(s)=\frac{(s-m)^2}{4m},\qquad -\infty<s<\infty .           \tag{5}
\]
In particular \(I(-s)-I(s)=s\). All these results retain the nonlinear fixed-bias conductivity in m. No assertion is made about the full domain of finite-volume exponential moments at small n, or about rates at macroscopic biases beyond the self-consistent branch used above.

An auxiliary result needed for the full entropy is, for each fixed \(r>1\), and all sufficiently large n,
\[
 D_r(\mu_n\mid\rho_n)+D_r(\rho_n\mid\mu_n)\le C_r/n,\qquad
 D_r(\nu\mid\eta)=\frac1{r-1}\log\int(d\nu/d\eta)^r\,d\eta . \tag{6}
\]
This strengthens the ordinary relative entropy bound previously proved in [4].

## 1. The exact variance input and elementary drift bounds

The actual stationary covariances from [3, §2, equation (11)] satisfy
\[
 C^n_{ij}(s)=\operatorname{Cov}_{\mu_n}(j_i(X_s),j_j(X_0)),
 \quad |C^n_{ij}(s)|\le C e^{-a(|i-j|+|s|)}.                \tag{7}
\]
The exact Green–Kubo calculation [3, equations (18)–(19)] implies
\[
 n\sum_{i,j}g_i g_j\int_{\mathbb R}C^n_{ij}(s)\,ds\to2m.   \tag{8}
\]
Indeed the integration weight in [3] can be replaced by its constant interior value with an \(O(1/n)\) variance error for length-proportional observations; the displayed limit is exactly that proof's row sum. Also, by self-consistency,
\[
 n\,E_{\mu_n}\sum_i g_i j_i
     =nJ_n(\beta_r-\beta_l)\to m.                           \tag{9}
\]
Stationarity and (7) show
\[
 \frac1t\operatorname{Var} B_n(t)
  =\sum_{ij}g_i g_j\int_{-t}^t(1-|s|/t)C^n_{ij}(s)\,ds .
\]
The difference from the full integral is \(O(1/(nt))\), because the spatial absolute row sums weighted by \(|s|\) are integrable and \(\sum_i g_i^2=O(1/n)\). Consequently \(n\operatorname{Var}B_n(t)/t\to2m\) for every \(t=t_n\to\infty\).

For the deterministic estimates use \(z=(r,u)\) with \(r=q+p/\gamma,\ u=p/\gamma\), and site components \(z_i\in\mathbb R^2\). The symmetric segment-Hessian representation in [2] gives uniform synchronous contraction:
\[
 \|z(t)-\tilde z(t)\|\le e^{-a_0(t-s)}
                         \|z(s)-\tilde z(s)\|
\]
for any two trajectories with identical additive noise on \([s,t]\); \(a_0=\min(m_U/\gamma,\gamma-K/\gamma)>0\) with \(m_U\) the uniform positive Hessian lower bound. Both weighted norms obtained by multiplying site x by \(e^{\pm a_1|x-y|}\) have a uniform positive contraction rate for some fixed \(a_1>0\); this is the nearest-neighbor matrix conjugation estimate of [2] (bounded operator norm perturbation \(O(e^{a_1}-1)\)). The drift is globally Lipschitz in these norms, uniformly in n and center y. All transformations and noise coefficients have uniform bounds over the allowed temperature interval. Both the actual and reference drift vanish at zero by evenness.

## 2. Pathwise localization by unit Gaussian blocks

For integer \(\ell\in\mathbb Z\) and site y write
\[
 b_{y\ell}=\sup_{0\le v\le1}|B_y(\ell+v)-B_y(\ell)|.
\]
These are independent over \((y,\ell)\), and \(Ee^{\eta b_{y\ell}^2}\le C_\eta<\infty\) for some fixed \(\eta>0\), by the Brownian reflection principle.

We need a deterministic replacement estimate, rather than only the fixed-Lp localization of [3]. Take two additive noise paths, identical except for the y-th Brownian block \([\ell,\ell+1]\), one of which has that block (or a subinterval thereof) replaced by zero increments. If the two solutions agree at the block start, within the block their difference solves the ordinary integral equation obtained by subtracting the two additive input paths. The uniform Lipschitz estimate and Gronwall in the increasing spatial weight centered at y give
\[
 \sup_{\ell\le s\le\ell+1}\|D_y^+(z_s-\tilde z_s)\|
       \le C b_{y\ell},\qquad D_y^+(x)=e^{a_1|x-y|}.
\]
For a partial subinterval the sup norm of its increment from the subinterval start is at most \(2b_{y\ell}\). After the block the two inputs have the same increments, so contraction in the same weight gives a pointwise response at site i, time \(s\ge\ell\), bounded by
\(C e^{-a(|i-y|+s-\ell)}b_{y\ell}\) (absorb the block length 1 into C). This deterministic argument works for arbitrary continuous additive paths; it makes no stochastic integral with future-dependent coefficients.

First start at zero at a finite integer past time. Telescope the finitely many independent noise blocks one at a time from the entirely zero input. The zero input yields zero trajectory. Let the past starting time tend to minus infinity: the standard stationary pullback of [2,3] exists by contraction; a subsequence of finite zero-start trajectories converges almost surely at given local coordinates and times, and the deterministic bound passes to the limit. For clarity it also gives a direct construction: adding one earlier unit block yields a Cauchy sequence in the coordinate sup norms on any compact time interval, because the exponential sum of the \(b_{y\ell}\)'s is almost surely finite (its expectation is finite), and the state depends continuously on the input path. Hence all times can be chosen simultaneously by continuity. The resulting solution is the stationary pullback, by uniqueness and joint shift invariance of the two-sided noises.

For \(s\in\mathbb R\) let \(z_i^{(R)}(s)\) denote precisely the truncated construction of [3]: start at zero at \(s-R\), retain noise only at sites within distance R of the associated bond, and evolve with the full finite drift. The same single-block telescoping argument compares this construction to the full pullback: delete inputs before \(s-R\) and outside the spatial mask, retaining partial blocks when appropriate. All deleted contributions have either \(|i-y|\ge R-C_0\) or \(s-\ell\ge R-C_0\). Splitting the exponential weight in half gives, with adjusted constants and a fixed \(a>0\),
\[
 |z_i(s)|+|z_i^{(R)}(s)|
   \le C\sum_{y,\ell\le s}e^{-a(|i-y|+s-\ell)}b_{y\ell},\qquad
 |z_i(s)-z_i^{(R)}(s)|
   \le C e^{-aR}\sum_{y,\ell\le s}e^{-a(|i-y|+s-\ell)}b_{y\ell}.
 \tag{10}
\]
The same assertion holds at the second endpoint of the bond, adjusting the constant. Starting at \(s-R\) rather than an integer causes at most one partially deleted unit block, already covered by the replacement estimate. For a finite interval these comparisons hold pointwise for the continuous noise paths and hence for all s, apart from a single exceptional null set. The truncated construction is jointly measurable, as in [3].

The local current is quadratic-growth Lipschitz: \(|j(z)-j(w)|\le C(|z|+|w|)|z-w|\) in the two endpoint coordinates, and \(j(0)=0\). (This follows from \(V'(0)=0\) and its bounded derivative.) Let \(j_i^{(R)}(s)\) be the current of the indicated local truncated state. Weighted Cauchy–Schwarz in (10), using the uniformly summable exponential kernel, proves
\[
 |j_i(s)|+|j_i^{(R)}(s)|
       \le C\sum_{y,\ell\le s} e^{-a(|i-y|+s-\ell)}b_{y\ell}^2,\quad
 |j_i(s)-j_i^{(R)}(s)|
       \le C e^{-aR}\sum_{y,\ell\le s}
                   e^{-a(|i-y|+s-\ell)}b_{y\ell}^2 .        \tag{11}
\]
In particular all the local currents have a uniform exponential moment at some fixed positive argument. For example use convexity of the exponential against normalized exponential weights; each \(b^2\) has a uniform exponential moment. The previous covariance approximation can now be taken with a fixed error rate for its L² estimates.

Define \(B_{n,R}(t)=\int_0^t\sum_i g_i j_i^{(R)}(s)ds\). Upon integrating (11) and using \(\max_i|g_i|\le C/n\), there are deterministic weights \(w_{y\ell}(t)\ge0\) with
\[
 \sup_{y,\ell}w_{y\ell}(t)\le C,\qquad
       \sum_{y,\ell}w_{y\ell}(t)\le Cnt,\quad(t>0),
\]
such that
\[
 |B_n(t)-B_{n,R}(t)|\le \frac{Ce^{-aR}}n
              \sum_{y,\ell}w_{y\ell}(t)b_{y\ell}^2 .
\]
Explicitly one may take the weights \(\sum_i\int_0^t1_{\ell\le s}e^{-a(|i-y|+s-\ell)}ds\); the sums follow first by geometric summation over i and \(\ell\), and the supremum by integrating over \(s\ge\max(0,\ell)\). The number of sites is \(n+1\), comparable to n. Independence and the elementary bound \(\log Ee^{u b^2}\le C u\) on a fixed small positive interval now imply
\[
 \boxed{\quad \log E e^{v|B_n(t)-B_{n,R}(t)|}
       \le C v e^{-aR}t,\qquad
           0\le v\le c n e^{aR} .\quad}                    \tag{12}
\]
All constants are independent of t,R,n. Infinite past products are justified by monotone convergence. This is the uniform long-time estimate that does not follow merely from an Lp approximation.

## 3. An elementary finite-dependence logarithmic-moment lemma

We prove the small-tilt estimate needed here, to avoid any assumption that the current has uniformly bounded support. Suppose \((Y_v:v\in{\cal V})\) is a finite family with dependency graph of maximum degree at most \(D-1\), \(D\ge2\): subfamilies supported on disjoint nonadjacent subsets are independent. Suppose also
\[
 \sup_v E e^{a|Y_v|}\le C
\]
with fixed \(a>0,C<\infty\). For \(Y=\sum_vY_v\), there are constants \(c,C'\) depending only on those exponential moments such that
\[
 \left|\log E e^{zY}-zEY-\tfrac12 z^2\operatorname{Var}Y\right|
 \le C'|{\cal V}|D^8|z|^3,\qquad |z|\le c/(2D^3).           \tag{13}
\]
The logarithm is the analytic branch vanishing at zero on the stated disk.

To prove this put \(X_v(z)=e^{zY_v}-1\), and for a nonempty connected set C in the graph write \(w(C)=E\prod_{v\in C}X_v(z)\). Graph coloring uses at most D colors; by independence within each color and Hölder over the colors,
\[
 |w(C)|\le\prod_{v\in C}\|X_v(z)\|_{L^D}
          \le(C_1D|z|)^{|C|}
\]
whenever \(D|z|\le a/2\). The second bound follows from \(|e^{zY}-1|\le |z||Y|e^{|z||Y|}\), and the factorial moment inequality obtained by absorbing \(|Y|^D\) into the remaining exponential margin. The constants are uniform. For any induced subset H, \(\Xi_H(z)=E\prod_{v\in H}(1+X_v(z))\) is analytic on this disk by the same integrability estimate. Expanding the product and grouping each selected subset into connected components factors its expectation, so \(\Xi_H\) is exactly the sum over mutually disjoint nonadjacent connected components of the products of their weights. For \(v\in H\) this gives the recursion
\[
 \Xi_H=\Xi_{H\setminus\{v\}}+
       \sum_{\substack{C\subset H:\,C\text{ connected}\\v\in C}}
           w(C)\,\Xi_{H\setminus{\cal N}_H[C]},
 \tag{14}
\]
where \({\cal N}_H[C]\) is the closed graph neighborhood of C in H. Its cardinality is at most \(D|C|\).

For any fixed vertex v, the number of connected sets of size j containing v is at most \(D^{2(j-1)}\): choose a deterministic rooted spanning tree of each connected set and its deterministic depth-first traversal from v, a walk of length \(2(j-1)\) uniquely determining the vertex set. The graph has at most D choices at each step. Choose \(|z|\le c/D^3\) for sufficiently small fixed c. Induct on \(|H|\) to prove that every ratio \(\Xi_H/\Xi_{H\setminus v}\) is nonzero and has an analytic logarithm bounded in modulus by \(1/D\). Indeed each term in (14) divided by \(\Xi_{H\setminus v}\) has its additional quotient bounded by \(e^{|C|}\) by deleting at most \(D|C|\) vertices using the already proved smaller-set reciprocal ratios. Thus the sum of absolute values is at most
\[
 \sum_{j\ge1}D^{2(j-1)}(eC_1D|z|)^j
 \le 1/(2D)
\]
for small enough c. The ratio is \(1+\) this analytic sum; its principal log is bounded by \(1/D\) and the induction closes. Starting from the empty set, this proves \(|\log\Xi_{\cal V}(z)|\le |{\cal V}|/D\) throughout the disk, with the log analytic and zero at zero. Its first two Taylor terms are exactly the mean and half the variance, by differentiating the finite family exponential moment. Cauchy's estimate on radius \(c/D^3\) and a geometric series on half the disk give the cubic remainder in (13).

This is simply a connected-component expansion for weakly tilted unbounded random variables. It uses only their uniform exponential moments and a dependency graph; no infinite-volume polymer expansion is being asserted.

## 4. Uniform long-time bulk-current pressure

Fix \(t\ge1\) and truncate with integer \(R=\lceil A\log(n+2)\rceil\), where A is large enough that \(n R^2e^{-aR}\to0\) in the estimates below. Divide \([0,t]\) into unit intervals (last possibly shorter). Index the random variables by bond and time tile:
\[
 Y_{i\ell}=n g_i\int_{\ell}^{\min(\ell+1,t)}
                         j_i^{(R)}(s)\,ds,\qquad 0\le\ell<t.
\]
Their sum is \(nB_{n,R}(t)\). They have uniform exponential moments by (11), Jensen over time, and the bounded \(n g_i\). Each is measurable in the noise of a spatial radius \(R+C_0\) around its bond and the time interval \([\ell-R,\ell+1]\). Connecting tiles whenever these input windows overlap gives a dependency graph of degree at most \(D-1\) with \(D\le C(R+1)^2\); nonadjacent subfamilies have disjoint noise blocks (time endpoint sharing of null Brownian increments causes no dependence). The number of variables is at most \(n(t+1)\). Lemma (13) at \(z=-\lambda/n\) applies for every \(|\lambda|\le\Lambda\) and sufficiently large n. Uniformly in \(t\ge1\) and these tilts,
\[
 \log E e^{-\lambda B_{n,R}(t)}
 =-\lambda E B_{n,R}(t)+\tfrac12\lambda^2\operatorname{Var}B_{n,R}(t)
       +O_\Lambda(t (R+1)^{16}/n^2).
 \tag{15}
\]

The mean difference from the untruncated current is \(O(te^{-aR})\) by (11). For the variance, stationarity of the time-shifted truncated construction gives its own two-time covariances. On \(|i-j|\le C(R+1),\ |s|\le C(R+1)\), their difference from (7) is \(O(e^{-aR})\) by (11), fixed second moments and Cauchy–Schwarz. Outside this rectangle at least one noise-window dimension is disjoint, so the truncated covariance is zero; the full covariance has the exponential tail in (7). Thus the sum over j of the integrated absolute covariance differences is \(O((R+1)^2e^{-a'R})\) for some \(a'>0\). Multiplying by \(|g_i g_j|\) and using \(\sum_i |g_i|=O(1)\), \(\max_j|g_j|=O(1/n)\) yields
\[
 \big|\operatorname{Var}B_{n,R}(t)-\operatorname{Var}B_n(t)\big|
        \le C (t/n)(R+1)^2e^{-a'R}.                        \tag{16}
\]
The same triangular time factor of magnitude at most t used in §1 suffices. Combining (15),(16) with (8),(9) gives
\[
 \frac n t\log E e^{-\lambda B_{n,R}(t)}
 =-\lambda n E\sum_i g_i j_i+
   \tfrac12\lambda^2 n\,\frac{\operatorname{Var}B_n(t)}t+
           o_n(1),                                         \tag{17}
\]
uniformly for \(t\ge1\) and \(|\lambda|\le\Lambda\).

Finally pass from \(B_{n,R}\) to \(B_n\) without presuming uniform integrability of an extensive exponential. Write \(D=B_n-B_{n,R}\). For \(\eta>0\), Hölder gives
\[
 \begin{split}
 \log Ee^{sB_n}
 &\le (1+\eta)^{-1}\log Ee^{(1+\eta)sB_{n,R}}
       +\frac{\eta}{1+\eta}\log Ee^{(1+\eta)|sD|/\eta},\\
 \log Ee^{sB_n}
 &\ge(1+\eta)\log Ee^{sB_{n,R}/(1+\eta)}
       -\eta\log Ee^{|sD|/\eta}.
 \end{split}                                               \tag{18}
\]
Choose \(\eta=1/\log(n+2)\). Both error moments satisfy (12) for large n, and after multiplying by \(n/t\) their terms are \(O_\Lambda(ne^{-aR})=o(1)\). Equation (17), and the uniform boundedness of its linear and quadratic coefficients, shows that the slight changes in s and the prefactors in (18) change the right sides by \(o(1)\) uniformly for bounded s. Hence (17) holds for the full \(B_n\) as well. Sending \(t_n\to\infty\) and using (8),(9) establishes (4), uniformly on bounded tilt intervals. More explicitly, the errors consist of a term \(o_n(1)\) independent of \(t\ge1\) and the variance approximation error \(O(1/t)\). This permits arbitrarily long t compared with n.

## 5. Both-direction Rényi control of the stationary endpoints

Let \(\rho_n\) be the inhomogeneous local Gibbs reference (4 in [3]; [4, equations (3),(4)]), invariant under momentum reversal. Its reference dynamics has force \(\bar F_i=-T_i\partial_i U_\beta\) with the same friction and temperature noises; \(\mu_n\) uses \(F=-\nabla U\). The exact force difference \(b=F-\bar F\) from [4, equation (11)] satisfies for the present profiles
\[
 |b_i(q)|\le (C/n)\sum_{|j-i|\le1}|q_j|,\qquad
 \|b(q)\|^2\le (C/n^2)\sum_j|q_j|^2 ,
 \quad\|\nabla b\|_{\rm op}\le C/n.                          \tag{19}
\]
Its derivative retains nearest-neighbor support and the same bound in the exponential weighted norms, since Hessians are bounded, every \(g_i=O(1/n)\), and T are bounded. Thus for all sufficiently large n the reference drift is itself a small uniform Lipschitz perturbation of the contracting actual drift in the transformed coordinates. Both the unweighted and weighted contraction estimates of §1 continue to hold for it with slightly smaller positive constants. Its pullback from zero is therefore stationary with law exactly \(\rho_n\) (its invariance and uniqueness are [4, §2]) and has the pointwise local noise envelope (10),(11) for its state.

Couple the stationary reference and actual processes by the same entire past two-sided Gaussian noise. Their difference in transformed coordinates satisfies the contracting actual segment-Hessian equation with the ordinary local force perturbation \(b(\bar q(s))\) on the reference state, with its sign immaterial. By variation of constants and the weighted contraction centered at each individual site y, for stationary trajectories one has
\[
 |z_i(s)-\bar z_i(s)|\le
 C\int_{-\infty}^s\sum_y e^{-a(|i-y|+s-u)}
                     |b_y(\bar q(u))|\,du .
\]
To justify the representation, first run both processes from zero at a finite past time and use the deterministic segment-average matrix equation, whose evolution operators have the stated weighted contraction. Then pass to the common pullbacks; the integrals are bounded by the absolutely convergent noise envelope. Substitute (19),(10) for the reference state. Convolution of two exponentially decaying lattice kernels in space and time is bounded by a constant times another exponential kernel of smaller rate, by splitting the exponent and summing the residual geometric series (or integrating the time factor). This proves
\[
 |z_i(s)-\bar z_i(s)|\le
 (C/n)\sum_{y,\ell\le s}e^{-a'(|i-y|+s-\ell)}b_{y\ell}.
 \tag{20}
\]
The Brownian \(b_{y\ell}\) notation in this expression is distinguished from the force b by its two indices. The resulting Euclidean initial-state difference and the actual/reference forces on time [0,1] have the pathwise squared bounds
\[
 |X_0-\bar X_0|^2+
 \int_0^1(\|b(q(s))\|^2+\|b(\bar q(s))\|^2)\,ds
 \le \frac C{n^2}\sum_{y,\ell\le1}w_{y\ell} b_{y\ell}^2,
 \quad 0\le w_{y\ell}\le C,\quad \sum_{y,\ell}w_{y\ell}\le Cn .
 \tag{21}
\]
This follows by squaring with summable weights, summing over sites and integrating time, exactly as in §2. All coordinate norm changes are uniformly bounded. By independence, the right side of (21) has exponential moments at every fixed positive argument u for sufficiently large n, with logarithm bounded by \(C_u/n\).

Now use the same finite-time controlled Hermite coupling as [4, §4] but with this actual synchronous-pullback initial coupling. Under a probability \(\mathbb P\), start actual stationary X at \(\mu_n\), initial \(Y_0\) at the coupled \(\rho_n\) point, draw independent future noises, and choose the deterministic cubic Hermite displacement \(\eta_q(s)\), \(\eta_p=\dot\eta_q\) from the initial difference to zero displacement and zero velocity at s=1. Define \(Y_s=X_s+\eta(s)\). As in [4, equation (18)], it solves the reference SDE with added control \(\sigma\zeta_s=c_s\), where
\[
 c_s=F(X_q)-\bar F(Y_q)+\gamma\eta_p+\dot\eta_p,\qquad
 \sigma_i=\sqrt{2\gamma T_i}.
\]
The interpolation coefficients are linear in the initial difference, so their squared norms at all times are bounded by \(C|X_0-Y_0|^2\). The uniform reference drift Lipschitz estimate and (19) imply
\[
 A=\int_0^1\|\zeta_s\|^2ds
   \le C\left(|X_0-Y_0|^2+\int_0^1\|b(q(s))\|^2ds\right).
\]
Consequently (21) gives \(E_{\mathbb P}e^{uA}\le e^{C_u/n}\) for each fixed u>0 and sufficiently large n. In particular the exponential change of measure
\[
 d\mathbb Q/d\mathbb P
   =\exp(-\int_0^1\zeta_s\,dB_s-A/2)
\]
is a true martingale density by Novikov. The filtration includes the coupled initial states; conditional expectation given them is one by the martingale property. Under \(\mathbb Q\), Y is the uncontrolled reference process and \(Y_1\) has law \(\rho_n\); under \(\mathbb P\), \(Y_1=X_1\) has law \(\mu_n\). For \(r>1\), put \(u=r-1\). By Cauchy–Schwarz,
\[
 E_{\mathbb Q}(d\mathbb P/d\mathbb Q)^r
 =E_{\mathbb P}\exp(u\int\zeta\,dB+u A/2)
 \le (E_{\mathbb P}e^{(2u^2+u)A})^{1/2}
 \le e^{C_r/n}.
\]
Indeed split the exponential as the square root of the exponential martingale with integrand \(2u\zeta\), times \(e^{(u^2+u/2)A}\); the former martingale has expectation at most one (and is true for large n by the moment bound). Rényi divergence contracts under the terminal map by conditional Jensen applied to the likelihood ratio. Hence \(D_r(\mu_n\mid\rho_n)\le C_r/n\). In the reverse direction start X stationary reference, \(Y_0\) the coupled actual point, use Hermite meeting, and change measure into actual uncontrolled dynamics. The same control-energy estimate now uses \(b(\bar q)\) in (21). This proves (6). The construction is valid for each fixed r and sufficiently large n; it does not claim arbitrary Rényi orders at each fixed n.

Put \(f_n=d\mu_n/d\rho_n\). Mutual absolute continuity and invariance of \(\rho_n\) under momentum reversal give, for every fixed \(a>0\) and sufficiently large n,
\[
 \sup_n E_{\mu_n}e^{a|\log f_n(X)|}+
        \sup_n E_{\mu_n}e^{a|\log f_n({\cal R}X)|}<\infty,   \tag{22}
\]
where the suprema mean the sufficiently large n allowed for this a. More explicitly \(\int f_n^{1+a}d\rho_n\) is bounded by (6); \(\int f_n^{1-a}d\rho_n\) is bounded by Jensen when \(a\le1\), and by reverse Rényi when \(a>1\). For reversed \(X\), use Cauchy–Schwarz on \(\int f_n(x) f_n({\cal R}x)^{\pm a}d\rho_n(x)\), the \(\rho_n\) symmetry, and the positive/negative power bounds in (6). Since \(e^{a|\log f|}\le f^a+f^{-a}\), this proves (22). Stationarity and Cauchy–Schwarz show that the endpoint error \(R_n(t)=r_n(X_0)-r_n({\cal R}X_t)\) satisfies
\[
 \sup_{t\ge0,\ n\ge n(a)} E e^{a|R_n(t)|}\le C_a.            \tag{23}
\]
This is stronger than convergence in probability at each time; it is uniform over arbitrary observation times.

Apply the Hölder bounds (18) with \(S_n(t)\) and \(B_n(t)\) in place of \(B_n,B_{n,R}\) using (1),(23). For each fixed \(\eta>0\) and bounded s, the error log moments are bounded uniformly in t and all sufficiently large n. Multiply by \(n/t_n\); they vanish when \(t_n/n\to\infty\). By (4), the resulting upper and lower quadratic pressure bounds converge to the same value as \(\eta\downarrow0\), uniformly on compact s-intervals. This proves the simultaneous-time entropy assertion.

## 6. Existence and identity of the fixed-volume pressures

We give the additional positive-kernel argument needed for the order of limits (2),(3); it does not follow merely from the uniform estimates above.

Fix a bounded tilt interval \(|\lambda|\le\Lambda\) and large n. Write
\(F_\lambda(x)=-\lambda\sum_i g_i j_i(x)\);
it is smooth and \(|F_\lambda(x)|\le C_\Lambda |z|^2/n\). Let \(L_n\) be the actual generator, and define its Feynman–Kac semigroup
\[
 Q_t^\lambda h(x)=E_x[e^{\int_0^t F_\lambda(X_s)ds}h(X_t)].
\]
We apply the actual discrete positive-kernel theorem of Ferré–Rousset–Stoltz [5], Theorems 1 and 2, to a sufficiently small fixed time step \(\tau>0\). We verify all assumptions with constants permitted to depend on the finite n except where explicitly claimed. In the transformed coordinates, the drift satisfies \(z\cdot b_n(z)\le-a_0|z|^2\) by the same-noise contraction against zero, and the diffusion matrix has a uniform operator bound. For some small fixed a>0 put \(W(x)=e^{a|z|^2}\). Then
\[
 \frac{L_n W_b}{W_b}\le C_n-b a_0|z|^2,
       \quad W_b=e^{b|z|^2},\quad a/2\le b\le a ,
\]
using the elementary Gaussian-exponential generator formula and choosing a small. Choose \(\tau\) small and \(b(s)=a e^{-a_0s/4}\) with \(b(s)\ge a/2\) for \(0\le s\le\tau\). For sufficiently large n,
\[
 |F_\lambda(x)|\le \tfrac14 b(s)a_0|z|^2 .
\]
Thus the function \(u(s,x)=e^{Cs}e^{b(s)|z|^2}\), with a finite \(C=C_n\) dominating the generator constant, satisfies \(\partial_s u\ge(L_n+F_\lambda)u\), \(u(0)=W\). Itô's formula stopped on large balls applied to the time-reversed supersolution, followed by Fatou for the nonnegative quantity, gives
\[
 Q_s^\lambda W(x)\le e^{C_ns}e^{b(s)|z|^2},\qquad 0\le s\le\tau .
 \tag{24}
\]
In particular \(Q_\tau^\lambda W/W\to0\) at infinity, and \(Q_s^\lambda W\le C_n W\) uniformly \(s\in[0,\tau]\). This is exactly [5, Assumption 1] for expanding compact balls. The stationary actual law has \(\mu_n(W)<\infty\): by (10) with all weights summed from the past, \(|z|^2\le C\sum_{y,\ell\le0}e^{-a'|\ell|}b_{y\ell}^2\), and choose the fixed a smaller if necessary. The inhomogeneous Gibbs reference also has finite moments of \(W^2\) for small such a by its uniformly strictly positive quadratic lower energy bound.

For precision we give a direct verification that \(Q_\tau^\lambda\) has an everywhere strictly positive continuous density on the finite state space \(\mathbb R^{2(n+1)}\). Take as reference the free kinetic diffusion \(dq_i=p_i dt,\ dp_i=\sigma_i dB_i\) with constant positive \(\sigma_i=\sqrt{2\gamma T_i}\). Its time-\(\tau\) endpoint law has a nondegenerate Gaussian density (per coordinate the covariance of \(B_\tau,\int_0^\tau B_sds\) is nonsingular). The actual drift changes only the noisy p equation by \(d(q,p)=F(q)-\gamma p\), which is globally Lipschitz and has linear growth with uniform coefficients. For a sufficiently small fixed \(\tau\), the Girsanov exponential under the free process is integrable by Novikov: its squared-control cost is bounded by \(C\tau(|x|^2+\sum_i\sup_{s\le\tau}|B_i(s)|^2)\), so the required Brownian exponential moments exist at small \(\tau\). The constants in the coefficient are uniform in n, and at fixed n the product of finitely many moments is finite.

The likelihood exponent along a free path is
\[
 {\cal L}(q,p)=\int_0^\tau(\sigma^{-2}d(q,p))\cdot dp
                   -\frac12\int_0^\tau|\sigma^{-1}d(q,p)|^2ds .
\]
The stochastic integral has a continuous path representation: integrate the \(F(q)\cdot dp\) weighted by the constant diagonal \(\sigma^{-2}\) by parts (q has finite variation and derivative p), and integrate the linear friction term using Itô's formula for the weighted square of p. These give continuous endpoint terms and ordinary integrals of quadratic-growth functions, since \(\nabla F\) is bounded; the Itô correction in the friction term is a constant. Adding \(\int_0^\tau F_\lambda\) preserves this representation. On compact endpoint sets its upper bound is \(C_{n,K}+C\tau\sup_{s\le\tau}|(q_s,p_s)|^2\): drop the nonpositive control-square integral, use the bounded Hessian on the remaining quadratic p terms, and \(|F_\lambda|\le C_\Lambda|z|^2/n\). Here C can be chosen uniform in n large.

Conditioning the free Gaussian process on its endpoint yields a Gaussian bridge with a mean path continuous in its two endpoints and a centered bridge law independent of them. The centered velocity bridge is representable as the original Brownian motion with its linear regressions on \(B_\tau\) and \(\int_0^\tau B_s ds\) subtracted; by scaling the two coefficients (the latter with a factor \(\tau^{-1}\)) are bounded uniformly over \(s/\tau\in[0,1]\). Thus its coordinate sup norms are bounded by a constant times the original Brownian sup norms, and the centered position path is its time integral. For small enough \(\tau\), the preceding exponential upper bound is integrable uniformly on each compact endpoint set by the Brownian Gaussian sup estimate. Therefore the free endpoint Gaussian density multiplied by the bridge expectation of \(\exp({\cal L}+\int F_\lambda)\) is a continuous, finite and strictly positive function of both endpoints. This is exactly the density of \(Q_\tau^\lambda\) by Girsanov and disintegration. This explicit short-time argument needs neither uniform-in-dimension hypoelliptic kernel constants nor a global Girsanov integrability condition over long times.

As a result, [5, Assumption 2] holds by minorizing with normalized Lebesgue measure on each compact ball and the strictly positive minimum of this continuous density there; the accompanying irreducibility condition follows because these balls exhaust space and the kernel has Lebesgue density. Assumption 3 follows by continuity of the density when terminal functions are bounded on a compact ball. We already checked Assumption 1 in (24). [5, Theorem 2] gives the existence of the log spectral radius pressure for the kernel \(Q_\tau^\lambda\) from every initial probability with finite W moment, and Theorem 1 gives convergence of its normalized iterates in the W-weighted test norm to a probability \(\nu_\lambda^*\) with finite W moment. In particular, if \(\nu(W)<\infty\),
\[
 \lim_{k\to\infty}\frac1{k\tau}\log \nu((Q_\tau^\lambda)^k1)
    =\tau^{-1}\log\Lambda_n(\lambda).                        \tag{25}
\]
For any residual \(s\in[0,\tau]\), \(Q_s^\lambda1\le C_n W\). On any fixed compact ball \(K\) it is uniformly bounded below by a strictly positive constant: Jensen and the finite-time second-moment bound yield \(Q_s^\lambda1(x)\ge\exp(-E_x\int_0^s|F_\lambda|)>0\) uniformly there. Normalized iterate convergence with 1_K and W, choosing K with \(\nu_\lambda^*(K)>0\), thus bounds \(\nu((Q_\tau^\lambda)^k Q_s^\lambda1)/\nu((Q_\tau^\lambda)^k1)\) above and below by finite positive constants for all large k, uniformly in s. Hence (25) gives the actual continuous-time bulk pressure with initial law \(\mu_n\).

It remains to justify that the endpoint weights in the full entropy do not change this pressure at fixed n, without requiring all exponential moments at that fixed n. By (1), the full generating function equals
\[
 \int f_n(x)^{1-\lambda}\rho_n(dx)\,
          (Q_t^\lambda H_\lambda)(x),\qquad
 H_\lambda(x)=f_n({\cal R}x)^\lambda.                      \tag{26}
\]
For every bounded \(\lambda\) interval, the finite fixed orders in (6) imply \(H_\lambda\in L^r(\mu_n)\) for each prescribed finite r, provided n is sufficiently large depending on that r and the interval. This follows by Cauchy–Schwarz against \(\rho_n\) and its momentum reversal symmetry, using both positive and negative powers from (6). Likewise the initial finite positive measure \(f_n^{1-\lambda}\rho_n\) has finite W moment by Hölder, (6) and the chosen small Gibbs exponential moment. Its mass is positive and finite; normalize it into a probability when applying (25).

We need smoothing of the terminal weight into the W space. The ordinary Markov semigroup \(P_\tau\) satisfies a power-Harnack bound
\[
 P_\tau h(x)\le (P_\tau h^r(y))^{1/r}
                      \exp(C_\tau |x-y|^2/(r-1)),\quad r>1,\ h\ge0.
 \tag{27}
\]
For completeness the same controlled meeting used in §5 proves (27): start actual X at x, construct Y from y with cubic Hermite displacement over \([0,\tau]\) so that \(Y_\tau=X_\tau\). The extra momentum control cost is bounded deterministically by \(C_\tau|x-y|^2\) because the drift is globally Lipschitz and the interpolation derivatives scale by constants depending on fixed \(\tau\). Under the Girsanov measure Y is uncontrolled. Hölder with exponents r and \(r'=r/(r-1)\) and the same exponential martingale estimate as §5 bound the likelihood moment root by \(\exp(C_\tau |x-y|^2/(r-1))\) (the exponent in the moment is proportional to \(r'(r'-1)\), divided by \(r'\)). This gives (27). Integrating its r-th power in y over a fixed bounded ball with positive \(\mu_n\)-mass and stationarity, one gets
\[
 P_\tau h(x)\le C_{n,r}\|h\|_{L^r(\mu_n)}
                    \exp(C'_\tau|z|^2/(r-1)).
 \tag{28}
\]
The constants in the exponential are independent of n since the drift Lipschitz, noise inverse and linear coordinate norm bounds are uniform.

Cauchy–Schwarz and (28) applied to \(H_\lambda^2\) give
\[
 Q_\tau^\lambda H_\lambda(x)
 \le (P_\tau H_\lambda^2(x))^{1/2}
           (E_x e^{2\int_0^\tau |F_\lambda(X_s)|ds})^{1/2}.
\]
The second factor is bounded by \(C_n\exp(C_\Lambda |z|^2/n)\): use the uniform contraction against the deterministic zero-start solution with the same noise and the finite-time version of the pathwise noise-envelope estimate in §2, which bounds the integrated squared norm by \(C|z|^2+C\sum_y b_{y0}^2\). Independence and the fixed small exponential moments of the Brownian sup squares give the bound for large n. In (28), choose a single r sufficiently large that the first factor's quadratic exponent is smaller than \(a/2\) in the definition of W. Then take n sufficiently large to ensure the required \(L^{2r}\) moments and the second exponent small enough. It follows that
\[
 H'_\lambda:=Q_\tau^\lambda H_\lambda\in B_W^\infty .
 \tag{29}
\]
This is a strictly positive continuous function. Positivity follows from the positive weighted kernel and \(H_\lambda>0\) Lebesgue-almost everywhere (the stationary laws here have positive densities, from the ordinary kernel positivity and stationarity). Continuity follows first for bounded compactly supported terminal functions by the kernel continuity; then approximate \(H_\lambda\) in \(L^{2r}(\mu_n)\) using nonnegative bounded compact truncations. The same smoothing bound shows uniform convergence on compact x sets. This also proves (29) without assuming a pointwise density-ratio bound.

For \(s\in[0,\tau]\), \(Q_s^\lambda H'_\lambda\) is uniformly bounded above by \(C_n W\) using (24),(29). It is bounded below by a strictly positive constant on any fixed compact starting ball uniformly in s: choose a larger compact ball, on which the continuous \(H'_\lambda\) has a positive minimum; from the starting ball there is uniformly positive probability to stay in the larger ball over time \([0,\tau]\) (the additive Brownian sup can be chosen bounded, then use the globally Lipschitz ordinary path integral equation). On this event the bounded potential multiplies the lower bound by at worst a fixed positive factor. Apply (25) and normalized iterate convergence with initial probability proportional to \(f_n^{1-\lambda}\rho_n\) and terminal function \(Q_s^\lambda H'_\lambda\). Exactly the same compact lower and W upper comparison as for the bulk pressure shows that (26), at \(t=k\tau+\tau+s\), has limit \(t^{-1}\log=\tau^{-1}\log\Lambda_n(\lambda)\). All moments in this calculation are finite for \(t\ge\tau\); at smaller times they are finite by Hölder with the endpoint moments (22) and the deterministic bound on the current. Thus (2) holds, on every fixed compact tilt interval for sufficiently large n, without assuming all powers at a fixed volume.

The finite-time entropy fluctuation relation \(E e^{-\lambda S_n(t)}=E e^{-(1-\lambda)S_n(t)}\) follows by change of measure under the involution \(\Theta_t\) from its exact definition (the two path laws are equivalent by [3]). Consequently it transfers to the finite-volume pressures wherever both are finite in the stated range.

## 7. Thermodynamic limit and large deviations

The uniform-in-time expansion (17),(18) for the bulk current has an error after scaling by n/t bounded by \(o_n(1)+O(1/t)\) uniformly over fixed real tilt intervals, while its mean and integrated variance limits are (8),(9). At each sufficiently large n its continuous-time pressure exists and equals the full entropy pressure by §6. Taking first \(t\to\infty\), then \(n\to\infty\), therefore proves (3) with local uniformity. This is the order of limits not covered by the earlier finite-time central limit theorem.

When \(t_n/n\to\infty\), the simultaneous statements for bulk and entropy give finite log-moment limits for every real argument (replace \(-\lambda\) with any real tilt) at speed \(t_n/n\), for the variables \(n B_n(t_n)/t_n\) or \(n S_n(t_n)/t_n\). The limiting function is \(m(\theta+\theta^2)\) in the positive-tilt convention \(e^{\theta B}\). It is differentiable on the whole real line and strictly convex, and the same moment bounds give exponential tightness by Chernoff at both signs. The standard Gärtner–Ellis theorem therefore gives the full large deviation upper and lower bounds with good Legendre rate \(\sup_\theta[\theta s-m(\theta+\theta^2)]=(s-m)^2/(4m)\). This proves (5). The symmetry of the rate is a consequence of this exact pressure, not a Gaussian assumption.

## References and scope

[1] F. Bonetto, J. L. Lebowitz, J. Lukkarinen, S. Olla, *Heat conduction and entropy production in anharmonic crystals with self-consistent stochastic reservoirs*, J. Stat. Phys. 134 (2009), 1097–1119, https://arxiv.org/pdf/0809.0953v2. Original model and stationary entropy production.

[2] Blake Stone, *Nonlinear Fourier law at fixed small bias for uniformly convex anharmonic crystals with self-consistent reservoirs*, January 1, 2027, https://github.com/blakestone-x/math/blob/283a84e4b7ed348323c06114e384844cc388ced5/Mathematical-Physics/BonettoLebowitzLukkarinenOlla-StrongFrictionAnharmonicSelfConsistentReservoirs-FixedSmallBiasNonlinearFourierLaw-20270101/paper.md. Exact contraction, fixed-bias branch and nonlinear Fourier coefficient.

[3] Blake Stone, *Brownian entropy-production fluctuations at the macroscopic transport scale in a self-consistent anharmonic reservoir chain*, January 1, 2027, https://github.com/blakestone-x/math/blob/9cd6b6f9ee411a39c2d2cc470214ee07de1802a7/Mathematical-Physics/BonettoLebowitzLukkarinenOlla-StrongFrictionReservoirChain-MesoscopicEntropyProduction-BrownianFluctuationLaw-20270101/paper.md. Equation (11) actual covariance decay, equations (18)–(19) exact variance coefficient, equation (27) exact full entropy with Gibbs-reference endpoints. This is the earlier finite-time result; the long-time and all-fixed-tilt conclusions here are distinct.

[4] Blake Stone, *Global local-Gibbs equivalence and its sharp dimension threshold in strongly damped anharmonic heat conduction*, January 1, 2027, https://github.com/blakestone-x/math/blob/9ef903a9cfd503838c22b24d613e506162518cfb/Mathematical-Physics/BonettoLebowitzLukkarinenOlla-UniformlyConvexReservoirs-GlobalLocalGibbsEquivalence-SharpEntropyDimensionPhase-20270101/paper.md. Exact reference force and stationarity, Hermite meeting entropy construction. Its KL bound is strengthened to the Rényi estimate (6), not assumed to imply it.

[5] Grégoire Ferré, Mathias Rousset, Gabriel Stoltz, *More on the long time stability of Feynman–Kac semigroups*, Stochastic Processes and their Applications, https://arxiv.org/abs/1807.00390. Actual Assumptions 1–3, Theorems 1–2 (positive-kernel weighted stability and pressure), printed preprint pp. 4–8. The model-specific kernel and hypotheses are explicitly verified above; the positive-kernel theorem is not new.

[6] J. L. Lebowitz and H. Spohn, *A Gallavotti–Cohen-type symmetry in the large deviation functional for stochastic dynamics*, J. Stat. Phys. 95 (1999), 333–365, https://arxiv.org/abs/cond-mat/9811220; L. Rey-Bellet and L. E. Thomas, *Fluctuations of the entropy production in anharmonic chains*, Ann. Henri Poincaré (2002), https://arxiv.org/abs/math-ph/0110025. Classical finite-system fluctuation theorem and finite-chain entropy large-deviation results for a different boundary-reservoir setting. No first stationary fluctuation-symmetry or general large deviation theorem is claimed.

Current primary source searches find the original self-consistent reservoir stationary-conductivity work, harmonic and boundary-only fluctuation results, and standard Feynman–Kac spectral theory. They do not locate the model-specific exact all-fixed-tilt thermodynamic pressure and nonlinear coefficient in (3). The mathematical result is for the stated bulk Langevin reservoirs with strong friction; in particular it does not resolve the historic boundary-only chain fluctuation theorem or derive a fluctuating macroscopic energy equation for energy-conserving bulk dynamics.


## Verification receipt

Three independent cold mathematical reviews passed the entire proof, including the unbounded connected-set analytic bound, selected Gaussian block envelope, bidirectional Rényi upgrade, short-time Feynman–Kac kernel and pressure smoothing. A separate direct harmonic chain diagnostic solved the stationary covariance and stabilizing tilted algebraic Riccati equations for chain lengths n=4, 8, 16, 24, 32 and seven tilts. The maximum observed error from the finite-size quadratic comparison fell from 5.97×10^-6 to 1.15×10^-7, with fluctuation-symmetry residual at most 2.21×10^-13. The standalone Python program and complete numerical output accompany this manuscript; these checks are a numerical sanity test, not the anharmonic proof.
