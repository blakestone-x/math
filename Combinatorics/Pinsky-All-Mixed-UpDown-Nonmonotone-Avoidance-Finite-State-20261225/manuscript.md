# All mixed periodic up/down subsequences of 132-avoiding permutations: exact algebraic distributions, computable mean constants and laws of large numbers

Mathematical manuscript, December 25, 2026. Passed two internal independent mathematical cold audits (director and Taranenko2). No human external proof verification, Lean formalization or priority adjudication claimed. Extends Pinsky's special patterns UD, UUD and UUUD to every mixed finite periodic up/down word, gives exact finite-size distributions by a finite algebraic system and computes the limiting slope as a real algebraic number. The ordinary uniform-permutation repeating-pattern literature and the earlier three-pattern avoidance recursions are credited, not claimed anew.

## 1. Problem and result

Let w=w_0...w_(ell-1) be any nonempty word on {U,D} of length ell, with both U and D present. Indices/phases are modulo ell. For a permutation pi, define L_w(pi) to be the largest length k ell+1 of a subsequence whose consecutive comparisons equal w^k for an integer k≥1; use L_w=0 if no complete copy. This is the convention of Ross G. Pinsky, *Longest subsequence for certain repeated up/down patterns in random permutations avoiding a pattern of length three*, Discrete Math.349(2) (2026),114784, arXiv:2411.11482v2, https://arxiv.org/pdf/2411.11482v2. Pinsky treats expectations for UUD and UUUD in uniform 132-avoiding permutations, asymptotic slopes 3/7 and 4/11 respectively; alternating UD was already known to have slope 1/2. This manuscript extends to all mixed words by a uniform finite-state method rather than claiming the special constants anew. We exclude pure monotone words here. The original article states this as a special-case investigation rather than an explicitly named conjecture for all words.

**Theorem.** Fix w containing both letters. For the uniform pi_n in Av_n(132) there exists a positive real algebraic number mu_w, explicitly computable by a finite polynomial system, such that
    L_w(pi_n)/n → mu_w in L^2 and in probability,
    E L_w(pi_n) ~ mu_w n,  Var L_w(pi_n)=o(n²).
The entire bivariate ordinary generating function
    Σ_(n≥0) z^n Σ_(pi∈Av_n(132)) u^{L_w(pi)}
is effectively algebraic over Q(z,u). In particular every finite-n probability can be computed exactly by coefficient enumeration. No claim of practically small state complexity in ell is made.

The same holds for each of the four nonmonotone forbidden patterns 132, 231, 213, 312 by reversal/complement symmetry, with corresponding transformed periodic word and the same means up to the symmetry. No statement about both monotone forbidden patterns 123 and 321 is made. No general CLT or large deviations are claimed.

## 2. Catalan decomposition and phase maxima

Every 132-avoider of nonzero length has the unique maximum decomposition pi=L · n · R. Every value in L exceeds every value in R: otherwise a left value smaller than right along with n forms 132. Conversely any pair of 132-avoiders L,R gives a valid permutation by taking L on the |L| largest values below n, R on the |R| smallest, maximum between them. An occurrence of 132 cannot cross this split because a 132 occurrence has the first value smaller than both later values; the cross values of L>R and root n exclude it. Recursively this is a bijection with ordered binary trees (each child can be empty), whose count C_n=(1/(n+1)) binom(2n,n). C(z)=Σ C_n z^n satisfies C=1+zC² and C(1/4)=2.

For a nonempty permutation pi and phase p∈Z/ell define A_p(pi) as the largest number of comparisons in any nonempty subsequence following the infinite periodic w beginning at phase p. Every number j between zero and A_p is feasible, by truncating such a subsequence to its first j+1 elements. Let M(pi)=max_p A_p(pi). For the empty permutation use a separate EMPTY symbol with M=0, no feasible nonempty subsequence.

For all phases p,q,
    A_q ≥ A_p − (ell−1),                                    (1)
because one may delete the first r points of a maximizing subsequence, where 0≤r≤ell−1 and q≡p+r, if r≤A_p; if r>A_p the lower bound A_q≥0 suffices. Consequently the vector A_p−M has each component in [−ell+1,0], at least one zero.

The completed length satisfies
    L_w(pi) = ell floor(A_0(pi)/ell)+1 if A_0(pi)≥ell, otherwise 0.
