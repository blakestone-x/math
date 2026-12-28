# Growing random graphs: full sharp barely-supercritical giant law

**Current strongest result (28 December 2026).** For the independent growing random graph of [Jorritsma, Maillard and Mörters](https://arxiv.org/html/2512.18937v1), fix $0\leq\gamma<1/2$, $\beta_c=(1-2\gamma)/4$, $\kappa_n=\sqrt{4\beta_c(\beta_n-\beta_c)}$, and suppose $\beta_n\to\beta_c$ and $\liminf\kappa_n\log n>\pi$. Then

$$\frac{|L_n|}{n\exp(-\pi/(2\kappa_n))}\longrightarrow D_\gamma\in(0,\infty)\quad\text{in probability and }L^1.$$

This gives the literal **Conjecture 2.6** in its full strict above-window regime; the constant is independent of the moving sequence and explicitly characterized by the unique normalized critical ODE front. The next-largest component is negligible, and for $\chi_n=n^{-1}\sum_C|C|^2$,
$$\frac{\chi_n}{D_\gamma^2 n\exp(-\pi/\kappa_n)}\longrightarrow1\quad\text{in probability}.$$

**Why it matters.** Earlier work gave the exponential order of the giant; the new proof gives its actual leading asymptotic size even as the parameter changes with $n$, closing the finite-size transfer in the conjecture. It identifies a new combination of sharp marked/killed branching-process analysis, a weighted active-queue cost argument, and independent root probes anchored to a connected seed.

- [Complete proof](Full-Moving-Prefactor.md) · [Technical clarifications](Full-Moving-Prefactor-Technical-Precision.md) · [L1 and susceptibility](Full-Moving-Prefactor-Consequences.md).
- [Geometry cold audit](Audit-Full-Geometry.md) · [Hypercube cold audit](Audit-Full-Hypercube.md) · [Prior audit](Audit-Full-Prior.md).
- Three independent internal cold mathematical audits passed the full proof. The fixed-parameter logarithmic law and earlier literature are credited, and Leifhelm's 2024 thesis is not available in full; historical priority remains provisional. Not externally peer-reviewed. Full asymptotic result is prose, not Lean; 55 actual Toeplitz and 79 actual prepaid queue/probe Lean declarations certify finite ingredients below.
- [Near-boundary extension](Near-Boundary-Prefactor.md): even $\kappa_n\log n\downarrow\pi$ is permitted once $\log n-\pi/\kappa_n\gg\log(1/\kappa_n)$. Two internal cold audits; the secondary critical window itself remains open.
- Exact critical equality window and dependent preferential-attachment models remain outside this theorem.

## Earlier milestones (historical scope)


The [Jorritsma–Maillard–Mörters preprint (December 2025)](https://arxiv.org/abs/2512.18937) predicts a giant component with a precise infinite-order (BKT-type) scaling just above the critical window. For fixed γ∈[0,1/2), β_c=(1−2γ)/4, κ_n=√(4β_c(β_n−β_c))→0 and liminf κ_n log n>π, we prove

\[\kappa_n\log(n/|\mathscr{L}_n|)\xrightarrow{\mathbb P}\pi/2.\]

In particular if κ_n²(log n)²→A>π², then log |L_n|/log n→1−π/(2√A). This obtains the **entire exponential-rate part of Conjecture 2.6** for simultaneous moving parameters, including A→∞, not merely the fixed-β sequential prior. It also establishes the strict above-window susceptibility divergence in Remark 2.11, in probability and expectation. At that earlier stage the multiplicative constant and uniqueness remained open; both are established in the full theorem above. The equality boundary remains open.

The technique combines log-age Toeplitz spectral asymptotics, weighted multitype branching experiments with controlled typewise depletion, independent oldest-bin sprinkling, and a complementary path-resolvent upper bound. Source fixed-parameter infinite-order law and classical branching/sprinkling/minmax methods credited. [Polynomial exponent proof](Giant-Exponent.md) · [Sharp simultaneous logarithmic rate](Sharp-Simultaneous-BKT-Rate.md) · [Geometry exponent audit](Audit-Geometry-Exponent.md) · [Geometry sharp-rate audit](Audit-Geometry-SharpRate.md) · [Hyper audit of both](Audit-Hypercube.md). Dual independent internal mathematical/source audits; direct WRS and conventional exact searches found no matching later result, priority provisional. No external peer review or Lean verification for full stochastic proof.

**Stronger susceptibility rate:** with χ_n=n⁻¹Σ_C|C|², the same upper/lower bounds give κ_n log(n/χ_n)→π in probability, all strict above-window moving parameters. [One-page proof](Susceptibility-Sharp-Rate.md). No multiplicative or expectation-rate claim, no uniqueness needed; two independent internal reviews.

**Exact sequential prefactor (distinct from finite-n transfer):** the fixed-parameter limiting branching-process giant fraction θ(β), taken after graph size tends to infinity, obeys θ(β)∼D_γ exp(−π/(2κ)) with explicitly characterized positive D_γ via the unique normalized critical autonomous ODE front. [Full prefactor proof](Sequential-BKT-Prefactor.md) · [Geometry audit](Audit-Sequential-Geometry.md) · [Prior audit](Audit-Sequential-Prior.md). At this stage the finite moving-graph multiplicative transfer was still open; see the full theorem above. Source cites Leifhelm's 2024 thesis for leading sequential rate; full thesis unavailable, so **no first-prefactor priority claim**.

[55 actual Lean declarations](GrowingToeplitz-Lean/README.md) verify finite Toeplitz precision, Robin quadratic form and eigenvector/branching-variance algebra, with an independent kernel replay. Full stochastic and BKT results remain prose.


**[Actual finite prepaid active queue and adaptive probe Lean package](PrepaidQueue-Lean/README.md)** independently replays 79 declarations and 158 axiom reports, verifying the exact finite stopping drift, overshoot, hit-proportional discovery cost, adaptive charge bound and binomial-tail domination. Infinite martingale passage, embedding, Poisson/ODE asymptotic remain prose.


**Beyond size and susceptibility: the local geometry of the giant.** [Full marked local weak limit](Giant-Local-Weak-Limit.md) identifies the critical Poisson one-spine tree with harmonic h(x)=e^{x/2}(1+ax), explicit spine transition and tilted root distribution. [Exact log-age law and every positive moment](Giant-Age-Profile.md) gives density e^{-x/2}(1+ax)/(2+4a), and L1 convergence of all positive moments for the measure normalized by nθ. Both consequences hold in strict and superpolylog surplus regimes. Two independent cold mathematical passes each: [local energy](Audit-Local-Weak-Energy.md), [local director](Audit-Local-Weak-Director.md), [age geometry](Audit-Age-Geometry.md), [age director](Audit-Age-Director.md). Source whole-graph/many-to-one Laplace spine, classical fixed-density giant local law, harmonic/Palm prior credited; no additional named conjecture count.


**Bibliographic precision (28 December):** The [University of Cologne institute's 2024/25 activity report, printed page 12](https://ivk.uni-koeln.de/sites/versicherung_institut/documents/TB/TB_25_Aktuell_AEnderungen_25_04_29.pdf#page=14) confirms Finn-Malte Leifhelm's April 2024 master's thesis, supervised by Peter Mörters. The source credits this thesis for the leading fixed-parameter exponential rate. The thesis text remains inaccessible; this verifies attribution, not a new historical-priority conclusion.
