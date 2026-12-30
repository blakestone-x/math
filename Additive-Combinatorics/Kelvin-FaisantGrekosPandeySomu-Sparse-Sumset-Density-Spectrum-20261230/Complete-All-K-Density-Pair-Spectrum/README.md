# Complete lower and upper density-pair spectrum for a sparse set

There is a single infinite set B of nonnegative integers with B(x)=O(log²(2+x)), gaps tending to infinity, upper Banach density zero, and upper Buck density one, such that for every fixed positive integer k the attainable pairs

`(lower density(B+kA), upper density(B+kA))`

are **exactly** `{(0,β): 0≤β≤1} ∪ {(α,1): 0≤α≤1}`, with A ranging over all subsets of the nonnegative integers. The same B works for every k and all real target pairs; A is allowed to depend on both.

The previously audited [sparse-set counterexample](https://github.com/blakestone-x/math/blob/33d20ddb18898ab914c1ff5fadac45d2723dbeaa/Additive-Combinatorics/Kelvin-FaisantGrekosPandeySomu-Sparse-Sumset-Density-Spectrum-20261230/paper.tex) rules out interior pairs. This companion supplies every boundary pair by interval blocks or periodic blocks, with a further harmless scale-separation condition in the original construction.

This is a full spectrum for the constructed B, not for all infinite B. It does not contradict finite-B prescribed-density theorems or results for upper Buck density zero. No stronger multiplicative gap property is claimed.

- [Manuscript PDF](manuscript.pdf) ([TeX](manuscript.tex))
- [Verification](VERIFICATION.md)
