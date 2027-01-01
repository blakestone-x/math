# Weak spatial excitation of random walks: exact planar logarithmic crossover and transient-dimensional diffusion limit

Blake Stone — January 1, 2027

## Abstract

We prove an exact weak-excitation scaling limit for nearest-neighbour walks on \(\mathbb Z^d,\ d\ge2\), whose drift is applied only upon the first departure from each site and is allowed to depend on its macroscopic position. The critical weak amplitude on the diffusive \(n\)-step window is \((\log n)/\sqrt n\) in dimension two and \(1/\sqrt n\) in dimensions \(d\ge3\). The limiting drift is respectively multiplied by \(\pi\) and by the simple-walk escape probability. The result includes the centrally excited walk of Bou-Rabee–Nguyen–Peres–Singh [1] at vanishing excitation, and identifies its exact inward radial diffusion crossover and iterated radial equilibrium law. The proof in the plane uses only short-window likelihood comparison, a uniform pointwise gradient bound for the truncated Green kernel, and an inversion of conditional future occupation at first-visited sites; global path contiguity to simple random walk is neither needed nor asserted.

## 1. Statement and relation to the central model

Fix \(d\ge2,\lambda\ge0\). Let \(b:\mathbb R^d\to\mathbb R^d\) be bounded, continuous except possibly on a closed set of Lebesgue measure zero, and Borel measurable everywhere. Put \(B_0=\sup_x|b(x)|\). For integers \(n\ge3\), define
\[
 \ell_n=\begin{cases}\log n,&d=2,\\1,&d\ge3,\end{cases}
 \qquad \kappa_n=\lambda\ell_n/\sqrt n.
\]
We consider the triangular family \(X_0=0,X_1,\ldots\) of lattice walks (dependence on \(n\) suppressed) with conditional transition probabilities
\[
 \mathbb P(X_{j+1}=X_j\pm e_i\mid\mathcal F_j)
    =\frac1{2d}\pm\frac{\kappa_n}{2} I_j b_i(X_j/\sqrt n),
 \quad
 I_j=\mathbf1_{\{X_j\notin\{X_0,\ldots,X_{j-1}\}\}} .      \tag{1}
\]
For sufficiently large \(n\) these are positive probabilities, since \(d\kappa_n B_0\to0\). For \(j=0\), use \(I_0=1\). The centrally excited walk in [1, §1] is the special case \(b(y)=-y/|y|\) for \(y\ne0\), \(b(0)=0\), with its excitation there fixed independently of observation time rather than following \(\kappa_n\). Their fixed-\(\kappa\) deterministic large-time shape theorem is not re-proved here.

Let
\[
 c_d=\begin{cases}
 \pi,&d=2,\\
 \mathbb P_0(S_j\ne0\ \forall j\ge1),&d\ge3,
 \end{cases}
\]
where \(S\) is the simple symmetric nearest-neighbour walk. For \(t\ge0\), let \(Y^n_t=X_{\lfloor nt\rfloor}/\sqrt n\) (or its linear interpolation), and
\[
 A^n(t)=\frac{\ell_n}{n}\sum_{j<\lfloor nt\rfloor} I_j.
\]

**Theorem.** For every finite \(T>0\), uniformly for \(t\in[0,T]\),
\[
 A^n(t)\longrightarrow c_dt\quad\text{in probability}.  \tag{2}
\]
In particular, writing \(R_k\) for all vertices visited up to time \(k\) (including \(X_k\)),
\(\ell_n|R_{\lfloor nt\rfloor}|/n\to c_dt\) uniformly on that interval, since the count differs from \(\sum_{j<\lfloor nt\rfloor}I_j\) by at most one.

Moreover \(Y^n\) converges in law on the path space over \([0,T]\) to the unique-in-law solution of
\[
 dY_t=d^{-1/2}\,dW_t+\lambda c_d b(Y_t)\,dt,\qquad Y_0=0,  \tag{3}
\]
where \(W\) is a standard \(d\)-dimensional Brownian motion. This convergence is joint with the locally finite temporal first-departure measure \((\ell_n/n)\sum_{j< nT} I_j\delta_{j/n}\) converging to \(c_d\,dt\) on \([0,T]\). For every bounded continuous \(F:\mathbb R^d\to\mathbb R\), the spatially weighted new-visit measure also converges jointly:
\[
 \frac{\ell_n}{n}\sum_{j<nt}I_jF(X_j/\sqrt n)
 \ \Longrightarrow\ c_d\int_0^t F(Y_u)\,du                 \tag{4}
\]
as processes uniformly in \(t\in[0,T]\).

