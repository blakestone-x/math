# Exact exclusion of the angular-progression orbit family for five diameters

**Proposition.** In the N17 Erdős–Pach #132 branch with exactly five disjoint diameter edges, exactly four retained monic pair-factor types, and four distinct projective angle values and five diameter directions forming an angular progression, the endpoint geometry is impossible. More directly, no pair of unequal-radius concentric five-point orbits in the co-rotating form below can have the stated diameter matching and at most eight distances. This eliminates the AP part of the [four-factor refinement](../m5-four-factor-angular-geometry/README.md), not the entire four-factor branch.

The four-factor refinement already forces, in this AP case, the midpoints to co-rotate with representatives of their unit diameter directions. Hence the ten endpoints are two sampled concentric circular orbits of five vertices each, with common step \(\sigma\), and the diameter matching joins equal indexes. Equal radii would give ten cocircular points and are already excluded in N17; a zero radius would give repeated endpoints. Scale the larger radius to one and the smaller to \(x\in(0,1)\). Put \(v=\cos\sigma\) and \(X=x^2\), and require that the four shorter projective angles from the offsets \(j\sigma,\ j=1,\ldots,4\), are all distinct and nonzero. In particular \(v\ne0,\pm1\). Both signed offsets occur for every \(j\) in the cross-ring pairs of the sampled orbits.

## Exact scale-free formulas

Let \(T_j(v)=\cos(j\sigma)\) and \(U_{j-1}(v)=\sin(j\sigma)/\sin\sigma\) be the Chebyshev polynomials, and put \(A_j=2-2T_j\) for \(j=1,\ldots,4\). The eight same-ring squared lengths are \(A_j,XA_j\). These are all nondiameters. At least one overlap between the two sets is required, since at most seven distinct nondiameter lengths are allowed. Fix an ordered overlap \(X=A_a/A_b\), with \(a\ne b\) and \(A_b\ne0\).

Let \(\delta\ge0\) be the absolute deviation of the matching phase from the antipodal angle, and set \(r=x\cos\delta\), \(b_0=x\sin\delta\sin\sigma\). The matching diameter square and the cross squares are
\[
 D=1+X+2r,\qquad C_{j,\pm}=1+X+2rT_j\pm2b_0U_{j-1}.
\]
Swapping the two signs if necessary does not change the analysis. The circle norm is \(r^2+b_0^2/(1-v^2)=X\).

Use irreducible factors \(f\) over \(\mathbb Q[v]\) and exact arithmetic in \(\mathbb Q[v]/(f)\). At a true root of \(f\), two polynomial expressions agree exactly iff their remainders agree, because \(f\) is the minimal polynomial up to a scalar. For rational expressions apply this after checking denominators, or use a common nonzero denominator. In particular a factor can be dropped if \(vA_b\) vanishes, or if the four \(T_j^2\) are not distinct or one equals one: these are forbidden projective coincidences.

## One same-ring overlap

The same-ring union now has exactly seven values. Both signed step-one cross squares must be chosen from those values. Enumerate all unordered pairs of choices, permitting equality. With \(c,d\) the chosen numerators on denominator \(A_b\), put \(R=c+d-2(A_a+A_b)\) and \(S=c-d\). Then
\[
 r=\frac{R}{4vA_b},\qquad b_0=\frac{S}{4A_b}.
\]
The circle norm requires the polynomial
\[
 R^2(1-v^2)+S^2v^2-16v^2(1-v^2)A_aA_b=0.
\]
It is not identically zero; the verifier checks this in every chart. For every retained factor compute all nondiameter squares on common denominator \(2vA_b\), including both signs of all four cross squares, and the diameter on the same denominator. Reject a zero square, a nonmatching square equal to the diameter, or more than seven nondiameter residues. All 336 charts fail. This test does not even need real root isolation or physical order checks.

## Two or more same-ring overlaps

Choose also a second, different ordered overlap \(X=A_c/A_d\). Then \(A_aA_d-A_cA_b=0\). The Laurent ratio factorizations in the earlier refinement show it is nonidentical, and the verifier also checks that directly in the variable \(v\).

There are at least two cross squares, from two distinct steps \(j,k\), equal to same-ring values. To prove this, the shorter circular magnitudes \(r_j\in(0,\pi)\) of \(j\sigma\) are all distinct by the projective angle hypothesis. The matching is the strict longest cross distance, so \(\delta<r_j/2\) for every \(j\); otherwise the available signed shift toward antipodal would improve or tie it. Therefore \(1+X+2x\cos(r_j-\delta)\), one cross square from each step, are four distinct values. The same-ring union contains at least five values: two size-four positive finite sets cannot equal their unequal positive dilation. Since there are at most seven nondiameter values, at least two of those four cross values must lie in the same-ring union.

For each admissible overlap factor, enumerate the two distinct steps, their signs, and both chosen same-ring labels. Scale by \(A_b\) and solve
\[
 T_j(2A_b r)\pm U_{j-1}(2A_b b_0)=c-(A_a+A_b)
\]
and its companion at step \(k\), with \(c\) the chosen scaled label. The determinant cannot vanish at a physical angle, as its vanishing forces the line phases of the two signed offsets to agree modulo \(\pi\), contrary to distinct shorter projective angles. Equivalently the determinant times \(\sin\sigma\) is a signed sine of the difference of these offsets. The exact field divisions are verified. Every one of the 72,576 resulting field candidates fails the circle norm; the later endpoint palette check would only make the filter stronger.

Thus the entire angular progression orbit part of the four-factor branch is excluded. This leaves the fixed angular charts and the continuous three-plus-two cosets. Run the companion checker with SymPy 1.14. No numerical root finding, sign test, or extension search is used.
