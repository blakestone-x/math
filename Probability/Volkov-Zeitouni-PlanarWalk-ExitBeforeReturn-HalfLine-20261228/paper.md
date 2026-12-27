# Volkov–Zeitouni planar half-line exit-before-return conjecture: exact second constant and universal connected-target limits

Two independent internal mathematical/source audits passed ([A](audit-a.md), [B](audit-b.md)); the original leading-order conjecture is prior-derived, priority for extensions provisional. Primary source Stanislav Volkov, *A note on the simple random walk on Z²: Probability of exiting sequences of sets*, Statist. Probab. Lett. 76 (2006), 891–897, DOI 10.1016/j.spl.2005.10.020. Publisher https://www.sciencedirect.com/science/article/pii/S0167715205004050 ; full published author archive https://lucris.lub.lu.se/ws/portalfiles/portal/4739529/4588687.pdf#page=8 . Final printed p.897 explicitly defines \(V_L=\mathbb Z^2\setminus\{(x_1,0):x_1<-L\}\), asks for the asymptotic probability \(q_0[V_L]\) of leaving \(V_L\) before the first positive return to zero, gives lower/upper scaled bounds \(\pi/4,\pi/2\), and attributes the conjectured correct limit \(\pi/2\) to discussion with Ofer Zeitouni. This is the exact source target, distinct from the source's established strip and half-plane results.

## 1. Results and precise scope

Let \(S\) be nearest-neighbor simple random walk on \(\mathbb Z^2\) started at zero, \(T_A=\inf\{n\ge1:S_n\in A\}\), \(T_0^+=\inf\{n\ge1:S_n=0\}\), and \(q(A)=P_0(T_A<T_0^+)\), for any nonempty target \(A\) avoiding zero. Let \(\gamma\) denote Euler's constant.

**Theorem A (source half-line, sharp reciprocal constant).** For \(A_L=\{(j,0):j<-L\}\),
\[
 q(A_L)^{-1}=\frac2\pi\left(\log L+\gamma+\frac72\log 2+o(1)\right).
\]
In particular \(q_0[V_L]\log L\to\pi/2\), the precise Volkov–Zeitouni conjecture. Moreover the scaled hit distance \(|S_{T_{A_L}}|/L\), under the law conditioned on \(T_{A_L}<T_0^+\), converges in distribution to \(1+C^2\), where \(C\) has the standard Cauchy distribution; all fixed positive logarithmic moments converge. The conditional and unconditional hit-location laws are in fact identical for every \(L\).

**Theorem B (uniform first-order for connected or radially dense targets).** Let \(A\) be any nonempty unbounded nearest-neighbor-connected target with \(r=\operatorname{dist}(0,A)\ge1\). Uniformly over such targets,
\[
 q(A)^{-1}=\frac2\pi\log r+O(1).
\]
More generally connectivity can be replaced by the following radial condition with fixed positive integer \(\kappa\): for every integer \(j\ge\lceil r/\kappa\rceil\), the annulus \(\{j\kappa\le |z|<(j+1)\kappa\}\) contains an element of \(A\). The uniform \(O(1)\) then depends on \(\kappa\), not on the target. In both cases the exact representation is
\[
 q(A)^{-1}=\frac2\pi\left[\log r+\gamma+\frac32\log2+
  E_0\log\frac{|S_{T_A}|}{r}\right]+O(r^{-2}), \tag{1}
\]
where the nonnegative expectation is uniformly bounded. No assertion is made for arbitrary sparse targets without radial control.

