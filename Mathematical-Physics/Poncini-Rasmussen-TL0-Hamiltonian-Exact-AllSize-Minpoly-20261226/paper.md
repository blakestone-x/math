# Exact minimal polynomial of the zero-loop Temperley–Lieb Hamiltonian in every size

Mathematical manuscript, 26 December 2026. Internal cold mathematical audits passed; priority provisional. Not formally verified or externally peer reviewed. Exact frozen audit source SHA256: 494ce2561432df84ec5f7f4f5de41a64266b09b5da6e954477e50de18250dcc6.

Two independent cold mathematical audits passed. Full equality classification of Poncini–Rasmussen Conjecture B.1 and explicit minimal-polynomial formula for all n. The conjecture's first counterexample is already prior (TrueTuring, n=9); the new candidate contribution is the proof of the complete arithmetic classification and exact all-size polynomial, with closed degree formulas for every n having at most one distinct odd prime. No first-refutation, definitive priority, external acceptance, or formal verification claim.

## 1. Source and exact statements

X. Poncini and J. Rasmussen, *Integrability of planar-algebraic models*, J. Stat. Mech. (2023), 073101, arXiv:2206.14462v2, https://arxiv.org/pdf/2206.14462. Eq.(4.69) defines the principal Hamiltonian h_0=-Σ_{j=1}^{n-1} e_j in TL_n(β); §4.7 and Eq.(4.77) define l^{(n)}_{0,β} as the degree of its minimal polynomial as an algebra element. At β=0, App.B.1, rendered p.37, Conjecture B.1 Eq.(B.13) asserts for n≥2

    l^{(n)}_{0,0} = (3^{⌊(n+1)/2⌋} + (−1)^n 3^{⌊(n−1)/2⌋})/2.    (B.13)

The conjecture gives 3^m for n odd and 2·3^m for n even, where m=⌊(n−1)/2⌋.

Mandatory priority: TrueTuring already disproves this conjecture at n=9 with a kernel-checked polynomial identity of degree57<81. See https://www.trureturing.org/research/poncini-rasmussen-2022-minpoly-degree-conjecture-b1/ . It also reports exact integer rank57 at n=9, cyclotomic ternary-sum computation, and explicitly predicts the equality classification (powers of two, odd primes, twice odd primes) while identifying the missing bridge from the tensor-chain spectrum to the diagram-algebra cyclic action. It leaves this all-n classification open. We credit its counterexample, arithmetic prediction, and computational evidence. The present result proves that prediction and supplies the exact bridge and stronger formulas. This is not a second first disproof.

Let z=exp(π i/n) and let

    A_j = z^j+z^{-j}=2 cos(π j/n), 1≤j≤m,
    E_n = { Σ_{j=1}^m ε_j A_j : ε_j∈{−1,0,1} },
    t_n = 1 for n odd, 2 for n even.

Theorem 1. In the full unquotiented diagram algebra TL_n(0) over C, the exact monic minimal polynomial of h_0 is

    M_n(X) = ∏_{E∈E_n} (X−E)^{t_n}.                              (1)

In particular l^{(n)}_{0,0}=t_n |E_n|. The product has integer coefficients. It can be constructed in exact arithmetic for every n by reducing the Laurent-polynomial sums modulo Φ_{2n}; there is no numerical eigenvalue tolerance or assumption of semisimplicity.

Theorem 2. Eq.(B.13) holds if and only if n is a power of two, an odd prime, or twice an odd prime. In every other n≥2 its right hand side is strictly larger than the actual degree. Hence n=9 is the first failure. This is the full truth-set classification of the prior-refuted conjecture.

Theorem 3. If n has exactly one distinct odd prime divisor p, write q=n/p, so n=2^a p^b with b≥1 and q=2^a p^{b−1}. Then the exact degree is

    l^{(n)}_{0,0} =
      3^{(p−1)/2} (3^p−2^p)^{(q−1)/2},                   n odd;
      2·3^{p−1} (3^p−2^p)^{q/2−1},                       n even.    (2)

For powers of two the degree is 2·3^{n/2−1}. Formula (1) covers arbitrary composite n, including more than one odd prime; (2) does not assert a closed degree formula for that remaining family.

## 2. Faithful spin-chain realization at β=0