For the central profile \(b(y)=-y/|y|\) and \(\lambda>0\), the limiting diffusion is rotationally invariant and positive recurrent. Its limiting radial law as \(t\to\infty\) is Gamma with shape \(d\) and rate \(2d\lambda c_d\), and its limiting spatial law has density
\[
 \frac{(2d\lambda c_d)^d}{|\mathbb S^{d-1}|\Gamma(d)}
                  e^{-2d\lambda c_d |y|}.                \tag{5}
\]
The last conclusion is an *iterated* limit, first \(n\to\infty\) on fixed diffusive observation times, then \(t\to\infty\) in the limiting diffusion. No stationary distribution of the once-excited microscopic path or fixed-excitation crossover is claimed.

## 2. Uniform short-window range upper bound

We first obtain estimates conditional on an arbitrary past of the walk (1). On a block of \(L\) future steps, compare its conditional joint law with \(L\) independent simple-walk increments. Under the latter reference law the conditional one-step likelihood factor is
\[
 1+d\kappa_n I_j (\pm b_i(X_j/\sqrt n)).
\]
Its conditional reference mean is one, and its conditional second moment is
\(1+d\kappa_n^2 I_j |b(X_j/\sqrt n)|^2\le1+d B_0^2\kappa_n^2\).
This is valid even when the previous history includes arbitrarily many already visited sites: \(I_j\) and the current position are predictable given the extended past. Iterating gives a likelihood second moment at most \((1+d B_0^2\kappa_n^2)^L\). Thus conditional total variation is at most
\[
 \frac12\sqrt{(1+d B_0^2\kappa_n^2)^L-1}
 \le C\kappa_n\sqrt L \quad\text{if }\kappa_n^2L\le1 .     \tag{6}
\]

Choose \(L=\lfloor n/(\log n)^K\rfloor\) with a fixed \(K>8\). Then the error in (6) is \(o(\ell_n^{-2})\) in every dimension here. Also \(\log L/\log n\to1\), \(L/n\to0\), and \(L\ell_n/n\to0\).

Under simple random walk, the expected number of distinct positions among its first \(m\) departure positions is \(\sum_{j=0}^{m-1}p_j\), where \(p_j=\mathbb P_0(S_r\ne0,\ 1\le r\le j)\); this follows by reversing the \(j\) independent increments leading to the position at \(j\). The classical Dvoretzky–Erdős range theorem [2] gives \(\mathbb E|R_{m-1}|\sim \pi m/\log m\) in dimension two. In \(d\ge3\), \(p_j\downarrow c_d>0\) directly gives \(\mathbb E|R_{m-1}|\sim c_dm\). In every dimension this count has second moment at most \(2(\sum_{j<m}p_j)^2+\sum_{j<m}p_j\): for \(i<j\), the event of new departure at \(j\) requires that its site was not visited during times \(i,\ldots,j-1\), an event depending only on increments after \(i\), with probability \(p_{j-i}\) by reversal, independent of the event of new departure at \(i\). Summing gives the asserted bound.

Let \(Z\) be the number of distinct departure positions in a block of length \(L\) of the actual walk, regardless of whether any were visited before the block. It is bounded by \(L\). Thus (6), reference expectation and second-moment bounds, and \(\log L/\log n\to1\) give, uniformly conditionally on the past at the block start,
\[
 \mathbb E[Z\mid\text{past}]
 \le(c_d+o(1))L/\ell_n,\qquad
 \mathbb E[Z^2\mid\text{past}]\le C L^2/\ell_n^2.          \tag{7}
\]
The errors \(L\,o(\ell_n^{-2})\) and \(L^2\,o(\ell_n^{-2})\) in expectation and second moment, respectively, have already been included. Constants may depend on \(d,\lambda,B_0,T\) but are uniform in the past.

