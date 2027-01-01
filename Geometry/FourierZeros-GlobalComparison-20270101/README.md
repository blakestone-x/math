# The regular dodecagon and the first real Fourier zero in the plane

1 January 2027 · Blake Stone math repository · AI-assisted research with Codex

**[Complete paper, PDF](manuscript/review.pdf)** · [LaTeX and figure sources](manuscript/README.md) · Includes the quantitative stability estimate and the prerequisite arguments.

**Theorem (proposed computer-assisted proof).** Let $K\subset\mathbb R^2$ be a convex body symmetric about the origin, of area $\pi$. For $e_\phi=(\cos\phi,\sin\phi)$ put

$$
T_K(t,\phi)=\frac1\pi\int_K\cos(t e_\phi\cdot x)\,dx,\qquad
\kappa(K)=\inf\{t>0:T_K(t,\phi)=0\text{ for some }\phi\}.
$$

Let $P$ be a centered regular dodecagon of area $\pi$. Then

$$
\kappa(K)\le\kappa(P)=3.831712243963647954\ldots,
$$

with equality if and only if $K$ is a rotation of $P$.

This is an affirmative answer to [Open Problem 1.6 of Georgiev, Gómez-Serrano, Levitin, Platt and Polterovich](https://arxiv.org/html/2609.10517v2) and includes a uniqueness assertion. This manuscript and the accompanying finite calculations are offered for review. The proof is external to Lean. A passing calculation verifies the scalar inequalities in the argument subject to the mathematical reductions. It does not confer acceptance on [Left to Solve](https://lefttosolve.com/p/isoperimetric-fourier-zeros-convex-bodies).

### Conventions and target

Central symmetry cancels the imaginary part of the transform. The boundary of a convex body has area zero, so taking the interior or closure has no effect here. Translating multiplies the transform by a nonvanishing phase. If arbitrary centers are allowed then one must include translations in the equality cases, or first fix the center. For area one and the convention $\exp(-2\pi i x\cdot\xi)$ the optimal distance is $\kappa(P)/(2\sqrt\pi)$.

The [formal target](https://github.com/lefttosolve2/open-math-agents/blob/078a349af09f70b7434c90a6836b5b69994cfc48/statements/isoperimetric-fourier-zeros-convex-bodies.lean) uses origin symmetry, open sets, area $\pi$ and the angular frequency convention here. Its dodecagon is rotated by $\pi/12$ from our reference. The inequality for noncongruent bodies is the [H2 branch](https://github.com/lefttosolve2/open-math-agents/blob/078a349af09f70b7434c90a6836b5b69994cfc48/reductions/isoperimetric-fourier-zeros-convex-bodies.R1.lean). We obtain a strict inequality on this branch.

## Why the final comparison uses one frequency

Set $k=\kappa(P)$. We call $K$ a possible competitor if $\kappa(K)\ge k$. Its transform is positive for $0\le t<k$ and nonnegative at $k$, by continuity and positivity at zero. The initial localization uses the whole frequency disk, including tests strictly inside it. Once localized, we use only the circle at $k$. The decisive test compares averages over the six unoriented side normals, after aligning a Fourier coefficient of the polar curvature measure. At the reference, the average is exactly zero. A separate test varies the weights and the directions in order to control the fifth harmonic.

Three earlier estimates in this repository supply the starting point.

1. [First zero, Section 1](../FourierZeros-Dodecagon-LocalStability-20270101/README.md) locates $k$, proves positivity inside its frequency circle, and gives the exact contacts. The local stability theorem in the later sections is not needed.
2. [Global localization](../FourierZeros-GlobalLocalization-20270101/README.md) and its [refinement](../FourierZeros-GlobalLocalization-20270101/refinement.md) put every possible competitor into a controlled annulus. They give the representation by a probability measure $\mu$ in doubled angular coordinates.
3. [Sixth moment](../FourierZeros-SixthMoment-20270101/README.md) gives $|\mu_6|\ge0.86$, $|\mu_5|\le0.066$ and bounds on the low harmonics. Only its first rectangle calculation is needed here.

The earlier [rotational comparison](../FourierZeros-RotationalSymmetry-20270101/README.md) and [five-moment comparison](../FourierZeros-FiveVanishingMoments-20270101/README.md) explain the origin of the support-measure and cubic estimates. No rotational symmetry beyond the half-turn and no vanishing moments are assumed here.

## Proof

For a possible competitor let $D^2=1-|\mu_6|^2$. After rotating so $\mu_6\ge0$, the condition $D=0$ means the measure is supported on the sixth roots of unity. Its masses still have to be determined. The first part of the argument proves that all five low coefficients have size $O(D)$, including the endpoint $D=0$. Fourier inversion then forces uniform masses when $D=0$, giving the regular dodecagon.

Suppose now $D>0$. The proof uses three real parameters

$$
D,\qquad t=|\mu_5|/D,\qquad q=(1-\Re\mu_{12})/D^2.
$$

The normalization by $D$ is essential. Since $1-\Re\mu_{12}=2\,\mathbb E_\mu\sin^2(6\psi)\le2D^2$, the last parameter is bounded even when $D$ tends to zero. Every bound on the excess normal average will be divided by $D^2$ before any interval is substituted. In particular the calculation never has to exclude the dodecagon by numerical separation from it.

The following four parts form the proof. The inequalities needed in the cover are given explicitly so the finite calculation can be reimplemented.

1. [The angular tests and the normalization](angular.md). Obtain inequalities for the lower harmonics and justify the starting scale, including the equality case.
2. [High frequencies in blocks of six](blocks.md). Control the variance off the multiples of six and the signed cubic deficit. The latter uses a weighted Cauchy–Schwarz inequality with equality for the regular reference.
3. [Two upper bounds and elimination of the fifth coefficient](comparison.md). Compare to the regular reference at the same denominator, and also use a direct upper bound. Varying the angular test absorbs the potentially positive part of the fifth coefficient.
4. [Finite verification and checks](verification.md). Exclude the compact parameter region for $D>0$ by outward-rounded inequalities.

Thus every body satisfying $\kappa(K)\ge k$ must be regular. Equivalently, each nonregular $K$ has a zero strictly before $k$. Rotations of $P$ attain $k$, as asserted.

### Status and reproducibility

The signed comparison, the reduction to three parameters and the verification files are new work in this note. The problem, normalization and previously known comparison of regular polygons are from [the source paper](https://arxiv.org/abs/2609.10517v2). The broader line of research in this repository started with [the instability analysis at the ball](../BenguriaLevitinParnovski-FourierZeroIsoperimetry-SharpCubicLocalInstability-AllDimensions-20261231/README.md). The finite cover here addresses moving and nonsymmetric perturbations uniformly. A Taylor expansion along one prescribed path or the angular mean alone would leave a gap.

Run [verify_all.py](verify_all.py) in this directory with the five sibling directories present. See [verification.md](verification.md) for the commands, certificates and limits of the two interval implementations. The next step is an independent review of the mathematical reductions, in particular the weighted block bounds and the uniform comparison as $D$ tends to zero, followed by formal verification.

**Quantitative follow-up, 1 January 2027.** [An explicit global stability estimate](../FourierZeros-ExplicitStability-20270101/README.md) obtains a uniform quadratic loss near the maximum from the unused margins in this comparison and a transport estimate for the polar measure.