We use the diagram basis of TL_n(0), not its semisimple quotient, irreducible modules alone, or a generically faithful representation evaluated without proof at β=0. The latter distinction is essential: for even n the Hamiltonian is not diagonalizable. The classical tensor representation of TL is prior, including Goodman–Wenzl, *The Temperley-Lieb algebra at roots of unity*, Pacific J. Math. 161 (1993), 307–334, Theorem2.4, https://msp.org/pjm/1993/161-2/pjm-v161-n2-p05-p.pdf . Their normalized idempotent representation there excludes the exceptional parameter ζ=−1, so we give a direct diagram proof which is valid for loop weight zero without division by β. No general novelty for tensor representation theory is claimed.

Choose a≠0 with a²=i, b=a⁻¹, hence b²=−i, ab=1. Let V=C² with ordered basis v_+,v_-. Define a cup C→V⊗V by

    c(1)=a v_+⊗v_- + b v_-⊗v_+,

and cap V⊗V→C by the transpose bilinear covector

    e(v_+⊗v_-)=a, e(v_-⊗v_+)=b,
    e(v_+⊗v_+)=e(v_-⊗v_-)=0.

There is NO complex conjugation here. The cup coefficient matrix B=[[0,a],[b,0]] is invertible, B²=I. Both snake contractions are the identity, checked on v_+ and v_- since the only nonzero contraction multiplies a b=1. A closed cup-cap loop is e(c(1))=a²+b²=0. Thus usual planar stacking and erasure of closed loops define a unital representation ρ_n:TL_n(0)→End(V^{⊗n}), with e_j acting on adjacent factors by the rank-one map c e and identity on the rest. Equivalently the local map in basis ++,+−,−+,−− is

    E = [[0,0,0,0],
         [0,i,1,0],
         [0,1,−i,0],
         [0,0,0,0]].                                          (3)

The snake identities imply the TL relations E_j E_{j±1} E_j=E_j, nonadjacent generators commute, E_j²=0. This also follows by direct local contraction.

Faithfulness proof. Bend all n input boundary points of a diagram morphism to output points using nested cups, thus taking the clockwise boundary order (top left to right, bottom right to left in one fixed rectangle convention). On linear maps, this operation is a linear isomorphism End(V^{⊗n})→V^{⊗2n}, because the cup pairing is invertible and reversing tensor order is an invertible permutation. In diagram category the bending operation takes basis (n,n) planar pairings bijectively to noncrossing perfect matchings of the 2n ordered points. No loops are introduced; the inverse bend uses the snake identities. The bent vector of any such matching is obtained by nested cup insertions. This can be proved inductively by deleting a pair of adjacent matched endpoints (some such pair exists in every noncrossing matching) and inserting c at its positions; all remaining arcs are exactly those of the smaller matching. Its coefficient support consists of precisely those words in {+,−}^{2n} assigning opposite signs to the two endpoints of each pair. Each such coefficient is a product of nonzero a,b, hence nonzero. Nested cup orientation under bending agrees with the ordered all-output diagram; even if expressed using reversed-factor convention the two nonzero coefficients are simply exchanged, without changing this support argument.

Order words lexicographically with +>−. The maximum-support word for a matching chooses + at each smaller endpoint and − at its larger endpoint. To see maximality, any alternative flips both endpoints of some pair; the first coordinate in which it differs is a smaller endpoint and becomes −. This maximum word is its Dyck word, and determines the noncrossing matching uniquely by stack matching: on each −, take the most recent unmatched +, because taking an earlier unmatched + would force the later one to cross this arc when it is eventually closed. Therefore distinct matchings have distinct maximum-support words. In any nonzero linear combination of their vectors, choose the largest of the maximum words among nonzero coefficients. All other vectors have zero coefficient there, leaving a nonzero contribution from that unique matching. This proves linear independence of all bent diagram vectors, hence injectivity of ρ_n. The argument uses only a,b nonzero and the exact snake identities; zero loop fugacity is no obstruction. In particular a polynomial annihilates h_0 in the full algebra iff it annihilates ρ_n(h_0).

## 3. Exterior derivation and exact Jordan structure

The XX free-fermion realization of the open dense-polymer chain is classical; e.g. J. L. Jacobsen and H. Saleur's line of work and J. Dubail, J. L. Jacobsen, H. Saleur, *Conformal field theory at central charge c=0: A measure of the indecomposability (b) parameters*, arXiv:1001.1151, and the related open-chain review arXiv:1103.3134 explicitly discuss root-of-unity XX chains/free fermions and nonsemisimple behavior. To avoid depending on Hamiltonian normalization conventions, we derive its exact matrix and Jordan structure here. No novelty claim for the free-fermion transformation itself.

