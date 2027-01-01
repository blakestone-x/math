# Exact exponential-pool spectral and covariance phases for Gaussian bandits with a shared random factor

Blake Stone — January 1, 2027

## Abstract

A Gaussian action pool with a shared Gaussian component has the same one-action marginals as an independent pool. Nevertheless its achievable macroscopic covariance changes sharply when the number of actions grows exponentially with dimension. We determine the exact rate function governing both radial policies and arbitrary directional policies. For a fixed shared-variance fraction \(0\leq\rho<1\), the rate at target squared radius or covariance eigenvalue \(r>0\) is
\[
 I_\rho(r)=\frac{u-1-\log u}{2}
          +\frac{\rho(u-1)^2}{2(1-\rho)},
 \qquad r=(1-\rho)u+\rho u^2,\quad u>0.
\]
For \(\log K_d/d\to\kappa>0\), the exact radial-policy spectral limits are the compound Marchenko–Pastur laws whose weight distributions are supported on \(I_\rho\leq\kappa\). For arbitrary policies, the attainable compactly supported population second-moment spectral laws are instead precisely those with mean rate at most \(\kappa\). This latter result includes a full Gaussian joint-distribution realization: even if the common factor is hidden, it can be estimated from a reserved subset of the pool without losing the \(\sqrt d\)-scale critical selection window. We prove the exact Gaussian joint total-variation crossover in that window. The population second-moment result is not a characterization of the empirical eigenvalue distribution for arbitrary directional policies.

## 1. Model and scope

Let \(d\to\infty\), \(n=n_d\), \(n/d\to\gamma\in(0,\infty)\), and let \(K=K_d\) satisfy \(\log K/d\to\kappa>0\). In each round independently of the past take
\[
 W,Z_1,\ldots,Z_K\stackrel{\mathrm{iid}}{\sim}N(0,I_d),
 \quad Y_a=\sqrt\rho W+\sqrt v Z_a,\quad
 v=1-\rho.
\]
The policy sees the entire \(Y\)-pool, chooses an index causally and may randomize, use all earlier orientations and rewards, or choose a current radial rule. The shared \(W\) need not be revealed. The selected normalized column is \(X_t=Y_{A_t}/\sqrt d\), and
\[
 G_d=\sum_{t=1}^n X_tX_t^{\mathsf T}.
\]
A radial policy uses only the current list of candidate squared norms, the past, and a fresh independent seed to choose its index. Past data and policy seeds are independent of the fresh pool.

This is exactly the shared-factor example of the dependent-pool Definition 5.16 and Theorem 5.17 of Manikantan and Bhattacharjee [1], in their normalization. Their empirical-bulk universality result applies to \(\log K=o(d)\). Their one-arm domination and entropy bound apply also at exponential size, but depend only on the number of candidates and not the correlation. The independent radial and covariance exponential-pool theorem in [2] is the parent of the present paper. We use its uniform radial covariance lemma; it is not a general all-policy empirical spectrum theorem. The truncated rejection and domination arguments used below are instances of the generic approximate rejection sampling methods of Block and Polyanskiy [3]; our addition is the shared-factor spectral and covariance rate, the explicit Gaussian joint critical window, and the hidden-factor realization.

## 2. The shared-factor scalar rate

For \(s=\|W\|^2/d\) and any \(\theta<1/(2v)\),
\[
 {\cal L}_s(\theta)
 :=d^{-1}\log E[\exp(\theta\|Y_a\|^2)\mid W]
 =-\frac12\log(1-2v\theta)+\frac{\rho s\theta}{1-2v\theta}.
 \tag{1}
\]
For now \(0\leq\rho<1\). Let \(u=(1-2v\theta)^{-1}\). At \(s=1\), the derivative is \(v u+\rho u^2\). This increases strictly from zero to infinity as \(\theta\) moves over \((-\infty,1/(2v))\). Thus the Legendre transform
\[
 I_\rho(r)=\sup_{\theta<1/(2v)}\{\theta r-{\cal L}_1(\theta)\}
 \tag{2}
\]
has the unique optimizer obtained by \(r=v u+\rho u^2\), and substitution gives the formula of the abstract. It is smooth and strictly convex, tends to infinity at zero and infinity, and has its unique minimum zero at \(r=1\). In particular there are unique \(r_-<1<r_+\) with \(I_\rho(r_\pm)=\kappa\). The case \(\rho=0\) gives the ordinary central chi-square rate \((r-1-\log r)/2\).

