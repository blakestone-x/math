# Symmetric four-point anchors: degree 24 and the nonfinite-branch projection

**Theorem (computer-assisted).** Suppose \(S\) is a planar set with at least 17 points, at most eight distances, and four collinear points with successive gaps \(a,b,a\), \(a,b>0\). Then \(t=b/a\) is a zero of a nonzero integer polynomial of degree at most 24 and coefficient \(\ell_1\)-norm at most \(10^8 C^4\), where \(C=35\,389\,440\). This improves both bounds in the [degree-48 reduction](symmetric-four-finite-algebraic.md).

More specifically, when \(S\) has no five collinear points, outside the [explicit 941-root affine set](symmetric-affine-exception-index.json) the palette flat defined by the realized anchor profiles has full rank. Thus any additional projection factors can come from the full-rank branch alone. In particular no moving-vertex or unknown-extra-color distance comparison is needed outside the affine set. The 941 roots are **not** the full candidate list; the full-rank distance guards have not been individually enumerated.

If \(S\) contains a five-point line anywhere, use the previous [five-collinear classification](https://github.com/blakestone-x/math/blob/d62e84dc1ce5da0a9e2be4696a512b706ee52b88/Erdos-132-grid/five-collinear-classification.md): after scaling its common step to 1, the squared spectrum is \(1,3,4,7,9,12,13,16\). Both \(a^2,b^2\) in that normalization are integers in the spectrum, so \(a^2t^2-b^2=0\) is a polynomial of degree 2 and norm at most 32. This also handles a fifth point on a different line from the symmetric anchors. Below the no-five assumption is global.

## 1. The projected variable-rank set

Normalize \(a=1\) and let \(s=t/(t+2)\in(0,1)\). In each radius equation regard an unknown palette color as a coordinate vector \(e_i\), and any known color as the zero vector. Both kinds of variable-coefficient row are formed from oriented differences of two of these vectors. The sum equation has row \(a+b\) for two such differences; the difference equation, after dividing by \(t+2\), has row \(s a+b\). Allow every choice of the two differences, disregarding the radius order. This contains all actual rows and, by allowing zero differences, the extra rows needed for palette equality and stationary-coordinate tests.

For a minor with \(r\le4\) variable columns, simply treat removed columns as zero. Enumerate all normalized row variants in each of the four dimensions. A common linear factor may be removed from an individual row only if it has no root in \(0<s<1\), verified by its nonopposite signs at the two endpoints. Common integer scalars can be dropped. The first two-coordinate exterior products in dimensions \(2,3,4\) number 17, 1,784, and 19,565 after primitive normalization. In dimension 2 they are the determinants. In dimension 3 wedge them with one more row. In dimension 4 wedge two of the two-forms.

The dimension-4 search compresses the first two-form by an exact \(S_5\) action. Lift each row to a vector on all five labels (the four unknown colors and the zero label) with coordinate sum zero, by putting minus the sum in the fifth component. Relabeling the five colors acts unimodularly on the sum-zero lattice with basis \(e_i-e_5\). It therefore acts on two-forms and preserves a full wedge up to sign, which does not affect its roots. An antisymmetric two-form matrix lifts by filling the fifth column with minus each row sum and filling the fifth row by antisymmetry. The verifier checks that all relabeled normalized two-forms remain in the enumerated set. All 19,565 are covered by 219 orbits. For any two-form pair send its first member to its orbit representative and apply the same affine relabeling to the second; the latter is still in the full list. This proves the orbit quotient loses no determinant.

After removing powers of \(s\), 1,828 primitive determinant polynomials remain. Factoring gives 450 irreducibles with roots in \(0<s<1\), with 460 distinct roots (21 linear factors, 104 quadratic, 198 cubic, 127 quartic). Convert each root to \(t=2s/(1-s)\), keeping the same multiplicities of distinct allowed roots. This covers every variable-rank drop, and all ratios here are roots of original variable minors in \(t\) of norm at most \(C\). Although a quotient or a primitive factor can have different coefficients, a \(t\) so found still vanishes on at least one unscaled original determinant; the universal row generator is itself made of raw variable-coefficient row shapes.

## 2. Pairwise affine consistency factors

A representative profile is a rank template filled with palette labels in increasing order. For both orders of the known colors, generate all such labels. For a representative first tuple name its unknown labels consecutively in increasing rank; any actual labels can be so renamed. For the second tuple do the same with the labels not used by the first. Check the two chains of increasing labels together with the known-color order by their exact transitive closure; a directed cycle disqualifies the pair. This is an overenumeration of all ordered tuples consistent with some strict palette ordering, up to harmless relabeling of the unknown colors.

For one or two tuples, select a variable-row basis and pivot columns using the certified \(t_0,p\) from the degree-48 proof. That specialization preserves the zero/nonzero status of each variable and augmented minor, so it identifies generic consistency exactly. For a generically inconsistent family of rows and each basis-external row, form the determinant with the partitioned basis rows plus that row, using the pivot columns and the augmented right-hand column. Away from the variable-rank exceptional ratios, simultaneous consistency at the real ratio means all these residual minors vanish. Thus add the polynomial gcd of the nonzero residuals. If an individual template is already generically inconsistent, its roots are included in the individual step and it need not take part in the pairs.

The two sides give 294 and 260 positive roots of pair consistency on their respective intervals. They contribute 244 and 237 new roots beyond the 460 variable-rank points. The union has 941 distinct positive ratios, including \(t=1\) from the rank set. The pair projection factors have degree at most four in this replay, and every guarded pair ratio vanishes on an actual original minor of norm at most \(C\). The 14 low-color exceptions from the [moving-color lemma](symmetric-moving-colors.md) already lie in this union.

## 3. Projecting away the nonfinite branch

Outside those 941 ratios, the moving-color lemma gives at most one nonconstant palette coordinate; any one that moves is absent from every off-line radius tuple. Suppose the profile flat really is positive-dimensional. The remaining seven stationary palette colors contain four old and three new colors. Their linear system has rank 3: otherwise the original flat would move more than one palette coordinate. Every noncentral tuple uses both or more of the new colors and has variable rank 2. To see the latter, use the four variable-column directions \((1,t),(-1,-(t+2)),(-1,t+2),(1,-t)\) before identification of equal colors. Distinct radius entries give different directions for \(t>0\); for either right-half tied midpoint the repeated color has first coefficient zero and second coefficient nonzero, independent of a remaining single color. A noncentral rank-2 tuple and one other tuple must span rank 3. Outside the pair exception set, those tuples are generically compatible. They determine the three stationary palette colors by Cramer's rule over \(\mathbb Q(t)\).

Enumerate the 35 placements of four known colors among these seven on each side of 1. Every rank-3 tuple pair yields a full Cramer palette. Identical palettes can be deduplicated at the certified prime specialization: if the two specialized rank-3 solutions agree, their union is consistent, so the protected augmented minors imply agreement of their generic palettes. A palette generically forced to have zero or coincident colors is invalid wherever the rank is unchanged. For each other palette, test which radius tuples are identically compatible. For a nonidentical one, evaluate its two residual numerators with the common Cramer denominator, take their polynomial gcd, and remove factors supported on \(t\in\{0,1,-1,-2\}\). At any other specialized ratio satisfying the tuple, this gcd must vanish. Keep a pairwise coprime partition of the accumulated gcd polynomials: if two polynomials share a factor, split both by their gcd so the shared factor carries the sum of the respective counts. Tally both the centered and noncentral tuples of each factor. Grant a noncentral tuple at most four points and a centered tuple at most two, with four centered points total because of the no-five assumption. The resulting tally safely ignores order and positivity after the projected event.

| Range | Tuple appearances | Cramer palettes | Generically enough radius vertices | Projected positive roots |
|---|---:|---:|---:|---:|
| \(t>1\) | 3,745 | 17,728 | 0 | 12 |
| \(0<t<1\) | 3,745 | 17,938 | 0 | 10 |

All 22 roots are already in the rank/pair union. Therefore the nonfinite case disappears outside that union, even before checking distances between off-line points.

## 4. Degree and coefficient bound for the remaining case

Outside the union, take any hypothetical configuration and its full-rank four-variable palette. Suppose \(t\) avoids the zeros of nonzero integer polynomials of degree at most 24 and norm at most \(10^8C^4\). The argument in the degree-48 proof lifts the affine radius data and stationary signed coordinates to the rational-function field and its square-root extension. All eight palette colors are stationary, so it suffices to transfer equality of a single pair square to a constant palette square; no pair-vs-pair color comparison is needed.

Using the common normalization \(D_0=4\Delta^2\) from that proof, write the pair square as \((A\pm\sqrt B)/D_0\) and the palette square as \(E/D_0\). The degrees of \(A,E\) are at most 12 and of \(B\) at most 24, with norms \(\|A\|_1\le4500C^2\), \(\|E\|_1\le36C^2\), and \(\|B\|_1\le4\cdot10^6 C^4\). The signed difference is a root of \(F(X)=(X-A+E)^2-B\). Every coefficient in \(X\) has degree at most 24 and norm at most \(10^8C^4\). Strip powers of \(X\) as in the earlier proof: an actual signed difference of zero must already vanish in the formal field, since otherwise the stripped constant coefficient would furnish an excluded root. All signed distances thus specialize to the verified finite-field overcount, where there are no survivors. This contradiction proves the sharpened bound. Ratios in the 941-root union already satisfy smaller degree and coefficient bounds, and the separate five-collinear case was handled above.

## Replay

The existing [finite-field verifier](verify_symmetric_four_finite_algebraic.js) is unchanged. The additional exact projection can be reproduced using Node.js 18 or newer and Python with SymPy:
 
```sh
node verify_symmetric_variable_rank_projection.js \
  | python factor_symmetric_variable_rank_projection.py > rank.json
node verify_symmetric_pair_consistency_projection.js > pair.json
node verify_symmetric_seven_color_projection.js > seven.json
python factor_symmetric_affine_projections.py rank.json pair.json seven.json
```

The output lists the affine roots and checks the containment of the single-unknown and seven-color projections. It does not enumerate the extra full-rank geometric factors.