From (1) we have |L_w−M|≤2ell (including empty), so M is an adequate asymptotic statistic; exact L extracted from phase state below.

## 3. Exact max-plus merge rule

For pi=L · n · R, call the three consecutive blocks L, singleton n, R. The intrinsic comparison within the singleton has max zero at every phase. When a subsequence traverses two different blocks, its bridging sign is:
    L→n: U,    L→R: D,    n→R: D.                            (2)
These signs are independent of chosen endpoints by maximum decomposition. A subsequence uses some nonempty subset of these three blocks in their natural order, and makes exactly one bridge comparison between consecutive used blocks. For a given initial phase p, enumerate all such subsets, and enumerate a residue r_i in {0,...,ell−1} for the number of comparisons within each used block. The starting phase on block i is determined by p, the earlier residues and earlier bridge counts; the ending phase before the next bridge is also determined. Discard the candidate unless every bridge letter equals the required w letter via (2), and each used block is nonempty. For block with starting phase q and residue r, its maximum possible within-block comparison length is
    K(q,r)=A_q−((A_q−r) mod ell),                           (3)
where mod is least nonnegative residue. If K<0, discard. This maximum exists by truncation. Sum the K values and the number of bridges, and maximize over the finitely many candidates: the result is exactly A_p(pi).

To see equality rather than an upper bound, any subsequence induces one of the enumerated subsets and residues. Replacing each used block's subsequence by another with largest length of that residue preserves bridge-phase requirements and bridge signs, because absolute comparison order between distinct blocks is independent of endpoints. Conversely any feasible listed choices concatenate actual subsequences. Thus exact. Empty L/R candidates cannot use them and singleton residue only zero.

## 4. Finite state reduction and bounded toll

Fix threshold T=6ell. Define state s(pi) for nonempty pi to be the triple
  (min(M,T), M mod ell, (A_p−M)_(p=0,...,ell−1)).
Also use EMPTY. There are finitely many states, at most 1+(T+1)ell^(ell+1) (not all attainable). We prove that from the two child states one can determine the parent state and the toll
    tau=M(pi)−M(L)−M(R)                                    (4)
exactly, without knowing either uncapped large M. This is the key finite-state step.

Call a child large if M≥T. By (1), every phase of a large child has A_p≥ell−1, so all residues in (3) feasible. Each value K on that child has the form M + offset with offset determined solely by child state (since subtraction depends only on M mod ell, offset and r). A small child's M is known exactly, so all of its K values and feasible residues known. Empty status known.

We now show that when optimizing for **any** initial phase p, a maximizing candidate never omits a large child. If L,R nonempty with min(M_L,M_R)≥3ell, start inside L at phase p. Its A_p≥M_L−ell+1. Since w has at least one D, trim at most ell−1 comparisons from this longest subsequence to make the next required letter D; enough comparisons exist because M_L≥3ell. Bridge directly L→R by D, then take a maximal right subsequence starting at the next phase, with at least M_R−ell+1 comparisons. The total is ≥M_L+M_R−3ell+4, exceeding max(M_L,M_R)+1. But any candidate omitting one child uses at most the other child and root, hence at most that latter bound. So both children must be used. If one child is large and other M<3ell, the candidate using only large child is feasible at every p and has at least 6ell−ell+1=5ell+1 comparisons, whereas omitting it uses at most M_other+1≤3ell. If other empty, omission uses at most the singleton (zero comparisons). Thus omission impossible in all cases. This argument needs D in w; both letters are assumed to match the mixed-word problem, pure words not treated.

For exact merge, discard all candidates omitting any large child. Every remaining candidate includes its full M contribution once per used large child, with residual determined by state. Subtract M_L+M_R from each candidate; included large magnitudes cancel, omitted small magnitudes are known exactly, and all residues and feasible tests depend only on states. Therefore for each p,
   d_p=A_p(parent)−M_L−M_R
is computable from child states. Set tau=max_p d_p. Parent normalized offsets are d_p−tau; parent M mod ell derives from child residues plus tau. If both children small, exact parent M given by sum+tau so its cap computed. If at least one large, parent M≥that child M (its maximal subsequence is also a subsequence of parent) so parent cap T. This completes finite deterministic transition proof.

