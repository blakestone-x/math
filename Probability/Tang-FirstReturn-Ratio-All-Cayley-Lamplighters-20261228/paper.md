# Exact first-return ratio on all Cayley lamplighters and broad subexponential heat-kernel classes

**Two independent internal mathematical/source audits passed; external review and priority provisional.** Pengfei Tang, *Return probabilities on nonunimodular transitive graphs*, Electron. J. Probab. 27 (2022), Article 136, DOI 10.1214/22-EJP859, arXiv:2106.03174v2, https://arxiv.org/pdf/2106.03174. Conjecture 1.4 asks exact first-return/return ratio on every transient transitive graph. Section 6, Example 6.6 p20 (physical preprint page20), specifically identifies as unresolved all Cayley generating sets of lamplighter groups H wr Z, because only stretched exponential bounds with different constants are known after changing generators. We prove that these bounds suffice, indeed a considerably broader class of logarithmic return-rate comparisons suffices. This resolves that explicit lamplighter subquestion and all the ordinary polynomial-growth-base wreath product and fixed iterated wreath families below. It is not a full resolution of unrestricted Conjecture 1.4 or the distinct folklore uniform n^-3/2 upper bound formalized on Left to Solve.

**Prior and novelty scope.** Tang Prop6.1 already proves the exact ratio whenever the normalized return sequence has negligible middle convolution, Lemmas6.9–6.10 fixed-period adjacent ratios and finite spectral-edge Green sum, and Lemma6.2 gives examples with precise two-sided multiplicative return comparisons or a particular exp(-n/log n) decay. Tang expressly says Example6.6's looser two-constant exponential bounds do not yet give the needed middle bound in his argument. All of his existing cases and renewal theory are credited. Our new mechanism is the logarithmic concavity of negative log even return probabilities (elementary spectral moment fact), enabling the weaker log-comparison criterion and near-linear iterated logarithmic rates. Prior heat kernel inputs: C. Pittet–L. Saloff-Coste, *On the stability of the behavior of random walks on groups*, J. Geom. Anal. 10 (2000), 713–737, Thm1.1 (source [26]); D. Revelle, *Heat kernel asymptotics on the lamplighter group*, ECP 8 (2003), 142–154, https://projecteuclid.org/journals/electronic-communications-in-probability/volume-8/issue-none/Heat-Kernel-Asymptotics-on-the-Lamplighter-Group/10.1214/ECP.v8-1092.pdf, Thm1 for special generating sets; A. Erschler, *Isoperimetry for wreath products of Markov chains and multiplicity of selfintersections of random walks*, PTRF 136 (2006), 560–586, DOI 10.1007/s00440-005-0495-7, https://link.springer.com/content/pdf/10.1007/s00440-005-0495-7.pdf, Theorem2(1)–(4) p571, provides all four families' rates (their ~ denotes comparison after constant time rescaling, all we use). No claim new heat-kernel asymptotics.

Live exact source 2106.03174 / Tang Conjecture1.4 / lamplighter first return repository searches retrieve Probability/BIK-Open-Problems2-3-Bridge-Range-Sharp-Limsup-Tang-First-Return-1034; direct PRIOR-ART.md explicitly restricts exact limsup result and says no full ratio. Thus no internal overlap with current log-comparison theorem. Current conventional focused exact source/author and lamplighter first-return ratio searches (incl 2023–26) found no exact subsequent theorem; indexed WRS/certXiv/AIProofWatch/aiXiv source searches empty. Left to Solve arxiv-2106.03174 formal statement is different folklore n^-3/2 target, not this first-return subquestion. Specialist full archive priority still provisional. No external acceptance or Lean claim.

## 1. Statements

Take any locally finite connected infinite vertex-transitive simple undirected graph, simple random walk from root o, u_n=P(X_n=o), f_n=P(first positive return=n), and ρ=lim u_(2n)^(1/(2n)). Period d∈{1,2}. Assume transient. Put a_n=u_n/ρ^n and A_m=a_(2m), b(m)=−log A_m for integer m≥0. Then b(0)=0, b≥0 increasing and concave in the discrete sense.

