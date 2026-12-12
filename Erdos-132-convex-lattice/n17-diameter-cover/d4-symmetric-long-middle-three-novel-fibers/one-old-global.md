# Globally finite phases with exactly one old arc hit on each nonreflected endpoint

**Proposition.** In the long symmetric chamber \((a,b,a)\), \(b>a\), assume a true crossing reveals exactly three novel arc labels and each endpoint uses exactly one old arc incidence. If the crossing is not reflected about the short-arc bisector, there are only finitely many possible pairs of its two angular parameters. The statement concerns this subcase, stronger there than finite fibers for a fixed first angular parameter; it neither enumerates these pairs nor proves that none extend to seventeen points.

Use the [three-novel finite-fiber toolkit](README.md), including the coordinates \((\lambda,\mu,D,H)\), the two affine arc rows and two radial rows, and their full rank in a nonreflected profile.

## A geometric pruning

Reflect the upper crossing endpoint about the arc bisector to compare its increasing arc list in anchor order with that of the lower endpoint. Both lower-side points lie strictly on the inward side of every chord line joining two anchors. Indeed the chord line's outward unit normal points along the angular midpoint and its projection is the cosine of the half-angle gap. Each lower-side point has larger absolute angular deviation than the half-angle gap, within \((0,\pi/2)\) by the lens conditions; its radius is less than one, so its projection is strictly smaller. If two lower-side points have equal squared distances to two distinct anchors, they either coincide or are reflections about their chord line. The latter is impossible for two points strictly on the same side. Thus equality at two positions of the increasing lists forces coincidence, and the original crossing must be reflected.

The ordered label enumeration from the companion toolkit yields 169 arc profiles in the one-old-each subcase. The test of two corresponding equal entries after reflection removes 100 unequal list pairs; 17 more are the genuine mirrored list pattern and outside this proposition. There remain 52 ordered arc profiles, generated directly by the verifier. Note that equality of the full lists is the only excluded reflected pattern; the 52 remaining profiles can be overinclusive.

## Exact dimension test

Both radii must use nonunit labels from the complete palette. For each of the 52 profiles and each of the \(7^2=49\) ordered radial choices, use two charts, one for each possible third row augmenting the two affine arc rows. Let \(\Delta\) be that three-row determinant. Work only where \(\Delta\ne0\). The companion rank theorem guarantees these two charts cover every physical point. Use the exact Cramer numerators and keep the fourth linear row as a consistency polynomial after clearing denominators.

For clarity, put \(T=1-\mu^2\), \(J=\lambda^2-1\), \(K=D\Delta\). The four short-chord numerators over \(D\) are \(2(D-\mu J-\lambda T)\), \(4T\), \(2(D-\mu J+\lambda T)\), and \(4\lambda^2T\); the diameter numerator is \(D\). After reconstruction all arc and radial squared values have denominator \(K\). If \(N_0,\ldots,N_3\) are the four arc numerators, use \(X'=N_0+N_3-N_1-N_2,\ Y'=N_0-N_3\). Then \(X=X'/[4(1-\mu)K]\) and \(Y=Y'/[4\lambda K]\). Its radius norm after clearing denominators is
\[
 D\lambda^2 T(X')^2+D(1-\mu)^2J(Y')^2-
 16\lambda^2(1-\mu)^2 T J K\,N_\rho=0.
\]
The crossing norm uses the difference of each endpoint numerator coordinate and substitutes \(N_\rho=K\). In each chart the remaining necessary polynomial system is the unused linear-row consistency and these three metric equations.

Strip from each nonzero polynomial only factors of the known nonzero product \(\lambda\mu D T J\Delta\), and compute the exact bivariate gcd of the stripped polynomials. All 5,096 charts have constant gcd; every chart calculation uses integer coefficients, with neither interval approximations nor sampling. A constant gcd implies finitely many possible common zeros over \(\mathbb C\): over \(\mathbb Q(\lambda)[\mu]\) it is also a unit, so a polynomial Bézout identity after clearing denominators gives a nonzero polynomial in \(\lambda\) vanishing at every common zero. For each of its algebraic roots, if all equations vanished identically in \(\mu\), the minimal polynomial of that root would divide every equation over \(\mathbb Q[\lambda,\mu]\), contradicting the constant gcd. Thus every such fiber is finite.

This gives a global finite algebraic reduction in this subcase, with no remaining continuous angle. The polynomial roots and their extension tests have not been enumerated. The reflected one-old-each subcase and profiles with more old incidences remain outside this proposition.

**Replay.** Python 3 / SymPy 1.14: run the paired verifier and compare its stdout to the paired receipt.