Equivalently implement directly with synthetic representative vectors: for each capped-large child use M'=T+(M mod ell), so true residue and offsets are preserved, construct A'_p=M'+offset_p. Then compute (3) and all candidate maxima, and use those outputs to infer normalized parent state and toll. The omitted-large argument holds for synthetic vectors too since it only uses offset bounds, feasible residues and (2); no synthetic vector need be realizable as actual permutation. For small/empty states use their exact data. Starting EMPTY and closing under all two-child transitions yields precisely attainable states, since each newly obtained state can be realized by combining actual trees realizing its two predecessor states. Thus exhaustive finite construction is effective.

Toll bound: any candidate uses at most both children and two bridges, so tau≤2. For lower bound, if one child empty use the other alone (or singleton). If both nonempty and M_L≥ell−1, choose maximizing phase in L, trim <ell to next D phase, bridge directly to R and use its maximal subsequence for resulting phase, which loses ≤ell−1 vs M_R. This gives M_parent≥M_L+M_R−2(ell−1)+1. If M_L<ell−1, use R alone, losing at most ell−2. Thus tau≥−2ell, universally and also for the singleton case. Consequently M(tree) is an exact additive functional: recursively summing (4) at every nonempty node with its pair of child states telescopes to M(tree) because M(empty)=0. Additive toll is uniformly bounded, determined by finite state of child subtrees.

## 5. Exact joint generating system and all finite-n distributions

Let S be finite attainable state set including EMPTY. Write transition i,j→s and integer tau(i,j) from §4. For s∈S let
    F_s(z,u)=Σ_(trees T with state s) z^{|T|}u^{M(T)}.
Individual coefficients polynomial in u with nonnegative exponents since 0≤M≤|T|−1 for nonempty T, M(empty)=0. Empty term F_EMPTY=1. Every ordered pair of child trees gives exactly one nonempty parent (so all other constants zero). By additive toll, exactly
    F_s(z,u)=1_{s=EMPTY}+z Σ_(i,j:transition(i,j)=s)
                                   u^{tau(i,j)} F_i(z,u)F_j(z,u).           (5)
Negative tolls produce Laurent monomials on right over Q(u); all actual resulting tree exponents nonnegative since they equal M(parent). This is an exact finite polynomial system over Q(u)[z], with unique formal power series solution in z from recursion on coefficient order. It defines algebraic series over Q(z,u): a standard formal implicit inverse theorem for polynomial systems applies because Jacobian in F at z=0 is identity. For clarity this can also be seen by local nonsingular zero-dimensional fiber over Q(u,z): at the germ z=0, Jacobian determinant has constant term 1, so the formal solution component has local dimension one over Q(u) and projection to z is generically finite; each coordinate is algebraic over Q(u,z). The algebraic implicit-function theorem is classical, not claimed new. Exact iteration of coefficient recursions in (5) works regardless of algebraic elimination.

For large state (cap T), phase 0 offset d=A_0−M and known r=M mod ell determine
   L_w=M+d−((r+d) mod ell)+1
because A_0≥T−ell+1≥ell. Thus replace its term F_s by u^{d−((r+d) mod ell)+1}F_s. For small state actual M known, calculate actual L_w by formula in §2, and replace term by u^{L_w−M} F_s. Empty term 1. Sum all terms gives exact bivariate generating function for completed lengths, algebraic as finite Laurent-monomial linear combination of algebraic F_s. In particular all finite-n distributions obtained by exact coefficients [z^n u^k]/C_n. This is a finite exact description for arbitrary periodic mixed word, unlike separate special-case recurrence bookkeeping.

## 6. Limit constant and law of large numbers

Define p_s=F_s(1/4,1), finite and nonnegative since total C(1/4)=2. Equation (5) at u=1 gives
   p_s=1_{s=EMPTY}+(1/4)Σ_(i,j→s) p_i p_j.                  (6)
This vector is coordinatewise least nonnegative solution: iterate right side from zero. At kth iteration partial tree sums over heights below k (empty first), hence converges monotonically to exact p by monotone convergence. Every other nonnegative solution dominates each iterate, hence dominates p. This characterizes p uniquely by finitely many rational equalities/inequalities with a universal quantifier over other nonnegative solutions. Real closed field quantifier elimination over Q gives a finite effective algebraic description of each coordinate; uniquely definable real numbers over Q by polynomial equations/inequalities are real algebraic. This proves exact algebraicity of p and of
   mu_w=(1/4) Σ_(i,j) tau(i,j) p_i p_j.                       (7)
