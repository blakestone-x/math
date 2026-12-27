# Adversarial review of the four quantitative Anderson sections

I reviewed the closed-surface real case of quantitative.tex, bands.tex,
smooth.tex and spacing.tex against anderson-surface.tex and the local regularity
argument in anderson-density.tex. I found one intermediate estimate which
needs an explicit correction as below. With it the argument passes. I am not
certifying the claims for other dimensions, complex operators, or estimates
uniform in volume. The positivity conclusion uses the preceding chamber
result, which is stronger than qualitative equivalence to Lebesgue alone.

## Repair in bands.tex, Lemma qnext

In the paragraph about the frozen equation the bound CU^C r^{-1} on the
bounded terms after one derivative is true but insufficient to deduce the
next M estimate. For beta=3/4, r^{-1} is larger than r^{2 beta-2} = r^{-1/2},
and r^{2 beta-2} is needed for a vanishing rescaled test. Use the following
replacement before “The Y term after contraction” or insert immediately after
the display estimating it.

> In the bounded terms take the contraction before the estimate. The
> potential term becomes div(rho P D b), with b as below. This costs
> CU^C (s^{c1}+r) r^{-1} since b is that small on B_r(x).
> The energy term is the divergence of a vector with polynomial
> C^beta norm and costs CU^C r^{beta-1} by subtracting its center value.
> The residual costs CU^C delta r^{-1}.

All three satisfy the desired bound. In particular this works with merely
bounded real P, for which differentiation of P pointwise would be invalid.
The analogous Y estimate has the right form because subtracting the constant
vector in its divergence part leaves the distribution unchanged. The product
rule for F, factor 1/2 and signs of G and F1 agree. The C^1 interpolation,
testing on smaller charts and dividing by rho and D give a positive power
of s without dependence on the band dimension. In the last test
(Delta psi)_{x,r} = r^2 Delta psi_{x,r}, so transferring that Laplacian
and multiplying by r gives the normalized matrix variable. The rho W part
of Delta W is of lower order. First net test and summation over scales
j,...,2j yield the quoted powers 2^{-j/4} and 2^{3j}.

## Uniform tests and separation

* K0 has moments of every finite order. Use a slightly stronger exponent than
  1-kappa/2 for the Gaussian version of W so Fernique is applicable in the
  separable little Hölder space. For T the Bernstein argument can be applied
  in probability L^p before summation with p arbitrarily large. Multiplying
  by D and applying the divergence representation then costs fixed powers
  of K0. The comparison with the ordinary surface Laplacian gives both Weyl
  inequalities. The local contraction proof works with radii U^{-C} because
  the relative oscillation after rescaling is bounded by a polynomial in U
  times a fixed positive power of the radius. Any chart rescaling loss in the
  remaining Sobolev and cutoff estimates is polynomial. The band residual,
  unlike the coefficient P, actually has an extra factor delta in sup norm.
* The two tests need not be independent of each other or of the conditioning.
  For each deterministic point the disjoint dyadic annuli supply independent
  variables with uniformly positive covariance. Scalar projection costs at
  most the fixed number of nuisance dimensions. The matrix net and spatial
  nets have exponential size in j while each failure probability decays
  as exp(-c j²), including the doubled thresholds. Integer moment
  disintegration gives one full set of conditioning values. A small C² shift
  changes the tests by O(2^{-j}) in block norm. Stability of T uses the
  stronger bound C^{-kappa/2} on the gradient, as noted in the text.
* In qrecover the low-frequency Gram matrix on the observations tends to
  the identity, and the complement contributes O(B^{-1}) in H^{-2}.
  The nuisance scalar tests use dx, since the H^2 test includes 1/rho
  when used with dV. The norm O(r^{-4}) is correct in dimension two.
  The Taylor error after scaling is O(r^{2 beta-1}), including the affine
  expansion of g and the mixed terms. The stated j choice ensures the
  powers of s are positive, and if s is larger use s>=K^{-10}.
* In qsep the dual test is normalized in TOTAL trace norm, justifying the
  constant 1/8 support function of the product of operator balls.
  Diagonalizing each test over the reals suffices since multiplication by h
  and all spectral projections preserve the real space. Integrating D F_j
  against dV gives exactly the power sums of traces. No gap is used inside
  each band. Iterating qnext only k-1 times leaves a fixed positive exponent.
  The centers are separated, so all powers in Vandermonde inversion remain
  fixed. Finite-dimensional separation is justified by compact convexity.

