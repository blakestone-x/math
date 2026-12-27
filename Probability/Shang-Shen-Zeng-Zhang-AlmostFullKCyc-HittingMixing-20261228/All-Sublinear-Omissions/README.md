# Almost-full-cycle hitting-time mixing for every n−k=o(n): exact transfer-matrix removal of the logarithmic loss
Independently audited strengthening of the 19170B near-full predecessor by another lane, whose exact overlap-support insertion/parity/count induction is credited and unchanged. This note derives a new exact legal coloring expansion rather than its approximate merge-of-cycles inequality. No full Conj1.5 or first near-full case claim.

## Primary and prior
Shang–Shen–Zeng–Zhang, *Hitting time mixing for random k-cycles*, arXiv:2607.19658v1 July22 2026, https://arxiv.org/pdf/2607.19658v1, PDF p4 Thm1.4 n−k=o(√n), Conj1.5 all 2≤k≤n−1 parity mixture. Latest abstract v1 verified. Predecessor private manuscript `Shang-Shen-Zeng-Zhang-RandomKCycles-Conjecture1-5-AlmostFullCycles-Exact-HittingTimeMixing-NMinusK-ONearLinear-RelativeHiddenColorSwitching-CountPath-Parity-Companion-Review-20261228.md` 19170B gives m=o(n/√log n) by relative switching and log cycle-count; I independently cold reviewed and passed it. We use its §§2.1,3–6 and improve only key color smoothing bound. Source Eq1.1 left multiplication equivalent to predecessor's right by inverting each iid cycle and final product; all touching sets unchanged. Standard color transfer matrix, cycle-index factorial moments and source two-step full-cycle convolution prior; exact coefficient reduction below derived independently. Current exact source and live repository prior screen same as predecessor, no claim first unconditional source proof. Direct conventional exact searches found only source and background; direct live registry checked again before release; priority remains provisional.

## 1. Exact coefficient factorization for hidden A,B colors
Fix N, a,b≥0, c=N−a−b>0 and a permutation π on N sites. Uniformly choose disjoint ordered color classes A,B,C sizes a,b,c. g_0(π)=probability there is no directed edge A→B. For a single N-cycle denote g_*=g_0(ρ), independent of labeling. Let H(π;a,b,c) be the numerator number of legal colorings; dividing by multinomial N!/(a!b!c!) gives g_0. For a particular labeled N-cycle, define h(N;a,b,c)=H(ρ;a,b,c)>0. Mark one of its c C sites. A legal cyclic word between consecutive C sites has the form B* A* with arbitrary nonnegative lengths in each gap: any A before a B forces an adjacent prohibited A→B. Conversely all such gap words are legal. With N choices of marked site, independent weak compositions of a and b into c gaps, each unmarked coloring counted c times, therefore exactly
 h(N;a,b,c) = (N/c) binom(c+a−1,a) binom(c+b−1,b).             (1)

For formal weights x,y,z on colors, ordered A,B,C, the transition matrix
 T = [[x,0,z],[x,y,z],[x,y,z]]
assigns weight of destination color on allowed edge and 0 on forbidden edge. A labeled permutation cycle of length l contributes tr(T^l) (a product over directed edges counts each vertex exactly once), and independent cycles factor. The matrix has rank at most2 and characteristic polynomial t(t²−(x+y+z)t+xy). Work in R(z)[[x,y]] formal series, with roots λ_+=z+O(x,y), λ_-=O(xy), unique by implicit function or binomial expansion about z≠0; λ_+λ_-=xy. Then for EVERY l≥1, tr T^l=λ_+^l+λ_-^l, including fixed points. For cycle set C(π) (each actual cycle regarded as a separate member even with same length), let |S|_v=Σ_{cycle∈S} length. Exact formal identity:
 ∏_{cycle∈C(π)} tr T^length
   = Σ_{S⊆C(π)} (xy)^{|S|_v} λ_+^{N−2|S|_v}.            (2)
If |S|_v>min(a,b), its coefficient in x^a y^b z^c vanishes because λ_+ is a formal unit with nonnegative powers of x,y even for negative exponent. Otherwise L=|S|_v≤min(a,b), N−2L=c+(a−L)+(b−L)>0. Since λ_-^(N−2L) contains factor (xy)^(N−2L), its coefficient x^(a−L)y^(b−L)z^c vanishes (sum of x,y exponents =N−2L−c<N−2L). We may replace λ_+^(N−2L) by tr(T^(N−2L)) for that coefficient. Homogeneity means the coefficient in z is unambiguous (or set z=1 from the beginning; the total weight degree is fixed after the adjustment). Thus
 H(π;a,b,c)=Σ_{S⊆C(π), L≤min(a,b)} h(N−2L;a−L,b−L,c).   (3)
This exact integer identity holds for all N and every a,b with c>0. It also holds for c=1 (formula still counts marked site), and trivial a=0 or b=0 sees only empty S.

By (1) each nonempty subset term relative to h(N;a,b,c) is
 R_L=(N−2L)/N · (a)_L/(c+a−1)_L · (b)_L/(c+b−1)_L,
with (u)_L descending factorial. Denominator factors≥c when L≤min(a,b). Thus R_0=1 and 0≤R_L≤r^L where r=ab/c². In particular every π satisfies the stronger one-sided pointwise estimate
 1 ≤ g_0(π)/g_* ≤ ∏_{cycle∈C(π)}(1+r^length).           (4)
There is no log N and no need to bound g_* away from zero.

## 2. Error over uniform parity and monochromatic exclusion
For uniform unrestricted permutation, let S be invariant subset of size L. For each fixed label subset Q of size L, P(π(Q)=Q)=L!(N−L)!/N!=1/binom(N,L), hence expected number of invariant subsets of size L is exactly one. A union of cycles is exactly such invariant subset. Consequently
 E∏_{cycles}(1+r^length)=Σ_{L=0}^N r^L.