The computation is exact in principle; no favorable algorithmic complexity in ell claimed.

We now prove probabilistically that (7) gives full mean and LLN, also avoiding any unproved analytic irreducibility assumptions on the finite state graph. Let unordered words denote ordered binary trees as above. For a fixed nonempty tree shape R of size k, let N_R(T_n) count the nodes whose full descendant fringe subtree is exactly R in a uniform size-n tree. Marking one occurrence and removing its subtree gives a tree of size n−k with a distinguished empty child location (external leaf). A full binary representation with n−k nonempty nodes has exactly n−k+1 empty children; substituting R there uniquely restores marked occurrence. Thus
    E N_R=(n−k+1) C_(n−k)/C_n, n≥k.
By Catalan asymptotic C_n~4^n/(sqrt(pi)n^{3/2}), E N_R/n→4^{-k}.

For two fixed nonempty shapes R,S of sizes k,j, mark ordered disjoint occurrences and remove both. A tree of size n−k−j has n−k−j+1 empty locations, choose an ordered pair of distinct locations. Unique substitution gives disjoint occurrences, count
   (n−k−j+1)(n−k−j) C_(n−k−j).
The normalized expectation divided by n² C_n tends 4^{-k-j}. Remaining overlapping pairs must be nested or identical, since fringe subtrees in a tree are nested or disjoint. Deterministically there are O((k+j)n) such pairs, because for each outer occurrence there are at most its fixed size many possible inner roots. Thus E(N_R N_S)/n²→4^{-k-j}. In particular every fixed N_R/n→4^{-k} in L². No need for general fringe-subtree limit theorem.

The total of these limiting fringe frequencies over all nonempty shapes is Σ_(k≥1) C_k 4^{-k}=C(1/4)−1=1. For any fixed finite cutoff K, the fraction of nodes with fringe size>K is 1−Σ_(1≤|R|≤K) N_R/n, whose expectation tends to tail Σ_(k>K) C_k 4^{-k}, vanishing as K→∞. Its square bounded by itself. Hence exact additive functional with bounded toll yields
    M(T_n)/n = Σ_(R nonempty) tau(R) N_R(T_n)/n
       → Σ_(R nonempty) tau(R)4^{-|R|}  in L²,
by finite sums plus uniform Cauchy tail estimate |sum omitted|≤2ell·(fraction large fringe). For parent with child states i,j, tau(R)=tau(i,j); R consists of root and two child trees. Absolute summability from bounded toll and total mass one gives sum equal (7) by product p_i p_j and root factor 1/4. Since |L_w−M|≤2ell, identical L² limit holds for L_w/n. Bounded toll, L_w≤n, and L² convergence entail expectation/n→mu_w and Var/n²→0. This proves all probabilistic claims aside from positivity; no nondegenerate CLT claimed.

## 7. Strictly positive slope for every mixed word

Choose a cyclic rotation w' of w whose last letter is D and whose first phase is immediately after that D. Choose one fixed 132-avoiding permutation rho of length ell having comparisons w'_0...w'_(ell−2); construction: split required comparisons at every D into maximal increasing runs, arrange each run increasingly, and arrange run blocks in strictly decreasing value sets (earlier run all values greater than every later run). This realizes every prescribed sign and avoids 132 since any ascent occurs within a run, so first smaller than third of alleged 132 forces them in same run and middle lies within same increasing run.

Let R be its unique Catalan tree shape. Distinct occurrences of that exact size-ell fringe subtree cannot nest, hence are incomparable. In the original 132 permutation each corresponding block is consecutive and a value interval. Between any earlier and later such fringe blocks, all values of earlier exceed all of later: at their least common ancestor, earlier lies within left and later within right, and maximum decomposition gave L>R. Therefore concatenate the rho subsequences through all these occurrences in permutation order; between consecutive blocks bridging sign is D=w' last letter. Their comparisons follow repeated w' except missing final bridge. This gives subsequence of length ell N_R. Delete at most ell−1 initial points to align with original w phase and at most ell−1 final points to leave whole periods, keeping at least ell N_R−2ell points if positive (trivial bound otherwise). Thus L_w≥ell N_R−2ell. Since N_R/n→4^{-ell} in L², mu_w≥ell 4^{-ell}>0. This also gives a direct explicit (very nonsharp) lower bound for every fixed mixed word. No assumption of abundance of arbitrary nonfringe patterns needed.

