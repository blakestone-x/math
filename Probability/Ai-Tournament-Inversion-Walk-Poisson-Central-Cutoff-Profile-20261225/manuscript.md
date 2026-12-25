# The exact Poisson central cutoff profile of tournament inversion walks

Independently internally mathematically audited, December 25, 2026. We answer the bounded central regime left open by Jiangdong Ai [1, §7(1)] for the uniform-subset inversion walk on labeled tournaments. Earlier triangular cutoff, Gram encoding, rank and spectral upper estimates are fully credited. No claim regarding fixed-cardinality restricted walks.

## 1. Statement

Inverting a subset X of [n] reverses every tournament edge with both endpoints in X. At each step choose X uniformly from all 2^n subsets, independently; the stationary law is uniform on all labeled tournaments. Let d_n(t) be the total variation distance from stationarity after t steps from any fixed tournament (independent of starting tournament by translation symmetry). Write T(s)=s(s+1)/2.

Ai [1, Theorem 1.1] established that d_n(n−s_n)→1 when T(s_n)−n→+∞, and →0 when T(s_n)−n→−∞. He explicitly leaves the central regime T(s_n)−n=O(1) as §7(1). We prove its full limit.

**Theorem.** Suppose n→∞, s=s_n integer with n−T(s)=O(1), and put
  a_n=n−T(s),      κ=∏_{j≥1}(1−4^{−j})^{−1},
  λ_n=κ 2^{a_n}.
Then
  d_n(n−s) = exp(−λ_n) λ_n^{floor(λ_n)}/floor(λ_n)! + o(1).    (1)
In particular along n−T(s)→a∈Z the limit is the Poisson-mode mass at parameter λ=κ2^a. There is an explicit nontrivial family of subsequential limits, not a single smooth profile under the integer step parameter. This completes the original triangular central-window question in [1], not his questions about fixed-cardinality inversions or other digraphs.

The underlying theorem is as follows. Let B be a uniformly random symmetric n-by-n matrix over F_2, with independent uniform entries on and above the diagonal. For d∈F_2^n let D_d be the diagonal matrix of d, and define
   N_s(B) = #{d∈F_2^n : dim ker(B+D_d)=s}.
If n−T(s)→a∈Z, then
                 N_s(B) ⇒ Pois(κ2^a),                    (2)
and E N_s→κ2^a. Notice that the indicators in this count depend on the SAME B; a first-moment calculation alone would not give (2). We prove (2) by analyzing joint kernel-subspace containment under separated diagonal shifts and excluding local clusters by explicit rank bounds.

All vector dimensions, ranks, bilinear forms, and orthogonality until §8 are over F_2. Matrix kernel nullity is always algebraic kernel dimension.

## 2. Basic exact symmetric-matrix probabilities

Write p_n(m)=2^{−nm+m(m−1)/2}. Given an m-dimensional subspace U, a specified linear map L:U→F_2^n is the restriction B|_U of a symmetric B if and only if u^T L(v)=v^T L(u) for all u,v∈U. If so, the probability for uniform B that B|_U=L is exactly p_n(m). Indeed, use a basis starting with U to express the symmetric bilinear form; specifying its first m columns and, by symmetry, rows imposes nm−m(m−1)/2 independent entries, leaving a free symmetric (n−m)-square block. This applies in particular when L=0.

Let [n k] denote the Gaussian binomial over F_2 and C_j=∏_{l=1}^j(1−2^{−l}), C_0=1, C_∞=∏_{l≥1}(1−2^{−l})>0. Standard ordered-basis counting gives
  [n k]≤C_∞^{−1}2^{k(n−k)},
  |GL(k,2)|=2^{k²}C_k.
For k,n−k→∞, [n k]p_n(k)∼2^{−T(k)}/C_∞. This is the expected number of k-dimensional subspaces of ker B.

We shall need joint versions at k=s+O(1) where s→∞ and s²∼2n. Their proof occupies the next two sections.

## 3. A uniform bilinear-compatibility counting lemma

Here is an elementary probability estimate used repeatedly. Suppose there are r fixed groups, with h_i≥0 columns in group i, total H=Σ h_i. Each column x_{i,l} is independent uniform in F_2^m. For every pair i≠j there is a specified diagonal 0/1 matrix Δ_ij of size m, Δ_ji=Δ_ij, with rank≥L. Prescribe any constants c_{il,jv} and impose all cross-group equations
       x_{i,l}^T Δ_ij x_{j,v}=c_{il,jv}    (i<j).
