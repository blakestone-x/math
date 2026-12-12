# Exact finite-budget computation at B = 100 in all dimensions

In the unit slab of horizontal period \(2\pi\), set \(b=5000\). In two dimensions the optimal flux satisfies

\[
11.0501864080701 < S < 11.0501864080704 .
\]

Every optimizing family has precisely four positive horizontal radii with nonzero vertical variance, namely \(6,22,50,51\). The assertion concerns the combined Fourier support and is invariant under orthogonal mixing of noise fields. It does not count Brownian drivers. The check covers unrestricted vertical dependence.

For higher dimensions see the final section below. Run `python verify.py` with Python 3.10 or newer and assertions enabled. This uses the standard library, the five supplied integer JSON files and no floating-point operations for the proof. The output is recorded in `result.txt`. No numerical eigensolver or optimization result is trusted. Optional `gen.py` and `fit.py` use NumPy and SciPy to regenerate candidate witnesses. Run them in another directory because `gen.py` writes the five JSON files in the current directory. Its last digits can vary across platforms, so the stated bounds refer to the saved inputs.

## Primal and dual bounds

Use the manuscript's reduced energy \(E_k\), unknown \(q\), and dual functional
\(G(h)=\|h\|_2^2+b\Lambda(h)\), with \(\int h=1\).
The input gives symmetric piecewise polynomials \(v_k\) and \(H\), clamping each \(v_k\) at the walls. Set
\[
 E=\sum_k E_k(v_k),\qquad D=1+b\sum_k v_k^2/E,
 \qquad I=\int H,\quad J=\int H^2.
\]
These profiles are admissible by the \(H^2_0\) reduction, or by smooth approximation. Since \(D\ge 1\),
\[
 S\ge L=\left(\int [2H-DH^2+(1-DH)^2]\right)^{-1}.
\]
Indeed the exact formula for \(1/D\) has the final squared residual divided by \(D\). If \(\int H^2w^2\le\lambda E_k(w)\) for every admissible radius and clamped \(w\), then \(h=H/I\) gives
\[
 S\le U=(J+b\lambda)/I^2 .
\]
The code proves the displayed bracket and \(U-L<2.2\,10^{-13}\). It verifies the sharper constant \(\lambda_-=(1-2\,10^{-5})\lambda\) for every positive integer \(k\notin A=\{6,22,50,51\}\). The tail \(k>305\) follows from \(k^2\lambda_->\|H\|_\infty^2\), using the sum of the absolute shifted Legendre coefficients per cell to bound \(|H|\).

## A finite test valid for all vertical profiles

