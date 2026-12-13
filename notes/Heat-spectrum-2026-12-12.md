# The spectrum of optimal stirring at a fixed cost · 12 December 2026

[Integrated manuscript](../stochastic-wall-transport/sharp/paper/Heat-Transport.pdf) · [Editable source](../stochastic-wall-transport/sharp/paper/Heat-Transport.tex) · [Reproduction](../stochastic-wall-transport/sharp/README.md) · [Exact certificates](../stochastic-wall-transport/sharp/certificate/README.md)

**Status.** AI-generated proof proposals, including a computer-assisted theorem verified internally by two implementations. External mathematical review, formalization and assessment of priority are pending.

## The finite question

The [earlier dimension paper](../stochastic-wall-transport/dimension/README.md) put the maximum heat flux for three dimensions at $B=100$ between 11.056287 and 11.056965. The corresponding lower bound in four dimensions was 11.056369. The overlap left the strict comparison open. The integrated finite proof resolved it at $B=100$; a later [standalone exact certificate](../stochastic-wall-transport/dimension/b1000-gap/README.md) now also proves that a fourth dimension helps at $B=1000$.

For the gradient-constrained model the proposed answer at this budget is

$$
S_2<S_3<S_4=S_5=S_6=\ldots .
$$

At $B=100$, the increase from three to four is between 0.00008851112120675 and 0.00008851112120677. This is a small quantitative effect that distinguishes two different optimizing structures. Four squared frequencies are necessary in each of dimensions two and three. Five are necessary from dimension four onward. The [table and intervals](../stochastic-wall-transport/sharp/README.md) give all frequencies and bounds. The comparison holds on the wider intervals of Theorem 11. The claim of equality above four is confined to the much smaller certified neighborhood. The [small-budget theory](Dimension-2026-12-12.md) already shows that dimension five can help elsewhere.

## Proof dependencies

- Start with the steady mean equation motivated by [Flandoli, Lange and Nobili](https://arxiv.org/abs/2611.41078), with unit height and diffusivity, horizontal periods $2\pi$, fixed plate temperatures one and zero, no-slip divergence-free modes and horizontal-area-normalized cost at most $B^2$. The fixed-shape upper estimate and the varying-shape optimization use different hypotheses. The latter is a design question formulated in this project.
- A vertical trial removes mixed covariance from the upper estimate. Horizontal Fourier decomposition and the least-cost incompressible lift reduce the optimization to clamped one-dimensional profiles. Pairs of phase-shifted modes realize the reduced value. The dual trial is a mean-one temperature gradient.
- The [finite proof](../stochastic-wall-transport/sharp/paper/finite.tex) controls the part of each profile outside its polynomial projection. Positive rational pivots give a lower bound for the continuum quadratic form. A quadratic chord correction covers entire intervals of squared radii and a direct tail estimate covers the rest. No numerical eigenvalue decision enters the certificate.
- Strong convexity controls the exact dual optimizer from the primal and dual gap. A strict loss excludes unused radii, then one witness per deletion proves necessity. On the relaxation allowing every positive integer squared radius the only active values are $32,33,441,2466,2467$. All five occur on the three-dimensional horizontal integer lattice. This proves equality in the higher dimensions.
- The eigenfunction representation and six collision-free sumset checks give exactly eight independent real inputs in dimension three. The [interval argument](../stochastic-wall-transport/sharp/paper/interval.tex) compares the perturbed dual with the original one and completes a square on the mean-zero subspace. For the lower bound after perturbation it uses the physical four-dimensional problem, since the larger relaxation alone bounds it from above.

## Beyond the finite calculation

Let $b=B^2/2$, $L=\log b$, $D=L-\log L$, $M=b/L$ and impose a maximum horizontal frequency $K$. Theorems 5–7 in the integrated paper address three refinements of the earlier scaling law.

1. The accuracy $b/S_K=32D^2+O(L)$ requires and is attained by $\liminf K/M>0$. For $s=\sqrt{M/K}\to\infty$ and $s=o(L)$ the extra term is $[128(J/48)^{3/4}+o(1)]sL$, with $2.335736\le J\le2.336675$.
2. Under the same assumptions on $s$, set $Y=\log(L/s)$ and $Z=2\pi^2 N/L-Y-5\log Y$, with at most $N$ distinct radii. Reaching the order $O(sL)$ requires and suffices that $Z$ stay bounded below. To match the coefficient it must tend to positive infinity, which also suffices.
3. The limiting correction depends on the scaled ceiling $K e^{-t}$ with $\sqrt{32}\,t e^t=b$. The proof gives a sufficient saturation point and a small-ceiling law. Earlier parallel work already treated [uncapped convergence and rank](Resolution-and-testing-2026-12-12.md) and [the convergence rate](Stochastic-heat-2026-12-12.md). The [separate degree-five enclosure](Heat-correction-degree5-2026-12-12.md) is tighter than the self-contained enclosure in this version. The exact constant and the first saturation point remain unknown here.
4. A later [endpoint supplement](Endpoint-count-2026-12-12.md) closes the $s=O(1)$ radius-count question: matching the unrestricted resistance to $o(L)$ is equivalent to $2\pi^2N/L-\log L-5\log\log L\to+\infty$. Its proof and two fresh reviews are separate from the finite-budget certificates.

## Verification and failed paths

Six research roles covered analysis, alternate formulations, computation, literature, attempted disproof and independent reconstruction. Two exact programs replayed the same 16 polynomial witnesses with different bases, pivot orders, rounding and interval subdivisions. A first draft of the second implementation confused a constant monomial coefficient with a cell average. The discrepancy disappeared after integrating the full polynomial. Both final versions agree on bounds, exclusions and deletions. Two further rational calculations checked the interval comparisons. The shared inputs and the mathematical reduction remain common dependencies. The high-budget proof requires separate human scrutiny, particularly the localization errors in [the limiting argument](../stochastic-wall-transport/sharp/paper/frontier.tex) and separation of coincident growth rates in [the frame proof](../stochastic-wall-transport/sharp/paper/Shells.tex).

A sharp one-wall inequality cannot simply be applied to the nearer-wall distance over the full slab. The clamped polynomial $z^2(1-z)^2$ at frequency 5 violates that bound. Tapering the two wall contributions prevents double charging. In the count argument triangular truncation need not preserve operator norm. Full rectangular blocks are essential. The finite-budget trials using a raw logarithmic grid can lose to consecutive frequencies, even though that grid is useful for the asymptotic proof.

For the reserve problem, an independent parity and signed spectral calculation recovered uniform gains of $8/3$ and $32/9$ in units $2^n/n^3$ above the real-valued parity formula. The [weighted covering study](../twofold-cube-coverings/weighted/README.md) already gives stronger coefficients of $4$ and $16/3$. Its table remains the reference.

## Next experiments and proof obligations

1. Sharpen the new $B=1000$ separation and determine the optimizer support. The exact certificate proves only $N_3<N_4$; it does not prove uniqueness, support minimality or deletion claims.
2. Determine whether the five certified radii at $B=100$ admit a frame in fewer than ten real coordinates. Orthogonality between functions need not imply orthogonality between their coefficient spaces. Test lattice sum collisions before imposing that stronger condition.
3. Independently formalize the endpoint count supplement, especially the inherited strip-gap-to-convolution implication and the full projector-rectangle estimate. The internally reviewed proof now resolves the earlier $s=O(1)$ gap, but it has not received external review.