For any \(h\le nT\), partition the next \(h\) steps after an arbitrary past into complete blocks of length \(L\) and a possible remainder. The distinct departure count on the entire interval is at most the sum of block counts plus \(L\). The same is true for the count of globally new departures on that interval. Subtracting the conditional means of the complete block counts gives a martingale difference sum with conditional second moment at most \(C(h/L)L^2/\ell_n^2\) by (7) and orthogonality. Consequently the global new-departure count from time zero, normalized by \(\ell_n/n\), has for \(h=\lfloor nt\rfloor\) upper excess
\[
 \mathbb E\left[\left(\frac{\ell_n}{n}
       \sum_{j<h}I_j-c_dt\right)_+^2\right]\to0.           \tag{8}
\]
Indeed the sum of the block conditional means is bounded by \((c_d+o(1))h/\ell_n\), the normalized remainder by \(L\ell_n/n=o(1)\), and the normalized martingale variance by \(C T L/n=o(1)\). We also have the uniform conditional expectation bound
\[
 \mathbb E[\#\{\text{distinct departure positions in next }h\}
          \mid\text{arbitrary past}]
 \le C_T n/\ell_n,\qquad h\le nT.                         \tag{9}
\]
This follows by summing (7) and the remainder bound. We will use (9) after random first-visit times as well: all its estimates hold for every history and every start, so the same conditional bounds hold at a stopping time by partitioning into its possible discrete values.

## 3. Pointwise gradient of the truncated Green function

Here is the needed elementary estimate in dimension \(d\ge2\). Let \(P\) be the simple walk transition operator, \(Q=(I+P)/2\) its lazy variant, and
\[
 g_m(x)=\sum_{r=0}^{m-1}Q^r(0,x).
\]
Uniformly in integers \(m\ge1\), \(x\in\mathbb Z^d\) and coordinate \(i\),
\[
 \left|g_m(x+e_i)-g_m(x-e_i)\right|
       \le \frac{C_d}{(1+|x|)^{d-1}} .                    \tag{10}
\]
We give a proof for clarity. Realize each lazy step by choosing a coordinate uniformly and, independently, taking a lazy step in that coordinate (zero with probability \(1/2\), \(\pm1\) with probabilities \(1/4\)). After \(r\) steps, conditional on the multinomial coordinate counts \(N_1,\ldots,N_d\), the coordinate distributions are independent. The one-coordinate distribution is
\[
 p_m(k)=4^{-m}{2m\choose m+k}.
\]
Uniformly for \(m\ge0\) and \(k\in\mathbb Z\), with \(p_m\) zero outside \([-m,m]\),
\[
 p_m(k)\le C(m+1)^{-1/2}e^{-c k^2/(m+1)},\qquad
 |p_m(k+1)-p_m(k-1)|\le C(m+1)^{-1}e^{-c k^2/(m+1)}.      \tag{11}
\]
For the first bound, use the central binomial estimate \(p_m(0)\le C/\sqrt{m+1}\) and multiply the consecutive ratios \((m-j)/(m+j+1)\le \exp(-(2j+1)/(m+j+1))\) for \(0\le j<k\le m\), using symmetry for negative \(k\). For the second, when \(|k|\le m/2\), those same ratios for \(p_m(k+1)\) and \(p_m(k-1)\) give a difference bounded by \(C(|k|+1)p_m(k)/(m+1)\); absorb the remaining power of \((|k|+1)/\sqrt{m+1}\) in a slightly weaker Gaussian. When \(|k|>m/2\), apply the first bound directly to \(k\pm1\); apart from finitely many small \(m\), the Gaussian exponential absorbs the additional \(\sqrt{m+1}\), since \(k^2/(m+1)\ge c m\). If both adjacent positions are outside support the inequality is trivial. The finitely many small \(m\) are handled by increasing \(C\).

For \(r\) large, with probability at least \(1-C_de^{-c_dr}\) all coordinate counts lie between \(r/(2d)\) and \(\min(r,2r/d)\), by the ordinary binomial exponential tail bound (the upper bound \(r\) is automatic). On this good event, conditioning and (11) give
\[
 |Q^r(0,x+e_i)-Q^r(0,x-e_i)|
 \le C_d(r+1)^{-(d+1)/2}e^{-c_d|x|^2/(r+1)}
\]
for its good-event contribution. On the bad event the absolute contribution is at most \(2C_de^{-c_dr}\); also both terms are zero if \(|x|>r+1\), since the walk uses at most \(r\) unit steps. Hence after decreasing the Gaussian exponent and increasing constants, the same displayed bound holds for the full probability difference (and also small \(r\)). Summing it for \(r\ge0\) bounds the truncated sum uniformly by \(C_d(1+|x|)^{1-d}\): for \(|x|\ge1\), split at \((1+|x|)^2\) and then use dyadic intervals on either side; the upper tail sums powers with exponent \((d+1)/2>1\), and on the lower dyadic intervals the Gaussian gives summable exponential decay. This proves (10).