Let E=Σ_{i<j}h_i h_j. If L≥(r+5)H+ω(log(H+2)), then the probability that these equations all hold is (1+o(1))2^{−E}, uniformly over the diagonal masks and constants. The same asymptotic holds if additionally all H columns are required to be independent and m≥L. If there is only one group, no cross equations are needed and the latter assertion holds when m−H→∞. The estimate also applies after some columns have been removed from any groups, and to affine cross-group constants produced by fixing some rows of larger matrices.

Proof. Reveal columns group-by-group. At a column of group i, the equations against earlier groups specify linear functionals whose coefficient vectors are Δ_ij x_{j,v}, for all earlier j. If their span has rank ρ, an independent uniform column satisfies the equations with probability 2^{−ρ} if consistent, zero otherwise. An adaptive experiment chooses each new column uniformly in the affine solution set, and aborts on inconsistency. The original total success probability equals the adaptive expectation of the product of the factors 2^{−ρ} along successful paths. This follows by iterated conditional probability; aborted paths have weight zero.

For future group i, process the list of vectors Δ_ij x_{j,v} as earlier columns are revealed. The conditional probability of a failure to increase their rank at a new column (for this target) is at most 2^{−L+2H}: the set of x for which Δ_ij x lies in the previously generated span of size≤2^H has size≤2^{m−L+H}, while the current nonempty affine sampling set has size≥2^{m−H}. Let B count columns at which such a failure occurs for ANY future target, and also count failure to increase the span of the untransformed columns if independence is desired. The latter has conditional probability≤2^{−m+2H}≤2^{−L+2H}. Each stage has conditional bad probability≤(r+1)2^{−L+2H}. Stop on abortion and set further bad flags zero. A bad column contributes at most r to the total counts of future rank losses, and each future loss affects at most H subsequent equation factors. Thus the full product of equation probabilities is at most 2^{−E}2^{r H B}. By conditional expectation through H stages,
 E_adaptive 2^{r H B}≤[1+(r+1)2^{−L+2H}(2^{rH}−1)]^H=1+o(1).
This proves the upper estimate, irrespective of consistency. On paths with no bad columns, ranks are FULL for every set of constraints; hence each affine system is consistent for arbitrary constants, and the experiment completes with factor exactly 2^{−E}. The probability of any bad column before completion is o(1) by the same union bound (and abort cannot be the first problem when all previous lists full). If aggregate independence is required it also holds on good paths. This proves the lower estimate. □

## 4. Joint kernel-subspace moments for separated diagonal shifts

We prove the following uniform estimate. Fix r≥1 and integers g_i in any fixed bounded nonnegative range; let k_i=s+g_i, K=Σ k_i. Suppose diagonal shifts D_i are pairwise at Hamming distance at least L, where L/s exceeds a sufficiently large constant depending only on r and the bounded g_i range. Let Z_i(k_i) be the number of k_i-dimensional subspaces of ker(B+D_i). Then
   E ∏_{i=1}^r Z_i(k_i)
       =(1+o(1))∏_{i=1}^r 2^{−T(k_i)}/C_{k_i}.          (3)
The error is uniform for these shifts (and for any fixed g_i range). The proof also gives a stronger separation comparison for close pairs used in §6.

### 4.1. Ordered bases with direct sum

Choose an ordered basis of each proposed kernel subspace, regarded together as columns of an n-by-K matrix X. Each choice of actual subspaces accounts for ∏ |GL(k_i,2)| independent ordered basis choices. If X has full column rank K, specifying (B+D_i)x=0 for each such basis column prescribes B on their span. Symmetry holds exactly when
  x_{i,u}^T(D_i+D_j)x_{j,v}=0     for all i<j and columns.
Within a single group symmetry is automatic. Existence of B with these restrictions then follows from §2, with probability p_n(K).

Counting independent uniform columns, §3 with E=Σ_{i<j}k_i k_j proves that the fraction satisfying all cross equations AND full column rank is (1+o(1))2^{−E}. Thus the expected contribution of direct-sum tuples of kernel subspaces is
 (1+o(1)) 2^{nK}2^{−E}p_n(K)/∏ |GL(k_i,2)|
   = (1+o(1))∏ 2^{−T(k_i)}/C_{k_i},                     (4)
by cancellation of all cross terms. This is the right side of (3); we now bound the potentially problematic non-direct-sum tuples.

### 4.2. Row constraints from a relation subspace

Let W=ker X⊂F_2^K be the full space of column relations, j=dim W≥1. Since each group is an ordered basis, W intersects every individual coordinate block trivially. For row coordinate l, write P_l for the block-diagonal 0/1 projection on F_2^K whose block i is multiplied by the l-th diagonal bit of D_i. Ordinary column relations require row vector X_l orthogonal to W. Consistency of the prescribed B equations also requires X_l orthogonal to P_l W (because ∑_columns B x_i times the coefficients of a relation equals zero). Thus row l must belong to (W+P_l W)^⊥, a linear subspace of dimension K−j−e_l, where e_l=dim((W+P_l W)/W).

