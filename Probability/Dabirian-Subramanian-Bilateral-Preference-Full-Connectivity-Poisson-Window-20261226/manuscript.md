# The exact O(1) connectivity window for bilateral preference random graphs

Mathematical resolution of the explicit remaining connectivity-window question of H. Dabirian and V. Subramanian, *Connectivity of a family of bilateral preference random graphs*, J. Appl. Probab. 63 (2026), 552–579, DOI 10.1017/jpr.2025.10051; arXiv:2209.05677 §1 Open Problems. They prove the original La–Kabkab logarithmic threshold but leave a gap of order √log(n) log log(n) on either side of log n. We establish the exact integer-window Poisson law and connectivity probability. This is a distinct substantial source question from the companion degree-law theorem; preserve independently, not a minor refinement. Independent internal mathematical audit passed; publication priority and external review remain provisional.

## 1. Model and theorem

Let LK(n,k) be the graph on n vertices obtained from independent Uniform[0,1] undirected pair weights, retaining an edge iff its weight is among the k smallest incident weights at both ends. All logarithms natural. Let I_n be the number of isolated vertices. If k is an integer with k−log n bounded, then

    d_TV(Law(I_n), Poisson(n e^(-k))) → 0,
    P(LK(n,k) connected) = exp(−n e^(-k))+o(1).                 (1)

With high probability all non-isolated vertices lie in one component. More generally if k−log n→+∞, connectivity holds whp, and if k−log n→−∞, it fails whp. Thus the critical window has width O(1) at exactly k=log n, with the necessary integer-lattice interpretation: along any sequence for which k−log n→c, connectivity tends to exp(−e^(-c)). This strengthens the published logarithmic-scale result and closes its stated remaining gap. No diameter, hitting-time process distribution, or nonuniform weight correlations are claimed.

## 2. Poissonized independent-rank kernel: the key exponential factor

For integer h≥1 define f_h(t)=P(Poisson(t)≥h) for t≥0 and F_h(t)=∫_0^t f_h(u)du. With Γ_h the hth arrival of a unit-rate Poisson process,

    F_h(t)=E[(t−Γ_h)_+].

For the first k arrival times T_1<...<T_k of a unit-rate Poisson process, let

    J_k=E∏_{j=1}^k f_k(T_j)
        =1/(k−1)! ∫_0^∞ e^(-t) f_k(t) F_k(t)^(k−1)dt
        =1/k! ∫_0^∞ e^(-t) F_k(t)^k dt.                        (2)

The first integral conditions on T_k=t, where the preceding k−1 times are the ordered points of iid uniforms on [0,t]. The second follows integration by parts from derivative of F_k^k; boundary terms vanish since F_k≤t. This kernel corresponds to the ideal independent neighbor-rejection probabilities for a root's first k candidate edges. We prove
    
    J_k ∼ e^(-k) as k→∞.                                       (3)

Jensen gives F_k(t)≥(t−k)_+, so J_k≥e^-k exactly. Since EΓ_k=k, VarΓ_k=k, the Lipschitz function x↦(t−x)_+ also gives the upper bound

    F_k(t)≤(t−k)_+ +√k.                                        (4)

For t≤k the contribution to (2) is at most k^(k/2)/k!, negligible compared with e^-k by Stirling. For k<t≤1.5k, substitute u=t−k+√k in the upper bound (4). The integral divided by k! is at most e^(-k+√k) P(Γ_(k+1)≤0.5k+√k), negligible compared with e^-k by the usual exponential Gamma lower-tail estimate (sum of independent mean-one exponentials). For t≥1.5k, F_k(t)=t−k+E[(Γ_k−t)_+], and a Gamma upper-tail Chernoff estimate plus Cauchy–Schwarz gives
    
    E[(Γ_k−t)_+]≤ E[Γ_k 1{Γ_k>1.5k}]
                 ≤ (EΓ_k²)^1/2 P(Γ_k>1.5k)^1/2
                 ≤ C k e^(-c k).

Since t−k≥k/2, this means F_k(t)^k≤(t−k)^k (1+O(e^-ck))^k=(1+o(1))(t−k)^k uniformly there. This proves (3). Truncating the product expectation in (2) to T_k≤C k for any sufficiently large constant C does not change (3), because its omitted contribution is at most P(T_k>Ck)≤exp[−k(C−1−log C)].

We will also repeatedly use the elementary bound, valid for integers H with k/2≤H≤k and m≥k/2 but m≤k,

    (1/m!)∫_0^∞ e^-t F_H(t)^m dt ≤ 2e^(-H+√k)                 (5)