**Theorem C (connected-target shape-dependent second constant).** Let \(A_L\) be any unbounded nearest-neighbor-connected sequence for which the closed sets \(L^{-1}A_L\) converge locally in distance functions to a nonempty closed set \(K\subset\mathbb R^2\), and \(0<\operatorname{dist}(0,K)<\infty\). Explicitly \(d(z,L^{-1}A_L)\to d(z,K)\) uniformly on every compact set. Let \(B\) be planar Brownian motion started at zero, with either standard covariance or the isotropic simple-walk covariance (the spatial hitting law is the same), and \(\tau_K=\inf\{t\ge0:B_t\in K\}\). Then \(\tau_K<\infty\) almost surely and
\[
 q(A_L)^{-1}=\frac2\pi\left[\log L+\gamma+\frac32\log2+
 E_0\log|B_{\tau_K}|+o(1)\right]. \tag{2}
\]
The scaled discrete hit position converges to \(B_{\tau_K}\), and logarithmic radial moments converge, conditionally on a successful first excursion as well as unconditionally. No smoothness, local connectivity of K, or simple connectedness is assumed; the one essential lattice hypothesis is connectedness of each \(A_L\) (used for radial control around moving starting points).

## 2. Imported estimates, exact potential normalization, and renewal identity

We use the direct primary Beurling result of G. Lawler and V. Limic, *The Beurling estimate for a class of random walks*, arXiv:math/0403309v1, Theorem 1 p.3 (printed p.2), https://arxiv.org/pdf/math/0403309#page=3 ; published Electronic J. Probability 9 (2004). It extends Kesten's discrete estimate and already applies to a radially \((1/\kappa)\)-dense set \(D\), defined by containing at least one lattice point in each annulus \([j\kappa,(j+1)\kappa)\) about zero for every nonnegative integer \(j\). With \(\tau_s=\inf\{n\ge0:|S_n|\ge s\}\), and \(D[k,n]=D\cap\{k\le|z|<n\}\), their statement is
\[
 P_0(\tau_{2n}<T_{D[k,n]})\le C_\kappa\sqrt{k/n},\qquad 0<k<n. \tag{3}
\]
We only need the bounded-step simple-walk case. If \(A\) satisfies the radial condition of Theorem B beyond \(r\), augment it at inner radii by lattice points, choosing for instance points on the positive integer axis; the augmented set \(D\) is \((1/\kappa)\)-dense and coincides with \(A\) beyond \(k=\kappa\lceil r/\kappa\rceil\). For \(n>k\), the set \(D[k,n]\) is contained in \(A\), and hence
\[
 P_0(\tau_{2n}<T_A)\le C_\kappa\sqrt{k/n}.
\]
As \(k\le r+\kappa\), rescaling and enlarging constants for bounded ratios gives
\[
 P_0(\tau_s<T_A)\le C_\kappa\sqrt{r/s},\qquad s\ge 4(r+\kappa). \tag{4}
\]
A connected unbounded nearest-neighbor target satisfies this radial condition with \(\kappa=1\): choose a nearest point of \(A\), and paths within \(A\) to arbitrarily distant points. The sequence of radial distances changes by at most one per step, hence crosses every subsequent unit annulus [j,j+1). The same reasoning holds about any starting point \(z\notin A\) after translation of the whole lattice and target. In particular (4) is uniform for arbitrary starts with \(\operatorname{dist}(z,A)=r\) in the connected-target case.

For the precise discrete potential kernel \(a(0)=0\), \(a(x)=\sum_{n\ge0}[P_0(S_n=0)-P_0(S_n=x)]\), we use Lawler–Limic, *Random Walk: A Modern Introduction*, Proposition 4.4.2 (the sign of the discrete Laplacian) and Theorem 4.4.4 (the normalization and uniform error), https://www.math.uchicago.edu/~lawler/srwbook.pdf#page=88. They give
\[
 (P-I)a(x)=1_{\{x=0\}}, \qquad
 a(x)=\frac2\pi\left(\log|x|+\gamma+\frac32\log2\right)+O(|x|^{-2}). \tag{5}
\]
Here \(P\) is the transition operator. These are classical ingredients, not new results.