We claim
              Σ_l e_l ≥ c_r L j,      c_r=1/(r 2^{r+1}).  (5)
For any coordinate-block projection P write e(P)=dim((W+PW)/W). Then e(I−P)=e(P); over F_2 this is also e(I+P). And e(PQ)≤e(P)+e(Q), since QW⊂W+V for some complement V of dimension e(Q), so PQW⊂PW+PV. There are at most 2^r diagonal block masks P_l. Call a mask frequent if it occurs at least L/2^{r+1} times among the n coordinates. The frequent masks distinguish every pair of groups: otherwise the pair differs only on infrequent masks, fewer than 2^r L/2^{r+1}=L/2 positions, contradicting separation. For each group i its individual block projection P_i is a product of some frequent masks or their complements, choosing the version that keeps i and excludes each other label. One may take this product over all frequent masks, and all commute. Therefore e(P_i)≤Σ_frequent e(P). Since W∩block i=0, e(P_i)=dim P_i W. The sum of these dimensions is at least j because the coordinate projections together recover W. Hence Σ_frequent e(P)≥j/r. Multiplying by the minimum frequency proves (5).

For fixed W, the number of row arrays satisfying the consistency conditions is at most 2^{n(K−j)−c_r L j}. We must additionally keep most of the cross compatibility factors from §3. This can be done by selecting free columns uniformly as follows. Ordinary relations W allow us to remove j pivot columns and express them linearly in the remaining K−j columns. Among those remaining columns, each row mask imposes d=e(P)≤j additional linear equations. For each possible row mask choose a pivot set for these equations, of size d≤j. Remove the UNION of these pivot sets across all ≤2^r masks, hence at most 2^r j further columns. The columns that remain after both removals are independent uniform F_2^n vectors under uniform sampling from the row consistency subspace: for each row mask, they are a subset of free coordinates for its linear equations, so the projection onto them is surjective with equal fiber size, and rows are independent. Any group with no retained columns has no further equations. All cross equations among retained columns still must hold; the number removed from E is at most (1+2^r)Kj. Applying §3 to the retained columns gives an upper bound (1+o(1))2^{−E+O_r(Kj)} for their compatibility.

If the prescribed equations are consistent and symmetric on their actual span of dimension K−j, the probability over B is p_n(K−j); otherwise zero. We can bound the number of arrays for each FIXED relation W by the row and compatibility bounds above, and sum over at most C_∞^{−1}2^{j(K−j)} subspaces W of dimension j. Arrays with larger actual relation space are not counted as rank K−j in this argument; for the upper count at rank K−j we first restrict to those exact W, then relax their row conditions only for a bound on their NUMBER, keeping the probability p_n(K−j) valid on the exact rank class.

Compare the resulting estimate to the direct contribution (4), before dividing by the common basis factor. The ratio at dimension loss j is bounded by
   O(1) 2^{j(K−j)} 2^{−nj−c_r L j}
          [p_n(K−j)/p_n(K)] 2^{O_r(Kj)}
     ≤ O(1) 2^{−c_r L j+O_r(Kj)}.                      (6)
Here the exact p ratio is 2^{nj−Kj+j(j+1)/2}. The sum for 1≤j≤K is o(1) if L≥C_r K for a sufficiently large fixed C_r, which also ensures the hypotheses of §3. This proves (3).

## 5. From subspace moments to exact corank, with an explicit constant

The distinction between containing an s-dimensional kernel subspace and having EXACT kernel dimension s matters here. The former can be biased by extra-dimensional kernels. We use the elementary q-binomial subspace sieve to make this distinction exactly.

If V has dimension d, define Z(k;V)=[d k], with value zero for d<k. For g≥0 let
     A_g(V)=[s+g s] Z(s+g;V).
By counting pairs of an s-subspace within an (s+g)-subspace, this equals [d s][d−s g] when d≥s. Let
     F_M(V)=Σ_{g=0}^M (−1)^g 2^{g(g−1)/2} A_g(V).
The elementary truncated q-binomial identity for h>0 gives
   Σ_{g=0}^M (−1)^g 2^{g(g−1)/2}[h g]
        = (−1)^M 2^{M(M+1)/2}[h−1 M]   if M<h,
        =0 if M≥h.
For h=0 it equals 1. The identity follows immediately by induction on M using [h g]=[h−1 g−1]+2^g[h−1 g] (or by subtracting the adjacent partial sums). Hence, for I(V)=1{dim V=s},
        F_{2m+1}(V)≤I(V)≤F_{2m}(V).