for all sufficiently large k. Indeed F_H(t)≤(t−H)_+ +√H. The part t≤H is at most H^(m/2)/m!≤exp(−c k log k) uniformly in these ranges (Stirling); the part t>H after shifting u=t−H+√H is at most e^(-H+√H). This proves (5).

## 3. Uniform finite-binomial to Poisson comparison

Throughout the rest of the proof k=log n+O(1), and r will be a fixed positive integer. All constants may depend on r but not n. For M=n−O_r(k) trials, scaled edge weight t/n with 0<t≤C k, and integer H∈[k/2,k], we need a *relative* approximation to the failure probability:

    P(Bin(M,t/n)≥H) = (1+o(1/k)) f_H(t),                     (6)

uniformly over M,H,t in these ranges. An analogous relative bound for finite order-statistic densities is also needed.

For a Poisson(t) probability mass at j, the binomial/Poisson mass ratio is
    
    (M)_j/n^j ⋅(1−t/n)^(M−j) e^t

for 0≤j≤M. Its upper bound is exp(O_r(k²/n)) uniformly over all j (and zero for j>M): use (M)_j/n^j≤exp[−j(j−1)/(2n)] and (1−t/n)^(M−j)≤exp[−(M−j)t/n]. The resulting exponent is bounded by O_r(k²/n) because the quadratic in j is maximized at j≈t+1/2 and n−M=O_r(k). For j≤C'k with fixed C', Taylor expansions of the factors (each denominator near 1) give lower bound exp(−O_{r,C'}(k²/n)), uniformly t. Choose C' much larger than C and 3. The relative contribution of Poisson masses j>C'k to the tail j≥H is ≤exp(−c k) uniformly in t≤Ck and H≤k. For instance the ratio to the mass at H (which is in the tail) is bounded by t^(j−H)H!/j!; for j≥C'k its log is bounded above by a strictly negative constant times k using Stirling and C'≫C, and the consecutive ratios ≤C/C'<1 sum the remainder. If H smaller than k/2 only strengthens this bound, but we need only the stated range. More directly for t tiny the same monotone ratio in t is maximized at Ck. Taking C' large enough makes the exponent any desired negative multiple of k. Thus summing the uniform mass bounds gives relative error O(k²/n)+O(e^-ck)=o(1/k). At t=0 both tails zero; this does not affect any integration. This proves (6).

For the first h order statistics of n−r independent uniform weights (scaled by n), h=k−O_r(1), the density of the hth scaled weight T_h is
    
    [(n−r)_h/n^h] ⋅ t^(h−1)/(h−1)! ⋅(1−t/n)^(n−r−h).

Uniformly 0≤t≤Ck this equals (1+O_r(k²/n)) e^-t t^(h−1)/(h−1)! by Taylor expansion. Conditional on T_h=t, preceding h−1 ordered weights are sorted independent uniforms on [0,t]. These statements follow from standard order-statistic density and conditional uniformity. All comparisons are relative rather than merely total variation, which would be insufficient for exponentially rare isolation.

## 4. Joint rare isolation: exposure of r roots and candidate vertices

Fix a set S of r distinct roots. For each root i, expose its n−r edges to vertices outside S, and let C_i denote the first k outside vertices by increasing weight, with ordered scaled incident weights T_{i,1},...,T_{i,k}. Across roots these arrays of weights are independent, and the ordered label lists are independent samples without replacement of k labels from n−r outside labels, independent of the ordered weights. All root-root edges and all edges between outside vertices remain independent of this exposure. Write C_set=∪ C_i.

Choose a constant C>0 sufficiently large depending on r and put E_T={T_{i,k}≤Ck for all i}. By a binomial lower-tail Chernoff bound for the nth-order analogue of the Gamma tail, choosing C so C−1−log C>r+3 yields
    
    P(E_T^c)≤ r exp[−k(C−1−log C+o(1))]=o(e^(-r k)).         (7)

For example the number of outside weights less than Ck/n has mean (n−r) Ck/n∼Ck, and the standard binomial exponential lower-tail bound gives the indicated exponent. This event concerns outside order statistics only.

Let L=rk−|C_set| be the number of repeated occurrences of candidate labels across root lists, and let R be the number of edges between vertices of C_set whose weight is ≤Ck/n. Given all labels, R is binomial with ≤(rk)^2/2 trials and probability Ck/n, independent of the exposed root stars. For all l,a≥0,

    P(L≥l)≤(C_r k²/n)^l,
    P(R≥a|labels)≤(C_r k³/n)^a.                               (8)

For L use sequential exposure of the ordered samples, each new draw having conditional probability ≤rk/(n−r−k) of a label used by a preceding root. A union bound over l positions among rk and iterated conditional probabilities give the first inequality. The second is the usual binomial factorial bound. These also show that L≥k/4 or R≥k/4 has probability superexponentially small in k, hence o(e^-rk). We work henceforth on E_T and L,R<k/4.

Also consider two further “bad small edge” events:
- B_S: some root-root edge has weight ≤Ck/n.
- B_cross: some vertex u belonging to a candidate set C_j but not to C_i, i≠j, has its edge to root i of weight ≤Ck/n.

The root-root event is independent of all root-outside edges and C_set internal edges and has probability O_r(k/n). Conditional on all ordered top-k outside weights and their label lists and on E_T, the other outside weights of root i are independent uniform on (T_{i,k}/n,1). Thus each queried cross-root edge not in C_i has conditional probability ≤Ck/(n−Ck) of lying below Ck/n. By union bound
   
    P(B_cross | top-k arrays/labels) = O_r(k²/n)              (9)

uniformly on E_T. The same top-array conditioning makes the unexposed cross-root weights independent of outside-to-outside edges upon which R and the rank counts below will depend.

Call the exposure *good* if E_T holds, L=R=0 and neither B_S nor B_cross occurs. We next obtain both sharp isolation on good exposure and an upper bound strong enough to discard all bad exposures *relatively*.

## 5. A uniform upper bound on no cross edges, even on bad exposure

Let A_S be the event that no LK edge joins S to its complement. For every root its first h=k−r+1 outside edges are certainly among its actual first k full-star edges, since at most r−1 edges go to other roots. Thus on A_S all those h candidate edges per root are rejected by the corresponding outside vertex.

If a candidate occurs in several of these required lists, retain just one rejection requirement and drop the others; choose the retained occurrence by a deterministic rule depending only on the ordered label lists. For root i let L_i denote how many of its h requirements are thereby removed; Σ L_i≤L. For each remaining candidate vertex u, its outward edge rank count includes at most R small edges to other candidates C_set and at most r−1 edges to other roots. On E_T, rejection of its required edge of scaled weight t therefore implies at least

    H=k−R−(r−1)

edges of weight ≤t/n to vertices outside S∪C_set. These remaining edges form disjoint independent families across distinct candidate vertices, and are independent of all root stars and edges internal to C_set. Each count is Bin(M,t/n), with M=n−r−|C_set|=n−O_r(k). In the ranges L,R<k/4, H≥k/2 for large k.

Conditioning on the top arrays, candidate labels, internal C_set edges, any outside root weights revealed, and root-root edges, an upper bound on the probability of A_S is therefore a product of these binomial survival probabilities, one per retained requirement. By (6) the product is at most (1+o(1)) times the corresponding product of f_H(t), uniformly over all such arrays, since at most rk factors occur. The rank variables used in this bound are independent of B_S and B_cross after top-array exposure; we have explicitly dropped all other-root contributions to the rank count by subtracting r−1.

We integrate for each root. Among its first h−1 scaled order statistics at least h−1−L_i requirements survive after possibly dropping the requirement at its hth point. Put m_i=h−1−L_i≥k/2 for large k. Retain any m_i surviving factors and drop any extra factors (all ≤1). Conditional on T_h=t, the first h−1 are sorted uniforms on [0,t]. Any product of m_i of their f_H values is bounded by the sum over all subsets of size m_i of the products, which is symmetric in those h−1 uniforms. Therefore its conditional expectation is at most binom(h−1,L_i)(F_H(t)/t)^(m_i). On E_T, T_h≤Ck. We can drop the condition on T_k (keeping T_h≤Ck) to upper-bound its integral. The order-statistic density comparison of §3, followed by t^L_i≤(Ck)^L_i, gives the root's integral at most

    (1+o(1)) (C k)^(L_i)/L_i! ⋅ 1/m_i! 
                          ∫_0^∞ e^-t F_H(t)^(m_i) dt
       ≤ 3 (C k)^(L_i) e^(-H+√k),                             (10)

by (5). Importantly this bound does not charge e^{Θ(k)} per dropped requirement; it incurs only one factor Ck. Labels (including their ranks) are independent of order arrays, and R independent of them given labels, so the root integrals multiply in this upper bound. We obtain for fixed label configuration and R=a, after integrating top arrays on E_T,
    
    P(A_S,E_T | labels,R=a) 
      ≤ C_r e^(-r k +r a + C_r√k) (C k)^L                     (11)

in the ranges L,a<k/4. Here the conditioned R value changes only the deterministic threshold H, and all the binomial variables outside S∪C_set retain their law. The upper proof did not rely on any particular root-root or cross-root weights, so it remains valid uniformly conditional on root-root weights. If we also restrict to B_cross, whose conditional probability given the top arrays is bounded by (9) and which depends only on other root weights, the integrated bound gets an additional O_r(k²/n) factor. Similarly restriction to B_S multiplies the bound by O_r(k/n), since it is independent. The conditional independence needed here is exactly that outside-to-outside rank variables in the bound exclude every root and every candidate, not an unqualified independence of actual rejection indicators.

By (8), the conditional expectation weights in (11) yield the following aggregate bounds. For L≥1 or R≥1 within the truncated ranges, summing over their possible values (use P(L=l)≤P(L≥l) and analogous conditional bound for R) gives, relative to e^-rk,

    C_r e^(C_r√k) Σ_{l,a≥0,l+a≥1}
                   (C_r k³/n)^l (C_r e^r k³/n)^a = o(1),     (12)

since k=log n+O(1). Constants absorb the (Ck)^l and e^{ra} from (11). The omitted ranges L≥k/4 or R≥k/4 and E_T^c are already o(e^-rk). The same summation including l=a=0 shows P(A_S,E_T,L,R<k/4)≤e^-rk e^{O_r(√k)}. Multiplying by either factor from (9) or B_S then yields o(e^-rk). We have proved

    P(A_S and exposure not good)=o(e^-rk).                    (13)

In particular we have controlled the contribution of overlapping candidate lists and shared rank edges at the scale of the rare event, rather than discarding them merely because they have unconditional probability o(1).

## 6. Sharp joint isolation on good exposure

On good exposure root-root edges are all above Ck/n, so no root-root edge is proposed. Each root's actual first k edges are exactly its outside candidates. Candidate sets are pairwise disjoint; their internal edges are all above Ck/n; and each candidate's edges to other roots are also above Ck/n. Thus its rejection of its root edge of scaled weight t is equivalent to at least k small edges among its M=n−r−rk independent outside-to-(outside noncandidate) edges. These remaining rank sets are disjoint across all rk candidates. Consequently all roots being isolated on good exposure is the product of their k rejection probabilities, conditional on top arrays, labels and the good edge exposures.

We carefully integrate the good-exposure weights. The probability of disjoint candidate labels is 1−O_r(k²/n), independent of top order statistics by their uniform labeling. Given disjoint labels and top arrays on E_T, the conditional probability of all extra good events (B_S absent, B_cross absent, R=0) is 1−O_r(k³/n) uniformly, by the same independence and union bounds as above. These events involve only the already exposed edges and are independent of remaining rank sets. By (6) with H=k, the product of binomial rejection probabilities is (1+o(1))∏_{i,j} f_k(T_{i,j}) uniformly. Thus the total probability of all roots isolated and good is
    
    (1+o(1)) ∏_{i=1}^r E[1{T_{i,k}≤Ck} ∏_{j=1}^k f_k(T_{i,j})].

The order-statistic density comparison in §3 and (2)–(3) show each factor ∼e^-k, because conditional preceding weights have the same uniform-order law as in (2) and truncation T_k≤Ck is negligible on its exponential scale. Hence
    
    P(all r specified roots isolated and exposure good)
                         ∼ e^(-r k).

All r isolated implies A_S, so (13) adds only o(e^-rk) from non-good exposure. We conclude for every fixed r≥1 that

    P(all r specified roots isolated) ∼ e^(-r k).              (14)

This is the main joint rare-event calculation.

## 7. Poisson isolates

By exchangeability,
    
    E (I_n)_r = (n)_r P(all r specified roots isolated)
              = (n e^-k)^r (1+o(1))

for each fixed positive integer r. Since k−log n bounded, n e^-k lies in a fixed positive compact interval. Along every subsequence for which n e^-k→λ, these factorial moments converge to Poisson(λ) factorial moments. The standard method of moments (nonnegative integer variable, moment-determinate Poisson) gives weak convergence. For nonnegative integer-valued laws, weak convergence to an integer-valued law implies total variation convergence: point probabilities converge by using half-integer continuity intervals, and finite tails are tight. Thus along that subsequence TV to Poisson(λ) tends to zero, as does TV of Poisson(n e^-k) to Poisson(λ). Every subsequence has a further such subsequence by compactness. This proves the first assertion of (1), with drifting lattice parameter n e^-k. In particular P(I_n=0)=exp(−n e^-k)+o(1).

## 8. Exclusion of all other small components

Fix any size r≥2 independent of n. For S to be a connected component of that size, it must have no cross edges (A_S) and at least one retained root-root edge. On E_T every root's actual kth edge has weight ≤ its kth outside weight ≤Ck/n. Thus such an internal edge forces B_S. Our proof of (12) summed over all L,R gives a crude integrated upper bound e^-rk e^{O_r(√k)}; restricting to B_S multiplies it by O_r(k/n), by independence as already justified following (11). The discarded E_T^c, L≥k/4, R≥k/4 probabilities are o(e^-rk), uniformly for the fixed r. Therefore

    P(S is a component) = o(e^-rk),

since e^{O_r√k}k/n→0. Summing over at most n^r choices of S, with n^r e^-rk=O_r(1), shows whp no component of size r. This holds simultaneously for any fixed finite collection of r≥2. We have not assumed any independence between different candidate components.

## 9. Exclusion of components of larger sizes by the ER sandwich

We use the established Erdős–Rényi sandwich strategy of La–Kabkab and Dabirian–Subramanian (preprint Thm 5.2), with direct choices of constants allowing k=log n+O(1) rather than just fixed t log n. For p_-=0.1 k/n and p_+=5 k/n, Chernoff bounds show whp the kth incident weight at every vertex is between p_- and p_+. In fact counts at p_- have means ∼0.1k, so the probability any one reaches k is exp[−k(log 10−1+0.1+o(1))], with rate >1. Counts at p_+ have means ∼5k, so probability any one falls below k is exp[−k(5−1−log 5+o(1))], also rate >1. A union over n works as k=log n+O(1). The graphs G_- and G_+ of weights at most p_- and p_+ satisfy G_-⊂LK⊂G_+ on this event (strict ties null). 

A component of size m≤n/2 in LK must contain a spanning tree of G_+ edges, and no cross edge of G_-. The weights used by any given spanning tree and cross edges are independent. Cayley's formula and union bound therefore give on the sandwich event an upper probability of some such component of size m bounded by

    binom(n,m) m^(m−2) p_+^(m−1) (1−p_-)^(m(n−m))
       ≤ [n/(5 k m²)] (5e k)^m exp(−.05 k m),

using binom(n,m)≤(en/m)^m and n−m≥n/2. For large n, 5e k exp(−.05 k)≤n^(-.04). Summing the geometric bound for all m≥50 up to n/2 gives o(1). Together with §8 for sizes 2,...,49 this excludes all nontrivial components of size at most n/2 whp. On the same event I_n is tight by §7, so fewer than n/2 vertices are isolated whp, and therefore a unique nontrivial component of size >n/2 must exist and contain every nonisolated vertex. The graph is connected iff there are no isolates on this high-probability event, proving the second assertion of (1).

Finally LK is monotone increasing in k for the same fixed weights. If k−log n→∞, compare from below with floor(log n+C) for any fixed large C, and then let C→∞ in (1). If k−log n→−∞, compare from above with floor(log n−C) and similarly let C→∞. Integer rounding changes e^(-k) by bounded factors only in these comparisons. This proves the two outer regimes.

## 10. Source, priority and scope

Dabirian–Subramanian arXiv:2209.05677 §1 explicitly leave a gap of order √log(n) log log(n) around k=log n; preprint Thm4.1 and Thm5.3 and final paper establish the original La–Kabkab conjecture at the leading logarithmic scale. Their approach uses sufficient relative-permutation conditions for isolation and an ER sandwich for large components, and is credited. The new argument is the joint independent-rank kernel (2) after relative rare-event control of all overlaps and shared rank edges; the saddle around 2k yields the exact coefficient e^-k, not merely log probability. Poisson isolated vertices, exclusion of all remaining components at the source gap, and the exact limiting connectivity expression follow. The ER sandwich and spanning-tree union bound are prior mechanisms (source Thm5.2). No claim of originality for them.

Conventional direct source and author/title/isolated-vertex Poisson critical-window searches on 26 Dec 2026 found original source and its final publication, no matching full O(1) theorem. Exact internal repository check 2209.05677 was empty at beginning of this research program. Specialist archives not asserted checked; priority remains provisional. No external acceptance, Lean formalization or peer review. Source's remaining diameter question is not resolved by this theorem. 

References:
- H. Dabirian and V. Subramanian, Connectivity of a family of bilateral preference random graphs, J. Appl. Probab. 63 (2026), 552–579, DOI10.1017/jpr.2025.10051; arXiv:2209.05677, https://arxiv.org/pdf/2209.05677 .
- R. La and M. Kabkab, original bilateral preference random graph model and leading connectivity conjecture (2015), as cited in source.
- Classical Gamma/Poisson process identities, binomial Chernoff bounds, Cayley spanning-tree count, and Poisson method of moments.