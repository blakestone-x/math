# Permanent universality for nonuniform independent entries over odd finite fields

Blake Stone — mathematical research note, 31 December 2026

## Abstract

Hunter, Kwan and Sauermann established partial asymptotic bounds for the permanent of a square random matrix over an odd finite field, including every nonconstant entry law over a prime field. Sun, Yang and Zeng subsequently proved convergence to uniformity for uniformly distributed entries by encoding permanental minors in a commutative square-zero algebra. We extend their collision recurrence to nonuniform, possibly non-identically distributed independent entries, under a uniform additive Fourier gap. For every fixed odd prime power q and gap δ>0, the permanent converges to the uniform law on F_q at a polynomial rate, uniformly over this entire class of entry distributions. In particular, this includes every fixed nonconstant law over an odd prime field, giving the full limit in the general-distribution regime of Hunter–Kwan–Sauermann's Theorem 1.4. It also includes distributions on extension fields whose support differences generate the additive group. The square-zero collision mechanism and the uniform-entry theorem are credited to Sun–Yang–Zeng. The new step is a heavy-class decomposition of the multiplication quotient that treats distributions which need not be invariant under the collision merging operation.

## 1. Sources, model and theorem

The original source is Zach Hunter, Matthew Kwan and Lisa Sauermann, *Permanents of random matrices over finite fields*, arXiv:2603.15856v1, 16 March 2026, https://arxiv.org/pdf/2603.15856v1. Their Conjecture 1.2 concerns uniform entries; their Theorem 1.3 gives partial bounds. Section 1.1 and Theorem 1.4 consider arbitrary fixed nonconstant laws on F_p for odd primes p, obtaining limsup and liminf bounds around 1/p, but not convergence to 1/p. They explicitly discuss the problem of extending even their weaker comparison to more general extension-field laws.

Shuang Sun, Yuyao Yang and Jiasheng Zeng, *Asymptotic Uniformity of Permanents of Random Matrices over Finite Fields of Odd Characteristic*, arXiv:2608.06391v2, August 2026, https://arxiv.org/pdf/2608.06391v2, solve the uniform-entry conjecture. Their Lemma 3.1 is a square-zero algebra collision identity and their Lemma 3.2 a recurrence relying on invariance of uniform distributions under differencing. Their Theorem 1.2 gives a bound valid uniformly in odd q, and Corollary 1.3 gives O(log(n)/n) total-variation error. We do not claim that uniform result is new and do not improve its q-uniform rate.

Fix an odd prime power q. Let F=F_q. An additive character of F is a homomorphism χ:(F,+)→{z∈C:|z|=1}. For a probability law μ on F, write μ̂(χ)=E_μ χ(X). We say that μ has additive gap at least δ, for 0<δ≤1, if
  |μ̂(χ)|≤1−δ for every nontrivial additive character χ.               (1)
For fixed q, this is equivalent, for some δ>0, to the support differences of μ generating F as an additive group: equality in the triangle inequality for an average of unit complex numbers holds precisely when the character is constant on the support. In particular, every nonconstant law on a prime field has some positive gap.

**Theorem 1.** For every fixed odd prime power q and fixed δ∈(0,1], there exist constants C,c>0 depending only on q,δ such that, for every n≥2 and every n×n random matrix A over F whose entries are mutually independent and whose individual laws satisfy (1),
  d_TV(L(per(A)),U_F) ≤ C n^{−c}.                                    (2)
Here U_F denotes the uniform law on F, and d_TV is half the ell¹ distance of mass functions. The entries need not have common distributions; their laws may depend on their positions and on n. For fixed nonconstant μ on an odd prime field this proves the precise 1/p limit for all possible permanent values in the regime of Hunter–Kwan–Sauermann's Theorem 1.4. For extension fields the stated additive gap is sufficient; we assert no theorem for every weaker nondegeneracy condition used in determinant universality.

We prove a rectangular intermediate theorem as well. For integers 1≤k≤n, take n−k independent rows, each of n mutually independent F-valued entries satisfying (1). Then the probability that all maximal square permanental minors vanish obeys
  P(all (n−k)×(n−k) permanental minors vanish) ≤ C n^{−c}             (3)