In addition
\[
 \|Q^m(0,\cdot)\|_\infty\le C_d(m+1)^{-d/2},\qquad
 \operatorname{osc}(g_m)\le g_m(0),
\]
and
\[
 \frac12g_m(0)\sim \frac1\pi\log m\ (d=2),\qquad
 \frac12g_m(0)\to c_d^{-1}\ (d\ge3).                       \tag{12}
\]
The uniform kernel bound follows from the same multinomial conditioning with only the first estimate of (11). Nonnegativity and nonnegative Fourier multiplier \(\widehat Q(\theta)=\tfrac12+\tfrac1{2d}\sum_i\cos\theta_i\) imply \(0\le Q^r(0,x)\le Q^r(0,0)\) by Fourier inversion, hence the oscillation bound. In \(d=2\), expand the Fourier multiplier about its unique maximum at zero as \(1-|\theta|^2/(4d)+O(|\theta|^4)\), apply dominated Gaussian rescaling to the Fourier integral with a negligible fixed complement of the zero neighbourhood; this gives \(Q^r(0,0)\sim 2/(\pi r)\). In \(d\ge3\) the nonnegative series is summable and the lazy walk has Green mass at zero twice the ordinary simple-walk Green mass: decompose the lazy walk into its nonzero step skeleton and independent geometric holding lengths with mean two. The simple-walk total number of visits to zero is geometric with success probability \(c_d\), by the strong Markov property. This proves (12).

Finally, for any finite set of \(J\) lattice sites and any center \(z\in\mathbb Z^d\),
\[
 \sum_{x\ {\rm in\ set}}(1+|x-z|)^{1-d}\le C_d J^{1/d}.  \tag{13}
\]
For \(J=0\) this is zero. For \(J\ge1\), sum the bound over all sites at radius at most \(J^{1/d}\), using \(O_d(r^{d-1})\) lattice sites per integer annulus, and bound the rest of the \(J\) sites by \(C_d J^{(1-d)/d}\) each. This establishes (13) without any geometric assumption on the set.

## 4. Uniform future local-time upper bound and range lower bound

Fix \(T>0\), let \(m=\max(1,\lceil nT\rceil)\), and take any time \(u\) with any past, any site \(z\), and interval length \(h\le nT\). We prove uniformly conditionally on the past
\[
 \mathbb E\left[\sum_{j=u}^{u+h-1}\mathbf1_{\{X_j=z\}}
          \ \bigg|\ \mathcal F_u\right]
 \le (c_d^{-1}+o(1))\ell_n .                             \tag{14}
\]
Use the bounded function \(f(x)=-g_m(x-z)\). The telescoping identity
\[
 (P-I)f=2(\mathbf1_{\{z\}}-Q^m(z,\cdot))
\]
follows from \(P-I=2(Q-I)\). From (1), the expected increment of \(f(X_j)\) is its simple-walk increment \((P-I)f(X_j)\) plus
\(\frac{\kappa_n}{2} I_j\sum_i b_i(X_j/\sqrt n)[f(X_j+e_i)-f(X_j-e_i)]\).
Summing and taking conditional expectations yields an upper bound for twice the left side of (14) by
\[
 g_m(0)+2h\|Q^m(0,\cdot)\|_\infty+
 C_d B_0\kappa_n\,
    \mathbb E\!\left[\sum_{\substack{u\le j<u+h\\I_j=1}}
              (1+|X_j-z|)^{1-d}\ \bigg|\mathcal F_u\right].
\]
The first term bounds the potential difference by its oscillation; the last uses (10). Crucially the sites in the last sum are all distinct even after conditioning on an arbitrary past. Let \(D\) be the number of distinct departure sites in this future interval. By (13), conditional Jensen and (9), the last term is at most
\[
 C \kappa_n\,\mathbb E[D^{1/d}\mid\mathcal F_u]
 \le C_T\kappa_n(n/\ell_n)^{1/d}.                         \tag{15}
\]
For \(d=2\) this is \(O(\sqrt{\log n})=o(\log n)\). For \(d\ge3\) it is \(O(n^{1/d-1/2})=o(1)\). The smoothing term \(h\|Q^m\|_\infty\) is \(O(1)\) for \(d=2\) and \(o(1)\) for \(d\ge3\), since \(m\asymp n\). Together with (12), this gives (14). The constant and \(o(1)\) are uniform for all pasts, sites and future intervals of length at most \(nT\).

