# A sharper N17 cluster filter and twelfth-angle boundary cones

This is an **N17-only** supplement to the [verified 59-profile five-deficit diameter seven-cycle ledger](../c7-five-deficit-cluster-filter/README.md). It adds exact box-specific cluster estimates and a new local first-order obstruction near angular multiples of \(\pi/12\). It leaves **40 necessary profiles on 22 words**, after 19,867 boxes at a per-row budget of 1,000 boxes and depth 36. The 98-profile ledger for the seven-point core alone is not superseded by this N17 result.

## More precise certified anchor errors

Keep the exact nominal triangle/pentagon anchor and squared-palette checks from the preceding cluster filter. For a bound \(\theta\) on all seven individual angle deviations, their sum being zero bounds the \(j\)-th direction prefix deviation by \(\min(j,7-j)\theta\). The largest vertex discrepancy sums only the first six edge errors, giving \(\delta\le11\theta\). Also \(\eta\le2\theta\) for squared palette errors. The quantitative cluster condition \(\eta+3\delta\le1/100\) thus holds for \(\theta/\pi\le1/11000\), using \(\pi<22/7\).

The checker can also use the actual width of the box rather than this uniform estimate. Form every accumulated direction prefix interval from both the forward prefix and its complement to the exact full turn sum. For each vertex its cumulative position error is at most \(\pi/D\) times the sum, over the walked edges, of the maximal endpoint deviations of these prefix intervals from the nominal prefixes. The exact nominal polynomial positions group the seven vertices according to their regular polygon anchor. For each nominal anchor choose its representative with the smallest certified positional-error bound; their maximum is bounded by \(22C/(7D)\), with \(C\) the largest chosen grid-prefix sum. For squared palette error use the exact outward enclosures of \(2-2\cos t\) at the box and nominal endpoints, with error bounded by \(E/T\), where \(T=2^{52}\) is the trigonometric interval scale. Test
\[
 100(7DE+66TC)\le7DT.
\]
This is precisely the sufficient rational bound \(E/T+3\cdot22C/(7D)\le1/100\). Rejection still requires the unchanged cluster pair-capacity test, and uses only the original allowed near-zero counts. A diagnostic witness box is never substituted for a whole-box condition.

## Local cones at twelfths of \(\pi\)

Try nondecreasing old base values in \(\{0,\pi/12,\pi/6,\pi/4,\pi/3\}\) with weighted total \(\pi\), except the all-even twelfths already covered by the previous angle cones. Evaluate the exact collapsed closure and the base squared chord outputs in \(\mathbb Q(\sqrt2,\sqrt3)\). Start with doubled cosines \(2\) and \((\sqrt2+\sqrt6)/2\) and generate later ones by the cosine recurrence. Doubled sines are shifted doubled cosines. If collapsed closure fails or two occurrences of one label have different exact base squared values, skip that base, rather than assuming any local rigidity.

An output not corresponding to one of the five standard virtual angles is harmless: omit that chord derivative from the linear system. For every retained chord row use the first derivative of \(F(a,b)-S_t\), with no rescaling; double both closure rows and add the exact weighted sum. Just as for the preceding cones, a physical solution has all these linear residuals bounded by \(54p^2\), where \(p\) is the maximal absolute old-angle deviation from the base. The proof is unchanged: each prefix deviation is at most \(3p\), virtual output deviations are at most \(2p\), and the chord second derivative is at most \(20p^2\).

Gaussian elimination uses the rational-basis field \(1,\sqrt2,\sqrt3,\sqrt6\), multiplication with \((\sqrt2)^2=2\), \((\sqrt3)^2=3\), and division by multiplying the other three Galois conjugates and dividing by the rational norm. Every represented unit coordinate row is explicitly re-multiplied against the source matrix. Bound field coefficients by \(|a|+2|b|+2|c|+3|d|\). The endpoint coordinates of the equal-base groups suffice to capture \(p\); when all relevant unit vectors are exactly represented, the resulting \(p\le54Cp^2\) contradicts the certified strict box bound \(p<1/(54C)\). Thus there is no rejection unless the box is sufficiently close and all needed representations check exactly.

## Replay

The Python 3 checker verifies the exact 59-row digest, visits 19,867 boxes, and eliminates 19 profiles. The 40 remaining gap counts are \(1,15,6,18\) for gaps 2 through 5. The improvement includes the increased bounded interval effort; it is not attributed to either new gate alone. Use --profiles to print the canonical exact list.

The canonical residual list SHA-256 is `0b10944ecaa5804be725024a6c7ce9cab666f373e1050e990b5c00e43ad0d22b`.