Identify a basis word of V^{⊗n} with occupation numbers x_j=1 if v_-, otherwise 0, and map it to the increasing exterior wedge u_{j_1}∧...∧u_{j_s} in Λ^*(C^n) with occupied indices j_1<...<j_s. This is a linear isomorphism including empty wedge. For a matrix A acting on C^n, the derivation dΛ(A) acts by replacing each wedge factor with its A image and summing, and is zero on the empty wedge. From (3), the diagonal term of E_j is i(x_{j+1}−x_j), and the off-diagonal terms exchange a single occupation between adjacent sites with coefficient 1. Summing negative gives diagonal i x_1−i x_n by telescoping; hopping amplitude −1. For adjacent indices, moving an occupied factor to the adjacent unoccupied site changes no relative wedge order, hence no sign; moving to an occupied site gives a repeated factor and vanishes. Consequently

    ρ_n(h_0)= dΛ(A),
    A_{11}=i, A_{nn}=−i, intermediate diagonals zero,
    A_{j,j+1}=A_{j+1,j}=−1, other entries zero.                 (4)

For n≥2 compute the characteristic polynomial. Let U_l be Chebyshev polynomial of the second kind, U_{−1}=0, U_0=1, U_1=2x, U_l=2x U_{l−1}−U_{l−2}. For leading principal submatrices of j<n, determinant D_j(X) of X I−A_j satisfies D_0=1, D_1=X−i and D_j=X D_{j−1}−D_{j−2}; hence D_j=U_j(X/2)−iU_{j−1}(X/2). The last diagonal gives

    D_n=(X+i) D_{n−1}−D_{n−2}=X U_{n−1}(X/2).                 (5)

For n=2 use U_{−1}=0 in the same algebra. Explicitly the imaginary term cancels by U_{n−1}=X U_{n−2}−U_{n−3}. The n−1 roots of U_{n−1}(X/2) are distinct 2cos(π j/n), j=1,...,n−1 (sine formula), and pair as ±A_j. In addition the factor X gives zero, which is simple for odd n and double for even n. Every eigenspace of A has dimension at most one because the first row of (A−λ I)v=0 determines v_2 from v_1, and all subsequent interior rows determine the next coordinate; v_1=0 forces all zero. For even n the zero generalized eigenspace is therefore a single Jordan block J_2(0), not two diagonal zeros; all other roots simple. For odd n all n roots simple.

Under similarity A=P J P^-1, dΛ(A) is similar to dΛ(J) via Λ(P), since replacing each wedge factor intertwines. For a direct sum W⊕Z, the vector-space isomorphism Λ(W⊕Z)≅Λ(W)⊗Λ(Z) (wedge W factors before Z factors) intertwines dΛ(A) with dΛ(A_W)⊗I+I⊗dΛ(A_Z); this follows immediately from the Leibniz sum. Odd n: choose eigenbasis, each wedge indexed by subset gives energy equal to sum of its selected eigenvalues. For each ±A_j pair, selecting neither or both contributes 0, selecting exactly one gives ±A_j. Thus the set of distinct energies is exactly E_n, all realized. The extra zero eigenvector contributes no new energies. Diagonalizability gives simple roots in the minimal polynomial.

Even n: separate nonzero simple eigenvalue subspace and the two-dimensional zero Jordan block. On Λ^0 and Λ^2 of the latter, dΛ(J_2)=0 (degree 0 zero; degree 2 is trace zero), while on Λ^1 it is exactly J_2. For EVERY subset energy E from the nonzero part, tensoring its eigenline with Λ^*(zero block) therefore gives blocks E (twice) and J_2(E). These are invariant summands even if different subsets have the same E. Hence the largest Jordan size at every distinct energy is precisely two, never larger. This proves (1) using faithfulness, including n=2 where E_n={0} and M_2=X². No assertion about individual irreducible quotient Jordan forms is necessary.

Integer coefficient statement: energies are algebraic integers in Q(z), z primitive 2n-th root. Every Galois automorphism z↦z^s with gcd(s,2n)=1 permutes the nonzero positive cosine labels up to signs by modular folding; none maps them to zero or ±2 because multiplication by s invertible mod n and, when n even, fixes the class n/2 modulo n. Thus E_n as a set is invariant, and product (1) has rational coefficients; they are also algebraic integers, hence ordinary integers. Equivalently minpoly is defined by exact integer TL structure constants and a rational linear dependence, with integrality coming from integer left-regular action.

## 4. Arithmetic equality classification

A collision of two ternary sums is an integer relation Σ c_j A_j=0 with c_j∈{−2,−1,0,1,2} not all zero. Rational linear independence of A_j therefore suffices for no collisions; a nonzero relation already with c_j∈{−1,0,1} is enough for a collision.

