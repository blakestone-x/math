# Fractional kinetics for weak-cookie walks in heavy-tailed trap landscapes: exact stable clock and quenched-in-probability path limit

Blake Stone — January 1, 2027

## Abstract

We construct an exact fractional-kinetics limit for a nearest-neighbour walk with weak spatial cookie excitation and independent heavy-tailed site traps on \(\mathbb Z^d,\ d\ge2\). The microscopic embedded walk is path-dependent, not an independent-increment random walk. For arbitrary decreasing triangular cookie profiles with the weak scaling of [1], the physical-time limit is its effective spatial diffusion evaluated at the inverse of an independent stable subordinator. We identify the exact clock coefficient under quantile normalization, for general regularly varying trap tails, and prove both annealed convergence and convergence in probability of the quenched path laws. The proof combines the weak-cookie local-time histogram with vanishing overlaps between disjoint operational intervals and between two independent skeletons. In the plane, where global contiguity to simple walk is not available, the replica overlap bound follows from the uniform conditional local-time bootstrap and a pointwise Green estimate. Classical simple-walk trap limits of Ben Arous–Černý and Černý–Wassmer are explicitly credited.

## 1. Model and theorem

Fix \(d\ge2\) and the weak-cookie skeleton of [1, Theorems 1–2]. We restate the setting. For each \(n\) let \(1=w_{n,1}\ge w_{n,2}\ge\cdots\ge0\) be deterministic cookie weights, let \(F_n\) be their piecewise-linear cumulative function \(F_n(m)=\sum_{j=1}^m w_{n,j}\) and \(F_n(0)=0\), let \(\lambda\ge0\), and let \(b:\mathbb R^d\to\mathbb R^d\) be a bounded Borel field continuous outside a closed Lebesgue-null set. On the \(V_j\)-th visit to site \(X_j\), where \(V_j=\#\{i\le j:X_i=X_j\}\), the embedded nearest-neighbour walk has probabilities
\[
 \mathbb P(X_{j+1}=X_j\pm e_i\mid\mathcal F_j)
    =\frac1{2d}\pm\frac{\kappa_n}{2}w_{n,V_j}b_i(X_j/\sqrt n).
\]
In \(d=2\), put \(\ell_n=\log n,\ \kappa_n=\lambda\ell_n/(\sqrt n F_n(\ell_n))\), and assume \(F_n(v\ell_n)/F_n(\ell_n)\to f(v)\) for every \(v>0\). In \(d\ge3\), put \(\ell_n=1,\ \kappa_n=\lambda/\sqrt n\), and assume \(w_{n,j}\to w_j\) at every fixed rank \(j\). Let
\[
 c_d=\pi\quad(d=2),\qquad
 c_d=\mathbb P_0(S_j\ne0\ \forall j\ge1)\quad(d\ge3),
\]
where \(S\) is ordinary simple walk. Define the drift multiplier
\(\mathfrak a_d=\pi\mathbb E f(Z)\) in the plane, \(Z\sim{\rm Exp}(\pi)\), and \(\mathfrak a_d=\mathbb E w_G\) in transient dimensions, \(G\) geometric on \(\{1,2,\ldots\}\) with parameter \(c_d\). The theorem of [1] gives
\[
 Y_n(t)=X_{\lfloor nt\rfloor}/\sqrt n
 \ \Longrightarrow\ Y(t),\qquad
 dY_t=d^{-1/2}dW_t+\lambda\mathfrak a_d b(Y_t)\,dt.          \tag{1}
\]
We use linear interpolation for \(Y_n\) when convenient.

Independently of the entire skeleton, sample iid site trap depths \(\tau_x>0\), finite almost surely, with tail \(\overline F(u)=\mathbb P(\tau_x>u)\) regularly varying at infinity with index \(-\alpha\), \(0<\alpha<1\). Independently of both, take iid mean-one exponentials \(e_j\). The physical waiting time at the \(j\)-th departure is \(\tau_{X_j}e_j\). Define the clock and physical path by
\[
 C_n(k)=\sum_{j<k}\tau_{X_j}e_j,\qquad
 N_n(t)=\max\{k:C_n(k)\le t\},\qquad
 Z_n^{\rm phys}(t)=X_{N_n(t)} .
\]
For a fixed \(n\) nonexplosion holds almost surely. If the embedded walk has a finite range, the minimum trap depth on that range is positive and the infinite exponential sum diverges. If its range is infinite, conditional on the independent skeleton the contributions at first visits to distinct sites are iid positive products \(\tau e\), whose sum diverges almost surely. Thus the inverse is well-defined; by Fubini also for almost every trap environment and conditional path law, for each \(n\).

Set \(r_n=n/\ell_n\), choose any deterministic quantiles \(u_n\) with
\(r_n\overline F(u_n)\to1\), and put \(a_n=\ell_n u_n\). Existence of such quantiles and \(u_n/r_n\to\infty\) follow from regular variation with \(\alpha<1\). Define
\[
 K_{d,\alpha}=c_d^{\,1-\alpha}\Gamma(1+\alpha)\Gamma(1-\alpha).
\]
Let \(V\) be the positive \(\alpha\)-stable subordinator independent of \(Y\) with Laplace exponent
\[
 \mathbb E e^{-s V(t)}
       =\exp(-tK_{d,\alpha}s^\alpha),\qquad s,t\ge0,
 \quad E(t)=\inf\{u:V(u)>t\}.
\]

**Theorem.** Under the above assumptions, annealed convergence in law holds jointly:
\[
 (Y_n,\ C_n(\lfloor n\,\cdot\rfloor)/a_n)
        \ \Longrightarrow\ (Y,V),                        \tag{2}
\]
on locally finite time windows, with the continuous-limit uniform topology for the spatial path and the Skorokhod \(M_1\) topology for the clock. Consequently
\[
           Z_n^{\rm phys}(a_n\,\cdot)/\sqrt n
                  \ \Longrightarrow\ Y(E(\cdot))         \tag{3}
\]
in the continuous-limit uniform topology on compact time intervals (equivalently convergence in \(J_1\) to the continuous limit). In addition both (2) and (3) hold in probability of the quenched law over the trap environment: the conditional probability measure given the entire iid collection \((\tau_x)\) converges weakly in probability to the displayed deterministic limiting path law. We do not claim almost-sure quenched convergence along the full sequence.

For the pure tail \(\overline F(u)\sim u^{-\alpha}\) one may take
\(a_n=(n\ell_n^{\alpha-1})^{1/\alpha}\). In the central inward case \(b(y)=-y/|y|\) away from zero, \(b(0)=0\), (3) is a fractional-kinetics diffusion with the exact inward drift multiplier from [1]. The theorem is about independent site traps and a weak path-dependent embedded walk. It does not assert such a limit for fixed nonzero cookie excitation, correlated trap and cookie environments, asymmetric trap-induced jump rules, or physical microscopic systems outside this model.

## 2. Local-time ingredients on subintervals

Write \(I=(s,t]\) for an operational interval in \([0,T]\), and define its departure positions to be the indices \(\lfloor ns\rfloor\le j<\lfloor nt\rfloor\); the notation ignores the endpoint convention in the real variable, which makes no difference in our limits. Put
\[
 L_I(x)=\#\{j\in I:X_j=x\},\qquad
 R_I=\{x:L_I(x)>0\},\qquad
 H_I(x)=\sum_{j\in I:X_j=x}e_j.
\]

We first record the local-time histogram convergence on each fixed interval:
\[
 \frac1{r_n}\sum_{x\in R_I}\delta_{L_I(x)/\ell_n}
     \ \Longrightarrow\
 \begin{cases}
  \pi(t-s)\,{\rm Exp}(\pi),&d=2,\\
  c_d(t-s)\,\mathcal L(G),&d\ge3,
 \end{cases}                                             \tag{4}
\]
weakly in probability, including its first moment. Here \(G\) is the geometric variable already defined. This is not limited to intervals starting at operational time zero.

For clarity, (4) follows from the proof of [1, §§2–5] in the following way. In the plane, every conditional block comparison and conditional future local-time estimate is uniform over arbitrary histories. For \(m_n=\lfloor n/(\log n)^K\rfloor\), \(K>8\), the conditional range upper estimate holds starting at the deterministic index \(\lfloor ns\rfloor\), and the first-departure identity within the interval (first from a site **during that interval**, regardless of its earlier cookie history) combined with the arbitrary-past conditional future-local-time upper
\[
 \sup_{\rm past,z,\ h\le nT+1}
 \mathbb E[\#\text{ departures from }z\text{ during next }h
                     \mid\text{past}]
 \le(\pi^{-1}+o(1))\ell_n                                 \tag{5}
\]
gives the corresponding interval range lower expectation. The same martingale block sum then gives \(|R_I|/r_n\to\pi(t-s)\). The recent-window rank comparison of [1, §4] applies at every index at least \(m_n\) into this interval: conditional on the beginning of that short window, its reversed increments are within \(o((\log n)^{-2})\) total variation of the simple-walk ones. The total excess from earlier visits within \(I\) is bounded by the same long-lag pair estimate, because (5) minus the uniform short future local-time lower yields
\[
 \sum_{\substack{0\le i<j\le nT+1\\j-i>m_n}}
                  \mathbb P(X_i=X_j)=o(n\ell_n).          \tag{6}
\]
This gives the exponential temporal rank histogram restricted to the interval, with its first \(m_n\) indices negligible. Apply the exact visit-rank tail inversion of [1, §5] now to ranks counted from the interval start. This proves (4). The first moment is \((r_n\ell_n)^{-1}\sum_x L_I(x)\to t-s\), which coincides with the limiting first moment; the same truncated-moment subtraction argument as in [1] gives uniform integrability of linear-growth functions in probability.

In \(d\ge3\) the whole \(nT\)-step skeleton likelihood relative to ordinary simple walk has bounded second moment, by [1, §9]. Hence reference probability-\(o(1)\) events transfer. The reference interval increments are ordinary independent simple walk, and the geometric visited-site histogram follows either from [2, Theorem 1.2] or the finite-memory reversal proof of [1]. This proves (4) with the geometric mark and first-moment assertion.

We will also need the following interval-overlap fact:
\[
 |R_I\cap R_J|=o_{\mathbb P}(r_n)
 \quad\text{for two fixed disjoint operational intervals}. \tag{7}
\]
In the plane, assume \(I\) precedes \(J\). The expected number of equal-position index pairs in the two intervals with gap greater than \(m_n\) is \(o(n\ell_n)\), by (6). For gap at most \(m_n\) the earlier index must be within \(m_n\) steps of the right endpoint of \(I\). Conditional on that index and position, (5) bounds its expected total future equal-position pairs by \(O(\ell_n)\). Thus the expected number of such short-gap pairs is \(O(m_n\ell_n)=o(n\ell_n)\). It follows that \(\sum_x L_I(x)L_J(x)=o_{\mathbb P}(n\ell_n)\). Sites in both ranges with both counts at least \(\varepsilon\ell_n\) then number \(o_{\mathbb P}(n/\ell_n)\) for each fixed \(\varepsilon>0\). The number with one count between 1 and \(\varepsilon\ell_n\), divided by \(r_n\), is bounded in the limit by a constant times \(\mathbb P({\rm Exp}(\pi)\le\varepsilon)\), by (4). Let \(\varepsilon\downarrow0\) to prove (7).

In \(d\ge3\), under the ordinary reference law the expected number of equal-position pairs across such an interval boundary is at most
\(\sum_{h=1}^{\lceil nT\rceil}h\,\mathbb P(S_h=0)=o(n)\).
Indeed there are at most \(h\) earlier indices per lag \(h\) crossing any fixed boundary, and for simple walk the return probabilities are \(O((h+1)^{-d/2})\), so the sum is \(O(\sqrt n)\), \(O(\log n)\), or \(O(1)\) for \(d=3,4,\ge5\), respectively. This bounds the number of shared sites and transfers by the full-window likelihood bound to the actual skeleton. Hence (7) holds in every dimension considered.

## 3. The exponential holding-time weights

For each fixed interval \(I\),
\[
 \frac1{r_n}\sum_x (H_I(x)/\ell_n)^\alpha
      \ \longrightarrow\
      C_{d,\alpha}(t-s),\qquad
 C_{d,\alpha}=c_d^{1-\alpha}\Gamma(1+\alpha).              \tag{8}
\]
To prove it in the plane, condition on the skeleton. \(H_I(x)\) is Gamma of shape \(L_I(x)\) and rate one, with mean and variance \(L_I(x)\); for zero counts use zero. For \(0<\alpha<1\), \(|u^\alpha-v^\alpha|\le|u-v|^\alpha\), and conditional Jensen therefore gives
\[
 \mathbb E\!\left[\sum_x
  \left|(H_I(x)/\ell_n)^\alpha-(L_I(x)/\ell_n)^\alpha\right|
                      \bigg|\text{skeleton}\right]
 \le \ell_n^{-\alpha}\sum_{x\in R_I} L_I(x)^{\alpha/2}
 \le \ell_n^{-\alpha}|R_I|^{1-\alpha/2}(nT+1)^{\alpha/2}.
\]
Since \(|R_I|=O_{\mathbb P}(r_n)\), the conditional expectation, divided by \(r_n\), is \(O(\ell_n^{-\alpha/2})\) on events of probability arbitrarily close to one. Thus the difference of the two normalized power sums tends to zero in probability. By (4) and its first-moment control, the local-time power sum converges to \(\pi(t-s)\mathbb E Z^\alpha\), \(Z\sim{\rm Exp}(\pi)\). This is (8) in the plane.

For \(d\ge3,\ \ell_n=1\), condition on the skeleton again. The \(H_I(x)\) are independent over distinct sites. Gamma shape \(m=L_I(x)\) has fractional moment \(\Gamma(m+\alpha)/\Gamma(m)\le m^\alpha\), by Jensen, and second fractional moment at most \(C_\alpha(m^{2\alpha}+1)\) for \(m\ge1\). The latter follows, for example, from its explicit mean and variance and Lyapunov's moment inequality since \(2\alpha<2\). Hence the conditional variance of the normalized power sum is bounded by
\(C_\alpha n^{-2}\sum_{x\in R_I}(L_I(x)^{2\alpha}+1)\to0\)
deterministically: the sum is at most \(C_T(n+n^{\max(1,2\alpha)})\) using \(\sum L_I\le nT+1\). Its conditional mean tends in probability to
\[
 c_d(t-s)\mathbb E[\Gamma(G+\alpha)/\Gamma(G)]
\]
by (4) with first-moment control. If \(G\) is geometric with parameter \(c_d\) on positive integers and the conditional sum is Gamma of shape \(G\), its mixed Laplace transform is
\[
 \sum_{m\ge1}c_d(1-c_d)^{m-1}(1+s)^{-m}
    =c_d/(c_d+s).
\]
It is therefore exactly \({\rm Exp}(c_d)\), with \(\alpha\)-th moment \(c_d^{-\alpha}\Gamma(1+\alpha)\). This proves (8) in transient dimensions as well.

We also have the overlap estimate for holding powers,
\[
 \frac1{r_n}\sum_x \min(H_I(x)/\ell_n,H_J(x)/\ell_n)^\alpha
                         \longrightarrow0\quad\text{in probability} .
                                                               \tag{9}
\]
Indeed the sum is supported on the common range in (7). On a set of \(o_{\mathbb P}(r_n)\) sites its value is at most the number of sites to the \(1-\alpha\) power times \((\sum_{j\in I} e_j/\ell_n)^\alpha\), by Hölder or concavity. The latter sum before taking the power is \(O_{\mathbb P}(r_n)\) by the exponential mean-one LLN or Markov inequality. This proves (9).

## 4. Laplace normalization and independent clock increments

Let \(\psi(s)=-\log\mathbb E e^{-s \tau_0}\). The elementary Laplace asymptotic for a nonnegative random variable of regularly varying tail of index \(-\alpha\), \(0<\alpha<1\), is
\[
 \psi(s)\sim\Gamma(1-\alpha)\overline F(1/s)\quad(s\downarrow0).
\]
It follows by integrating \(1-\mathbb E e^{-s\tau}=\int_0^\infty s e^{-s u}\overline F(u)\,du\), scaling \(u\) by \(1/s\), and using the uniform convergence theorem and Potter bounds for regular variation to dominate near zero and infinity. The logarithm is asymptotic to the same quantity because it tends to zero. In particular \(r_n\psi(1/u_n)\to\Gamma(1-\alpha)\), and uniform convergence on compact multiplicative intervals and Potter bounds hold for the ratio \(\psi(v/u_n)/\psi(1/u_n)\).

The following useful triangular-array consequence will be applied twice. Let nonnegative arrays \(W_{n,x}\) have at most \(O_{\mathbb P}(r_n)\) nonzero entries, total sum \(O_{\mathbb P}(r_n)\), and \(\max_x W_{n,x}/u_n\to0\) in probability. Then
\[
 \sum_x\psi(W_{n,x}/u_n)
        -\frac{\Gamma(1-\alpha)}{r_n}\sum_x W_{n,x}^\alpha
 \longrightarrow0\quad\text{in probability}.             \tag{10}
\]
Choose \(\varepsilon>0\) with \(0<\alpha-\varepsilon<\alpha+\varepsilon<1\). With probability tending to one, the entire array satisfies \(W_{n,x}/u_n\) below the fixed neighbourhood threshold needed for Potter bounds. Uniformly on this event,
\[
 r_n\psi(v/u_n)\le C\max(v^{\alpha-\varepsilon},v^{\alpha+\varepsilon})
 \quad(v>0).
\]
For \(v\le\delta<1\), the scaled sum contribution is bounded by \(C\delta^{\alpha-\varepsilon}\) times the number of nonzero entries divided by \(r_n\). For \(v\ge M>1\) it is bounded by \(C M^{\alpha+\varepsilon-1}\) times the total sum divided by \(r_n\). The comparison power sum has the analogous bounds. On \([\delta,M]\), uniform regular variation makes the per-entry scaled error \(o(1)\), and the number of entries divided by \(r_n\) is tight. Let \(\delta\downarrow0,\ M\to\infty\) after the fixed-cutoff estimates to obtain (10).

Take a fixed operational partition \(0=t_0<t_1<\cdots<t_q\le T\) and nonnegative Laplace parameters \(s_1,\ldots,s_q\). Denote its intervals by \(I_i\), and put
\[
 W_{n,x}=\sum_{i=1}^q s_i H_{I_i}(x)/\ell_n.
\]
The number of nonzero entries is \(O_{\mathbb P}(r_n)\) by the range estimate, the total is \(O_{\mathbb P}(r_n)\) by the exponential mean bound, and the maximum divided by \(u_n\) tends to zero because \(u_n/r_n\to\infty\). Conditional on skeleton and exponentials, independence of the \(\tau_x\)'s gives exactly the Laplace transform
\[
 \mathbb E_\tau\exp\!\left[-\sum_{i=1}^q
     s_i\frac{C_n(\lfloor nt_i\rfloor)-C_n(\lfloor nt_{i-1}\rfloor)}
                    {a_n}\right]
       =\exp\!\left[-\sum_x\psi(W_{n,x}/u_n)\right].        \tag{11}
\]
For nonnegative \(v,w\) and \(0<\alpha<1\),
\(0\le v^\alpha+w^\alpha-(v+w)^\alpha\le\min(v,w)^\alpha\).
Iterate for finitely many nonnegative summands; at each step use
\(\min(\sum_i v_i,w)^\alpha\le\sum_i\min(v_i,w)^\alpha\)
(which follows by \(\min(\sum_i v_i,w)\le\sum_i\min(v_i,w)\) and subadditivity of the power). Hence (9) shows that the scaled power sum of \(W_{n,x}\) differs negligibly from the sum of the separate interval power sums. By (8) and (10), the exponent on the right of (11) converges in probability to
\[
 \Gamma(1-\alpha)C_{d,\alpha}
                     \sum_i (t_i-t_{i-1})s_i^\alpha
   =K_{d,\alpha}\sum_i (t_i-t_{i-1})s_i^\alpha.           \tag{12}
\]
The conditional transform is bounded by one, so its convergence to this deterministic transform also holds in \(L^1\). Multiplying by any bounded continuous functional of the skeleton path, taking expectations and using its convergence (1), proves joint finite-dimensional convergence of clock increments and skeleton path, with independent stable clock. The deterministic product form in (12) proves independence of the limit's clock increments, as opposed merely to identifying its one-dimensional margins.

The clocks are nondecreasing càdlàg functions. On any fixed finite interval their \(M_1\) tightness follows from finite-dimensional convergence to the stochastically continuous stable subordinator: the interior \(M_1\) oscillation modulus is zero for nondecreasing functions, the endpoint values are tight, and the endpoint increments over lengths \(\delta\downarrow0\) vanish in probability by finite-dimensional convergence and stochastic continuity. Equivalently this is the standard monotone-process \(M_1\) tightness criterion [3,4]. The continuous-interpolation spatial paths are already tight by (1). Hence there is joint tightness in the product topology; the finite-dimensional clock characterization together with the tested skeleton functional identifies every limit as the independent pair \((Y,V)\). Localization over integer operational horizons proves (2). We have not asserted \(J_1\) convergence of the clock: accumulation of multiple visits to a deep trap at nearby operational times is precisely a situation where \(M_1\) is the appropriate topology.

## 5. Two independent skeletons and replica overlap

We strengthen the preceding convergence to quenched-in-probability by a two-replica argument. The two embedded paths and their exponentials are sampled independently, but they use the same site depths \(\tau_x\). The key additional estimate is, for their departure ranges up to \(nT\),
\[
                   |R^{(1)}\cap R^{(2)}|
                       =o_{\mathbb P}(r_n).              \tag{13}
\]

In transient dimensions this follows from the reference simple walks: for two independent simple walks \(S,S'\),
\[
 \mathbb E|R^{(1)}\cap R^{(2)}|
 \le\sum_{i,j\le nT}\mathbb P(S_i=S'_j)
 =\sum_{i,j\le nT}\mathbb P(S_{i+j}=0)=o(n).
\]
The equality is the symmetry and convolution identity of independent simple-walk increments. For each \(i+j=h\) at most \(h+1\) pairs contribute, so the heat-kernel bound \(O((h+1)^{-d/2})\) gives the same sublinear orders as in §2. The product of the two independent full-window likelihoods has bounded second moment relative to the two independent reference walks by [1, §9], so (13) transfers in probability.

Here is a separate planar proof, where whole-window contiguity is not assumed. Let \(k=\lfloor nT\rfloor\) and take \(m_n=\lfloor n/(\log n)^K\rfloor\) as before. For one skeleton, write
\[
 \mu(z)=\mathbb E\sum_{j<k+m_n+1}\mathbf1_{\{X_j=z\}}.
\]
The uniform lower estimate for the conditional expected short-window local time at its starting site is \((\pi^{-1}+o(1))\ell_n\), by the likelihood comparison and the simple-walk second-moment and mean estimate as in [1, §4]. At a first departure from \(z\) before \(k\), apply this lower bound to the next \(m_n\) steps including the current position. The resulting interval lies inside the longer horizon defining \(\mu\), so for a constant independent of \(z\),
\[
            \mathbb P(z\in R)\le C\mu(z)/\ell_n.          \tag{14}
\]
The bound is valid by conditioning at the discrete first-hit time and using the uniformity over full past histories.

We need a quantitative spatial estimate on \(\mu\). Use the same lazy truncated Green potential as in [1, §3], now with \(M=\lceil n(T+2)\rceil\) and the entire interval starting at the origin. Its potential difference is at most \(g_M(z)\), not merely its oscillation: for \(f=-g_M(\cdot-z)\),
\(\mathbb E[f(X_{k+m_n+1})-f(0)]\le g_M(-z)=g_M(z)\).
The conditional drift correction bound of [1, §3] is \(O(\sqrt{\ell_n})\) after the uniform local-time bootstrap (and the smoothing term is \(O(1)\)). Therefore
\[
 \mu(z)\le C\{g_M(z)+\sqrt{\ell_n}+1\},\qquad
 \sup_z\mu(z)\le C\ell_n .                                \tag{15}
\]
The planar lazy kernel satisfies
\[
 Q^r(0,z)\le C(r+1)^{-1}\exp(-c|z|^2/(r+1)).
\]
For example condition on the two multinomial coordinate update counts as in [1, §3]: with exponentially high probability both counts are comparable to \(r\), and the product of the one-dimensional binomial Gaussian probability bounds gives the estimate. The exponentially small exceptional probability is absorbed into the same bound because all positions farther than \(r\) are unreachable. Summing this bound over \(0\le r<M\) (split at \(r=(1+|z|)^2\), using a dyadic sum for the smaller times) gives
\[
 g_M(z)\le C_T\left[1+\log\!\left(
              \frac n{1+|z|^2}\right)_+\right],          \tag{16}
\]
where \(\log(a)_+\) denotes the positive part of \(\log a\). Thus outside the ball \(|z|\le\sqrt n/\ell_n\), equations (15)–(16) give \(\sup\mu(z)\le C_T(\log\ell_n+\sqrt{\ell_n}+1)=o(\ell_n)\). Inside that ball there are \(O(n/\ell_n^2)\) sites and \(\mu(z)\le C\ell_n\). Since \(\sum_z\mu(z)=k+m_n+1=O_T(n)\),
\[
                  \sum_z\mu(z)^2=o(n\ell_n).              \tag{17}
\]
In detail the inner contribution is \(O(n)\), and the outer one is bounded by its uniform \(o(\ell_n)\) value times the total mass \(O(n)\). This is the essential gain over the uniform local-time bound alone.

The two skeletons are independent, so (14), (17) and Cauchy–Schwarz give
\[
 \mathbb E|R^{(1)}\cap R^{(2)}|
 =\sum_z\mathbb P(z\in R^{(1)})\mathbb P(z\in R^{(2)})
 \le \frac C{\ell_n^2}
  \left(\sum_z\mu_1(z)^2\sum_z\mu_2(z)^2\right)^{1/2}
 =o(n/\ell_n).
\]
This establishes (13) by Markov's inequality, even though the planar paths need not be globally contiguous to simple random walk.

## 6. Quenched laws in probability

The calculations of §4 now extend to any finite collections of disjoint operational intervals within each of the two independent skeletons, with the same \(\tau_x\)'s used by both. Within each path distinct intervals have the range-overlap estimate (7); across the two paths the entire ranges already satisfy (13). For any pair of intervals across replicas, repeat the concave power-overlap bound (9) using its common range of size \(o_{\mathbb P}(r_n)\) and its total exponential holding sum \(O_{\mathbb P}(r_n\ell_n)\). Thus all mixed power defects are negligible after normalization. Conditional on the two skeletons and both exponential collections, the transform over the common trap environment is still exactly (11), now with \(W_{n,x}\) the sum of all weights from both replicas. The triangular-array lemma (10) and (8)–(9) give the sum of the two separate deterministic limits (12).

The two skeleton paths are independent in the annealed law and converge jointly to independent copies of \(Y\). The conditional Laplace transforms just proved converge to deterministic products for both replicas, so multiplying by bounded continuous joint skeleton tests gives independence of the limiting clocks from both skeletons and from one another. The same product tightness argument as in §4 yields
\[
 \bigl((Y_n^{(1)},C_n^{(1)}/a_n),
       (Y_n^{(2)},C_n^{(2)}/a_n)\bigr)
 \Longrightarrow ((Y^{(1)},V^{(1)}),(Y^{(2)},V^{(2)})),
\]
where each clock is observed at rescaled operational time, and the two limiting pairs are independent copies of the limit in (2).

Let \(Q_n^\tau\) denote the conditional law in the common environment of one pair (skeleton path, clock), and \(Q\) its deterministic limiting law. For every bounded continuous real test \(\Phi\) on this Polish product path space, annealed convergence gives
\(\mathbb E_\tau[Q_n^\tau\Phi]\to Q\Phi\).
The two replicas are conditionally independent given \(\tau\) (their paths and exponential collections are independently sampled), so their annealed joint convergence gives
\[
 \mathbb E_\tau[(Q_n^\tau\Phi)^2]\longrightarrow(Q\Phi)^2.
\]
Thus \(Q_n^\tau\Phi\to Q\Phi\) in \(L^2\) over the environment. A countable convergence-determining family of bounded continuous tests on the Polish path space then implies \(Q_n^\tau\to Q\) weakly in probability. In detail, along any subsequence select a further subsequence on which every test in this family converges almost surely, by a diagonal summability selection; for almost every environment on this further subsequence the family implies weak convergence of measures to \(Q\). The subsequence characterization of convergence in probability in the metrizable space of probability measures proves the asserted quenched-in-probability convergence. We do not claim the almost-sure quenched conclusion along the entire original sequence.

## 7. Inverse clocks and fractional kinetic spatial paths

The stable subordinator \(V\) has \(V(0)=0\), almost surely strictly increasing unbounded paths, and no deterministic jump times. Its inverse \(E(t)=\inf\{s:V(s)>t\}\) is continuous and nondecreasing almost surely. Strict increase follows from the infinite Lévy measure of a positive stable subordinator, and unboundedness from its independent positive increments, or directly from the Laplace transform.

For nondecreasing clocks, convergence in \(M_1\) implies pointwise convergence at every continuity point of the limit, including time zero when the limit is continuous there. If the limit is strictly increasing and unbounded with continuous inverse, their generalized inverses converge uniformly on compact time intervals. To see this directly, fix \(t\), and sandwich its inverse by continuity points \(u<E(t)<v\) arbitrarily close on either side with \(V(u)<t<V(v)\), which exist by strict increase; when \(E(t)=0\) use only the upper bound. Pointwise convergence at these \(u,v\) sandwiches the inverse of the approximants. Monotonicity and continuity of the limiting inverse, with a finite time grid, strengthen pointwise convergence to uniform convergence on compact intervals. Strict increase rules out any flat operational interval that would produce a jump in the inverse. One can choose operational horizons increasingly large to cover fixed physical horizons because \(V\) is unbounded. This is the standard inverse-clock continuity principle underlying fractional-kinetics limits [3,4].

Consequently along a joint Skorokhod realization of (2), the inverse scaled clock tends uniformly on compact intervals to \(E\), and the interpolated spatial path tends uniformly on compact operational intervals to the continuous \(Y\). Composition converges uniformly to \(Y(E(\cdot))\). For the original step-valued physical path, the generalized inverse of \(C_n(\lfloor n\,\cdot\rfloor)/a_n\) equals \((N_n(a_n t)+1)/n\); the difference between positions at indices \(N_n\) and \(N_n+1\), scaled by \(1/\sqrt n\), is at most \(1/\sqrt n\). This proves (3). Applying the same continuous-limit time-change argument jointly to the two replicas gives their independent physical path limits, and hence the identical conditional variance argument of §6 proves (3) also in the quenched-in-probability sense.

## 8. Antecedents, normalizations, and scope

Ben Arous and Černý [3, Theorems 1.3–1.4] prove the ordinary simple-walk Bouchaud-trap fractional-kinetics limit, in fact almost surely quenched, with \(M_1\) clock convergence. Černý and Wassmer [5] develop a general classification of randomly trapped walks with independent-increment discrete skeletons and use local-time histograms and conditional Laplace products for clock limits; see also their §1 and Theorem 1.4 and its proof Eq. (5.2). Those are direct conceptual and technical antecedents, not claimed new. The new input here is a path-dependent triangular weak spatial-cookie skeleton, with the explicit diffusion drift multiplier, arbitrary-past Green bound enabling the noncontiguous planar replica comparison, and the resulting independent stable subordination and quenched-in-probability law.

For the precise cumulative tail normalization used here, the stable coefficient in both the excited and unexcited cases is the one directly computed in (8),(12). In dimension two this agrees with converting the pure-tail operational-time scaling to the physical-time normalization in [3, Eq. (6)] (the logarithm changes from operational to physical time). In \(d\ge3\) we note a printed prefactor discrepancy worth keeping separate from the present result: for the identical exponential-mean-depth model with \(\overline F(u)\sim u^{-\alpha}\), (8) gives
\[
 \text{clock coefficient}=G_d(0)^{\alpha-1}
                \Gamma(1+\alpha)\Gamma(1-\alpha),
\]
where \(G_d(0)=1/c_d\). The direct reason is the \(c_d n\) distinct-site asymptotic and the mixed exponential holding total of rate \(c_d\) at typical sites. This calculation in the unexcited case follows already from the geometric local-time histogram of Becker–König [2, Theorem 1.2] and independence of the exponential holding times. The printed spatial scaling constant in [3, Eq. (6), version math/0606719v2] has \(G_d(0)^\alpha\) in the reciprocal squared coefficient. With the common jump-rate normalization of its Eq. (1) that would give a different operational prefactor. Our theorem fixes its own quantile normalization explicitly and derives the coefficient from conditional Laplace transforms; it does not need the printed prefactor or assert priority for a correction of it.

The original fixed-excitation shape of the centrally excited walk is [6]; the weak-cookie limit and local-time histograms used here are [1]. In dimension two the logarithmic time-scale correction is familiar from ordinary trap models, and no first appearance of that effect or of independent stable subordination is claimed. The theorem concerns independent iid heavy-tailed trap depths, exponential waits conditional on each depth, \(0<\alpha<1\), and the stated weak-cookie skeleton. There is no claim of fixed-strength cookie behavior, almost-sure quenched convergence along the entire triangular family, or physical-time mechanisms beyond the described stochastic model.

## References

[1] B. Stone, *Universal planar weak-cookie profiles: exact range and local-time histograms, sharp drift constants and logarithmic critical windows*, January 1, 2027, accompanying manuscript, Theorems 1–2 and §§2–5,9. https://github.com/blakestone-x/math/blob/5169cbedad4f85bf83a2808934ba9c4c3ec1930a/Probability/BouRabeeNguyenPeresSingh-WeakSpatialExcitation-ExactPlanarLogarithmicCrossover-DiffusionLimit-20270101/WeakCookieProfiles-ExactPlanarHistogram-UniversalDriftPhase-CriticalWindows/paper.md

[2] M. Becker and W. König, *Moments and distribution of the local times of a transient random walk on Z^d*, arXiv:0708.4408v2, Theorem 1.2. https://arxiv.org/abs/0708.4408v2

[3] G. Ben Arous and J. Černý, *Scaling limit for trap models on Z^d*, Ann. Probab. 35 (2007), 2356–2384, Theorems 1.3–1.4. https://doi.org/10.1214/009117907000000024 ; https://arxiv.org/abs/math/0606719v2

[4] W. Whitt, *Stochastic-Process Limits*, Springer, 2002, Skorokhod \(M_1\) convergence and inverse-process mappings.

[5] J. Černý and T. Wassmer, *Randomly trapped random walks on Z^d*, arXiv:1406.0363v4, especially Theorems 1.1–1.4 and Eq. (5.2). https://arxiv.org/abs/1406.0363v4

[6] A. Bou-Rabee, T.-M. Nguyen, Y. Peres and A. Singh, *Limit shapes for centrally excited walks*, arXiv:2610.10162v2 (2026). https://arxiv.org/abs/2610.10162v2