All F_even≥I≥0. Also for M≥2 even,
    0≤ F_M−I≤F_M−F_{M−1}=2^{M(M−1)/2} A_M.            (7)

For a single uniform symmetric B, use §2, Gaussian binomial product, and fixed g with s,n−s→∞:
 2^{T(s)} E[2^{g(g−1)/2} A_g(ker B)]
       → 2^{−g}/(C_∞ C_g).                              (8)
Indeed the Gaussian factor [s+g s]=[s+g g]∼2^{sg}/C_g while E Z(s+g)∼2^{−T(s+g)}/C_∞. The remaining exponent after multiplying is −g. The same expression is bounded uniformly by C_∞^{-2}2^{-g}, using the upper Gaussian estimates; in particular tails are summable. Thus the probability of exact corank s is asymptotic to κ2^{-T(s)}, where
 κ=C_∞^{-1} Σ_{g≥0}(-1)^g 2^{-g}/C_g
   = ∏_{j≥1}(1−4^{−j})^{-1}.                            (9)
For the last equality, let f(z)=Σ z^g/C_g for |z|<1. The coefficient identity (1−z)f(z)=f(z/2) and iteration give f(z)=1/∏_{j≥0}(1−z2^{-j}); at z=−1/2 this is 1/∏_{j≥1}(1+2^{-j}), yielding (9). This also gives a direct proof of the rank-count constant without requiring a separate theorem on nonsingular symmetric forms.

Now take r diagonal shifts at pairwise distance at least L with L/s→∞ (a fixed arbitrarily large separation constant suffices for fixed sieve truncation). Apply (3) to k_i=s+g_i with fixed g_i≤M. Every normalized mixed moment of the signed sieve terms then factors asymptotically into the individual limits (8), uniformly in the chosen separated shifts. Write V_i=ker(B+D_i). For M even,
 0≤∏_i F_M(V_i)−∏_i I(V_i)
   ≤ Σ_{j=1}^r [2^{M(M−1)/2} A_M(V_j)] ∏_{i≠j}F_M(V_i).
This follows by telescoping products and (7); all upper factors nonnegative. Dividing expectations by 2^{-rT(s)}, using (3),(8) on the finitely many terms, the upper product tends to S_M^r with S_M=C_∞^{-1}Σ_{g≤M}(-1)^g2^{-g}/C_g, and the displayed error has limsup bounded by r(2^{-M}/(C_∞ C_M)) S_M^{r−1}. Let M→∞ through even integers. By (9) this proves the desired uniform joint exact-corank estimate
  P(dim V_i=s for every i=1,…,r)
          =(1+o(1)) κ^r 2^{-rT(s)}                    (10)
for shifts separated by L/s→∞. For upper bounds alone in intermediate-distance estimates we may use (3) with all g_i=0, so for minimum distance ≥C_r s,
      P(dim V_i≥s for all i) ≤ C'_r 2^{-rT(s)}.          (11)

## 6. Local clusters: a close-pair and far-extension estimate

We next prove probability estimates that exclude neighboring marked diagonals without needing to assume their independence. Throughout the central regime s→∞, n∼s²/2. We will use a separation scale J=floor(n^{4/5}); hence J/s→∞, J=o(n), and a Hamming ball of radius J has cardinality 2^{o(n)}.

### 6.1. Two nearby shifts

For two shifts at Hamming distance h≥1, translate B to assume the first shift is zero and write D for their difference. Let H be its support of size h; projection onto H is denoted π_H.

If U=ker B has dimension exactly s and B+D also has kernel dimension s, let V=ker(B+D) and r_H=rank π_H U. Then U∩V=U∩ker D has dimension s−r_H. By symmetry, for u∈U,v∈V, u^T Dv=u^T Bv=0, so π_H V lies in the orthogonal complement of π_H U of dimension h−r_H. The restriction π_H:V→F_2^h has kernel U∩V. Thus
         s=dim V≤s−r_H+h−r_H,
               so r_H≤h/2.                             (12)
For 1≤h≤3s/2 this is a strong necessary condition. For a uniform s-subspace of F_2^n, the probability rank π_H≤floor(h/2) is at most C(h+1)2^{-hs/8}. To see this, a uniform s-subspace is the column span of n-by-s independent uniform entries conditioned on full column rank; that conditioning has probability→1. An h-by-s iid matrix has probability of rank r at most C 2^{−(h−r)(s−r)} (choose image and map, Gaussian bound). For r≤h/2 and h≤3s/2 we have h−r≥h/2 and s−r≥s/4, proving the estimate by summing at most h+1 terms. It follows from §2 that the expected number of s-subspaces U annihilated by B with this required projection rank is at most
        C(h+1)2^{-T(s)} 2^{-hs/8}.                      (13)

