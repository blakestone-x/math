# Exact intrinsic sign-set classification for arbitrary real nonunitary Markov symmetries

Two independent mathematical/source audits passed; external review and historical priority remain provisional. Follows the separate explicit eight-state realizability/obstruction note for Sá–Ribeiro–Prosen–Bernard, *Symmetry classes of classical stochastic processes*, J. Stat. Phys. 192, 41 (2025), DOI 10.1007/s10955-025-03423-y, https://arxiv.org/html/2406.17955v2, §2 Eqs. (7)–(14), Table 1 and §6. The source permits arbitrary **real invertible** implementers, not required to be orthogonal. As demonstrated there, mutually exclusive symmetry classes are not valid in this setting. Here we replace them with the complete **set of feasible signs** attached to a real matrix, both for individual implementers and for compatible triples. The classification is at the level of existence, not simultaneous canonical forms up to isomorphism of chosen symmetry structures. No Markov positivity assumption is used, so it applies to every shifted generator A=L−tr(L)I/n in particular.

## 1. Statement

Let A be any real n×n matrix, viewed over C for its ordinary Jordan form. Let m_{lambda,k} be the multiplicity of size-k Jordan blocks at eigenvalue lambda (not total algebraic multiplicity). Reality means m_{lambda,k}=m_{bar lambda,k}. Write (P) for the sign-pairing condition

     m_{lambda,k}=m_{−lambda,k} for every lambda and k.   (P)

An individual sign of R_+ is admissible if there exists a real invertible R_+ with R_+ A^T R_+^{-1}=A and R_+^T=e R_+ (e=±1). Similarly an R_- sign f=±1 requires R_- A^T R_-^{-1}=−A and R_-^T=f R_-. An S sign s=±1 requires S A S^{-1}=−A and S²=s I. The individual criteria are:

* R_+, e=+: always. R_+, e=−: iff every m_{lambda,k} is even.
* R_-, f: iff (P) holds and for every k with f(−1)^{k−1}=−1, m_{0,k} is even.
* S, s=+: iff (P) holds. S, s=−: iff (P) holds and every m_{lambda,k} is even for lambda=0 or lambda nonzero purely imaginary.

For a **compatible triple** (e,f,s) of the source, additionally require S=R_+ R_-^{-T}, and the compatibility equation R_+ R_-^{-T}=(efs) R_- R_+^{-T}. Then the following conditions are necessary and sufficient:

(i) (P) holds.

(ii) If e=−, every m_{lambda,k} is even.

(iii) If s=−, for every nonzero purely imaginary lambda and k, m_{lambda,k} is even.

(iv) For each size k at lambda=0, put m=m_{0,k} and chi=efs(−1)^{k−1}. In addition to (ii), the following apply:
  - s=+, chi=+: no additional restriction.
  - s=+, chi=−: m even.
  - s=−, chi=+: m even.
  - s=−, chi=−: m even; if e=−, stronger 4 divides m.

Zero multiplicities count as even and divisible by four. There are no other conditions. In particular at nonzero real eigenvalues and non-purely-imaginary complex eigenvalues, only pairing (P) and the e=− even-block condition are required.

This determines every individual and every compatible normalized sign choice from the ordinary complex Jordan type, including defective eigenvalues, zero and imaginary eigenvalues. Having two individual signs available does not imply their simultaneous compatibility. The eight-state counterexample in the parent has no zero or pure-imaginary eigenvalues, all multiplicities 2 and (P), so all eight compatible triples follow immediately from this theorem.

## 2. Bilinear reformulation and a primitive quotient identity

A bilinear form is represented by H, with B(u,v)=u^T H v; its sign is e if H^T=eH. It is not assumed positive definite. We use complex bilinear extension (ordinary transpose, **not** a sesquilinear Hermitian form). The individual R_+ problem is equivalent to A being selfadjoint for some nondegenerate form of transpose sign e, by H=R_+^{-1}. The R_- problem is equivalent to skew-adjointness for a nondegenerate form of sign f, by H=R_-^{-1}.