For any nonzero rational coefficients c_j, multiply Σ c_j(z^j+z^-j) by z^m to get

    P(z)=0, P(T)=Σ_{j=1}^m c_j(T^{m+j}+T^{m-j}),

a nonzero rational polynomial with deg≤2m and coefficient of T^m zero. The polynomial is divisible by Φ_{2n}(T).

If n=2^a, a≥1, then Φ_{2n}=T^n+1, degree n>2m=n−2, impossible (n2 m0 trivial). If n=p odd prime, 2m=p−1=deg Φ_{2p} and Φ_{2p}=T^{p−1}−T^{p−2}+...−T+1, whose middle coefficient is nonzero. Divisibility forces P a scalar multiple, contradicting its zero middle coefficient. If n=2p, p odd prime, m=p−1, 2m=2p−2=deg Φ_{4p}, and Φ_{4p}(T)=Φ_{2p}(T²) has nonzero coefficient of T^{p−1} because p−1 even. Same contradiction. All ternary sums distinct in the three families.

Otherwise choose an odd prime divisor p of n with q=n/p>2. Such p exists: if n has no odd prime it is a power of two; if every odd prime gives q≤2 then n is odd prime or twice odd prime. Use the pth-root sum

    Σ_{r=0}^{p−1} z^{1+2qr}=0,
    hence Σ_{r=0}^{p−1} 2cos(π(1+2qr)/n)=0.                     (6)

Fold any exponent e modulo n to its positive representative j in {1,...,m}, up to reflection and a sign: cosine value ±A_j, since z^n=−1 and cos is even. Exponents 0 mod n would give ±2, and n/2 mod n for even n would give zero; neither occurs here. Indeed e_r≡1 mod q, so e_r≡0 mod n impossible, and 2e_r≡0 mod n would imply q|2, contradiction. Distinct r,s never fold to the same j. Equality of folded labels implies e_r≡±e_s mod n. Plus: p|2(r−s), hence r=s because p odd and within a full residue set. Minus: q|2, impossible. Thus (6) is a nonzero relation on p distinct labels with coefficients exactly ±1. The ternary sum using these coefficients equals the all-zero sum, giving strict collision. Therefore |E_n|<3^m, and by (1) the conjectured degree fails. That proves Theorem2.

## 5. Exact cardinalities for one distinct odd prime

We now prove (2), not merely classify equality. Assume n=2^a p^b, p odd prime, b≥1, q=n/p. Denote m=⌊(n−1)/2⌋. The real cyclotomic field Q(z+z^-1) has degree f=φ(2n)/2. For odd n this is q(p−1)/2, and for even n it is again q(p−1)/2 (since φ(2^{a+1}p^b)=q(p−1)). We recall a direct justification: Q(z) is degree φ(2n), z solves T²−(z+z^-1)T+1 over its real subfield, and z is nonreal for n≥2; hence extension degree two.

The positive cosine labels span this entire real field as a rational VECTOR space. First, 1 belongs to their span by

    1+Σ_{r=1}^{(p−1)/2} 2cos(2πr/p)=0.

Each term is a signed A_j after folding the exponent 2qr; none has zero or ±2 because p odd and 0<r<p. Thus 1 is in span. Second the powers of A_1=z+z^-1 through f−1 span the field, as A_1 generates it. Expanding (z+z^-1)^s expresses each such power as a rational linear combination of 1 and z^j+z^-j with 1≤j≤s≤f−1≤m, by binomial symmetry. This proves rank exactly f.

Partition the labels j∈{1,...,m} by their residue j modulo q up to sign. The exceptional residue classes are 0, and if q is even, q/2. Each ordinary class is represented by r with 0<r<q/2. For each such class use (6) with 1 replaced by r, obtaining a relation from exponents r+2q h, h=0,...,p−1. Folding again produces p distinct positive labels, since q∤2r. These are ALL labels of the class: exponents mod n run through the p residues with specified residue r mod q (2 invertible mod p), and folding sends these bijectively to the positive labels with residue ±r mod q, as none can fold to a special class. Each relation has coefficients ±1 and is supported exactly on its class. The ordinary classes are pairwise disjoint, so these relations are independent.

