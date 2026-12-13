# An exponential remainder for the clamped wall action

**Internal proof proposal for independent review, 13 December 2026.**

The [earlier bound](../action-rate/PROOF.md) for the free-covariance, gradient-budget problem had a remainder of order $\exp(-cT/\log T)$ in log length $T$. The present argument gives, for some $c>0$,
$$
 P(T)=4T+C_*+O(e^{-cT}).
$$
It also controls the density and profile energy defects of exponentially accurate near minimizers on every fixed interior fraction of the logarithmic interval. The result gives a power-law error for the full Lambert expression for the physical flux. The limiting constant, a numerical exponent, and the optimal decay rate remain undetermined.

The key step weights a single admissible variation by the reciprocal of a hyperbolic cosine. Its two exponential factors turn the projected density pairing into two copies of the same one-sided integral operator. The operator has a positive difference kernel. The error from varying the coefficient is small when the exponential rate is fixed and sufficiently small.

* [Real-variable proof](REAL-VARIABLE-PROOF.md) covers every radius set containing the positive integers and contained in $[1,\infty)$. It uses [the earlier action proof](../action-rate/PROOF.md), §§1–4 and 6–7, replacing its §5.
* [Fourier reconstruction](FOURIER-RECONSTRUCTION.md) proves the lattice case with a Gamma-ratio multiplier and Sobolev estimates. It uses [the earlier reconstruction](../action-rate/INDEPENDENT-RECONSTRUCTION.md) for attainment, the two-length comparison and fixed-budget duality.
* [Objection review](ADVERSARIAL-REVIEW.md) examines the signs, regularity, absorption, profile-count dependence, compression and budget conversion. [Literature and scope](PRIOR-ART.md) identifies the existing Lamperti-stable operator and the distinction between fixed-correlation transport and the present design problem.

## Reproduction

Run the rational algebra checks with standard Python 3. The second command adds a floating-point comparison of the integral formula and multiplier using mpmath 1.3.0.

```sh
python3 check_tilts.py
python3 check_tilts.py --numerical
```

The [saved output](check_tilts.txt) is from the second command. The checks are finite diagnostics. The analytic estimates require independent mathematical review.
