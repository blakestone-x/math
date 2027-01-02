# Two unused directions realize arbitrary higher multiplication in normal-center PI fibers

For a single multiplicity-one Braun trace row, this article gives two broad results on three-layer, radical-cube-zero multiplication. The explicit constructions work over exactly the same fixed smooth polynomial surface center, k[x,y], independently of the number of source dimensions, middle labels, or target pairs.

## Results

1. **Arbitrary many-target tensors:** if every nonzero joint image has codimension at least two in its primitive target, every prescribed multiplication tensor is simultaneously realizable by a finite prime split order. The left sources may be shared across many right endpoints, and vice versa, with no extra compatibility restriction. Zero-image targets of dimension one are also allowed. There is no upper bound on kernel sizes. Two unused target directions are optimal for a universal normal-center rule: one unused direction is insufficient in general.
2. **Exact single-target rank-one-component criterion:** if every middle component has image dimension at most one, write its nonzero tensor as a scalar bilinear form times its image vector. Let E be the span of image lines whose scalar form has rank at least two. For target dimension w ≥ 2, normal-center realizability is equivalent to dim E ≤ w − 2. The decomposable component image lines are otherwise unrestricted, even when they differ from the high-rank lines or span the entire target.

The first construction separates polynomial exponent intervals across all shared left source basis vectors, and encodes joint right columns without losing generators to their dependencies. The second uses the nilradical of the target ideal's fiber cone for necessity, and a perturbed binary-form factorization for arbitrary decomposable image directions.

The prior small-target and common-image-line cases are credited. Affine PI domain versions are obtained with enlarged smooth centers by the existing scheme transfer. No fixed-surface domain, fixed Brauer class, unrestricted higher-image-rank necessity, or exact arbitrary image-line compatibility criterion across multiple shared targets is asserted.

## Files

- [Paper (PDF)](paper.pdf)
- [LaTeX source](paper.tex)
- [Verification](VERIFICATION.md)
- [Exact diagnostic](check.py) and [recorded output](check.json)

Run `python3 check.py` to reproduce the exact finite-field polynomial checks. This supports the construction but does not replace its proof. All mathematical results underwent independent internal review; external acceptance and priority are provisional.