Here and below the rate function is fixed at \(s=1\), not the unconditional one-candidate chi-square rate. Indeed, the common factor concentrates uniformly across \(O(d)\) rounds: for every \(\epsilon>0\),
\[
 P\{\max_{t\leq n}|\|W_t\|^2/d-1|>\epsilon\}\longrightarrow0,
 \tag{3}
\]
by the elementary chi-square Chernoff bound.

We record the conditional lower bound needed for attainability. Fix \(r>0\) and \(\delta,\eta>0\). There is \(\epsilon>0\) and, for sufficiently large \(d\), uniformly in \(|s-1|\leq\epsilon\),
\[
 P\{|\|Y_a\|^2/d-r|<\delta\mid W\}
 \geq \frac12 e^{-d(I_\rho(r)+\eta)}.
 \tag{4}
\]
To prove this, use the exponential tilt of (1) with the optimizer \(\theta=\theta(r)\) at \(s=1\). Its conditional law is
\[
 \widetilde Y\mid W\sim N(\sqrt\rho uW,vuI_d).
\]
The squared norm divided by \(d\) has tilt mean \(vu+\rho s u^2\) and variance
\[
 d^{-1}(2v^2u^2+4v\rho s u^3).
\]
Choose a smaller radius-window inside \((r-\delta,r+\delta)\) and then \(\epsilon\) so that its tilted probability is at least \(1/2\) and the inverse tilt on this window is at least \(e^{-d(I_\rho(r)+\eta)}\). This proves (4); for \(\theta=0\) the same argument applies.

For fixed \(a<r_-\), \(b>r_+\), the Chernoff bounds with optimizing \(\theta(a)<0,\theta(b)>0\), (1), (3), and the union bound give
\[
 P\{a\leq \|Y_{t,j}\|^2/d\leq b
        \ \text{for every }t\leq n,\ j\leq K\}\to1
 \tag{5}
\]
whenever \(a>0\); a nonpositive lower threshold is automatic. For points strictly inside \((r_-,r_+)\), choose \(\eta\) in (4) with \(I_\rho(r)+\eta<\kappa\). Conditional independence over candidates given the common factor gives a missing-window probability at most
\[
 \exp\{-K e^{-d(I_\rho(r)+\eta)}/2\}.
 \tag{6}
\]
Uniformity in (3) permits a union over any fixed finite collection of interior target windows and all \(n\) rounds. Equations (5) and (6) imply in particular convergence in probability of the minimum and maximum candidate squared norm in each round, uniformly over \(t\leq n\), to \(r_-\) and \(r_+\).

## 3. Exact radial empirical spectral limits