## 8. Symmetries, examples, and scope

Complement values exchanges U,D in every comparison and maps Av(eta) bijectively to Av(complement eta). Reversing permutation positions reverses comparison sequence and also swaps U,D, maps Av(eta) to Av(reverse eta). These generate the four-element orbit of the pattern 132, namely 132,231,312,213. For full repetitions w^k, reversal/complement turns sequence into exactly k repeats of transformed word (reversal and letter swap); complete length and 0 convention preserved. So all claims transfer to any of these four nonmonotone forbidden patterns and any mixed word. Pure words, arbitrary forbidden length, monotone 123/321 and unconditioned uniform permutations outside present theorem.

Regression computer method computes actual Catalan transition via finite phase vectors independently of tree shape. Exact transition test under synthetic large magnitude variants confirms finite truncation; fixed point numerical iteration of (6) from zero reproduces Pinsky slopes for UD (1/2), UUD (3/7) and UUUD (4/11), with truncation error rather than an exact numerical proof of those constants. Exact known constants from source credited. Additional finite-n regression checks compare merge against independent longest-subsequence dynamic program over all phases of enumerated 132 permutations; no proof relies on computation. State-count growth exponential in ell possible; exact real algebraic constant computation by elimination may be expensive, but theorem algorithm finite and universal.

## 9. Sources and prior limitation

Primary Pinsky arXiv:2411.11482v2 (2026 publication DOI10.1016/j.disc.2025.114784), treats specific patterns, maximum-split Catalan recursion already used explicitly in §§2–3. We credit known expectation constants and maximum decomposition. Standard longest alternating subsequence results, ordinary random permutation repeated-word theory, and classical finite algebraic systems are prior. The contribution asserted here is the uniformly finite normalized phase-state/toll proof for arbitrary mixed words in these four avoidance classes, exact algebraic full distribution GF, algebraic computable slope, positive LLN with self-contained fringe argument. This is a broad extension, not a claim to have solved a named conjecture omitted from source.

Internal repository exact identifier 2411.11482 zero. Conventional queries Pinsky repeated up/down arbitrary pattern, 132-avoiding repeated subsequences, Catalan tree all-patterns limits recovered source and ordinary random permutation work, no matching exact finite-state result. Direct WRS full index 12,635 document versions: source identifier, Pinsky repeated patterns subsequence and Pinsky up down pattern subsequence zero; broad 132 avoiding repeated subsequence 3 unrelated versions (non-nesting codes, k-Fibonacci avoidance, Hecke fibers). Direct Hexagon search Pinsky repeated up down, 132 avoiding repeated subsequence, 2411.11482, up down patterns Catalan each returned zero works. EvidencePress cached direct 454-paper metadata no relevant hit. No absolute novelty assertion; standard finite normalized max-plus methodology and fringe-subtree theory may have independent antecedents. Prior verification remains provisional; external proof verification has not occurred.


## Audit and exact computation provenance
- Original immutable candidate 21,607 bytes, SHA-256 5b492cee02d25e1e62ffebacc92be8d8129c0f0e7bdbcfbca2466facc3d12e59.
- Taranenko2 independent mathematical cold audit 9,032 bytes, SHA-256 17e35eb55aa6e73fd4129d7f4e84dafe36d8848e335f60965c02e95e54898e93, PASS.
- Director independent mathematical cold audit PASS.
- Finite-state engine Pinsky-All-Mixed-UpDown-Finite-State-Engine-20261225.py, 2,609 bytes SHA-256 6995a11d9cd9e4d3f0de6cd1497c5d39efbccacaaefca753c5fcfdf423169d05 (save as pinskyup_state_r4.py for regression import). Fixed-point numerical regression UD/UUD/UUUD matches known slopes within iteration truncation error. Numerical iteration is not an exact algebraic evaluation of those constants.
- Separately implemented subsequence dynamic-program regression Pinsky-All-Mixed-UpDown-Independent-Subsequence-Regression-20261225.py, 1,301 bytes SHA-256 f7f47714dc06697a51e1d6f2609c87b61f120e78c71cd820b62ebdcbb5ff2fde, author-side check (not an additional independent reviewer), all 32,500 cases for mixed word lengths 2..5 and all Av132 permutations n≤7 PASS.
- Only review status and audit/computation provenance have changed. The proof and exact scope are unchanged.
