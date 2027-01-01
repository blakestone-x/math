# Sharp general-modulus and logarithmic threshold for full critical rank strata

For source and target dimensions n>m>r≥0, write q=(n-r)/(m-r). At critical differentiability k+σ=q, 0<σ≤1, the exact logarithmic threshold on the kth derivative modulus t^σ(log(e/t))^λ is λ>q for possible positive m-dimensional measure of the image of the whole rank-at-most-r set.

- For λ≤q, every such image is outer null.
- For λ>q, a map of the stated regularity has a compact null subset of points of **exact rank r** whose image is the entire m-dimensional unit cube.
- More generally, for a concave derivative modulus ν and Ω(t)=t^kν(t) with inverse meeting the explicit geometric gauge hypotheses, the exact dividing integral is ∫₀^ε Ω(t)^(-(m-r)/(n-r)) dt. Divergence forces nullity; convergence produces the compact exact-rank witness.

## Proof and prior

The proof adapts Norton's double-induction Morse vanishing decomposition to the local class C^{k,ν}, obtaining countably many pieces of arbitrary rank-zero sets with the value modulus Ω. Together with classical rank-splitting coordinates and Fubini on compact image slices this gives the null result using the preceding geometric inverse-modulus theorem. The converse takes the product of an r-dimensional interval cube and a flat compact image construction in the residual dimensions.

- [Norton 1994](https://www.math.fsu.edu/~kercheva/papers/ZMS.pdf), Theorem 2 and §§2,4, proves the critical power/Zygmund result with exactly q=(n-r)/(m-r) and provides the decomposition and rank-reduction framework. [Norton 1986](https://www.math.fsu.edu/~kercheva/papers/nortonCrSetLargeHausDim.pdf) is the earlier generalized Morse vanishing lemma. Bates's prior critical noninteger power result is credited explicitly, as in Norton's Remark 2.
- [Altaf–Csörnyei](https://arxiv.org/abs/2504.06488), Theorem 2, is the prior scalar positive-measure modulus theorem.
- The immediate precursor is the [geometric gauge paper, immutable pin 903a7590](https://github.com/blakestone-x/math/blob/903a7590693975e32f492956c9f0c92ff221c285/Analysis/Kelvin-Yokoyama-Critical-Values-Sharp-Entropy-Integrability-20261230/Dyadic-Probability-Energy/concave-gauge-paper.tex), which gave the vector positive-measure threshold for modulus maps and flat-image realization, explicitly without general positive-rank critical-set necessity. The current application supplies full rank-stratum nullity and sharpness.

No novelty is asserted for the classical decomposition/rank reduction, the scalar threshold, or the critical exponent q. The exact integral/logarithmic borderline within the specified modulus assumptions is the contribution. No characterization of arbitrary positive-rank critical value sets or general Hausdorff gauge theorem is claimed. A focused old/recent prior screen did not locate the exact statement; this is not exhaustive external validation.
