# Complete coupling on elementary abelian ternary groups: exact rank dichotomy by three finite orbits

Internally audited manuscript, 27 December 2026. Independent mathematical/source review passed, with separate independently reproduced stronger support obstruction. Companion to the Walsh and cyclic-order programs, not a distinct named open question. Primary Russell Lyons, Determinantal probability measures, Publ. Math. IHÉS 98 (2003),167–212, §11 printed pp205–206, DOI10.1007/s10240-003-0016-0, math/0204325, direct published PDF https://numdam.org/item/10.1007/s10240-003-0016-0.pdf#page=39 and author copy https://rdlyons.pages.iu.edu/pdf/bases.pdf printed pp41–42. Source asks for one coupling of irreducible-isotypic projection DPPs having correct law for every partial union. For finite abelian group these components are rank1 and complete coupling is a random permutation assigning character to ground point. Source reports cyclic computer tests through order7, not the ternary rank2 case.

**Theorem.** The elementary abelian ternary group F3^d admits a complete Fourier determinantal coupling precisely when d≤1. Every finite group with a quotient F3² therefore lacks complete invariant-isotypic coupling. At d=2 even all correct pair marginals can be realized simultaneously, but a rank-three and a rank-four marginal force incompatible orbit weights. The negative statement is an exact finite computational proof plus quotient inheritance, not floating feasibility or Lean. Together with the cyclic order-nine obstruction, every finite group whose abelianization has order divisible by nine is excluded, since a finite abelian group of such order has a quotient C9 or C3². The latter combined statement depends on the separate cyclic theorem.

## 1. Positive cases, pair support and symmetry

For d=0 trivial. At d=1, a uniform random permutation of three points has uniform singleton and pair image laws. Fourier singleton masses 1/3, and complementary unitary minor identity gives the same rank-two masses; other ranks trivial.

At d=2 identify i=0,...,8 with (i mod3,floor(i/3)). Let omega=exp(2 pi i/3), F[y,j]=omega^(y dot j)/3 the normalized 9x9 unitary Walsh-type Fourier matrix. The required probability for |J|=|X|=k is |det F[X,J]|². A two-by-two minor vanishes exactly if (i-j) dot (y-z)=0, otherwise its squared modulus is 3/81=1/27 since |1-omega|²=3. Thus every coupled permutation must almost surely satisfy
(i-j) dot (p(i)-p(j)) !=0 for all i!=j.             (1)
The support is nonempty: the identity permutation satisfies (1) because x²+y² is anisotropic over F3.

Every transformation
(T_{A,s,t,u}p)(i)= s A^T p(Ai+t)+u,
A in GL(2,F3), s in F3*={1,2}, t,u in F3²,
preserves (1) and the complete-coupling equations. To verify the latter, the event that the transformed permutation maps J to X is the event that p maps AJ+t to (s A^T)^(-1)(X-u). In the unnormalized Fourier minor of the latter pair, exponent ((s A^T)^(-1)(y-u)) dot (Ai+t) equals s^-1 (y-u) dot i plus a row-phase term depending on y and t. The remaining offset u gives column phases. Multiplication of exponent by s^-1 is either identity or complex conjugation. Hence determinant modulus unchanged. The family is a finite group of transformations: composition T_{A,s,t,u} after T_{B,r,v,w} gives input BA with translation Bt+v, output sr (BA)^T and translation s A^T w+u; inverses exist. Thus any complete law can be averaged into a mixture of uniform measures on its orbits without altering required marginals.

Even simultaneous pair laws alone are feasible. Take uniform distribution over all permutations obeying (1). Independent output translations ensure singleton uniform and, conditional output difference up to sign, all unordered pairs of that difference equally probable. For a fixed ordered input pair difference a!=0, choose A fixing a and t fixing first input; then the whole input pair fixed. A^T acts transitively on covectors b with a dot b=1 (choose kernel isomorphism fixing a), similarly value2; scalar s connects the two values. Hence each of the six allowed oriented output differences has probability1/6, and each unordered target pair has probability2/(6*9)=1/27. Thus the obstruction below genuinely needs higher subset laws.

## 2. Exact finite support and orbit counts

