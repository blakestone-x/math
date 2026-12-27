# Research record · 27 December 2026

[Manuscript](paper.pdf) · [Overview](README.md) · [Previous program](../HANDOFF.md)

## Wider window on 27 December

[Theorem 8](cm-cube.tex) improves the logarithmic exponent from one to two thirds over both fields. The vector of transverse coordinates has a box of side proportional to 1/√q. Only the radial variable requires accuracy of order 1/q. A small complex polydisk permits a common Poisson representation of the clipping corrections. Count the multiplicative variables by ordered letters, keeping a square letter distinct from two singletons, with a 1/q weight per transverse letter. This controls both the children of a fixed parent and all products using a particular diagonal. The total log cost is O(q + k log n) and we take R = (n/log n) to the one-third power. [Audit](reviews/cm-cube-review.md). The dependency map below refers to the initial bound.

Next determine if the degree-k moment requirement on every input monomial can be reduced. Counting commutative monomials in q coordinates instead of ordered letters can help the local expansion but leaves the ambient n-variable moment problem in sampling. Proving or disproving a polynomial size bound remains open.

## Proof map

1. Use the linear span of the chosen lifts of the unit sphere. Every inner product with a unit vector must be a positive mixture of contractive readings. This condition supplies the linear quotient and its norm for free. The features can be discontinuous. The exact budget of one at contact is the main difficulty.
2. [Inversion](inversion.tex). In a \(q\)-dimensional Gaussian image condition on the exact value of the image of the supporting vector. Separate the axial normal variable from the transverse chi-square variable. Imaginary translation followed by a reciprocal gamma multiplier inverts the moment bias on polynomials. The order matters. A Taylor truncation of the normalized \((1-\cos ds)/s\), adjusted to have zero slope at one, gives the initial profile. An earlier version required \(q\) of order at least \(R^2\) for operator radius \(R\). Adding a polynomial damping factor cancels the cost \(\exp(C|v|^2/q)\) in the complex integral for the reciprocal multiplier. Now \(q\) need only exceed a large constant times \(R\), giving \(q,R,k\) of order \(n^{1/3}\).
3. [Positive representation](cubic.tex). A naive polynomial sum of squares in the raw variables fails even locally, by polynomial identity and oddness. Introduce scaled monomials as additional coordinates. The square of each higher coordinate has a cubic identity on the graph. For a moving contact the affine parts must also be canceled. The compensating term \(\varepsilon w_\alpha^* w_iw_\beta\) does this at every center. Sign averages of a cubic arc provide the mixed term and use only a small part of the coefficient of each square. A separate scalar convex hull deals with the exterior of two tiny balls. All slots are fixed as the center moves.
4. [Sampling](sampling.tex). The window has probability at least \(n^{-Cq}\). A product basis proves uniform fourth moment bounds there. This gives mass on both sides of every nontrivial hyperplane through the conditional mean, even after discarding individual matrices with large operator norm. The target mean must retain the **uncut** law. Hyperplane counting and double sampling give a simultaneous list. Its conditional weights can vary with the supporting direction.
5. [Complex extension](complex.tex). A circular Gaussian uses two real axial coordinates and a gamma variable of shape \(q-1\). Work on a phase slice only after matching the [polynomial tests](complex-inversion.tex) in the original coordinates. The real part uses the same proof. For the imaginary part, an early construction used tilted patches of opposite slope with two scales to cancel an extra quadratic. A simpler independent argument uses two imaginary offsets on a single parabolic patch. The reading is linear in the desired imaginary difference and loses only a multiple of the corresponding real square. The monomial list must now include degree \(k\).

## Audit, correction and reproduction

A draft Fourier inverse had omitted the exponential factor \(e^a\). Evaluation at degree zero already detects the error. The corrected prefactor \(e^a\Gamma(a)/(2\pi a^{a-1})\) integrates to one against the oscillatory kernel. Stirling now gives size \(O(\sqrt q)\) before integration. See the [real proof review](reviews/inversion.md) including the tangent obstruction in the companion paper. These reviews are by agents in the same research session. They do not establish priority or replace external refereeing.

~~~sh
out=$(mktemp -d)
latexmk -pdf -halt-on-error -interaction=nonstopmode -outdir="$out" paper.tex
python3 -B verify.py | diff -u checks.txt -
python3 -B cm-independent-complex.py | diff -u complex-checks.txt -
bash formal/check.sh /path/to/mathlib4 | diff -u formal/receipt.txt -
~~~

The [exact checks](verify.py) cover 918 univariate axial monomial tests through weighted degree 33 including 5,814 rational coefficients, and 3,125 moving-contact examples. They test the algebra of the reciprocal multiplier after Fourier inversion. They do not certify the integral or the global analytic bounds. See the [Lean scope](formal/README.md) for nine universal algebraic statements.

## Context and next experiment

Compare Gouveia, Parrilo and Thomas [arXiv:1111.3164](https://arxiv.org/abs/1111.3164), especially the factorization theorem, and the [companion literature discussion](../discussion.tex). Here there is one common fixed radius, and only sections through zero and linear projections are used. The smaller analytic factors are ruled out by the companion obstruction. General cone lifts have a different cost model. Searches on arXiv for Euclidean balls, sections of products, exact lifts, isometric subquotients and slack operators did not identify a quantitative result for this precise problem. Search results were limited. Neither the general methods of moment inversion and finite cubature nor the use of polynomial sign counting are claimed as original. The proposed contribution is the exact bound with one fixed smooth plane.

For a polynomial bound the current method has two barriers. For an odd polynomial bounded by one on a diameter of length \(8R\) and equal to one at radius one, the Bernstein derivative inequality at some point of \([0,1]\) forces degree at least a constant times \(R\). Even matching arbitrary tests only up to half that degree forces a rank lower bound on support size by squaring a polynomial vanishing on the list. Instead of full cubature try correlated sparse families whose high moments cancel identically on the sphere, or a direct decomposition into bounded functions using a larger number of cross-coordinate features of bounded degree. A first test is to compute the rank of the span of \(K_{By}(Bx)\) as \(x\) varies, after reducing by \(|x|^2=1\), and determine whether restricting the matrix law can lower this rank while preserving the conditional identity and uniform bounds. The [tangent obstruction](../tangent.tex) precludes using a fixed recursive Euclidean direct sum of an intermediate space.

Direct mathematical checkpoints on main are authorized under [AGENTS.md](../../../../../../../../AGENTS.md). Preserve concurrent changes, refresh main and verify publication. No journal submission, outreach or announcement is authorized.

## Second audit

[Separate mathematical review](reviews/complex.md) of the real damping estimate and both parts of the complex proof. The [independent exact implementation](cm-independent-complex.py) checks 924 Gaussian inversions in two axial variables including 4,914 rational coefficients, and 324 complex support evaluations. [Expected output](complex-checks.txt).
