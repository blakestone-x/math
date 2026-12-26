# Continuation after 26 December 2026

## Priority question

Find the sharp leading constant in the nonnegative Fourier inequality of the manuscript. Equivalently, for nonzero nonnegative functions $w\in H^2(\mathbb R^n)$, minimize

\[
 L(w)=\frac{\|\Delta w\|_2^2 \|w\|_2^2}{\|\nabla w\|_2^4}-1 .
\]

Its infimum times $n$ is the optimal Rényi power exponent at order 2. Indeed the second-derivative formula at this order is exactly $nL$. Conversely any nonnegative $H^2$ trial can be cut off and heat smoothed as in the Fourier proof, then used directly as a normalized density at positive time. The manuscript determines the order $n^{-4/3}$. A fixed radial power gives too weak an upper bound. The scale $p=n^{1/3}$ gives leading upper bound 6. The lower bound loses constants in the arctangent estimate.

## An independent trial to examine

This exploratory calculation was outside the internal review. Test a positive linear combination of the first two *radial* Dirichlet eigenfunctions on the unit ball, extended by zero. Let $e_i$ be normalized in $L^2$, positive near zero, with increasing radial eigenvalues $\lambda_i$. Set

\[
 w=e_1+\sqrt{\lambda_1/\lambda_2}\,e_2.
\]

Rellich's boundary identity gives $|\partial_\nu e_i|=\sqrt{2\lambda_i/|\partial B|}$ on the boundary. Their outward derivatives have opposite signs, so $w$ and its normal derivative vanish there. The extension should therefore belong to $H^2$. For positivity, use the radial Wronskian. Its derivative is $(\lambda_1-\lambda_2)r^{n-1}e_1e_2$, negative up to the single interior zero of $e_2$ and positive thereafter. The Wronskian vanishes at both ends. Hence $e_2/e_1$ decreases to $-\sqrt{\lambda_2/\lambda_1}$ and $w$ is positive inside. Orthogonality gives

\[
 L(w)=\frac{(\lambda_2-\lambda_1)^2}{4\lambda_1\lambda_2}.
\]

The standard large-order Bessel zero expansion for the two fixed indices suggests leading constant $2^{2/3}(a_2-a_1)^2\approx4.86$, with $-a_1,-a_2$ the first two negative Airy zeros. This would improve the trial value. It does not imply an optimal constant, radial optimality or log-concavity.

First check whether the radial problem is exactly minimized by this function. After dilation fixing the optimal frequency to one, the variational form is the norm of $(\Delta+1)w$ at fixed mass. Analyze the corresponding fourth-order obstacle problem on a radial positivity interval. In particular, test support in annuli as well as balls. A route to the full problem needs either control of angular concentration or a sharp version of the weighted Bochner estimate.

## Obstacles and checks

1. Jensen applied to the Sun square yields the exact upper entropy endpoint through dimension four. Above four, that lower bound changes sign. This change does not supply counterexamples.
2. The centered trace-free square alone gives a bound on $V/J$ of order $n^{-1/2}$. It cannot explain the sharp rate in the manuscript. The extra weighted identity uses more derivative structure.
3. Generic Fourier shells work for signed functions and break the asserted lower bound. Any Fourier-side attack must use physical-space positivity.
4. The Laplacian energy has two derivatives. A first-derivative rearrangement inequality alone cannot justify restricting to radial profiles.
5. Review older literature on interpolation for positive functions, the spectrum of the clamped plate, and nonnegative quasimodes before any novelty assessment for the Fourier result.
