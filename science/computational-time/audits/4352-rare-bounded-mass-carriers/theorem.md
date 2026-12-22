# Stationary bounded relative additive mass occurs with probability at least order L^{-2}

Use the exact critical twins in integer coordinates, stationary relative clouds, \(L=\log_2N\), and actual stationary relative additive mass \(W_{\rm rel}=\sum_i2^{X_i-F}\). The previous rare terminal-threshold theorem alone does not imply a global stationary small-mass tail, because the raw additive ratio need not concentrate under such rare conditioning. Here a direct first-ancestral-arrival argument proves a lower bound (and a positive rare-drift expectation carrier).

**Theorem.** For fixed bounded relative mass there is a matching unconditional upper rate, and some fixed class has a positive lower rate. More precisely, there are constants \(w_0,c,C>0\) (depending on the twin law only) such that for all sufficiently large N and every \(w>0\),
\[
 \Pr_{\rm stat}(W_{\rm rel}\le w)\le C w^2/L^2,
\]
and
\[
 \Pr_{\rm stat}(W_{\rm rel}\le w_0)\ge c/L^2.
\]
Moreover, for the one-step conditional scaled log drift \(D_N=-L^2 E[\ln(W_{\rm next}/W_{\rm now})\mid{\rm cloud}]\) from the earlier stationary rare-deficit theorem, these bounded-relative-mass states contribute a positive amount to the scaled expected drift:
\[
 E_{\rm stat}[D_N\,1_{\{W_{\rm rel}\le w_0\}}]\ge c'>0.
\]
This is a genuine order lower bound on a class of rare states whose probability tends to zero. It does not give its exact coefficient, the full rare-state law, or the entire missing \(\kappa/2\) drift expectation.

## Setup: count first ancestral K-arrivals at exactly one generation

Start a stationary cloud with top 0 and restrict to typical deterministic configurations satisfying a fixed reciprocal compact \(q_-\le W/L^2\le q_+\) and weighted mass at least \(c_0W\) in the bulk \(.25L\le j\le .75L\), where \(j=-X\). By the mass tightness and sine law, one can choose constants so this event has stationary probability at least a fixed positive number for all large N (even as close to one as desired). Fix an even \(K=2\log_2L+O(1)\) and even \(T\sim bL^2\) with fixed \(b>0\). Let \(a_-=\lfloor L-8\log_2 L\rfloor\). In the lower-killed unselected forest of *only bulk roots*, stop each lineage at its first K-contact. Count those stopping vertices at exactly time T; call their total \(Z=\sum_j Z_j\). These are first ancestral arrivals at a deterministic generation, not the event that the selected cloud’s first overall K-hit occurs at T. Define \(S=W2^{-K}/L^2\), between fixed positive multiples of \(L^{-2}\) on the chosen compact.

By stopped additive many-to-one, for each bulk root at \(-j\),
\[
 E Z_j=2^{-j-K}\Pr_{-j}(\text{tilted walk first exits }(-a_-,K)
                                   \text{ through K at time T}).
\]
The parity-resolved two-wall exit kernel is bounded above and below by positive constants times \(L^{-2}\) uniformly over bulk root locations, for fixed b>0 (4324 exit spectral calculation). Positivity of the Brownian exit density on the compact seed interval follows from the positive killed heat kernel and its inward boundary derivative, or choose a sufficiently large fixed b so principal sine mode dominates uniformly. Thus
\[
 cS\le EZ\le CS .
\tag{1}
\]

## Uniform ordered-pair estimate at the terminal first-arrival generation

We use the following bound for any such bulk root at \(-j\). For a parent at generation s and position \(x=K-z<K\) in the narrow first-K-stopped tree, its expected number is \(2^{-j-x}p_s^{\rm strip}(-j,x)\) by tilted many-to-one. Conditional on its family, choose two distinct children. The first child at \(x\pm1\) has expected first ancestral K-arrival count at terminal time T equal to
\[
 2^{x\pm1-K} q_{T-s-1}(x\pm1),
\]
where \(q_n(y)\) is the probability the tilted walk from y first reaches K at time n before the lower cutoff. Define \(q_0(K)=1\), with all subsequent values zero at a starting endpoint; outside the lower wall the killed contribution is zero. In particular \(q_n\le1\) and \(\sum_{n\ge0}q_n(y)\le1\). For the second distinct child either the analogous first-arrival expectation is at most \(2^{x+1-K}\), or its unrestricted terminal raw weight divided by \(2^K\) has expectation at most \(2^{x+1-K}\). The two future child trees are independent conditional on the family. With at most eight children, the contribution of all such ordered pairs, summed over terminal first arrivals in one child and either terminal first arrivals or all raw-weighted terminal siblings in the other, is bounded by the sum over x and s:
\[
 C2^{-j-K}\sum_{z\ge1}2^{-z}
    \sup_s p_s^{\rm strip}(-j,K-z).
\tag{2}
\]
Here we used the summed first-exit-time probability \(\sum q\le1\) for the first child (separate the two possible child displacements). The expansion charges each pair at its unique most recent common ancestor, whose path is strictly below K and above the lower wall because it is ancestral to a counted first arrival. For the raw-weighted sibling the future subtree need not stay in the strip; its total expected weight still equals that of its child root exactly, so (2) bounds even siblings that had earlier high excursions.

