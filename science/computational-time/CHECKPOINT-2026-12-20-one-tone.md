# Checkpoint · 20 December 2026 · What a second frequency reveals

Research begun December 20, packaged December 21 in Chicago. See [release 10](v10/README.md) and the [diagnostic transcript](v10/verification.txt). All results below are proposed mathematical proofs. They have had internal checking, with no external review, formal certification or priority finding. The physical origin of time remains open.

## The strongest result to check first

Take a real contrast $a$ supported in the unit ball, $\|a\|_\infty\le b$, and illuminate the scalar three-dimensional medium $-\Delta u=k^2(1+a)u$ from any one direction. Write $M(k)$ for the forward far-field amplitude of the scattered field divided by $k^2/(4\pi)$. Take $0<k_2\le 1/(40\sqrt{1+b})$ and $k_1=k_2/2$. The [proposed estimate](v10/acoustic.md) is
$$
 \frac12 X^2 \ \le\
 \frac{\operatorname{Re}(M(k_2)-M(k_1))}{k_2^2-k_1^2}
 \ \le\ \frac32 X^2,\qquad
 X^2=\iint\frac{a(x)a(y)}{4\pi|x-y|}\,dx\,dy.
$$
The mean contribution cancels. The next term is positive, and the **relative** error can be controlled regardless of how small $X$ is. Both raw magnitudes cannot vanish unless $a=0$. Under a fixed $C^m$ prior the worst-case amplitude consistent with empty readings to tolerance $\delta$ has order $\delta^{m/(2m+5)}$. Localized bumps with vanishing moments saturate the bound even for all angles and an entire fixed positive band. The known radius sets the length unit. The contrast must remain real and independent of frequency. Loss, dispersion, varying mass density, calibration drift and separation of incident and scattered waves present distinct problems. For zero mean the raw signal can begin at fourth power in frequency.

[Bonnet-Ben Dhia, Chesnel and Nazarov](https://arxiv.org/pdf/1410.8382#page=8) discuss non-scattering and finite-direction observations. The forward-pair result rules out low-frequency accumulation for one plane wave and forward observation in the stated material model, even with varying incident direction. General matrix singularity under coherent superpositions remains open here. [Norris](https://pmc.ncbi.nlm.nih.gov/articles/PMC4985038/) discusses low-frequency extinction and neutral inclusions. Low-frequency expansions themselves are established tools.

## Three controls on the interpretation

1. **One frequency.** [A real radial perturbation](v10/radial.md) of size comparable to $N^{-m}$ can cancel the first $N$ angular degrees at a prescribed single energy. The far-field bound in 3D is $(C/N)^{2N}$. Prescribe zeros in the Laplace transform of [Simon's amplitude](https://arxiv.org/abs/math/9906118), solve the nonlinear characteristic equation and use paired Darboux transformations to maintain regularity at the center for nonzero energy. Compare the [radial factorization literature](https://arxiv.org/abs/2402.06321) and [fixed-energy results](https://arxiv.org/abs/2501.05889). Check the tail and the inverse transformations especially carefully.
2. **Different equation.** For a fixed real Schrödinger potential the [boundary identity](v10/zero.md) gives strict monotonicity of one plane-wave pairing in a common gap when the Dirichlet operator is positive. Across coordinate directions the optimal power is $m/(2m+d+4)$. The [3D scattering proof](v10/scattering.md) uses a positive quadratic kernel after a finite correction. For either material model, any two distinct positive frequencies and a common open angular patch admit a finite list of readings giving the sharp power on a fixed $C^m$ ball. The list away from the explicit low-frequency protocol is existential.
3. **Unknown reference.** [Two real oscillations with opposite signs](v10/rotation.md) can still have exponentially close data on a band. Rotation interchanges the media, forcing an exact selection rule on the difference of nonlinear operators. Ordinary scattering amplitudes even admit a bound $(C/N)^N$. The small-ball argument extends the boundary obstruction to all exterior wall deformations in the stated range. [Isaev, Theorems 2.3 and 2.4](https://arxiv.org/pdf/1012.2193#page=4) give an entropy argument for real pairs and a stronger explicit complex example against zero. Here the proposed real-pair obstruction replaces the threshold $2m$ by $m$ for classes containing these pairs. Constants for a background with a vacant ball can depend on its size. The comparison against zero on an interval has a different answer. See also [Isaev on scattering](https://arxiv.org/pdf/1012.5526#page=3).

## Where the investigation started

The [global shape argument](v10/one-tone.md) proposes that the lowest eigenvalue along one designed shrinking family on a labeled open wall patch determines a smooth compact connected manifold, its topology, metric and potential up to isometry. It needs infinitely many exact readings, calibrated normal distances and a specially encoded family. Its central reduction goes from shape derivatives to the Laurent series of a boundary map and thence to wave data. It invokes [Kurylev, Oksanen and Paternain](https://arxiv.org/pdf/1509.02645#page=3). A [separate Robin result](v10/robin.md) is compared with earlier full-spectrum work in [context](v10/context.md).

On a known Euclidean domain [order three](v10/third.md) suffices for a density and potential. A single mixed third-order slice removes the ambiguity left by second-order data, which permits an infinite-dimensional family even with a known collar. Each order is a multilinear form on boundary functions. The [review of release 9](v10/review.md) and [noise result](v10/stability.md) distinguish two unlabeled curves from an entire bounded window of distinct peaks.

## Checks, adverse results and next question

The release includes eleven executable checks. Two share a radial solver. Run the [driver](v10/verify.py) with assertions on. Finite checks cannot establish the theorems.

- Four layered balls gave ratios between 0.999771 and 1.000165 using spherical wave matching. One contrast had zero mean. These interface examples test the bounded-contrast inequality.
- At $E=0$ omitting the nonlinear term in the radial construction left a constant-mode error above $2.4\times10^{-7}$, against under $5.2\times10^{-12}$ with it. At $E=0.8$ a cutoff at $t=6$ left a spurious residual near $6.4\times10^{-10}$. Continuing to $t=10$ and resolving all interpolation knots brought the finest-grid residual below $2.2\times10^{-12}$. The last refinements are nonmonotone. No interval enclosure is claimed.
- The third-variation example at amplitude $0.08$ fell below the numerical conditioning guard of 0.25 for the minimum sampled weight, although positive on the grid. The retained positive stress case uses $0.06$. The analytic ambiguity construction uses sufficiently small perturbations.
- In the [nonsymmetric example](v10/example.md) changing one high-frequency measurement by $10^{-8}$ changed one potential estimate by 3.02. This concerns the fitted estimator. There is no general stable manifold recovery claim.

**Recommendation.** Circulate the first three sections of the acoustic proof for technical review before making a novelty claim. Independently audit the weighted characteristic estimate and Darboux restoration at one energy. For practical use the next question is whether one can bound the required directional count and the constants at moderate frequencies, where the raw forward signal is larger. No external submission or correspondence has been made.
