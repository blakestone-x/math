# Removing reversibility removes the entire jump restriction: universal Markov-additive Lévy limits

## Exact limit classes under a diverging symmetric-gap observation ratio

Blake Stone — January 1, 2027

### Abstract

Our reversible finite-chain theorem characterizes every possible standardized additive limit over many relaxation times: centered finite-variance Lévy laws of variance at most one with completely monotone jump densities on each half-line. We show that this jump restriction is genuinely due to reversibility, and disappears completely for general finite stationary irreducible continuous-time chains observed for a diverging number of relaxation times of their additive symmetrization. The exact limit class is now *all* centered infinitely divisible distributions of variance at most one, with their full finite-dimensional Lévy process convergence. Necessity follows from a Poisson-equation martingale identity that controls endpoint errors by the symmetric spectral gap, followed by asymptotically independent equal-length blocks. Sufficiency holds even for exactly balanced sign observables: directed rare excursions of finitely many exponential phases approximate deterministic signed jump sizes; the true variance rate is computed before normalization and the symmetrized gap is bounded from below. This identifies an explicit structural difference in the possible non-Gaussian limits of reversible and nonreversible Markov dynamics, without changing the normalization, bounded sign restriction or observation-gap condition.

## 1. The exact two limit classes

Let \(X^{(n)}\) be a stationary finite irreducible continuous-time chain on \(E_n\), with row generator \(Q_n\) acting on column functions, stationary law \(\pi_n\), and adjoint \(Q_n^*\) in \(L^2(\pi_n)\). We do not assume reversibility. Write
\[
 A_n=-\tfrac12(Q_n+Q_n^*),\qquad \gamma_n=\lambda_{\min}(A_n|_{\mathbf1^\perp})>0 .
\tag{1}
\]
This is the gap of the additive reversibilization, not the smallest real part of the spectrum of \(-Q_n\) itself. It is positive for a finite irreducible chain, as the symmetrized positive edges form a connected undirected graph. Let \(g_n\) be centered and standardized, \(\pi_n g_n=0,\ \pi_n(g_n^2)=1\). For real \(t_n>0\) suppose \(s_n=\gamma_n t_n\to\infty\). Put
\[
 \sigma_n^2=\lim_{T\to\infty}T^{-1}
          \operatorname{Var}_{\pi_n}\left(\int_0^Tg_n(X_v^{(n)})\,dv\right),
 \qquad
 Z_n(r)=\frac{\int_0^{r t_n}g_n(X_v^{(n)})\,dv}{\sigma_n\sqrt{t_n}},
 \quad r\ge0.
\tag{2}
\]
Each \(\sigma_n^2\) is computed for the fixed nth chain and is strictly positive, as proved below. The observation ratio is the direct symmetrized-gap analogue of Aldous–Fill [AF, Open Problem 4.30] in the reversible setting. He [H] has already answered the original uniform Gaussian question negatively; we do not claim it as open or re-solve it.

Our reversible companion [R] proves that if all \(Q_n=Q_n^*\), the exact attainable limits under (1)–(2) are centered infinitely divisible laws of finite variance at most one having completely monotone Lévy densities on the two half-lines (the variance within the limit may be strictly smaller than one). These are the classical completely-monotone-jump Lévy class with additional normalization. Its canonical spectral formula and all-reversible-chain realization by balanced signs are established in [R]. Here is the precise unrestricted replacement.

**Theorem.** (a) Every subsequential one-time weak limit of \(Z_n(1)\) under (1)–(2) is a centered infinitely divisible distribution with variance at most one. Along that same subsequence the entire finite-dimensional process \(Z_n(r)\), \(r\ge0\), converges to the Lévy process determined by that one-time law.

(b) Every centered infinitely divisible distribution of variance at most one is attainable under (1)–(2), with full finite-dimensional convergence as in (a), even for balanced signs \(g_n:E_n\to\{-1,1\}\) with both values of stationary probability \(1/2\). The state-space size may grow.