For triples, set H=R_+^{-1} and kappa=efs. Equivalently find invertible H,S with

    H^T=eH,  A^T H=H A,
    S A=−A S,  S²=s I,   S^T H S=kappa H.            (2)

Indeed S=R_+ R_-^{-T} gives H S=R_-^{-T} of transpose sign f; consequently S^T H=ef H S and S^T H S=efs H. Conversely given (2), define R_+=H^{-1}, R_-=(H S)^{-T}. The equation (H S)^T=f H S follows from (2), so R_- also has sign f. Since (H S) A=−A^T(H S), R_- A^T R_-^{-1}=−A. The positive transpose relation is immediate. The derived S is as desired; compatibility follows because R_- R_+^{-T}=ef S^{-1}=efs S, so the appropriate epsilon is kappa. All equalities are over R.

For nilpotent N and a nondegenerate form B with N adjoint sign delta∈{±1} (i.e. B(Nu,v)=delta B(u,Nv)), define K_j=ker N^j, K_0=0, and the primitive quotient

    V_k=K_k / (K_{k−1}+N K_{k+1}),  dim V_k=m_{0,k}(N).

The dimension identity follows chain by chain: a Jordan block of size smaller than k contributes no quotient; a block of size exactly k leaves one dimension; a longer block contributes none because N K_{k+1} fills K_k on it. The induced form

    B_k([u],[v])=B(u,N^{k−1}v)

is well-defined, nondegenerate and has transpose sign e delta^{k−1} if B sign e. Indeed the numerator annihilates K_{k−1} in either slot by moving powers of N across B; for Nw with w∈K_{k+1}, moving N across gives N^k on the other argument and zero. Signs follow by transposition and moving k−1 powers. For nondegeneracy: if u∈K_k is orthogonal in this expression to K_k, then N^{k−1}u belongs to the annihilator of K_k for B, which equals im N^k because B is nondegenerate and N adjoint to delta N. Write N^{k−1}u=N^k w. Multiplying by N gives N^{k+1}w=N^k u=0, so w∈K_{k+1} and u−Nw∈K_{k−1}. This is exactly the proposed radical. The argument holds over R or C.

If N is selfadjoint and S anticommutes with N and obeys (2) on this generalized eigenspace, S descends to T on V_k with T²=s I and

    B_k(Tu,Tv)=kappa (−1)^{k−1} B_k(u,v).             (3)

This follows by moving S past N^{k−1}. Similarly, when an antilinear map anticommutes with N it descends to the quotient, preserving its antilinearity and square. These elementary quotients ensure necessity applies to each Jordan size separately, even for mixtures of sizes.

## 3. Necessity

Complexify. For selfadjoint A and nondegenerate B, distinct generalized eigenspaces are B-orthogonal: a spectral projection onto one generalized eigenspace is a polynomial in A and hence selfadjoint for B; it is identity there and zero on the others. Thus each restriction B_lambda is nondegenerate. On it N=A−lambda I is selfadjoint. If B is skew, every form B_k from §2 is skew and nondegenerate, so dimension m_{lambda,k} must be even. This proves the R_+ necessity and item (ii).

For skew-adjoint A, B pairs E_lambda only with E_{−lambda}. Indeed for the polynomial spectral projector p_lambda(A), its adjoint p_lambda(−A) selects E_{−lambda}. Nondegeneracy ensures the pairings are perfect, and the adjoint relation between the nilpotent parts N on E_lambda and E_{−lambda} is negative transpose, so their Jordan sizes and multiplicities match. At lambda=0 the restriction is nondegenerate, with delta=−1 in §2; the induced form has sign f(−1)^{k−1}. It needs even dimension when that sign is negative. This proves R_- necessity.

For S, anticommutation implies S invertibly maps every generalized eigenspace E_lambda onto E_{−lambda}, with the nilpotent endomorphisms intertwined up to sign. This is (P). At lambda=0 and s=−, S descends to each real primitive quotient V_k (the quotient definition uses only N) with square −I, hence even dimension. At nonzero purely imaginary lambda, complex conjugation C sends E_{−lambda} back to E_lambda. The antilinear map C S on E_lambda anticommutes with N and squares to s I, because original S is real. It descends to the complex primitive quotient of dimension m_{lambda,k}. If s=−, write T(v)=M bar v; M bar M=−I entails |det M|²=(−1)^m, so m must be even. For non-pure-imaginary nonzero eigenvalues there is no corresponding within-eigenspace square obstruction. These are the stated S necessary conditions and triple items (i),(iii).