Recurrence and irreducibility imply every nonempty target is hit almost surely. The killed Green function counting visits to zero before \(T_A\), including the visit at time zero, has expectation
\[
 G_A(0,0)=E_0\sum_{n<T_A}1_{\{S_n=0\}}=\frac1{q(A)}. \tag{6}
\]
Indeed the strong Markov property at successive positive returns gives a geometric number of excursions up to the first which hits \(A\) before returning. Its success probability \(q(A)>0\), since at least one target point is accessible by a finite nearest-neighbor path avoiding a return to zero. Likewise, for any bounded Borel function \(f\) on the lattice,
\[
 E_0 f(S_{T_A})=q(A)E_0[f(S_{T_A})\mid T_A<T_0^+]+(1-q(A))E_0 f(S_{T_A}),
\]
by separating the first excursion and restarting on failure. Thus its conditional terminal location law on the successful *first* excursion is exactly the eventual hit law without conditioning.

## 3. Exact potential representation on unbounded targets

By (5), \(a(S_m)-\sum_{j<m}1_{\{S_j=0\}}\) is a martingale. Stop at \(T_A\wedge\tau_R\). This is bounded in position by \(R+1\), and \(\tau_R\) has finite mean for simple random walk (e.g. the martingale \(|S_m|^2-m\) stopped first at \(\tau_R\wedge m\) gives \(E(\tau_R\wedge m)\le(R+1)^2\)). Bounded-time optional stopping followed by dominated/monotone convergence gives
\[
 E_0 a(S_{T_A\wedge\tau_R})=E_0\sum_{j<T_A\wedge\tau_R}1_{\{S_j=0\}}.
\]
As \(R\to\infty\), the right side increases to (6). On \(\tau_R<T_A\), the absolute potential at the exit is \(O(\log R)\) by (5), and (4) makes its expected contribution vanish. On \(T_A\le\tau_R\), the potential at the terminal point converges in expectation to \(E_0a(S_{T_A})\): the tail bound (4) controls \(|S_{T_A}|\), because \(|S_{T_A}|>R+1\) forces \(\tau_R<T_A\), and hence \(\log(|S_{T_A}|/r)\) has a uniformly bounded positive exponential moment of any fixed order strictly less than \(1/2\). In particular the logarithmic expectation is uniformly finite and (5) implies absolute integrability. The increasing truncation indicators \(1_{\{T_A\le\tau_R\}}\) tend to one almost surely, since each hit path is finite. This proves
\[
 q(A)^{-1}=E_0 a(S_{T_A}). \tag{7}
\]
Applying (5) at all terminal points, whose norms are at least \(r\), gives exactly (1), with error bounded by a constant times \(r^{-2}\). The uniformly bounded logarithmic overshoot expectation just established proves Theorem B. The key link is (7), not a direct claim of new Beurling or potential estimates.

## 4. Hit-position convergence for connected approximating targets

Write \(r_L=d(0,A_L)\). The distance-function hypothesis yields \(r_L/L\to r_*:=d(0,K)>0\). Let \(W_L(t)\) be the polygonal interpolation of \(S_{\lfloor L^2t\rfloor}/L\) (rescale integer time linearly between mesh points). Donsker's invariance principle gives weak convergence in continuous paths on compact time intervals to Brownian motion with covariance \(I_2/2\) per unit time. Work on a Skorokhod representation with almost-sure uniform convergence on every compact time interval. The exact marginal law of each walk remains that of simple random walk; we will only use the Markov property at stopping times measurable in its own path filtration.

First Brownian motion hits \(K\) almost surely. Indeed, for a fixed sufficiently large \(R\), on the event that Brownian motion reaches radius \(R\) at a time strictly before \(\tau_K\), its compact path segment up to that time has strictly positive distance from \(K\): a disjoint compact set and a closed set have positive distance. Uniform convergence of both the paths and the target distance functions on bounded sets then implies that for all sufficiently large \(L\), the discrete walk reaches radius \(RL/2\) before hitting \(A_L\). Thus by Fatou and (4),
\[
 P(\text{Brownian reaches radius }R\text{ before }\tau_K)
 \le\liminf_L P(\tau_{RL/2}<T_{A_L})\le C R^{-1/2}.
\]
Brownian motion is almost surely unbounded; the event of never hitting \(K\) is contained in every such radius-first event. Sending \(R\to\infty\) proves the assertion. In particular the Brownian target hit location is finite.

