# Complex super-resolution at the sharp exponent

**26 December 2026 · proposed theorem and polynomial-time algorithm**

[Manuscript, 15 pages](paper.pdf) | [Source](paper.tex) | [Handoff](HANDOFF.md) | [Companion on positive recovery](../README.md)

[Subsequent extension to all cutoffs f ≥ r and arbitrary real sites for prediction](../Prediction/README.md)

## What this would change

Suppose a sensor loses fine detail. Several sources may be very close, and signals of opposite signs may nearly cancel. Can a computer recover the hidden detail about as reliably as is possible in principle, without trying all combinations of source positions? The proposed answer on a fine grid is **yes**, under a bound on local crowding. The running time is polynomial even when the number of sources in a group is a parameter. The polynomial and constants are large. This is a claim about tractability and stability, with no claim of practical speed.

[Morgenshtern §9, p. 44](https://arxiv.org/abs/2005.06756v1) explicitly asks for an efficient algorithm for complex-valued signals with near-optimal worst-case performance. [Demanet and Nguyen §1.3](https://arxiv.org/abs/1502.01385) discuss the exponent gap for sparse clumps. [Batenkov and coauthors, p. 11](https://arxiv.org/abs/1809.00658) ask about provably tractable algorithms for partial clustering. Our main claim addresses the first question with the stated grid and loss. The Fourier interval result gives a related local-count version of the latter problems. Existing methods already have sharp powers under other assumptions. See the [comparison](background.tex) and [prior-work survey](reviews/sr-complex-literature.md). Worldwide priority remains unverified.

## The claim

Take integer cutoffs \(f\le H\le N\), \(2f<N\), and \(f/r\ge16\kappa/(\kappa-1)\) at fixed \(\kappa>1\). Every half-open arc of length \(\kappa r/f\) has at most \(r\) occupied sites on the unit circle, with total count at most \(r\) if the length reaches one. No additional separation, amplitude or signal-to-noise condition is imposed.

* For spatial absolute noise and a flat or triangular low pass, the proposed linear program has sharp worst-case amplification \((H/f)^{2r-1}\) in Fejér-smoothed absolute error at cutoff \(H\). For direct grid error use \(H=N\). This saves a full power compared with unrestricted positive residual minimization, even if we insist on nonnegative output for a positive truth.
* The same output works for all \(H\) and all spatial \(\ell^p\) norms, with sharp exponent \(2r-1+1-1/p\). For normalized Fourier root-mean-square noise the exponent in Euclidean grid error is \(2r-1\). Constants are at most exponential in \(r\) at fixed \(\kappa\).
* The method returns a vector which may be dense. The bit guarantee includes exact zero noise for rational or specified cyclotomic observations. The proof on an infinite line is a stability and minimax result. The finite-range algorithm there takes subinterval averages of the Fourier data on \([-F,F]\), in cycles per unit length, with at most \(r\) sites per interval of length \(\kappa r/F\).

The program searches for a **linear map on test functions**. Feasibility uses a map interpolating on the unknown support. Multiplication by a polynomial vanishing on the true sites eliminates the unknown map from the noiseless part of the error. Row bounds control noise. See [the program](program.tex), [error argument](proof.tex), [analytic lemma](operators.tex), [precision](precision.tex) and [lower bounds and Fourier interval](consequences.tex).

## Verification

Internal research agents reviewed [interpolation](reviews/sr-factor-final-analysis.md), [the program and lower bounds](reviews/sr-factor-final-discrete.md) and [finite precision](reviews/sr-factor-final-bit.md). The [Lean development](formal/README.md) proves five finite algebraic and norm steps. The analytic interpolation, polynomial complexity and sharpness proofs await external checking.

Run here with TeX Live, Python 3 and the dependencies in [example.txt](example.txt).

```sh
latexmk -pdf -halt-on-error -outdir=build paper.tex
python3 verify.py
python3 example.py --full-size
```

[Exact checks](verify.py) print 54550, 65733, 16160 and 656 for lifting, cyclic assignment, degrees and complex witness tests. The [numerical example](example.py) implements the real one-block variant with a supplied noise budget from the end of Section 3. The smaller examples deliberately explore cutoffs below Theorem 1. The 47-site example is in its cutoff range. This floating-point experiment does not implement the general high-precision algorithm.
