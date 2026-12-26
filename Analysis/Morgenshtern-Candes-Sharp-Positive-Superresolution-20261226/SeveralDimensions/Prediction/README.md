# Off-grid Fourier prediction in fixed dimension

**Research checkpoint and handoff · 26 December 2026**

[15-page manuscript](paper.pdf) · [Source](paper.tex) · [Background](prior.tex) · [Grid problem](../README.md) · [Project index](../../README.md)

## What is proposed

Suppose a sensor provides a noisy box of low Fourier coefficients of point sources in an image. Sources can nearly coincide. Their strengths can be arbitrarily large and even cancel. The proposed algorithm predicts sharper images with a worst-case error governed by how many sources can crowd into one neighborhood. It does not have to locate the sources first. Even when the data are exactly representable, rounding the positions to a grid could give arbitrarily bad predictions.

Fix \(k\), let \(1\le r\le f\le H\) be integers, and take any finite complex point measure on the unit \(k\)-torus with at most \(r\) sites per closed axis-parallel cube of side \(\min(1,B_k r/f)\). Here \(B_k\) is a sufficiently large dimension constant. Observe its moments through max frequency \(f\) with either flat or tensor triangular gains. The observed numbers have rational real and imaginary parts. The sites, masses and errors have no arithmetic restriction. A single deterministic algorithm returns rational complex predictions through \(2H\). For every \(f\le h\le H\) the proposed sharp worst-case gains are

| Error in and out | Power of \(h/f\) |
| --- | --- |
| Normalized root-mean-square error of Fourier coefficients | \(2r-1\) |
| Spatial \(L^p\) observation error to tensor Fejér image \(L^p\) error, all \(1\le p\le\infty\) | \(2r-1+k(1-1/p)\) |

Constants are exponential in \(r\), independent of the total population. The noise level can be unknown or zero. Bit complexity at fixed \(k\) is polynomial in \(H\) and input bit length with degree independent of \(r\). The powers are necessary even for positive truths. The [one-dimensional paper](../../Prediction/README.md) gives the tighter count condition with any fixed \(\kappa>1\).

The output can be a dense moment array, with no promise of sparsity, positivity or labels. Complexity exponents are large and no claim of practical speed is made. The [literature comparison](prior.tex) distinguishes the proposed result from existing multivariate stability, interpolation and flat-extension results. Originality requires further checking. No external review or submission has taken place.

## Proof map

1. [Local solver](local.tex). Given the first polynomial moments of at most \(r\) sources in a cube, learn a functional on polynomial tests of higher degree. A linear program searches for a bounded map from sampled derivatives to interpolation coefficients. Kergin interpolation at the unknown truth proves feasibility. A product vanishing on the truth controls the error for any computed map. The remainder costs another \(r\) derivatives, for \(2r-1\) in all.
2. [Charts](charts.tex) and [feedback](moderate.tex). Recover local moments by iteration. Smooth partitions have enough flat derivatives at the joins for exponential accuracy, with uniform control of the low derivatives. A filter makes the update contractive. An approximation to a test is charged against the true local moments by polynomial interpolation. Charging against total variation here would break the argument for complex sources. For [small cutoffs](small.tex) use a separate Laurent polynomial program with one common output.
3. [Rational extension](flat.tex). A rational observation extremely close to the truth has an exact rank plateau. The proof uses bounded polynomial interpolation from local stability and a lower bound on nonzero rational minors. The plateau gives commuting invertible shifts.
4. [Spectral argument](spectrum.tex). For a joint spectral point, annihilate every true site far from it by a product \(Q\) of coordinate differences. On its block \(Q(T)\) has a controlled inverse. The corresponding true Hankel matrix has rank bounded by the number of nearby sites. An operator norm comparison forces the entire block dimension to obey this bound. Arithmetic separation from two Kronecker matrices ensures disjoint counting and forces all joint points onto the torus. The extension is thus a sum of derivatives of controlled local order.
5. [Decision and sharpness](finish.tex). Compare the two rational predictions. Rejection at very small noise supplies a lower bound on the error that absorbs the additive tolerance. Forcing shared rational data between two positive alternatives proves necessity of both powers. Translated copies cancel edge terms to avoid logarithmic losses in the flat low image.

## Checks and limits

The [full review](reviews/sr-review-xp.md) and [rank and switching review](reviews/sr-review-xp-flat.md) are internal agent audits. Each includes a further mixed-block test. Minor clarifications about domains, padding the list and Euclidean norms were incorporated after those reviews. Reviewers contributed to parts of the development. Earlier records include the [continuous local program](reviews/sr-multi-continuous.md), [longer rigidity proof](reviews/sr-multi-tiny.md), [audit suggesting the shorter spectral comparison](reviews/sr-review-multi-tiny.md) and [alternative projection argument](reviews/sr-multi-flat.md). Use the manuscript for the current statement and constants.

The [exact checks](flat.md) compare 4,692 moments, 4,110 outside the input boxes, including nearly colliding sources, mixed derivatives, algebraic orbits and corner failures. A separate example passes the rank test with points off the unit torus. The tiny-error hypothesis is essential to the rigidity claim. See [Lean scope and assumptions](formal/README.md) for the conditional algebraic implications that have been formalized. The analytic estimates and full algorithm have paper proofs. There is no implementation of the large moderate-error LP.

Run with TeX Live, Python 3 and the pinned Mathlib checkout described in the formal directory.

~~~sh
latexmk -pdf -halt-on-error -outdir=build paper.tex
python3 -B flat.py | diff -u flat.txt -
bash formal/check.sh /path/to/mathlib4 | diff -u formal/receipt.txt -
~~~

## Continuation

The next question is positive realization at these powers. At very small error, investigate flat positive semidefinite Toeplitz data and exact extraction of unitary spectral atoms. At other error levels, minimize the distance from local predictions to positive atomic moments, in a norm preserving the spatial estimates at every scale. A fixed-dimensional polynomial maximization oracle should permit recovery with polynomial dependence on precision bits. A direct projection in global Euclidean norm loses the spatial guarantees. Further problems include the density threshold in higher dimension and sharp bounds for noncollinear configurations. Preserve the shared repository record under the root instructions. Publication authorization covers this research repository only.