Finally for a compatible triple, apply (3) at lambda=0. We get a nondegenerate real bilinear form B0 of sign e on an m-dimensional real vector space and an invertible T with T²=s I and B0(Tu,Tv)=chi B0(u,v). If s=+, chi=−, its ±1 eigenspaces are each totally isotropic, since B0(Tu,Tv)=B0(u,v) for u,v in the same eigenspace. Nondegeneracy then forces equal dimensions of the two eigenspaces; hence m even. If s=−, T is a real complex structure so m even. In the extra case e=−, chi=−, complexify and use T eigenspaces +i and −i. The cross pairing vanishes since those eigenvalues multiply to +1 whereas B0 changes sign. Both eigenspaces inherit nondegenerate alternating forms, so m/2 even. Thus 4 divides m. This proves all additional necessity and no appeal to a positive form is made.

## 4. Explicit compatible-triple construction for every allowed Jordan type

We work in a complex Jordan basis chosen so that chains at conjugate eigenvalues are conjugates of each other, and zero/real eigenvalues have real chains. Construct H and S on this basis, commuting with the natural conjugation (for H, meaning the bilinear form takes conjugate values on conjugate vectors). They then descend to real matrices on the original real space. We use the following k×k matrices, with N_k the standard nilpotent superdiagonal Jordan block:

 E=reverse identity (ones on antidiagonal), D=diag(1,−1,1,...,(−1)^{k−1}).
 E^T=E, E²=D²=I, N_k^T E=E N_k, D N_k=−N_k D,
 D^T E D=(−1)^{k−1}E.

Group blocks of a fixed size k and eigenvalue lambda with multiplicity m, arranging order as chain position times multiplicity. The nilpotent part is N_k⊗I_m. The standard multiplicity form F is I_m if e=+, and the direct sum of copies of J=[[0,1],[-1,0]] if e=−, valid due to the even multiplicity condition.

### A. Nonzero real paired eigenvalues, or nonreal eigenvalue quartets

Choose lambda not zero or purely imaginary, and group it with −lambda (real pair or a pair in a nonreal quartet). Let H on E_lambda be E⊗F and on E_{−lambda} be kappa (−1)^{k−1}(E⊗F), with zero cross pairing. Set S from E_lambda to E_{−lambda} equal to D⊗I, and back equal to s(D⊗I). Then S anticommutes with A, and its square is s I. The form is nondegenerate, sign e, and A selfadjoint. On either part, conjugating H by S multiplies it by kappa, since D^T E D has sign (−1)^{k−1}, and s²=1. In a complex quartet do the same on the conjugate pair using identical real coefficients. This makes the construction compatible with conjugation. No additional multiplicity restriction is needed here.

### B. Nonzero purely imaginary eigenvalue pair

Here lambda=ib, b>0, and −lambda=bar lambda. Use the same E,D as before. Take T=I_m if s=+, or T equal to the direct sum of J's if s=−; the latter is allowed by condition (iii). T has real entries, T²=s I and T^T F T=F (in the skew case use exactly the same block ordering for F and nontrivial T).

Choose w∈{1,i} such that bar w/w=kappa (−1)^{k−1}. Put H on E_lambda equal to w E⊗F, and on E_{bar lambda} its complex conjugate, with zero cross pairing. Let S from either space to the other have the same real coefficient matrix D⊗T in conjugate chain bases. Thus S is real on the real space, its square is s I, and it anticommutes with A. For u,v in E_lambda, B(Su,Sv) uses the conjugate block, so equals (bar w/w)(−1)^{k−1} B(u,v)=kappa B(u,v); the same follows on the conjugate space. Cross terms are zero. All other required identities are as in part A.

### C. Zero eigenvalue: explicit real multiplicity forms and (anti-)isometries