For a fixed \(\eta>0\), let \(\sigma_L^\eta=\inf\{m\ge0:d(S_m,A_L)\le\eta L\}\) be the first entry into the lattice target's \(\eta L\)-neighborhood. This is a finite stopping time, no later than \(T_{A_L}\). On the coupled Brownian path, as \(L\to\infty\) with \(\eta>0\) fixed, it occurs no later than a time \(o(1)\) after \(\tau_K\) in scaled units: at the integer time closest to \(L^2\tau_K\), the scaled walk is arbitrarily close to \(B_{\tau_K}\), whose distance to \(K\) is zero, so its distance to \(L^{-1}A_L\) is less than \(\eta\) eventually. The use of the closest integer time here is only a path comparison, not a Markov stopping time.

Conversely for any \(\varepsilon>0\), if the Brownian path is considered up to time \((\tau_K-\varepsilon)_+\), it is disjoint from \(K\) and has a positive minimum distance there (at time zero this distance is positive as well). On paths with \(\tau_K\ge\varepsilon\), for all sufficiently small \(\eta\) and then all sufficiently large \(L\), the stopped-neighborhood time cannot be below \(\tau_K-\varepsilon\), by uniform convergence on that compact time interval. This yields the iterated probability limit
\[
 \lim_{\eta\downarrow0}\limsup_{L\to\infty}
 P\bigl(|L^{-2}\sigma_L^\eta-\tau_K|>\varepsilon\bigr)=0.
\]
To justify the order rigorously, restrict to \(\tau_K\le T\) for deterministic \(T\) with arbitrarily high probability, and to Brownian paths with that positive minimum distance exceeding \(2\eta\); the excluded probability tends to zero as \(\eta\downarrow0\). The same path convergence and Brownian uniform continuity up to \(T+1\) give, for every \(\varepsilon>0\),
\[
 \lim_{\eta\downarrow0}\limsup_L
 P\left(\left|L^{-1}S_{\sigma_L^\eta}-B_{\tau_K}\right|>\varepsilon\right)=0. \tag{8}
\]

It remains to control the movement between \(\sigma_L^\eta\) and the true hit, without assuming a regular boundary or a crossing property of \(K\). If \(\sigma_L^\eta=T_{A_L}\) there is nothing to prove. Otherwise its starting point is within distance \(\eta L\) of \(A_L\), and \(A_L\) remains connected and unbounded about this point. By the translated estimate (4) and the strong Markov property at the walk stopping time \(\sigma_L^\eta\), for fixed \(\varepsilon>0\) and sufficiently small \(\eta\) relative to \(\varepsilon\),
\[
 P\left(\sup_{\sigma_L^\eta\le m\le T_{A_L}}|S_m-S_{\sigma_L^\eta}|>\varepsilon L\right)
 \le C\sqrt{\eta/\varepsilon}
\]
for all sufficiently large \(L\). Indeed movement exceeding \(\varepsilon L\) before or at the hit requires exiting a ball of radius \(\varepsilon L-1\) strictly before the hit, and the distance from the starting point to the target is at most \(\eta L\), at least one if not already in the target. The bound on these walk-only events holds also in the Skorokhod representation. Combining with (8) and letting \(\eta\downarrow0\) shows
\[
 L^{-1}S_{T_{A_L}}\ \Longrightarrow\ B_{\tau_K}. \tag{9}
\]

By (4) and \(r_L/L\to r_*>0\), the random variables \(\log|S_{T_{A_L}}/L|\) have a uniform bounded lower side and uniformly exponentially decaying upper tails. Thus every fixed positive power of their absolute values is uniformly integrable. The continuous mapping theorem applied to (9) (the terminal norms are bounded below by \(r_L/L\)) gives convergence in expectation of the logarithms, as well as convergence of every fixed absolute logarithmic moment. In particular \(E_0|\log|B_{\tau_K}||<\infty\). Substituting into (7) and (5) yields (2). The renewal identity of §2 transfers (9) and its moments to the law conditional on a successful first excursion. This proves Theorem C without requiring simple connectivity or smooth boundary.

