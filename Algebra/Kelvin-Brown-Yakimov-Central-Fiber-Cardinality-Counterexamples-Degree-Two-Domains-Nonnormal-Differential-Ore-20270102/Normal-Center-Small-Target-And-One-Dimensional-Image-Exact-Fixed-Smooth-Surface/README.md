# Normality constrains higher multiplication in PI fibers

**Exact small-target and one-dimensional-image classifications.**

For a single multiplicity-one Braun trace row, this article determines which one-target three-layer radical-cube-zero multiplication tables can occur over normal centers. The result goes beyond dimensions: normality genuinely limits the multiplication tensor.

## Exact results

- For target dimension one, a nonzero middle component must have one-dimensional sources (the zero map allows arbitrary source dimensions).
- For target dimension two, each component is either zero; a one-dimensional-image map with decomposable scalar bilinear form; or a surjection with source dimensions (1,2) or (2,1). Distinct middle image lines have no extra compatibility constraint.
- For any target dimension at least three, if the joint image lies on a single line, every choice of scalar bilinear ranks is realizable. Thus two unused target directions suffice universally in this region.
- Every allowed table above is simultaneously realized on the same fixed polynomial surface center k[x,y] by prime split orders. Affine PI domain versions have enlarged smooth centers.
- The target ideal's projective fiber cone embeds in the common dual rank-at-most-one locus, giving a necessary dimension bound. A surjective fixed-factor slice over a normal center forces the fixed-factor source to be cyclic as well as the slice being an isomorphism.

Example: a scalar bilinear form of rank two mapping into one line of a two-dimensional target is attainable over a varying potentially nonnormal center, but impossible over every normal center.

This is a structural closed-form complement to the prior universal all-table feasibility theorem. It does not give an unrestricted closed-form classification for higher joint image ranks, multiple separate target pairs, or arbitrary specified singular normal centers. The fixed surface statement is for split prime orders, not fixed-center domains.

## Files

- [Paper (PDF)](paper.pdf)
- [LaTeX source](paper.tex)
- [Verification](VERIFICATION.md)
- [Exact integer diagnostic](check.py) and [recorded output](check.json)

Run `python3 check.py` to reproduce the shared-index monomial checks. They are exact finite diagnostics, not a substitute for the general proof.

Internal independent mathematical review; external acceptance and priority remain provisional.
