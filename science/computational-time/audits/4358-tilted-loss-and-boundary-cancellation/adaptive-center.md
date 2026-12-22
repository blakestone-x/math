# Adaptive two-step left-center cancellation with a global fine-scale loss estimate

Here is a further exact projection identity addressing the earlier obstacle of uniform integrability of weighted trim distance from a chosen effective left zero. It uses a center measurable at the beginning of each two-step block, computed from conditional expected **low** trim weight. It does not yet estimate the cumulative projection effect of changing that center between blocks or determine the full fine speed.

Use either lattice twin in integer coordinates, with stationary current selected size N, absolute additive mass \(W=\sum 2^X\), \(L=\log_2N\), and the proved critical expectation bound \(E_{\rm stat}r=O(L^{-2})\) for the one-step raw discarded mass fractional ratio \(r=D^{\rm raw}/W\). Let \(\theta=\theta_N>0\) be a deterministic small wavenumber with \(\theta=O(L^{-1})\). For any current-cloud-measurable real center \(\ell\), define \(g_\theta(X;\ell)=2^X\sin(\theta(X-\ell))\) and \(G_t(\ell)=\sum_{\rm selected\ at\ t}g_\theta(X;\ell)\). The preselection mean operator acts on this test exactly by multiplication by \(\cos\theta\).

**Theorem (adaptive left-center estimate).** One can choose a real center \(\ell_N=\ell_N(\theta,{\rm cloud})\) deterministically from the present cloud such that the exact two-step conditional projection equation is
\[
 E[G_2(\ell_N)\mid{\rm cloud}]
 =\cos^2\theta\,G_0(\ell_N)-W\,\mathcal E_N ,
\qquad
 E_{\rm stat}|\mathcal E_N|=o(L^{-3}).
\tag{1}
\]
Furthermore in the actual stationary local-wave limit, with mass center c, smaller support minimum m in that frame and affine parameter \(r_*=2a/b\) from 4349, this adaptive center obeys
\[
 \ell_N-c\ \longrightarrow\ m-r_*
\tag{2}
\]
in the sense of joint subsequential local limits. The error in (1) is the net propagated two-step **discarded** projection contribution; it is not a bound on the full pathwise projection fluctuation. Since \(\ell_N\) is recomputed from each old cloud, stationarity of its *changes* in the full moving-frame projection is not solved by (1).

## 1. Predicted integer cutoffs and count concentration

