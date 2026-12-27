# Quantum communication dimension as an exact nested semidefinite lift

Private candidate and prior-derived extension, 27 December 2026. Independent review required. No first-priority assertion.

## 1. Source, conventions and precise distinction

Heinosaari, Kerppo, Leppäjärvi, *Communication tasks in operational theories*, J. Phys. A 53 (2020) 435302, DOI 10.1088/1751-8121/abb5dc, arXiv:2003.05264v1 (https://arxiv.org/pdf/2003.05264), printed pp14–16 Proposition 6 and Remark 1, identifies the least quantum dimension of a finite table with complex Hermitian positive semidefinite rank and defines the quantum dimension of a general state space by containment of its communication matrices. The problem involves one finite preparation list and one finite measurement per table. Effects with no restriction are the affine functions between zero and one on the state space, and measurements sum to one. Explicitly no shared classical randomness, no entanglement, no simultaneous reproduction of multiple measurement contexts. Individual parties may randomize privately; mixed states and POVMs already incorporate such randomization. The paper distinguishes shared randomness in Remark 1.

The original proposed quantum-state-space classical dimension equality is already disproved by the same authors with Plávala, Phys. Rev. A 109 (2024) 032627, arXiv:2308.07727v4 (https://arxiv.org/pdf/2308.07727), §III Lemma 3 and discussion. This is not a new refutation. The exact classical nested compact-body communication/extension-complexity theorem, including sinusoidal logarithmic order, is already in the project at commit 577d392869c270124811e9f52efa797ac12caf50, `Computer-Science/Heinosaari-Kerppo-Leppajarvi-Nested-Communication-Dimension-20261225/manuscript.md`; no repetition of that theorem is presented.

Known cone factorization is central: Gouveia–Parrilo–Thomas, *Lifts of convex sets and cone factorizations*, Math. Oper. Res. 38 (2013), 248–264, DOI10.1287/moor.1120.0575, arXiv:1111.3164 (https://arxiv.org/pdf/1111.3164), Theorem 2.4 and Remark 2.3 treat arbitrary compact convex bodies and proper closed-cone lifts. Fawzi–Gouveia–Parrilo–Robinson–Thomas, *Positive semidefinite rank*, Math. Programming 153 (2015), 133–177, arXiv:1407.4095 (https://arxiv.org/pdf/1407.4095), Theorem 3.3 already gives the nested-polytope real PSD rank characterization. We credit these explicitly. The present synthesis extends that finite nested-pair characterization to the operational quantum dimension of arbitrary compact nested convex bodies in a fixed finite-dimensional affine space, with no a priori assumption of semialgebraicity, and a direct finite-to-global compactness proof. Current repo phrase searches nested semidefinite communication dimension, quantum dimension spectrahedral lift, PSD nested communication found the existing classical result only. Conventional searches for fixed-size PSD lift compact limits and quantum communication geometry identified these important priors but no exact operational compact nested formulation. Priority remains provisional, especially specialist archive coverage.

## 2. Exact statement

Let K0⊆K1 be nonempty compact convex subsets of R^m, both full dimensional in their common affine hull (m≥1). A finite table C_ij=e_j(x_i) uses x_i∈K0 and affine e_j nonnegative on K1 with Σe_j=1 identically. These are exactly the unrestricted measurements on K1 with the specified preparations. Let D_q(K0,K1) be the supremum of the smallest complex Hilbert-space dimension needed to reproduce such a table by states and one POVM.

Define the Hermitian lift size of a compact convex set P to be the least r≥1 for which P=π(L∩H_r^+), L a real affine subspace of Hermitian matrices, π a real affine map, and H_r^+ the cone of complex PSD matrices. No such representation means infinity.

**Theorem.**

D_q(K0,K1)=min {lift size(P): K0⊆P⊆K1, P compact convex}.

The minimum is taken over extended positive integers. In particular, for a compact convex full-dimensional state space K with unrestricted effects, its quantum communication dimension equals its least complex Hermitian PSD lift order. Its finiteness is equivalent to being a spectrahedral shadow in the usual real sense (not necessarily the same minimal order). The parallel theorem for real quantum states and real POVMs holds with real symmetric PSD order. A singleton state space has dimension and lift size 1.

## 3. Finite table rank and slack restrictions

A probability table has least Hilbert dimension equal to complex PSD rank, as in the source. For completeness, if C_ij=Tr(A_i B_j) with A_i,B_j≥0 of order r, set S=ΣB_j. Compress to its support; every B_j is supported there. On that support set ρ_i=S^{1/2} A_i S^{1/2} and E_j=S^{-1/2}B_j S^{-1/2}. Then Tr ρ_i=Σ_jC_ij=1, ΣE_j=I and the trace pairings are unchanged. Conversely a Born representation is a PSD factorization. Compression does not increase r; if desired pad states with zeros and distribute the identity on the complement among effects. Hence the least order is exactly the PSD rank.

Translate the origin into int K0, so K1°={y: <x,y>≤1 all x∈K1} is compact and has nonempty interior. The cross slack s(x,y)=1−<x,y> is nonnegative on K1×K1°. If D_q≤r, every finite cross slack matrix on K0×K1° has PSD rank at most r: for finitely many y_j choose η>0 so η Σ_j sup_{K1}s(x,y_j)≤1 (e.g. inverse of one plus the sum). The effects η s(x,y_j) plus the residual 1−η Σ_j s form one allowed POVM in the abstract state space. Restrict its probability table to the listed effects, divide each effect factor by η, and obtain the finite slack factorization.

The reverse normalization of any nonzero affine e≥0 on K1 is e=t s(·,y) with t=e(0)>0 and y∈K1°. Indeed if e(0)=0 then positivity on a neighborhood forces its linear part to vanish. This fact is used again below.

## 4. Compactness and construction of one intermediate lift

Assume D_q≤r. Choose countable dense lists x_i in K0 and y_j in K1°, including y_1=0 and m independent y_j vectors. For each n choose PSD factors A_i^(n),B_j^(n) of size ≤r for the square slack matrix i,j≤n; pad to order r. Their trace pairings equal s(x_i,y_j).

Define G_n=Σ_{i≤n}2^(−i) A_i^(n). Its support U_n contains the supports of all A_i^(n) since each weight is positive. G_n is nonzero because the constant slack column has entries one. Compress all matrices to U_n, where G_n is strictly positive definite, and perform the congruence changes

A'_i=G_n^(−1/2) A_i^(n) G_n^(−1/2),
B'_j=G_n^(1/2) B_j^(n) G_n^(1/2).

After compression these preserve all trace pairings. They satisfy 0≤A'_i≤2^i I and

Tr B'_j=Σ_{i≤n}2^(−i)s(x_i,y_j)≤M,

where M is the finite supremum of s on K1×K1°. Embed U_n isometrically into a fixed C^r and pad the factors on the complement by zero. Thus each fixed-index A'_i ranges in a compact bounded PSD set, and every B'_j ranges in another such set with uniform trace bound. A diagonal subsequence as n→∞ produces PSD factors A_i,B_j of order r for the whole countable dense matrix, with exactly all trace identities.

A second elementary normalization is needed to extend from dense preparations, since 2^i is not a uniform bound. Let U be the span of the ranges of all B_j. It is nonzero (the constant column); finitely many indices F suffice to span U. Compress the A_i to U (pairings unchanged) and regard all B_j on U. The matrix B_*=Σ_{j∈F}B_j is strictly positive definite on U, with smallest eigenvalue δ>0. Hence

Tr A_i ≤ δ^(−1) Tr(A_i B_*) = δ^(−1) Σ_{j∈F} s(x_i,y_j) ≤ |F|M/δ.

For any x∈K0, choose a sequence from the dense x_i converging to x. Compactness of the now uniformly bounded A_i gives a convergent subsequence, with PSD limit A_x satisfying Tr(A_x B_j)=s(x,y_j) for every fixed j simultaneously. This requires neither measurability nor continuity of the choices x↦A_x.

Put r'=dim U≤r and consider the affine set

L'={(x,Y)∈R^m×H_{r'}: Tr(Y B_j)=1−<x,y_j> for every j}.

Its countably many real linear affine equations define an ordinary finite-dimensional affine subspace, equivalently a finite system, since it is consistent and the space of affine constraints has finite dimension. Let P be the set of x whose fiber in L' contains Y≥0. Every x∈K0 has such a fiber. Conversely trace pairings of PSD matrices are nonnegative, so x satisfies <x,y_j>≤1 on the dense outer-polar list; by continuity and the bipolar theorem x∈K1. Further for every feasible (x,Y), the same B_* estimate gives Tr Y≤|F|M/δ since now x∈K1. Therefore the whole feasible set of pairs is compact (closed, x in compact K1, bounded PSD Y); P is compact convex.

Since the y_j include m independent vectors, their equations solve uniquely for x as an affine function π(Y). Hence L' is the graph of π on an affine subspace L⊆H_{r'}. Thus P=π(L∩H_{r'}^+) is a compact intermediate lift of order r'≤r. If linear rather than affine maps are desired, the constant equation Tr(Y B_1)=1 permits replacing constants in π by multiples of Tr(Y B_1), giving the same lift without an extra order. This completes the nontrivial finite-to-global step even when the finite slack factorizations are entirely incompatible at first.

## 5. Reverse inequality from an intermediate lift

Suppose K0⊆P⊆K1 and P=π(L∩H_r^+). Because K0 has interior, so does P, and the origin lies in its interior. If the lift is not proper (no feasible positive definite matrix), choose a feasible point of maximal rank. The range of every other feasible PSD point lies in that point's range: otherwise their midpoint is feasible and the range of the sum of PSD matrices is the sum of their ranges, giving strictly higher rank. Compress all feasible points and the affine subspace to this face. The resulting lift has order r'≤r and includes a strictly positive definite feasible point.

The general cone lift theorem of Gouveia–Parrilo–Thomas now supplies a PSD factorization of the slack operator of P. It applies to the finite-dimensional real vector space of complex Hermitian matrices with trace pairing, whose positive cone is self-dual; all properness and convex-body assumptions were just checked. The factorization exists on P×P°, including interior points by their Remark 2.3. (Alternatively optimize each affine support functional over the proper PSD lift and apply strong SDP duality; the slack for an attained supporting hyperplane has zero optimal residual. Extend interior dual vectors by convexity.) Since every affine nonzero e_j≥0 on K1 is nonnegative on P and e_j(0)>0, write e_j=e_j(0)(1−<x,y_j>) with y_j∈P°. Identically zero effects receive zero matrices. Therefore any finite table of preparations in K0 and measurement on K1 has PSD rank ≤r', by the slack factorization and scaling of its effect factors. The finite normalization in §3 gives actual states and one POVM of that order. Thus D_q≤lift size(P). Combined with §4, the exact equality follows for finite values and jointly infinite values.

For K0=K1 only P=K is possible, proving the stated exact state-space result. The real variant uses the same argument throughout with symmetric matrices. Finite complex lift size is equivalent to finite real lift size: a Hermitian matrix Y=A+iB corresponds to the real block matrix [[A,−B],[B,A]], PSD iff Y is PSD, with defining block constraints linear. Its order is doubled. Conversely a real symmetric lift is a Hermitian lift by adding linear equations making the imaginary entries zero. No equality of real and complex minimal orders is asserted. The usual real spectrahedral shadow definition using a projected LMI agrees with the affine-slice convention for compact full-dimensional bodies: any kernel of the matrix parameterization must be invisible under projection, since otherwise there is a feasible line mapping to an unbounded line. Thus the projection factors through the affine matrix image.

## 6. Consequences and limitations

All compact convex bodies that are not semialgebraic have infinite D_q under unrestricted effects, by Tarski–Seidenberg. Even some compact convex semialgebraic bodies have infinite D_q by Scheiderer's prior nonrepresentability theorem (*Spectrahedral shadows*, SIAM J. Appl. Algebra Geom. 2 (2018), 26–44, arXiv:1612.07048); no novelty is claimed for these nonrepresentability examples. Conversely every spectrahedral shadow has finite D_q. The identity probability table and the canonical quantum-state-space lift give D_q(Q_d)=d, the source-known quantum case. The result is about exact finite tables with per-table encodings and no common-context or shared-randomness constraint; it is not a theorem about operational equivalence, quantum channels, Bell nonlocality, or physical experiments. It gives a simultaneous linear lift witnessing the entire state/effect slack relation, but not a unique or affine choice of lifting preparation matrices.

The classical nested lift result in the already-public December 25 work uses polytope extension complexity, and therefore finite classical dimension for all tables with K0=K1 iff the state space is a polytope. Together with the present exact quantum synthesis, the separation is geometric: quantum finite but classical infinite for nonpolyhedral spectrahedral shadows. This is a prior-aware structural corollary, not a new proof of the source's disproved classical-dimensional conjecture. We request independent exact mathematical and additional direct archive review before any release; no separate named conjecture resolution count.


**Affine projection clarification:** if using the linear-projection convention in the cone-lift theorem, a proper compressed affine slice cannot contain zero with a full-dimensional compact projected image (otherwise the feasible cone gives unbounded image unless constant). A linear functional equal to one on that slice absorbs the constant shift in the affine projection, without increasing matrix order.
