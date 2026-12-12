# Excluding three-novel, one-old-each nonreflected crossings in the long symmetric chamber

**Theorem.** In the \((a,b,a)\), \(b>a\), degree-four short-arc chamber, no true crossing can simultaneously reveal exactly three novel arc levels, use exactly one old arc incidence at each endpoint, and fail to be reflected about the short-arc bisector. Thus in the three-novel regime a pair of one-old endpoints must be reflected. Profiles with more old incidences, and the reflected subcase, are not excluded here.

Use the [exact dimension reduction](one-old-global.md) and the [three-novel coordinates](README.md). The earlier geometric pruning leaves 52 arc profiles and \(7^2\) pairs of chosen nonunit radial labels. Both affine/radial minor charts give 5,096 systems in \(\lambda,\mu\). In each chart, omit only factors of the nonzero product \(\lambda\mu D(1-\mu^2)(\lambda^2-1)\Delta\). The necessary equations are the remaining radial-row consistency and the two radii and crossing norms.

## Projection and exact specialization

If there is already a nonzero constant condition, the chart is empty. If there is an equation depending only on \(\lambda\), use its factors. Otherwise choose a polynomial of least \(\mu\)-degree and factor it in \(\mathbb Q[\lambda,\mu]\). At a simultaneous root at least one of its factors vanishes. For each such factor take its resultants in \(\mu\) against the other equation polynomials not divisible by that factor, then take the gcd of these resultant polynomials in \(\lambda\). The [dimension test](one-old-global.md) ensures some nonzero resultant for every factor. Polynomial determinants remain necessary even when degrees drop on specialization. Nonzero resultant factors that lack a root in \(1<\lambda<3\) are discarded. This leaves 1,382 chart/factor occurrences, using 85 distinct irreducible phase factors.

For each retained irreducible \(f(\lambda)\), compute the gcd in \(\mu\) of all the stripped equation polynomials over the exact field \(\mathbb Q[\lambda]/(f)\). In this replay every remaining common scalar polynomial is linear or quadratic. An all-zero specialized system or any higher-degree outcome would be reported, not silently dropped. Use each real embedding of \(\lambda\) in its rational isolating interval and both real quadratic branches when present, exactly as in the earlier four-anchor checker: represent a scalar as \(A+B\sqrt E\), and compare \(A^2\) with \(B^2E\) if the summands have opposing signs. A zero radical, or a radical already in the phase field, is allowed.

At each resulting pair enforce \(0<\mu<1\), the exact short-arc inequalities \(\lambda^2 H<1/4\), \(\lambda<3-4H\), and the selected minor's nonvanishing. Recover arc values and squared radii by the Cramer formulas, then test the open unit-radius constraints, both strict arc orders, all three positive distinct novel values against the old labels, and the directed ray signs. In the scaled endpoint coordinates \(X=x\cos d,\ Y=y\sin d\), the latter signs are
\[
 \mu(1-H)Y_P+\lambda H X_P<0,\qquad
 \mu(1-H)Y_Q-\lambda H X_Q>0.
\]
These are the signed cross-products with the extreme ray vectors after multiplying by \(\sin d\cos d>0\). No candidate passes. Since there is no surviving seven-point support, not even an eighth-point extension check is needed in this subcase.

**Replay.** Python 3 and SymPy 1.14: run the paired verifier and compare stdout to its exact receipt.