For each size k and multiplicity m, let chi=kappa (−1)^{k−1}. Find a nondegenerate real m×m form F of sign e and matrix T with T²=s I and T^T F T=chi F. The cases below are exhaustive under (ii),(iv).

- s=+, chi=+: take T=I, F=I for e=+, or standard alternating J direct sum for e=−.
- s=+, chi=−: write m=2r, T=diag(I_r,−I_r), F=[[0,I_r],[e I_r,0]].
- s=−, chi=+: write m=2r, T=J⊗I_r; take F=I_m if e=+, or F=T if e=−.
- s=−, chi=−: write m=2r, T=J⊗I_r, and Z=diag(1,−1). If e=+, take F=Z⊗I_r. If e=−, r is even by (iv); take F=Z⊗J_r, where J_r is the standard invertible alternating form of size r (direct sum of J). Since J^T Z J=−Z, the required sign is obtained.

Each displayed pair satisfies the stated identities by multiplication. Set H=E⊗F and S=D⊗T on the m copies of size k. H is nondegenerate of sign e, A's nilpotent part is H-selfadjoint, and S anticommutes with it and squares to s. Further S^T H S=(−1)^{k−1}chi H=kappa H. Taking direct sums over all sizes and eigenvalue groups yields (2) with real compatible data, hence the required R_+,R_- from §2. This proves full sufficiency of the triple test.

## 5. Individual sufficiency and exact relation to prior canonical results

For completeness derive the individual constructions without assuming compatibility with other signs.

R_+ with specified sign e: use H=E⊗F on each complex generalized eigenvalue/size group, where F is I or standard alternating according to e. For nonreal eigenvalues use identical real coefficients on conjugate Jordan bases, so H is real on the real space. This proves sufficiency. Positive sign is the classical Taussky–Zassenhaus symmetric transpose theorem; the skew case belongs to classical skew-Hamiltonian canonical theory.

S²=s with S A=−A S: for each nonzero real pair or non-pure-imaginary complex quartet, map λ blocks to −λ via D⊗I and back via sD⊗I, use conjugate maps on conjugate chains. For pure imaginary pairs use D⊗T in both directions with real T=I when s=+ or J direct sums when s=−. At zero use D⊗T on each size group with the same choices (possible by even m when s=−). This gives the full individual S criterion. The s=− condition is exactly the known Jordan form theorem of Joven–Paras (2019), cited below, derived here to integrate the compatibility analysis.

For R_- with sign f, want nondegenerate H^T=f H, A^T H=−H A. Put G=E D; then G^T=(−1)^{k−1}G and N_k^T G=−G N_k. When lambda=0, use G⊗F0 where F0 is symmetric identity if f(−1)^{k−1}=+, or standard alternating if that sign is negative (even multiplicity by condition). This makes the full form sign f and the nilpotent skew-adjoint.

For a nonzero pair lambda,−lambda, the only nonzero form blocks pair the two spaces. Set H_{lambda,−lambda}=G⊗I_m and H_{−lambda,lambda}=f H_{lambda,−lambda}^T, with diagonal blocks zero. This is nondegenerate of sign f and skew-adjointness follows since eigenvalues cancel and G negatively intertwines the nilpotent transposes. For nonreal non-pure-imaginary quartets use conjugate blocks on conjugate chains; our coefficients are real. For purely imaginary pairs lambda=ib,−lambda=bar lambda, require conjugation consistency as well: choose w∈{1,i} so that bar w/w=f(−1)^{k−1}; take H_{lambda,bar lambda}=w G⊗I_m and H_{bar lambda,lambda}=f H_{lambda,bar lambda}^T, which equals its complex conjugate by the w choice. This yields an actual real form. All forms are nondegenerate, and R_-=H^{-1} works. No extra multiplicity condition for pure imaginary eigenvalues in this single-sign problem. This sufficiency and the necessity in §3 are consistent with classical symmetric/skew-adjoint and Hamiltonian Jordan forms.

## 6. Consequences for the source's "classes" and scope

