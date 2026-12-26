# Yang numerical invariants for all finite-codimension bidisk submodules: exact rational law and finite polynomiality criterion

**Review status:** Independent internal mathematical audits passed; original frozen source SHA256 `6439730b969ce0cce9bc4c19488694ceb71e336a15ad820da90ab75b68418e84`. No external review or settled priority.
Internally audited mathematical theorem, 26 December 2026; specialist priority provisional. Companion to Yang monotonicity counterexample and homogeneous polynomiality classification. Source R. Yang, Operator theory in the Hardy space over the bidisk III, JFA186 (2001)521–545 DOI10.1006/jfan.2001.3799 p537, asks when the generating function of the higher numerical invariants is a polynomial. Here no homogeneity is assumed, but finite codimension is required; the answer is an explicit finite-dimensional matrix criterion, with exact rational generating function for all such modules and a degree bound. It does not claim a geometric zero-set-only criterion or answer for all infinite-codimension nonhomogeneous submodules. Prior source Zu–Lu arXiv2502.18958 Remark4.1, Liu–Lu–Zu arXiv2608.13275, Liu–Lu–Yang arXiv2609.36516, and Guo–Yang finite-rank core operator results are credited. Direct conventional source higher-invariant/polynomiality/finite-codimension searches found no exact matrix law of this kind; specialist priority provisional.

## Theorem
Let H=H²(D²), M a closed invariant subspace under coordinate multipliers U=M_z and V=M_w, with finite positive codimension D. Put N=M⊥, Q=P_N, and let Z=Q U|_N, W=Q V|_N be D×D compressed shifts; N invariant under U*,V*. Put
D_z=(I−Z*Z)^{1/2}, D_w=(I−W*W)^{1/2},
and define the complex linear endomorphism L on D×D matrices by L(X)=W X Z*. Let O(X)=D_w X D_z. For every n≥0, Yang's invariants
Σ_k=Σ_{i,j}|⟨w^k e_i,z^k f_j⟩|²,
where e_i,f_j orthonormal bases of E=M⊖zM and F=M⊖wM, are finite and satisfy
Σ_{n+1}=||O(L^n(I))||_{HS}² = ||D_w W^n (Z*)^n D_z||_{HS}²,       (1)
Σ_0=1+Σ_1.                                                       (2)

The full generating function p_M(t)=Σ_{k≥0}Σ_k t^k is rational and analytic on a disk of radius strictly larger than one. In particular the higher coefficients decay exponentially (with module-dependent constants).

Exact polynomiality characterization: p_M is a polynomial if and only if the D² matrices
O(L^n(I))=0,   D≤n≤D+D²−1,                                      (3)
all vanish. If polynomial, its degree is at most D. Thus arbitrary finite-codimension modules, including nonhomogeneous ones, admit a finite test with a provable cutoff from codimension only. No exact arithmetic algorithm for arbitrary noncomputably specified operators is asserted; the criterion is finite algebraic matrix operations when the compressed shifts are given. One may equivalently test vanishing of the corresponding nonnegative invariants in (3). If at least one of Z,W is nilpotent, polynomiality follows immediately, with the degree bound at most its nilpotency index. The converse nilpotency-only assertion is not claimed. In codimension zero M=H, p_M=1.

All statements also apply to isometric module copies of a finite-codimension submodule, for example multiplication by an arbitrary inner function on the bidisk, because its Hilbert isometry intertwines U,V and preserves both wandering spaces.

## 1. Exact reduction to compressed shifts
The adjoints U*,V* leave N invariant by M invariance, and Z*=U*|_N,W*=V*|_N. The original coordinate isometries doubly commute, U*V=VU*. Their compressed shifts commute as well, because for any x∈N, Q U(I−Q)Vx=0 by U M⊂M, and similarly with U,V exchanged. They are contractions, so both positive square roots in the theorem well-defined.

Define A:E→N by A e=U*e, B:F→N by B f=V*f. These maps indeed land in N because e⊥U M means U*e⊥M, and analogous for f. Their adjoints are A*=P_E U|_N and B*=P_F V|_N. On H,
P_E=P_M−U P_M U*=(I−UU*)+U Q U*−Q,
since U M is a closed subspace of M, and P_F=(I−VV*)+V Q V*−Q. Hence
AA*=U*P_E U|_N=I_N−U*Q U|_N=I−Z*Z=D_z²,
BB*=I−W*W=D_w².                                                  (4)
For k≥1, U^{*k}e=(Z*)^{k−1} A e and V^{*k}f=(W*)^{k−1} B f. Double commutation in ambient H gives
⟨V^k e,U^k f⟩=⟨U^{*k}e,V^{*k}f⟩,
independent of convention for linear slot as equality by adjoints and commuting V^k with U^{*k}. Thus the shifted inner-product operator from E to F is B* W^{k−1}(Z*)^{k−1} A. It factors through finite-dimensional N, so HS and its squared HS norm is Σ_k. Using (4) and finite-dimensional trace cyclicity,
||B* X A||_{HS}²=Tr_N[(BB*) X(AA*)X*]
=||D_w X D_z||_{HS}².
Set X=W^{k−1}(Z*)^{k−1}=L^{k−1}(I), proving (1). No commuting assumption between W and Z* used; the ordered left/right action handles the product.