For a probability measure \(H\) supported on a positive compact interval, write \({\rm MP}_\gamma(H)\) for the limiting empirical law of
\[
 d^{-1} Z\,\operatorname{diag}(w_1,\ldots,w_n) Z^{\mathsf T},
 \quad Z_{ij}\stackrel{\mathrm{iid}}{\sim}N(0,1),
 \quad \frac1n\sum_j\delta_{w_j}\Rightarrow H.
\]
The convention includes the atom at zero when \(\gamma<1\). Its Stieltjes transform \(m(z)=\int(x-z)^{-1}\,d{\rm MP}_\gamma(H)(x)\) solves
\[
 z=-\frac1{m(z)}
       +\gamma\int\frac{w}{1+wm(z)}\,dH(w),
 \qquad \operatorname{Im}z>0,\quad \operatorname{Im}m(z)>0.
 \tag{7}
\]
Existence, uniqueness, continuity in compactly supported \(H\), and the uniform version below were proved in [2] from the Gaussian leave-one-out equation, concentration and a sup-norm weight net. Precisely, if \(U_1,\ldots,U_n\) are independent uniform unit vectors, then for any deterministic \(0<a<b<\infty\),
\[
 \sup_{(w_1,\ldots,w_n)\in[a,b]^n}
 d_{\rm BL}\left(\mu_{\sum_jw_j U_jU_j^{\mathsf T}},
      {\rm MP}_\gamma\left(n^{-1}\sum_j\delta_{w_j}\right)\right)
 \xrightarrow{P}0.
 \tag{8}
\]
The bounded-Lipschitz distance here can be replaced by the first Wasserstein distance. This uniform statement is important: the future weights can depend on the earlier directions.

**Theorem 1.** For every radial policy, the empirical law of \(G_d\) is asymptotically at distance zero in probability from
\[
 \{{\rm MP}_\gamma(H): H\text{ a probability supported on }[r_-,r_+]\}.
 \tag{9}
\]
Every member of this set is attainable as a deterministic limit in probability by radial policies that do not observe the common factor. Moreover the random empirical weight measure \(H_d=n^{-1}\sum_t\delta_{\|X_t\|^2}\) satisfies the more precise approximation
\[
 d_{\rm BL}(\mu_{G_d},{\rm MP}_\gamma(H_d))\xrightarrow{P}0.
 \tag{10}
\]
The measure \(H\) in (9) is uniquely determined by its spectrum.

**Proof.** Conditional on the past, the current entire pool distribution is invariant under a common orthogonal rotation. Conditioning further on the entire norm list and a policy seed preserves this invariance. For each selected index the corresponding unit direction consequently has the Haar sphere law, conditional on these data. Thus the selected directions are independent Haar vectors over rounds, even though future weights may depend on earlier directions. No assertion of independence of the *full* weight array and these directions is made. Applying (8) on (5), with fixed \(a,b\), proves (10).

Let the interval in (5) shrink to \([r_-,r_+]\). Projection of weight measures onto that interval and continuity of the map \(H\mapsto{\rm MP}_\gamma(H)\) on a common compact interval prove (9).

Conversely choose independent target radii with law \(H\), and replace each by its nearest point on a fixed finite interior grid approximating \([r_-,r_+]\). Select the candidate of closest squared norm. Equations (4)–(6) give simultaneous success to the chosen grid tolerance across rounds, with probability tending to one. The grid can be refined deterministically sufficiently slowly as \(d\to\infty\); the empirical target measures converge weakly in probability to \(H\) by the elementary independent sampling law. Equations (8) and (10) yield the stated limit. For uniqueness, if two compactly supported measures produce the same \(m\), (7) gives equality of the analytic functions \(F(w)=\int x/(1+xw)\,dH(x)\) on a nonconstant analytic image of \(m\) near zero. Expanding at zero gives equality of all positive integer moments, and the masses are both one. Compact support implies equality of measures. \(\square\)

For every radial policy the extremal spectral laws (in the sense of increasing spectral statistics) are thus obtained by min-norm or max-norm selection, as is also seen by coupling the same Haar \(U_t\)'s with the ordered weight arrays. No comparison of individual eigenvector directions is asserted.

## 4. Exact arbitrary-policy population covariance budget

A directional policy can use the whole pool. Define its population second moment and cost by
\[
 M_d=\frac dn E[G_d]=\frac1n\sum_t E[Y_{t,A_t}Y_{t,A_t}^{\mathsf T}],
 \qquad {\cal J}_\rho(M)=\sum_{i=1}^d I_\rho(\lambda_i(M)).
 \tag{11}
\]
It is a second moment, not a centered covariance when a policy introduces a mean. Matrices called positive definite below are real symmetric.