Write \(m=k^2\). In a cell of length \(s\), change variable to \(t\in[0,1]\). The contribution to \(m(E_k(w)-\lambda^{-1}\int H^2 w^2)\) is
\[
 s^{-3}\big(\|w''\|^2+2T\|w'\|^2+T^2\|w\|^2-a\|Hw\|^2\big),\qquad
 T=ms^2,\quad a=ms^4/\lambda ,
\]
with derivatives and norms in \(t\). Write \(P_j\) for orthogonal projection onto polynomials of degree at most \(j\). Take \(p=12\). Choose \(v''=P_{p-2}w''\) and match the value and first derivative of \(w\) at the left endpoint. The remainder \(r=w-v\) is clamped at both ends because \(r''\perp 1,t\). By integration by parts, \(r'\perp\mathcal P_{p-3}\) and \(r\perp\mathcal P_{p-4}\).

If \(u\perp\mathcal P_{n-1}\), then
\[
 n(n+1)\|u\|^2\le\int t(1-t)|u'|^2\le\tfrac14\|u'\|^2.
\]
This follows by expansion in shifted Legendre polynomials, eigenfunctions of \(-\partial_t(t(1-t)\partial_t)\) with eigenvalues \(j(j+1)\), first for polynomials and then by density in \(H^1\) after subtracting the low projection. Apply twice, to \(r,r'\), to obtain
\[
 \|r\|^2\le C^2\|r''\|^2,\qquad C^2=[16(p-3)^2((p-3)^2-1)]^{-1}.
\]
Let \(M\) bound \(H^2\) on this cell. Whenever \(aMC^2<1\), the local form is bounded below by \(s^{-3}\) times
\[
 \|v''\|^2+2T\|P_{p-3}v'\|^2+T^2\|P_{p-4}v\|^2
 -a\|Hv\|^2
 -\frac{a^2 C^2}{1-aMC^2}\|(1-P_{p-4})(H^2v)\|^2 .
\]
Indeed split the second derivative norm exactly, retain only the stated projections in the two remaining positive norms, and complete the square in \(\|r''\|\) after bounding the cross term by \(2a C\|r''\|\|(1-P_{p-4})(H^2v)\|\). The checker verifies the strict condition separately on every cell. The polynomial pieces of \(v\) share values and physical first derivatives at nodes. The lower bound therefore reduces to a finite quadratic form.

## Witness format and arithmetic

All JSON numbers are integers. Divide the mesh by twice its last entry to get the left half-grid, with 15 cells. Reflect the data evenly across the midpoint. Divide profile coefficients and the nominal multiplier `l` by `scale`. The rows of `h` are shifted Legendre coefficients of \(H\), degree zero first. A row of `u` specifies a profile at the corresponding positive integer in `ks`. For \(n\) cells its first \(2n-1\) coefficients are alternating value and physical slope at successive right nodes, omitting the final midpoint slope which is zero. The remaining \(n(p-3)\) entries are bubble coefficients in cell order. The basis functions in local coordinates are the four cubic Hermite functions (multiply both slope functions by \(s\)) followed by double primitives, vanishing to first order at zero, of shifted Legendre polynomials of degrees \(2,\ldots,p-2\). The bubbles are clamped at both ends. These functions span \(\mathcal P_p\).

All moments through degree \(6p\) are integrated exactly by the rule \(t^i\mapsto 1/(i+1)\). Squared projected norms use the inverse norms \(2j+1\) of shifted Legendre polynomials squared in \(L^2\). The five local Gram matrices in `prepare` occur in the same order as the five terms in the local minorant. The code stores their lower triangles with common denominator \((LDN)^2\), where here \(L=\operatorname{lcm}(1,\ldots,p)^2\), \(D\) is the mesh divisor and \(N=\operatorname{lcm}(1,\ldots,6p+1)\). Powers of the input scale for \(H\) are included separately in `checkmode`.

For each cell, multiply the local form by \(10^{35}\), floor its entries and subtract its dimension from every diagonal. This gives a lower bound in quadratic-form order because the rounding error has operator norm at most its maximum absolute row sum. The first left endpoint is clamped. At subsequent cells add the previous condensed two-by-two form to the new left block. Eliminate bubbles and then the free left endpoint variables, always requiring positive pivots. Every scalar Schur complement is rounded down by the same rule. This bounds the energy from below for any prescribed right endpoint data by minimization over all eliminated variables. The reflected right half has the same final two-by-two form with slope reversed, so the mixed terms cancel. Positivity of both final diagonal entries suffices.

## Why the active set is exact

The unique dual minimizer \(h_*\) satisfies \(\|h-h_*\|^2\le U-L=g\). This follows by the parallelogram identity and convexity of \(\Lambda\), applying minimality at points \((1-t)h_*+th\) and sending \(t\downarrow0\). The checker verifies \(\|h\|<3\), \(\sqrt g<5\,10^{-7}\), hence
\[
 \Lambda(h_*)\ge (L-J/I^2-7\cdot5\,10^{-7})/5000.
\]
For \(E_k(w)\le1\), the endpoint conditions give \(|w(z)|^2\le z(1-z)\|w'\|^2\le1/8\) by Cauchy–Schwarz on both sides of \(z\). Thus for \(k\notin A\), Young's inequality gives
\[
 \int h_*^2w^2\le (1+10^{-5})\lambda_-/I^2+100001g/8.
\]
The checker verifies that this is strictly below the preceding lower bound on \(\Lambda(h_*)\). The supporting-hyperplane equality for the optimal variance then excludes all those radii, including for an infinite Fourier expansion. The strictly positive multiplier also forces full use of the energy in vertical and forced longitudinal components.

Finally, use independent dual witnesses for the four sets \(A\setminus\{k\}\). For the missing radius \(6,22,50,51\) respectively their rigorous upper bounds are \(6.492,10.746,11.050119,11.050186401\), each strictly below \(L\). The verifier tests every remaining candidate even when its trial profile is absent from that witness. Thus every optimum must use all four radii. The nominal multipliers are enlarged by relative factors \(1+5\,10^{-14}\) in the main witness and \(1+10^{-11}\) in the four auxiliary checks.

## Generating trial data

The optional solver uses the same conforming basis with Cholesky normalization of the energy. It minimizes the quadrature resistance with a normalized joint coefficient vector via L-BFGS, then solves the discrete stationarity conditions by Newton iteration with separate unit profiles and energy fractions. It projects the reciprocal conductivity onto local Legendre polynomials. All coefficients are rounded before certification. Nearby radii were identified by exploratory weighted Rayleigh eigenvalues. The finite choice of candidates is justified a posteriori by the exact checks above.

## Higher dimensions and exact stabilization

Run `python -B check_high.py` with the same standard-library setup. The output in `result_high.txt` proves the following strict inequalities and the full set of squared radii \(m=k^2\) in every optimizer.

| Dimension | Lower | Upper | Squared radii |
|---|---:|---:|---|
| 3 | 11.05628760266521301 | 11.05628760266521302 | 32, 433, 2458, 2465 |
| 4 and higher | 11.05637611378641977 | 11.05637611378641978 | 32, 33, 441, 2466, 2467 |

The four planar frequency vectors \((4,4),(12,17),(33,37),(8,49)\) realize the first row. The triples \((0,4,4),(1,4,4),(0,0,21),(0,21,45),(1,21,45)\) realize the second row. In dimension three we check sums of two squares directly. For every dimension at least four we check the relaxation allowing **all** positive integer squared radii. The rigorous exclusion and deletion tests show that each actual optimizer is supported exactly on the stated set. The reduced optimization on those five squared radii is dimension independent and can be realized in four dimensions, proving exact equality of the optima for every dimension at least four.

The files beginning with `D3` or `D4` store **squared** radii in `ks`. In both main files use \(p=14\) and 22 cells on the half-domain. The respective relative increments to the nominal multiplier are \(10^{-19}\) and \(6\,10^{-20}\). The deletion files use the same conventions as the two-dimensional deletions except for storing squared radii. Each deletion test still covers every remaining candidate.

### Testing intervals of squared radii

At fixed multiplier the full form \(m(E_{\sqrt m}(w)-\lambda^{-1}\int H^2 w^2)\) is quadratic in \(m\), with leading coefficient \(\int w^2\). For \(m\in[a,b]\) the endpoint chord exceeds it by \((m-a)(b-m)\int w^2\). Thus we can test both endpoints after subtracting \((b-a)^2\int w^2/4\) at each one. Require \(b-a\le2a\) so the remaining mass coefficient stays nonnegative before applying the projected lower bound. The code recursively bisects a sorted list of squared radii until each group passes or fails at a singleton. The high-frequency tail uses \(m>\max H^2/\lambda_-\), with the same Legendre coefficient bound as above.

### Transferring the spectral gaps

Write \(g=U-L\), choose \(\tau>\sqrt g\), and set \(\lambda_-=(1-\delta)\lambda\) in each band. With \(\alpha=\delta/2\), the exact inequalities checked are
\[
 (1+\alpha)\lambda_-/I^2+(1+1/\alpha)C_\infty g
 < (L-J/I^2-7\tau)/5000 .
\]
Here \(C_\infty\) bounds \(\|w\|_\infty^2\) for unit energy. In addition to \(1/8\), integration of \((w^2)'\) from both endpoints followed by averaging gives \(\|w\|_\infty^2\le\|w\|_2\|w'\|_2\le1/(2\sqrt2 k)\). This permits \(1/50\) for \(m\ge400\) and \(1/100\) for \(m\ge1600\).

| Dimension | \(\tau\) | Squared radius band | \(\delta\) | \(C_\infty\) |
|---|---:|---|---:|---:|
| 3 | 2e-9 | 1 to 1599 | 1e-7 | 1/8 |
| 3 | 2e-9 | 1600 and higher | 1.5e-8 | 1/100 |
| 4 and higher | 6.4e-10 | 1 to 399 | 2e-8 | 1/8 |
| 4 and higher | 6.4e-10 | 400 to 1599 | 1e-8 | 1/50 |
| 4 and higher | 6.4e-10 | 1600 and higher | 4.5e-9 | 1/100 |

For optional regeneration, run `python /path/to/balance.py` in a separate empty directory. This uses the same NumPy/SciPy solver, then computes exact trial Rayleigh discrepancies and adjusts the constant dual coefficients on each cell to equalize trial quotients. In dimension four a preliminary step also adjusts the primal energy fractions and the induced reciprocal profile. These numerical steps merely select the integer witnesses. Both optional generators reproduced all supplied JSON files byte for byte on the original environment.

## Independent replay

Run `python -B replay.py` with NumPy installed. All array entries participating in the proof are Python integers or fractions. The program reads the same witnesses and independently builds the polynomial forms. It generates shifted Legendre polynomials by recurrence, checks endpoint data, and integrates the square of the second derivative divided by the frequency minus the frequency times the profile. The dual test uses monomial bubbles, a different elimination order, nearest rounding with a diagonal reserve, and a sharper Legendre remainder estimate. It splits intervals by arithmetic midpoint and enumerates lattice sums directly. The common proof obligations are the functional reduction and the analytical bounds on the projected remainder. The two checks agree on each bracket and each mandatory radius. The record is in [replay.txt](replay.txt).

Run `python -B planar.py` to check all six sumsets used to infer the eight-driver result in dimension three. The mathematical deduction is in the main paper. The other files in this directory cover the limiting correction. Run `python -B enclose.py` for rational bounds or `python -B algebra.py` with SymPy installed to check the identities.
