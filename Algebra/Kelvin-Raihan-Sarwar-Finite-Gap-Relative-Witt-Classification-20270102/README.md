# Exact Witt decomposition of finite-gap graded relative invertible-module groups

**Status:** independently internally audited candidate theorem package; external peer review and priority remain provisional.

For positively graded commutative extensions with common degree-zero field and finite high-degree agreement, the relative invertible-module functor is a quotient of truncated principal-unit groups. Over a perfect field of positive characteristic its actual commutative affine group scheme splits into truncated p-typical additive Witt groups. The Frobenius chains of the graded gap spaces determine all factor lengths and grading weights; over finite fields they also determine the abstract finite abelian p-group multiplicities. An explicit imperfect-field example disproves split Witt descent in general.

This is a finite-gap extension of the characteristic-zero setting highlighted by Raihan–Sarwar (arXiv:2612.42904v1, Theorem 5.3). Singh's 1995 associated-graded positive-characteristic results and earlier negative nonadditivity example are credited. Classical Witt theory and Artin–Hasse exponential machinery are ingredients, not novelty claims.

The Picard-group corollary concerns k-points when the larger domain has trivial Picard group. No identification with Picard groups after arbitrary base extension, arbitrary infinite-gap theorem, or broad splitting theorem for all unipotent group schemes is claimed.

- [Full proof](paper.pdf) ([LaTeX](paper.tex))
- [Verification and scope](VERIFICATION.md)
- [Exact diagnostic checker](check.js) and [recorded output](check.json)
- [Checksums](MANIFEST.sha256)

To replay the diagnostics: `node check.js > check.replay.json; cmp check.json check.replay.json`. The checker is an exact arithmetic regression check, not formal proof.

Dayton, *The Picard group of a reduced G-algebra*, J. Pure Appl. Algebra 59 (1989), 237–253, https://doi.org/10.1016/0022-4049(89)90094-7, already describes Witt-module computation for finite-dimensional algebra quotient in its available abstract. Its full primary text was inaccessible; no first Witt description or exact novelty-overlap claim. Distinct stated scope is all-base-algebra relative group functor, homogeneous interval decomposition, and imperfect descent obstruction.