For \(k=\lfloor nt\rfloor\le nT\), the deterministic first-departure count identity is
\[
 k=\sum_{j=0}^{k-1} I_j
             \sum_{i=j}^{k-1}\mathbf1_{\{X_i=X_j\}}.     \tag{16}
\]
Every departure position belongs to exactly its first departure site index \(j\), and no earlier departure from that site has occurred. On conditioning on \(\mathcal F_j\) in each summand, both \(I_j\) and \(X_j\) are measurable. Applying (14) with center \(X_j\), length \(k-j\), gives
\[
 k\le(c_d^{-1}+o(1))\ell_n\,\mathbb E\sum_{j<k}I_j,
\]
hence \(\liminf_n \mathbb E A^n(t)\ge c_dt\). In combination with (8),
\[
 \mathbb E|A^n(t)-c_dt|\to0
\]
because the expectation of the positive excess vanishes by Cauchy–Schwarz and the negative excess differs from it by \(c_dt-\mathbb E A^n(t)\). Since \(A^n\) is nondecreasing and the limit linear and continuous, this fixed-time convergence in probability implies uniform convergence in probability on \([0,T]\) by sandwiching between finitely many grid times and then taking their mesh to zero. This proves (2). In particular the associated temporal atomic measures converge weakly in probability to \(c_d\,dt\) (the difference of endpoint or rounding conventions contributes at most \(O(\ell_n/n)\)).

## 5. Functional diffusion limit and weighted visits

Work with linearly interpolated rescaled processes; the discrepancy from their step-function versions is at most \(C/\sqrt n\) for the path and \(O(\ell_n/n)\) for the visit count. Decompose at lattice times
\[
 Y^n_t=M^n_t+D^n_t,\qquad
 M^n_{k/n}=n^{-1/2}\sum_{j<k}(\Delta X_j-\kappa_n I_j b(X_j/\sqrt n)),
 \quad
 D^n_{k/n}=\lambda\frac{\ell_n}{n}\sum_{j<k}I_jb(X_j/\sqrt n).
\]
The martingale increments are bounded by \(C/\sqrt n\) and the exact conditional covariance matrix is
\[
 \frac1n\Bigl(d^{-1}I_d-\kappa_n^2 I_j
           b(X_j/\sqrt n)b(X_j/\sqrt n)^{\mathsf T}\Bigr).
\]
Indeed the probabilities of the positive and negative steps along any coordinate sum to \(1/d\), and the conditional mean is the stated excitation. The predictable quadratic variation of \(M^n\) converges uniformly to \(t I_d/d\), with deterministic error \(O_T(\kappa_n^2+1/n)\). Thus the martingales are tight with continuous limits (equivalently by the bounded-jump martingale tightness criterion) and have uniformly bounded fourth moments at fixed finite times, by standard martingale moment inequalities or Azuma on each coordinate. Moreover for times \(u\le t\),
\[
 |D^n_t-D^n_u|\le \lambda B_0(A^n(t)-A^n(u))+O(\ell_n/n)
\]
with the harmless interpolation adjustment. By (2), the sequence of drift paths is tight with continuous limits of Lipschitz constant at most \(\lambda B_0 c_d\). This proves joint tightness of \((Y^n,M^n,D^n,A^n)\).