(c) Consequently the reversible and unrestricted limit classes for this common normalization are strictly different. For instance a centered Poisson law with intensity one and deterministic positive jumps of size one has variance one and is attainable by (b), while it is excluded by [R] because its Lévy measure has an atom at a nonzero point. The same balanced sign and large symmetric-gap observation condition are used on both sides. In every row the standardized second moment satisfies \(E Z_n(1)^2\to1\), but the limiting variance can take any value from zero to one.

The theorem is about finite-dimensional convergence, not a uniform or \(J_1\) functional topology. Even a continuous additive path can have a discontinuous Lévy limit in this sense. No uniform bound on the rate matrix or state-space size is imposed; as in [R], the rows may be globally time-rescaled to have maximum exit rate at most one without changing either the normalization or \(s_n\). The sufficiency therefore also holds within rate-one continuizations of finite discrete-time transition matrices, while the observables are integrated in actual continuous time.

## 2. Poisson-equation variance and the symmetric gap

All calculations here are in a fixed finite row with the index suppressed. The inverse \((-Q)^{-1}\) on centered functions exists by irreducibility, and the real-valued solution \(h=(-Q)^{-1}g\) is centered. If \(X\) starts at stationarity, Dynkin's martingale is
\[
 M_T=h(X_T)-h(X_0)+\int_0^T g(X_s)\,ds .
\tag{3}
\]
It is square-integrable because the state space is finite. Its variance is the expectation of its jump quadratic variation, equivalently the predictable compensator:
\[
 E M_T^2
 =T\sum_{x,y}\pi_x q_{xy}(h(y)-h(x))^2
 =2T\langle h,Ah\rangle_\pi
 =2T\langle h,g\rangle_\pi .
\tag{4}
\]
The equalities follow from stationarity and \(-Qh=g\), or expand the square and use the zero row sums and \(\pi Q=0\). The antisymmetric part of \(Q\) has zero real quadratic form on \(h\). Since the boundary term in (3) has bounded \(L^2\) norm at fixed row, (4) proves that the variance rate of the additive integral exists and equals
\[
 \sigma^2=2\langle h,Ah\rangle=2\langle g,(-Q)^{-1}g\rangle>0.
\tag{5}
\]
The strict positivity follows since \(g\ne0\), hence \(h\ne0\) on centered functions, and \(A\ge\gamma I\) there. This proof does not use the reversible spectral covariance formula, which need not hold for the nonsymmetric generator. From (5) we have the useful relative bound
\[
 \|h\|_\pi^2\le\sigma^2/(2\gamma).
\tag{6}
\]
For any interval of length \(\ell t\), its additive integral differs from the corresponding martingale increment in (3) by an endpoint term of norm at most \(2\|h\|\). Normalize by \(\sigma\sqrt t\) to get
\[
 \|Z_n(r)-Z_n(r')\|_2
 \le \sqrt{|r-r'|}+\sqrt{2/s_n}.
\tag{7}
\]
The martingale contribution has exact squared norm \(|r-r'|\) after normalization, by (4) and orthogonality of increments. In particular the \(L^2\) norm of \(Z_n(1)\) differs from one by at most \(\sqrt{2/s_n}\), proving the second-moment assertion of part (c). It also proves tightness of each fixed-time law and every finite-dimensional vector. These estimates are uniform with no bound on \(\|g_n\|_\infty\), and use the same true variance normalization in (2). Every weak limit at time one is centered by uniform integrability of the first moment (bounded second moments), and its variance is at most one by Fatou's inequality for weak convergence.

The symmetric gap also gives the appropriate mixing bound. For every centered \(f\in L^2(\pi)\),
\[
 \frac{d}{dt}\|e^{tQ}f\|_2^2
   =-2\langle e^{tQ}f,Ae^{tQ}f\rangle
   \le-2\gamma\|e^{tQ}f\|_2^2 .
\]
It follows that \(\|e^{tQ}\|_{\mathbf1^\perp\to\mathbf1^\perp}\le e^{-\gamma t}\), even if \(Q\) is highly nonnormal. Hence two bounded (possibly complex) functions of path windows separated by a physical gap \(b\), with absolute values at most one, have covariance in absolute value at most \(e^{-\gamma b}\). Indeed condition them on the final state of the earlier window and the initial state of the later window, subtract their means, and apply the Markov property and the centered semigroup bound between the two conditional functions. Conditional expectation is an \(L^2\) contraction and each centered norm is at most one. As with the analogous estimate in [R], complex conjugation of one conditional vector, if needed for the Hilbert-space pairing, changes no norm.

These spectral-gap and martingale estimates are classical mechanisms. It is their uniform combination in normalization (2), and the exact realization that follows, that give the present limit-class statement.

## 3. From one-time convergence to the complete Lévy process

Take any subsequence such that \(Z_n(1)\Rightarrow W\), and only consider that subsequence. For \(0=r_0<r_1<\cdots<r_k\) fixed, trim an initial macroscopic interval \(\epsilon_n=s_n^{-1/2}\) from every increment after the first. The trimmed intervals are separated by physical lengths at least \(t_n\epsilon_n\). By (7) the normalized integrals on each removed portion tend to zero in \(L^2\). For any fixed frequencies their joint characteristic function therefore differs by \(o(1)\) from that of the untrimmed intervals (use \(|e^{iu x}-e^{iu y}|\le |u||x-y|\) and bound the sum of the errors). The covariance estimate in §2, applied iteratively to the bounded characteristic factors of the trimmed intervals, yields an error at most \((k-1)e^{-s_n\epsilon_n}\) in factorizing their product expectation. By stationarity and (7), each trimmed marginal characteristic function differs by \(o(1)\) from the marginal at the full interval length. Thus for any fixed number of increments and frequencies,
\[
 E\exp\!\left(i\sum_{j=1}^k u_j[Z_n(r_j)-Z_n(r_{j-1})]\right)
   -\prod_{j=1}^k E e^{iu_j Z_n(r_j-r_{j-1})}
 \longrightarrow0.
\tag{8}
\]
No uniform mixing of initial laws or lower bound on \(\min_x\pi_n(x)\) has been used.

In particular, for every positive integer \(k\), splitting the unit interval into \(k\) equal increments gives
\[
 E e^{iu Z_n(1)}
            -\left(E e^{iu Z_n(1/k)}\right)^k\to0 .
\tag{9}
\]
By (7) the laws of \(Z_n(1/k)\) are tight. Choose a subsequence along which this marginal converges to some \(W_k\). Since the one-time marginal is already convergent on our sequence, (9) shows that \(W\) is the \(k\)-fold convolution of the law of \(W_k\). This holds for every integer \(k\) separately; hence \(W\) is infinitely divisible by the definition. Its finite variance and zero mean were proved in §2. By the classical Lévy–Khintchine theorem there is a centered Lévy process \(L\) with time-one law \(W\), unique in law, and \(\operatorname{Var} L(r)=r\operatorname{Var} W\le r\).

The convolution root at order \(k\) is unique among probability laws: the characteristic function of an infinitely divisible law never vanishes, so any characteristic \(k\)-th root is a continuous nonvanishing function whose ratio to the canonical \(k\)-th root has values among the finitely many \(k\)-th roots of unity and value one at the origin. By connectedness this ratio is identically one. It follows from tightness that the entire sequence \(Z_n(1/k)\) converges to \(L(1/k)\); no further subsequence is required. By factoring \(j\) equal increments as in (8), the same is true of \(Z_n(j/k)\) for every nonnegative rational \(j/k\). Finally (7) gives
\[
 |E e^{iu Z_n(r)}-E e^{iu Z_n(q)}|
 \le |u|\left(\sqrt{|r-q|}+\sqrt{2/s_n}\right)
\]
for real \(r,q\ge0\). Approximate arbitrary \(r\) by rationals and use the corresponding \(L^2\) continuity of the finite-variance Lévy process, proving \(Z_n(r)\Rightarrow L(r)\) for all fixed \(r\). Applying (8) one last time proves convergence of arbitrary finite vectors of increments to the independent increments of \(L\), and hence of the finite-dimensional process. This proves part (a). It is the elementary blocking reason infinite divisibility is forced by the symmetric-gap observation condition; unlike reversibility, it does not force a positive mixture-of-exponential jump measure.

## 4. A directed phase excursion realizes arbitrary signed jump sizes

We now give the converse. Start with a target sum of a centered Gaussian of variance \(w_0\ge0\) and independent centered compound Poisson variables with deterministic signed nonzero jump sizes \(x_i\in\mathbb R\setminus\{0\}\) and intensities \(a_i>0\), \(1\le i\le k\). First assume their total variance is one:
\[
 w_0+\sum_{i=1}^k a_i x_i^2=1 .
\tag{10}
\]
The construction will approximate the deterministic marks by Erlang holding times on directed rare paths, while keeping their second moments exactly \(x_i^2\). The pure Gaussian case is immediate from a fixed two-state symmetric chain with balanced sign and increasing observation time. In the nontrivial case fix positive phase counts \(m_i\ge1\), then take \(t\to\infty\). Define
\[
 e_i=\operatorname{sign}(x_i),\qquad
 \ell_i=\frac{|x_i|}{\sqrt{1+1/m_i}},\qquad
 \rho_i=\frac{m_i}{\ell_i},\qquad
 q_i=\frac{a_i}{t}.
\tag{11}
\]
An Erlang duration \(D_i\) which is the sum of \(m_i\) independent exponential variables of rate \(\rho_i\) has mean \(\ell_i\) and second moment
\[
 ED_i^2=\frac{m_i(m_i+1)}{\rho_i^2}=x_i^2 .
\tag{12}
\]
As \(m_i\to\infty\), \(e_iD_i\to x_i\) in \(L^2\); in particular its squared second moment remains exactly the target one. We keep \(m_i\) fixed as \(t\to\infty\) before diagonalizing below.

The chain has two common states \(+,-\) and \(m_i\) rare states \(r_{i,1},\ldots,r_{i,m_i}\) for each type i. Its stationary probabilities are prescribed by
\[
 \pi_0=\big(1+\sum_i q_i m_i/\rho_i\big)^{-1},\qquad
 p_{i,j}=\pi_0 q_i/\rho_i,\qquad
 \overline g=-\sum_i \frac{p_{i,1}m_i e_i}{\pi_0}
            =-\sum_i q_i\ell_i e_i,\qquad
 \alpha_\pm=(1\pm\overline g)/2,\quad
 \pi_\pm=\pi_0\alpha_\pm .
\tag{13}
\]
For all sufficiently large \(t\), the common conditional sign mean \(\overline g\) has absolute value less than one, so every probability is positive. Choose the generator as follows.

- From either common state, enter \(r_{i,1}\) at rate \(q_i\).
- In the directed path for type i, move from \(r_{i,j}\) to \(r_{i,j+1}\) at rate \(\rho_i\), for \(j<m_i\).
- From its final state, return to the common class at rate \(\rho_i\), choosing \(+\) or \(-\) independently with probabilities \(\alpha_\pm\).
- Within the common class refresh the sign with rate \(M\) by resampling from \(\alpha\).

Diagonals enforce zero row sums. We may take
\[
 M=
 \begin{cases}
 2t/w_0,&w_0>0,\\
 t^2,&w_0=0.
 \end{cases}
\tag{14}
\]
All rates are positive on the stated transitions. The chain is irreducible since each path returns to the common class, which can enter every path, and the common refresh can change signs. The distribution (13) is stationary by flux balance: flow into the first phase of each type is \(\pi_0 q_i\), and each subsequent phase and the final return have that same stationary flow \(p_{i,j}\rho_i=\pi_0 q_i\). The return flow into each common state equals its exit flow to all rare paths by the factor \(\alpha_\pm\); within-common refresh separately balances. Paths with at least two stages have directed edges lacking reverse edges, so in general the process is genuinely nonreversible. Define \(g(\pm)=\pm1\) and \(g(r_{i,j})=e_i\). The mean is exactly zero from (13), and \(\pi(g^2)=\|g\|_\infty=1\); because each state has a sign value, the two signs are exactly balanced in the stationary law.

### 4.1. Uniform positive symmetric gap at fixed phase counts

Let \(h\) be any real test function and let \(h_0=E_\alpha h(\pm)\), \(V_0=\operatorname{Var}_\alpha(h(\pm))\). Denote \(h_{i,j}=h(r_{i,j})\) and put \(h_{i,0}=h_0\). By (4), the symmetrized Dirichlet form is
\[
 {\cal E}(h)=\frac12\sum_{x,y}\pi_xq_{xy}(h(x)-h(y))^2.
\]
Retain the within-common refresh contribution \(M\pi_0 V_0\), the first rare edge summed over both common signs, and every subsequent forward inter-phase edge. Dropping other nonnegative terms yields
\[
 {\cal E}(h)\ge M\pi_0 V_0+
         \frac{\pi_0}{2}\sum_i q_i
             \sum_{j=1}^{m_i}|h_{i,j}-h_{i,j-1}|^2 .
\tag{15}
\]
The first edge sum is at least its squared difference from the mean \(h_0\) by Jensen; subsequent phase edges have stationary flux \(\pi_0q_i\). The variance is at most the squared distance to the constant \(h_0\):
\[
 \operatorname{Var}_\pi(h)\le\pi_0 V_0+
     \sum_i\frac{\pi_0q_i}{\rho_i}\sum_{j=1}^{m_i}|h_{i,j}-h_0|^2 .
\]
For each path, telescoping and Cauchy–Schwarz give
\(\sum_{j=1}^{m_i}|h_{i,j}-h_0|^2
 \le m_i^2\sum_{j=1}^{m_i}|h_{i,j}-h_{i,j-1}|^2\).
Combining with (15) proves
\[
 \gamma\ge\min\left(M,\ \min_i\frac{\rho_i}{2m_i^2}\right).
\tag{16}
\]
For fixed marks and phase counts the right side stays bounded away from zero as \(t\to\infty\), so \(\gamma t\to\infty\). It is not necessary that the bound stay positive uniformly as \(m_i\to\infty\), since the observation times in the final diagonal sequence can be increased after the phase counts are chosen.

### 4.2. The exact variance rate

The rare/common lumping is a Markov chain with rare phases and a common state. Decompose the sign \(g=f+k\) into its conditional mean \(f\) given this lumped state and its remaining common fluctuation \(k\):
\[
 f(r_{i,j})=e_i,\quad f(\pm)=\overline g,\qquad
 k(r_{i,j})=0,\quad k(\pm)=\pm1-\overline g.
\]
Lumped functions and the one-dimensional common sign-centered space are mutually orthogonal invariant subspaces of the full generator (despite nonreversibility). On the latter space the eigenvalue of \(-Q\) is \(M+\sum_i q_i\): departure from common into any rare state erases the fluctuation, and the mean of the common sign at a return is zero for \(k\). Its squared norm is \(\pi_0(1-\overline g^2)\).

On centered lumped functions solve \(-Q H=f\) with \(H_0\) at the common state. The directed phase equations require
\[
 H(r_{i,j})-H_0
  = e_i(m_i-j+1)/\rho_i .
\]
This is obtained first at the last phase and then backwards along the path; the common equation follows by centering and stationarity. Choose the arbitrary common constant to center \(H\). Therefore
\[
 \langle f,H\rangle_\pi
   =\sum_i\sum_{j=1}^{m_i} p_{i,j} e_i
                                  (H(r_{i,j})-H_0)
   =\sum_i\frac{\pi_0 q_i\,m_i(m_i+1)}{2\rho_i^2}.
\]
The two invariant orthogonal subspaces ensure that the cross terms in (5) vanish, even for the nonsymmetric inverse. Hence
\[
 \sigma^2=2\langle g,(-Q)^{-1}g\rangle_\pi
    =\pi_0\sum_i q_i ED_i^2
       +\frac{2\pi_0(1-\overline g^2)}{M+\sum_i q_i}.
\tag{17}
\]
This is the true fixed-row asymptotic variance rate. Using (10)–(14) and \(\pi_0\to1,\ \overline g=O(1/t)\) gives
\[
 t\sigma^2\longrightarrow \sum_i a_i x_i^2+w_0=1 .
\tag{18}
\]
The exact second-moment adjustment in (11) ensures that no extra normalization of the limiting marks is needed.

### 4.3. The limiting occupation law before taking many phases

An independent Poisson proposal clock of rate \(q_i\) for each type i, with independent marks \(D_i\) (generated by \(m_i\) independent exponential holding durations), realizes the lumped excursions: a proposal is accepted when the chain is common, and ignored during a rare path. An accepted proposal traverses the corresponding phases for its sampled holding durations, then returns to common. The stationary probability of initially being in any rare phase is \(O(1/t)\); we may ignore this event in distributional comparisons, and start common with the correct stationary conditional sign.

Over \([0,t]\), the proposals of each type have independent Poisson counts of mean \(a_i\), exactly. The expected number of pairs where a later proposal lies inside the proposed duration of an earlier one is at most
\[
 t\left(\sum_i q_i\right)\left(\sum_i q_i ED_i\right)=O(1/t).
\]
Indeed for an earlier type-i proposal at time \(u\), the expected number of later points in its marked interval is at most \((\sum_jq_j)ED_i\); integrate over its rate \(q_i\) and all u. The expected number with proposed duration extending past \(t\) is at most \(\sum_i q_i ED_i=O(1/t)\). These estimates generalize the exponential-specific rare-window coupling in [R] to arbitrary finite-mean marks. Thus with probability tending to one no proposals overlap, all are accepted, and all complete before \(t\). Let \(U_i\) be the total observed time spent in all rare phases of type i. Their limiting joint law is that of independent sums \(\sum_{\ell=1}^{N_i}D_{i,\ell}\), where \(N_i\sim\operatorname{Pois}(a_i)\), and the independent marks are the Erlang variables of (12). The total rare time \(U=\sum_i U_i\) is tight and has uniformly bounded expectation under the stationary start, since its mean is \(t\sum_i m_i p_{i,1}=O(1)\).

The common fast fluctuations are compared with an independent stationary sign refresh process \(Y\) at rate M with mean \(\overline g\), using the same within-common sign refresh clocks and marks and the same initial sign when common. At every return from a rare path the chain draws a new common sign from \(\alpha\). Any difference from \(Y\) lasts at most to the next common refresh. Removing rare windows from \(\int_0^t(Y_u-\overline g)\,du\) has conditional variance at most \(2U/M\) by its exponential sign covariance, and the expected absolute integrated error from resets is at most \(2(1+\sum_i a_i)/M\) (the number of returns has that expectation bound, independent of the rate-M refresh clock). Both tend to zero since \(M\to\infty\). The independent sign integral has variance scale \(2(1-\overline g^2)t/M\to w_0\). If \(w_0>0\) its standardized law tends to a standard Gaussian, for example by Lezaud's actual stationary continuous-time estimate [L, Theorem 3.1] applied to the rate-M refreshed sign; its bounded centered amplitude and variance scale give Gaussian error \(O((Mt)^{-1/2})\). If \(w_0=0\) its variance tends to zero. Thus the fast part converges to an independent Gaussian of variance \(w_0\).

The slow integral is \(\overline g t+\sum_i(e_i-\overline g)U_i\). By (13), \(\overline g t=-\sum_i a_i\ell_i e_i\) exactly and \(\overline g U_i\to0\) in probability. Combining these independent limits and (18), the standardized time-one functional converges, for fixed phase counts, to
\[
 \sqrt{w_0}\,G+\sum_i e_i
                   \left(\sum_{\ell=1}^{N_i}D_{i,\ell}-a_i\ell_i\right).
\tag{19}
\]
The variance of this sum is exactly one by (10),(12). Its true finite-row standardized denominator tends to one by (18); we have not normalized by an empirical or target variance. Its full finite-dimensional Lévy process convergence follows from part (a), since (16) verifies the required observation ratio.

Finally send all \(m_i\) to infinity. The independent marks \(e_iD_i\) converge in \(L^2\) to the deterministic marks \(x_i\) by (11)–(12). With fixed Poisson intensities, the centered compound Poisson sums converge in \(L^2\) to the centered deterministic-mark compound sums, by coupling their counts and their marks and using independence (or directly evaluate the mean-square difference of compensated sums). Hence (19) converges to the desired target associated with (10). Choose observations sufficiently late in each fixed-phase family to make its weak convergence error at most \(1/j\) in bounded-Lipschitz distance and its symmetric-gap observation ratio at least \(j\), before increasing the phase counts. This diagonal argument proves attainability of every finite deterministic-mark compensated compound Poisson plus Gaussian law of total variance one.

## 5. Every centered finite-variance infinitely divisible law, including variance loss

For a general centered infinitely divisible law with Gaussian variance \(b\ge0\) and finite-second-moment Lévy measure \(\nu\), its characteristic exponent in centered compensation convention is
\[
 \log E e^{iu W}=-bu^2/2+\int_{\mathbb R\setminus\{0\}}
                      (e^{iux}-1-iux)\,\nu(dx).
\]
Assume \(\operatorname{Var}W=b+\int x^2\nu(dx)\le1\). The finite measure \(x^2\nu(dx)\) on nonzero real x, together with mass \(b\) at zero and mass \(1-\operatorname{Var}W\) at a single infinity point, is a probability \(\eta\) on \(\overline{\mathbb R}\). Define
\[
 D_u(x)=\frac{e^{iux}-1-iux}{x^2}\quad(x\ne0,\infty),\qquad
 D_u(0)=-u^2/2,\quad D_u(\infty)=0 .
\tag{20}
\]
This is continuous on the compactification for every fixed real u, by the Taylor expansion at zero and the \(O(1+|x|)\) numerator bound at infinity. The characteristic exponent of W is exactly \(\int D_u(x)\eta(dx)\). Thus finite atomic probabilities on the real line approximating \(\eta\) weakly give convergence of the characteristic exponents, including at u=0, and hence weak convergence of the corresponding laws. Each finite atomic probability defines a law of total variance exactly one: its zero mass is Gaussian variance and each atom of mass w at nonzero x has deterministic Poisson jump intensity \(w/x^2\). This is the classical finite-measure form of Lévy–Khintchine approximation. The escaping mass at infinity is implemented by atoms of arbitrarily large magnitude and proportionately small intensity, which disappear in law but not in the normalized second moment.

Every such finite atomic law is attainable by §4. Diagonalize once more: for the jth approximant choose one sufficiently late balanced-sign finite row in its realizing sequence with observation ratio at least j and weak one-time error at most \(1/j\) in a bounded-Lipschitz metric. The resulting sequence satisfies (1), has the specified one-time limit W, and by part (a) converges in all finite-dimensional distributions to its Lévy process. This proves part (b), including arbitrary variance loss from zero to one.

A concrete sharp distinction from the reversible class is \(W=N-1\), \(N\sim\operatorname{Pois}(1)\). It has variance one and its only Lévy jump is an atom at size one. With target \(a_1=1,x_1=1,w_0=0\), the construction reduces to a single directed increasing-length rare path with common sign \(\pm1\): the rare traversal approaches deterministic duration one, while the compensating common drift is asymptotically minus one. The reversible theorem [R] excludes this law, whereas (11)–(19) realize it with balanced signs and diverging symmetric-gap observation time. This proves the strictness claim without relying on any conjectured characterization of nonreversible skew limits.

## 6. Scope and antecedents

The Poisson-equation martingale decomposition is classical in additive-functional limit theorems; for example see Kipnis–Varadhan [KV] in the reversible setting and Jara–Komorowski–Olla [JKO] for stable limits of Markov additive functionals. Infinitely divisible laws as limits of independent arrays and approximations by compound Poisson laws are classical Gnedenko–Kolmogorov/Feller theory; dependent-array blocking to obtain independent increments under mixing assumptions is also a standard mechanism. We explicitly do not claim first discovery of these techniques or the general class of infinitely divisible laws. The distinctive results here are the exact if-and-only-if stationary finite-chain limit class under the true asymptotic variance normalization and diverging additive-symmetrization gap time, its constructive realization by balanced signs, and the strict contrast with the completely-monotone-jump reversible class [R]. Existing stable-law examples need not use bounded signs, exact unit variance or this triangular-array variance normalization; our realization uses all three simultaneously. Non-Markovian additive limits under weaker hypotheses do not contradict the theorem because the explicit symmetric-gap observation hypothesis and estimate (7) are essential here.

No claim is made with a spectral gap defined only by real parts of eigenvalues of \(Q\), since nonnormality can invalidate the required uniform semigroup norm estimate. We do not assert necessity of the symmetric-gap condition for each individual chain sequence, nor a finite-time Gaussian Berry–Esseen bound in that setting, nor a characterization for arbitrary initial distributions. The limits are not generally Gaussian and need not preserve all the standardized variance. The claim for nonreversible chains concerns all centered finite-variance infinitely divisible laws, not infinite-variance stable laws (those are excluded here by (7) and the fixed variance-rate normalization).

The accompanying exact rational Python diagnostic checks 54 directed phase chains by stationary balance, direct Poisson-equation variance inversion, and the martingale bracket identity; 558 exact Dirichlet inequalities check the stated gap bound on test vectors. These finite checks are supplemental to the general proof.

### References

[AF] David Aldous and James Allen Fill, *Reversible Markov Chains and Random Walks on Graphs*, 2014 compilation, §4.4.1, Open Problem 4.30, https://www.stat.berkeley.edu/users/aldous/RWG/Book_Ralph/Ch4.S4.html.

[H] Zixuan He, *No uniform normal approximation from relaxation time: Aldous–Fill Open Problem 4.30*, WRS-P008104 v1, December 2026, https://worldresearchstate.com/research/papers/WRS-P008104/v/1/paper.pdf. Exact original disproof.

[R] B. Stone, *Universal Lévy limits of standardized additive functionals of reversible finite Markov chains: An exact spectral classification with realization by balanced signs*, January 1, 2027, companion paper, https://github.com/blakestone-x/math/blob/8ea6abf2add55a530ce1f4ccd28e8b5407aa37dd/Probability/AldousFill-He-Kwasnicki-ReversibleMarkovAdditiveFunctionals-UniversalLevyLimitClassification-CanonicalSpectralMeasures-20270101/paper.md . Its distinct self-adjoint Schur spectral theorem yields the exact reversible completely-monotone-jump class used for the comparison.

[L] Pascal Lezaud, *Chernoff and Berry–Esséen inequalities for Markov processes*, ESAIM: Probability and Statistics 5 (2001), 183–201, https://www.numdam.org/item/PS_2001__5__183_0.pdf. Theorem 3.1 for the stationary reversible common-sign chain, not the whole nonreversible chain.

[KV] Claude Kipnis and S. R. S. Varadhan, *Central limit theorem for additive functionals of reversible Markov processes and applications to simple exclusions*, Commun. Math. Phys. 104 (1986), 1–19. Classical reversible fixed-process martingale approximation antecedent.

[JKO] Milton Jara, Tomasz Komorowski and Stefano Olla, *Limit theorems for additive functionals of a Markov chain*, Ann. Appl. Probab. 19 (2009), 2270–2300, [primary](https://doi.org/10.1214/09-AAP610). Heavy-tailed stable limits under specified conditions; classical Poisson-equation martingale mechanism and regeneration antecedents, not the bounded balanced-sign finite-array class of this theorem.

Current scoped source gate: direct current/historical searches for finite stationary nonreversible arrays, infinitely divisible additive limits, symmetric spectral-gap normalization, and balanced sign realization found the general dependent-array and heavy-tailed stable antecedents credited above, not the present exact attainable class. Raw WRS14,045/AIRR5,189 joint relevant metadata returned only He [H] exact reversible prior and no AIRR matching record. Broad own-repository queries returned catalogs rather than a direct prior packet. This is a scoped check, not a first-priority certainty claim.
