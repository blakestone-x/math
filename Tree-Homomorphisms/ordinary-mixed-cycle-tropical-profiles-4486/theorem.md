# Complete ordinary mixed even/odd cycle homomorphism-NUMBER tropical profile
Dec 22. [Affirmative resolution of BRRW Problem 6](../BRRW-Problem-6-mixed-cycle-inequality-4488/theorem.md), arXiv:2506.12151v2. Theorem extending ordinary Blekherman–Raymond even-only and odd-only cycle number profiles (arXiv:2108.06377v2 Theorems2.15,2.16) to arbitrary MIXED lengths. Key novel mixed cycle interpolation follows from proved Erdős–Simonovits odd walk inequality. This is ordinary nonnegative finite SIMPLE graph homomorphism NUMBER profile, not signed/PSD and not density profile. Explicitly excludes singleton vertex count coordinate; adding it can impose further constraints (e.g. sparse high-girth regular hosts), so do not infer density result.

## Theorem
Let L finite nonempty set of lengths k>=2 (C_2=K_2 for finite simple host numbers); E even lengths, O odd. For finite simple host X define S_k=hom(C_k,X)=tr(A_X^k) (including S_2=2|E(X)|). Number tropical profile is closed log-limit set of (log_R S_k)_k with all counts nonzero, R→infinity. Then it equals the polynomial-size rational LP projection: require x_k>=0 and, for each k, affine line a_k+b_k l with a_k,b_k>=0 satisfying equality at own coordinate x_k=a_k+b_k k and
 - if k even: a_k+b_k e<=x_e for every e in E;
 - if k odd: a_k+b_k e<=x_e for all e in E, and a_k+b_k ℓ<=x_ℓ for every odd ℓ>=k in O.
This is a compact full mixed profile, with O(|L|²) inequalities. Hence all pure binomial inequalities among arbitrary finite mixtures of ordinary odd/even cycle homomorphism numbers are decidable in polynomial time: positive-coordinate LP implication together with the elementary [zero-support guard](zero-support-guard.md), which covers all finite hosts. No claim about vertex count/density or arbitrary polynomial inequalities.

## 1. Crucial mixed interpolation inequality
For every finite simple host X, even e>=2, and odd ℓ>k>e, one has
 S_k^(ℓ−e) <= S_e^(ℓ−k) S_ℓ^(k−e).
Proof uses settled Erdős–Simonovits walk conjecture (Blekherman and Raymond, arXiv:2009.10845, 'Proof of the Erdős-Simonovits conjecture on walks'). It asserts normalized walk counts monotone in odd length (all positive odd r<s): t(P_r,U)^(1/r)<=t(P_s,U)^(1/s) for ordinary graphons as well as simple finite graphs. Graphon extension follows from graph approximation (or finite weighted blowup); nonnegative bounded kernels scale globally into [0,1], preserving homogeneous inequality.

Let A=A_X entrywise nonnegative symmetric adjacency. For any v>=0, v nonzero, and odd positive r<s, the weighted version is
 (v^T A^r v)/(||v||²) <= [(v^T A^s v)/(||v||²)]^(r/s),
or equivalently v^T A^r v<=||v||^(2(1−r/s)) (v^T A^s v)^(r/s).
First take v strictly positive, M=||v||², probability p_i=v_i²/M and bounded nonnegative kernel U(i,j)=M A_ij/(v_i v_j). Direct expansion of path density cancels internal v factors, leaves endpoint v factors and one M^−1, giving t(P_r,U)=v^T A^r v/M. Apply odd-walk theorem. If some v entries zero, perturb v+ε1 then limit; zero vector inequality automatic.

Now e even. For every standard basis vector e_x put v_x=A^{e/2}e_x>=0. Then S_j=Σ_x v_x^T A^{j−e}v_x for j>=e (including j=e as norms), since sum_x v_x v_x^T=A^e. Apply weighted odd-path inequality with r=k−e,s=ℓ−e to each v_x and sum by Hӧlder:
 S_k<=Σ_x (||v_x||²)^(1−r/s)(v_x^T A^s v_x)^(r/s)
 <= S_e^(1−r/s) S_ℓ^(r/s).
Raise to s. Nonnegative zero cases included. This is the missing mixed cycle interpolation between an earlier even length and later odd length. Note prior ordinary separate parity profiles do not give it by themselves.

