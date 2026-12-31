# Weighted linear sets from unweighted incidence: a finite-field indicator proof

31 December 2026. Exact proof freeze; no outside submission. Author credit and scope below.

## 1. The source question and our precise result

Let q be any prime power, n≥1, K=F_(q^n), and consider q-polynomials L(X)=Σ_(i=0)^(n−1) c_i X^(q^i) over K, or equivalently F_q-linear operators K→K. Write I(L)={L(x)/x:x∈K*} and V_k(L)={a∈K:dim_(F_q) ker(L−a Id)=k}.

Christof Beierle, *Revisiting products of the form X times a linearized polynomial L(X)*, Designs, Codes and Cryptography 93 (2025), DOI 10.1007/s10623-024-01511-w, Question 2, asks if I(L)=I(M) forces V_k(L)=V_k(M) for all k=1,…,n. The immediately preceding question asks if the differential spectrum of xL(x) is thereby determined; Beierle's Proposition 1 gives the spectrum in terms of I(L) and the V_k. We give a positive answer for every q,n, with no field-of-linearity assumption or low-dimensional restriction.

There is important direct antecedent: Valentina Pepe, *On subspaces defining linear sets of maximum rank*, Journal of Algebra 676 (2025), 378–407, DOI 10.1016/j.jalgebra.2025.03.039. Its public publisher introduction Theorem 1 asserts weight equality for two maximum-rank linear sets with maximum field of linearity F_q, and proceeds to classify representations on a line. The author's arXiv:2403.01551v2 (21 January 2025) Theorems 4,5 and Corollary 1 state, in particular, the multiplicity formula and the unrestricted weight equality for maximum rank. We give an independent elementary proof of the latter, repairing a specific problematic step in the publicly available preprint proof. The final journal proof was not available in full for inspection, hence we do not assert an error in the published version. No priority claim is made for the already-stated unrestricted arXiv weight theorem or the already-proved restricted published case. New content here is a short unconditional indicator-polynomial proof, its simultaneous hyperplane/dual weighted reconstruction and explicit application to Beierle's questions.

The construction works in every projective dimension. For any F_q-subspace U of V=K^r and P=K u a K-projective point, write w_U(P)=dim_q(U∩P). The linear set L_U is the set of points of positive weight. For a K-hyperplane H, w_U(H)=dim_q(U∩H). Identify V with its K-dual by the standard nondegenerate dot product (no conjugation).

**Theorem 1.** If A,B⊂K^r are F_q-subspaces of dimension n, and precisely the same K-hyperplanes meet A and B nontrivially, then

(i) w_A(H)=w_B(H) for every K-hyperplane H;

(ii) w_A(P)=w_B(P) for every K-projective point P.

The entire two weight functions can in fact be reconstructed uniquely from the unweighted hyperplane incidence function and q,n,r.

**Theorem 2.** If U,W⊂K^r are F_q-subspaces of dimension (r−1)n with L_U=L_W, then w_U(P)=w_W(P) for every K-projective point P, with no hypothesis on the maximum field of linearity. Furthermore w_U(H)=w_W(H) for every K-hyperplane H. Indeed their complete trace-annihilator weighted point and hyperplane sets coincide as well. The case r=1 is trivial; statements about hyperplanes merely concern the zero space.

We prove these assertions simultaneously.

## 2. Moore product and the indicator polynomial

Fix Q=q^n, D=1+q+⋯+q^(n−1)=(Q−1)/(q−1). Let a_1,…,a_n be an F_q-basis of A. For v=(v_1,…,v_r) formal variables over K put ℓ_i(v)=v·a_i and

    M_A(v)=det[(ℓ_i(v)^(q^j))_(i=1,…,n; j=0,…,n−1)].

Recall the elementary Moore determinant identity: with independent variables Y_1,…,Y_n,

    det[(Y_i^(q^j))] = c ∏_[b] (Σ_i b_i Y_i),

