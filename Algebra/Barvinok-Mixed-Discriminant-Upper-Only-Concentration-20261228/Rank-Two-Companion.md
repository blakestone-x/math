# Balanced mixed discriminants of rank at most two: spectral-product upper bound and sharp complementary entropy inequality

Candidate companion to upper-cap Barvinok concentration theorem, independent audits required. Same research program, not an additional named source-solve count. No public edits, formal proof certification, or external acceptance.

## 1. Scope, normalization and prior

For n Hermitian positive semidefinite n×n matrices A_i with individual trace one and Σ_i A_i=I, use the coefficient normalization D=[z_1⋯z_n]det(Σ z_i A_i). Define the noncommutative complementary entropy product

F_q(A)=exp(Σ_i tr[(I−A_i) log(I−A_i)]),

where 0 log0=0. On diagonal tuples this is precisely The Nguyen's F(A) in arXiv:2612.40351v1 (24 December 2026) equation (1.1), https://arxiv.org/pdf/2612.40351. The paper's §11 Problem6 asks for a noncommutative analogue of the upper permanent inequality (Theorem 1.2 and C1). We prove that spectral-product upper inequality for every balanced tuple of rank at most two per matrix, including unequal nonzero eigenvalues. We do not claim the general arbitrary-rank question. Barvinok arXiv:1506.03308v1 §1.7 asks dense/upper-cap mixed-discriminant concentration; the separate parent proof answers that question for unrestricted ranks, in a different and weaker numerical form.

The central classical input is Marcus, Spielman, Srivastava, *Interlacing Families II: Mixed Characteristic Polynomials and the Kadison–Singer Problem*, arXiv:1306.3969v4, https://arxiv.org/pdf/1306.3969, Theorem 4.1 and Corollary 4.4 (physical pp.8–10): the expected characteristic polynomial of sums of independent finite-support complex rank-one random-vector outer products is the mixed characteristic polynomial of their covariances, hence real rooted. We use real rootedness, not their upper-largest-root estimate. The representation handles zero vectors as well. The standard Bapat–Gurvits lower bound remains prior.

Related direct prior: Eriksson's quantum Schrijver/Bethe conjectures and December 2026 proof archive https://itsdavis.com/solved-conjectures/results/quantum-schrijver/ establish complementary lower inequalities and sharp lower rank-two cases, and give an unbounded-factor obstruction for an unrestricted positive-definite Bethe free-energy upper estimate, explicitly leaving balanced-only restriction undecided. That is different from the balanced spectral-product upper inequality here. Under the balanced rank≤2 hypothesis, choosing Q=A in the variational objective M(A) (where defined or by support-compatible extension) gives M(A)≥log F_q(A), so our bound also implies the corresponding weaker balanced rank-two free-energy upper estimate. It does not refute or solve unrestricted Problem8.3; singular tuples in n>2 are outside its positive-definite literal input class.

Targeted ordinary and specialist-indexed searches (mixed discriminant rank-two/flat balanced projections Brégman upper, mixed characteristic polynomial, AIRR, itsdavis, Luminary, Left to Solve) found the classical MSS and Barvinok algorithms and above lower bounds, not this upper result. Direct repository search Barvinok mixed discriminant well-conditioned and Nguyen Gurvits permanent entropy previously returned no match. Provisional only; independent current priority audit required.

## 2. Main theorem

Assume rank(A_i)≤2 for each i. Let λ_i and 1−λ_i be its two possibly nonzero eigenvalues (rank one is λ_i=1 or0). Let v_i=λ_i(1−λ_i), V=Σ_i v_i and h=floor(n/2). For n≥2,

D(A) ≤ (1−V/h)^h ≤ (1−2V/n)^(n/2).                     (1)

In particular,

D(A) ≤ 2^(n/2) F_q(A).                                  (2)

For every even n, equality in (2) occurs precisely when, after one common unitary change of basis and a permutation of the matrices, the tuple consists of two copies of (1/2)I on each of n/2 mutually orthogonal two-dimensional coordinate subspaces, each extended by zero outside its subspace. Thus the factor 2^(n/2) is sharp for even n, and the exponential constant sqrt(2) cannot be lowered. For odd n, (1) gives a stronger bound when V>0, and (2) is always strict. The sharp odd-order constant is NOT asserted.