For odd q (equivalently n odd), there are (q−1)/2 ordinary classes and one special class0, consisting of the (p−1)/2 labels q,2q,...,[(p−1)/2]q. For even q, there are q/2−1 ordinary classes and two special classes; class0 has (p−1)/2 labels as before, and class q/2 has (p−1)/2 labels q/2,3q/2,...,(p−2)q/2. These counts also follow by subtracting the p labels of each ordinary class from total m; no exceptional term sits at the excluded endpoints 0,n/2. The displayed relation count equals m−f: (q−1)/2 for odd, q/2−1 for even. Because rank=f, the disjoint relations are a basis of the ENTIRE rational linear dependency space. In particular no further relation involves special coordinates, or couples ordinary classes beyond these basis relations.

It follows that ternary sums are equal exactly when special coordinates coincide and within each ordinary p-coordinate class the difference of coefficient vectors is a rational multiple of its unique signed all-ones relation. By flipping coordinate signs (permitted within the ternary alphabet), that relation becomes all ones. For integer coefficient differences the scalar must itself be integer. Every equivalence class of {-1,0,1}^p modulo simultaneous integral translations has exactly one representative with minimum coordinate −1: subtract min+1 from every coordinate, stays within [-1,1] because range at most 2, and unique. Count such representatives as 3^p−2^p, excluding the vectors entirely in {0,1}. Each unconstrained special coordinate contributes three choices independently. Taking products yields |E_n|=3^{(p−1)/2}(3^p−2^p)^{(q−1)/2} for odd n, and 3^{p−1}(3^p−2^p)^{q/2−1} for even n. Multiply by t_n to obtain (2). This is an exact formula for all powers of a single odd prime times an arbitrary power of two, including p itself and 2p.

As a consistency check when n=9,p=q=3, |E_n|=3(27−8)=57 exactly, recovering the earlier TrueTuring number. The sole ordinary relation may be written A_1=A_2+A_4 with special A_3=1. At n=12,p=3,q=4, degree 2·9·19=342 rather than conjectured486; at n=18,p=3,q=6, degree2·9·19²=6498 rather than conjectured13122.

## 6. Exact arithmetic algorithm and reproducibility

For general n, compute monic Φ_{2n}(T) recursively by T^d−1 divided by all Φ_e for proper divisors e|d. Each A_j corresponds to the vector of coefficients of T^j+T^{2n−j} modulo Φ_{2n}; the map to Q(z) is injective on reduced vectors. Start with vector set {0}, and for each j replace the current set by union of its three translates by −A_j, 0, A_j in reduced integral coordinates, deduplicating exactly. The resulting cardinality is |E_n|, and product (1) gives the exact polynomial by multiplication in Q[T]/Φ_{2n}; all coefficients reduce to integers, as proved. This is a finite exact algorithm (exponential upper bound; no false polynomial-time claim).

A standalone JS BigInt cyclotomic degree checker is frozen alongside: Poncini-Rasmussen-TL0-Hamiltonian-Cyclotomic-Minpoly-Exact-Degree-Checker-20261226.js, 1427 UTF-8 bytes SHA256 8a11e47c973d46d99f70a0217cd3833659d7ae443439ec7ee1b6e306520cd581. It recursively constructs exact cyclotomic polynomials, integer remainder vectors, and ternary sum sets, verifies degrees for n=2,...,18 with no floating arithmetic, and was actually executed successfully. Its output degree list (n in increasing order) is

    2,3,6,9,18,27,54,57,162,243,342,729,1458,691,4374,6561,6498.

The n15 value 691 is an example with more than one odd prime, computed exactly via (1), not using the prime-power formula. The checker verifies the cyclotomic arithmetic part only; the algebra faithfulness and Jordan bridge are proved in prose and are not Lean-formalized. The prior TrueTuring n9 Lean result is theirs, not our formalization.

## 7. Priority and limitations

Original source direct Eq.(4.69), §4.7 and Appendix B.1 checked. TrueTuring direct research entry explicitly records its prior n9 refutation, predicted all-n validity and missing spectrum bridge; this attribution must remain in any release. Tensor representation, Chebyshev tridiagonal spectrum, XX free fermions/exterior action, cyclotomic polynomials and real-field degrees are established methods. Goodman–Wenzl 1993 normalized tensor faithfulness excludes their parameter ζ=-1; our simple diagram proof treats zero-loop normalization directly without dividing by zero. Exact all-n minimal polynomial and complete prime-power cardinality as stated here were not located in targeted conventional or indexed specialty searches; provisional gate only. Live repository searches 2206.14462 and Poncini Rasmussen returned zero before work. Do not claim first disproof or general polynomial integrability of transfer matrices: source Conjectures B.2–B.4, generic β spectra, or whether h_0 generates all transfer matrices are distinct and remain outside this manuscript. Two independent cold mathematical and source audits passed; exact checker also independently reproduced.