**Theorem 2.** For every finite \(d,n,K\) and every admissible policy, \(M_d\) is positive definite and
\[
 {\cal J}_\rho(M_d)\leq\log K.
 \tag{12}
\]
If the spectra of \(M_d\) stay in a fixed compact subset of \((0,\infty)\) and converge empirically to \(H\), then
\[
 \int I_\rho(r)\,dH(r)\leq\kappa.
 \tag{13}
\]
Conversely every compactly supported probability \(H\) in \((0,\infty)\) satisfying (13) is the limit of population second-moment spectra of policies in the hidden-factor model. More strongly, take any deterministic positive definite target matrices \(M=M_d^{\rm tar}\) in a fixed compact spectral interval. If \(\limsup d^{-1}{\cal J}_\rho(M)<\kappa\), the whole \(n\)-round selected design can be made \(o(1)\) in total variation from independent \(N(0,M)\) rows, and \(\|M_d-M\|_{\rm op}\to0\). Boundary costs with \(d^{-1}{\cal J}_\rho(M)\to\kappa\) can be approached by targets differing from the given matrices by \(o(1)\) in operator norm, with the same conclusions for their limits.

**Proof of the converse bound.** Write \(Q_{W,\mathrm{past}}\) for the selected one-round conditional law. Condition on \(W\) whether or not it is observed by the policy. For every Borel set \(B\), selection implies
\[
 Q_{W,\mathrm{past}}(B)\leq
 K N(\sqrt\rho W,vI)(B).
\]
This needs only conditional candidate marginals, not candidate independence. Thus the conditional relative entropy is at most \(\log K\). The selection law is absolutely continuous, giving strict positivity of \(EYY^{\mathsf T}\) after averaging. For any symmetric matrix \(T\) with all eigenvalues \(<1/(2v)\), conditional entropy duality gives
\[
 \operatorname{tr}(T M_d)-E_W\log E[e^{Y_a^{\mathsf T}T Y_a}\mid W]
 \leq\log K.
 \tag{14}
\]
Indeed apply the inequality to each round conditional on its past and \(W\), and average. In an eigenbasis of \(T\), the second term equals
\[
 -\tfrac12\log\det(I-2vT)+\rho\operatorname{tr}(T(I-2vT)^{-1}),
 \tag{15}
\]
using the actual unconditional \(W\sim N(0,I_d)\) fresh each round. Choose \(T\) diagonal in an eigenbasis of \(M_d\), its eigenvalues equal to the scalar optimizers in (2). Substitution gives (12) with no unproved matrix minimization. Equation (13) follows by continuity on the compact interval.

## 5. Gaussian realization and exact critical joint selection cost

The rate in (12) is actually optimal for a prescribed marginal second-moment matrix in a stronger conditional sense. Given \(M>0\), diagonalize it and solve for the unique positive matrix \(U\) commuting with \(M\) such that
\[
 M=vU+\rho U^2.
\]
Let \(P\) be the joint law of the common \(W\sim N(0,I_d)\) and one candidate \(Y\mid W\sim N(\sqrt\rho W,vI)\). Let \(Q\) be the joint target with the same \(W\) marginal and
\[
 Y\mid W\sim N(\sqrt\rho U W,vU).
 \tag{16}
\]
The marginal \(Y\) is exactly \(N(0,M)\). Its likelihood \(\ell=\log(dQ/dP)(W,Y)\) is the exponential quadratic tilt conditional on \(W\); in particular
\[
 D(Q\Vert P)={\cal J}_\rho(M)=:D_d.
 \tag{17}
\]
This can be seen by inserting the maximizing \(T\) in (14), where (16) is the exact conditional Gibbs tilt, giving equality in conditional entropy duality. Consequently (17) is the minimum joint entropy over *all* target laws with the specified \(W\) marginal and \(Y\) second moment \(M\), by the argument (14).

