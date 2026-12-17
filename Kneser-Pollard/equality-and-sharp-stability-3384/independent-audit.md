# Independent audit of the Kneser–Pollard equality and stability consequences

**2026-12-17. PASS.** This is an independent internal AI audit, not formal verification or external peer review.

File: `theorem.md`  
SHA-256: `ad2c48ecb204f76daecec8394f92da928d2429e11babd00b54ce5627a945db79`

This check assumes the [pinned all-threshold theorem](https://github.com/blakestone-x/math/blob/5711ee61626fb2d21e7cd56475da82e34e6433d1/Kneser-Pollard/all-thresholds-3381/theorem.md); it does not re-certify that theorem's induction.

1. Counting actual zero-sum triples by zero, one or at least two tagged outliers gives (1). A model triple with \(j\ge1\) holes was charged \(j\) times rather than once, hence the positive \(j-1\) correction. The periodicity and neighbor-pair tests give nonnegative integer terms and the degree divisibility used for the strict slack test.
2. The third model coordinate is exact for the maximizing response, also after the threshold transfer in §7 of the pinned theorem. This yields (2), including the exclusion of same-tag hole–outlier interactions. The \(X=G\) identity follows directly. For an infinite group every filled coset meets the original summand, so the tested points lie in \(A+H,B+H\), and all tested sums lie in \(A+B+H\). The quotient in the pinned proof preserves these sums, their membership in \(X\), and the top stabilizer. No equality of the two different threshold stabilizers is used.
3. Balancing the positive factors with their upper caps gives exactly (3), including the parity floor and the common endpoint. In \(H\times\mathbb Z/(m+2)\), the filled pair has \(m+1\) coset-pair contributions on the zero slice and \(m\) elsewhere, each contributing \(h\) representations per point. Adding \(\ell\) points and deleting \(\rho\) points in the indicated coordinates keeps precisely the zero slice above threshold; the off-slice mixed loss is exactly \(\ell\rho\). This includes \(m=0\) and the zero-edit endpoint.
4. The concave quadratic in \(u\) gives the asserted equality at \(t^2/8\) under \(h\le t\). For \(t=4d,h=3d\) and the two complete nonzero slices in each summand, a nonempty pair with sumset the zero slice must retain only one slice per coordinate. The required deletion count is at least \(2h>t\). The strict threshold is consistent with [Grynkiewicz and Wang, §2.1](https://arxiv.org/html/2601.17922v1#S2.SS1).

The checked results concern the top period throughout, not the stronger false stabilizer identification.
