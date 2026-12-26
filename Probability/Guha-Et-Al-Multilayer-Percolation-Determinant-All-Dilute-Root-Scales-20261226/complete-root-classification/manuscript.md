# Complete large-excess real-root asymptotics of the Guha multilayer percolation determinant: dense endpoint and simplicity

Independently internally audited companion and completion of the dilute-root theorem, 26 Dec 2026. Primary source S. Guha, D. Towsley, P. Nain, Ç. Çapar, A. Swami, P. Basu, *Spanning connectivity in a multilayer network and its relationship to site-bond percolation*, Phys Rev E 93 062310 (2016), DOI 10.1103/PhysRevE.93.062310, https://arxiv.org/pdf/1402.7057v4, Eq3/5 and Appendix C. The original uniqueness conjecture has already been refuted by TrueTuring's M=3,C=64 Lean witness (stable dossier https://www.trureturing.org/research/guha-et-al-2016-multilayer-determinant-root-nonuniqueness/, formal blueprint https://the-omega-institute.github.io/trureturing-mdbook/Blueprint/D5/S3/StatisticalMechanics/Percolation/MultilayerDeterminantRootNonuniqueness.html). No original-disproof claim. Here we complete the classification of all real roots in (0,1) for every fixed M and sufficiently large C, including all dense endpoint roots, all simplicity and exact count. No uniform C(M) estimate, no all-C claim, no new physical threshold.

## Theorem

Let M≥1 be fixed, C>1, define N_ij=binom(M,j)−binom(M−i,j), d_j(q)=q^j(1−q)^(M−j), and F_C(q)=det(I−C N diag(d_j(q))), 1≤i,j≤M.

For all sufficiently large C there are precisely 2 ceil(M/2)−1 roots in [0,1], all real roots in this interval simple and interior. More explicitly:
* exactly ceil(M/2) dilute roots, indexed by odd j≤M, with q_j(C) C^(1/j)→1;
* exactly floor((M−1)/2) dense roots, each satisfying (1−q(C)) C^(2/M)→1.

Thus there are M roots for odd M, M−1 for even M, for sufficiently large C depending on M. All asymptotic statements here are for fixed M then C→∞. The roots in the dense group need not have distinct leading-order scales; their simplicity follows from a stronger exact spectral sign-regularity result for every 0<q<1, C>0. The physical threshold remains just the smallest root, asymptotic 1/C.

## 1. The dilute endpoint (already independently audited companion)

For completeness we record the core argument. Write Δ_j=det N_[j],[j], Δ0=1. Column l, evaluated at row i, is a polynomial P_l(i)=binom(M,l)−binom(M−i,l), with zero constant term and leading coefficient (−1)^(l+1)/l!. Vandermonde determinant on powers i,...,i^j shows Δ_j=(−1)^(j(j−1)/2), because the determinant of evaluation at 1,..,j equals j!∏_{r<j}r! and cancels the factorials. In particular N is invertible.

The principal minor expansion F_C(q)=Σ_{S⊆[M]}(−1)^|S| det(N_S)∏_{i∈S} C d_i(q) gives, after q=x C^(−1/j),
 C^{−(j−1)/2}F_C(x C^(−1/j))→
 (−1)^(j−1)Δ_(j−1) x^(j(j−1)/2)[1−(−1)^(j−1)x^j].
The convergence is uniform with a first derivative on each compact positive x set, since exactly the two prefix subsets [j−1],[j] maximize the C power sum. For odd j the positive limiting root x=1 is simple and hence unique locally and persistent; even j has none. If q→0 along zeros, put b_i=C d_i(q); ratios b_(i+1)/b_i=q/(1−q)→0. Passing to a subsequence with extended limits, the b_i comprise an initial segment diverging to infinity, possibly a single finite positive b_j, and subsequent factors tending zero. Without finite positive factor, divide by the divergent product and the sole surviving nonzero principal prefix minor contradicts F=0. Otherwise b_j→b in (0,∞) forces x=q C^(1/j)→b^(1/j); the displayed limit forces odd j and b=1, then local uniqueness applies. Thus exactly ceil(M/2) dilute roots, all simple. On any compact subset of (0,1), C^−M F_C converges uniformly to nonzero full principal term (−1)^MΔ_M∏_j d_j(q). Hence every additional zero approaches q=1. M=1 is exactly F_C(q)=1−Cq; assume M≥2 from now on.

## 2. Exact strict ordering by absolute eigenvalue

We first establish for every positive diagonal D that ND has M distinct nonzero real eigenvalues, ordered by strictly decreasing modulus, with signs +,−,+,−,… . This is useful because F_C(q)=0 then has a one-dimensional kernel for every interior q, ruling out coincident dense branches.

