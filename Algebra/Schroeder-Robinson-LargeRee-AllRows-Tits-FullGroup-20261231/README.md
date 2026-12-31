# Filtered character-row positivity for every large Ree group

All irreducible character rows of every simple large Ree group `2F4(Q)`, Q=2^(2m+1), m≥1, have strictly positive sums on every inverse-stable collection of conjugacy classes containing identity. In particular, the Robinson–Schroeder local conjugating character question is affirmative for this entire family, even for arbitrary finite or supernatural order cutoffs. The Tits group and full `2F4(2)` are also covered for all order cutoffs by exact finite certificates.

- [Paper (PDF)](manuscript.pdf)
- [Complete manuscript (TeX)](manuscript.tex)
- [Generic polynomial certificate](check-generic.py)
- [Tiny groups' exact character-table certificate](check-tits.py)
- [Verification and source record](VERIFICATION.md)

The proof uses weighted row orthogonality for all but three explicitly bounded low-degree rows. It uses the actual Malle/CHEVIE tables and separate complete degree-list source; the small fixed cases use ATLAS/GAP table data. With the [Suzuki and small Ree companion](https://github.com/blakestone-x/math/commit/91fbdb99), all three infinite exceptional Steinberg-endomorphism families are covered. No general finite-group claim or larger field-extension claim is made.
