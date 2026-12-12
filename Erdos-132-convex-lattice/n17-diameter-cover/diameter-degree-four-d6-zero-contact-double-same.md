# Six-chord zero-contact crossings: no same-anchor double reveal

**Proposition.** In the seventeen-point degree-four six-chord true-crossing residual, if \(PQ\) has no extreme contact and both endpoints reveal the sole novel distance, they cannot do so at the same anchor. Together with the [zero-contact sole-reveal](diameter-degree-four-d6-zero-contact-sole-reveal.md) and [all-old](diameter-degree-four-d6-all-old.md) exclusions, a surviving zero-contact six-chord true crossing must reveal its novel label at **two different anchors**. That distinct-anchor case is not decided here.

## Exact profile coverage

Use the [degree-four crossing setup](diameter-degree-four-structure.md) and orient \(x<z\); now there is no preferred revealing endpoint, so the five chambers suffice. Choose a common novel slot \(m\in\{0,1,2,3\}\), an increasing old triple with \(n\) inserted at \(m\) for \(P\), and an increasing old triple with \(n\) inserted at \(3-m\) for \(Q\), reversing the latter to get anchor order. Strict contraction of the tag differences relative to the arc gaps, followed by the [usual Fourier–Motzkin projection](diameter-degree-four-d6-one-contact-contact-only.md), exhausts the strict profiles. Explicitly, every consecutive directed nonunit label gap is positive and smaller than the corresponding signed arc gap oriented from near to far. If the common slot is an extreme, one list uses its bottom three old labels and the other the top three, since the common novel label is a near label of one list and a far one of the other. The generator applies the same contraction test to these rows; it finds zero viable profiles for \(m=3\) in this orientation.

Exclude the [symmetric support case](diameter-degree-four-d6-symmetric.md) whenever the two near labels agree and the two far labels agree. All other profiles use the [zero-contact relative order and exact radius branches](diameter-degree-four-d6-zero-contact-sole-reveal.md#1-profile-and-radius-completeness), including all physical lower-dimensional equal-radius phases. In the shared-span check the common novel tag is now included as a shared label with its order fixed by the \(P\)-list. Dominating-endpoint offset constraints can also use its known equality across the two lists.

## Exact support replay

The three anchors other than \(A_m\) have two old nonunit incidences. As in the [sole-reveal geometry](diameter-degree-four-d6-zero-contact-sole-reveal.md#2-exact-support-and-paired-radial-label-tests), one of their \(P,Q\) triangles gives \(1<2\ell_\delta<2\delta\), and the exact closed scale range is \([1/2,22/21]\). Take \(P=0,Q=1\), all anchors above the axis. Reconstruct the arc with the first and last of those three known anchors using \(V=e^{-i\gamma}-1\). Apply the paired radial-label check and the [opposite-corner necessary inequality](diameter-degree-four-d6-zero-contact-sole-reveal.md#2-exact-support-and-paired-radial-label-tests) as independent exclusions. The missing anchor lies on \(X=1/2\), so additionally check
\[
 2\operatorname{Re}((VA_m)\overline V)=|V|^2,\qquad
 S_n\ge 1/4.
\]
The redundant full-span reconstruction uses the directly enclosed anchor \(1/2+i\sqrt{S_n-1/4}\) when it is an extreme. Other assigned labels, the correct half-plane separation, the shared novel value and the radial palette remain checked. All enclosures are exact and outward.

The only size gate used is the [two-small-label cluster bound](diameter-degree-four-d6-one-contact-double-same.md#3-three-certified-palette-boundaries). If \(x,z\le10^{-3}\), the four other old lengths are at least \(3/4\), and \(\ell_n\ge3/4\), the only short labels are \(x,z\). Lower-bound \(\ell_n\) with the interval angle box and by triangles through any other anchor and either endpoint:
\[
 \ell_n\ \ge\ \bigl|\,|P-A_i|-|A_m-A_i|\,\bigr|,
 \qquad
 \ell_n\ \ge\ \bigl|\,|Q-A_i|-|A_m-A_i|\,\bigr|.
\]
Three primary classes of at most five points each cannot reach seventeen. The exact two-distance determinant certificate establishing the bound five is included in the standalone checker. No count of possible later points is used.

## Replay

| Common novel slot | Strict contraction profiles | Order/span exclusions | Symmetric | Exact interval closures |
|---|---:|---:|---:|---:|
| \(A_0\) | 3 | 0 | 0 | 3 |
| \(A_1\) | 250 | 95 | 17 | 138 |
| \(A_2\) | 111 | 43 | 17 | 51 |
| \(A_3\) | 0 | 0 | 0 | 0 |
| Total | 364 | 138 | 34 | 192 |

The 192 profiles require 214 radius covers, including eleven equal-radius cases, and 6,500 exact cells at maximum depth 39. The two-small-label gate closes 65 cells. The checker uses standard Python 3, with any unresolved work/depth limit a hard failure.

`python diameter-degree-four-d6-zero-contact-double-same.py | diff -u diameter-degree-four-d6-zero-contact-double-same-replay.txt -`
