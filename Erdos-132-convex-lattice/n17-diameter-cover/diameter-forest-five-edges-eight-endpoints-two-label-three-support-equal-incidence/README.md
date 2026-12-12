# Equal-gap full-palette routes fail away from structural and palette phases

**Proposition.** In the equal-gap special two-label case of the [three-support, no-special-reuse reduction](../diameter-forest-five-edges-eight-endpoints-two-label-three-support-phase/README.md), the 17-point phase projection can omit all anchor-triple witness polynomials. Outside the two isolated angle values, it suffices to use, in each affine axis family, the 218 structural and palette-collision Laurent witnesses and one rational denominator/palette face polynomial of degree 130. This is a sharper finite projection, not an exclusion of those exceptional phases.

The two affine families and their 64 routes are exactly those in the base reduction. In each family, eight generic rational-coordinate routes have seven different nonunit label functions. The eight routes in each family in fact have the same rational palette: the checker compares canonical numerator sets after cross-multiplying their common denominators. For that representative palette \(\{A_1/D,\ldots,A_7/D\}\), record a denominator/palette face polynomial vanishing at every zero of \(D\) or a difference \(A_i-A_j\). All other routes are already covered by the structural witnesses (including the direct metric-collision witnesses on the eight-label routes). The base calculation with the anchor witness step omitted leaves 218 Laurent polynomials per family, of degree at most 88 after monomial powers are removed.

## Counting simultaneous anchor specializations

Use the three known noncollinear anchors \(0,1,1-Z^3\) from the \(P_4\). An assignment of three squared radii determines at most one point by linear subtraction of the circle equations. In the generic full palette there are seven possible radii. For \(s=|1-Z^3|^2=2-Z^3-Z^{-3}\) the necessary anchor identity for assigned squared radii \(a,b,c\) is
\[
[\,2a-2c+2s-s(a-b+1)\,]^2=s(4-s)[\,4a-(a-b+1)^2\,].
\]
Evaluate this for all \(7^3\) ordered assignments in the canonical Laurent ring \(\mathbb Q[\omega,Z,Z^{-1}]/(\omega^2-\omega+1)\) after clearing \(D^2\). Exactly six are identities in each family.

For a nonzero Laurent polynomial \(A(Z)+\omega B(Z)\), shift away monomial powers of \(Z\) and take the rational coefficient norm \(A^2+AB+B^2\). This is nonzero and contains every actual nonzero complex \(Z\)-root of the original polynomial. Make each norm monic and squarefree. The denominator/palette face polynomial is the least common multiple of these squarefree norms for \(D\) and the 21 pair differences. It has degree 130. For every nonidentity anchor polynomial, remove its gcd with this face polynomial; this only omits already recorded exceptional phases. There remain 318 nonconstant polynomials, counting triples separately, and 174 different ones.

Partition these squarefree rational polynomials into pairwise coprime blocks by repeated exact gcd splitting. The weight on a block counts how many of the original ordered triples had a polynomial divisible by that block. All gcds are taken exactly over \(\mathbb Q\). The total degrees of the blocks at weights \(1,2,3,4,6\) are respectively \(1286,4988,32,128,32\) in each family; there are no other weights. A phase off the face polynomial therefore satisfies at most six **nonidentity** triple equations, since one \(Z\) cannot be a root of two distinct coprime blocks. Adding the six identities gives a total at most twelve ordered triples.

In a 17-point configuration there are nine isolates. Moreover the four ordinary endpoints not on the special \(P_4\) lie on the other two diameter components, so they also have only nonunit radii to the three special anchors. These are thirteen distinct points, and the noncollinear anchors make their radius triples distinct. All thirteen must use the complete seven-label palette, contradiction. Thus no regular full-palette route contributes an extra necessary phase beyond the structural and denominator/palette exceptional roots just recorded.

## Replay

Run `python3 verify.py | diff -u replay.txt -` with SymPy 1.14. The sibling base phase checker is imported for its fixed angle and D4 route generator. Its final anchor-witness union is replaced by the exact ordered-triple incidence calculation above; no other witness generation changes. This addendum does not solve the resulting finite exceptional phase list.