**General middle-convolution criterion.** Suppose there is a positive nondecreasing function h on sufficiently large positive integers such that c h(m)≤b(m)≤C h(m) eventually for some 0<c≤C. Suppose either:

(I) h regularly varying of index β∈[0,1), and liminf_{m→∞} c h(m)/log m>1; or

(II) h(m)=m/L(m) with positive eventually increasing L(m)→∞, and there are integers K_m→∞, K_m≤m/2 such that L(K_m)/L(m)→0 and h(K_m)/log m→∞.

Then
 lim_{N→∞} sup_{n≥2N : n large, u_n>0}
   Σ_{k=N}^{n−N} a_k a_(n−k)/a_n = 0.                    (1)
Formally the displayed sup can be taken over n≥2N for all sufficiently large N; any finite early exceptions disappear. In particular Tang Conj1.4 holds on this graph:
 lim_{n→∞; d|n} f_n/u_n = [1−F(ρ^-1)]² = U(ρ^-1)^−2 in (0,1),      (2)
where U(z)=Σu_n z^n and F(z)=Σf_n z^n.

Case (I) includes all log rates n^β times slowly varying factors (0<β<1), and all polynomial two-sided heat-kernel bounds a_(2m) between constant multiples of m^−C and m^−c for c>1 (different powers allowed), by h=log m with appropriately reduced c>1. (The graph's transience is assumed in theorem, and follows from the provided decay if ρ≤1.) Case (II) includes e.g. L(m)=(log^{(j)}m)^a or (log^{(j)}m/log^{(j+1)}m)^a, arbitrary fixed j≥1, a>0, with iterated logarithms and arbitrary finite positive initial extension.

**Applications.** In standard group notation lamp H wr base A, with A infinite finitely generated of polynomial growth and H nontrivial finite or infinite finitely generated of polynomial growth, every Cayley graph from a finite symmetric generating set satisfies (2). In particular ALL finite-lamp H wr Z starting-generator choices, the explicit Tang Example6.6 subquestion. Also every Cayley graph of each fixed finite nesting of nontrivial finite H lamps over Z (base subsequently the previous wreath product), and every fixed finite nesting of Z-lamps over Z, satisfies (2). First return asymptotic is actual constant from its own generating function; no uniformity across generating sets is asserted. These families are amenable (extensions of amenable groups) and ρ=1 by Kesten, but the criterion itself also covers nonamenable graphs having the stated normalized rate. The all-transient conjecture outside these sufficient conditions remains open.

## 2. Spectral log concavity and an elementary deficit inequality

Let P be Markov operator on counting ℓ² of this regular graph, selfadjoint because undirected vertex-transitivity implies constant finite degree. Its norm ρ is the return spectral radius (standard transitive graph identity; also follows from spectral measures and trace of translates). Define even normalized return A_m=〈δ_o,(P²/ρ²)^mδ_o〉. The spectral theorem represents A_m=∫_[0,1] x^m ν(dx) for a probability measure ν. Thus A_m>0, A_0=1, nonincreasing, and Cauchy–Schwarz gives A_m²≤A_(m−1)A_(m+1). Taking negative logs yields increasing discrete concave b≥0 with b(0)=0. Extend linearly between integers for an ordinary increasing concave function.

For integer 0≤k≤m define
 Δ_m(k)=b(k)+b(m−k)−b(m).
Concavity from 0 gives b(m−k)≥(1−k/m)b(m). Hence
 Δ_m(k)≥b(k)−(k/m)b(m).                                (3)
Moreover Δ_m(k)=Δ_m(m−k) and is nondecreasing in k on [0,m/2], as discrete increments
 Δ_m(k+1)−Δ_m(k) = [b(k+1)−b(k)]−[b(m−k)−b(m−k−1)]≥0
 for k+1≤m−k. At last midpoint ceiling the symmetry is exact. Finally
 A_k A_(m−k)/A_m = exp(−Δ_m(k)).                        (4)
These elementary facts are the mechanism: only rough two-constant upper/lower bounds on b, not exact asymptotic constants or refined heat kernel local limits, are needed.

## 3. Case (I): sublinear regular variation

Fix 0<η<c small; in β=0 choose η and η'>0 sufficiently small that liminf (c−η)(1−η')h(m)/log m>1, possible by hypothesis. For β>0 any fixed η<c suffices since h/log→∞.