For intermediate h≥3s/2 a second bound uses pairs of kernel subspaces without requiring exact corank. Fix an s-subspace U annihilated by B, and let r_H=s−u, u≥0. For any s-subspace V annihilated by B+D, the common subspace U∩V of dimension j must lie in U∩ker D of dimension u, and V must be contained in the subspace {v: U^T Dv=0} of dimension n−r_H. There are at most
  [u j][n−r_H−j, s−j]
       ≤ C² 2^{j(u−j)+(s−j)(n−r_H−s)}
choices for V with this intersection dimension; for the upper bound we relax exact additional intersection when counting but keep the true dimension j when using its required equations. Conditional on B annihilating U, the probability of Bv=Dv for the remaining s−j independent directions is at most
      2^{−(s−j)(n−s)+(s−j)(s−j−1)/2}
by the quotient version of §2 (zero if infeasible). Combining exponents bounds the conditional expected number of V with this j by
      C² 2^{-T(s)+su−j(j−1)/2}.
Averaging U over uniform s-subspaces, its projection deficiency u has probability≤C2^{−u(h−s+u)}, by the same rectangular rank count. Sum u and j (at most (s+1)² terms). For h≥3s/2, the maximum over u≥0 of u(2s−h−u) is at most s²/16, or zero if h≥2s. Multiplying by E Z(s;ker B)≤C2^{-T(s)} yields
   E[Z(s;ker B) Z(s;ker(B+D))]
       ≤ C(s+1)² 2^{-T(s)} 2^{-7s²/16}.                 (14)
Indeed −T(s)+s²/16≤−7s²/16. This is not intended as an asymptotically sharp pair estimate; its exponential saving suffices because the intermediate pairs have h=O(s).

### 6.2. Extension by far groups, uniformly conditional on the close block

We require (13),(14) in the presence of additional far-shift kernel conditions. Here is the uniform extension statement with a proof, to avoid a hidden independence assumption.

