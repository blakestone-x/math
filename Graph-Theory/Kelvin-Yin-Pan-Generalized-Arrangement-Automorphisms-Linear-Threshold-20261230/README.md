# Reconstructing generalized arrangement graph automorphisms at a linear threshold

For every (k\ge3,n\ge2k+1,2\le r<k), the largest common-neighbor count among distinct vertices of the generalized arrangement graph occurs exactly at Hamming distance one. Hence the ordinary arrangement graph is recovered without vertex labels and the automorphism group is precisely the symbol and position permutation group.

The theorem supplies all intermediate distances in this range for Question 5.1 of [Yin et al. (2021)](https://doi.org/10.1002/jgt.22690), restated in [Pan, Question 1.1](https://doi.org/10.1016/j.disc.2026.115370). Pan's endpoint and boundary cases and Yin et al.'s ordinary arrangement graph theorem are explicitly credited. No general claim for n≤2k or claim of external acceptance.

The proof is elementary: split shared and exclusive agreements, bound forbidden injections via a rook board, and compare using a strict union bound and Vandermonde's identity.

Includes standalone TeX and two exact diagnostics (original JS and independent Python). See VERIFICATION.md for scope and numerical counts. Two independent analytical reviews passed.

**Improved alphabet threshold:** [strict distance-one reconstruction at n≥k−r+min(k,2r)+3](Improved-Alphabet-Threshold/README.md), used together with the original range; no full small-alphabet assertion.
