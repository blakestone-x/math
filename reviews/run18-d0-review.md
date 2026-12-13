# Adversarial review of the local quadratic defect theorem

13 December 2026 · Checkpoint 18 · Internal mathematical review

**PASS in the stated scope.** The [parameter package](../Derangement-limits/transcendental/d-finite/equation/profile/compact/degree/locus/rational/parameters/README.md) supports the bound $\delta\le2$ for every monic residual quadratic with nonzero constant term over $\mathbb Q_{173}$, and exactly one such quadratic of defect two. I found no blocking mathematical or computational error. A rational quadratic could have defect two only by being this local solution. Its rationality, and the existence of any rational quadratic with positive defect, remain unresolved.

I used the upstream [recurrence degree theorem](../Derangement-limits/transcendental/d-finite/equation/profile/compact/degree/proof.pdf) and [earlier rational exclusions](../Derangement-limits/transcendental/d-finite/equation/profile/compact/degree/locus/rational/proof.pdf) as dependencies. I did not rederive the differential system or independently establish the arithmetic geometry of its rational points. These checks are internal AI-assisted review. External specialist review, priority and formal verification remain open.

## Operator and determinant tests

I regenerated the CSV from the upstream expansion code. The transcript matched and all 14,972,888 bytes agreed with the earlier operator, SHA-256 `4bda612cab612605ea57b12d14ae2ed195e26c1561c4ac66312fce56982d4688`. The exact smoke test on the filter with residual coefficients $(8,-7,3)$ and the denominator restored gave span 27, coefficient degree 623, residual degree 2, symbol loss zero and defect zero. I replayed the submitted local tests and rebuilt the 11-page PDF.

The normalized rows imply all three divisibilities even at zeros of $G(t)G(t-1)$. In particular, $M=[U_0,P_1]_K$ and $[U_1,P_2]_K=K(0)M(t-1)$ since multiplication by $z$ in the monic quotient has determinant $K(0)$. The nonadjacent determinant is also a polynomial combination of the normalized minors. These implications are necessary throughout. The converse used at the special lift requires a nonzero middle row and the two factors $G$ to be units.

I recovered the adjacent factor up to scalar as the gcd of the two endpoint polynomials modulo each test prime. I evaluated shifted rows by Horner reduction in $z$, descending in the constant coefficient and then the linear coefficient, and divided the first two determinants by the recovered factors. This includes repeated roots automatically.

| Reductions modulo 173 | Finite bound 0 | Finite bound 1 | Finite bound 2 |
|---|---:|---:|---:|
| Interior outside symbol pairs | 29,568 | 171 | 1 |
| Interior symbol pairs | 16 | 0 | 0 |
| Distinct boundary roots after the direction test | 322 | 23 | 0 |

There are 195 interior reductions where adding the nonadjacent determinant lowers the adjacent gcd degree. The sole finite bound two occurs at $(157,49)$ with gcd $t^2+154t+29$. This uniqueness depends on the prime. Modulo 151 the analogous interior census has two degree-two gcds, at $(41,122)$ and $(51,20)$. These are candidates from necessary tests alone.

## Endpoint audit

A nonzero leading symbol at both reduced roots excludes negative-valuation parameters immediately. The one-symbol case is addressed separately below. All remaining tests at finite parameters can be made after integral chart scaling. A product of monic linear factors belonging to roots in the chart divides each integral equation integrally. At least one nonzero reduction then bounds the count with multiplicity, also for ramified roots.

For 345 distinct endpoint classes my initial gcd histogram was 330 of degree 7, fourteen of degree 8 and one of degree 14. I independently checked the direction exclusions by triangular elimination of the Taylor vectors. The mixed class $\{0,\infty\}$ must use both endpoint charts. Omitting the second test left a spurious gcd of degree seven in my first cross-check. The submitted common key for that class correctly applies both tests. With both charts I reproduced the last table row. For the two double centers the forms $v^2 T+vxW+x^m U$ have independent directions. At $m=3$ the first and third terms cannot tie for the minimum without the middle one having smaller valuation. At $m=2$ the conic condition includes the two extreme directions.

For the double endpoint classes, I recomputed the Taylor coefficients from ordinary derivatives of $2^{603}q(t/2,z)$ and then used the relation $z^2=ez-d$ for Horner reduction in the root variables. This avoids the submitted binomial expansion of the divided difference. The coefficients through order three agreed over the integers, including the reversed chart. I tested all positive pairwise crossings of coefficient weights and complementary intervals, so crossings not visible on the lower hull were included as well.

| Endpoint | Chart | Unit cases | Distinct input residues | Shared residues with counts |
|---|---:|---:|---:|---|
| Zero | 1 | 10 | 9 | 100 twice |
| Infinity | 1 | 7 | 7 | None |
| Zero | 2 | 9 | 3 | 1 three times, 58 twice, 87 four times |
| Infinity | 2 | 13 | 5 | 1 six times, 58 twice, 87 three times |

The constant unit reached by order three rules out interference from higher powers. On the open cones the monomial dominance checks at both endpoints suffice by linearity. The implementation includes the unbounded interval and each exchange of active indices. At twice-center 6 and valuation ratio 3 the first equation alone allows one unit root counting multiplicity. For the other open cases the tied monomials admit common scaling in each equation and the unit gcd is constant. Exact zero displacement in the parameter is excluded by the constant term or by the final chart interval, and $e=0$ is included in chart 1.