For all flat rank-two balanced matrices A_i=P_i/2 with rank-two orthogonal projections P_i, V=n/4, so the first bound in (1) becomes

D≤(1−n/(4 floor(n/2)))^floor(n/2).

For n=3 this equals 1/4 and is attained (indeed every balanced tuple of flat rank-two projections in dimension three consists of coordinate complements after a common unitary). Even n equality described above. For odd n≥5, separate triangle block plus pairs gives a lower example D=2^(−(n+1)/2); no claim the upper attained. Rank-one matrices can be peeled exactly: their unit support vector is orthogonal to the ranges of every other A_j, because ΣA_j=I and each positive semidefinite. Compress remaining matrices to the orthogonal complement, preserving trace and balance. D gains a factor exactly one per peeled matrix. Thus (1)–(2) can first be applied in the reduced dimension, giving a tighter bound whenever rank-one matrices are present.

## 3. Complement symmetry and real-rooted polynomial

Choose orthonormal eigenvectors e_i,f_i for the two eigenvalues (choose any orthogonal f_i when rank one), and set

a_i=√(2λ_i)e_i,   b_i=√(2(1−λ_i))f_i.

Independently choose Y_i=a_i or b_i, each with probability 1/2. Its covariance is A_i, so with X=Σ Y_iY_i*, coefficient multilinearity (or the constant term of MSS Theorem 4.1) gives

E det X=D(A).

Indeed the determinant of a sum of n rank-one terms in dimension n equals the squared determinant of the n chosen vectors, which is linear in each rank-one matrix separately by the rank-one coefficient identity. Hence expectation factors in the multilinear D.

Switching every choice a_i↔b_i maps X to Σ(a_ia_i*+b_ib_i*)−X=2I−X and preserves the probability measure, because Σ A_i=I. Let Z=X−I and

p(t)=E det(tI−Z).

MSS Theorem 4.1 and Corollary 4.4 applied to the Y_i show p(t) is the real-rooted monic polynomial E det((t+1)I−X). Every realization satisfies 0≤X≤2I, so all eigenvalues of Z lie in [−1,1]. For t>1 the determinants det(tI−Z) are all positive, and for t<−1 they all have sign (−1)^n. Hence all the real roots of p lie in [−1,1]. Complement symmetry Z↔−Z gives p(−t)=(−1)^n p(t). With multiplicities (including possible zero pairs), we can write

p(t)=t^(n−2h) ∏_{j=1}^h (t²−r_j²),    0≤r_j≤1.

Also p(1)=E det(2I−X)=E det X=D. No orthogonality between different eigenvector pairs has been assumed.

## 4. Exact second coefficient

Write Z=Σ ε_i D_i with independent fair signs, D_i=(a_ia_i*−b_ib_i*)/2=λ_i e_ie_i*−(1−λ_i)f_if_i*. The nonzero eigenvalues of D_i are λ_i and −(1−λ_i), so e_2(D_i)=−v_i. Using

e_2(T)=((tr T)^2−tr(T²))/2,

the sign averages eliminate every mixed term with distinct i≠j. This gives E e_2(Z)=Σ_i e_2(D_i)=−V. The coefficient of t^(n−2) of p(t) is therefore −V. In the paired-root factorization it is −Σ_j r_j²; hence

Σ_j r_j²=V.

As V≤n/4≤h for n≥2, all expressions are valid. The arithmetic–geometric mean inequality gives D=∏_j(1−r_j²)≤(1−V/h)^h. For positive V<h, the function s↦s log(1−V/s) is strictly increasing for s>V, by derivative log(1−x)+x/(1−x)>0 (0<x<1), also true at boundary by continuity. Taking s=h≤n/2 yields the second bound of (1), strict for odd n and V>0. At V=0 it is immediate.

## 5. Complementary entropy comparison

For rank≤2, the spectral factors in F_q reduce to (1−λ_i)^(1−λ_i) λ_i^λ_i, so F_q=exp(−Σ_i H(λ_i)), H(λ)=−λ logλ−(1−λ)log(1−λ). Let s=λ(1−λ)∈[0,1/4]; define G(s)=H((1−√(1−4s))/2), with continuous endpoints.

For 0<s<1/4, put u=√(1−4s). Then

