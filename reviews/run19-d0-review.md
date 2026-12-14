# Adversarial review of the obstruction at 293

14 December 2026 · Internal mathematical and computational review

**PASS in the stated scope.** I found no blocking error in the [local obstruction](../Derangement-limits/transcendental/d-finite/equation/profile/compact/degree/locus/rational/parameters/irrational/README.md), including the 283 local graphs and the individual-coefficient corollary. The coefficient pair of the 173-adic lift cannot be rational. Which coefficient is irrational remains undecided. Existence of a rational quadratic of defect one remains open.

## Inputs and independent census

I checked the [previous local proof](../Derangement-limits/transcendental/d-finite/equation/profile/compact/degree/locus/rational/parameters/proof.pdf) and [checkpoint 18 review](run18-d0-review.md). The recurrence interpretation and rational exclusions for repeated roots, symbol intersections and small heights remain inherited from the [degree theorem](../Derangement-limits/transcendental/d-finite/equation/profile/compact/degree/proof.pdf) and [rational case](../Derangement-limits/transcendental/d-finite/equation/profile/compact/degree/locus/rational/proof.pdf). I did not rederive the differential system or rerun the old height sieve.

The [operator expansion](../Derangement-limits/transcendental/d-finite/equation/profile/compact/expand.py) regenerated 14,972,888 bytes with SHA-256 `4bda612cab612605ea57b12d14ae2ed195e26c1561c4ac66312fce56982d4688`. Its transcript and both submitted checker transcripts matched. The Tectonic rebuild agreed with the submitted PDF in extracted text.

I iterated in descending constant coefficient and then descending linear coefficient. I formed the powers of $z$ in the quotient using the recurrence on the linear coefficient of $z^i$ and the constant coefficient $-c$ times the preceding linear coefficient. I took **all three normalized minors at every pair**, including those screened out by the adjacent gcd. I recovered $G$ from the endpoint gcd and its leading coefficient. The unit leading coefficient of $G$ and coprimality to $q_0(t-1)$ justify reduction of the normalization.

Writing $m_{ij}=[U_i,U_j]$, I recovered the raw tests from

$$
 M=G(t-1)m_{01}+\rho(t-1)m_{02},\qquad
 cM(t-1)=m_{12},\qquad
 N=G(t)m_{02}+\rho(t)G(t-1)m_{12}.
$$

The second equation uses determinant $c$ for multiplication by $z$. Necessity persists at zeros of either $G$ factor. Reversing the implication there would be unjustified.

| Prime | Interior classes | Adjacent degrees 0 / 1 / 2 | Also outer | Normalized |
|---:|---:|---:|---:|---:|
| 293 | 85,556 | 84,993 / 557 / 6 | 85,272 / 283 / 1 | 85,273 / 283 / 0 |
| 173 | 29,756 | 29,389 / 365 / 2 | 29,584 / 171 / 1 | 29,584 / 171 / 1 |

After sorting the retained rows, both SHA-256 values agreed with the transcript. At 293 I found adjacent degree two at $(82,202),(146,194),(151,51),(160,82),(221,28),(228,259)$. Only $(160,82)$ survives the outer test in degree two. Modulo $(t+31)(t+32)$ its normalized minors are $134t+233,171t+27,0$. The first evaluates to 47 and 181 at $-32,-31$ respectively. The independent derivative witnesses 269 and 220 also reproduced.

## Sharpness and the 283 graphs

I differentiated the full Horner recurrence with respect to $t,b,c$, including variation of the quotient relation. All 283 linear gcds had a nonzero normalized pivot row and a unit determinant in $(t,b)$ for the two minors through that row. All three two-column determinants were nonzero 281 times, only the $(t,c)$ determinant vanished once, and only the $(b,c)$ determinant vanished once. The submitted final assertion allows either of two minors to be nonzero. The actual transcript and my direct check establish the stronger $(t,b)$ condition needed to prescribe $c$ in every case.

At $(74,0,98)$ the $(t,b)$ determinant is 104. I lifted the inverse defining $\rho$ by two Newton steps, recomputed the normalized rows modulo $293^4=7,370,050,801$ and used finite differences for each digit correction. All three normalized minors vanish at the following residues.

| $c$ | $t$ | $b$ |
|---:|---:|---:|
| 98 | 6,992,820,114 | 3,725,909,595 |
| 391 | 4,579,695,847 | 6,081,215,586 |
| $-195$ | 717,510,487 | 997,589,699 |

The proof for every prescribed lift uses the nonsingular Jacobian and completeness. The unit pivot makes the third minor redundant throughout the neighborhood. The global bound counts parameter roots with multiplicity.

## Endpoints and ramification

Monic division by the product of the integral root factors works after passing to finite extensions, so multiplicities and ramified parameters are covered. For distinct endpoints I computed the leading vectors from $2^{603}q((k+2v)/2,z)$ and solved for the coordinates of the other evaluation by matrix inversion. In the simple case I completed the two vectors to a basis and tested the final coordinate. At the two double centers the restrictions follow from the minimum weights of $v^2,vx,x^m$. For $m=3$ the extreme terms cannot minimize together. For $m=2$ the initial triple lies on a conic. The mixed pair needs both endpoint tests. At 293 the initial histogram was 572 of degree seven, twelve of degree eight and one of degree fourteen. The tests left 569 of bound zero and 16 of bound one. At 173 I obtained 322 and 23 respectively.