The nonadjacent residual coefficient at twice-center 6, chart 1, input 100 and parameter residue 7 is 34 modulo 173, independently reproduced. For chart 2 it matters that a common integer polynomial divides all the selected leading polynomials within one tied group. A common residue alone would not force the same lift for high valuation of $h$. The checked simple root of that gcd gives a single $u_0$. Each derivative is a unit and the reduced next coefficients separate the cases. At most one case can hold for any fixed pair of root coordinates.

## Parameter infinity

For the reversed polynomial $F$ the two adjacent equations allow subtraction of $(1-v)^{613}F(v/(1-v))$. After rescaling, the initial extra equation is $V(613L-VL')$. At a unit $V$ its joint multiplicity with $L$ is bounded by the gcd of $L,L'$. This is why a simple initial factor excludes any common root in that direction.

The exact top divisibilities and preservation of the radical control terms before reduction. A single symbol root gives a squarefree form, also when the other root lies at an endpoint. With two displacements of different sizes, the small scale argument gains a factor of the smaller scale in each shift correction. At a common symbol center, division can cost the larger displacement because the two sizes are unequal. Their ratio still tends to zero in the residue field. At equal sizes one must divide the alternating expression before reducing. For coincident roots the divided expression has a derivative limit. The admissible unit ratios for a repeated center include both the ground-field units and norm-one elements of the quadratic residue field.

I expanded the two shifted rows directly in a formal scale through orders $m,m+1$ at each symbol root. I used the derivative in the second displacement at a repeated direction of ratio one. Over all 16 pairs I obtained 3,416 gcds of degree zero, 35 of degree one and one of degree two. The exceptional pair comes from the two conjugate roots of $4z^2-z-1$. The exact homogeneous proportionality is needed before forming the third-order terms. The nonzero confluent Vandermonde excludes a leading evaluation outside the tangent span. After dividing by the first displacement the two nonzero proportional vectors have first components nonzero, since otherwise the final-to-middle ratios would be $2\beta$ and $2\gamma$. Equating the last entries forces the common middle-to-first ratio $(\beta+\gamma)/2$. I recomputed the two next coefficients by solving first for the parameter correction and then the ratio correction. They differed. A fixed ordering of the same filter cannot realize both. This leaves at most one root there, and the finite table has bound zero on these pairs.

## Existence, uniqueness and an independent lift

The finite survivor has two simple filter roots 162 and 27 modulo 173 and is coprime to the symbol. Its parameter quadratic is irreducible and coprime to both shifted adjacent factors. The middle row evaluated at the first filter root contains the nonzero class $69t+58$ up to the unit filter root. Hence over the parameter field the adjacent relations do imply the third relation, and undoing the triangular normalization preserves the rank drop. The nonzero middle row makes the common divisibility genuine. Conversely, any degree-two defect at that class would reduce to the same monic parameter quadratic, since no root escapes to infinity. The checked Jacobian determinant 14 is a unit. Each successive correction is unique modulo the next power by Taylor expansion, yielding existence and uniqueness in the complete local ring.

I reproduced the entire submitted lift transcript and separately solved in variables $x,y,a,b$ with
$$
 K=(z-x)(z-y),\quad \tau=a+b\epsilon,\quad
 \epsilon^2=d=77^2-29\pmod {173},\quad
 D=(t-a)^2-db^2 .
$$
Here $d$ is the least nonnegative representative and a nonsquare. I started at $(162,27,-77,1)$, evaluated both cross-multiplied raw determinants at $\tau$ and differentiated them directly in the four variables. In these coordinates the Jacobian determinant is 79 modulo 173, as predicted by $14\cdot4d(27-162)^5$. I solved the linear corrections by pivoting at precisions $1,2,3,6,12,\ldots,3072,4096$ and checked vanishing again at the final modulus. Converting back to monic coefficients gave residues $(158421966,467484282,221804146,689391535)$ modulo $173^4$. All four 4096-byte coordinates together had the same SHA-256 as the submitted lift, `d16f7c90a817456290de6000509ceab1789860664133ffbeb41c243809c47a1a`.

The Jacobian argument also gives algebraicity. A nonempty transcendence basis chosen among the four coordinates would allow a derivation nonzero on one basis element, extending through the finite separable extension. Applying it to the equations contradicts invertibility. Algebraicity does not imply rationality.

## Heights, damaged inputs and limits

With $M=173^{4096}$, I reversed the order of the three lattice generators in each reduction and rechecked the two congruences on every resulting basis vector, plus absolute determinant $M^2$. For each pair of basis rows I formed their cross product $w$ and checked $10^{6000}\|w\|_1<M^2$. A nonzero lattice vector has nonzero integral pairing divisible by $M^2$ with at least one of these vectors. This proves the strict height bound for any rational realization. Primitivity and integrality of the two coefficients force the projective leading coefficient to be a 173-adic unit. No assumption on LLL approximation quality is needed.

The operator digest rejected a one-byte corruption. Changing the lifted seed's final coordinate from 29 to 30 failed the first divisibility check. Removing a listed center from the double-endpoint tests left a nonconstant residual gcd and failed the assertion. The routine computing common unit factors also rejects a pair of identically zero reductions. As another control, the independent finite census modulo 149 gave three degree-two possibilities, at $(73,137),(85,115),(110,113)$, again showing the sensitivity to prime selection.

The height bound excludes a rational defect-two filter up to the stated height only. The all-height global conclusions are $\delta\le2$ and at most one monic rational filter with $\delta=2$. If present it would have both primitive heights above $10^{6000}$. For $\delta=1$ the monic rational gcd is linear, hence the parameter is rational and simple. Neither part establishes a rational example or excludes all of them.