We give a general direct selection estimate to handle the critical window. Suppose \(Q\) has the same \(W\) marginal as \(P\), with conditional likelihood \(e^{\ell(W,y)}\). Let \(\Delta_K\) be the infimum total variation between \(Q\) and the joint law \((W,Y_{\rm selected})\) when one is selected from \(K\) conditionally independent \(P(\cdot\mid W)\) candidates, with \(W\) initially revealed. For any \(a>0\),
\[
 Q\{\ell>\log K+a\}-e^{-a}
 \leq \Delta_K
 \leq Q\{\ell>\log K-a\}+e^{-a-1}.
 \tag{18}
\]
Here total variation is \(\sup_B|P(B)-Q(B)|\). The lower bound holds even for hidden \(W\): the selected joint law is dominated by \(KP\); evaluate on the indicated event, where its probability is at most \(e^{-a}Q(B)\leq e^{-a}\).

For the upper bound, put \(b=\log K-a\) and, on each candidate \(y\), accept with probability \(1_{\ell\leq b} e^{\ell-b}\). Choose the first accepted sample, with arbitrary fallback if none accept. Conditional on \(W=w\), write \(q=Q(\ell\leq b\mid W=w)\). If \(q>0\) the successful conditional law is precisely \(Q(\cdot\mid w,\ell\leq b)\), with failure probability
\[
 f=(1-e^{-b}q)^K\leq e^{-e^a q}
\]
whenever the acceptance rule is meaningful. The rule is meaningful for every \(b\): \(e^{-b}q\leq1\) by its representation as a \(P\)-expectation of a probability. If \(q=0\) the bound below also holds. The overlap between the selected conditional law and \(Q(\cdot\mid w)\) is at least \(q(1-f)\); hence their TV is at most \(1-q+q e^{-e^a q}\leq1-q+e^{-a-1}\). Average over \(W\). This conditional argument is exactly the truncated-rejection mechanism with a shared latent variable; it does not require a uniform lower bound on the conditional accepted mass. It yields (18).

In the Gaussian target (16), in a common eigenbasis let \(u_i\) denote the eigenvalues of \(U\) and let independent \(w_i,g_i\sim N(0,1)\) be the target coordinates for
\[
 Y_i=\sqrt\rho\,u_i w_i+\sqrt{v u_i}\,g_i.
\]
Under \(Q\), the log likelihood is a sum of independent variables
\[
 \ell_i=\frac12\left[-\log u_i+(u_i-1)g_i^2
  +2\sqrt{\rho/v}\,(u_i-1)\sqrt{u_i}\,w_i g_i
  +(\rho/v)(u_i-1)^2w_i^2\right].
 \tag{19}
\]
Their expectations sum to (17), and
\[
 V_d=\operatorname{Var}_Q\ell
 =\frac12\sum_i\left[(u_i-1)^2+
       2(\rho/v)(u_i-1)^2u_i+
       (\rho/v)^2(u_i-1)^4\right].
 \tag{20}
\]
For fixed \(\rho<1\) and uniformly compact positive spectra of \(M\), the \(u_i\)'s are uniformly bounded away from zero and infinity. Thus the centered summands have uniformly bounded subexponential norms, and their variance is comparable to \((u_i-1)^2\). In fact their third absolute centered moments are bounded by a constant times \(|u_i-1|^3\), by (19) and the finite Gaussian sixth moments. If \(V_d\to\infty\), Lyapunov's CLT follows from
\[
 \sum_i E|\ell_i-E\ell_i|^3\leq C V_d,\qquad
 \frac{\ell-D_d}{\sqrt{V_d}}\Rightarrow N(0,1).
 \tag{21}
\]
For the exponential-pool setting with \(\kappa>0\), if \((\log K-D_d)/\sqrt{V_d}\) tends to a finite number then \(V_d\asymp d\): on the fixed compact interval \(I_\rho(m)\) is comparable to \((u-1)^2\), including at 1, and \(D_d/d\to\kappa\) since \(V_d=O(d)\).

