# Erdős–Taylor thick-point stability under arbitrary weak planar cookie profiles

Blake Stone — January 1, 2027

## Abstract

For a planar nearest-neighbour walk with arbitrary triangular decreasing cookie weights at the weak strength identified in [1], the exact leading favourite-site local time, multifractal thick-point exponent, and logarithmic radial location of near-favourite sites are unchanged from ordinary simple random walk. The result uses the arbitrary-past conditional local-time bootstrap of [1] for the upper bound and a single almost-unperturbed block for transfer of the classical Dembo–Peres–Rosen–Zeitouni lower bound. The weak walk need not be globally contiguous to simple random walk. No convergence of the normalized cookie-profile functions is required.

## 1. Statement

Consider dimension two and the model of [1, §1]. For each \(n\), let \(1=w_{n,1}\ge w_{n,2}\ge\cdots\ge0\), and let \(F_n\) be its cumulative strength, linearly interpolated from \(F_n(m)=\sum_{j=1}^m w_{n,j}\) with \(F_n(0)=0\). For \(L=\log n\), put
\[
 \kappa_n=\lambda L/(\sqrt n F_n(L)),\qquad \lambda\ge0.
\]
Let \(b:\mathbb R^2\to\mathbb R^2\) be bounded Borel, and use the conditional transitions
\[
 \mathbb P(X_{j+1}=X_j\pm e_i\mid\mathcal F_j)
 =\frac14\pm\frac{\kappa_n}{2}w_{n,V_j}b_i(X_j/\sqrt n),
 \quad V_j=\#\{i\le j:X_i=X_j\}.
\]
As \(F_n(L)\ge1\), these probabilities are valid for all sufficiently large \(n\). Unlike the functional diffusion limit of [1], this theorem neither needs continuity of \(b\) outside a null set nor convergence of the normalized cookie profiles.

Fix \(T>0\) and \(k=\lfloor nT\rfloor\). Write
\[
 \ell_k(x)=\#\{0\le j<k:X_j=x\},\qquad
 M_n=\max_x\ell_k(x),\qquad
 N_n(a)=\#\{x:\ell_k(x)\ge a(\log n)^2\}.
\]
These counts are departure counts; replacing them with positions visited through time \(k\) changes each local time by at most one.

**Theorem.** For every such triangular family:

1. For every fixed \(q>0\), \(M_n/(\log n)^2\to1/\pi\) in \(L^q\) (in the sense of \(q\)-th mean absolute error).
2. For every \(0<a<1/\pi\),
\[
 \frac{\log(1+N_n(a))}{\log n}\to1-\pi a
 \quad\text{in probability},\qquad
 \frac{\log\mathbb E N_n(a)}{\log n}\to1-\pi a.             \tag{1}
\]
For \(a=1/\pi\) the first expression with \(1+N_n(a)\) tends to \(0\) in probability; existence of a site exactly at that threshold is not asserted. For \(a>1/\pi\), \(N_n(a)=0\) with probability tending to one.
3. If \(x_n\) is any random lattice site with \(\ell_k(x_n)/M_n\to1\) in probability, then
\[
        \frac{\log(1+|x_n|)}{\log n}\to\frac12
        \quad\text{in probability}.                       \tag{2}
\]
In particular this holds for every choice of favourite site; the argument below is simultaneous over sites in a given near-maximal local-time band.

This is a stability extension of the ordinary simple-walk theorem [2, Theorem 1.1], not a new resolution of the already-solved Erdős–Taylor conjecture. It is not claimed that the conclusions hold for fixed positive excitation, or almost surely across a triangular sequence.

## 2. Uniform conditional local-time estimate and factorial moments