For either parity class expectation of any nonnegative variable ≤2 unrestricted expectation. Combining with one-sided lower (4) gives exact uniform estimate
 E_{U_s}|g_0/g_*−1|≤2Σ_{L≥1}r^L≤2r/(1−r), r<1.       (5)
For the later exclusion estimate need bounded L². For r≤1, (1+r^l)^2≤1+3r^l. For uniform permutation, factorial moments of cycle counts C_l satisfy E∏_l (C_l)_{k_l}≤∏_l l^{-k_l}, by counting ordered disjoint cycles (equal when Σ lk_l≤N, zero otherwise). Expand products of (1+3r^l)^{C_l} to obtain
 E_{U_s}(g_0/g_*)² ≤2 exp(3Σ_{l≥1}r^l/l)=2(1−r)^{-3}.   (6)
In particular absolute bound for r=o(1). This also independently controls exceptional unlikely cycle structures.

Now optionally forbid cycles entirely in B only, or both A and B. Under conditioning on no A→B, predecessor's exact color-switching bound §2.1, valid for a+b=o(N), gives probability a specified length-l cycle is all B at most (C b/N)^l (zero if l>b). Briefly, swapping an unpinned B vertex with any unpinned C vertex without A predecessor preserves all constraints, at least N−2a−b−pinned choices; inverse choices≤b, and sequential pins≤b. Hence conditional exclusion probability ≤S_b(π)=Σ_l C_l(π)(C b/N)^l. Same for A. Cycle factorial moments yield E_{U_s} S_b²=O((b/N)²): offdiagonal marked pair counts≤1/(lj), same-single additional term Σ (C b/N)^{2l}/l. With g(π) probability of no prohibited edge and no requested monochromatic cycles, Cauchy–Schwarz using (6) gives
 E_{U_s}[(g_0−g)/g_*] ≤ (E(g_0/g_*)²)^{1/2}(E S_b²)^{1/2}
      = O(b/N)
or O((a+b)/N) with both excluded. Combining (5) and r=O(ab/N²), and normalizing by E_{U_s}g (relative error ≤same L¹ bound and positive eventually), TV between gU_s/Eg and uniform parity is
 O(ab/N²+b/N) for B exclusion only,
 O(ab/N²+(a+b)/N) for both.                            (7)
Uniform absolute constants when a+b=o(N). This is exactly predecessor's smoothing lemma with logarithm removed, now based on exact transfer-root factorization.

## 3. Repaired full sublinear-omission theorem
Let 1≤m=n−k=o(n), k≥2. For iid uniform k-cycles X_t chronological product, untouched count d_t, untouched set D_t, H_t=(d_1,...,d_t), τ=min{t:d_t=0}. Then uniformly over every finite feasible history H_t and specified D_t, t≥2,
 d_TV(L(X_t|H_t,D_t), uniform product parity on [n]\D_t fixing D_t)
    ≤ C[1/n+m/n+(m/n)^2],                            (8)
thus O(m/n+1/n). Consequently conditional on every feasible count history at τ the stopped permutation is close to same-parity uniform on whole [n], uniformly; unconditional law is o(1) in TV from parity mixture of τ. The entire random finite count history and stopped permutation likewise has joint TV o(1) from corresponding history+conditional parity uniform. This is all k=n−o(n), not full Conj1.5.

Proof uses predecessor overlap-support combination exactly. Two initial cycles restricted to common C of size c≥n−2m are independent c-cycles; product within O(1/c) of even uniform by hook Fourier estimate. Their independent exclusive chains insert B* A* between C sites; both exclusive-only cycles forbidden. Conditional final D_2, two exclusive sets hidden uniform disjoint equal size a=b=m−d_2, c≥n−2m, N≥n−m. Averaging partitions gives the tilt of (7) with both exclusions (constant legal-count normalization by relabeling). Initial error O(1/n+m/n+(m/n)²). 
Given prior H_t,D_t and next support, X_t independent of future choices conditional history. Replace by comparison parity uniform at existing error. Conditional only on H_{t+1},D_{t+1}, previous untouched D_t is uniformly distributed among supersets with fixed size, by label symmetry; hence B=D_t\D_{t+1} newly touched set, and A old touched labels omitted by next k-cycle, are hidden uniform disjoint classes sizes b=d_t−d_{t+1}, a=m−d_{t+1}, c≥n−2m. Uniform-on-old-parity times new uniform cycle has exact law uniform among compatible permutations (no A→B, no B-only cycles, A-only allowed): each allowed output π and each full c-cycle β_C determine unique pair by restricting π_C, choosing α_C=π_Cβ_C^-1 and recovering B/A chains. Averaging colors again gives (7) B exclusion. Incremental error ≤C[mb/n²+b/n]. Sum b over steps ≤m (including idle b=0 exact), total additional error O((m/n)²+m/n). This proves (8) uniformly over arbitrary finite t. Since k≥2, τ<∞ a.s. by simple union bound. Conditioning count history to τ gives D_τ=empty, event determined by history; average uniform error to get stopped parity mixture. No exact parity probabilities claimed outside source ranges and no conditioning on full untouched-set history.

The improvement is deterministic relative color count identity (3), which removes all dependence on number of cycles logarithmic in n via the exact expected invariant-subset count. It is stronger than predecessor m=o(n/√log n), uses no new asymptotic coupon times and is not merely a different bound for fixed m. Scope remains all m=o(n) only; for m=Θ(n), constants do not vanish and method as proved gives no full conjecture.
