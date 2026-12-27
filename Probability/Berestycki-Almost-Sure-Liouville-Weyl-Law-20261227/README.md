# An almost sure Weyl law for subcritical Liouville quantum gravity

**27 December 2026 · Proposed solution of [Berestycki's Problem 4.5](https://arxiv.org/pdf/2512.02538v1#page=21)**

[Manuscript](paper.pdf) · [Editable source](paper.tex) · [Renewal and full proof audit](reviews/renewal-audit.md) · [Conditional independence audit](reviews/condition-audit.md) · [Prior literature](reviews/priority.md) · [Handoff](HANDOFF.md)

## What changes

Imagine a drum with a wildly uneven distribution of mass. Its natural frequencies depend on where the mass lies. Here the distribution is produced by the two-dimensional Gaussian free field. The question is how many vibration modes have eigenvalue below a high threshold. Berestycki and Wong determined the leading coefficient and proved convergence in probability. For any one sufficiently high threshold, the chance of a large relative error is small. This leaves open whether, for a single randomly sampled drum, large relative errors recur infinitely often as the threshold rises.

Our proposed answer rules this out and gives a rate. Fix $0<\gamma<2$ and a bounded simply connected planar domain $D$. Let $\mu$ be the Liouville measure of the zero boundary field, using the circle average convention of [Berestycki and Wong](https://arxiv.org/abs/2307.05407v3). Use standard Brownian time with generator $\Delta/2$. Let $N(\lambda)$ count the Dirichlet eigenvalues of Liouville Brownian motion up to $\lambda$, with multiplicities.

**Theorem 1.** For some deterministic $\delta(\gamma)>0$, almost surely,

$$ N(\lambda)=\frac{\lambda\mu(D)}{\pi(2-\gamma^2/2)}+O(\lambda^{1-\delta}) \qquad(\lambda\to\infty). $$

This holds through all real energies, with the same order of error in mean absolute value. The almost sure constant may depend on the field. The exceptional null set may depend on the domain and parameter. There is no boundary smoothness hypothesis.

**Theorem 3.** The spatial version counts the mass of the spectral projector on squares of side comparable to $\lambda^{-r}$ for some $r>0$. The sum of the absolute errors over those squares admits a power saving. It therefore controls all unions of the squares on one event, including unions selected after seeing the random surface. Eigenfunctions enter through a spectral average. The question about individual eigenfunctions in Problem 4.15 is separate.

**Theorem 4.** In the full domain class there is a counterexample to both the proposed [Courant bound and central limit theorem](https://arxiv.org/pdf/2512.02538v1#page=22). One can take a deterministic Jordan domain with a smooth boundary except at a single point and upper box dimension $1+\gamma^2/4$. Along a deterministic sequence of energies, the absolute discrepancy divided by $\sqrt\lambda\log\lambda$ tends to infinity almost surely. This does not answer the smooth-domain versions. The [independently checked](reviews/rooms-review.md) [construction](rooms.tex) uses many tiny rooms, averaging over how many to attach to prevent cancellation with the discrepancy on the old domain. The proof estimates the change of the random field itself when the rooms are connected.

**Theorem 6.** If the domain admits bounded Sobolev extension in $H^1$ (for instance, on Lipschitz domains), both global and spatial estimates transfer to the [Neumann spectral problem](neumann.tex) with the *same zero boundary field*. The proof controls the additional harmonic functions by treating a thin strip and the interior separately.

## Companion papers

* [Critical essential spectrum](Critical/README.md) · [PDF](Critical/paper.pdf). At $\gamma=2$ the proposed spectrum and essential spectrum are both the full nonnegative half-line. Wong proved inclusion of zero. The critical paper constructs approximate eigenvectors at every energy and location, with further conclusions for fixed Borel sets and possible embedded eigenvalues.

* [Finite spectra at fixed area](Support/README.md) · [PDF](Support/paper.pdf). The Dirichlet law is equivalent to Lebesgue measure on the full ordered chamber at each fixed area. The Neumann marginals on the disk have sharp intervals. These give negative answers to pathwise versions of [Problem 4.7](https://arxiv.org/pdf/2512.02538v1#page=22). The same construction prescribes area and distinct Dirichlet or Robin eigenvalues within any conformal class on compact surfaces with boundary.
* [Self-similar measures and the small-coupling transition](Fractals/README.md) · [PDF](Fractals/paper.pdf). Replace planar area by a self-similar probability of dimension $\alpha$. The denominator becomes $\pi(\alpha-\gamma^2/2)$. Deterministic examples have gaps at every depth. In a joint limit the periodic profile evolves by the heat equation with drift on a circle. For small fixed coupling, a [random expansion](Fractals/resonances.tex) identifies sharp oscillatory corrections and poles of the spectral zeta function.

## How the proof works

[Section 1.4 of Berestycki and Wong](https://arxiv.org/pdf/2307.05407v3#page=12) describes two obstacles to using renewal theory. The scales are strongly dependent and one would need quantitative control of cutting the domain. The following steps address them.

1. Use the [Green operator](tools.tex) of ordinary Brownian motion on the random mass space. Cutting a square into four introduces a positive correction whose kernel is the covariance of a harmonic field divided by $\pi$. Its trace is an integral of a log ratio of conformal radii. Projecting harmonic functions onto finitely many samples also controls its spectral tail.
2. Take expectations for the field of exact logarithmic covariance on a square. The [renewal equation](renewal.tex) uses the distribution on each subsquare separately. The mean contribution of the cuts, integrated in the spectral variable with weight $\lambda^{-2}$, is exactly $(\log 2)/\pi$. Dividing by the Gaussian renewal drift $(2-\gamma^2/2)\log 2$ gives the known Weyl constant.
3. Use [larger disks around small squares](cells.tex). Group the disks so they are disjoint in each group. The Markov property and a small harmonic correction recover independent copies of the square problem conditional on the weights in that group. Moments slightly above one suffice. [Transfer](transfer.tex) back to the domain, including the uncovered part, then pass to almost sure convergence.
4. For the [spatial law](consequences.tex), vary the speed measure by arbitrary bounded factors near one on a coarser grid. A finite-dimensional log determinant on the spectral subspace converts the uniform count estimate into an estimate on the eigenfunction densities.


## Verification and limits

This is a proof for specialist review. Two internal reviewers independently checked the main argument. The [priority report](reviews/priority.md) discusses the apparent discrepancy on pp. 2–3 of [Berestycki–Klein](https://arxiv.org/abs/2606.26958v1) and the deterministic precedent of [Endo](https://arxiv.org/abs/2612.13162v1). The earlier coefficient, the convergence in probability, renewal ideas in fractal geometry and the use of harmonic approximation all have precedents. We have no external review or priority certification.

The exponent is not optimized. This theorem does not give a central limit theorem, the optimal order of the second term, the critical case $\gamma=2$ or a regularized determinant at zero. The [Lean proof](formal/README.md) verifies the last probability step in Theorem 1 for all sufficiently large real parameters. Its input is a power bound in mean absolute error, proved on paper. The field construction, spectral estimates, spatial estimate and rough-domain argument are outside Lean.

From this directory, with LaTeX and Python with SymPy installed, run

```sh
set -o pipefail
latexmk -pdf -halt-on-error -outdir=/tmp/lqg-weyl paper.tex
python3 -B verify.py | diff -u checks.txt -
```

The [symbolic check](verify.py) supplies explicit choices for the moment and scale inequalities. It divides out endpoint powers and expands the remaining polynomials in the Bernstein basis on the unit interval. Every coefficient is strictly positive. The [receipt](checks.txt) records minimum coefficients. This verifies one piece of bookkeeping throughout the open parameter range. No numerical experiment is used as proof of a spectral limit.

## Two normalizations near criticality

The [transition paper](NearCritical/paper.pdf) treats lattice walks in the square with coupling tending to two at any rate from either side, and continuum motion from below on arbitrary bounded planar open sets. Let $c$ be the limit of $\exp[-(\gamma_N-2)_+\log\log N/2]$. Under the normalization giving convergence to critical area the typical lattice clock retains the fraction $c$ of the critical clock. The fraction $1-c$ appears as an atom at zero in limiting scalar spectral measures and as constant paths from mass-sampled sites. [Theorems and limitations](NearCritical/README.md) · [Proofs](NearCritical/paper.tex) · [Reviews](NearCritical/reviews)

## Aging and extremes

[Extremes on the walk range](NearCritical/Range/README.md) gives a proposed conditional Poisson limit directed by the critical clock. At fixed $\gamma>2$ the physical clock converges after normalization to a stable subordinator run at this critical time. This gives aging in the pinned infinite-lattice model and on short time scales in the square, questions raised by Cortines, Louidor, Ma and Svejda. The results include individual lattice displacements and an inverse spectral limit at the equilibrium scale on the torus. [Manuscript](NearCritical/Range/paper.pdf) · [Reviews](NearCritical/Range/reviews)

## Point spectra and white-noise Hamiltonians

The embedded eigenvalue argument led to a separate [additive spectral paper](Critical/Anderson/README.md). On closed surfaces we propose an answer to the joint density question in Bailleul, Dang and Mouzard, smooth factorial densities away from coincidences, a conditional quadratic bound for pairs in small intervals and polynomial nonresonance. The [interval paper](Critical/Anderson/Divisors/README.md) gives a sharp spacing law for differences of sums of eigenvalues.

## Extreme eigenvalues and self-intersections

[The Edge manuscript](Critical/Anderson/Edge/README.md) proposes a corrected Poisson limit, Gaussian fluctuations of rare wells, sharp tails for the integrated density of states, and exact planar self-intersection probabilities and path laws. The heat kernel application treats critical mixed moments and general positive initial measures. See the [specific handoff](Critical/Anderson/Edge/HANDOFF.md) for verification and follow-up.

## Whole-space white-noise Hamiltonians · 27 December

The [extended manuscript](Critical/Anderson/Edge/README.md) proposes Anderson localization on a deterministic low-energy half-line in the plane and three-space. It also treats long-time heat profiles, path limits, the Gaussian to stable transition, and precise mutual intersection probabilities. See the [verification record](Critical/Anderson/Edge/HANDOFF.md).