## 5. Exact source half-line constant

For the target in Theorem A, its lattice distance is \(\lfloor L\rfloor+1\); its rescaled closed sets converge in distance functions to \(K=(-\infty,-1]\) on the real line. They are connected and unbounded, so Theorem C applies. In the slit domain \(D=\mathbb C\setminus K\) the conformal map \(w=\sqrt{1+z}\) (principal square-root branch) maps \(D\) onto the right half-plane, carrying zero to one. Brownian conformal invariance of harmonic measure sends the first hit of the slit to the first hit of the imaginary axis by Brownian motion started at 1. The latter has boundary coordinate \(\mathsf i C\) where \(C\) is standard Cauchy (Poisson kernel \(1/[\pi(1+y^2)]\)). Pulling back by \(z=w^2-1\), the real hit location is \(-1-C^2\), with distance \(1+C^2\). Therefore
\[
 E\log|B_{\tau_K}|
 =\frac2\pi\int_0^\infty\frac{\log(1+y^2)}{1+y^2}\,dy
 =-\frac4\pi\int_0^{\pi/2}\log\cos\theta\,d\theta
 =2\log2.
\]
The final identity follows by the standard double-angle argument: \(\int_0^{\pi/2}\log\cos=\int_0^{\pi/2}\log\sin=I\); then \(2I=\int_0^{\pi/2}\log(\frac12\sin2\theta)\,d\theta=-(\pi/2)\log2+I\), so \(I=-(\pi/2)\log2\). Applying (2) yields \(\gamma+\frac32\log2+2\log2=\gamma+\frac72\log2\) in the reciprocal. This proves the exact stronger expansion and hence the proposed source first-order limit.

## 6. Priority and attribution

Important direct prior: Kôhei Uchiyama, *The hitting distributions of a half real line for two-dimensional random walks*, Ark. Mat. 48 (2010), 371–393, DOI 10.1007/s11512-009-0096-2, Theorem 1.1 and introduction, https://projecteuclid.org/journals/arkiv-for-matematik/volume-48/issue-2/The-hitting-distributions-of-a-half-real-line-fortwo-dimensional/10.1007/s11512-009-0096-2.pdf ; related erratum Ark. Mat. 50 (2012), 199–200, correcting the negative-start branch. That work supplies much finer half-line hitting location asymptotics and explicitly discusses the Brownian scaling approximation. Thus the half-line hit-location law is not claimed new, and the first-order source result/second reciprocal term is best treated as a prior-derived consequence of standard potential theory plus hit-distribution control unless a more detailed priority review shows otherwise. Lawler–Limic (2004) Beurling already gives the essential radial density bound, and their textbook supplies the exact potential kernel. The renewal and martingale identities are classical. The present connected-set statement is a uniform direct reduction of logarithmic hitting probabilities to continuum harmonic measure, supported by a careful no-boundary-regularity hit-location convergence argument. Related discrete harmonic measure conformal convergence literature may already imply the result; no universal priority claim is made. The exact quantitative first-order/ray constant and broader shape-limit formulation are the mathematical contributions of this candidate note.

Current focused indexed source searches for the precise Volkov–Zeitouni question and DOI, half-line exit-before-return constant, and aiXiv terms surfaced the original paper, Uchiyama hitting-location work, and Beurling/potential theory, but no explicitly matching reciprocal expansion or full connected-target statement. Live user repo DOI query returned no matches; broad Volkov/half-line queries returned unrelated reinforcement work. Further direct registry and independent priority review remain necessary before outward novelty claims. The source conjecture is explicitly old and exact, but the proof leverages classical and contemporary priors. No separate count for the shape extension beyond the source program.