The relevant invariant under general real similarity is the entire sign availability set above. It cannot be collapsed intrinsically into fifteen mutually exclusive classes with exactly one sign for each implementation type, even among unitary-irreducible Markov matrices (parent explicit counterexample). In particular every A has symmetric R_+. The sum of available signatures is distinct from a classification of fixed chosen symmetry structures (there may be further form-signature invariants when those structures themselves are part of the data). The theorem also does not assert that every abstract Jordan form can occur as the shift of a Markov generator. It evaluates the feasible symmetries for any given real generator, regardless of positivity and regardless of whether it is a single block.

For graph-irreducible Markov chains, stationary eigenvalue 0 is simple so shifted A has an eigenvalue of multiplicity one, excluding skew R_+ by the above criterion. For general nonnegative-rate generators with multiple closed communicating classes the skew sign may occur. The paper's unitary irreducibility condition and graph irreducibility must not be confused. The 8-state generator parent attains all eight triples under unitary irreducibility but is graph reducible. No application to physical implementable probability-preserving symmetry maps is claimed.

Example illustrating that individual operators are not always compatible with normalized triple choices: A=nilpotent J_1(0)⊕J_2(0). Both + and − chain parities have odd multiplicity, so item (iv) rules out every triple (e=− already impossible and s=− impossible by odd zero sizes; for e=s=+ either f creates a negative chi at one size). Yet R_+ symmetric and S²+ individually exist. This is an arbitrary real-matrix example, not claimed Markov (a centered Markov generator cannot have nontrivial nilpotent A with spectrum only 0 if L has zero trace and nonnegative rates). It illustrates why separate individual conditions cannot replace the compatibility test.

## 7. Prior scope

This source-related theorem uses familiar Jordan-chain bilinear algebra; do not claim historical novelty of individual results. In particular:
- Olga Taussky and Hans Zassenhaus, *On the similarity transformation between a matrix and its transpose*, Pacific J. Math. 9(3), 893–896 (1959), Thm1 DOI 10.2140/pjm.1959.9.893 directly provides R_+ symmetric for every real matrix.
- P. Lancaster and L. Rodman, *Canonical forms for symmetric/skew-symmetric real matrix pairs under strict equivalence and congruence*, Linear Algebra Appl. 406 (2005), 1–76; DOI 10.1016/j.laa.2005.03.035. Direct full primary article https://www.sciencedirect.com/science/article/pii/S0024379505001874 Sections 9,16,17 gives classical real selfadjoint/skew-adjoint canonical forms. It encompasses the relevant single-form/individual R signs through their equivalences.
- Jesus Paolo E. Joven and Agnes T. Paras, *chi_S-skew symmetric and chi_S-orthogonal matrices*, Matimyas Matematika 42(2) (2019), 21–28, Theorem3.1; https://mathsociety.ph/matimyas/images/vol42/JovenMatimyas2.pdf . This exactly classifies the individual real skew-involution (S²=−I) case. We give a direct proof only to make the joint test self-contained.
- C. Mehl, V. Mehrmann and H. Xu, *Canonical forms for doubly structured matrices and pencils*, Electronic J. Linear Algebra 7 (2000), 112–151, provides neighboring theory of simultaneous inner-product structures, with Hermitian/skew-Hermitian forms in their formulation. Their more broadly related survey and Lancaster–Rodman references point to substantial earlier structured matrix theory. No general canonical-form novelty is asserted here. The claimed source-specific contribution is the complete simultaneous **existence test for the exact normalized real GL signs in Eqs. (7)–(14)**, including defective zero-block four-divisibility and purely imaginary conditions, and its use to replace an invalid exclusive classification. Whether existing doubly-structured canonical literature directly implies some/all of the triple criteria is a priority question; mathematical conclusions remain valid even if so.
- Source and prior gate for exact problem already documented in parent: direct arXiv v2, current repo ID no match, WRS ID none and broad Markov-specific unrelated two matches, Diderot broad none, TruReturing prior on separate steady-state-block conjecture credited. Additional ordinary scholarly searches found the above classical canonical papers, not the exact normalized triple sign test; historical priority provisional. No claim of resolving the unrelated steady-state-block question or unitary classification question.



[Energy Jordan audit](Audit-Jordan-Energy.md) · [Hypercube audit](Audit-Hypercube.md).
