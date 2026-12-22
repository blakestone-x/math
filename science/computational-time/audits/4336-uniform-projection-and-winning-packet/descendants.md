# Uniform moment control for the actual descendants of staggered selected entrants

Use either bounded two-level 4311 law, integer displacements ±1, and the critical additive weights \(2^x\). Start the selected process with initial front zero and mass \(W\), let \(K=3\log_2 L+O(1)\) for \(L=\log_2 N\), and let \(T\) be the deterministic entrance window horizon. Put \(S=W2^{-K}\). Let \(A_t\) be the number of actual selected ancestral first-\(K\) arrivals through \(\min(t,T)\): their own retained ancestry was strictly below \(K\) until the arrival. Let \(E=\{A_T>0\}\). Assume \(S\le S_0<\infty\) and \(\Pr(E)\ge c S>0\), uniformly over the deterministic clouds in question. This holds on the usual typical rare-start class for fixed positive diffusive horizons by 4323.

Write \(\mathcal C_t\) for the actual retained particles at time \(t\) descending from at least one of these arrivals born by \(t\). These are **actual selected labels**, not an independent reference cloud. With \(g\) the fixed clipped sine projection of 4327, put
\[
 Y=\sup_{t\ge0}\frac{L}{2^K}\sum_{v\in\mathcal C_t}g(X_v).
\]
Then uniformly in this class and \(x\ge1\),
\[
 \Pr(Y>x\mid E)\le \frac{C(c,S_0)}{x}.
\]
Consequently every fixed \(\alpha\in(0,1)\) has bounded conditional \(\mathbb E[Y^\alpha\mid E]\). The positive logs \(\log(1+Y)\) have all uniformly bounded moments and are uniformly integrable. In particular the same is true of the log of one plus the descendant projection divided by any deterministic scale at least a fixed positive multiple of \(2^K/L\). This does not give lower-tail control of the actual background, a net log increment on the same selection randomness, or a recurring speed reward.

## Count and filtration

The complete unrestricted ancestral first-\(K\) stopping line from all roots has count \(J\); every actual entrant is a member. Stopped many-to-one gives \(\mathbb E J=S\). For one root, the ordered-pair/MRCA Green estimate of 4334 gives the second factorial moment at most \(C2^{-K-j}\) for offset \(j\). Across distinct roots use independence, hence \(\mathbb E J^2\le C S+S^2\). Thus \(\mathbb E A_T\le S\) and \(\mathbb E A_T^2\le C S+S^2\). No uniform integrability of the stationary initial mass is used here.

The full forest can be revealed generation by generation, deciding selection after revealing the offspring of the previous generation. Each actual first-\(K\) arrival is then known precisely at its birth. Its future subtree has fresh independent reproduction, although the times and counts of subsequent arrivals across the cloud are not declared independent. Also no arriving particle can descend from another arrival, by the ancestral definition; the full subtrees launched from these arrivals are disjoint.

## Upper kill and a compensated harmonic martingale

Fix an integer \(r\ge1\), and for each actual arrival launch its full, unselected continuation on the same forest, killing each descendant on contact with \(H=K+r\). The probability some launched full subtree ever hits \(H\) is at most \(2^{-r}\mathbb E A_T\le2^{-r}S\): condition on the history at each injection and use the nonnegative additive martingale. No measurable conditioning on future arrivals is needed.

Let
\[
 Z_t=\sum_{\text{alive in launched upper-killed trees at }t}2^{X_v-K}(H-X_v).
\]
At the instant an arrival is injected it contributes exactly \(r\). For the pre-existing trees this linear weight is martingale-harmonic under tilted SSRW with upper killing, including at a parent one step below the wall since the wall's weight is zero. With \(A_t\) as defined above, \(B_t=Z_t-r A_t\) is a martingale in the whole-forest filtration: the increment is exactly the centered offspring contribution from already launched parents; injections in the next generation cancel algebraically. It is not necessary to condition on future entrance times. Distinct launched trees expose disjoint reproduction variables, so their conditional one-step offspring variances add.

From a single fresh root at \(K\), the expected sum of all offspring conditional variances over the life of its killed subtree is at most \(C2^r\), uniformly in \(r\). To see this, a parent at \(z=H-X_v\ge1\) has scaled reproducing weights bounded by \(C2^{r-z}(z+1)\), so its family conditional variance is at most \(C 4^{r-z}(z+1)^2\). The expected total number of such parent visits from the root is \(2^{z-r}G(r,z)\), by tilted many-to-one. The killed half-line walk Green kernel has \(G(r,z)=2\min(r,z)\le2z\). Multiply and sum to obtain \(C2^r\sum_{z\ge1}2^{-z}z(z+1)^2\). Applying this bound conditional on each birth and using Tonelli and orthogonality gives
\[
 \sup_t \mathbb E B_t^2\le C2^r\mathbb E A_T\le C2^r S.
\]
The finite-time square-integrability follows from bounded families, finite generation size and finitely many roots. By Doob for finite horizons then monotone convergence,
\[
 \mathbb E \sup_t Z_t^2
 \le 2r^2 \mathbb E A_T^2+ 8\sup_t \mathbb E B_t^2
 \le C S\,[r^2(1+S_0)+2^r].
\]

On no upper-crossing failure, all actual descendant labels in \(\mathcal C_t\) lie in this union of killed subtrees for every \(t\). For \(X<H\) and all sufficiently large \(N\),
\[
 \frac{L g(X)}{2^K}\le C2^{X-K}(H-X)
\]
with an absolute constant independent of \(r\): below \(K\) use \(\sin u\le u\) in the fixed strip of 4327, or \(g=0\) below it; at \(K\) or above use the constant clipped value and \(H-X\ge1\). Thus, without first conditioning the martingale itself on the rare event,
\[
 \Pr(Y>x\mid E)\le \frac{C}{c}\left(2^{-r}+\frac{r^2(1+S_0)+2^r}{x^2}\right).
\]
Choose \(r=\max(1,\lfloor\log_2 x\rfloor)\); the right side is \(O_{c,S_0}(1/x)\). Integration proves the moment claims. The threshold \(H\) can depend on the tested tail height \(x\); the actual test \(g\) is fixed throughout. The bound permits an arbitrary observation time in the actual post-entrance process because the supremum is over all generations, even though only arrivals through \(T\) are counted.

## Boundary of the result and prior art

[Maillard, Section 2.1.2 and Sections 3.3–3.4, *Speed and fluctuations of N-particle branching Brownian motion with spatial selection*](https://arxiv.org/abs/1304.0562) studies breakout families and their background in an approximating continuous model. This calculation concerns all true selected descendant labels from the causally revealed ancestral first-crossing arrivals in the discrete fixed-N model. It does not recover independence of their realized projections, does not include new arrivals after the assigned window, and does not imply uniform control after dividing by a potentially vanishing random background. The remaining gap in an actual cycle is primarily a lower-tail/identification issue for the ordinary projected background and overlap between successive windows, not failure of positive log integrability for the actual labeled entrant projection at the fixed reward scale.

The injection martingale and all-time tail inequality were independently checked.