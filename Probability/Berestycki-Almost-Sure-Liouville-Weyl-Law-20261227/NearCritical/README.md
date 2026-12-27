# A transition for Liouville clocks, spectra and walks

**27 December 2026 · Proposed results for independent evaluation**

[Manuscript](paper.pdf) · [Source](paper.tex) · [Handoff](../HANDOFF.md) · [Independent internal reports](reviews) · [Exact checks](verify.py)

A random landscape assigns a waiting time to each site of a square grid. Adding up all the waiting times and following a single walk give different answers in part of the transition to criticality. A walk may miss the places responsible for much of the mass. The same fraction that a typical walk misses appears at zero in a limit of spectral measures. A site sampled by mass can produce a path that stays still throughout every fixed observation period. Two walks started independently from the same sampled site share the choice of whether to move in this limit.

## Precise statements

Use the zero boundary discrete Gaussian free field divided by $\sqrt{2/\pi}$ on the square at mesh $1/N$. Put $T=\log N$, $\kappa_0=\gamma_{\rm E}+\tfrac12\log8$, $d=2-\gamma_N$ and let $\gamma_N\to2$ at any deterministic rate from either side. With $\varphi,\Phi$ the standard normal density and distribution function, write

$$
u_\theta=d-\left(\frac34+\frac\theta2\right)\frac{\log(1+T)}{T},
\qquad a_\theta=\frac{\sqrt{2/\pi}}{2[\varphi(u_\theta\sqrt T)/\sqrt T+u_\theta\Phi(u_\theta\sqrt T)]}.
$$

Use masses $N^{-2} a_\theta e^{\gamma_N X^N(v)-\gamma_N^2(T+\kappa_0)/2}$, jump to each neighbor at rate one over twice the current mass, and stop on hitting the boundary. The field is realized by projection in Dirichlet energy from the continuum field. The limiting critical area $\mu$ uses the Seneta–Heyde normalization.

* [Theorem 11](superclock.tex) gives convergence in probability of the measures for $\theta=0$ and of clocks and paths through the lifetime for $\theta=1$, under a coupling of the underlying motions independent of the fields. The starts are prescribed vertices approaching any interior point. If $(\gamma_N-2)_+\log\log N\to 2a$ then $c_N=a_0/a_1\to c=e^{-a}$, including zero. Under area normalization the clock tends to $c$ times the critical clock. The expected lifetime given the field still converges to the full conditional mean. Thus convergence in conditional mean generally fails.
* [Theorem 12](dissipation.tex) gives strong convergence in Dirichlet energy, in probability, of every fixed bounded Borel function of the clock-normalized operators on smooth compactly supported inputs. For the area normalization and such an input $f$, the weak limit of the scalar spectral measure puts mass $(1-c)\|f\|_\mu^2$ at zero and has the remaining part $c$ times the critical spectral measure rescaled by $t\mapsto t/c$. At zero retained fraction the latter part vanishes. No individual grid has a zero eigenvalue.
* [Theorem 13 and Corollary 14](sampled.tex) give convergence of the joint measure of sites and their entire conditional laws of motion, with a further height mark when $(\gamma_N-2)\sqrt{T}\to+\infty$. For $0<a<\infty$ the scaled height deficit $H$ from the full-grid extreme level has limiting density $He^{-H}$ on $H>0$. At a given deficit the moving fraction is $(1-a/H)_+$. The moving paths run at critical time $t/c$.
* [Theorem 15](extremes.tex) identifies intermediate height profiles on the range of an independent walk before exit, with a centering $2T-\tfrac54\log(1+T)$ for the maximum up to a tight error. On the whole square the logarithmic coefficient is $3/4$. The argument also bounds a fixed supercritical clock above and away from zero in probability on its natural scale.
* [Theorems 1 and 9](paper.pdf) also treat a common continuum field on any bounded planar open set as $\gamma\uparrow2$. Divide the subcritical circle-average speed measure by $\sqrt{2\pi}(2-\gamma)$. Here clocks converge uniformly through the lifetime in conditional mean in probability. For every fixed positive-length Borel set the ranks of the corresponding spectral projections tend to infinity in probability.

## Method, comparison and limitations

[Ooi](https://arxiv.org/abs/2305.00734) proved a walk limit for a different massive model in an $L^2$ regime. [Chen and Yu](https://arxiv.org/abs/2609.07789) use a positive-power mass bound in their individual-start theorem. Critical chaos can concentrate more strongly. [Biskup, Gufler and Louidor](https://arxiv.org/abs/2010.13939) already give the critical discrete **measure** limit and height information accounting for the finite critical window. [Junnila, Saksman and Webb](https://arxiv.org/abs/1808.06838) give the continuum measure inputs. [Pain](https://arxiv.org/abs/1703.09792) obtains closely related deterministic rates for branching random walks. [Cortines, Louidor, Ma and Svejda](https://arxiv.org/abs/2608.13361v2) study aging and discuss walk sampling on shorter scales. We make no priority claim for the known volume asymptotics or claim of a fixed supercritical aging law.

Weak mass convergence alone misses the cost of concentrating mass on a small set. The [first comparison](barrier.tex) discards a small weighted mass and bounds the rest in squared logarithmic energy, sufficient to [approximate clocks](near-clock.tex) by smoothing. The [second comparison](superbarrier.tex) tracks how many squares meet the random test. A walk sees only order $1/T$ of the available sites. This changes the barrier by half a logarithm and produces the two normalizations. The [energy argument](dissipation.tex) uses convergence from Lebesgue almost every start even when total mass diverges under clock normalization. It controls Borel tests by averaging over field shifts after cutting off small energies. Each test is fixed in advance.

These are paper proofs. Internal reviews checked the Gaussian comparisons, couplings, normalizations, time changes and spectral arguments. Specialist peer review is outstanding. No Lean proof of these results is claimed. To rebuild with TeX Live, Python and SymPy, run

```sh
set -o pipefail
latexmk -pdf -halt-on-error -outdir=/tmp/liouville-transition paper.tex
python3 -B verify.py | diff -u checks.txt -
```

The [receipt](checks.txt) checks algebraic identities and six finite grids only. It cannot certify any stochastic limit.

## Joint clocks and fixed supercritical coupling

[Theorem 16 and Corollary 17](sampled-clocks.tex) add the reference paths, lifetimes and both directions of the clocks from sampled sites. For $0<a<\infty$, on multiplying the excess $\gamma_N-2$ by $b>0$ while keeping the original sample and walk, the limiting choice of constant or moving is common to the entire family. The limiting forward area clocks on the moving part are $e^{-ba}A$ on the same path. On the constant part they are infinite at every positive reference time.

The [separate paper on extremes and aging](Range/README.md) now treats fixed $\gamma>2$, including the pinned infinite lattice and the transition to equilibrium on a torus.