## Fourier localization and complex shift

The proof controls the expectation of the product of spectral traces, which
is exactly the localized factorial measure transform because the narrow
cutoffs have disjoint supports. The zeroth bound costs only a polynomial in L.
For V >= C L all exponents can be chosen first (b,d, then the Gaussian cutoff
p, then A) and omega chosen last. The partition costs polynomially many
pieces. Delta can be taken much less than L^{-1}; hence the product centers
remain in Omega_k(2L).

The independent Gaussian part is inside the orthogonal complement of the
observations. Its removal changes the law by a bounded density even with
growing dimension M as soon as M sigma² is uniformly small. The base operator
need only be defined on samples of that reduced law. Disintegration for
a.e. shift and absolute continuity of the reduced bases suffice even for
uncountably many Fourier arguments, because the spaces use only integer
cutoffs and sigma G has a density in each one. Cauchy–Schwarz handles the
discarded bases using count moments at the actual full-law noise. Truncation
of G, or its two orthogonal components separately, is uniform via Gaussian
tails and min–max. The selected direction and contours need no measurable
selection since the deterministic bound is on the already-defined integral.

There are gaps of polynomial size on the allowed circles because each
excluded eigenvalue rules out an interval of radii of length twice the
required distance, and the count is polynomial. Norm-resolvent control and
the projection bound follow by Neumann series since multiplication by G
is bounded with polynomial cost. For v in the perturbed range,
||(1-P0)v|| <= ||P-P0|| at norm one, also for nonorthogonal P.
The sign tau = -sign theta is correct for H_0 - sigma G and upward
translation, as Im lambda = -sigma Im z <ev,v>. Traces require eigenvalue
bounds only, even in the presence of Jordan blocks, not bounds on matrix
exponentials in operator norm. The k sqrt(R) errors are dominated by the
sum of absolute frequencies. The real Fourier tails are removed before
complex translation. Rescaled derivatives cost V^{dn}, so omega d<1/4
gives arbitrary tail gains. The translated Gaussian's loss is at most
exp(1/2) and the vertical edges have exp(-V^{2p}/2) as additional gain.
Fourier inversion therefore yields arbitrary derivative bounds off the
diagonals. A.e. lower bounds on compact subsets of each chamber for the
first k levels pass to the factorial density by comparison and continuity.

## Spacing and integer estimates

Ky Fan's variational principle gives the needed concavity and the
distributional negative second derivative bound on the open interval.
Differentiating isolated eigenvalues yields the stated negative curvature,
as inner pairs in the first i cancel and the bounded-multiplier sums
converge. On a.e. simple spectra the nonnegative absolutely continuous
piece is bounded by the full curvature measure. The adjacent gap derivative
has variation at most 8i times the multiplier norm. The two one-sided
boundary terms in the BV integration by parts cost 4 epsilon times that norm.
The value set g_i=epsilon has zero derivative a.e. These arguments avoid
any count of eigenvalue crossings.

F and F' correspond to real squares and cross-products. The pointwise
sum-of-squares identity gives a deterministic nonzero sup bound for at
least one. Applying qrecover to the product combinations with polynomial
C^{1+beta} bounds gives qgap, with integer frequency cutoffs uniform on
each dyadic stratum. Squaring the pairings removes all sign choices.
Averaging the Cameron–Martin density over a symmetric segment gives the
inequality in the claimed direction. qstable is required with the pre-shift
K+ at the base, not the post-shift sample, exactly as used. The shifted
simple-spectrum property is valid a.e. by equivalence and Fubini.
Finite sums of polynomial size per stratum and all moments of K+ yield
the linear estimate. An extra constant shift then gives the interval-squared
bound without conditioning, and works under conditioning orthogonal to the
constant. Finally exponential summability in dyadic n only requires a sufficiently
large fixed integer D for separation and another fixed b for resonance.
The slab volume argument works even with some m_i zero. The full first k
tuple has no fixed integer relations by the preceding density results,
including the finitely many small lists left after Borel–Cantelli.