For completeness the hidden common factor causes no degradation on this scale. For \(\rho>0\) reserve \(L=\lfloor K/2\rfloor\) candidates, estimate \(W\) by their sample mean divided by \(\sqrt\rho\), and denote this estimate by \(\widehat W\). It satisfies
\[
 \widehat W=W+E,\qquad E\sim N(0,v/(\rho L)I_d)
\]
independently of \(W\). Take a disjoint selection subset of size
\[
 K'=\lfloor K e^{-d^{1/4}}\rfloor.
 \tag{22}
\]
Compare the actual joint law of \(W,\widehat W\) and those \(K'\) candidates to the surrogate with the same \(W,\widehat W\) law but fresh independent conditional \(N(\sqrt\rho\widehat W,vI)\) candidates. The relative entropy from actual to surrogate is exactly
\[
 E\left[\frac{K'\rho\|\widehat W-W\|^2}{2v}\right]
 =\frac{dK'}{2L}.
 \tag{23}
\]
Pinsker's inequality makes the total variation \(O(\sqrt{dK'/L})\), in particular \(o(d^{-j})\) for every fixed \(j\). By data processing this bounds the comparison after any randomized selection based only on the estimate and remaining candidates.

In the surrogate experiment use the conditional rejection scheme above with common vector \(\widehat W\) instead of \(W\) and the target (16) centered at \(\widehat W\). This surrogate joint target \(Q^\wedge\) for \((W,\widehat W,Y)\) is itself at TV distance \(O(\sqrt{d/L})\) from the joint target centered at \(W\) by conditional Gaussian entropy, since \(U\) and \(U^{-1}\) are uniformly bounded (constants depend only on the compact interval and fixed \(\rho\)). Discarding \(\widehat W\) preserves that TV bound. Under \(Q^\wedge\), the likelihood relative to the surrogate one-candidate law is (19) with \(w_i\) having variance \(1+v/(\rho L)\). Couple these coordinates to standard Gaussians by deterministic rescaling; the likelihood difference under this coupling has expected absolute value \(O(d/L)\), by (19). Therefore (21), exponential concentration with strict linear slack, and the \(\sqrt d\) transition persist in the surrogate. The estimate (18) is valid conditionally on \(\widehat W\) with its actual marginal law; no Gaussian standardness assumption was used in its proof. The price \(\log K-\log K'=d^{1/4}+o(1)=o(\sqrt d)\) in the critical window is negligible.

**Theorem 3.** Let \(\Delta^{\rm hid}_K\) be the infimum of joint TV distance to (16) achievable by policies observing only the pool (not \(W\)). Assume the bounded positive spectra above and \(\log K/d\to\kappa>0\). If \(V_d\to\infty\) and
\[
 \frac{\log K-D_d}{\sqrt{V_d}}\longrightarrow b\in[-\infty,\infty],
 \tag{24}
\]
then
\[
 \Delta^{\rm hid}_K\longrightarrow 1-\Phi(b),
 \tag{25}
\]
where \(\Phi\) is the standard Gaussian CDF. The same limit holds if \(W\) is revealed. At \(\rho=0\) no estimation is needed.

**Proof.** For finite \(b\), \(V_d\asymp d\), as shown above; take \(a\to\infty\), \(a=o(\sqrt d)\) in (18), and for the hidden upper bound use (22)–(23) and the surrogate scheme. The threshold shift is \(o(\sqrt{V_d})\). For \(b=-\infty\), (18) lower and Chebyshev with \(a=o(|\log K-D_d|)\), \(a\to\infty\), give TV tending to one. For \(b=+\infty\), either \(V_d\) is bounded below by a positive multiple of \(d\) along the subsequence, or \(D_d=o(d)\) along a further subsequence with \(V_d/d\to0\). In the first situation the shift is \(o(\sqrt V_d)\) and a growing \(a=o(\sqrt V_d)\) works. In the second the slack is \(\kappa d+o(d)\), and all shifts are negligible relative to the slack; Chebyshev suffices. The subsequence principle gives the result for every sequence. The revealed case follows from the same bounds without the surrogate. \(\square\)

This is a joint target statement, stronger than approximation of the marginal \(Y\) for this target, but not an assertion that every marginal target has the same critical TV lower bound. The lower test uses \(W\).

## 6. Complete the attainment in Theorem 2

Under strict linear slack \(D_d\leq(\kappa-c)d\) for some \(c>0\), the bounded subexponential summands (19) give
\[
 Q\{\ell>D_d+cd/4\}\leq e^{-c' d}
\]
with \(c'>0\) independent of \(d\). This follows directly from the Gaussian quadratic moment-generating formula for sufficiently small fixed parameter and a Chernoff bound. The same applies to the surrogate with \(\widehat W\), since its variance differs from one exponentially little. In (18) take \(a=cd/4\) and use (22); TV of each actual selected row to \(N(0,M)\) is \(O(e^{-c'd}+e^{-d^{1/4}/3})\), with adjusted constants. Independently repeat the policy each round. Product TV is at most \(n\) times this bound, hence tends to zero.

For the population operator norm conclusion use the coupling characterization of TV. The selected row satisfies
\[
 \|Y_{\rm selected}\|\leq
 \sqrt\rho\|W\|+\sqrt v\max_{a\leq K}\|Z_a\|.
\]
The chi-square Chernoff bound and a union over \(K\), with \(\log K=O(d)\), imply \(E\|Y_{\rm selected}\|^4=O(d^2)\) by integrating the tail beyond \(C d\); the target Gaussian has the same fourth-moment bound. In a coupling with probability of difference \(\epsilon_d=o(d^{-j})\) for all \(j\),
\[
 \|E[Y_{\rm selected}Y_{\rm selected}^{\mathsf T}]-M\|_{\rm op}
 \leq  (E[(\|Y_{\rm selected}\|^2+\|Y_{\rm tar}\|^2)^2])^{1/2}\sqrt{\epsilon_d}
 =o(1).
\]
This proves strict-slack attainment.

For boundary \(D_d/d\to\kappa\), replace \(M\) by \(M^\eta=I+(1-\eta)(M-I)\), with \(\eta=\eta_d\downarrow0\) so slowly that
\[
 \eta_d \gg |D_d/d-\kappa|+|\log K/d-\kappa|,
 \qquad \eta_d^2 d/\log d\to\infty.
\]
Such a deterministic sequence exists. By the scalar convexity in (2), \(D_d^\eta\leq (1-\eta_d)D_d\), and the modified spectral interval remains fixed. The growing slack is at least \(c\eta_d d\), which dominates \(d^{1/4}\). The same Chernoff argument with parameter proportional to \(\eta_d\), including the surrogate, yields TV \(O(e^{-c'\eta_d^2d}+e^{-d^{1/4}/3})\), again smaller than every inverse power. The conclusion holds with the approximating \(M^\eta\); since \(\|M-M^\eta\|_{\rm op}\to0\), the limiting population statement follows. Finally for any \(H\) in (13), choose deterministic target spectra approximating \(H\) within its positive compact support, and apply strict or boundary attainment. This completes Theorem 2.

## 7. Consequences and limiting correlation

The radial attainable set requires the individual pointwise condition \(I_\rho(r)\leq\kappa\), while the directional population set requires only the averaged condition. The difference is genuine: any sufficiently small fixed positive fraction of eigenvalues can lie outside the radial interval, as long as their finite individual cost averaged over coordinates is within budget. Independent repetition in Section 6 additionally produces ordinary anisotropic sample covariance matrices for such targets. It does not assert that the class of all directional empirical spectral limits equals this class.

The largest possible limiting normalized trace of \(M_d\) among such compact limits is \(r_+\), and the smallest is \(r_-\), by Jensen in (13). They are attainable by radial extremal selection (or isotropic Gaussian targets approaching the boundary). The sharp radial interval shrinks as \(\rho\uparrow1\):
\[
 r_\pm(\rho)=1\pm2\sqrt{2\kappa(1-\rho)}+O(1-\rho).
 \tag{26}
\]
Indeed \(I_\rho(r_\pm)=\kappa\) forces \(u_\pm-1=O(\sqrt v)\) by its second nonnegative term. As \(v\to0\), the first term is \(O(v)\), so
\(u_\pm-1=\pm\sqrt{2\kappa v/\rho}+O(v^{3/2})\).
Then \(r_\pm-1=(v+2\rho)(u_\pm-1)+\rho(u_\pm-1)^2\), giving (26).

At \(\rho=1\) every candidate is identical, so the spectrum is simply independent-design \({\rm MP}_\gamma(\delta_1)\) and \(M_d=I\). In fact for any triangular \(\rho_d\to1\) and \(\log K/d\to\kappa\), even a directional policy cannot change the first-order empirical spectrum. Couple the selected matrix \(X\) with the common-factor matrix \(B=d^{-1/2}[W_t]\). Then
\[
 \frac1n\|X-B\|_F^2
 \leq \frac{2(1-\sqrt{\rho_d})^2}{nd}\sum_t\|W_t\|^2
 +\frac{2(1-\rho_d)}{nd}\sum_t\max_a\|Z_{t,a}\|^2
 \xrightarrow{P}0
\]
uniformly over policies, by Gaussian norm expectation and the union-bound integral just used. The normalized trace norm of \(XX^{\mathsf T}-BB^{\mathsf T}\) is at most
\(d^{-1}\|X-B\|_F(\|X\|_F+\|B\|_F)=o_P(1)\).
The independent Gaussian MP limit follows. The first-order endpoint expansion (26) is an iterated fixed-\(\rho\) statement; it is not asserted as a triangular-array second-order extreme law.

## References and scope

[1] S. Manikantan and A. Bhattacharjee, *Adaptive Random Matrices in Gaussian Bandits: Spectral Universality and Selection-Induced Outliers*, arXiv:2609.30321v2, actual Definition 5.16 shared-factor example and Theorem 5.17; Theorem 5.11 one-arm domination and Section 7 exponential independent max-norm example. https://arxiv.org/html/2609.30321v2

[2] B. Stone, *Exact attainable radial spectral laws and covariance entropy in exponential Gaussian bandits*, companion manuscript, January 1, 2027; uniform weighted Gaussian covariance lemma (8), independent-pool rate and entropy, and independent Gaussian critical TV. Immutable proof: https://github.com/blakestone-x/math/blob/bdc97715983889143b91e87fce1e445b71f7a0e3/Random-Matrix-Theory/ManikantanBhattacharjee-ExponentialGaussianBandits-ExactAttainableRadialSpectralLaws-CovarianceEntropy-20270101/paper.md .

[3] A. Block and Y. Polyanskiy, *The Sample Complexity of Approximate Rejection Sampling with Applications to Smoothed Online Learning*, arXiv:2302.04658, Theorem 3 proof (truncated rejection) and its domination lower-bound mechanism, including the \(E_\gamma\) divergence. https://arxiv.org/abs/2302.04658

The noncentral Gaussian exponential tilt and the ordinary sample covariance Marchenko–Pastur mechanism are classical. The explicit shared-factor rate, its joint necessary/sufficient use for the original dependent-pool spectral and covariance questions, and the hidden-factor critical target construction are the scope of this paper. No assumption of independent unconditional candidates is made. No empirical all-direction characterization, unbounded target-spectrum critical theorem, exact triangular extreme-radius rate or algorithmic regret claim is made.