The proof of [1, §§2–3], valid for the bounded drift and all decreasing profiles just stated, gives the following quantitative fact. Let \(H_n\) be the supremum over all histories, all sites \(z\), and all future intervals of length at most \(nT+1\), of the conditional expected number of departures from \(z\) in that interval. The proof does not use the convergence of the normalized cookie profiles, or continuity of \(b\). Specifically, with \(L=\log n\), the uniform local block comparison bounds the future expected number of distinct sites by \(C_Tn/L\). The lazy truncated-Green gradient bound and near-/far-split concave cookie perspective then give
\[
 H_n\le L/\pi+o(L)+C_T\sqrt{\max(L,H_n)};
\]
hence \(H_n=O_T(L)\), and substituting again gives
\[
                   H_n\le L/\pi+o(L).                    \tag{3}
\]
All constants are uniform over the arbitrary histories and future intervals in question. Increase \(H_n\) if necessary to be at least \(1\); this does not change (3).

For any fixed site \(z\), arbitrary past and next interval of length \(h\le nT+1\), let \(U\) be the number of its departure visits to \(z\). Then for every integer \(r\ge1\),
\[
 \mathbb E\!\left[{U\choose r}\ \bigg|\ \text{past}\right]\le H_n^r.
                                                               \tag{4}
\]
This follows by induction on \(r\). Expand the binomial coefficient as the sum over strictly increasing visit indices \(j_1<\cdots<j_r\). For each first index \(j_1\), condition on the history at \(j_1+1\), which contains the indicator of the visit at \(j_1\); the remaining indices lie in that future interval, so their ordered sum has conditional expectation at most \(H_n^{r-1}\) by the inductive bound. Sum over the first index and apply the defining upper bound \(H_n\). The base case \(r=1\) is precisely that bound. The argument is valid conditional on all past visits, so it applies also at a first-hitting stopping time by decomposition into its discrete time values.

For fixed \(0<\delta<1\), take \(\theta=(1-\delta)/H_n\). Expanding \((1+\theta)^U\) in its finite binomial sum, taking expectations and using nonnegativity, (4) gives
\[
 \mathbb E[(1+\theta)^U\mid\text{past}]
       \le\sum_{r\ge0}(\theta H_n)^r=\delta^{-1}.
\]
Therefore, for fixed \(a>0\), uniformly in these pasts, sites, future intervals,
\[
 \mathbb P(U\ge aL^2\mid\text{past})
 \le \delta^{-1}(1+(1-\delta)/H_n)^{-aL^2}
 \le \delta^{-1} n^{-\pi a(1-\delta)+o(1)} .               \tag{5}
\]
In the last step (3) gives the needed lower bound on the logarithm of \(1+(1-\delta)/H_n\); if \(H_n\) is smaller it only improves the bound. Rounding a real threshold up to the next integer likewise only improves the inequality.

## 3. Upper thick-point bounds and maximum moments

For each fixed site \(x\), condition on its first departure time \(\tau_x\) if \(\tau_x<k\). Its entire local time \(\ell_k(x)\) then lies in the interval from \(\tau_x\) through \(k-1\), including the first departure itself. Applying (5) at that time gives
\[
 \mathbb P(\ell_k(x)\ge aL^2)
    \le \mathbb P(\tau_x<k)\,
             \delta^{-1} n^{-\pi a(1-\delta)+o(1)}.
\]
Summing over \(x\) and using \(\sum_x\mathbb P(\tau_x<k)=\mathbb E|D_k|\le k\), we get
\[
 \mathbb E N_n(a)\le (nT+1)\delta^{-1}
                            n^{-\pi a(1-\delta)+o(1)}.    \tag{6}
\]
The error in (5) is uniform, so this infinite sum is legitimate by Tonelli and the finite expected departure range.

Let \(a>1/\pi\), choose \(\delta>0\) sufficiently small, and use (6). Its right side tends to zero, proving the maximum upper bound and absence of such thick points. For \(0<a<1/\pi\), taking logarithms in (6), then \(\delta\downarrow0\), gives the upper expected-count exponent. Markov's inequality similarly bounds the probability of \(N_n(a)>n^{1-\pi a+\varepsilon}\) by a quantity tending to zero when \(\delta\) is chosen small depending on \(\varepsilon,a\). The same upper argument at \(a=1/\pi\), followed by \(\delta\downarrow0\), gives the assertion with \(\log(1+N_n(a))\), since it is always nonnegative.

