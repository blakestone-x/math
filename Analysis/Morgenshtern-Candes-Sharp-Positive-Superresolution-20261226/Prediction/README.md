# Fourier prediction from crowded off-grid sources

**26 December 2026 · proposed proof**

[Paper, 12 pages](paper.pdf) | [Source](paper.tex) | [Grid algorithm used in the proof](../Algorithms/paper.pdf) | [Research record](HANDOFF.md)

The observed Fourier coefficients might come from lights at arbitrary real positions. A very bright pair of opposite signs can almost cancel. Moving each source to a nearby grid location can then lose far more than the measurement noise. This manuscript places a computational grid on the **test functions** used to measure errors. No source is moved. Its goal is to recover the high frequencies, including the results of imaging at finer resolutions.

## Proposed theorem

Write \(x_j=\int e^{-2\pi ijt}\,d\mu(t)\) for the Fourier moments of a complex atomic measure on the circle. Fix \(\kappa>1\). At measured cutoff \(f\), take at most \(r\) sites in every half-open arc of length \(\kappa r/f\), with total count at most \(r\) once that length reaches one. For **every \(f\ge r\)**, given noisy flat or triangular observations through \(f\), the method predicts the moments through \(H\ge f\) with sharp root-mean-square amplification

\[
   C_\kappa^r (H/f)^{2r-1}.
\]

Both input and prediction errors use the average of squared absolute coefficient errors followed by a square root. The same output has sharp spatial \(L^p\) analogues with Fejér imaging, for every intermediate cutoff and all \(1\le p\le\infty\). No minimum separation, amplitude bound, known noise level or location grid is required. The predictions can be dense and need not represent a positive measure.

The bit theorem assumes rational real and imaginary parts of the **observations** and fixed rational \(\kappa\). The sites, underlying amplitudes and noise may be arbitrary. Cost is polynomial in the input bit length, \(f,r,H\), with large degrees. Zero noise gives exact moment prediction. The case \(f<r\) fails even without noise for continuous locations. [Section 2](cutoff.tex) also extends the companion grid upper bounds to all \(f\ge r\).

## Verification and limitations

* Read the [test-space program](predict.tex), [exact extrapolation argument](exact.tex), [sharpness and minimum cutoff](sharp.tex), [comparison](prior.tex) and [references](references.tex).
* Independent internal reviews cover [the full construction](reviews/sr-review-predict.md), [the recurrence argument](reviews/sr-review-exact.md) and [the cutoff reduction](../Selection/sr-review-tie.md). They precede minor clarifications of dummy sites and the wording on truncation. These reports do not establish worldwide priority or external acceptance.
* [Exact reference code](recurrence.py) uses Python and SymPy 1.14.0. It implements the recurrence branch and challenges the comparison by moving a root off the unit circle. See [the receipt](checks.txt). This is a finite consistency check. It does not implement the large linear program. The companion Lean files address finite algebraic steps only. No full formal proof is claimed.

```sh
latexmk -pdf -halt-on-error -outdir=build paper.tex
python3 recurrence.py | diff -u checks.txt -
```