Normalize p(0)=0 by independent output translation. Enumerate all 8!=40320 permutations of the other labels and test criterion (1) exactly modulo3; 72 pass. Each has exactly9 distinct output translations, so all admissible permutations number648. The complete transformation group above has three orbits with the following representatives and sizes. Also count the exact permutations in each orbit with p(H)=H, H={0,1,2} and p(S)=S, S={0,1,3,4}.

| representative | orbit size | H event count | S event count |
|---|---:|---:|---:|
| (0,1,2,3,4,5,6,7,8) | 54 | 6 | 2 |
| (0,1,2,3,8,7,6,5,4) | 486 | 18 | 10 |
| (0,5,7,3,8,1,6,2,4) | 108 | 12 | 0 |

Exact independent reproducibility certificate Lyons-CompleteCoupling-TernaryRankTwo-ExactOrbitEnumeration-Certificate-20261228.js (2243B in shared note): unpruned enumeration of all40320 permutations fixing0, all 48 nonsingular 2x2 matrices over F3, both nonzero scalars and all pairs of translations. Orbit sets deduplicate by tuple key. Each orbit member verified support and normalized membership; orbits pairwise disjoint, union size648 exactly entire admissible set. Event counts direct subset bitmasks. Exact executed output [[54,6,2],[486,18,10],[108,12,0]]. An independently written earlier exploratory search using partial-pair pruning gave the same normalized 72 and normalized orbit sizes 6,54,12. No LP or approximate arithmetic used in proof certificate.

## 3. Two incompatible laws

For H the unnormalized Fourier minor is the 3x3 Fourier matrix, squared determinant3³=27. Its required probability is 27/9³=1/27. The three orbit event probabilities from table are respectively 1/9,1/27,1/9. A convex mixture can attain 1/27 only by putting all mass on middle orbit. For S={0,e1,e2,e1+e2} the unnormalized minor is (up to simultaneous row/column orders) tensor product of the 2x2 matrix [[1,1],[1,omega]] with itself. Its determinant is (omega-1)^4; squared modulus3^4=81. Required probability81/9⁴=1/81. But middle orbit gives10/486=5/243, unequal (required3/243). Contradiction. As averaging was permissible for every exact complete law, no unsymmetrized law can avoid this obstruction.

## 4. Finite quotient inheritance

Let a finite group G admit q onto finite abelian V. Each character of V pulls back to a distinct one-dimensional irreducible of G; isotypic multiplicity in regular representation is1. Restrict any hypothetical complete coupling to those singleton components g_j. By rank-two zero determinant, their projected points q(g_j) are all distinct; hence assignment a permutation of V. For any k chosen modes J and k-element quotient subset X, each ground set projecting bijectively onto X consists of one representative per fiber, giving (|G|/|V|)^k lifts. Their determinant probabilities all equal |G|^-k times squared unnormalized quotient minor; repeated projected rows have probability0. Sum over lifts yields |V|^-k times that same determinant square, exactly quotient law. Thus complete G implies complete V. Every F3^d d≥2 surjects onto F3², giving full ternary dichotomy. This proof is the same quotient mechanism credited to companion, generalized to arbitrary finite abelian quotient; no infinite-group scope.

## 5. Priority

Current repo exact math/0204325 search returned Dec26 Fourier-DPP-All-Occupation-Variance-Nullspace-Naimark, a different covariance/Naimark topic, not this complete-coupling existence. Broad Lyons CompleteCoupling query returned zero, while parent ongoing distinct cyclic and Walsh packages explicitly coordinated. Focused primary searches for Lyons determinantal complete coupling + ternary / elementary abelian / 9 / Fourier found original and unrelated work, no exact F3² three-orbit obstruction or existing rank classification. Lyons–Thom pairwise ordered monotone coupling differs, as does Sihan Chen Hexagon2611.01173 Bernoulli domination and Fuglede–Kadison bounds. Direct whole specialty catalogs not accessed in this pass, no novelty guarantee. Exact source 2003 only reports cyclic tests through7, not a ternary theorem. Source general program already refuted separately by cyclic and Walsh results; this is distinct same-program classification, no additional named solve count. Independent cold review required before release.