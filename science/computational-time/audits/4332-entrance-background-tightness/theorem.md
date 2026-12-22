# The counterfactual background projection is tight at actual rare entrances

Use either of the two [4311 models](../4311-finite-height-boundary-barrier/theorem.md). Let a deterministic starting cloud have top zero, additive weights \(2^{-j}\), total \(W\), and \(\mu=\sum_v 2^{-j_v}j_v/W\). Put \(L=\log_2 N\), let \(K=3\log_2L+O(1)\) be a positive integer, and let \(\tau\) be the first selected hit of \(K\). Along any sequence of starting clouds with \(W/L^2\) bounded above and
\[
 \Pr(\tau\le T\mid\text{start})\ge c W2^{-K}, \qquad T/L^2\to b_0>0
\]
for some fixed \(c>0\), condition on \(\tau\le T\). Such a lower bound holds for typical stationary starting clouds on the indicated mass cutoff by [the time law](../4323-stationary-excursion-time/theorem.md). Remove all particles at \(K\) from the actual selected cloud at \(\tau\) to form the background \(\mathcal B_\tau\). Write \(W_{\rm bg}=\sum_{\mathcal B_\tau}2^x\) and \(A_{\rm bg}=\sum_{\mathcal B_\tau}2^x(K-x)\). Then
\[
 \mathbb E[W_{\rm bg}\mid \tau\le T]\le C(W+2^K),\qquad
 \mathbb E[A_{\rm bg}\mid \tau\le T]\le C[W(K+\mu)+2^K].
\tag{1}
\]
Consequently let \(\mathcal C\) be the counterfactual cap-\(N\) background process started from \(\mathcal B_\tau\), and \(g\) the monotone fixed clipped sine projection from [the single-entrant comparison](../4327-seeded-breakouts-and-two-level-laws/theorem.md). Conditional on \(\tau\le T\), the random variables
\[
 \sup_{s\ge0}\frac{1}{2^K/L}\sum_{u\in\mathcal C_s}g(X_u)
\]
are tight, uniformly in the stated deterministic starting clouds and independently of how long the counterfactual runs. The corresponding tightness holds on the compact-initial-mass quenched or truncated annealed entrance laws where the lower bound is uniform. Combined with [the simultaneous-entrant comparison](../4328-simultaneous-entrants/theorem.md), this permits the independent compound projection law in bounded-Lipschitz distance after integrating against these entrance histories. It does not bound or identify the actual selected *logarithmic* reward, whose denominator may be small.

## Marked forest calculation

Build the full independent forest of all initial roots and absorb each family line on first reaching \(K\). Let \(H_t\) be the number of first-stop hits at \(K\) at generation \(t\). Let \(Z_t\) denote either the raw or the linear harmonic additive mass in the surviving upper-killed forest at generation \(t\), excluding the exits. Because the selected process has no selected hit before \(\tau\), every selected background particle at that moment has an ancestry wholly below \(K\), and therefore belongs to this surviving killed forest. Also \(H_\tau\ge1\) on \(\tau\le T\). Thus the corresponding actual background mass times the event indicator is bounded by \(\sum_{t\le T}H_t Z_t\) pointwise. No lower wall or selected–unselected coincidence on all other paths is needed.

For two distinct initial roots, their contributions to \(H_t\) and \(Z_t\) are independent. The expected raw mass at any time from a root at \(-j\) is at most \(2^{-j}\), and its expected linear mass equals \(2^{-j}(K+j)\) by tilted harmonicity. The expected sum of first-hit particles from a root is \(2^{-K-j}\) by first-hit many-to-one. Summing these cross-root contributions gives at most \(W2^{-K}\) times \(W\) or \(W(K+\mu)\), respectively.

For a same-root pair, the stopped hit at generation \(t\) and a surviving particle at generation \(t\) are distinct, so their most recent common ancestor is below \(K\) at height \(x=K-z\), \(z\ge1\), in the killed tree. Conditional on the family at that ancestor, designate one child as the hit continuation and a different child as the mass continuation. The future trees are independent. Sum over all remaining terminal times for that pair: the first continuation has expected total marked exits at most \(2^{x+1-K}\) (also valid if the child has already reached \(K\)). For each matched terminal time, the other continuation has expected raw mass at most \(2^{x+1}\), or linear mass at most \(2^{x+1}(z+1)\). Thus the pair contribution from a parent is bounded by \(C2^{2x-K}\), or \(C2^{2x-K}(z+1)\). There are at most \(M(M-1)\) ordered child pairs; the constant includes this. By many-to-one, a root at \(-j\) contributes expected visits to \(x\) in the killed tree at most \(2^{-j-x}2z\), because the tilted half-line Green kernel at distance \(z\) from the upper wall is at most \(2z\) for every start. Summing over distances \(z\ge1\) yields at most
\[
 C\,2^{-j-K} 2^K \sum_{z\ge1}2^{-z}z(z+1)
\]
for either weight, using the larger linear bound. Finally sum over roots, divide by the actual hit probability lower bound \(cW2^{-K}\), and obtain (1).

## Uniform counterfactual control over future time

The entropy inequality gives \(\mu\le L-\log_2 W\le L\). Let \(H=K+R\) for any fixed integer \(R\ge1\). From the entrance background, couple a full unselected forest. Its probability of ever reaching \(H\) is at most \(2^{-H}W_{\rm bg}\); by (1) the entrance-conditional probability is at most \(C 2^{-R}\), since \(W/2^K=O(1/L)\). On no such hit, the entire counterfactual is contained in that forest killed at \(H\) at every time. Below the wall,
\[
 g(x)\le (C/L)\,2^x(H-x).
\]
This follows from \(\sin u\le u\) for \(x<K\), and the definition of the constant clipping for \(x\ge K\). Linear additive mass in the forest killed at \(H\) is a nonnegative martingale, of conditional initial value \(A_{\rm bg}+R W_{\rm bg}\). Use its maximal inequality, averaged under the entrance conditioning, to conclude
\[
 \Pr\!\left(\sup_{s\ge0}\sum_{\mathcal C_s}g(X_u)>M\,2^K/L\ \middle|\ \tau\le T\right)
 \le C2^{-R}+C\frac{\mathbb E[A_{\rm bg}+R W_{\rm bg}\mid\tau\le T]}{M2^K}
 \le C2^{-R}+\frac{C(1+R)}M .
\]
In the last step use \(W/L^2=O(1)\), \(2^K\asymp L^3\), \(K=O(\log L)\), and \(\mu\le L\). Choosing \(R\) first and then \(M\) proves the desired uniform tightness. This proof uses an upper-killed harmonic mass and the additive martingale in the counterfactual forest; it is not a bound on a selected law conditioned on an external counterfactual.

The argument is unchanged if only one top particle is removed: the extra entrance particles have conditional mean count \(O(1)\) by [the simultaneous-entrant bound](../4328-simultaneous-entrants/theorem.md), hence the raw mass bound gains \(O(2^K)\), and their linear \(K\)-weighted contribution is zero. For clarity the theorem removes all top particles.Embed the actual process in the full unselected branching forest preserving true genealogy, and stop every unselected lineage on its first hit of \(K\), with **no lower wall**. This simplification is valid because \(\tau\) is the actual selected process's first hit: every retained vertex at time \(\tau\) and its entire actual ancestry avoids \(K\) strictly before that time. 

The marked first-hit sum and the common-ancestor pair estimate were independently reconstructed and audited. No claim about the entire stationary regeneration cycle, untruncated Palm intensity, or exact speed correction is made.
