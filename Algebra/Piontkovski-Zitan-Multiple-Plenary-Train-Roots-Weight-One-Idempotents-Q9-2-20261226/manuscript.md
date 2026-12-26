# Weight-one idempotents at multiple plenary train roots: a projection-and-resonance formula

Independently internally audited answer to Piontkovski–Zitan, arXiv:2612.40168v1, *Principal and plenary train algebras: roots and idempotents*, Question 9.2 (printed p.24). Direct primary source https://arxiv.org/pdf/2612.40168. Independent internal mathematical audits passed; priority provisional; no external publication or claim regarding the broader Question 9.1.

## 1. Statement

Let K be a field of characteristic zero, let A be a finite-dimensional commutative, not necessarily associative, baric K-algebra with nonzero algebra homomorphism ω:A→K, and H={x:ω(x)=1}. Define the plenary sequence s(x)_k=x^[k+1], k≥0, so s_0=x and s_{k+1}=s_k². Assume A is plenary train, with minimal common recurrence polynomial C_A(T)=C(T). In source §1, C is monic, C(1)=0, and C(E)s=0 for the forward shift E. Factor
  C(T)=(T−1)^m Q(T),   m≥1, Q(1)≠0.
In particular this includes the multiple-root case m>1, which is the exact scope of source Question 9.2. No assumption of an existing weight-one idempotent.

Let π∈K[T] be the unique residue of degree <deg C satisfying π≡1 mod (T−1)^m and π≡0 mod Q. Put
  q(x)_k=(π(E)s(x))_k,  r(x)_k=s(x)_k−q(x)_k,
  c(x)=q(x)_0,
  Z={x∈H: ((E−1)^j q(x))_0=0 for j=1,...,m−1}.
If m=1 this condition is empty and Z=H.

Let R be the distinct roots of Q over an algebraic closure Kbar. As in source Lemma 3.3, decompose r(x)=Σ_{λ∈R} s^(λ)(x), where the λ-primary sequence is annihilated by (E−λ)^{m_λ}. Define the resonance defect
  P(x)=Σ_{λ,μ∈R: λμ=1} s^(λ)(x)_0 s^(μ)(x)_0,
with ordered pairs, and zero if the sum is empty.

**Theorem.** Z is a polynomially defined subset of H, and c:H→H and P:H→kerω are K-polynomial maps. For every x∈Z,
  c(x)−c(x)²=P(x).
The squaring map preserves Z and c(x²)=c(x), P(x²)=P(x) on Z. The complete weight-one idempotent set is
  Idem_1(A) = {c(x):x∈Z, P(x)=0}
            = {x∈Z: P(x)=0 and x=c(x)}.
The map c is a polynomial retraction from {x∈Z:P(x)=0} onto Idem_1(A). If Q has no ordered pair of roots λ,μ (including repeated choice of the same root) with λμ=1, then every x∈Z produces a weight-one idempotent c(x); in particular in this nonresonant case existence of weight-one idempotents is equivalent to Z being nonempty.

This is the precise multiple-root version of source Theorem 7.1(iv) and answers Question 9.2 in its terminology. We do not claim a criterion depending solely on C, which the source's Example 7.6 rules out.

## 2. Primary projection and constant locus

The CRT congruences imply (T−1)^mπ(T) is divisible by C and Q(T)(1−π(T)) is divisible by C. Thus q is annihilated by (E−1)^m, r by Q(E), and the sum projection is direct by coprimality. Over characteristic zero the q-sequence is a polynomial in k of degree <m. An elementary proof not requiring root expansion is Newton's forward difference identity:
  q_k=Σ_{j=0}^{m−1} binom(k,j) ((E−1)^j q)_0,   k≥0.
Indeed shift E=I+(E−1) and (E−1)^m q=0. Polynomial independence follows since K has characteristic zero. In particular q_k is constant iff x∈Z, and then q_k=c(x) for all k.

The weight sequence is ω(s_k)=1. Applying π(E) gives ω(q_k)=π(1)=1, hence ω(c)=1 and ω(r_k)=0. All these maps are polynomial because π(E) uses finitely many plenary iterates, each polynomial in x. Both membership in Z and all later conditions are K-polynomial equations. Also
  s(x²)=E s(x), q(x²)=E q(x), r(x²)=E r(x).
Hence Z is invariant under squaring, and c(x²)=c(x) on Z.

## 3. Squaring identity and extraction of the resonances

For each nonzero root λ of Q, write s^(λ)_k=f_λ(k)λ^k with f_λ a vector-valued polynomial of degree below m_λ. For λ=0 the primary sequence is finitely supported in k<m_0. These are elementary consequences of the primary decomposition of the solution space of a constant-coefficient recurrence; this exact formulation is source Lemma3.3(i),(ii). Products of the sequences are computed pointwise with the K-bilinear multiplication of A. For nonzero λ,μ, the product has base λμ and coefficient polynomial f_λ(k)f_μ(k); if either factor is finitely supported then their product is finitely supported. Consequently a product has a base-1 contribution precisely for λμ=1, with coefficient polynomial f_λ(k)f_μ(k). This is source Lemma3.3(iii), now used when the base-1 component can a priori have degree >0. These statements need only bilinearity of the algebra multiplication, not associativity.

For x∈Z, we have s_k=c+r_k, and the plenary identity gives
  c+r_{k+1} = c²+2c r_k+r_k².
The primary component of base 1 on the left is c, because Q(1)≠0 and a shift preserves every primary component of r. On the right, 2c r_k has no base-1 contribution; c² is constant; and r_k² has base-1 coefficient polynomial
  R_x(k)=Σ_{λμ=1} f_λ(k) f_μ(k).