## 2. Necessary supporting lines
All actual positive counts S_k integers>=1, hence x_k>=0. For target coordinate k even, allowed index lengths J=E. For k odd, J=E∪{odd ℓ≥k}. Supporting line exists iff
 x_k<=Σ_{j∈J} μ_j x_j
for every μ_j>=0 with sum μ_j>=1 and sum j μ_j>=k.
Indeed primal maximize a+k b over a,b>=0 with a+j b<=x_j; feasible a=b=0 (all x>=0), bounded by its own k constraint; dual above minimizes Σμ x. Since own index k allowed, maximum≤x_k. If all dual inequalities hold, optimum equal x_k and supporting line. This LP duality also handles lists of one length.

It suffices to prove inequalities for extreme points of dual feasible polyhedron: its recession directions are coordinatewise nonnegative (and x>=0), so do not lower objective. Extreme points have at most two positive μ because only two nontrivial constraints besides nonnegativity. One positive coordinate j yields μ=max(1,k/j). Two positive coordinates require both constraints tight, thus Σμ=1, Σj μ=k, with one j<k<other j (strict because positive weights and distinct lengths). Check all:
- k even, all j even. If j≥k, S_j>=S_k by closed walk extension with backtracks. If j<k, (S_k)^(1/k)<=S_j^(1/j) by spectral ℓ_p monotonicity of absolute eigenvalues. For two even lengths, log-convex Hölder gives weighted geometric mean bound.
- k odd, if j odd≥k, S_j>=S_k by backtrack monotonicity on same parity. If j even>k, use S_k²<=S_(k−1) S_(k+1) by spectral CS (signed eigenvalues), and even monotonicity to bound both even terms by S_j; k>=3 so k−1>=2 valid even closed-walk count. If j even<k, S_k<=Σ|λ|^k<=S_j^(k/j) by ℓ_p monotonicity. For two-length extreme, smaller j<k necessarily even. If larger j even, same spectral Hölder on absolute eigenvalues gives bound; if larger j odd, exactly mixed interpolation from Section1.
All inequalities proved on actual positive number counts; taking scaled logs and limits gives necessary LP. Closedness of polyhedral projection handles limits.

## 3. Sufficiency by explicit ordinary simple graph blocks
Take feasible supporting lines (a_k,b_k). For each even k take base graph K2 (or C_k); for each odd k take base cycle C_k. Blow up every vertex of base into independent set of size ceil(R^{b_k}) with complete bipartite adjacency along base edges. Make ceil(R^{a_k}) disjoint copies of this blowup. Since each source C_l connected, its count into this block exactly
 ceil(R^{a_k}) ceil(R^{b_k})^l hom(C_l,base).
In even-target K2 block, positive exactly for even l, zero odd. In odd-target C_k block, positive for every even l (map to an edge by alternating), and exactly odd l>=k: no shorter odd closed walk since odd girth k, while for l>=k same parity can traverse cycle once then add backtracks (closed walk). Thus each block contributes exponent a_k+l b_k to precisely those coordinates on which its supporting line has budget constraints, and own coordinate attains equality. All contributions nonnegative. Disjoint union all finitely many blocks, plus optional fixed triangle ensuring all counted coordinates nonzero (adds O(1), no violation since x>=0). Log_R total S_l tends to max of contributing exponents, exactly x_l. This is actual sequence of finite simple graphs. Hence exact cone.

## 4. Prior and limitations
BRRW arXiv:2506.12151v2 Problem 6 and Lemma 6.2 state the mixed profile bottleneck; our theorem answers it affirmatively. Primary BR arXiv:2108.06377v2 Theorem2.15 even NUMBER profile and Theorem2.16 odd NUMBER profile independently checked; their examples treat the two parity families separately. Primary Blekherman–Raymond arXiv:2009.10845 exact odd-walk conjecture (all odd t<=k), weighted application above follows graphon approximation without requiring stronger theorem. Targeted searches for mixed even/odd cycle tropical number profiles and mixed interpolation found no matching full result. Novelty provisional. No density claim: adding singleton as extra coordinate would restrict block vertex exponent a+b, and sparse high-girth regular hosts have S_{2k}≈n d^k so cannot all be obtained from these balanced blowup blocks under same vertex budget. No arbitrary graph profile or nonpolyhedral contradiction. Independent cold audit passed.