For the double endpoints I rebuilt the exact integer Taylor data by composition and Horner reduction in $z$ using $z^2=ez-d$, in the polynomial ring on $e,d,v$. All 40 distinct determinant expansions agreed through $v^3$, covering both adjacent tests and the outer test at both endpoints. I reviewed the bounding-ray inequalities and crossings of minimum lines for the open ranges. A constant unit by layer three makes higher layers irrelevant at positive parameter valuation. The isolated cut at twice-center 6 and ratio 3 needs the first equation's unit part, which is linear. Other simultaneous ties permit a common monomial scaling within each equation and have constant unit gcd.

For the remaining charts I reran the residue tests in reverse order with different samples between crossings. I used the checked Taylor coefficients, stripped powers of the parameter variable and tested all eligible single-power leading equations in each repeated group.

| Prime | Chart | Zero before / after outer test | Infinity before / after |
|---:|---:|---:|---:|
| 293 | 1 | 12 / 7 | 7 / 4 |
| 293 | 2 | 15 / 8 | 16 / 10 |
| 173 | 1 | 10 / 5 | 7 / 4 |
| 173 | 2 | 9 / 5 | 13 / 7 |

The last interval has a nonzero constant reduction in at least one equation, also excluding zero parameter displacement. Equality of initial residues would not imply equality of lifts for arbitrary valuation of $h$. The **integer** gcd of the leading polynomials has a simple root in the shared class. Its common lift legitimizes the next comparison. At 293 the next digits for inputs 1 and 147 were $(291,107)$ and $(25,182)$ at zero, and $(290,141,155)$ and $(203,211)$ at infinity. All are distinct within their group. The 173 digits agree as well.

## Negative parameter valuation

Subtracting the transformed shift of the reversed polynomial gives the correction $V(613L-VL')$ after division by the scale. At a unit this bounds multiplicity by the gcd of $L,L'$. The one-symbol case has a simple initial form, including when the second root is an endpoint. For unequal scales at a repeated symbol, division by the displacement difference costs at most the inverse of the larger displacement. The shift correction contributes the smaller scale, leaving positive valuation.

I independently expanded shifted and unshifted evaluations through the first correction using derivatives of the symbol coefficients. I formed their wedge before taking the leading term and differentiated in the second displacement at a repeated center with ratio one. I generated the norm-one ratios by taking $(p-1)$st powers of projective representatives in the quadratic field. The union with ground-field units is needed at repeated centers.

| Prime | Symbol pairs | Finite positive | Direction gcd degrees 0 / 1 / 2 |
|---:|---:|---:|---:|
| 293 | 26 | 0 | 9,276 / 77 / 1 |
| 173 | 16 | 0 | 3,416 / 35 / 1 |

At 293 the exceptional ordered roots in my enumeration were $276,237$, with ratio 55. The two possible parameter directions were 274 and 36. Solving the correction equations using the common middle-to-first ratio gave displacement corrections 203 and 78 respectively. They cannot hold simultaneously for a fixed ordered filter. At 173 I likewise found two distinct corrections at the conjugate pair. Exact leading proportionality in characteristic zero is needed here and follows from the checked top coefficient identities. The confluent Vandermonde argument forces both unshifted evaluations to have the required extra order before linearization. The first components cannot both vanish because the last-to-middle ratios would be distinct.

## From uniqueness to the individual-coefficient conclusion

At 173 I recovered the sole normalized quadratic gcd at $(157,49)$ and computed the four-equation Jacobian independently by finite differences modulo $173^2$. All entries matched, with determinant 14 modulo 173. Coprimality to the shifted $G$ factors and a nonzero middle row over the irreducible quadratic residue field justify the rank drop after lifting. The degree bound and absence of an escaping root at that class force any defect-two solution to reduce to the same monic parameter polynomial. Thus the local lift is unique.

A nontrivial derivation on a transcendence basis of the four lifted coordinates would extend through the finite separable algebraic part and contradict the invertible Jacobian. Thus the field $L$ generated by the filter coefficients is a number field. The monic gcd is defined over $L$, and its Bézout identity and divisibilities persist under every embedding. The inclusion into $\mathbb Q_{173}$ is unique since the images of both generators are fixed by local uniqueness. An embedding in $\mathbb Q_{293}$ would retain defect two, impossible. This excludes $L=\mathbb Q$. Composition with the inclusion shows that every automorphism of $L$ is trivial, excluding degree two.

If $L$ embedded into a finite nilpotent Galois extension, its image would have a proper fixing subgroup $H$. The first upper central term outside $H$ furnishes an element normalizing $H$ but outside it. Restriction would give a nonidentity automorphism of the image. If each generator separately belonged to some such extension, the two Galois fields could be taken in a common algebraic closure with those generators. Their compositum has Galois group a subgroup of a product of finite nilpotent groups, hence is nilpotent. This proves the stated conclusion for at least one individual coefficient. It gives no choice of coefficient and no exclusion of all solvable extensions.

The remaining rational possibility is defect one, with a single simple rational parameter and coefficient degree 622 under the inherited symbol exclusion. The local families alone do not prove existence over the rationals. This is an internal AI-assisted review. External specialist review, formal verification and priority remain open.