Set w_i=binom(M,i)>0 and H_ij=binom(M−i,j). The counts of ordered pairs of subsets of [M] of sizes i,j that intersect, or are disjoint, give w_i N_ij=w_j N_ji and w_i H_ij=w_j H_ji. Thus N diag(b_j) is similar to a real symmetric matrix via the diagonal similarity diag(sqrt(w_i b_i)) for any b_i>0. Its eigenvalues are real, and nonzero because det N=Δ_M≠0.

Let L be the prefix matrix L_ih=1_{h≤i}, P_hj=binom(M−h,j−1), h,j=1,…,M. The telescoping binomial identity gives N=LP. Every minor of L is nonnegative: L equals the ordered product (I+E_(M,M−1)) … (I+E_(2,1)), each factor lower bidiagonal and nonnegative. More generally any nonnegative lower bidiagonal matrix has all minors nonnegative, because a nonzero permutation term in an ordered minor must be order-preserving (allowed columns of row r are r or r−1, and entries chosen in distinct columns), hence there is no negative sign term.

The Pascal matrix Q_ab=binom(a,b), a,b=0,..,M−1, is likewise totally nonnegative. To see this without a total positivity citation, let B_k be the M×M identity plus subdiagonal ones in rows a≥k, k=1,…,M−1, indexing rows 0,..,M−1. Then Q=B_(M−1)…B_1. After k factors row a has entries binom(min(a,k), a−b) (zero for out-of-range), verified from Pascal addition if a≥k and unchanged otherwise; explicitly, before adding at stage k, row a and a−1 have coefficient rows binom(k−1,a−b) and binom(k−1,a−1−b) for a≥k, so the sum gives binom(k,a−b). At final stage min(a,M−1)=a and binom(a,a−b)=binom(a,b). Each factor is nonnegative lower bidiagonal, so all minors of Q nonnegative by Cauchy–Binet. P is Q with rows reversed. Thus every order-r minor of P has sign s_r=(−1)^(r(r−1)/2) or zero, since reversing selected r rows contributes that sign. By Cauchy–Binet and nonnegativity of all L minors, every order-r minor of N has the same property. Positive column scaling preserves it.

For every r=1,…,M and every ordered r-subset I⊆[M], det N_{I,[r]}≠0. Indeed the same polynomial-column argument as §1 at arbitrary distinct positive nodes i∈I gives a nonzero factor ∏i times Vandermonde in those i. The symmetry w_i N_ij=w_j N_ji implies det N_{[r],I}≠0 as well. Therefore the matrix of order-r minors of ND multiplied by s_r is nonnegative and its square is strictly positive: any two index sets I,J connect through the central prefix [r], the entries from I to [r] and [r] to J both strictly positive. This includes the one-dimensional full-compound case.

The rth compound matrix is the matrix of the exterior power of ND, whose eigenvalues are all products of r distinct positions in the eigenvalue list (with multiplicity). Since the sign-adjusted compound is primitive, Perron–Frobenius gives it one simple spectral-radius eigenvalue and no other eigenvalues of equal modulus. Order the real nonzero eigenvalues of ND as λ1,…,λM with |λ1|≥…≥|λM|. If |λr|=|λ_(r+1)| for some r<M, then both products of first r and of first r−1 with r+1 have equal maximal modulus in compound r, and are counted twice even if algebraically equal (symmetric similarity ensures diagonalizability); contradiction. All modulus inequalities are strict. Also s_r∏_{i≤r}λ_i>0 because it is the unique dominant eigenvalue of the sign-adjusted compound; ratios imply sign λ_r=s_r/s_(r−1)=(−1)^(r−1), s0=1. This proves the spectral assertion, using only elementary factorization, exterior powers and standard primitive Perron–Frobenius.

## 3. Schur reduction at q→1

Write t=1−q, b_i=C q^i t^(M−i), v_i=sqrt(w_i b_i). Under the symmetric similarity above, B=N diag(b) becomes vv'−A, where
 A_ij= sqrt(w_i/w_j) H_ij sqrt(b_i b_j).
This is real symmetric (by the counting identity), and A_{iM}=A_{Mi}=0 because H entries in last column/row vanish. For q→1,C→∞, v_M²=b_M=C q^M→∞. Write v_* for the first M−1 coordinates and A_* for the leading M−1 block. Schur elimination of the last scalar entry 1−v_M²≠0 gives the exact identity
 F_C(q)=(1−v_M²) det S_C(t),
 S_C(t)=I_(M−1)+A_*+v_*v_*'/(v_M²−1).                      (2)
For clarity, the raw leading block is I+A_*−v_*v_*', cross term −v_*v_M, so subtraction of its Schur product multiplies −v_*v_*' by 1/(1−v_M²); hence (2) has the indicated positive correction. Its norm is O_M(t) uniformly when t→0,C→∞ because each v_i²/v_M²=w_i q^(i−M) t^(M−i), i<M, sum O_M(t), and v_M²/(v_M²−1) bounded.

