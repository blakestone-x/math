# All dilute scales and arbitrarily many zeros of the multilayer percolation determinant

Independently internally audited asymptotic theorem, 26 Dec 2026. Source Guha, Towsley, Nain, Çapar, Swami, Basu, *Spanning connectivity in a multilayer network and its relationship to site-bond percolation*, Phys Rev E 93 062310 (2016), DOI 10.1103/PhysRevE.93.062310, arXiv:1402.7057v4, Eq3/5 and Appendix C. The source's uniqueness conjecture is ALREADY REFUTED by TrueTuring, https://www.trureturing.org/research/guha-et-al-2016-multilayer-determinant-root-nonuniqueness/ (release 3a39ce821b54), which gives Lean-checked M=3, C=64 and three zeros; its discussion states that the general M scope is unresolved. We independently rediscovered a finite counterexample but explicitly do not claim that as new. The contribution here is a general asymptotic classification of all positive roots approaching zero, their scales and simplicity, implying unbounded number of extraneous determinant roots as M varies. No new uniqueness-disproof count or first-priority claim.

## Theorem
Fix layer count M≥1. Let C>1 be the source excess-degree ratio, and define

 N_ij = binom(M,j)−binom(M−i,j), 1≤i,j≤M,
 d_j(q)=q^j(1−q)^{M−j},
 F_C(q)=det(I−C N diag(d_1(q),…,d_M(q))).

For every odd j∈{1,…,M}, there is a simple positive root q_j(C) for all sufficiently large C, uniquely specified near its scale, and

 q_j(C) / C^(−1/j) → 1   as C→∞.

These roots are distinct and ordered by j. Moreover they exhaust all roots tending to zero: for any sequence C→∞ and real zeros q(C)∈(0,1) with q(C)→0, eventually q(C) must be one of these branches. Equivalently for any sufficiently small fixed ε>0, for all sufficiently large C there are exactly ceil(M/2) real zeros in (0,ε); each is simple. All other real interior zeros, if any, approach 1. Thus the total number of distinct zeros is unbounded as M varies, at least ceil(M/2) for each sufficiently large C. This is compatible with the prior M=3 three-root witness; we do not assert the total number for every C or classify the endpoint near1.

## 1. Exact nested principal minors
Let Δ_j=det N_[j],[j], Δ_0=1. For each column l the polynomial in i,
 P_l(i)=binom(M,l)−binom(M−i,l)
using the polynomial binomial continuation, has zero constant term, degree l and leading coefficient (−1)^(l+1)/l!. It agrees with the original binomial convention at integer 1≤i≤M, including cases M−i<l. Transitioning from columns i,i²,…,i^j to P_1,…,P_j is triangular, with product of these leading coefficients. The Vandermonde determinant for rows i=1,…,j and columns i^r, r=1,…,j, equals (product i)·product_{a<b}(b−a)=j! product_{r=1}^{j−1}r!. Dividing by product_{l=1}^j l! cancels exactly. Thus
 Δ_j=(−1)^{j(j−1)/2}, Δ_j/Δ_{j−1}=(−1)^{j−1}.
In particular full N is nonsingular.

## 2. Principal-minor expansion and scaling
Multilinearity of determinant gives the exact finite sum over S⊆[M]:
 F_C(q)=Σ_S (−C)^|S| det(N_S) product_{i∈S} d_i(q).
Fix j and put q=x C^(−1/j). The power of C of a term S before its bounded product (1−q) factors is
 e(S)=Σ_{i∈S}(1−i/j).
Maximum e=(j−1)/2 occurs only for S=[j−1] and S=[j], because each i<j has strictly positive contribution, i>j strictly negative, and i=j contributes zero. Thus, uniformly for x in compact subsets of (0,∞), and also with one derivative in x,
 C^{−(j−1)/2} F_C(x C^(−1/j))
   → (−1)^{j−1} Δ_{j−1} x^{j(j−1)/2}
       [1−(−1)^{j−1}x^j].                                      (1)
Indeed all other finitely many terms have a strictly smaller C exponent, their coefficients polynomial in x and factors (1−x C^(−1/j))^h with bounded derivatives, so both limits are immediate. The two surviving terms use the exact minors above.

For odd j, (1) has one positive zero x=1 and a nonzero derivative there. Uniform convergence at x=1±η for each sufficiently small η gives opposite signs and hence a root. Uniform derivative convergence on a fixed small neighborhood makes this root unique and simple there. It converges to x=1 by either compactness or sign bracketing for all η. For even j, (1) is nonzero everywhere x>0 and rules out a root at any compact positive x-scale.

## 3. Exhaustion of near-zero roots
Consider C_n→∞ and q_n→0 with F_{C_n}(q_n)=0, q_n>0. Write b_i=C_n d_i(q_n). Their successive ratio b_{i+1}/b_i=q_n/(1−q_n) tends to zero. Extract a subsequence where each b_i converges in [0,∞], the extended compact half-line. There is an index r such that b_i→∞ for i≤r and all remaining b_i→0 except possibly i=r+1, which may converge to a finite positive number. If all b_i tend either to zero or infinity, divide principal-minor expansion by product_{i≤r} b_i (empty product 1). The unique term S=[r] survives, because omitting any divergent factor or including any vanishing factor suppresses a term. Limit (−1)^r Δ_r≠0 contradicts exact zero. This includes r=0 and r=M.

Otherwise let j=r+1, b_j→b∈(0,∞). Since (1−q_n)^{M−j}→1, x_n=q_n C_n^{1/j}→b^{1/j}>0. Formula (1) entails 1−(−1)^{j−1}b=0, so j is odd and b=1. The roots must eventually lie in the neighborhood where the derivative sign and root uniqueness have been established, hence coincide with q_j(C_n). The subsequence argument proves the asserted exhaustion: any infinite sequence of other zeros tending to0 would give such a contradictory subsequence.

On every compact subinterval of (0,1), C^{−M} F_C(q) converges uniformly to (−1)^M Δ_M product_i d_i(q), bounded away from zero. Thus no other roots accumulate in the interior. Fix ε∈(0,1), if any additional zero appeared in (0,ε) for arbitrarily large C, a subsequence would tend either to0 or a point in (0,ε], both impossible. This proves exactly ceil(M/2) zeros in (0,ε) eventually (not just a lower bound on sequences). All other interior zeros must approach 1.

## 4. Physical interpretation and scope
The source's excess C can be arbitrarily large integer by deterministic regular degree C+1. Thus unbounded root count is realized within valid degree distributions, not merely algebraic abstract parameters. The physical threshold is the smallest zero as identified in the original Proposition7; our result gives q_c(M)~1/C for fixed M as C→∞, while spurious zeros occur on widely separated much larger scales. We make no claim that these are other physical percolation thresholds. The asymptotic regime fixed M then large C differs from source M-large bounds fixed C.

Conventional searches direct source Eq3 and TrueTuring dossier, root scale and general M count; the latter records only exact three-root case and numerical M≤6 scan, explicitly says general M behavior unresolved. Internal repository search 1402.7057, Guha Towsley Nain, multilayer percolation determinant each zero. External priority provisional. No Lean or external review claim. No repo writes.