Consider any subsequential joint law limit \((Y,M,D,A)\). We have \(Y=M+D\), \(A(t)=c_dt\) and \(D(0)=0\). The limiting \(M\) is Brownian with covariance \(I_d/d\) relative to the filtration generated by the full limiting paths up to time \(t\), not merely Brownian in its own filtration. To verify this, test the discrete martingale identity against bounded continuous functions of finitely many joint past path evaluations, and pass to the limit using the fourth moment bound. Apply the same test to the product-coordinate martingales after subtracting their predictable brackets. This gives the joint-filtration martingale and bracket identities in the limit; extend bounded continuous cylinder tests to bounded past-measurable tests by the monotone class theorem. Lévy's characterization yields the claimed Brownian property. Evaluation times may be rounded down for the discrete identities; the interpolation errors vanish. Right-continuous completion of the filtration preserves the continuous martingale property.

The limiting Lipschitz drift path has a bounded progressively measurable derivative \(v_t\) almost everywhere in time, with \(|v_t|\le\lambda B_0c_d\). One explicit version is the limit, when it exists, of its backward difference quotients, with value zero otherwise; these quotients are adapted continuous functions of time away from zero, and the resulting derivative can be chosen progressively measurable. Therefore \(Y=M+\int_0^\cdot v_u\,du\). On every finite interval, boundedness of \(v\) allows Girsanov's theorem to remove this drift under an equivalent probability measure (the exponential integrability condition holds automatically). Under that measure \(Y\) is Brownian scaled by \(d^{-1/2}\). Hence almost surely \(Y\) spends zero Lebesgue time in any fixed spatial Lebesgue-null set, by Fubini and Brownian densities. This property also holds under the original limit law, by equivalence. In particular it holds for the closed discontinuity set allowed for \(b\).

We can now identify \(D\). Use a Skorokhod representation of the converging subsequence of continuous path interpolations, so \(Y^n\to Y\) uniformly almost surely and the temporal first-visit measures
\(\mu_n=(\ell_n/n)\sum_{j<nT}I_j\delta_{j/n}\) converge weakly almost surely to \(c_d\,du\). Fix a realization with these properties and with \(Y\) having zero time in the closed exceptional set \(H\) of \(b\). For \(\varepsilon>0\), on the compact image of the path enlarged by a bounded fixed neighbourhood and restricted to distance at least \(\varepsilon\) from \(H\), \(b\) is uniformly continuous. On times with \(\operatorname{dist}(Y_u,H)>2\varepsilon\), the integrands \(b(Y^n_u)\) converge uniformly to \(b(Y_u)\). For the complementary closed set of times \(F_\varepsilon=\{u:\operatorname{dist}(Y_u,H)\le2\varepsilon\}\), the upper limit of \(\mu_n(F_\varepsilon)\) is at most \(c_d|F_\varepsilon|\) by Portmanteau. This tends to zero as \(\varepsilon\downarrow0\). Consequently the integrals of the difference \(b(Y^n_u)-b(Y_u)\) against the atomic measures tend to zero. The fixed bounded function \(b(Y_u)\mathbf1_{[0,t]}(u)\) is continuous as a function of \(u\) except on a set of Lebesgue measure zero (including the time endpoint \(t\)), so its integrals against \(\mu_n\) converge to \(c_d\int_0^t b(Y_u)\,du\) by weak convergence of measures. This also holds with empty \(H\) by direct uniform continuity. Evaluating interpolated \(Y^n\) at the atoms \(j/n\) gives the original exact lattice values.

It follows at every fixed \(t\), and then simultaneously on a countable dense set and by continuity, that
\[
 D_t=\lambda c_d\int_0^t b(Y_u)\,du .
\]
Therefore any subsequential limit solves (3). For bounded Borel drift and constant nondegenerate covariance, weak uniqueness for this SDE follows by the standard Girsanov argument: on finite time horizons the inverse density removes the bounded drift, giving Brownian law; reversing it expresses the solution path law uniquely by the stochastic exponential computed under Brownian reference law with the deterministic bounded Borel function of position as integrand. Boundedness ensures both exponentials are true martingales. In particular this gives existence (also already obtained by tightness) and weak uniqueness even for the discontinuous central radial field at the origin. Thus all subsequential limits coincide, proving (3). The same integral argument for any bounded continuous test function \(F\), together with the uniform bound by its norm times increments of \(A^n\) and continuity of the limit, proves the joint process assertion (4).

## 6. Exact central diffusion equilibrium

