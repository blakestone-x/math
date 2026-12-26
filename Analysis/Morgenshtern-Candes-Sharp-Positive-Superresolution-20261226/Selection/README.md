# A stable choice on the positive moment cone

**26 December 2026 · proposed proof and research record**

[Subsequent paper on optimal leading constants](Leading/README.md) · [14-page manuscript](Leading/paper.pdf)

[Manuscript, 7 pages](paper.pdf) | [Source](paper.tex) | [Sharp positive stability](../README.md) | [Related prediction theorem](../Prediction/README.md)

A blurred nonnegative image may have many exact representatives. Among those with given low frequencies take the one from which the largest constant background can be subtracted while keeping the residual nonnegative. On a grid this means maximizing the smallest coordinate. The classical continuous decomposition is related to Pisarenko harmonic retrieval. The stability and tie-breaking questions here concern the entire cone of feasible data, including the different boundary behavior of a sampled grid.

## Claims and scope

* The representative is unique. Its Lipschitz constant from degree \(r\) moments to degree \(H\) moments in the dual trigonometric test norms is at most \(C^r(H/r)^{2r-1}\). For sharpness on grids use \(r\le H\le N\), with \(N>2r\).
* At the smallest cutoff \(f=r\) with at most \(r\) true sites, first minimize the low-pass absolute residual among positive measures and then maximize the removable uniform component. The sharp spatial noise power improves from \(2r\) for a guarantee uniform over all minimizers to \(2r-1\) for this selection. At \(f>r\) there are unique fits forcing the larger power. The [all-cutoff argument](upper.tex) extends the companion positive estimate to every \(f\ge r\).
* The [general theorem](systems.tex) treats compact spaces with a finite-dimensional Chebyshev space of tests. For ordinary polynomial moments of degree \(n\) on \([-1,1]\), with the arcsine law as reference, the sharp power in \(H/n\) is \(2n-2\).

These are proposed estimates. Neither construction of the classical continuous representative nor the theory of Chebyshev systems is claimed as new. Priority for the quantitative bounds is open. The review of the cutoff proof and the [Fourier selection](tie.tex) is [here](sr-review-tie.md). The [Chebyshev-space review](sr-review-systems.md) led to clarifications about seminorms and weak compactness. See also [the original cutoff analysis](sr-lower-cutoff.md). No full formal verification or external peer review has occurred.

## Proof map and continuation

The maximal background leaves a boundary moment. A supporting polynomial forces the remaining mass onto its zeros. When nonnegativity is required only on the grid, two boundary representatives can have \(4r\) sites in their union. Interpolating on this union would lose too many powers. Count sign transitions of their difference instead. There are at most \(2r\), and if the bound is saturated one gap is long. This saves one order in the divided difference of a high test. The [independent proof](sr-review-tie.md) uses a straight segment between the moments. On each face the two residuals share a zero set. Segment lengths sum to one regardless of how many faces are crossed. Finite approximations extend this reasoning to arbitrary compact spaces.

Run the following here with TeX Live and Python 3.

```sh
latexmk -pdf -halt-on-error -outdir=build paper.tex
python3 check.py
```

The [finite test](check.py) checks the sign-transition bound on 256,348 cyclic patterns satisfying its premises, including 27,684 extremal ones. This check is independent of the analytic proof and gives no inference beyond the finite cases. A subsequent project could determine the exact selection norm from the extremal faces, or study moment cones without the Haar condition where one face can contain infinitely many sites. Follow the shared repository instructions when integrating new work.