uniformly for k≥1. The empty case k=n has probability zero, by the convention that the 0×0 permanent is 1. In particular, the result includes the high aspect ratios near one, not just small fixed widths. This bound need not be sharp as a function of k. The easier bound decaying geometrically with k is recorded below.

## 2. Elementary nonuniform rank and sum facts

Fourier inversion on F implies, for any law satisfying (1),
  max_x μ(x) ≤ α := [1+(q−1)(1−δ)]/q < 1.                           (4)
In fact bound the nontrivial character terms in the inversion formula by their absolute values. The difference X−Y of two independent variables whose laws satisfy (1) has the same gap at least δ: its character expectation is the product of the character expectation of X and the conjugate of that of Y, so its absolute value is at most (1−δ)^2≤1−δ. In this merging operation the difference remains independent of every other variable originally independent of both X and Y. Consequently the class of allowed independent-entry laws is closed under any sequence of disjoint column differencing operations, including operation on already merged independent columns.

If B is a linear map F^N→F^s of rank r, and X has independent coordinates satisfying (4), then
  sup_z P(BX=z)≤α^r.                                                (5)
Choose r linearly independent columns; condition on all other coordinates, after which the equation either has no solution or prescribes a unique tuple of the r pivot coordinates. Multiply their atom bounds (4). No assumption of identical laws is used.

We also use an additive mixing fact. If X_1,...,X_M are independent and all satisfy (1), the sum has total-variation distance from U_F at most
  (q−1)(1−δ)^M/2.                                                   (6)
This follows by Fourier inversion, multiplying the individual character expectations, bounding every pointwise probability difference by (q−1)(1−δ)^M/q and summing.

A variant used below is the following. Let v_1,...,v_N be vectors spanning an F-vector space U and X_1,...,X_N independent variables satisfying (1). If a vector w appears as at least M of the v_i, the sum of the variables associated with that class of equal vectors is within the error (6) of a uniform scalar. Choose r independent such frequent vectors forming a basis of their span W. Sums from their disjoint classes are independent, and their joint distribution is within r times (6) of the product of r independent uniforms (by replacing the component laws one at a time, or by a product coupling). After multiplying by the basis vectors and adding, the combined vector Y in W is within that same error of the uniform law on W.

Conditioning on all variables outside those selected classes, the total vector sum in U belongs to a fixed coset of W. Its zero probability is at most q^{−r} plus the error, and is zero unless the outside vector sum lies in W. In the quotient U/W the outside classes span, because removing the selected classes removed only vectors in W. Choose s−r independent quotient pivot columns, where s=dim U. Equation (5) bounds the probability that the quotient of the outside sum is zero by α^{s−r}. We get
  P(Σ_i X_i v_i=0) ≤ q^{−r} α^{s−r} + r(q−1)(1−δ)^M/2.            (7)
If r=0 the selected vector sum is zero and (7) is just (5). If r=s the quotient event is certain; the same formula is valid. This proof does not condition the selected sums on the quotient event: independence is exactly what permits the bound.

## 3. Square-zero algebra and rectangular vanishing

We recall the algebra used by Sun–Yang–Zeng. For n≥1 set
  R_n=F[x_1,...,x_n]/(x_1²,...,x_n²).
The square-free monomials x_S=∏_{i∈S}x_i (including x_empty=1) form an F-basis. Write (R_n)_d for its homogeneous degree-d part. A row of matrix entries a_{ji} determines the linear form L_j=Σ_i a_{ji}x_i. Expansion gives
  L_1...L_m = Σ_{S⊂[n],|S|=m} per(A_{[:,S]}) x_S.                    (8)
Only injective column choices in the expansion survive the square-zero relations, and for each S their sum is precisely the permanent. Thus vanishing of this product is equivalent to vanishing of all maximal square permanental minors.

Let Γ(n,k) be the supremum of P(L_1...L_{n−k}=0) over every independent-entry ensemble on an (n−k)×n rectangle with gap δ. Include Γ(n,n)=0. All supremum bounds below are uniform in the individual laws.