where [b] ranges over the D one-dimensional F_q-subspaces of F_q^n, and in each factor choose a nonzero representative b (so c∈F_q* depends on these choices). Indeed the determinant is homogeneous of degree D, vanishes identically on each of these F_q-linear hyperplanes (the corresponding linear combination of all rows vanishes), and its expansion is not zero because the permutation monomials have distinct exponent tuples (including n=1). These nonproportional irreducible linear factors divide it and their degrees sum to D. This proves the identity, including that a Moore matrix of n elements in K is singular precisely when these elements are F_q-linearly dependent.

In M_A substitute ℓ_i for Y_i in this product. For every b≠0 the vector Σ_i b_i a_i is nonzero, so each substituted linear form is nonzero. Thus M_A is nonzero and has degree D even if the a_i are dependent over K. Now distinct F_q-lines in A may become proportional linear forms over K. The multiplicity of the irreducible K-linear factor v·a, for a∈A\{0}, is exactly

    m_A(Ka) = (q^(w_A(Ka))−1)/(q−1).                          (1)

In fact the factors v·a and v·a' are proportional over K iff Ka=Ka', and then the count of F_q-lines in A∩Ka is exactly the right hand side. Zero weight corresponds to absent factor. Hence factorization up to scalar recovers all weighted projective points of A.

Fix once and for all an F_q-basis e_1,…,e_n of K and nonzero constant

    C=det[(e_i^(q^j))_(i,j)] ∈ K*.

For any v∈K^r, write ℓ_i(v)=Σ_h t_ih e_h with t_ih∈F_q. Because each q-Frobenius power is F_q-linear, the Moore matrix of these values equals T times the fixed Moore matrix of e. Consequently

    F_A(v):=M_A(v)/C=det(T)∈F_q,                             (2)

for every v∈K^r. Moreover F_A(v)=0 iff the linear map A→K given by a↦v·a has nontrivial F_q-kernel, iff w_A(v^⊥)>0 for v≠0. At v=0 it always vanishes (n≥1). It is not identically zero as a polynomial, by the product argument above.

The polynomial H_A(v)=F_A(v)^(q−1) is homogeneous of degree Q−1. Every variable has degree at most Q−1<Q. By (2), its values on K^r belong to {0,1}, and equal zero precisely for v=0 or v defining a hyperplane meeting A nontrivially; all others equal one.

Any polynomial over K of degree <Q in each variable is uniquely determined by its values on K^r. Proof: induction on r, applying the univariate root bound in the last variable with all other coordinates fixed; every coefficient polynomial vanishes on K^(r−1), so induction applies. In particular the unweighted hyperplane incidence uniquely determines H_A by tensor-product finite-field interpolation on K^r.