## 2. Zeroth invariant exact
Since P_E P_F=(I−UU*)(I−VV*) plus finite-rank differences, P_E P_F finite rank and Σ_0=Tr(P_E P_F) finite; trace of product of orthogonal projections equals squared HS norm, equivalently sum of squared basis overlaps. Let P_0z=I−UU*, P_0w=I−VV*. Their product projects onto constants, trace1. Expand preceding expressions for P_E,P_F. Cross linear terms vanish in trace because P_0z commutes with V and V*P_0z V=P_0z; thus Tr[P_0z(VQV*−Q)]=0, and similarly Tr[(UQU*−Q)P_0w]=0. The remaining correction is
Tr[(UQU*−Q)(VQV*−Q)]
=||Q U* V|_N||_{HS}² −||Q U|_N||_{HS}²−||Q V|_N||_{HS}²+D
=||W Z*||_{HS}²−||Z||_{HS}²−||W||_{HS}²+D
=Tr_N[(I−W*W)(I−Z*Z)].
The middle equality uses U*V=VU* and U*N⊂N; the last cycles the trace ||WZ*||²=Tr Z*Z W*W. By (1) at n=0 this is Σ_1. Equation (2) follows. This well-known index identity for these modules is recovered, not a novelty claim.

## 3. Exact rational function
N finite-dimensional and U*,V* strongly stable on the full Hardy space (backward shifts discard all eventually fixed finite polynomial coefficients, and norms contract; approximate by polynomials). Their restrictions therefore strongly stable, implying every eigenvalue of Z*,W* has modulus strictly less than one: an eigenvector with modulus≥1 contradicts convergence of its powers. Hence spectral radii of Z,W strictly less than one. By Jordan form, for any θ strictly between max(r(Z),r(W)) and one, powers ||Z^n||,||W^n||≤Cθ^n. Formula (1) gives Σ_{n+1}≤C'θ^{4n}, exponential. 

For explicit rationality use the finite complex vector space K=Mat_D(C) with HS inner product, its conjugate vector space Kbar, and the linear functional ℓ on K⊗Kbar defined by ℓ(X⊗Ybar)=⟨O(X),O(Y)⟩_{HS}, taking HS inner product linear in first slot. Well-defined complex linear on tensor since second conjugate space. Put T=L⊗Lbar and v=I⊗Ibar. Formula (1) says Σ_{n+1}=ℓ(T^n v). Thus
p_M(t)=1+Σ_1+t ℓ((I_K⊗Kbar−t T)^{-1} v).                       (5)
Interpret I_K⊗Kbar in this expression as the identity endomorphism on K⊗Kbar. For |t| small geometric series gives equality; the matrix resolvent is rational (dimension D^4) and agrees on analytic domain. Since |eig L|≤r(W)r(Z)<1 by power estimates or tensor spectrum, all poles of resolvent outside unit closed disk; cancellations possible. This describes full coefficients from the finite matrices, not just the zero/nonzero pattern.

## 4. Sharp finite cutoff test
Decompose N into generalized zero-eigenspace and generalized nonzero-eigenspace separately for W and for Z*. Let P_W^0,P_W^+ and P_Z^0,P_Z^+ denote their complementary spectral projections (not necessarily orthogonal) commuting with the corresponding matrices. Both zero restrictions nilpotent of index≤D. On K decompose into four invariant subspaces of matrices P_W^i X P_Z^j, i,j∈{0,+}, using sum of projections on each side. For n≥D, L^n annihilates every component except (+,+), because W^n P_W^0=0 and P_Z^0(Z*)^n=0. On (+,+), L is invertible by inverse left multiplication by W restricted to its nonzero spectral space and inverse right multiplication by Z* on its nonzero spectral space. This is well-defined even though the spectral projections are nonorthogonal; interpret matrices as maps between the right and left generalized subspaces, extended by zero on the complementary right subspace.

Let I_+=P_W^+ I P_Z^+. Then for all n≥D, O(L^n(I))=O(L_+^n(I_+)). Suppose eventual vanishing, i.e. p_M polynomial by (1). On (+,+) the matrix L_+ invertible if this subspace nonzero. Its characteristic polynomial has nonzero constant coefficient; Cayley–Hamilton therefore gives a linear recurrence for Y_n=O(L_+^n I_+) admitting backward as well as forward solution. If Y_n vanishes for all large n, repeatedly solving backward forces Y_n=0 for all n≥0 in this subspace. (If (+,+) zero this is immediate.) In particular O(L^n I)=0 for every n≥D. Conversely, if (3) holds, Cayley–Hamilton on all K (dimension D²) gives a forward linear recurrence of order D² for O(L^n I); any D² consecutive zero matrices force all later values zero. Thus (3) implies polynomiality, and eventual polynomiality implies all coefficients with k≥D+1 vanish, degree≤D as asserted. This is stronger than a generic D² degree bound because the nilpotent index of the left/right action at eigenvalue zero is at most D. This degree bound is only an upper bound, no claim generally sharp in D.

Optional equivalent spectral observability criterion: O(L_+^j I_+)=0 for j=0,...,dim K_{++}−1 (with empty condition if dimension0), since forward Cayley–Hamilton and backward invertibility equate eventual vanishing with all nonnegative powers of the surviving component. Thus one can test directly via nonzero spectral projections if known. No aspect requires homogeneity. M=H case direct pure-power wandering basis gives Σ0=1 and all higher zero; inner multiplication module isometry preserves all terms exactly.

This finite-codimension theorem is one coherent extension of the Yang polynomiality question. It does not give a simple geometric classification in terms of a finite zero set alone and does not claim necessity of one compressed shift nilpotent. For infinite codimension or arbitrary nonhomogeneous M outside the isometric-copy class, full polynomiality characterization remains open.