For moment uniform integrability of the normalized maximum we use the unexpanded exponential bound from (5). With \(\delta=1/2\), by (3), for some \(c>0\) and all sufficiently large \(n\),
\(\log(1+(2H_n)^{-1})\ge c/L\).
For every \(u\ge0\) it follows that
\[
 \mathbb P(M_n/L^2\ge u)
   \le\min\{1,\,2(nT+1)e^{-c u L}\}.
\]
Once \(u\) exceeds a fixed constant \(C\), this is bounded by \(C_T e^{-(c/2)uL}\) and hence by a uniform exponential tail in \(u\) for all sufficiently large \(n\). This proves uniform integrability of every positive fixed power of \(M_n/L^2\). It applies also when \(\lambda=0\) and no drift is present.

## 4. Matching lower bounds by short-block transfer

The celebrated theorem of Dembo, Peres, Rosen and Zeitouni [2, Theorem 1.1 on printed p. 240, equations (1.2)–(1.4)] proves for ordinary planar simple random walk that its maximal local time divided by \((\log m)^2\) tends to \(1/\pi\) almost surely, and for every \(0<a<1/\pi\) its number of sites of local time at least \(a(\log m)^2\) has logarithmic exponent \(1-\pi a\) almost surely. These strong reference results are the only non-elementary thick-point lower-bound inputs.

Take \(m=\lfloor n/(\log n)^K\rfloor\), with \(K>8\) fixed. The first \(m\) increments of the actual weak walk have total variation distance \(o(1)\) from the independent simple-walk increments: as shown in [1, §2], the relative likelihood second-moment difference from one is \(O(\kappa_n^2m)\le C(\log n)^{2-K}\to0\). This comparison is valid for arbitrary bounded Borel \(b\) and all the profiles under consideration. Also \(m<k\) eventually and \(\log m/\log n\to1\). Therefore every reference event of probability tending to one involving the first \(m\) steps transfers to the actual walk on that first block.

For the maximum, its count by time \(k\) is at least the maximum of the counts in the first block. If \(a<1/\pi\), choose \(a'\) strictly between \(a\) and \(1/\pi\); eventually \(a'(\log m)^2\ge a(\log n)^2\). The reference maximum theorem then proves \(\mathbb P(M_n\ge aL^2)\to1\) by the short-block comparison. Combining with the upper bound gives \(M_n/L^2\to1/\pi\) in probability. The uniform power-tail bound of §3 upgrades this to the \(L^q\) statement for every fixed \(q>0\).