We first record the rectangular geometric bound
  Γ(n,k)≤ α^{k+1}/(1−α),  1≤k≤n.                                 (9)
Indeed if F_0∈(R_n)_d is nonzero, choose S of size d with coefficient c_S≠0. The vectors x_i F_0 for i∉S are independent: in x_i F_0 the coefficient of x_{S∪{i}} equals c_S, whereas x_j F_0 for any j∉S, j≠i has that coefficient zero. Thus the linear map u↦uF_0 on (R_n)_1 has rank at least n−d. Before multiplying the next independent row, (5) bounds the conditional probability of a first vanishing by α^{n−d}. Sum over d=0,...,n−k−1, using that once zero the product stays zero; this proves (9). This is the nonuniform counterpart of the elementary rank estimate of Sun–Yang–Zeng, Lemma 2.2.

We next derive the same algebraic constraints on the column classes as in Sun–Yang–Zeng, but require a stronger nonuniform conditional bound.

Fix 1≤k≤n−1 and expose the first n−k−1 rows. Write
  G=L_1...L_{n−k−1},   T_G:(R_n)_1→(R_n)_{n−k},   T_G u=uG,
  U=(R_n)_1/ker T_G,   v_i=x_i+ker T_G,   s=dim U.
When G=0, U is zero dimensional. The last row annihilates the product exactly when Σ_i a_i v_i=0. Define the ordered collision density
  D(G)= n^{-2} Σ_{i,j=1}^n 1{v_i=v_j}.                             (10)
This includes diagonal pairs.

If G≠0, then s≥k+1≥2 by the rank argument for its degree n−k−1. Moreover, all v_i satisfy a common nonzero homogeneous quadratic equation on U. To see this, choose S of size n−k−1 whose coefficient c_S in G is nonzero. Choose different a,b outside S. Let ell be the coefficient of x_{S∪{a,b}} on (R_n)_{n−k+1}. The function
  Q(u+ker T_G)=ell(u²G)
is a well-defined quadratic form on the quotient: replacing u by u+w where wG=0 does not change u²G. It vanishes at every v_i because x_i²=0, but Q(v_a+v_b)=2c_S≠0, by odd characteristic. Thus Q is nonzero as a polynomial in coordinates of U. The elementary degree-two polynomial zero bound on F^s gives at most 2q^{s−1} solutions. For completeness, for a polynomial P in s variables of total degree at most d<q, its zero count is at most d q^{s−1}; induct on s by treating P as polynomial in the last variable with degree h and nonzero coefficient polynomial of degree ≤d−h. There are at most (d−h)q^{s−2} exceptional choices for the first s−1 variables, and at most h roots in the remaining variable otherwise, giving the bound. The case s=1 is the usual polynomial root bound. We use d=2<q. The sharper coefficient (2q−1)/q² from the uniform-entry source is unnecessary here; 2/q<1 suffices.

## 4. The heavy-class conditional recurrence

Set a_0=max(α,2/q)<1 and choose a constant a with a_0<a<1. We show that constants C_0,η>0 depending only on q,δ exist such that, uniformly in n,k, every realized G and every independent last-row law satisfying (1),
  P(LG=0 | G) ≤ a D(G)+(1−a) 1{G=0}+C_0 n^{−η}.                  (11)
For G=0 the bound is immediate, since D(G)=1. Suppose G≠0.

If s> (log n)/(2 log q), the rank bound (5) is at most α^s ≤ n^{−η_0} with η_0=−log α/(2 log q)>0. Thus (11) holds in this case even without its collision term.

If s≤(log n)/(2 log q), there are at most q^s≤√n possible classes v_i in U. Choose M=ceil(C_1 log(n+1)) with C_1 large enough that
  (q−1)(1−δ)^M/2≤ C n^{−3}.
For δ=1 this holds trivially for M≥1. Call a class heavy if at least M indices have the same v_i. The number of indices in all other classes is at most M q^s, so if H is the set of heavy indices, its proportion m=|H|/n satisfies
  m≥1−M/√n=1−o(1).                                                 (12)