Let the initial block be one kernel subspace U of dimension s with any prescribed condition depending ONLY on its basis rows on some coordinate set H of size h=O(s), or two s-subspaces U,V for shifts D_0,D_1 whose difference is supported on H. Fix r' additional groups with specified subspace dimensions k_i=s+O(1). Assume their shifts are pairwise separated by at least J/2, and each is separated from all initial-block shifts by at least J/2. Then the expected number of ordered tuples consisting of a valid initial block and one kernel subspace per additional group is at most
   O_{r'}(1) × (expected count of initial block alone)
                       × ∏_{i=1}^{r'} 2^{-T(k_i)}.       (15)
For the single initial subspace its extra condition must be invariant under basis change (as our rank projection condition is). All constants may also depend on the fixed O(s) bound on h, but no dependence on the actual shifts/row assignments. We prove (15) by comparing counts at fixed initial-block data.

Represent the initial subspace(s) by ordered columns. In the two-subspace case fix their exact internal relation space W_0 and choose a basis of their joint column span by selecting some of the original columns; let m_0=s for one initial group, or m_0=2s−dim W_0 for a pair. W_0 has zero intersection with each original basis block; otherwise it cannot occur. For fixed W_0 the remaining original initial columns are fixed linear combinations of the selected m_0 columns. Freeze all their row values on H. Consistency of their B prescriptions with W_0, and mutual symmetry for the two groups, depend ONLY on the H rows: subtract the common shift D_0 from B (uniformity unchanged), so their diagonal group bits coincide outside H; all cross consistency equations are zero outside. In the single group case consistency is automatic, and we froze any extra condition within H as requested. If frozen data fail, there is no valid tuple. If they pass, every assignment of the m_0 selected columns outside H is admissible as far as these initial consistency equations are concerned. The count of exact W_0 arrays is between (1−o(1))2^{(n−h)m_0} and 2^{(n−h)m_0}, uniformly: full column rank m_0 on exterior rows already ensures the exact relation space, and a uniform exterior rectangular matrix has this rank with probability≥1−2^{m_0−(n−h)}. Each valid array has probability p_n(m_0) of satisfying the initial B constraints.

Now add K_1=Σ k_i columns, total K=m_0+K_1. Freeze also their rows on H, summing later over at most 2^{h K_1} assignments. On the n−h exterior coordinates the m_0 selected original initial columns form a SINGLE group with the same diagonal mask, and the new groups retain their respective masks. Intergroup differences restricted to exterior have Hamming distances≥J/2−h, tending to infinity much faster than K=O(s). Cross compatibility equations for any chosen distinct groups take the form of §3 on exterior rows with constants fixed by the inside-H values. In the two-initial-group case each selected column was an actual column of one of the original subspaces, so its cross equation with a new column is a required symmetry condition, with exactly this common exterior mask. We may ignore any extra conditions for the eliminated initial columns (only an upper bound). Let E_0=m_0 K_1+Σ_{i<j} k_i k_j.

If the total selected columns have full rank K, their number outside H is at most (1+o(1))2^{(n−h)K−E_0}, by §3 uniformly over frozen values, and probability of B satisfying all prescribed constraints is at most p_n(K). Summing extra inside values and comparing to the initial block count, then dividing by ∏ |GL(k_i,2)| for new basis representations, gives the ratio at most
  (1+o(1)) 2^{nK_1} p_n(K) 2^{−E_0}/
                         [p_n(m_0)∏ |GL(k_i,2)|]
      =(1+o(1))∏ 2^{-T(k_i)}/C_{k_i}.                  (16)

If the total selected columns have exact relation space W of dimension j≥1, it has trivial intersection with every block (the collapsed initial block is independent of dimension m_0 by exact W_0). Its consistency on exterior rows gives exactly the same conditions W+P_l W and frequent-mask penalty (5) among the collapsed groups, now with L=J/2−h. Remove the relation pivots and all mask-specific pivots as in §4.2. Under uniform counting of row-consistent exterior arrays the remaining free columns are independent uniform exterior vectors; freeze the inside values (even if some violate W; for upper count we may ignore those violations). Their cross equations still have prescribed constants and separated masks; §3 bounds their probability by (1+o(1))2^{-E_0+O_{r'}(Kj)}. The actual rank class has B probability at most p_n(K−j). Compared to the upper direct contribution, the sum of all dimension-j losses therefore has ratio bounded by
  O(1) 2^{j(K−j)} 2^{−(n−h)j−c_{r'+1}(J/2−h)j}
       [p_n(K−j)/p_n(K)] 2^{O_{r'}(Kj)}
      ≤O(1)2^{h j−c_{r'+1}(J/2−h)j+O_{r'}(Kj)}.
Its sum for j≥1 is o(1), because J≫s and h,K=O(s). (For no extra group this case is vacuous.) This proves (16) up to a bounded factor uniformly for each initial relation space and H-row assignment. Divide by the original ordered basis factor for the initial group(s) on both sides and sum their frozen data; the ratio estimate compares to their actual valid count lower bound as above, not to an unjustified conditional uniform law of B. Since C_{k_i}≥C_∞>0, (15) follows. □

The same exterior counting argument handles r'=0 trivially, so all subsequent estimates include a single marked-representative case.

### 6.3. Expected mixed tuples with a close extra mark

Call a diagonal marked if its completion has EXACT corank s. Fix r marked representative shifts with pairwise distance≥J. Consider one extra shift at a positive Hamming distance h≤J/3 from a specified representative. It is at distance≥2J/3 from every other representative. We bound the probability all r+1 shifts are marked by splitting h:

* For 1≤h≤3s/2, the designated representative must have a kernel U of dimension s whose projection on H has rank≤h/2, by (12). Ignore the actual extra mark and count at least one such U, plus an s-kernel subspace for each other representative. Apply (15) with the single conditioned block and (13). The joint event has probability≤C_r(h+1) 2^{-rT(s)}2^{-hs/8}.
* For 3s/2<h<C_r^* s, with C_r^* any sufficiently large fixed constant, use both close kernel subspaces as the initial block and the other representatives as the far groups. Equations (14),(15) bound the joint event by C_r(s+1)² 2^{-rT(s)}2^{-7s²/16}.
* For C_r^*s≤h≤J/3, all r+1 shifts have separation at least C_r^* s. Choose C_r^* large enough for (11) with r+1 and bound the joint probability by C_r 2^{−(r+1)T(s)}.

Since the ordered r representative shifts have at most 2^{nr} choices, and the extra shift at distance h has binom(n,h) choices, the expected count of such marked mixed tuples (for any of r choices of close representative) is o(1). Indeed 2^{r(n−T(s))}=O_r(1). In the first range the remaining sum is at most C_r Σ_{h≥1}(h+1)(n2^{-s/8})^h=o(1) because s≫log n. In the second range there are at most 2^{O_r(s log n)} potential close shifts, while 2^{-7s²/16} dominates that bound and the polynomial factor. In the third range the Hamming ball of radius J/3 has 2^{o(n)} shifts (J=n^{4/5}=o(n)), multiplied by 2^{-T(s)}=2^{-n+O(1)}. This proves the required single-close-neighbor estimate, including r=1. In particular the probability of ANY pair of distinct marked shifts within distance J/3 tends to zero.

## 7. Poisson convergence of diagonal completions

Define I_d indicator of exact corank s at shift d and N=Σ_d I_d. From (9),
               E N = (κ+o(1))2^{n−T(s)}.                (17)
Let N' count only isolated marked shifts, those with no OTHER marked shift within Hamming distance J/3. Section 6.3 at r=1 gives P(N'≠N)→0.

We compute the falling factorial moments of N' for every fixed r≥1. For the upper bound, every ordered r-tuple of isolated marked shifts has pairwise distances>J/3, so (10) applies uniformly to these tuples if we ignore their isolation conditions. There are at most 2^{nr} shifts, giving
      E (N')_r ≤ (1+o(1)) κ^r 2^{r(n−T(s))}.
For the lower bound, restrict to ordered r-tuples of shifts at pairwise distances≥J, and require their marks. Such tuples have count (1−o(1))2^{nr}: the exceptional pairs have at most 2^n times the cardinality 2^{o(n)} of a Hamming J-ball, hence exponentially small fraction of all ordered tuples. By (10) the expected count of these marked tuples is (1+o(1))κ^r2^{r(n−T(s))}. If any such tuple fails to consist of isolated marks, it has one extra marked shift at a positive distance≤J/3 of one representative; all representatives are far. The total expected number of these mixed tuples is o(1) by §6.3. Therefore
                 E (N')_r → (κ2^a)^r
along n−T(s)→a. The factorial moments are exactly those of Pois(κ2^a). By the standard method of moments for nonnegative integer-valued variables this implies N'⇒Pois(κ2^a) (Poisson has a moment-generating function in a neighborhood of zero, so is moment-determinate; bounded moments follow from factorial moments of successive orders). Since N=N' whp, N has the same limit, proving (2).

Note that this isolates local close pairs before the moment argument. Merely showing far tuple asymptotics and rare close pairs would not justify all ordinary factorial moments of N; the mixed estimates in §6 are the necessary extra argument. We have not asserted those ordinary high moment limits unconditionally, only the distributional convergence and mean (17).

## 8. Transfer to the inversion walk and closed profile

Let t=n−s, X an n-by-t iid uniform binary matrix (columns are the n-characteristic vectors of the inverted subsets). The change from the starting tournament is the strict upper triangle of XX^T, exactly as in Ai [1, Proposition 2.2]. With probability ≥1−2^{-s} this X has full column rank, by a union bound over nonzero vectors in F_2^t annihilated by X. Conditional on full rank, XX^T has rank t: X is injective and X^T surjective. Its symmetric bilinear form is nonalternating because u^T XX^T u is the parity of coordinates of X^T u, not identically zero by surjectivity and t≥1 (true throughout this limit).

Moreover XX^T is uniform over all nonalternating symmetric matrices of rank t. The full-column-rank distribution of X is invariant under left GL(n,2), inducing congruence B↦PBP^T. This action is transitive on nonalternating symmetric matrices of any fixed positive rank t. For completeness, quotient by the radical (or choose a linear complement) to reduce to a nonsingular symmetric bilinear form. If nonalternating it has a norm-one vector, permitting an orthogonal splitting of a one-dimensional [1] block. Repeat until any remaining part is alternating; it has a decomposition into hyperbolic pairs. One existing norm-one vector e and a hyperbolic pair x,y can be replaced by the orthonormal triple e+x, e+y, e+x+y, since each has squared norm 1 and mutual pairing 0. Absorb the hyperbolic pairs one at a time this way. Thus the full form is congruent to diag(I_t,0), and all such ranks lie in one orbit. Finiteness and invariance establish uniformity. No distributional assertion is made on the negligible rank-deficient X event.

For a uniform off-diagonal binary array A (equivalently a uniform tournament relative to the reference), let M(A) be the number of diagonal completions to nonalternating rank t. Let N(A) count all rank t completions; this is exactly N_s(B) of §1 if a uniform independent diagonal is added to A to form B, since summing over every further diagonal shift gives the identical collection of completions. The possible alternating completion is the single zero-diagonal matrix. Its rank t event has probability tending to zero: for a uniform alternating matrix, expected number of s-subspaces in its kernel is
  [n s] 2^{-ns+s(s+1)/2}≤ C_∞^{-1}2^{-s(s−1)/2}→0
by the alternating form analog of the free-entry count in §2, and rank t implies at least one. So N−M∈{0,1}, P(N≠M)→0 and E(N−M)→0. From (2),(17) it follows that M⇒Pois(λ), E M→λ>0 along n−T(s)→a.

The diagonal projection of a uniformly chosen nonalternating symmetric rank-t matrix has Radon–Nikodym derivative M(A)/(E M(A)) relative to uniform A: there are M(A) matrices above each array, each equally likely. Therefore the conditional full-column-rank inversion walk has TV distance
           (1/2) E_{A uniform}| M(A)/(E M)−1 |.           (18)
The unconditional walk differs from this conditional law by at most 2^{-s} in total variation. Since M nonnegative, convergence in distribution to Pois(λ) together with convergence of its first moment implies uniform integrability (for example truncate at a bounded continuity threshold and subtract the truncated expectation from the converging means). Thus (18) tends to (1/2) E|Z/λ−1| for Z∼Pois(λ). Because E Z=λ, this equals E[(λ−Z)_+]/λ. Writing m=floor λ and using E[Z 1_{Z≤m}]=λ P(Z≤m−1), one gets
      E[(λ−Z)_+]/λ=P(Z≤m)−P(Z≤m−1)=P(Z=m).
This is the explicit expression in (1); it holds also if λ is an integer, because the term Z=λ then contributes zero. If a_n ranges over a bounded set of integers, the asserted o(1) approximation follows by applying the established convergence on every constant-a subsequence, of which there are finitely many possible a. Together with Ai's previously proved outer limits, this resolves the bounded central profile. □

## 9. Prior and verification

[1] Jiangdong Ai, *Triangular cutoff threshold for the inversion walk on tournaments and the state space of restricted inversions*, arXiv:2603.01368v3, https://arxiv.org/pdf/2603.01368v3 . Direct primary PDF Theorem 1.1, Proposition 2.2, §7(1) (p14): the triangular threshold n−T(s) diverging in either direction is established; bounded n−T(s) case explicitly left open. Some web copies display an earlier title or cutoff-at-n analysis; we use the current v3 full text, not the earlier version. This work claims only the exact bounded central regime and its underlying Poisson diagonal-completion theorem.

[2] Noga Alon, Eli Powierski, Michael Savery, Alex Scott and Christopher Wilmer, *Invertibility of digraphs and tournaments*, SIAM J Discrete Math 38 (2024),327–347, original mixing question §8 and low-rank symmetric matrix approach previously established. The encoding and general threshold are not novelty claims. Standard Gaussian binomial formulas and finite-field symmetric bilinear classifications likewise prior; they are reconstructed above as needed.

[3] Classical random symmetric matrix rank laws over finite fields, including the limiting nonsingularity probabilities, are established in prior work such as the paper *Symmetric random matrices over finite fields* https://user.math.uzh.ch/maples/maples.symma.pdf . We use only the elementary exact containment counts and sieve, providing an independent derivation of the large-corank asymptote and its required joint extension. The marginal rank-probability law is not a discovery claim.

Independent direct WRS gate across the current catalog found zero for exact source 2603.01368 and inversion-walk tournament triangular central profile; random symmetric diagonal rank-deficiency Poisson found one unrelated GHZ rank-and-marked-matching paper. Internal exact source identifier search zero. Conventional exact title/author and relevant probability/model searches identify [1] and related classical rank distributions, not the central Poisson diagonal-completion profile. This is provisional priority screening, not a certificate of first priority. No external peer review, author confirmation, or Lean verification. The proof is analytic/combinatorial; no empirical fit is used. Small critical n can exhibit pronounced finite-size clustering, so direct extrapolation from small n without the close-pair argument would be misleading.

The separate exact finite `checker.py` (2,348 bytes, SHA256 7f0cebd333a5e923c08e484922c6c5d4ac6e408af1469199ca2d0b5caefc341c) independently checks 165 truncated q-binomial identities through h≤15, 20 complete symmetric rank distributions via exact uniform enumeration through n≤5, and 12 full-column-rank Gram likelihood-ratio comparisons at n≤5,t≤3. All passed. These checks verify finite identities, not the asymptotic dependency estimates; those are justified by the proof.

Two fresh independent skeptical internal mathematical audits of the exact 35,722-byte candidate (SHA256 7d027288c895e324b40d84d6642e6351b167484cdacde9bad3893f954feea52b) both passed: `audit-geometry.md` (10,244 bytes, SHA256 b22d24cb9f63dc5526adf985e4bcd973d65d2a203691cea9ba80c49d92204c52) and `audit-predual2.md` (11,638 bytes, SHA256 70dfd7b312debb6f7aa1e6f6a78b0be435d31c74dc8f861e9bac975c96e6357d). This version changes reviewed status and finite checker descriptions only; mathematical proof unchanged.

**End reviewed manuscript.**