For a current absolute normalized count tail \(H_0(x)=N^{-1}\#\{X\ge x\}\), define deterministic preselection operator \(\mathcal K H(x)=H(x-1)/4+H(x+1)\) and deterministic selected-tail map \(\mathcal F H=\min(1,\mathcal K H)\). Let
\[
 \overline H_{\rm off,1}=\mathcal K H_0,\qquad
 \overline H_{\rm off,2}=\mathcal K\mathcal F H_0 ,
\]
and let \(\mu_i\) be the largest compatible-parity site x for which \(\overline H_{\rm off,i}(x)\ge1\), for i=1,2. Finite H support ensures a finite largest site; the all-left preselection tail is \(5/4\). The parity follows the common lattice parity of the stationary current cloud, toggling at each step. The predicted cutoff is not assumed to equal the actual cutoff.

By conditional Hoeffding and a union bound over at most \(2N+1\) candidate-tail patterns, the actual normalized preselection tails at each of the first two steps are within \(\eta_N=C_A\sqrt{\log N/N}\) of their means conditional on their respective parent configurations, except probability \(N^{-A}\) for any desired fixed large A by choice of \(C_A\). Since \(\mathcal K\) is \(5/4\)-Lipschitz in tail sup norm and \(\min(1,\cdot)\) is 1-Lipschitz, the two realized preselection tails differ from \(\overline H_{\rm off,i}\), in sup norm, by at most \(3\eta_N\) on a common good event \(\mathcal S\) of conditional probability \(1-O(N^{-A})\), uniformly for every starting cloud. The values \(\mu_i\) are deterministic given that cloud.

On \(\mathcal S\):
- At either step i the actual candidate tail at \(\mu_i\) is ≥\(1-3\eta_N\), hence at least that fraction of the N selected particles lie at or above \(\mu_i\).
- The actual candidate tail strictly above \(\mu_i\) is ≤\(1+3\eta_N\): its deterministic counterpart at the next compatible site is <1. Thus at most \(3\eta_N N\) discarded particles lie *above* \(\mu_i\). Their total critical weight is at most \(3\eta_N N2^{m_i}\), where \(m_i\) is the actual selected minimum (every discarded coordinate is ≤the selected minimum), and hence ≤\(3\eta_N W_i\), where \(W_i\) is the actual selected total additive mass at time i.

All one-step raw ratios \(W_i/W_{i-1}\) lie in \([1/2,4]\): choose one nonempty-family child per parent for the lower comparison, and the shared total family multiplier is bounded by 4. Consequently \(W_0=W\ge 4^{-i}W_i\) and hence, on \(\mathcal S\),
\[
  W\ge 4^{-i}(1-3\eta_N) N2^{\mu_i}.
\]
Both W and \(\mu_i\) are deterministic given the old cloud; because \(\mathcal S\) has positive conditional probability for large N, this inequality is true deterministically. With \(\mu=\max(\mu_1,\mu_2)\), we have \(N2^\mu/W\le C\) uniformly over old clouds. The discarded weight *above its own predicted cutoff* from the two-step block, divided by W, has conditional expectation \(O(\eta_N+N^{-A})\): on \(\mathcal S\) use the preceding bound and \(W_i/W\le4^i\), and on its complement use the uniform total raw mass bound at either step. No bound on the distance of these high-count discrepancies from the predicted cutoff is needed, because the sine test is bounded by the additive weight.

## 2. Conditional low-trim centroid and cubic bound

For fixed old cloud, define a nonnegative measure \(\nu_\theta\) on integer positions by
\[
 \nu_\theta(D)=W^{-1} E\!\left[
  \mathbf1_\mathcal S\left(
     \cos\theta\sum_{\substack{\rm step\ 1\ discards\\X\le\mu_1\\X\in D}}2^X
    +\sum_{\substack{\rm step\ 2\ discards\\X\le\mu_2\\X\in D}}2^X\right)
       \,\middle|\,{\rm cloud}\right] .
\]
For large N, \(\cos\theta>0\). Denote its total mass by \(a=a_N\), and choose \(\ell_N=\int X\,d\nu_\theta/a\) if \(a>0\) (otherwise set \(\ell_N=\mu\)). This is a deterministic function of the old cloud and theta. All the discarded positions entering the measure satisfy \(X\le\mu\); their raw weights normalized W have deterministic tail control
\[
 \nu_\theta\{X\le\mu-z\}\le C2^{-z}\quad(z\ge0).
\tag{3}
\]
Indeed each step discards at most 7N particles, each weight \(2^X\le2^{\mu-z}\) for such positions, and \(N2^\mu/W\le C\). Thus the bound also holds conditionally in expectation. Intersecting with the total-mass bound a and integrating the tail of the nonnegative distance \(\mu-X\) gives
\[
 \int |\mu-X|^3d\nu_\theta
 \le C\,a(1+\ln_+(1/a))^3.
\]
For tiny a, split the integral at \(\log_2(C/a)\); for a bounded below the geometric tail suffices. The centered third moment satisfies the same bound by triangle inequality and Jensen: \(\int|\ell_N-X|^3 \le4\int|\mu-X|^3+4a|\ell_N-\mu|^3\le8\int|\mu-X|^3\). The first centered moment vanishes exactly, so the sine Taylor remainder gives
\[
 \left|\int\sin(\theta(X-\ell_N))\,d\nu_\theta\right|
 \le C\theta^3 a(1+\ln_+(1/a))^3 .
\tag{4}
\]
This step does not assume that the true cutoff is near the predicted cutoff spatially; only the high-discard **count** discrepancy was charged separately.

Since \(\ell_N\) is old-cloud measurable, the exact conditional eigenprojection mean identity can be iterated through two steps. Conditioning again at the intermediate history with the same fixed \(\ell_N\),
\[
 E[G_2(\ell_N)\mid{\rm cloud}]
 =\cos^2\theta G_0(\ell_N)
   -E[\cos\theta L_1(\ell_N)+L_2(\ell_N)\mid{\rm cloud}],
\]
where \(L_i(\ell_N)=\sum_{\rm step\ i\ discards}2^X\sin(\theta(X-\ell_N))\). Divide the last expected sum by W to define \(\mathcal E_N\). Its restricted low part is exactly (4). The remaining high-discard and bad concentration components are bounded in absolute value by their raw normalized total, \(O(\eta_N+N^{-A})\) uniformly. Therefore
\[
 |\mathcal E_N|\le C\theta^3 a(1+\ln_+(1/a))^3+C(\eta_N+N^{-A}).
\]
In stationarity \(E a\le C E_{\rm stat}r=O(L^{-2})\): the first-step ratio is r and the second-step raw normalized by old W is at most four times the stationary second-step ratio. For \(0<\varepsilon<1\) the bounded variable \(a\) satisfies \(a(1+\ln_+1/a)^3\le C_\varepsilon a^{1-\varepsilon}\); Jensen thus bounds its mean by \(O(L^{-2+2\varepsilon})\). Taking e.g. \(\varepsilon=1/4\), \(\theta=O(L^{-1})\), and \(A\ge2\), proves (1), indeed with \(O(L^{-9/2})+O(\sqrt{\log N/N})\) error. This is a much smaller error than the targeted \(L^{-3}\) per-step normalized boundary correction, without requiring a preexisting weighted-distance trim UI estimate.

## 3. Identification of this adaptive center on typical stationary profiles

Along any subsequential stationary local mass-centered profile limit, the actual profile is a nonzero exact parity two-cycle with the canonical affine parameter and mass phase. Except tangent descriptions of phase probability zero (Haar), both deterministic cuts have strict positive margins: at the intended next minimum the preselection tail strictly exceeds 1, and above that site it is strictly below 1, in both phase transitions. Thus \(\mu_1-c,\mu_2-c\) coincide with the two intended minima along local-convergent current-cloud sequences; conditional concentration makes actual next and next-next minima coincide with them with probability tending to one, in fact with exponentially small conditional errors on any fixed positive-margin subfamily. Here the second prediction uses the deterministic composition \(\mathcal F\), whose local map is continuous. In particular on these typical clouds the high discarded count discrepancy has vanishing probability, but the general global estimate did not require this.

For the restricted low-trim measure, normalize raw weights by \(N2^c\), rather than by W (this changes no centroid). In any fixed finite mass-centered coordinate set the conditional expected discarded-weight profiles at the first and second step converge to those of the deterministic two-cycle by concentration and local convergence. They vanish above the two finite predicted cutoffs; the negative tails and their first moments are uniformly geometrically bounded by ≤7N discarded particles with additive weights \(2^{c+x}\), and the same for the propagated measure. Thus their total masses and first moments in the coordinate shifted by c converge to those of the exact cycle, with \(\cos\theta\to1\); dropping the globally bad conditional-concentration event costs vanishing normalized mass and first moment here (raw low weight bounded geometrically below finite upper cutoffs). The limiting two-step total weighted trim mass is positive, \(2^m b/4\). Its first moment about \(m-r_*\) is zero by the prior exact two-phase signed trim cancellation. Hence its centroid is \(m-r_*\), yielding (2).

The estimate in (1) freezes the chosen center for two steps while the full actual selection runs. It establishes a small *boundary-drift* contribution in this fixed-test conditional mean, on the fine scale, but not a small error when replacing the old adaptive center by the recomputed new one inside a logarithmic projection over many blocks. The speed also depends on rare high-end excursions and noncompact fluctuations; that further moving-center accounting and any asymptotic fine-width constant remain open.


Independent cold audit reconstructed the predicted-cutoff concentration, conditional centroid measurability, propagated eigenmean, low-trim distance tail and typical phase identification.