Use Potter bound for positive regularly varying h with index β: for any fixed ε∈(0,1−β) there are M,D such that h(m)/h(k)≤D(m/k)^{β+ε} for all m≥k≥M. Choose small δ∈(0,1/4) so C D δ^{1−β−ε}≤η. Then whenever M≤k≤δm,
 (k/m)b(m)≤ C D (k/m)^{1−β−ε} h(k) ≤ η h(k).
Therefore by (3)
 Δ_m(k)≥(c−η)h(k).                                    (5)
For k between floor(δm) and m/2, monotonicity gives Δ_m(k)≥(c−η)h(floor(δm)) for large m. For β>0, uniform convergence theorem for regular variation implies h(floor(δm))/h(m)→δ^β>0, hence central sum of at most m terms is O(m exp(−c' h(m)))→0. For β=0 h(floor(δm))/h(m)→1, so Δ_m(k)≥(c−η)(1−η')h(m) eventually and central sum also tends to zero by our exponent margin >1.

For the two outer middle portions, (5) and symmetry bound the sum for N≤k≤δm and m−δm≤k≤m−N by 2Σ_{k≥N}exp(−(c−η)h(k)), which tends to zero since its terms are ≤k^−(1+ε0) eventually for some ε0>0. If m is only moderately large, the central bound still tends to zero uniformly over m≥2N by convergence as m→∞; it is independent of N. Combining yields
 lim_{N→∞}sup_{m≥2N} Σ_{k=N}^{m−N} A_k A_(m−k)/A_m=0.    (6)

For the basic stretched exponential h(m)=m^β, no regular-variation theorem needed: (k/m)b(m)≤C(k/m)^{1−β}k^β, choose δ as above. In particular source Example6.6's polynomial multiplier m^{1/6} and different exponential constants both disappear into c m^{1/3}≤b≤C m^{1/3}; the result proves exactly the inequality Tang said he could not deduce.

## 4. Case (II): near-linear logarithmic rates

For m large and M≤k≤K_m, using monotonicity of L and L(K_m)/L(m) small,
 (k/m)b(m)≤ C k/L(m)≤ (c/2) k/L(k)=(c/2)h(k).
Thus Δ_m(k)≥(c/2)h(k). For central K_m≤k≤m/2 use monotonicity, obtaining Δ_m(k)≥(c/2)h(K_m), making the central sum O(m exp(−c h(K_m)/2))→0. For outer middle portions use 2Σ_{k≥N}exp(−c h(k)/2), whose summability follows if h(k)/log k→∞. Under the stated (II) assumptions this last property indeed holds: h is nondecreasing and K_m≤m/2, hence h(m)/log m≥h(K_m)/log m→∞. Therefore (6) again holds uniformly.

For concrete L, let log_j denote j-fold iterated log and exp_j inverse, with m sufficiently large. For fixed 0<θ<1 choose
 K_m=floor(exp_j((log_j m)^θ)).
Then K_m≤m/2 eventually, log_j K_m∼(log_j m)^θ, K_m exceeds any fixed power of log m eventually: log K_m=exp_{j−1}((log_j m)^θ)+o(1) and loglog m=exp_{j−2}(log_j m) when j≥2; exp(x^θ)/x→∞ and iterating exp preserves the divergence, and j=1 reduces to (log m)^θ/loglog m→∞. For L(m)=(log_j m)^a, ratio L(K_m)/L(m)∼(log_j m)^−a(1−θ)→0. For L(m)=(log_j m/log_{j+1}m)^a, ratio has additional θ^−a, still tends to0. Both L grow slower than any power and are eventually increasing; h=m/L increasing eventually. Thus h(K_m)≥K_m^{1/2} eventually and h(K_m)/log m→∞. This proves all stated near-linear cases with different multiplicative constants in b, unlike requiring precise heat-kernel equivalence.

## 5. Full period and exact ratio

For bipartite graphs u_odd=0. The nonzero middle sum n=2m therefore exactly equals (6) after rescaling cutoff N by ceil(N/2). If period 1, source Lemma6.9 (Woess) gives a_(n+1)/a_n→1. Thus a_(2j+1) is comparable to A_j by an absolute finite constant for all sufficiently large j, and denominator a_n comparable from below to A_floor(n/2). For n=2m or 2m+1, i=floor(k/2), j=floor((n−k)/2) satisfy i+j=m or m−1. Each term with both k,n−k≥N therefore bounded by C A_i A_j/A_m with i,j≥floor(N/2). The number of terms with any pair i,j is at most 2. If i+j=m−1, divide by A_(m−1) and multiply ratio A_(m−1)/A_m ≤exp(b(1)) (since b concave with increments nonnegative and nonincreasing), a harmless uniform constant. Thus the full middle sum bounded by a constant times the corresponding even-sequence middle sums of m and m−1, and (6) proves (1). All finite initial odd zeros irrelevant because k,n−k→∞ inside middle range and ratio lemma gives eventual positivity.

Tang Prop6.1 exactly uses (1) and concludes (2). We invoke that established source result; renewal analytic transform and ratio principle are not claimed new. All requisite assumptions hold (transitive locally finite connected transient), and source Lemma6.10 establishes U(ρ^-1)<∞ and F(ρ^-1)<1. Also U>1 by positive u_2, so inverse square lies strictly between0 and1.

## 6. All generating sets and concrete families

Source Example6.6 spells out the all-Cayley H wr Z question, invokes Pittet–Saloff-Coste Thm1.1 generating-set robustness, and gives two-constant exponential bounds for each graph. For nontrivial finite H this yields case (I), β=1/3, hence full ratio. This uses exactly the weaker bound available there, not a new heat-kernel theorem.

More generally Erschler 2006 *Isoperimetry for wreath products* Theorem2 p571 lists the following return comparisons; note her notation A wr F denotes base A and lamps F (opposite order to conventional lamp wr base used here):
1. infinite polynomial-growth base A of degree d≥1 and nontrivial finite lamp H: logarithmic rate m^{d/(d+2)};
2. same base A and infinite polynomial-growth lamp H: logarithmic rate m^{d/(d+2)} (log m)^{2/(d+2)};
3. nontrivial finite lamp H, fixed i+1 iterated nesting starting Z, i≥1: logarithmic rate m/(log_i m)^2;
4. Z lamp, fixed i+1 iterated nesting starting Z, i≥1: logarithmic rate m(log_{i+1}m/log_i m)^2.

Her Definition1 p561–562 confirms the graph convention and that Cayley factor graphs produce Cayley graph of wreath product. All these functions are regularly varying with positive index β<1 in first two or exact case (II) functions in latter two. The theorem's rates are comparison under constant time rescaling; regularly varying rates imply c h(m)≤−log u_(2m)≤C h(m), constants positive. Use Pittet–Saloff-Coste's comparison as in original Example6.6 to transfer to EVERY finite symmetric generating set of each group, since h(c m) comparable to h(m). All listed groups amenable by wreath extensions and transience follows from summability of these rates. Thus ρ=1 and (2) holds for their actual first return probabilities with arbitrary chosen generating sets.

No assertion for all groups without such two-sided log-rate bounds, for quasi-transitive graphs, nonsymmetric walks, or all nonunimodular graphs. The named original Conj1.4 remains open at its widest quantifier. The concrete all-lamplighter subquestion and broad wreath families above are fully covered by this argument. No external acceptance claim.
