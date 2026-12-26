# Super-resolution in fixed dimension under a local count bound

**26 December 2026 · research checkpoint and handoff**

[Follow-up on arbitrary off-grid locations](Prediction/README.md)

[12-page paper](paper.pdf) · [TeX](paper.tex) · [Internal audit](sr-review-grid.md) · [One-dimensional result](../Algorithms/README.md) · [Project index](../README.md)

A blurred two-dimensional image can contain many sources, grouped in many small regions. The question is whether a computer can recover a sharper image stably when we know how many sources can crowd into a region, without being told where the regions are or how small the gaps inside them may be.

## Proposed result

Fix dimension \(k\), a grid with \(N>2f\) points per axis, and an integer \(1\le r\le f\). On the unit torus require at most \(r\) occupied points in every axis-parallel cube of side \(\min(1,B_k r/f)\), where \(B_k\) is a sufficiently large constant depending only on dimension. Observe the flat or tensor triangular low-pass image at cutoff \(f\), with arbitrary additive noise. The proposed deterministic algorithm produces a single grid vector. Its worst-case noise gain in the counting \(\ell^p\) norm, simultaneously for all \(1\le p\le\infty\), has order

\[
           (H/f)^{2r-1+k(1-1/p)}
\]

for tensor Fejér images at \(f\le H\le N\), also for direct grid error at \(H=N\). For normalized Fourier RMS the power is \(2r-1\). Multiplicative constants are between \(c_k^r\) and \(C_k^r\). Complex amplitudes and every noise level are covered. The output can be required nonnegative for a nonnegative truth. At fixed dimension the bit bound for cyclotomic input is polynomial in the grid size, \(r\) and input length, with degree independent of \(r\).

The theorem is about image or vector error. It supplies no individual labels, favorable practical running time, or optimal density constant. The output may be dense. See the [comparison](prior.tex) with [Diab and Batenkov, Theorem 7](https://arxiv.org/abs/2610.24670v1), which already gives the on-grid minimax power in a prescribed cluster model. Our focus is computation under a sliding local count, simultaneous spatial norms, and every grid and cutoff. Priority requires further investigation.

## How to resume

* [Local recovery](local.tex) uses an LP for a linear operator interpolating arbitrary test arrays. A witness exists for the true sites by [extension from mixed differences](extension.tex) and Kergin interpolation. Its computation would require knowing the sites. The solver needs only the row bounds and equations. In the error analysis a Kergin remainder factors into products vanishing at all the true sites and smooth coefficients. The \(k^r\) paths enter the proof only.
* [Global construction](global.tex) uses the filter \(S=I-(I-\Phi)^r\) and feedback. The unknown input moments in an overlapping chart are estimated from the observations plus a correction obtained from previous local reconstructions. Estimating the weighted tail of the filter gives a contraction on every \(\ell^p\). [Image estimates](frequency.tex) use both cell and single-pixel error. [Small cutoffs](small.tex) require a different argument, with division on a product of annuli at the global population bound.
* [Precision](bit.tex) recovers an exact solution from a sufficiently accurate approximation by support verification. The internal audit prompted a separate finite stopping rule for arbitrary exact real data and clarifications about smoothness and scalar inequalities. The reviewer also helped develop the local extension. [Matching examples](lower.tex) cancel the flat passband edge in every coordinate to avoid a logarithm.
* [Test script](check.py) checks the entire polynomial identity by exact simplex integration for all monomials through specified degrees in four configurations, including repeated sites. It also checks the discrete Taylor coefficients independently. It is a finite algebra check. No full LP implementation, formal proof of the algorithm, or external peer review is included.

Run here with TeX Live and Python 3.

```sh
latexmk -pdf -halt-on-error -outdir=build paper.tex
python3 check.py | diff -u checks.txt -
```

The immediate question is multivariate prediction with arbitrary off-grid locations. The minor bound in the exact-data step uses the grid critically. Try a rational flat extension of the measured multivariate Hankel matrix, assigning eigenvalue blocks to nearby true sites and controlling derivative order from this assignment. For moderate noise replace local arrays with polynomial functionals and approximate the smooth partition tests to prescribed precision. Further questions include the density threshold and geometry-dependent improvements. See the shared repository instructions before integrating new work.