The error here is uniform. We may assume n sufficiently large so m>0. All finitely many smaller n are absorbed by increasing C_0.

Let W be the F-linear span of the heavy class vectors, of dimension r, with r≤s. By Cauchy–Schwarz on the multiplicities of heavy classes, if h is their number,
  D(G)≥ m²/h.                                                       (13)
If r=s, these distinct classes all lie among the zeros of the nonzero quadratic Q of §3. Thus h≤2q^{s−1}, and
  q^{−s} ≤ (2/q)m^{−2}D(G).
If r<s, merely h≤q^r since all heavy vectors lie in W. Thus
  q^{−r}α^{s−r} ≤ α m^{−2}D(G).
These two cases cover r=0 as well, since G≠0 implies s≥2. Applying the heavy-class mixing bound (7), in both cases
  P(LG=0|G) ≤ a_0 m^{−2}D(G)+C r n^{−3}.
By (12), for sufficiently large n we have a_0 m^{−2}≤a; the second term is O(n^{−2}) because r≤n (in fact r=O(log n)). This proves (11) with, for example, η=min(η_0,1) and a suitable C_0. All constants are independent of k and the laws. In particular, the key coefficient a is strictly less than one even when the heavy span is smaller than the entire quotient. In the latter case the remaining pivot imposes the factor α<1, rather than relying on a quadratic equation that might vanish identically on W.

It remains to evaluate collision probabilities, which is where the uniform-entry recurrence must be modified. For distinct i,j, the square-zero algebra identity of Sun–Yang–Zeng, Lemma 3.1, states
  Ann_{R_n}(x_i−x_j)=(x_i+x_j)R_n,
  R_n/(x_i+x_j)R_n is isomorphic to R_{n−1}.                                      (14)
To verify the identity, uniquely expand any F∈R_n as A+x_i B+x_j C+x_ix_j E, with A,B,C,E polynomials in the other square-zero variables. Multiplying by x_i−x_j gives x_i A−x_j A+x_ix_j(C−B). Vanishing is equivalent to A=0 and B=C. Then F=(x_i+x_j)(B+x_i E), and the converse follows by (x_i−x_j)(x_i+x_j)=0. The quotient eliminates x_j via x_j=−x_i; the remaining square-zero generators and their inverse presentation give the stated isomorphism. In this quotient a row L_h has coefficient a_{hi}−a_{hj} at the merged generator and its original independent coefficients elsewhere.

The equality v_i=v_j is equivalent to (x_i−x_j)G=0. By (14), this is equivalent to the image of G vanishing in R_{n−1}. The image is a product of n−k−1=(n−1)−k independent rows in n−1 variables. Crucially, the new entry laws satisfy the same uniform gap (1), by the differencing fact in §2, although they need not be the original laws. Independence holds across all remaining variables in all rows because each difference uses disjoint original coordinates. Hence
  P(v_i=v_j)≤Γ(n−1,k) for all i≠j,
and consequently
  E D(G)≤1/n+(n−1)Γ(n−1,k)/n.                                     (15)