For \(b(y)=-y/|y|\) away from zero and \(b(0)=0\), rotational invariance follows from weak uniqueness for (3) and the rotationally equivariant drift and noise. With \(\lambda>0\), write \(c=\lambda c_d>0\). Under its law, on any finite horizon the process is equivalent to scaled Brownian motion by bounded-drift Girsanov, so for \(d\ge2\) its path after any positive time never hits the origin (the origin is polar for Brownian motion started away from it). Applying Itô's formula away from zero (localize at radius \(\varepsilon\) and then let \(\varepsilon\downarrow0\)), the radial coordinate on positive times has generator
\[
 \frac1{2d}\frac{d^2}{dr^2}
       +\left(\frac{d-1}{2dr}-c\right)\frac d{dr},
 \qquad r\in(0,\infty).
\]
Its scale density is proportional to \(r^{-(d-1)}e^{2dcr}\), and its speed density to \(r^{d-1}e^{-2dcr}\). Both endpoints are inaccessible from the interior (at zero this also follows from the Brownian absolute-continuity argument; at infinity the original bounded drift and Brownian paths are nonexplosive). The total speed measure is finite, so the standard one-dimensional scale-speed recurrence and invariant-law theorem gives positive recurrence and convergence of the radial distribution from any interior start to its unique invariant distribution, obtained by normalizing that speed density. Applying this at any positive time after the origin start and integrating the conditional radial laws gives the same convergence from the origin. The invariant radial density is the Gamma density with shape \(d\), rate \(2dc\). At each positive time the angular distribution conditional on radius is uniform by rotational invariance. Hence the unique rotationally invariant equilibrium law and the limit from the origin have spatial density (5). Equivalently its invariant density can be checked by weak integration by parts against the gradient drift, since \(\nabla e^{-2dc|y|}=-2dc(y/|y|)e^{-2dc|y|}\) almost everywhere.

## 7. Scope and historical credit

The source [1], Section 1 and Theorem 1.1, proves the deterministic norm-ball shape and uniform cone local-time asymptotic for a fixed nonzero inward excitation. We study the distinct triangular weak regime \(\kappa_n\to0\) on diffusive time and length scales; the normalized first-departure time measure and the exact logarithmic planar coefficient produce a stochastic diffusion crossover. Neither their fixed-strength theorem nor the phenomena of fixed arbitrarily large observation time at fixed \(\kappa\) are inferred from (3).

The simple-walk range asymptotic and Green function methods are classical [2]. Benjamini–Wilson [3] introduced the standard once-excited walk with first-site drift in a fixed direction, and speed/differentiability work on that model includes [4]. One-dimensional excited-Brownian scaling limits for local-time dependent cookie stacks [5] are likewise antecedents to the broader theme, not the spatial first-departure weak law proved here. The present proof uses conditional short-window likelihood comparison and a direct Green-gradient range inversion; no assertion of global contiguity in the planar logarithmic regime is made. A uniform LLN for the microscopic new-departure count (2) is part of the result, not an assumed mixing hypothesis. Brownian Girsanov and standard one-dimensional stationary diffusion formulas are credited as standard tools.

No claim is made for unbounded excitation profiles, a drift with a non-null discontinuity set, multiple cookies, \(d=1\), or any uniformity as the macroscopic horizon tends to infinity simultaneously with \(n\).

## References

[1] A. Bou-Rabee, T.-M. Nguyen, Y. Peres and A. Singh, *Limit shapes for centrally excited walks*, arXiv:2610.10162v2 (2026), §1, Theorem 1.1. https://arxiv.org/abs/2610.10162v2

[2] A. Dvoretzky and P. Erdős, *Some problems on random walk in space*, Proceedings of the Second Berkeley Symposium on Mathematical Statistics and Probability (1951), 353–367.

[3] I. Benjamini and D. B. Wilson, *Excited random walk*, Electron. Commun. Probab. 8 (2003), 86–92. https://arxiv.org/abs/math/0302271

[4] C. D. Pham, *Some results on regularity and monotonicity of the speed for excited random walks in low dimensions*, Stochastic Process. Appl. 129 (2019), 2286–2319. https://arxiv.org/abs/1501.04499

[5] O. Raimond and B. Schapira, *Excited Brownian motions as limits of excited random walks*, Probab. Theory Related Fields 154 (2012), 875–909.
