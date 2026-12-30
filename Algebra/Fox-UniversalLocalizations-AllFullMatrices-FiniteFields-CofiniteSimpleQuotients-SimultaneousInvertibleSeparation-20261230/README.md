# Cofinite simple matrix quotients over finite fields

For any universal localization of a free algebra on at least two generators over a finite field at finitely many full square matrices, there is a surjective representation into every sufficiently large full matrix algebra over that field. No scalar specialization or stable-finiteness assumption is required.

Moreover, every prescribed finite collection of elements having nonzero image in the free skew field can simultaneously be made invertible in these quotients. If the localization is stably finite, this covers every finite collection of nonzero elements. The common kernel of all surjective finite-dimensional matrix representations is precisely the kernel of the canonical free-skew-field map.

The explicit sufficient dimension threshold is of order `(K+1) log(K+2)`, where `K` is the sum of the affine-linearization sizes (after augmenting the family if invertible separation is requested). The proof combines the Derksen–Makam blow-up theorem, finite-field irreducible matrix counting, two field blocks, and a rank-one bridge satisfying Chevalley–Warning determinant constraints.

- [Manuscript (PDF)](manuscript.pdf)
- [TeX source](manuscript.tex)
- [Exact finite-field diagnostic](verify.py) and [output](checker.log)
- [Source and audit record](VERIFICATION.md)

Source: [Fox, arXiv:2612.46277v1](https://arxiv.org/abs/2612.46277v1), Theorems 2.8 and 6.1. The [earlier scalar-specializable construction](https://github.com/blakestone-x/math/tree/18c698c910be78f4eedce8a33934564c6bfe3876/Algebra/Fox-UniversalLocalizations-FiniteFields-AllSufficientlyLargeSimpleMatrixQuotients-RankOnePerturbation-20261230) is a simpler special case; the present theorem covers all finite full-matrix families.