Also P(G=0)≤Γ(n,k+1). Taking expectations of (11), then suprema, yields for 1≤k<n
  Γ(n,k)≤ a Γ(n−1,k)+(1−a)Γ(n,k+1)+C_2 n^{−η'},                    (16)
where η'=min(η,1)>0 and C_2 absorbs a/n. This is a uniform deterministic recurrence over the entire closed class of allowed ensembles. Unlike the uniform-entry case, (15) is a supremum bound rather than an exact equality; this is sufficient.

## 5. Iterating the recurrence

For clarity, iterate (16) explicitly rather than infer convergence merely from a pointwise inequality. Let b=1−a∈(0,1). At each step, decrease the first index n by 1 with probability a, or increase the second index k by 1 with probability b, using independent choices. Each reduces the difference n−k by exactly one. At the diagonal Γ(j,j)=0; stop there. For initial n,k with n−k≥t and t≤n/2, applying (16) t times bounds the accumulated error by
  C_2 t (n−t)^{−η'}.
The terminal pair (N_t,K_t) has K_t=k+B_t, where B_t has the binomial(t,b) distribution, and N_t≥n−t. Bound the terminal Γ by (9):
  E Γ(N_t,K_t) ≤ [α^{k+1}/(1−α)] E α^{B_t}
                = [α^{k+1}/(1−α)](a+bα)^t.                        (17)
This bound also holds if n−k=t exactly and the terminal pair is diagonal. If n−k<t, stop after n−k steps; the terminal value is zero and total error is no larger than C_2 t(n−t)^{−η'}. Thus uniformly for every 1≤k≤n, every integer t≤n/2,
  Γ(n,k)≤C_2 t(n−t)^{−η'}+ [α^{k+1}/(1−α)](a+bα)^t.             (18)
Take t=floor(log(n+1)) for large n. Since a+bα<1, the second term is O(n^{−κ_1}) with κ_1=−log(a+bα)>0; the first is O(log n n^{−η'}). Reducing the exponent if needed and treating finitely many small n by changing the constant proves (3). Thus for constants C_3,κ>0 depending only on q,δ,
  Γ(n,k)≤C_3 n^{−κ} for all 1≤k≤n.                                 (19)

## 6. From rectangular nonvanishing to a uniform square permanent

For uniform entries one nonzero permanent minor in the penultimate row makes the final conditional law exactly uniform. Nonuniform entries require a further spreading argument. We use the last two rows.

Expose only the first n−2 rows of A and write G=L_1...L_{n−2} (empty product for n=2). Define the symmetric n×n matrix H by H_{ii}=0 and for i≠j
  H_{ij}= coefficient of x_{[n]\\{i,j}} in G.
Indeed the coefficient of x_[n] in x_i x_j G equals H_{ij}, also for the diagonal by x_i²=0. If X,Y are the final two independent row vectors, multilinearity and (8) give the exact formula
  per(A)=X^T H Y.                                                   (20)
The matrix H represents multiplication T_G:(R_n)_1→(R_n)_{n−1} in the source basis x_i and target basis x_[n]\\{j}; its entries agree as stated because the coefficient of x_[n]\\{j} in x_i G is zero for i=j and is H_{ij} otherwise. In particular s=rank H equals dim U for the quotient in §3. The collision density of these n coordinate classes still has the exact meaning (10), with k=1 in the previous exposure, and (15) gives
  E D(G)≤1/n+Γ(n−1,1)≤C_4 n^{−κ'}                                 (21)
for some κ'>0, by (19) (take κ'≤1). Even without the quadratic equation the number of distinct classes is at most q^s; Cauchy–Schwarz gives D(G)≥q^{−s}. Thus if
  R=floor[(κ'/(2 log q)) log n],
then
  P(s<R)≤q^R E D(G)≤ C_4 n^{−κ'/2}.                                (22)
For all sufficiently large n, R≥1. The rank grows at least logarithmically with probability tending to one.

Now condition on a realization of H of rank s≥R, and choose R independent rows of H by a fixed deterministic rule. The restriction B of H to these rows has full row rank R. The vector HX has at least as many nonzero entries as BX. We show that with polynomially high conditional probability BX has at least εR nonzero entries for a small fixed ε>0. If it has at most l=floor(εR) nonzero entries, there is a subset of R−l row coordinates that are all zero. Each selected set of rows is still linearly independent; apply (5) to the corresponding submatrix to bound its joint zero event by α^{R−l}. The union bound gives
  P(number of nonzero entries of BX ≤ l | H)≤ binom(R,l) α^{R−l}.
Choose ε∈(0,1/2) sufficiently small that
  h(ε)+(1−ε)log α<0,
where h(u)=−u log u−(1−u)log(1−u). This is possible because α<1 and h(u)→0 as u↓0. The binomial entropy bound (by applying the binomial theorem at probabilities l/R and 1−l/R) gives
  binom(R,l) α^{R−l} ≤ exp[−κ_2 R]                                 (23)
with some κ_2>0, for all R≥1, since h(l/R)≤h(ε) and α^{R−l}≤α^{(1−ε)R}. These conditional bounds are uniform over the matrix H and over X's entry laws. Therefore with probability at least 1−O(n^{−κ'/2})−exp(−κ_2 R) over G,X, the coefficient vector HX has more than εR−1 nonzero entries (indeed at least floor(εR)+1 on the good event).

Condition on G,X. For every nontrivial additive character χ of F, by (20), the conditional character expectation of per(A) over Y is the product of the character expectations of the independent scaled variables (HX)_j Y_j. For each nonzero coefficient c, the character t↦χ(ct) remains nontrivial, because multiplication by c is an additive group automorphism. Hence each nonzero coefficient contributes a factor of absolute value at most 1−δ, and zero coefficients contribute 1. For a good realization the absolute value of every nontrivial conditional character expectation is thus at most (1−δ)^{floor(εR)+1}. Fourier inversion, as in (6), bounds its conditional total-variation distance from U_F by
  (q−1)(1−δ)^{floor(εR)+1}/2.
On the exceptional event total-variation distance is bounded by 1. Finally TV of a mixture from U_F is at most the mixture of its conditional TV distances, by the triangle inequality on mass functions. Combine (22)–(23) and R of order log n; all three terms are O(n^{−c}) for some c>0 depending only on q,δ. For δ=1 the last term is zero; any other gap has −log(1−δ)>0. This proves (2).

## 7. Scope and references

The argument treats fixed q and δ and arbitrary independent entries whose laws satisfy the uniform gap, even triangular arrays. For fixed odd prime p, support on at least two distinct values guarantees a positive gap, hence the desired uniform limit for every fixed such law. The result includes Bernoulli or sign entries over odd prime fields and need not assume any row-rescaling invariance. For extension fields, we require full additive support generation in the precise sense of (1); we do not infer the weaker determinant hypotheses from it. Characteristic 2 is excluded, as the quadratic form in §3 relies on 2≠0 and the permanent equals the determinant there. No conclusion is asserted for fields growing with n or gaps shrinking with n. The rate is a positive power depending on q,δ, not the sharper uniform-entry bound of Sun–Yang–Zeng.

References:
- Z. Hunter, M. Kwan, L. Sauermann, *Permanents of random matrices over finite fields*, arXiv:2603.15856v1, 16 March 2026, §§1.1–1.2, Theorems 1.3–1.4. https://arxiv.org/abs/2603.15856 . Their actual §1.1 develops partial bounds for precisely nonconstant prime-field entry laws and discusses the difficulty of more general extension-field laws. Their §3 uses sums of many independent variables to simulate uniformity in some linear maps. This paper combines that principle with the subsequent collision recurrence.
- S. Sun, Y. Yang, J. Zeng, *Asymptotic Uniformity of Permanents of Random Matrices over Finite Fields of Odd Characteristic*, arXiv:2608.06391v2, August 2026, Theorem 1.2, Corollary 1.3, Lemmas 2.1–2.2, 3.1–3.2. https://arxiv.org/abs/2608.06391v2 . Their exact uniform law theorem and square-zero encoding, collision identity, nonzero quadratic and dimension-reduction recurrence are credited explicitly. Their recurrence uses equality of uniform laws after differencing; here the uniform supremum over a class closed under differencing and the heavy-span mixing estimate replace that equality.
- H. Ghasemi, P. Gross and S. Kopparty, *Permanental rank versus determinantal rank of random matrices over finite fields*, arXiv:2512.03221, https://arxiv.org/abs/2512.03221 . Their rectangular theorem and finite-field conjecture are prior context; no claim is made to improve their sharp rare-failure rate in thin rectangles.

Exact source and title queries in the existing repository before work found no matching theorem. Raw WRS and AIRR indexes yielded no exact source or semantic match. Targeted current and historical searches found the 2026 uniform theorem and the original nonuniform partial theorem, but no exact nonuniform full-distribution result in the stated scope. This statement is a strong sufficient-condition universality theorem, not a claim to settle every conceivable nonuniform finite-field model.