Let x=t C^(2/M). Normalize the support matrix entry:
 A_ij=C t^(M/2) sqrt(w_i/w_j) H_ij q^((i+j)/2) t^((M−i−j)/2).
Every H_ij=0 if i+j>M, and if i+j=M then H_ij=1 and w_i=w_j, so the coefficient at that boundary equals q^(M/2). Therefore uniformly along any t→0,C→∞,
 A_* / (C t^(M/2)) → J,
where J is the reverse identity matrix on indices 1,..,M−1 (J_ij=1 iff i+j=M). Moreover when x ranges over a positive compact interval and C→∞,
 S_C(x C^(−2/M))→ S∞(x)=I+x^(M/2)J,                          (3)
with first derivatives with respect to x converging uniformly. This is entrywise elementary: each below-anti-diagonal nonzero term has an additional positive power of C^(-1/M), q factors→1 smoothly, and the Schur correction entries are O(t^((2M−i−j)/2)) multiplied by uniformly bounded smooth q,C factors (their x derivatives vanish uniformly because x bounded away from zero and q→1). Thus (3) is C¹ locally on (0,∞).

If x→0 along proposed roots, (2) tends to I since ||A_*||=O(C t^(M/2))=O(x^(M/2)), contradiction. If x→∞, divide (2) by C t^(M/2)=x^(M/2); limit J invertible, contradiction. For any subsequence where x approaches a finite positive value, (3) implies det(I+x^(M/2)J)=0. Reverse permutation J has a positive eigenvalue for each paired sum e_i+e_(M−i), a negative eigenvalue for each pair difference, and if M even a central unpaired positive eigenvalue. Its negative multiplicity is r=floor((M−1)/2), positive multiplicity M−1−r. Thus for r=0 no dense roots; otherwise the only possible limiting x is 1. This compactification gives uniform exhaustion: for any chosen small η>0, all dense roots for large C lie in x∈(1−η,1+η).

## 4. Exact count and simplicity in the dense window

Assume r>0. Fix η∈(0,1/2). At the two endpoints x=1−η and x=1+η, the limiting S∞(x) is invertible, with negative index 0 and r respectively. Here the negative index means number of strictly negative eigenvalues counted with multiplicity. Uniform norm convergence ensures identical indices for S_C at these endpoints for large C.

For each root in the window, nullity of S_C is exactly one: by §2 at interior q the spectrum of B=N diag(b) is simple, so nullity I−B=1 at a determinant root; the similarity and invertible scalar Schur elimination preserve nullity. Because S_C is symmetric C¹ and its other eigenvalues nonzero, the zero eigenvalue locally extends to a differentiable simple eigenvalue λ(x), with derivative u'S_C'(x)u for unit kernel vector u. This standard identity can also be obtained by differentiating a smooth normalized eigenvector (simple root of the characteristic polynomial and solving its nondegenerate complement equations). We show this derivative is strictly negative at every window root for sufficiently large C.

Suppose not; a countersequence C→∞, roots x_C in the window and unit kernel vectors u_C would have a convergent subsequence with x_C→1 by §3 and u_C→u unit. Equation (3) gives (I+J)u=0, i.e. Ju=−u. The C¹ convergence gives u_C'S_C'(x_C)u_C→u'[(M/2)J]u=−M/2<0, contradiction. Thus every root in the window is simple as a zero of det S_C, because λ'(x)<0 and the other eigenvalues stay nonzero. Since x↔q is an affine nondegenerate change for fixed C and the factor 1−v_M² is nonzero, F_C itself also has a simple zero. Every crossing as x increases changes the negative index by precisely +1. There are finitely many roots because F_C is a polynomial not identically zero (F_C(0)=1). Negative index constant between roots, so endpoints forces exactly r such crossings, all distinct and simple. No other dense zeros by §3. This handles the central even-dimension index explicitly; r=0 handled above.

Together with the dilute proof and compact interior exclusion, all roots are accounted for. The endpoints themselves are never roots when C>1: F_C(0)=1 and F_C(1)=1−C. Therefore count = ceil(M/2)+floor((M−1)/2)=2 ceil(M/2)−1. Distinct physical integer C values arbitrary via regular degree C+1. No assertion that extra roots are physical thresholds, that they stay simple at intermediate C, or that the onset of maximum count is known.

## 5. Prior and scope

The direct TrueTuring dossier and its formal blueprint prove M=3,C=64 counterexample and report numerical scan M≤6; the discussion explicitly leaves general layer-number root behavior unresolved. The current result supplies the complete asymptotic all-M root count and scale classification and a direct exact spectral ordering theorem, not the original uniqueness disproof. Conventional searches 26 Dec 2026 for exact source ID/title, multilayer determinant large C roots and sign-regular eigenvalues returned only that finite witness and unrelated works. No external priority guarantee. Main dilute companion audited separately; no separate named problem count. Two independent mathematical audits passed; no external peer review/Lean claim.
