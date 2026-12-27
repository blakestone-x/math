# Joint eigenvalue laws for white-noise Hamiltonians

**27 December 2026 · Proposed theorems for independent evaluation**

[Manuscript](paper.pdf) · [Editable source](paper.tex) · [Internal reports](reviews) · [Prior work](reviews/anderson-prior.md) · [Level statistics](reviews/spacing-prior.md) · [Handoff](../../HANDOFF.md)

A noisy potential changes the natural frequencies of a system. One random offset would move all its energy levels together and leave every gap unchanged. The question is whether random changes to the shape of the potential can move several levels independently. We propose a positive answer even when finitely many measurements of the noise have been disclosed.

## Results

* [Theorems 1 and 4](anderson-density.tex) and [Corollary 3](embedded-schrodinger.tex) address white-noise Schrödinger operators in one, two and three dimensions. Almost surely every point eigenvalue is simple. For every fixed Lebesgue null set in $\mathbb R^k$, almost surely no tuple of distinct point eigenvalues belongs to it. This includes dense point spectra and holds even after conditioning on the ambient low-frequency noise in a bounded band and finitely many further Gaussian coordinates. In full space in dimensions two and three, the separate [localization theorem](Edge/multiscale.tex) now supplies existence on a deterministic low-energy half-line.
* [Theorems 7](anderson-chamber.tex), [9](anderson-periodic.tex) and [11](anderson-magnetic.tex) give equivalence to Lebesgue measure on the full ordered chamber for the first $k$ eigenvalues in finite volumes, with positive local lower bounds. See the statements for boundary hypotheses, magnetic regularity and differences under conditioning in one dimension.
* [Theorem 12](anderson-surface.tex) answers the tuple question on p. 12 of [Bailleul, Dang and Mouzard](https://arxiv.org/abs/2201.04705v3) on closed surfaces. All ordered initial tuples have equivalent laws on their chambers, also under arbitrary fixed finite Gaussian conditioning. The proof uses heat regularization and the positive logarithmic counterterm in the bare Hamiltonian. The paper explains a sign discrepancy in that version of the reference and shows why subtracting the same quantity on the bare operator fails.
* [Theorems 13](quantitative.tex) and [17](conditional-minami.tex) on each fixed closed surface give smooth positive **factorial moment densities** away from collisions, polynomial bounds on integer combinations of fixed length and a conditional quadratic Minami estimate. For intervals $I\subset[-L,L]$ of length at most one, the conditional expectation of $N(I)(N(I)-1)$ is at most $CL^C |I|^2$ for $L\ge2$. The constants may depend on the surface, the fixed potential and the observations. We assert neither uniformity in growing volume nor smoothness through the diagonal. Smoothness of the factorial densities does not by itself give smoothness for a particular ordered selection.

## Main ideas

The [additive proof](embedded-schrodinger.tex) compares two equations directly on eigenpair data. It uses no differentiable parameterization of the spectrum. A shared exponential transform turns the noise into a rough leading coefficient. If a sum of squares vanishes, a trace identity gives extra regularity for a sum of gradient squares. Annular tests of the noise force the corresponding gradient tensor to vanish and yield the next identity weighted by energy. Iteration gives a Vandermonde system.

The [quantitative extension](bands.tex) does this on narrow spectral bands, allowing every vector in a band. It produces a direction of noise that moves each band almost as a whole with its prescribed sign. A [complex Gaussian translation](smooth.tex) gives rapid Fourier decay for local counts. The [gap argument](spacing.tex) uses the slopes of gaps together with the curvature of partial sums. When the mean noise has been disclosed, we count the parameters where a level crosses a fixed energy and apply the same argument to a finite matrix of those parameters.

[The interval paper](Divisors/README.md) uses a different method to obtain the sharp order and limiting law for small differences of sums.

## Verification and correction record

Two internal readers independently found an insufficient bound in an early draft of Lemma 15. The estimate $O(r^{-1})$ on all bounded terms after differentiation was too large. The [corrected proof](bands.tex) groups the common potential before estimating, uses Hölder cancellation on the energy terms and the narrow band bound on the residuals. The support function evaluation now normalizes tests to unit total trace norm. The [reports](reviews) record both earlier objections and checks. They are internal mathematical reviews. There is no external referee report or Lean certification of this paper.

With TeX Live, Python and SymPy run

```sh
set -o pipefail
latexmk -pdf -halt-on-error -outdir=/tmp/anderson-joint paper.tex
python3 -B verify.py | diff -u checks.txt -
```

[Exact finite checks](verify.py) cover partial sums and crossing projections in sizes two through nine. They provide [algebra checks](checks.txt) only.

## Extreme eigenvalues and self-intersections

[The Edge manuscript](Edge/README.md) proposes a corrected Poisson limit, Gaussian fluctuations of rare wells, sharp tails for the integrated density of states, and exact planar self-intersection probabilities and path laws. The heat kernel application treats critical mixed moments and general positive initial measures. See the [specific handoff](Edge/HANDOFF.md) for verification and follow-up.
