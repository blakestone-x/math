# Independent review of the recurrence-degree defect locus

**PASS · 13 December 2026 · AI-assisted internal review**

I found no blocking error in the [defect-locus proof and certificate](https://github.com/blakestone-x/math/blob/main/Derangement-limits/transcendental/d-finite/equation/profile/compact/degree/locus/README.md). This covers the quadratic criterion, absolute irreducibility, degree, birationality, genus bound, fixed-number-field finiteness, the higher-degree hypersurfaces and the two rationality thresholds. I used the [preceding degree theorem](https://github.com/blakestone-x/math/blob/main/Derangement-limits/transcendental/d-finite/equation/profile/compact/degree/proof.pdf), including its linear defect bound, endpoint identities, indicial data and finite-parameter normalized row spaces. I did not rederive the analytic derangement system.

For a monic quadratic $K$ with $K(0)\ne0$, the criterion is exactly

$$
\delta(K)>0 \quad\Longleftrightarrow\quad [K]\in C_2\ \text{and}\ K\nmid A^2.
$$

This concerns the extra gcd defect, separate from the symbol multiplicity correction. The assertion about number fields is finiteness in each fixed field. The existence of a rational exceptional quadratic is open.

## Independent factorization and projection checks

I used the 28 integral lag polynomials with file SHA-256 **4bda612cab612605ea57b12d14ae2ed195e26c1561c4ac66312fce56982d4688**. The submitted modular transcript replayed exactly. For an independent computation I changed the three sections to $c=7P_2+P_0$, $a=P_0$, $b=P_1+3P_0$ and used $c$ as the denominator chart. I collected the two divided minors of $(c,a)$ and $(c,b)$, computed their resultant in the partner variable and divided by $c(x)^{28}$ pointwise. I interpolated at $19\omega^j$ for a primitive 1,024th root $\omega$, using an inverse number-theoretic transform. I checked four off-grid evaluations for every row.

Coprimality of the denominator chart with the other sections and the alternate resultant identity give a binary form of degree 756. Every specialized polynomial retained this degree, was squarefree and coprime to the denominator, and factored back to the input. At each prime separately, the intersection of attainable positive subset sums at most 378 became empty. The final column counts remaining sizes after the indicated row.

| Prime | $t$ | Factor degrees | Sizes left |
|---:|---:|---|---:|
| 998244353 | 127 | 3, 3, 750 | 2 |
| | 128 | 2, 4, 4, 8, 10, 14, 116, 299, 299 | 1 |
| | 129 | 8, 24, 180, 544 | 0 |
| 1004535809 | 127 | 2, 8, 8, 29, 29, 340, 340 | 26 |
| | 128 | 6, 8, 8, 45, 45, 48, 65, 65, 466 | 3 |
| | 129 | 1, 1, 1, 1, 3, 3, 6, 7, 7, 8, 10, 10, 22, 22, 78, 576 | 3 |
| | 130 | 1, 1, 2, 2, 10, 13, 13, 26, 26, 26, 26, 150, 460 | 2 |
| | 131 | 1, 1, 2, 24, 84, 84, 560 | 0 |
| 469762049 | 127 | 6, 6, 31, 31, 128, 277, 277 | 26 |
| | 128 | 2, 40, 63, 63, 82, 82, 125, 125, 174 | 6 |
| | 129 | 2, 3, 3, 9, 9, 730 | 0 |

The leading coefficient of the chart is a unit at each test point, so long division localizes only there. A proper factorization over $\mathbb Q(t)$ would give a factor degree in the intersection by Gauss's lemma and preservation of the total degree. Thus the ordered parameter polynomial is irreducible over $\mathbb Q(t)$. This step gives arithmetic transitivity. The separate geometric argument below is necessary.

At a simple zero, the local resultant order is one. Thus the divided minors have one transverse intersection over this parameter. On the diagonal they are symmetric, forcing dependent differentials there. Consequently the involution exchanging partners acts freely, and the unordered scheme has 378 reduced points over an algebraic closure of the parameter field. The rank-drop equations on the ordered cover give precisely these divided minors away from the diagonal, with the chart section invertible.

At $t=127$ modulo $1004535809$ I obtained a second witness

$$
K=z^2+259958394z+832626404.
$$

I computed the remainders by Horner recursion in $z$ before translating $t$. All three raw minors have degree 1206 and vanish at 127. The two consecutive minors have monic gcd $t-127$. This verifies the collision itself, which cannot be inferred just from the degree-two factor. The transverse solution lifts with $t$ fixed. No finite base point occurs there. The full-degree Sylvester rank bounds the gcd degree at this lift by one, hence also at a general point of the irreducible image. Since the actual parameter is a common root on the dense finite chart, a linear gcd recovers it rationally. This verifies birationality of the projection.

## Endpoint branches, absolute irreducibility and genus

At each of $998244353$ and $1004535809$ I recomputed all 18 endpoint orders, including the reversals, and used the fiber at $z=13$ in place of $z=1$ to check birationality of the specialized plane parametrizations after base removal. The two lists of orders, with half-integers last, were

- $1,2,3,4,5,6,7,8,1$ at zero, with double endpoint $2$.
- $6,5,4,3,2,1,3,2,1$ at infinity, with double endpoint $139/2$.

For each order $m$ the polynomial $H_s$ of Section 9 had degree $28-m$, no zero root and no repeated root. Both auxiliary coprimalities held. At a simple endpoint $v=t-s=x^m w$ turns the third-to-second coordinate ratio into a simple equation in the other point, followed by a simple equation in $w$ with nonzero solution. The two preimages are distinct, so $x$ is also a local uniformizer for the unordered branch and its ramification index is $m$.

The sets of branches at $s=1,4$ are Galois stable and have sizes 26 and 23. On the normalization geometric components are disjoint and conjugate by arithmetic irreducibility. Their number divides both sizes. This proves absolute irreducibility. Omitting both double endpoints, the ramification contributions sum to 966. For the degree-378 map [Riemann–Hurwitz](https://stacks.math.columbia.edu/tag/0C1B) gives $2g-2\ge966-756=210$. Faltings's theorem applies to the smooth projective normalization, and birationality adds only finitely many possible singular points of the plane model.

## Degree and the vertical components

The normalized rows have no common zero at a nonzero finite $z$ for finite $t$. Such a zero would annihilate two consecutive normalized linear pairs at parameters differing by one, violating the preceding linear classification. At zeros of $G$, the last two rows must be used together to detect the base at infinity. A zero of $b$ there would make the specialized primitive row zero. The rational endpoint parameters avoid all translates of $G$ by the prime-field check in the submitted certificate.

I checked the dimension argument on boundary forms as well. The first and last jet blocks pivot triangularly at the generic parameter. The remaining finite nonzero roots give the shifted admissible problem. This proves finiteness of the projection. The generic full-rank test and the maximal-minor height bound then give pure codimension two. At fixed $t$, a general double point imposes two conditions by separability and birationality. For distinct points the successive general-point projections in Section 5 apply until the image is planar. A further distinct preimage of a general point would contradict birationality. This excludes other vertical divisors.

For a map of ranks $f+1$ to $f$ dropping to $f-1$, the expected-codimension class is $c_1^2-c_2$ of the virtual difference. The total Chern class $(1-h)^{-28}(1+e_f\tau)$ gives $378h^2+28e_f h\tau$. The simple finite vertical lengths are $m$. The double endpoint equations have the form $v^2-rx^m$ and $x(v-dx^{m-1})$. The intersection orders on the two factors are 2 and $m$. When $m=2$ the excluded coincidence $r(0)=d(0)^2$ is a conic condition on the last evaluation in a plane image of degree 27, so the generic length is still $2+m$. The two endpoint totals are 39 and 29.

At $t=\infty$ the pair of initial forms is $H$ and $xH+\beta v(v\partial_v-603)H$. Every zero of the first is simple and off $xv=0$, so the second is nonzero there. The length is $m(m+1)$. Even with colliding complementary roots, the other jets can be eliminated over the local ring by the nonzero confluent determinant. Thus a single simple occurrence on the symbol admits no horizontal branch over infinity. The symbol lengths sum to 74. The projected horizontal degree with multiplicity is

$$
28(603+10f)-39-29-74=16742+280f.
$$

The reduced birational quadratic case gives 17,302.

## Symbol pairs and higher degrees

I independently split $A$ over $\mathbb F_{230089^2}$, obtaining multiplicities $1^{15},2^4,4^1$. I checked the reversed tangent polynomials via binomial coefficients for their Taylor terms. All 20 retained degree, nonzero constant term and squarefreeness. For a double evaluation at a repeated root I used the Euler derivative. I constructed the second adjacent minor separately and checked the identity $\alpha\beta M(t-1)$ before taking each gcd. All 210 gcds were one, with the following degree counts.

| Degree of the first minor | 1204 | 1203 | 1202 | 1201 | 1200 | 1198 |
|---|---:|---:|---:|---:|---:|---:|
| Pairs | 120 | 60 | 10 | 15 | 4 | 1 |

Full degree and preserved multiplicities give the characteristic-zero exclusions. Raw full rank implies normalized full rank even at zeros of a translated $G$. Thus all monic quadratics supported on $A$, equivalently those dividing $A^2$, have defect zero.

For $f\ge3$, the section $K=zK'$ over $\overline{\mathbb Q}(t)$ is scheme-theoretically the preceding incidence with parameter $t-1$ by the unit pivot. Every positive-dimensional projective component meets the hyperplane and must contain the generic point of the irreducible section by dimension. There the local ring is one-dimensional and quotienting by the hyperplane gives a field. A principal maximal ideal therefore forces regularity and a unique component of multiplicity one. This argument uses geometric integrality of the total horizontal variety over the constant field. It does not presume geometric integrality of the 378-point fiber over the algebraic closure of the parameter field. The image hyperplane section contains $z C_{f-1}$. Since $d_f<2d_{f-1}$, its generic projection degree is one. This proves the asserted degree without multiplicities and generic defect one. For $f>2$ this only gives the stated membership test away from multiple occurrences on $A$.

I also solved the triangular dual equations as a single square system. The determinants below are for the two consecutive Hankel blocks at the two starting degrees.

| Prime | $t$ | $d$ | First | Second | Remainder rank |
|---:|---:|---:|---:|---:|---:|
| 998244353 | 7 | 20 | 875754191 | 105151639 | 19 |
| 998244353 | −1 | 28 | 423751375 | 440282741 | 27 |
| 1004535809 | 7 | 20 | 275898195 | 579203731 | 19 |
| 1004535809 | −1 | 28 | 276434704 | 657839286 | 27 |

At $998244353$ I further tested $f=20,21,33,64$ at $t=7$ and $f=28,29,33,64$ at $t=173$. Solving on the first $d$ columns with monic last coefficient and intervening free coefficients zero always gave nonzero constant coefficient, no symbol root and remainder rank $f-1$.

The unbounded argument uses persistence of the two nonzero minors and generic uniqueness of the annihilating functional. Padding by high zeros preserves the linear system on the initial coordinates, proving uniqueness on a nonempty open set. The monic and nonzero-constant open conditions each meet the same irreducible kernel bundle. Recovering the functional by linear algebra gives dimension $f-2$ for the rational family at $t=7$ when $f\ge20$. For variable $t$ and $f\ge28$ one gains a parameter and obtains a dense rational chart of the horizontal incidence. The birational projection gives rationality over $\mathbb Q$ and density of rational exceptions.

The review does not assert that either threshold is minimal, classify all higher-degree points supported on the symbol, or decide rational existence in degrees 2 through 19. It is internal computational and mathematical review. External review and formal verification remain outstanding.

I compared the final README and twelve-page proof with the statements above and confirmed that the reviewed certificate and transcript were unchanged.
