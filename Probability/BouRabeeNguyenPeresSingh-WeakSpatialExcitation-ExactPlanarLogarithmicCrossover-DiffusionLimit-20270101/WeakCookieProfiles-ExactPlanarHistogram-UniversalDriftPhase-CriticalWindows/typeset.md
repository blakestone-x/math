# Universal planar weak-cookie profiles: exact range and local-time histograms, sharp drift constants and logarithmic critical windows

Blake Stone — January 1, 2027

## Abstract

We extend the weak first-departure diffusion theorem [1] to arbitrary triangular nonincreasing cookie profiles. On \(\mathbb Z^2\) the natural weak strength is \(\log n/(\sqrt n F_n(\log n))\), where \(F_n\) is the cumulative cookie strength. The normalized local times over the distinct visited sites converge to an exponential histogram, jointly with the macroscopic path; the limiting diffusion drift multiplier is exactly \(\pi\,\mathbb E f(Z)\), with \(Z\sim{\rm Exp}(\pi)\) and \(f(v)=\lim F_n(v\log n)/F_n(\log n)\). All possible coefficients fill the sharp interval \([1-e^{-\pi},\pi]\). Applications include all regularly varying cumulative cookie profiles, power-law cookie exponents with the critical \(\log\log n\) scale, and the triangular critical-window crossover. In \(d\ge3\), the analogous local-time histogram is geometric and the drift multiplier is the geometric average of the cookie strengths. The argument directly controls planar conditional occupation under arbitrary pasts and does not assume global contiguity in that regime.

## 1. Model and theorem

Fix \(d\ge2\), \(\lambda\ge0\), and a bounded Borel field \(b:\mathbb R^d\to\mathbb R^d\) which is continuous outside a closed Lebesgue-null set. Let \(B_0=\sup|b|\). For each \(n\), take a deterministic cookie profile
\[
 1=w_{n,1}\ge w_{n,2}\ge\cdots\ge0.
\]
Infinite sequences are allowed. Define the cumulative \(F_n:[0,\infty)\to[0,\infty)\) by \(F_n(0)=0,\ F_n(m)=\sum_{j=1}^m w_{n,j}\) at integers \(m\ge1\), and linear interpolation between successive integers. Thus \(F_n\) is increasing in the weak sense, concave, and \(1\le F_n(x)\le x\) for \(x\ge1\).