The decomposition by distinct exponential bases (plus finite support) is unique: embed all the displayed sequences in the solution space of the product of the needed annihilating factors and use CRT primary decomposition. Thus
  R_x(k)=c−c²       for every k≥0.
Not only its value but the entire resonant polynomial is constant on Z, a useful compatibility relation even when some nontrivial root is repeated. Taking k=0 gives P(x)=c−c². Since c(x²)=c(x), the defect is also invariant on Z. If no pairs resonate, P=0 identically.

## 4. Descent of P over the ground field, without splitting roots

For completeness the resonance formula is actually a K-polynomial map on all H, not only K-valued on Z. One can prove this by Galois invariance, but the following explicit extraction works without choosing a splitting field and identifies a finite algorithm.

If Q=1, r=0, and P=0. Otherwise let ℓ=deg Q. Let V be the K-vector space of scalar sequences annihilated by Q(E). It has dimension ℓ because its first ℓ values determine the remaining sequence by the monic recurrence. The shift on V is a companion operator B for Q. The map from V⊗V to scalar sequences given by pointwise multiplication intertwines B⊗B with shift. In the basis of A, every coordinate of r is in V, and every coordinate of r² is a K-linear combination of products of such coordinate sequences. Hence every coordinate of r² is annihilated by D(E), where D(T)=det(TI−B⊗B) is a K-polynomial of degree ℓ² (Cayley–Hamilton). Factor D=(T−1)^a D_1, D_1(1)≠0. If a=0 take σ=0. Otherwise let σ∈K[T], degree <deg D, be the CRT residue 1 mod (T−1)^a and 0 mod D_1. Then
  P(x)=(σ(E)(r(x)²))_0 ,
because σ extracts precisely the base-1 primary component. This agrees with the ordered resonance sum after scalar extension and evaluates the coefficient polynomial at k=0 even when that coefficient polynomial is nonconstant. The formula is defined over K, uses finitely many iterates only, and is polynomial in x. Since ω(r_k)=0, it takes values in kerω.

The construction requires neither an infinite limit nor an assumption on the sizes or absolute values of roots. In particular it treats nilpotent shift components and eigenvalues equal to nontrivial roots of unity exactly.

## 5. Complete characterization

For x∈Z with P(x)=0, section 3 implies c(x)²=c(x) and ω(c(x))=1. Conversely, if y∈H is any idempotent, its plenary sequence is constant equal to y. Applying π(E) leaves this sequence fixed, since π(1)=1. Thus y∈Z, c(y)=y, r=0 and P(y)=0. This proves both set equalities, and c is the identity on the resulting idempotent set. Therefore it is the claimed polynomial retraction. The additional x=c(x) condition in the direct zero-locus formula is included deliberately: P(x)=0 alone only certifies the **projected element** c(x), as in the image characterization of source Theorem7.1(iv), not necessarily x itself.

## 6. A separate degree bound and its exact scope

Source Question9.3 asks for a bound on d=max deg Φ^k in terms of dimension and “rank.” The source introduction explicitly defines unqualified rank as the degree of the **principal** train polynomial, not the degree of C. We do not claim this question in that sense solved. The following sharp separate bound uses the plenary recurrence degree, not principal rank, and follows directly from source Prop3.5(ii).

Fix e∈H and put Φ(u)=(e²−e)+2eu+u² on N=kerω. By C(E)s=0, ω(s)=1 and C(1)=0, we have Σ_j C_j Φ^j=0. Composing this recurrence by iterates shows all iterates of Φ are K-linear combinations of Φ^0,...,Φ^{b−1}, where b=deg C. As deg Φ≤2, it follows that d≤2^{b−1}; this is exact even if e is not idempotent.

For each n≥1, take A with basis e,v_1,...,v_n, weight ω(e)=1 and ω(v_i)=0, and products:
  e²=e, ev_1=v_1/2, ev_i=0 (i>1),
  v_i²=v_{i+1} (i<n), v_n²=0,
  v_i v_j=0 for i≠j.
This is a commutative baric algebra with Φ(a_1,...,a_n)=(a_1,a_1²,a_2²,...,a_{n−1}²), interpreted as identity for n=1. For 0≤k≤n−1, Φ^k has degree 2^k: by direct iteration it outputs in coordinate i the power a_{max(1,i−k)}^{2^{min(k,i−1)}}. Thus the first n iterates have distinct degrees and are linearly independent, whereas Φ^n=Φ^{n−1}. The minimal annihilator of Φ is T^{n−1}(T−1), and because this polynomial has 1 as a root, source Prop3.5(i) gives C_A equal to it. Consequently d=2^{deg C_A−1}. For n=1 the same statement is immediate. This example is only used for the class of plenary train algebras and does not establish a principal-rank bound or solve Q9.3 in its unqualified wording.

## 7. Prior and scope

Primary exact question: Piontkovski–Zitan, arXiv:2612.40168v1, printed p.24 Question9.2, which asks for a polynomial-map description on the locus where the base-1 polynomial is constant. The paper's Theorem7.1 solves the simple-root case; its Lemma3.3 already establishes primary decomposition, polynomial-exponential product rules and finite-support zero root. Our multiple-root projection, resonance identity, descent and complete idempotent image/retraction are extensions of that same mechanism, not a claim that the underlying recurrence theory is new. The sharp plenary-degree estimate uses their Prop3.5 and is not counted as a full named solution. Classical CRT, Cayley–Hamilton and Newton finite differences credited. Conventional exact source-ID and Q9.2/multiple-root phrases checked on 26 December 2026 yielded source and its open-question listing, no matching later proof; default-branch repo exact source ID, authors and plenary train phrase zero matches. Specialist priority remains provisional. Q9.1 (principal implies Lyubich) and principal-rank Q9.3 remain unresolved here. No experimental or external-peer-review claim.