Under the hypothesis of Theorem 1, H_A=H_B as polynomials. Since F_A,F_B are nonzero, unique factorization in K[v_1,…,v_r] implies their irreducible factor multiplicities coincide and they differ by a nonzero constant (indeed the constant's (q−1)st power is one). More explicitly, factoring H_A gives at each projective point P=Ka the K-linear factor v·a with multiplicity

    (q−1)m_A(P) = q^(w_A(P))−1.                            (3)

This establishes equality and reconstruction of point weights, including absent points, with the formula w_A(P)=log_q(1+mult_(v·a) H_A).

For any K-hyperplane H, count nonzero F_q-vectors of A∩H by their K-projective direction:

    q^(w_A(H))−1 = Σ_(P⊂H) [q^(w_A(P))−1].                (4)

This establishes equality and reconstruction of hyperplane weights and proves Theorem 1. More generally the same equality holds for the dimension of A∩S for every K-linear subspace S, by replacing H with S in (4). No maximal-field-of-linearity hypothesis has entered.

## 3. Trace duality and maximum rank

Equip V=K^r with nondegenerate F_q-bilinear form

    (v,a) ↦ Tr_(K/F_q)(v·a).

Nondegeneracy follows from the nondegenerate trace pairing of the finite separable field extension K/F_q and the nondegenerate K-dot product. Write U^⊥_Tr for its annihilator. If dim_q U=(r−1)n, then A=U^⊥_Tr has dimension n. For a K-line P=Kv, its trace annihilator is the K-hyperplane v^⊥ (if v≠0): trace vanishes on all λ(v·a), λ∈K, iff v·a=0. For any K-linear subspace S of K-dimension s, its trace annihilator agrees with its K-dot annihilator S^⊥, and

    dim_q(U∩S)
      = dim_q U + dim_q S − dim_q(U+S)
      = (r−1)n + sn − rn + dim_q(A∩S^⊥)
      = (s−1)n + dim_q(A∩S^⊥).                            (5)

In particular w_U(P)=w_A(v^⊥). Thus L_U specifies exactly the unweighted hyperplane incidence of A (the hyperplanes v^⊥ for [v]∈L_U). Given L_U=L_W, apply Theorem 1 to A=U^⊥_Tr and B=W^⊥_Tr. Their point weights are equal by (3), hence their intersection dimensions with every K-subspace coincide by the generalized (4). Equation (5) transfers all these intersection dimensions to U,W. This proves Theorem 2 including its dual and every-subspace strengthening.

It also supplies a fully explicit finite reconstruction algorithm: evaluate the indicator from L_U on all v∈K^r (value 0 at v=0 and for Kv∈L_U, 1 otherwise), interpolate the unique polynomial with degree <Q in each variable, factor it into K-linear forms with multiplicities by (3) to recover A's point weights, apply (4)+(5). Existence of the specified subspace U ensures all the factors and integer weights have that form. We make no polynomial-time complexity assertion in n or log q.

## 4. Application to linearized polynomials

For a q-polynomial L over K, let U_L={(x,L(x)):x∈K}⊂K². Its F_q-dimension is n=(2−1)n, and its linear set is precisely {K(1,a):a∈I(L)}, not containing K(0,1). Moreover

    w_(U_L)(K(1,a)) = dim_q ker(L−a Id).

Thus I(L)=I(M) implies L_(U_L)=L_(U_M), so Theorem 2 proves V_k(L)=V_k(M) for all k=0,…,n (including weights outside the slope set). This is an affirmative answer to Beierle Question 2 in full generality. Beierle's own Proposition 1 expresses the differential spectrum of xL(x) in terms of I(L) and V_k(L), and he explicitly states after Question 2 that its affirmative answer settles Question 1; hence the latter also follows. No new differential-spectrum formula is claimed here. The conclusion concerns spectrum, not EA or CCZ equivalence.

One can also bypass geometric duality entirely in this special case. Let D_L be the n×n Dickson matrix of L, with entries (D_L)_ij=c_(j−i mod n)^(q^i) for i,j=0,…,n−1. For a∈K, det(D_L−diag(a,a^q,…,a^(q^(n−1)))) is in F_q: via the Moore basis transformation this is the ordinary determinant of the F_q-linear endomorphism L−a Id, or alternatively q-Frobenius cyclically permutes rows and columns. Write p_L(T) for this determinant with formal T, of degree D with leading coefficient (−1)^n. The polynomial

    p_L(T)^(q−1)

has degree Q−1, value 0 on I(L), and 1 elsewhere. Thus equal slope sets give identical polynomials by the univariate root bound, hence p_L=p_M by unique factorization and equal leading coefficients. The Moore basis product in Section 2 with forms L(e_i)−T e_i shows that a∈K is a root of p_L(T) of multiplicity exactly (q^k−1)/(q−1), k=dim_q ker(L−a Id). Indeed applying L−T Id to the fixed basis, taking the Moore determinant and dividing by C is the Dickson determinant, as the polynomial matrix identity follows from q-powers of L(e_i)−T e_i (the constants e_i satisfy e_i^Q=e_i). The product factors L(x)−Tx up to nonzero scalars. Multiplicity directly gives the required equality.

For an explicit scalar reconstruction formula, the univariate indicator polynomial is

    p_L(T)^(q−1) = Σ_(a∈K\I(L)) [1−(T−a)^(Q−1)].

Each summand is the delta function at a when evaluated on K, and both sides have degree <Q. The root multiplicity at a∈I(L) of this indicator polynomial is q^k−1; at a outside I(L) it is zero. Therefore all kernel dimensions can be obtained by formal polynomial arithmetic from the plain set I(L).

## 5. Relation to Pepe and precise proof repair

The direct arXiv:2403.01551v2 proof of Theorem 5 (pp. 9–10, printed numbering) uses the observation that its determinantal polynomials F and G have the same F_(q^n)-rational zero set, attempts to infer that they are minimal-degree equations for that set from the absence of rootless factors, then appeals to a finite-field Nullstellensatz to conclude F≡λG modulo (x_i^(q^n)−x_i), hence F=λG. The inference as written does not follow from those premises. Two polynomials can both have all their roots rational and the same degree, and have the same zero set but different multiplicities (e.g. over F_5, x²(x−1)² and x³(x−1)). The absence of rootless factors does not imply minimum degree among equations with that zero set, and a general finite-field Nullstellensatz gives equality of zero-set ideals, not proportionality of generators of equal degree. The cited ArXiv Corollary 1 counts roots WITH multiplicity, not distinct points. The preprint's second proof of Theorem 8 also uses an inference from equal roots, equal leading coefficient and all roots rational to equality of the univariate Dickson polynomials; the same multiplicity issue arises if no additional reasoning is supplied.

This is a proof repair, not a counterexample to either theorem. The missing special structure is precisely the determinant's normalized F_q-valued evaluations on K-rational points (2), and the fact that the (q−1)st power of its degree-D polynomial stays below degree Q in each variable. That makes the zero-set indicator an actual low-degree polynomial, so equality of indicators, unlike equality of zero sets in general, proves the desired proportionality. We do not assert that the final published journal proof repeats the preprint steps: only the public introduction was accessible directly and its Theorem 1 includes the maximum-field-of-linearity condition. The public preprint's theorem already states the desired unrestricted weight equality. Accordingly the safe contribution is this self-contained proof, explicit interpolation/factor reconstruction of both primal and dual weights in all dimensions, and direct affirmative resolution of Beierle's named question without a subfield assumption. No claims are made about Pepe's classification of distinct defining subspaces or any other theorem.

## 6. References and source audit

- C. Beierle, *Revisiting products of the form X times a linearized polynomial L(X)*, Designs, Codes and Cryptography 93 (2025), DOI 10.1007/s10623-024-01511-w. Direct publisher URL https://link.springer.com/article/10.1007/s10623-024-01511-w . Public author version IACR ePrint 2024/1688, https://eprint.iacr.org/2024/1688.pdf ; OpenCryptology archive version timestamp 28 April 2026 https://opencryptology.org/2024/1688/versions/20260428T172000Z.pdf . Publisher indexed actual Question 2 and Remark 3, own Proposition 1/Corollary 2, and says affirmative Q2 implies Q1.
- V. Pepe, *On subspaces defining linear sets of maximum rank*, Journal of Algebra 676 (2025), 378–407, DOI 10.1016/j.jalgebra.2025.03.039. https://www.sciencedirect.com/science/article/pii/S0021869325001966 . Actual publicly accessible publisher introduction Theorem 1 includes maximum field of linearity F_q; paywalled remainder not inspected. Public preprint arXiv:2403.01551v2 (21 Jan 2025) https://arxiv.org/pdf/2403.01551v2 , actual pp. 7–10 Theorems 4–5 and Corollary 1, pp. 22–23 second Dickson proof of Theorem 8 inspected. Weight–multiplicity assertion is credited.
- The Moore determinant product identity is classical; elementary proof above avoids dependence on a specific edition.

Current prior screen (31 Dec 2026): own GitHub math code searches for source IDs 2403.01551 and 2024/1688 and phrase Revisiting products linearized polynomial returned zero; raw index WRS 14,045 and AIRR 5,021 searched exact IDs, titles and author names Beierle/Valentina Pepe, exact phrase same linearized polynomial, zero. Targeted historical/current primary searches on same slope set/dimensions, equal maximum rank linear set weights, polynomial multiplicity and determinant, source DOI and title, plus targeted AI research domain search (WRS, aiXiv, Dualverse, AI Proof Watch) found the above direct Pepe antecedent and Beierle source, no separate normalized (q−1)st power indicator repair result. A further independent priority check is requested before release. The claims are carefully scoped to the exact proof and reconstruction above; no first weight theorem, no new full classification of representatives.