Write \(X_0=0,X_1,\ldots\) for the triangular lattice walk with departure rank
\[
 V_j=\sum_{i=0}^{j}\mathbf1_{\{X_i=X_j\}}
\]
(including the current position). Its conditional step probabilities are
\[
 \mathbb P(X_{j+1}=X_j\pm e_i\mid\mathcal F_j)
      =\frac1{2d}\pm\frac{\kappa_n}{2}w_{n,V_j}b_i(X_j/\sqrt n).
                                                               \tag{1}
\]
For the amplitudes below these are valid for all sufficiently large \(n\). For \(k\ge0\) define \(\ell_k(x)=\#\{0\le j<k:X_j=x\}\); the set of departure sites is \(D_k=\{x:\ell_k(x)>0\}\). A vertex visited at the final time \(k\) may not yet be a departure site, so the usual range differs by at most one. Let \(Y^n_t=X_{\lfloor nt\rfloor}/\sqrt n\), with linear interpolation as needed.

### Planar theorem

Put \(L=\log n\) and
\[
 \kappa_n=\lambda\,\frac{L}{\sqrt n F_n(L)},\qquad
 f_n(v)=F_n(Lv)/F_n(L)\quad(v\ge0).
\]
Assume \(f_n(v)\to f(v)\) for every \(v>0\). The limit \(f\) is automatically concave and nondecreasing on \((0,\infty)\), with \(f(1)=1\). It may have a strictly positive right limit at zero; no restriction to \(f(0+)=0\) is imposed. Let \(Z\) have the exponential law of rate \(\pi\), denoted \(\operatorname{Exp}(\pi)\) (mean \(1/\pi\)), and put
\[
 \alpha(f)=\pi\,\mathbb E f(Z).
\]

**Theorem 1.** For \(d=2\), every fixed finite \(T>0\), and the above assumptions, the following hold.

(i) Uniformly for \(0\le t\le T\), \(L|D_{\lfloor nt\rfloor}|/n\to\pi t\) in probability. Moreover the finite measures
\[
 \nu_{n,t}=\frac1n\sum_{j<\lfloor nt\rfloor}\delta_{V_j/L},
 \qquad
 \eta_{n,t}=\frac L n\sum_{x\in D_{\lfloor nt\rfloor}}
                  \delta_{\ell_{\lfloor nt\rfloor}(x)/L}
\]
converge weakly in probability, at each fixed \(t\), respectively to \(t\operatorname{Exp}(\pi)\) and \(\pi t\operatorname{Exp}(\pi)\). The latter convergence includes its first moment.

(ii) Uniformly for \(0\le t\le T\),
\[
 \frac{L}{nF_n(L)}\sum_{j<\lfloor nt\rfloor}w_{n,V_j}
                       \longrightarrow\alpha(f)t
 \quad\text{in probability}.                              \tag{2}
\]
Consequently \(Y^n\) converges in law over \([0,T]\) to the unique-in-law solution
\[
 dY_t=2^{-1/2}dW_t+\lambda\alpha(f)b(Y_t)\,dt,\quad Y_0=0.  \tag{3}
\]

(iii) Jointly with this path convergence, for every fixed \(t\in[0,T]\) the spatially marked histogram
\[
 \frac L n\sum_{x\in D_{\lfloor nt\rfloor}}
       \delta_{x/\sqrt n}\otimes
          \delta_{\ell_{\lfloor nt\rfloor}(x)/L}
 \quad\Longrightarrow\quad
 \pi\left(\int_0^t\delta_{Y_u}\,du\right)
                    \otimes\operatorname{Exp}(\pi).        \tag{4}
\]
The convergence is weak convergence of finite measures in distribution, jointly for finitely many observation times. The departure-count mark becomes independent of the spatial occupation measure conditionally on the limit path, in the precise product-measure sense of (4), not as a claim of independent microscopic site local times.

(iv) The sharp range of attainable drift multipliers, over admissible profile limits, is
\[
                 1-e^{-\pi}\le\alpha(f)\le\pi.             \tag{5}
\]
Every value in this interval is achieved by explicit deterministic triangular profiles. Without an assumed profile limit, every subsequence admits a further subsequence with a concave normalized profile limit on \((0,\infty)\), and the corresponding conclusions and bounds apply to that subsequence.

### Transient-dimensional theorem

For \(d\ge3\), let \(p_d\in(0,1)\) be the ordinary simple-walk escape probability, put \(\kappa_n=\lambda/\sqrt n\), and assume \(w_{n,m}\to w_m\) for each fixed \(m\ge1\). Write \(G\) for a geometric variable on \(\{1,2,\ldots\}\) with \(\mathbb P(G=m)=p_d(1-p_d)^{m-1}\).

**Theorem 2.** Uniformly on finite time intervals \(0\le t\le T\),
\[
 \frac1n\sum_{j<\lfloor nt\rfloor}w_{n,V_j}
       \longrightarrow (\mathbb E w_G)t,\qquad
 |D_{\lfloor nt\rfloor}|/n\longrightarrow p_dt
 \quad\text{in probability}.
\]
The path limit is
\(dY_t=d^{-1/2}dW_t+\lambda\mathbb E w_G\, b(Y_t)\,dt\).
The temporal mark measure \(n^{-1}\sum_{j<nt}\delta_{V_j}\) tends weakly in probability to \(t\,\mathcal L(G)\), and the visited-site histogram \(n^{-1}\sum_{x\in D_{\lfloor nt\rfloor}}\delta_{\ell_{\lfloor nt\rfloor}(x)}\) to \(p_dt\,\mathcal L(G)\), including first moments. The joint spatial histogram converges to
\(p_d(\int_0^t\delta_{Y_u}\,du)\otimes\mathcal L(G)\) with the same conventions as (4).

The source [2] concerns a fixed full-strength central first-departure drift with all subsequent cookies zero. The weak first-cookie version is [1]. Here the excitation amplitudes vanish, and even the entire cookie profile may change with \(n\). No fixed-excitation shape statement is claimed.

## 2. Short conditional blocks and arbitrary histories

Use \(L=\log n\) for the rest of the planar proof, and denote the different quantity “block length” by
\[
 m_n=\lfloor n/(\log n)^K\rfloor,\qquad K>8\text{ fixed}.
\]
Since \(F_n(L)\ge1\), \(\kappa_n\le\lambda L/\sqrt n\). Therefore the conditional block likelihood argument of [1, §2] applies identically with the predictable \(I_j\) there replaced by \(w_{n,V_j}\in[0,1]\). Explicitly, relative to simple-walk increments conditioned on any past, the next-step likelihood factor is \(1\pm d\kappa_n w_{n,V_j}b_i(X_j/\sqrt n)\), with conditional reference mean one and second moment at most \(1+d B_0^2\kappa_n^2\). The total likelihood \(Z_m\) on a block of \(m=m_n\) steps has
\[
 \mathbb E_0[(Z_m-1)^2]\le (1+dB_0^2\kappa_n^2)^m-1
                     \le C \kappa_n^2 m.
\]
Its conditional total variation distance is \(O(\kappa_n\sqrt m)=o(L^{-2})\). All estimates are uniform in the past, and \(\log m/\log n\to1\).

As in [1, §2], the number of distinct sites in the next \(m\) departure positions has conditional first moment at most \((\pi+o(1))m/L\) and second moment at most \(C m^2/L^2\). The reference estimates are the ordinary planar simple-walk range asymptotic [3] and the elementary two-indicator bound by reversed future increments established in [1]; total variation comparison transfers the first two moments since the count is at most \(m\). Dividing a future interval of length \(h\le nT\) into complete \(m_n\) blocks and a final remainder shorter than \(m_n\) shows
\[
 \mathbb E[\#\{\text{distinct departure sites in next }h\}
            \mid\text{past}]\le C_T n/L.                 \tag{6}
\]
For the full departure-site count from time zero we also obtain
\[
 \mathbb E\left[\left(\frac L n|D_{\lfloor nt\rfloor}|-\pi t\right)_+^2\right]\to0
 \quad(0\le t\le T).                                      \tag{7}
\]
Indeed block counts dominate the actual distinct total, their conditional mean sum gives the stated upper bound, and the centered block martingale difference sum has variance \(O(n m_n/L^2)\), which vanishes after normalization by \(L/n\); the final remainder is \(o(n/L)\). These arguments do not assume that the walk is Markov in its position. All conditioning is on its full past.

## 3. Uniform local-time bootstrap for all profiles

Fix \(T>0\). Let \(H=H_n\) be the supremum, over all possible pasts (of arbitrary length), all centers \(z\in\mathbb Z^2\), and all future intervals of length at most \(nT\), of the conditional expected number of departures from \(z\) on that interval. For large \(n\), \(1\le H\le nT\) up to an integer rounding. Uniformity of (6) holds over this same class. We prove
\[
                H\le L/\pi+o(L).                         \tag{8}
\]

Take \(M=\max(1,\lceil nT\rceil)\) and the lazy simple-walk truncated Green function \(g_M\) of [1, §3]. Its properties are
\[
 \operatorname{osc}g_M\le g_M(0)\sim(2/\pi)\log M,\qquad
 \|Q^M(0,\cdot)\|_\infty=O(1/M),\qquad
 |g_M(y+e_i)-g_M(y-e_i)|\le C/(1+|y|).
\]
The pointwise gradient bound was proved in [1, §3] by conditioning on multinomial coordinate counts and bounding the difference of binomial probabilities; we use exactly that bound, in the planar dimension. Summing the conditional increment of the bounded function \(-g_M(X_j-z)\), whose simple-walk generator is \(2(\mathbf1_z-Q^M(z,\cdot))\), yields for twice the conditional expected local time at \(z\) on any such interval the upper bound
\[
 g_M(0)+2h\|Q^M(0,\cdot)\|_\infty+
 C B_0\kappa_n\,\mathbb E
       \sum_{\text{departures }j\text{ in interval}}
           \frac{w_{n,V_j}}{1+|X_j-z|}
       \ \bigg|\ \text{past}.                            \tag{9}
\]
Here the second term is \(O(1)\) uniformly. If \(K_x\) is the number of departures from site \(x\) during the indicated future interval, monotonicity of the weights guarantees
\(\sum_{j:X_j=x,\ j\ {\rm in\ interval}}w_{n,V_j}\le F_n(K_x)\),
regardless of how many visits to that site occurred before the interval. This is the crucial arbitrary-past comparison.

For radius \(R\ge1\) split the last sum of (9) into \(|x-z|\le R\) and its complement. Conditional Jensen gives \(\mathbb E F_n(K_x)\le F_n(\mathbb E K_x)\le F_n(H)\), and \(\sum_{|x-z|\le R}(1+|x-z|)^{-1}\le C R\) by planar lattice annuli. Thus the near contribution is at most \(C R F_n(H)\).

For the far contribution, let \(D\) be the number of distinct departure sites during the future interval, \(h>0\) its length. Pointwise,
\[
 \sum_x F_n(K_x)\le D F_n(h/D)
\]
by Jensen among the \(D\) sites. For fixed \(h>0\), the perspective \(D\mapsto D F_n(h/D)\) is concave and nondecreasing on \(D>0\). Concavity follows by combining positive \(D\)'s with the corresponding weighted arguments \(h/D\); monotonicity follows because \(F_n(x)/x\) is nonincreasing (concavity and \(F_n(0)=0\)). Since \(D\ge1\) for \(h>0\), conditional Jensen and (6) imply
\[
 \mathbb E\sum_x F_n(K_x)
 \le (\mathbb E D) F_n(h/\mathbb E D)
 \le C_T(n/L)F_n(L).                                     \tag{10}
\]
At the last step enlarge \(h\) to \(nT\) and use monotonicity in \(D\) to replace \(\mathbb E D\) with its upper bound \(C_Tn/L\). Concavity implies \(F_n(cL)\le\max(1,c)F_n(L)\) for any fixed \(c>0\). When \(h=0\) the claimed bound is trivial. The far weighted sum is thus at most \(C_T nF_n(L)/(LR)\).

Set \(R=\max(1,\sqrt{nF_n(L)/(L F_n(H))})\). Since \(H\ge1\), the denominator is positive. Also \(F_n(H)/F_n(L)\le\max(1,H/L)\le C_T n/L\) because \(H\le nT\), so the unclamped radius is bounded below by a positive constant depending on \(T\). Thus clamping at one changes the optimized order only by a constant. The weighted correction in (9) is consequently at most
\[
 C_T\kappa_n\sqrt{F_n(H)nF_n(L)/L}
 \le C_T\sqrt{L\,F_n(H)/F_n(L)}
 \le C_T\sqrt{\max(L,H)}.                                 \tag{11}
\]
This holds uniformly in every allowed past and all profiles. Taking the supremum in (9) yields
\[
 H\le L/\pi+o(L)+C_T\sqrt{\max(L,H)}.
\]
As \(H\le nT\) is finite, this inequality forces \(H=O_T(L)\): when \(H\ge L\), solve the quadratic inequality for \(\sqrt H\). Substitution sharpens the correction to \(O_T(\sqrt L)=o(L)\), giving (8).

For \(k=\lfloor nt\rfloor\le nT\), the first-departure identity
\[
 k=\sum_{j<k}\mathbf1_{\{V_j=1\}}
                      \sum_{i=j}^{k-1}\mathbf1_{\{X_i=X_j\}}
\]
counts every departure exactly once. Condition on \(\mathcal F_j\) and apply (8) to the future local time at the measurable current site, obtaining \(k\le (L/\pi+o(L))\mathbb E |D_k|\). Hence \(\liminf \mathbb E (L|D_k|/n)\ge \pi t\). Combine this with the \(L^2\) upper-excess control (7) to conclude \(L|D_k|/n\to\pi t\) in \(L^1\), and thus in probability. Monotonicity and a finite time grid give the uniform-in-time convergence in Theorem 1(i).

## 4. Temporal visit-rank histogram

For simple random walk on \(\mathbb Z^2\), let \(U_m=\sum_{j=0}^m\mathbf1_{\{S_j=0\}}\) be its origin local time through time \(m\). We recall the elementary exponential law
\[
 U_m/\log m\ \Longrightarrow\ \operatorname{Exp}(\pi),
 \qquad \mathbb E U_m\sim(\log m)/\pi,\qquad
 \mathbb E U_m^2=O((\log m)^2).                           \tag{12}
\]
Indeed the ordinary planar return probability is zero at odd times and
\(P(S_{2r}=0)=4^{-2r}{2r\choose r}^2\sim1/(\pi r)\)
at even times (the sum and difference of the two coordinates are independent one-dimensional symmetric walks). Its partial sum is \((\log m)/\pi+o(\log m)\). For any fixed integer \(q\ge1\), expand the factorial moment \(\mathbb E{U_m\choose q}\) over increasing visit times. The Markov property factors each summand into the product of the corresponding return kernel values at successive time gaps. The upper bound on the sum is the \(q\)-th power of the full partial return sum through \(m\). A matching asymptotic lower bound is obtained by requiring every gap to be a positive integer at most \(\lfloor m/q\rfloor\), including the first gap; then all such visit times are allowed. Both bounds are asymptotic to \((\log m/\pi)^q\). Thus the normalized ordinary moments tend to \(q!/\pi^q\). The exponential law is moment-determinate, giving (12) by the method of moments. This is the classical Erdős–Taylor planar origin local-time law [9]; we include the short derivation because its exact constant enters the proof.

For \(j\ge m_n\), define the recent visit rank
\(V_j^{\rm rec}=\sum_{i=j-m_n}^{j}\mathbf1_{\{X_i=X_j\}}\),
and for earlier \(j\) use all the available past. Given the history at time \(j-m_n\), the law of \(V_j^{\rm rec}\) differs in total variation by \(o(L^{-2})\) from that of \(U_{m_n}\): use the conditional short-block comparison of §2 and reverse the resulting independent symmetric increments. In particular for any bounded Lipschitz test \(\phi\) on \([0,\infty)\),
\[
 \mathbb E[\phi(V_j^{\rm rec}/L)\mid\mathcal F_{j-m_n}]
        =\mathbb E_0\phi(U_{m_n}/L)+o(1)
        \longrightarrow\mathbb E\phi(Z)
\]
uniformly in all histories, where \(Z\sim\operatorname{Exp}(\pi)\), since \(\log m_n/L\to1\). The centered variables obtained by subtracting those conditional means have zero pairwise covariance whenever indices are at distance at least \(m_n\): the earlier variable is measurable with respect to the later variable's conditioning history, so the centered conditional expectation is zero. They are uniformly bounded. Their average over at most \(nT\) times therefore has variance \(O_T(m_n/n)=o(1)\). The initial \(m_n\) times are negligible. Consequently
\[
 \frac1n\sum_{j<\lfloor nt\rfloor}\phi(V_j^{\rm rec}/L)
             \longrightarrow t\,\mathbb E\phi(Z)
 \quad\text{in probability}.                            \tag{13}
\]

We now control the missing long-lag visits. On a short future window of length \(m_n+1\) starting at any given position, compare its local time at that starting site with the reference simple walk. The likelihood second-moment error \(O(\kappa_n^2m_n)\) and Cauchy–Schwarz with the reference bound \(\mathbb E U_{m_n}^2=O(L^2)\) in (12) show that the conditional expectation of this short local time differs from \(\mathbb E U_{m_n}\) by \(o(L)\), uniformly over all pasts. Thus that expected local time is \(L/\pi+o(L)\). On the full remaining interval up to time \(k=\lfloor nt\rfloor\le nT\), (8) bounds the conditional expected local time at the starting position by \(L/\pi+o(L)\). Subtracting the short-window lower from the full-window upper shows that, for each starting index whose remaining interval has more than \(m_n\) increments, the conditional expected number of returns after lag \(m_n\) within that interval is \(o(L)\), uniformly in the past. If the remaining interval is shorter there are none. Since each long-lag pair is counted once by its earlier index,
\[
 \mathbb E\sum_{j<k}(V_j-V_j^{\rm rec})
     =\sum_{i<j<k,\ j-i>m_n}\mathbb P(X_i=X_j)=o(nL).
                                                               \tag{14}
\]
Hence replacing the recent ranks by full ranks in (13) changes the average of any bounded Lipschitz test by a quantity tending to zero in \(L^1\). This proves weak convergence in probability of \(\nu_{n,t}\) in Theorem 1(i) (use a countable convergence-determining family and tightness; the finite measure's mass tends to \(t\)).

## 5. Exact visit-to-site histogram inversion

For each \(k=\lfloor nt\rfloor\), within any fixed site with \(\ell_k(x)>0\), the list of departure ranks is exactly \(1,2,\ldots,\ell_k(x)\), in that order across its visits. Consequently for integers \(j\ge1\),
\[
 \#\{i<k:V_i=j\}=\#\{x:\ell_k(x)\ge j\}.
\]
Thus for the measures in Theorem 1(i) and every \(0<a<b<\infty\),
\[
 \nu_{n,t}((a,b])
   =\frac1L\sum_{\substack{j\ge1\\a<j/L\le b}}
                           \eta_{n,t}([j/L,\infty)).     \tag{15}
\]
The identity is exact, including at integer grid endpoints, by the definition of departure rank and the use of half-open intervals.

For fixed \(v>0\), let \(0<h<v\). The nonincreasing tail function of \(\eta_{n,t}\) bounds the right interval average in (15) for \((v,v+h]\) above by \(\eta_{n,t}([v,\infty))\), and the left interval average for \((v-h,v]\) below by that same tail. The number of grid points divided by \(L\) in either interval tends to \(h\). Weak convergence of \(\nu_{n,t}\) from §4 gives, since the exponential law has no atoms at positive endpoints, probability convergence of both interval integrals to the corresponding integrals of \(t\pi e^{-\pi u}\,du\). Sandwiching and then letting \(h\downarrow0\) proves
\[
 \eta_{n,t}([v,\infty))\longrightarrow\pi t e^{-\pi v}
 \quad\text{in probability for each }v>0.                 \tag{16}
\]
The total mass \(\eta_{n,t}([0,\infty))=L|D_k|/n\to\pi t\) was proved in §3. Together these facts imply weak convergence in probability of the finite measures \(\eta_{n,t}\) to \(\pi t\operatorname{Exp}(\pi)\), including negligible mass near zero or far out by the appropriate tail and total comparisons. This is the visited-site histogram.

The first moment is exact at finite \(n\):
\[
 \int v\,d\eta_{n,t}(v)=\frac1n\sum_x\ell_k(x)=k/n\to t.  \tag{17}
\]
The limiting first moment is also \(t\). To check uniform integrability of this moment in the sense needed below, fix \(R>0\). The integral of \(v\wedge R\) converges in probability by weak measure convergence; subtract from (17) to see that \(\int(v-R)_+\,d\eta_{n,t}\) converges in probability to its finite limiting analogue. Finally \(\int_{v\ge2R}v\,d\eta_{n,t}\le2\int(v-R)_+\,d\eta_{n,t}\), whose limiting value vanishes as \(R\to\infty\). This proves the first-moment claim and controls linear-growth tests uniformly in probability.

## 6. General profile coefficient and path limit

Concavity, monotonicity, \(f_n(1)=1\), and \(f_n(0)=0\) yield
\[
 \min(v,1)\le f_n(v)\le\max(v,1)\qquad(v>0).
\]
The \(f_n\) are uniformly Lipschitz on each compact interval \([\varepsilon,R]\subset(0,\infty)\): their nonnegative slopes there are bounded by difference quotients from \(\varepsilon/2\), with numerator bounded using \(f_n(\varepsilon)\le\max(1,\varepsilon)\). Hence a pointwise profile limit is continuous on \((0,\infty)\) and the convergence is uniform on every such compact. Local compactness and a diagonal Arzelà–Ascoli argument also supply further convergent subsequences without any assumed profile limit. In all cases \(f\) is concave, nondecreasing, normalized at one, and inherits the same two bounds.

Again count each site's full set of departure ranks:
\[
 \frac{L}{nF_n(L)}\sum_{j<k}w_{n,V_j}
   =\frac{L}{n}\sum_{x\in D_k}\frac{F_n(\ell_k(x))}{F_n(L)}
   =\int f_n(v)\,d\eta_{n,t}(v).                          \tag{18}
\]
The small-\(v\) part is bounded by the mass of \(\eta_{n,t}\) near zero, which becomes arbitrarily small in probability as its cutoff goes to zero, by (16) and the total mass limit. For large \(v\), the linear bound on \(f_n\) and the first-moment tail control of §5 apply. On compact intervals bounded away from zero the convergence is uniform to a continuous function. Thus weak convergence and the usual cutoff argument give from (18)
\[
 \frac{L}{nF_n(L)}\sum_{j<k}w_{n,V_j}
       \to \pi t\int f(v)\,\mathcal L(Z)(dv)
       =\alpha(f)t\quad\text{in probability}.
\]
Because all summands are nonnegative the temporal accumulated measure is monotone, and a finite time grid strengthens this to uniform convergence in probability on \([0,T]\), proving (2).

For the diffusion, decompose the rescaled walk into its martingale part and drift
\[
 \frac{\lambda L}{nF_n(L)}\sum_{j<\lfloor nt\rfloor}
                 w_{n,V_j}b(X_j/\sqrt n).
\]
The centered martingale jumps are bounded by \(C/\sqrt n\); their predictable covariance differs from \(tI_2/2\) by at most \(O_T(\kappa_n^2+1/n)\), by the exact one-step covariance as in [1, §5]. Drift variations on time intervals are bounded by \(\lambda B_0\) times increments of the nonnegative temporal mass in (2). Therefore there is joint tightness with continuous limits, and every limit drift is Lipschitz with constant \(\lambda B_0\alpha(f)\). As in the complete argument in [1, §5], testing the bounded martingale and coordinate product martingales against joint past cylinder tests gives a Brownian limit martingale relative to the full limiting filtration. Its fourth-moment bounds follow from the bounded increments. The Lipschitz limiting drift admits a predictable bounded derivative, so a bounded-drift Girsanov change of law shows that the limiting path spends zero time in a fixed Lebesgue-null spatial set. In particular it spends zero time in the allowed closed discontinuity set of \(b\).

Now the temporal measures \((L/(nF_n(L)))\sum_{j<nT}w_{n,V_j}\delta_{j/n}\) converge in probability to \(\alpha(f)\,dt\). Along a joint convergent subsequence use the Skorokhod representation to obtain uniform path convergence and weak temporal measure convergence. On the compact path image away from a small neighbourhood of the spatial exceptional set, \(b\) is uniformly continuous; the remaining time set has limiting zero mass as the neighbourhood shrinks (Portmanteau and the Brownian-null occupation just proved). Consequently integration of \(b\) along the paths against those temporal measures gives \(\alpha(f)\int_0^t b(Y_u)\,du\). The detailed argument is the same cutoff/time-endpoint argument of [1, §5]; it uses only the deterministic temporal mass limit, path tightness and the bounded adapted drift, all verified here. Hence every limit solves (3). Bounded Borel drift with constant nondegenerate covariance has unique weak solution by Girsanov, so the full path sequence converges in law. This proves Theorem 1(ii).

## 7. Spatially marked histogram

Fix a bounded nonnegative continuous spatial test \(B\) and a bounded Lipschitz scalar mark test \(\phi\). By the conditional recent-rank law of §4, if we weight the centered recent-rank variables by \(B(X_{j-m_n}/\sqrt n)\), they are still conditionally centered and bounded, with zero covariance when indices differ by at least \(m_n\). Thus
\[
 \frac1n\sum_{j<\lfloor nt\rfloor}
     B(X_{j-m_n}/\sqrt n)\phi(V_j^{\rm rec}/L)
 -\mathbb E\phi(Z)\frac1n\sum_{j<\lfloor nt\rfloor}
                         B(X_{j-m_n}/\sqrt n)
 \to0
\]
in probability, omitting the first \(m_n\) terms, which are negligible. The path tightness with continuous limits from §6 implies
\[
 \sup_{m_n\le j\le nT}|B(Y^n_{j/n})-B(Y^n_{(j-m_n)/n})|
          \to0\quad\text{in probability}.
\]
Indeed \(m_n/n\to0\), the paths have uniformly tight modulus of continuity and are uniformly bounded in probability, so uniform continuity of \(B\) on compact sets applies. Replacing the recent rank by the full rank incurs an \(L^1\) error tending to zero by (14), multiplied by the uniformly bounded \(B\) and Lipschitz constant of \(\phi\). We have proved
\[
 \frac1n\sum_{j<\lfloor nt\rfloor}
   B(X_j/\sqrt n)\phi(V_j/L)
 - \mathbb E\phi(Z)\int_0^t B(Y^n_u)\,du
 \longrightarrow0\quad\text{in probability}.             \tag{19}
\]
The integral is equivalent to the discrete time sum by the same tight path modulus (or exactly for step interpolation up to an endpoint).

For spatial test \(B\), define the weighted site histogram \(\eta_{n,t}^{B}\) by inserting \(B(x/\sqrt n)\) in its sum, and analogously the weighted departure histogram \(\nu_{n,t}^{B}\). On every site the spatial factor is the same at all its visits. Hence the exact identity (15) holds also for the pair \(\eta_{n,t}^B,\nu_{n,t}^B\). Approximate interval indicator functions in (19) by Lipschitz functions above and below; the errors are controlled by the unweighted mark convergence from §4 and the bound on \(B\), since the exponential mark law has no atoms. This gives the interval-count version of (19). Apply the monotone difference quotient argument from §5 to the nonnegative weighted measures: for every \(v>0\),
\[
 \eta_{n,t}^{B}([v,\infty))-\pi e^{-\pi v}
                           \int_0^t B(Y^n_u)\,du
   \to0\quad\text{in probability}.                         \tag{20}
\]
In the squeeze, the limiting right and left interval coefficients converge to \(\pi e^{-\pi v}\) as the interval widths vanish, and the time integral is uniformly bounded. The weighted mass near zero is bounded by \(\|B\|_\infty\) times the unweighted mass there, uniformly negligible as the cutoff decreases, by §5. Hence (20) also identifies the total weighted mass and all weak weighted mark tests. Positive and negative parts allow general bounded continuous spatial \(B\). Tightness of the joint measures follows from the tight maximum of the path on \([0,T]\), bounded total mass in probability, and the tight tails of the unweighted mark histogram; the product of a spatial compact and a mark compact captures the measure up to these two errors. The product test identities (20) identify every subsequential joint law limit with the measure in (4), using the already proved path convergence and a countable convergence-determining family. This proves Theorem 1(iii), also for finitely many fixed times by applying the estimates simultaneously.

## 8. Sharp coefficient interval and applications

For \(Z\sim\operatorname{Exp}(\pi)\) and any admissible limit \(f\),
\[
 \alpha(f)\ge\pi\,\mathbb E\min(Z,1)=1-e^{-\pi}.
\]
For the upper bound use Jensen's inequality on the concave \(f\) defined on \((0,\infty)\) (the exponential variable has no mass at zero), and monotonicity:
\(\mathbb E f(Z)\le f(\mathbb E Z)=f(1/\pi)\le f(1)=1\).
Thus \(\alpha(f)\le\pi\).

The lower endpoint is attained by \(w_{n,j}=1\) for \(j\le\lfloor L\rfloor\) and zero thereafter; the normalized profile limit is \(f(v)=\min(v,1)\). The upper endpoint is attained by a single cookie \(w_{n,1}=1\), all others zero; then \(f(v)=1\) for every \(v>0\). For \(0<\theta<1\) take \(w_{n,1}=1\), the next \(\lfloor L\rfloor-1\) cookies all equal to \(\theta/((1-\theta)(\lfloor L\rfloor-1))\), and all subsequent zero. For sufficiently large \(n\) these are nonincreasing weights bounded by one; finitely many small \(n\) may be assigned the single-cookie profile. Then \(F_n(L)=1/(1-\theta)\) and
\[
 f_n(v)\to(1-\theta)+\theta\min(v,1).
\]
The induced multipliers linearly interpolate the two endpoints. This proves the sharp range (5).

In particular for a fixed profile with cumulative strength \(F\) regularly varying at infinity with index \(0\le\rho\le1\), the defining property of regular variation gives \(f(v)=v^\rho\) on \(v>0\), including \(f(v)=1\) at \(\rho=0\). Thus the normalization \( \kappa_n=\lambda L/(\sqrt n F(L))\) yields the universal explicit coefficient
\[
 \alpha(f)=\pi^{1-\rho}\Gamma(1+\rho).                    \tag{21}
\]
No regularly varying derivative or individual-weight asymptotic is needed.

For the fixed power profile \(w_j=j^{-\gamma}\), \(\gamma\ge0\), elementary integral comparison gives \(F(L)\sim L^{1-\gamma}/(1-\gamma)\) if \(\gamma<1\), \(F(L)\sim\log L\) if \(\gamma=1\), and \(F(L)\to\zeta(\gamma)\) if \(\gamma>1\). Re-expressing (21) using the amplitudes shown below, one obtains precisely the following diffusion drift multipliers (the amplitude contains \(\lambda\)):
\[
\begin{array}{c|c|c}
\text{planar cookie exponent}&\kappa_n&\text{drift multiplier, excluding }\lambda\\
\hline
0\le\gamma<1&\lambda(\log n)^\gamma/\sqrt n&
                      \pi^\gamma\Gamma(1-\gamma)\\
\gamma=1&\lambda\log n/(\sqrt n\log\log n)&\pi\\
\gamma>1&\lambda\log n/\sqrt n&\pi\zeta(\gamma).
\end{array}                                              \tag{22}
\]
For clarity, replacing the normalized amplitude by an asymptotically constant multiple multiplies the limiting drift by that constant: the proofs above are uniform for a bounded sequence of amplitude prefactors tending to its limit. This also follows directly from the martingale decomposition and (18). At \(\gamma=0\) there is drift at every step and (22) correctly gives multiplier one.

There is an exact triangular critical window. Fix \(c\in\mathbb R\) and let \(\gamma_n=1+c/\log\log n\) (for sufficiently large \(n\) this is nonnegative), \(w_{n,j}=j^{-\gamma_n}\). Put \(L=\log n\). By monotone integral comparison,
\[
 \frac{F_n(L)}{\log L}\ \longrightarrow\
 \Phi(c)=\begin{cases}(1-e^{-c})/c,&c\ne0,\\1,&c=0.\end{cases}
\]
Indeed the integral of \(u^{-1-c/\log L}\) from \(1\) to \(L\) is exactly \((\log L)\Phi(c)\), with sum-integral error bounded by a constant. Replacing \(L\) by \(vL\) for fixed \(v>0\) adds only a bounded error, or equivalently replaces the exponent \(-c\) in the formula by \(-c(1+\log v/\log L)\), leaving the same leading term. Hence \(f(v)=1\) for every \(v>0\). With the amplitude \(\kappa_n=\lambda \log n/(\sqrt n\log\log n)\) in this triangular window, the drift multiplier becomes \(\pi\Phi(c)\), using (21) with profile limit one and prefactor \(\lambda F_n(L)/\log L\). This is a weak-excitation critical window, not a statement about large fixed cookies.

## 9. Transient dimensions

We give the corresponding argument for \(d\ge3\). Throughout this section \(\kappa_n=\lambda/\sqrt n\) and the profile has pointwise limit \(w_m\) on positive integers. On every finite \(nT\)-step window, the full path likelihood relative to ordinary simple walk has second moment at most
\((1+d B_0^2\lambda^2/n)^{nT}\le C_T\),
by the same predictable-factor calculation as in §2. Thus any event having reference probability tending to zero also has actual probability tending to zero, by Cauchy–Schwarz. This global contiguity statement is used **only** here in transient dimensions.

Under the simple-walk reference, fix a recent window length \(m\) and define \(V_j^{\rm rec}\) as the departure rank restricted to its last \(m\) increments. For \(j\ge m\) the conditional distribution given \(\mathcal F_{j-m}\) is the simple-walk origin count \(U_m\), by reversal. For a bounded test \(\phi\) on the positive integers, the centered recent-rank tests have no covariance when separated by at least \(m\). Their empirical averages therefore converge in probability as \(n\to\infty\) to \(\mathbb E\phi(U_m)\) times the observation horizon. In transient dimension,
\[
 \mathbb P(V_j\ne V_j^{\rm rec})
 \le\sum_{r>m}\mathbb P(S_r=0)\to0
 \quad(m\to\infty)
\]
uniformly in \(j\), by time reversal and transience. Also \(U_m\uparrow G\) almost surely, where \(G\) is geometric on positive integers with success probability \(p_d\), by the Markov property at returns. Taking \(m\to\infty\) after the large-\(n\) bound proves
\[
 \frac1n\sum_{j<\lfloor nt\rfloor}\phi(V_j)
 \longrightarrow t\,\mathbb E\phi(G)
 \quad\text{in reference probability}.
\]
By the bounded likelihood second moment the same holds in actual probability. In particular choosing \(\phi=\mathbf1_{\{1\}}\) gives \(|D_{\lfloor nt\rfloor}|/n\to p_dt\), uniformly for \(t\in[0,T]\) by monotonicity. The temporal histogram converges weakly to \(t\,\mathcal L(G)\).

For the varying bounded weights \(w_{n,m}\), split the empirical sum into \(V_j\le J\) and \(V_j>J\) for an integer \(J\). On the finite set \(V_j\le J\), \(w_{n,m}\to w_m\) uniformly in \(m\); the high-rank tail fraction converges in probability to \(t\mathbb P(G>J)\), which tends to zero as \(J\to\infty\). This proves the temporal weighted mass limit in Theorem 2, uniformly on time intervals by monotonicity. The same tightness, joint-filtration martingale, bounded adapted limit drift, Girsanov exceptional-set and uniqueness arguments of §6 give the stated path limit with multiplier \(\mathbb E w_G\).

For the site histogram, the exact deterministic identity at each integer mark \(j\) is now
\[
 \frac1n\#\{i<k:V_i=j\}
       =\frac1n\#\{x:\ell_k(x)\ge j\}.
\]
The left side tends to \(t p_d(1-p_d)^{j-1}\). The right side's tail therefore tends to that of \(p_dt\,\mathcal L(G)\); its total mass is the range count and its first moment is exactly \(k/n\to t\), matching the limiting first moment because \(\mathbb E G=1/p_d\). The same subtraction of bounded truncated first moments as in §5 shows the first-moment convergence.

Finally the spatially weighted version of the recent-window proof follows under the simple-walk reference by weighting the centered tests with \(B(X_{j-m}/\sqrt n)\) as in §7 and bounding the replacement \(B(X_j/\sqrt n)-B(X_{j-m}/\sqrt n)\) for fixed \(m\) by uniform continuity on probable compact path supports. Transferring the probability error by the bounded likelihood second moment, and taking \(m\to\infty\) with the long-return tail estimate above, gives the analogue of (19) with mark \(G\). Alternatively the short-window conditional TV and path tightness of the actual process give the same weighted recent test estimate directly; the probability transfer is then needed only for the long-return tail. The weighted exact integer identity identifies the joint spatial histogram as asserted in Theorem 2.

## 10. Scope and antecedents

Excited walks with multiple cookies and return-rank-dependent strengths are classical; see Benjamini–Wilson [4] for the first-cookie model and Zerner [5] for general stacks. Homogeneous one-direction speed differentiability is studied by Pham [6]. Qin [12] recently proved the same range constant \(\pi\) (indeed almost surely and in all fixed positive integer or real moments at least one) for the fixed balanced first-departure horizontal/ordinary subsequent planar excited walk, a different model with zero conditional mean and anisotropic first steps. We do not claim the first occurrence of the ordinary range constant for a self-interacting walk. For ordinary independent-increment walks, the origin local-time exponential law is due to Erdős and Taylor [9]; the uniformly sampled visited-site exponential histogram is explicitly proved by Černý [10, Theorem 2], and the transient geometric histogram by Becker and König [11, Theorem 1.2], even in almost-sure forms. These unexcited histogram theorems are direct precedents, not claimed new here. Our extensions concern triangular path-dependent weak excitation, their spatially marked product limits, and the resulting exact profile-to-drift classification. Raimond–Schapira [7] and Pilipenko [8, Theorem 1] establish related weak-excitation **one-dimensional** functional limits, where the limiting drift depends on the continuum local time; Pilipenko explicitly uses likelihood comparison for this purpose. These are important antecedents to the method and general question. Our dimension-two limit instead has a deterministic averaged multiplier, obtained without global likelihood contiguity, and has a different logarithmic normalization and spatial local-time histogram. The fixed centrally excited walk results in [2] and weak first-departure result in [1] are also explicit antecedents.

The exact scope of the new theorem is the triangular small-strength diffusion regime with bounded spatial field, nonincreasing nonnegative deterministic common cookie profile, and either the normalized-profile convergence in dimension two or pointwise cookie convergence in transient dimensions. The critical normalization and the histogram are for departure counts, not a continuum local-time field of an individual site. No assertion at fixed excitation, in dimension one, or in regimes with simultaneously unbounded macroscopic observation times is made. The sharp interval (5) is for the displayed normalization \(\log n/(\sqrt n F_n(\log n))\); changing the normalization changes the multipliers.

## References

[1] B. Stone, *Weak spatial excitation of random walks: exact planar logarithmic crossover and transient-dimensional diffusion limit*, January 1, 2027, especially §§2–5. https://github.com/blakestone-x/math/blob/12a937d0b15801c5f723b97ecc90f7c4fe6b/Probability/BouRabeeNguyenPeresSingh-WeakSpatialExcitation-ExactPlanarLogarithmicCrossover-DiffusionLimit-20270101/paper.md

[2] A. Bou-Rabee, T.-M. Nguyen, Y. Peres and A. Singh, *Limit shapes for centrally excited walks*, arXiv:2610.10162v2 (2026), §1. https://arxiv.org/abs/2610.10162v2

[3] A. Dvoretzky and P. Erdős, *Some problems on random walk in space*, Proceedings of the Second Berkeley Symposium on Mathematical Statistics and Probability (1951), 353–367.

[4] I. Benjamini and D. B. Wilson, *Excited random walk*, Electron. Commun. Probab. 8 (2003), 86–92. https://arxiv.org/abs/math/0302271

[5] M. P. W. Zerner, *Recurrence and transience of excited random walks on Z^d and strips*, Electron. Commun. Probab. 11 (2006), 118–128. https://arxiv.org/abs/math/0601233

[6] C. D. Pham, *Some results on regularity and monotonicity of the speed for excited random walks in low dimensions*, Stochastic Process. Appl. 129 (2019), 2286–2319. https://arxiv.org/abs/1501.04499

[7] O. Raimond and B. Schapira, *Excited Brownian motions as limits of excited random walks*, Probab. Theory Related Fields 154 (2012), 875–909. https://arxiv.org/abs/1009.5611

[8] A. Pilipenko, *A functional limit theorem for excited random walks*, arXiv:1611.02841 (2016), Theorem 1. https://arxiv.org/abs/1611.02841

[9] P. Erdős and S. J. Taylor, *Some problems concerning the structure of random walk paths*, Acta Math. Acad. Sci. Hungar. 11 (1960), 137–162.

[10] J. Černý, *Moments and distribution of the local time of a two-dimensional random walk*, Stochastic Process. Appl. 117 (2007), 262–270, Theorems 1–2. Author PDF: https://probability.dmi.unibas.ch/cerny/publications/lt.pdf

[11] M. Becker and W. König, *Moments and distribution of the local times of a transient random walk on Z^d*, arXiv:0708.4408v2 (2008), Theorems 1.1–1.2. https://arxiv.org/abs/0708.4408v2

[12] S. Qin, *Recurrence and range of the balanced excited random walk M(2,1,2)*, arXiv:2609.30045v1 (2026). https://arxiv.org/abs/2609.30045v1