G'(s)=log((1+u)/(1−u))/u = 2 Σ_{k≥0} u^(2k)/(2k+1).

This decreases strictly as s increases (since u decreases), and is ≥2, tending to2 at s=1/4. Hence G is concave, and Jensen gives n^(−1)Σ_i H(λ_i)≤G(V/n). The scalar comparison

G(s) ≤ (1/2)log[2/(1−2s)]                                (3)

holds with equality only at s=1/4. Indeed both sides equal log2 there; derivative of the right side is 1/(1−2s)≤2≤G'(s), strictly below inside. By integration and continuity, (3) holds all the way to0.

Combining (1) and (3),

log D ≤ (n/2)log(1−2V/n)
      ≤ (n/2)log2 − Σ_i H(λ_i)
      = log[2^(n/2)F_q(A)].

If D=0, (2) is automatic; otherwise logs finite. Equality in (2) forces V/n=1/4 by strictness of (3), hence every λ_i=1/2. Then V>0, and odd n impossible by strictness of the floor comparison. For even n, equality forces all r_j²=1/2 by equality in AM–GM.

## 6. Full even-order equality classification

Suppose n even, all matrices flat A_i=P_i/2 and D=2^(−n/2). Section 5 shows p(t)=(t²−1/2)^(n/2). For n=2 both rank-two projections are I, and classification is immediate. For n≥4, compare coefficient of t^(n−4).

Let U_i be the n×2 isometry whose columns are e_i,f_i. For distinct i,j let C_ij=U_i* U_j be the cross Gram matrix. By Cauchy–Binet for signed rank-one updates, the fourth elementary symmetric polynomial of Z=Σ ε_i(e_ie_i*−f_if_i*)/2 is a sum over four distinct vectors from all U_i columns of their four-vector Gram determinants times the product of their signed weights. The fair sign average vanishes unless each index contributes an even number of columns, hence exactly two indices contribute both columns. Each surviving four-column weight is (+1/16) (two negative factors), and its Gram determinant is det[[I,C_ij],[C_ij*,I]]=det(I−C_ij*C_ij). Thus

[t^(n−4)] p(t)=(1/16) Σ_{i<j} [1−tr(C_ij*C_ij)+det(C_ij*C_ij)].     (4)

Balance Σ_i P_i=2I implies for each i

Σ_{j≠i} tr(P_iP_j)=tr(P_i(2I−P_i))=2,

so Σ_{i<j} tr(C_ij*C_ij)=n. On the other hand p(t)=(t²−1/2)^(n/2) has coefficient binom(n/2,2)/4=n(n−2)/32. Substitution in (4) yields

Σ_{i<j} det(C_ij*C_ij)=n/2.

The two eigenvalues x,y of C_ij*C_ij lie in [0,1]. Therefore xy≤(x+y)/2, equality only when x=y=0 or x=y=1 (subtract gives [x(1−y)+y(1−x)]/2). The summed inequality is exactly tight by the two preceding identities; hence every pair saturates individually. If both zero, the two ranges are orthogonal. If both one, their two-dimensional ranges are equal: projection onto one range preserves norms of every vector in the other because U_i*U_j is unitary. Thus distinct ranges are mutually orthogonal, and the operator identity ΣP_i=2I forces them to span the whole space and each to occur precisely twice. Conversely such a tuple is block diagonal with each two-dimensional block contributing mixed discriminant 1/2 and F_q=1/4, giving equality in (2). This completes the classification.

For odd n=3, each flat P_i has codimension one and Σ(I−P_i)=I; the three rank-one complements are an orthonormal basis. The diagonal tuple's mixed discriminant is the derangement count 2 divided by 2^3, which matches (1). For odd n>3 the upper bound may not be sharp, explicitly left open here.

## 7. Verification boundaries

This is a direct application of the classical MSS real-rootedness theorem plus new complement symmetry, coefficient comparison and scalar entropy argument; no novelty claim for MSS or rank-one determinant identities. No hardware, nonbalanced arbitrary rank, sharp odd-order inequality or general Nguyen Problem6 resolution. Exact parent Barvinok concentration program is separate; this same-program companion supplies the much sharper balanced rank≤2 spectral-product bound and even equality rigidity. Independent cold reviews required.