For \(0<a<1/\pi\) and any sufficiently small \(\varepsilon>0\), choose \(a<a'<1/\pi\) close enough to \(a\) that \(1-\pi a'\ge1-\pi a-\varepsilon/2\). As before \(a'(\log m)^2\ge a L^2\) eventually. The reference thick count at level \(a'\) is at least \(m^{1-\pi a'-\varepsilon/4}\) with probability tending to one. Every site counted in that reference event after transfer to the actual first block also belongs to the final thick set at level \(a\). As \(\log m/\log n\to1\), we obtain
\[
 \mathbb P(N_n(a)\ge n^{1-\pi a-\varepsilon})\to1 .
\]
This gives the lower probability exponent in (1) and also the lower expected-count exponent (multiply the threshold by its probability). Combine with (6) to get (1) exactly. Only strict subcritical \(a<1/\pi\) is needed for this lower transfer.

## 5. Radial location of near-favourite sites

We first show that the entire path up to time \(k\) is \(O_{\mathbb P}(\sqrt n)\) in maximum norm. This does not need convergence of the profiles. The normalized martingale part of the walk has uniformly bounded second moment on \(nT\) steps: its conditional vector covariance is bounded by the unperturbed covariance \(I_2/2\), divided by \(n\), and Doob's inequality gives a tight maximum norm.

The total variation of the normalized drift path is at most
\[
 \frac{B_0\kappa_n}{\sqrt n}\sum_{j<k} w_{n,V_j}
 =\frac{\lambda B_0 L}{nF_n(L)}\sum_{x\in D_k} F_n(\ell_k(x)).
\]
By the same concave perspective inequality as in [1, §3], this is at most \(\lambda B_0 L D_k^{\#} F_n(k/D_k^{\#})/(nF_n(L))\), where \(D_k^{\#}=|D_k|\). From the short-block range upper bound [1, §2], \(D_k^{\#}=O_{\mathbb P}(n/L)\) (in fact its normalized count converges to \(\pi T\), but the upper bound suffices). On \(D_k^{\#}\le C n/L\), the monotonicity of the perspective and the bound \(F_n(cL)\le\max(1,c)F_n(L)\) show that the variation is bounded by a constant depending on \(C,T,\lambda,B_0\). Thus the drift contribution has tight maximum norm as well. We have shown
\[
 \max_{0\le j\le k}|X_j|/\sqrt n=O_{\mathbb P}(1).         \tag{7}
\]

For \(0<\varepsilon<1/2\), choose \(a<1/\pi\) sufficiently close to \(1/\pi\) that \(\pi a>1-2\varepsilon\). There are at most \(C n^{1-2\varepsilon}\) lattice sites with \(|x|\le n^{1/2-\varepsilon}\). The fixed-site conditional first-departure bound after (5), with its visit probability bounded above by one, gives
\[
 \mathbb P\{\exists |x|\le n^{1/2-\varepsilon}:\ell_k(x)\ge aL^2\}
       \le C\delta^{-1}n^{1-2\varepsilon-\pi a(1-\delta)+o(1)}
       \longrightarrow0
\]
by choosing \(\delta>0\) small enough. Now if \(\ell_k(x_n)/M_n\to1\) in probability, the maximum convergence already proved implies \(\mathbb P(\ell_k(x_n)\ge aL^2)\to1\) for this strict \(a<1/\pi\). The preceding uniform lower radius bound excludes \(|x_n|\le n^{1/2-\varepsilon}\) with probability tending to one. The entire path bound (7) excludes \(|x_n|>n^{1/2+\varepsilon}\) with probability tending to one as soon as \(x_n\) is in the visited range, which holds on the same near-maximal event. Taking logarithms, including \(1+\) to cover the origin on the vanishing exceptional event, proves (2). As the no-thick-site event inside the smaller radius is uniform over sites, this argument covers arbitrary choices of near-favourite sites.

## References and scope

[1] B. Stone, *Universal planar weak-cookie profiles: exact range and local-time histograms, sharp drift constants and logarithmic critical windows*, January 1, 2027, accompanying paper, §§2–3 (conditional block likelihood and uniform subsequent local-time bootstrap). Its diffusion and normalized-profile limit assumptions are not needed for the upper bootstrap used here. https://github.com/blakestone-x/math/blob/5169cbedad4f85bf83a2808934ba9c4c3ec1930a/Probability/BouRabeeNguyenPeresSingh-WeakSpatialExcitation-ExactPlanarLogarithmicCrossover-DiffusionLimit-20270101/WeakCookieProfiles-ExactPlanarHistogram-UniversalDriftPhase-CriticalWindows/paper.md

[2] A. Dembo, Y. Peres, J. Rosen and O. Zeitouni, *Thick points for planar Brownian motion and the Erdős–Taylor conjecture on random walk*, Acta Math. 186 (2001), 239–270; Theorem 1.1, printed p. 240. https://www.math.csi.cuny.edu/~rosen/64-erdos-taylor.pdf

[3] P. Erdős and S. J. Taylor, *Some problems concerning the structure of random walk paths*, Acta Math. Acad. Sci. Hungar. 11 (1960), 137–162.

[4] A. Bou-Rabee, T.-M. Nguyen, Y. Peres and A. Singh, *Limit shapes for centrally excited walks*, arXiv:2610.10162v2 (2026). https://arxiv.org/abs/2610.10162v2

The maximum and thick-site exponents for ordinary simple walk in [2] explicitly precede this result. Our contribution is their stability, including near-favourite radial location, for path-dependent triangular weak excitation with arbitrary decreasing cookie profiles. The conditional upper-tail estimate is proved without a global simple-walk likelihood bound. All convergence in this note is in probability or the stated moment sense along a triangular family; no almost-sure coupling over that family or claim at fixed \(\kappa>0\) is made.