For \(z\le .1L\), the halfline killed heat kernel bound
\[
 \sup_s p_s^{\rm strip}(-j,K-z)\le Cz/L^2
\]
holds uniformly in bulk j, since initial distance \(K+j\asymp L\) from the upper wall, and reflection telescopes z consecutive binomial differences (proved in the no-left-escape note). For \(z>.1L\) simply use \(p_s\le1\). Thus (2) is at most \(C2^{-j-K}/L^2\). Summing over bulk roots already gives O(S).

For two first terminal arrivals in different initial-root trees, independence gives total expectation at most \((EZ)^2=O(S^2)\). Adding diagonal contributions shows \(EZ^2\le CS\) for sufficiently large N. By Paley–Zygmund or Cauchy–Schwarz with \(1_{\{Z>0\}}\) and (1),
\[
 \Pr(Z>0)\ge (EZ)^2/EZ^2\ge c S .
\tag{3}
\]

## Bound terminal raw mass on the arrival event

Run the unrestricted full forest of *all* initial roots in the same tree embedding; let \(M_{\rm all}(T)\) be its raw weighted terminal mass, and \(M_j(T)\) each root's mass. For each term \(Z_jM_j(T)/2^K\), the diagonal own first-arrival vertex contributes \(Z_j\) (weight exactly \(2^K\)); every distinct contemporaneous sibling is already covered by the ordered-pair raw-weight version of (2), regardless of its own earlier high or low contacts. Hence summed expectation of these same-root terms is \(O(S)\). The other-root terms factor by independence:
\[
 E\sum_{j\in {\rm bulk}}Z_j \sum_{k\ne j}M_k(T)/2^K
 \le(EZ) W2^{-K}\le CS
\]
since \(W2^{-K}=O(1)\) on the reciprocal compact. Therefore
\[
 E[Z\,M_{\rm all}(T)/2^K]\le CS .
\]
By Markov and \(Z\ge1\) on the event in (3),
\[
 \Pr(Z>0,\ M_{\rm all}(T)> w2^K)\le CS/w.
\]
Choose a sufficiently large fixed w=w₀ so this is at most half the lower bound in (3), uniformly on the selected typical starts. It follows that \(P(Z>0,M_{\rm all}(T)\le w_0 2^K)\ge c'S\).

## Transfer to actual selected cloud and scaled conditional drift

Embed all narrow-killed and K-first-contact stopped lineages and the actual selected system in the same unrestricted full forest. On the full-additive martingale safe event \(\sup_{s\le T}M_{\rm all}(s)<N2^{-a_-}\), all alive unrestricted vertices at or above the narrow lower wall number fewer than N at each time; thus every ancestral path that remains above it is actually retained by rightmost selection (induction on time using the number bound). The counted K-contact vertices at time T are included in this retention; first-contact bookkeeping merely records the vertex, not a further reproduction. The safe event's failure probability is at most \(W2^{a_-}/N=O(L^{-6})=o(S)\) by the critical additive maximal inequality. Consequently on the event \(Z>0\) with safety, the actual selected \(F_T\ge K\); its terminal raw mass is always at most \(M_{\rm all}(T)\). With the preceding mass upper bound, its actual relative mass is \(W_T2^{-F_T}\le w_0\). Conditional probability of this event is at least \(c''S\) uniformly on typical compact starts. Averaging over the typical event of fixed positive probability and by stationarity at T proves the lower bound \(c/L^2\).

Finally the preselection Jensen gap \(D^{\rm repro}=-E[\ln U\mid{\rm cloud}]\) for the normalized full offspring ratio \(U\) of [4345](../4345-stationary-left-wave-dichotomy/theorem.md) is \(\ge(3/64)\sum p_i^2\) for normalized additive weights \(p_i\). The largest normalized weight equals \(1/W_{\rm rel}\); hence \(D^{\rm repro}\ge3/(64 w_0^2)\) on \(W_{\rm rel}\le w_0\). The postselection logarithmic drift \(-E\ln(W_{\rm next}/W_{\rm now})\) is at least this quantity since selection only decreases preselection mass. Multiplying by \(L^2\) and using the stationary lower probability proves \(E[D_N1_{\{W_{\rm rel}\le w_0\}}]\ge 3c/(64w_0^2)>0\). Its probability tends to zero by the already proved usual mass law \(W_{\rm rel}/L^2\Rightarrow Q_i>0\). The class therefore genuinely contributes to the rare expectation deficit but this argument neither determines its exact coefficient nor excludes additional carriers with growing relative mass.


## Matching unconditional upper bound and the Jensen carrier itself

From [4350](../4350-leading-speed-exact-split/theorem.md), \(L^2E D^{\rm repro}\to\kappa/2\). The conditional lower bound \(D^{\rm repro}\ge3/(64W_{\rm rel}^2)\) therefore gives
\[
 P(W_{\rm rel}\le w)\le(64/3)w^2 E D^{\rm repro}=O(w^2/L^2)
\]
for every \(w>0\), without restrictions on the starting cloud. Together with the arrival lower bound this proves order \(L^{-2}\) for the fixed class \(W_{\rm rel}\le w_0\), and directly
\[
 E[L^2D^{\rm repro}\mathbf1_{\{W_{\rm rel}\le w_0\}}]\ge
 3c/(64w_0^2)>0 .
\]
In particular the positive contribution belongs to the rare **Jensen** half itself, rather than simply to the full selected conditional drift. Neither equality with the entire \(\kappa/2\) nor tightness of the scaled Jensen expectation as \(w\to\infty\) is claimed.

The first-hit ordered pairs, weighted same-root sibling charge, full-forest safety transfer and unconditional Jensen upper bound were independently cold-audited.