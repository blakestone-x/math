# Cayley-table recovery: exact critical law for scalar tensor queries and a deterministic whole-Jacobian obstruction

Internally audited theorem, 28 December 2026. Two independent cold mathematical/source reviews and director reconstruction passed. Direct specialist prior screening completed. External priority remains provisional.

## 1. Exact source and two distinct scopes

Dongsung Huh, arXiv:2605.29885v1, 28 May 2026, https://arxiv.org/html/2605.29885v1 §3 and §4 Open Problem 2 (lines 79–81), asks whether the global minimizer of a flatness-regularized empirical loss perfectly completes the group table from O(n log n) uniformly sampled entries. Section 3 writes the Hessian trace of a squared loss over tensor indices (a,b,c) in Ω; a group-table cell (a,b) returning its product is a different observation from one Boolean scalar tensor entry (a,b,c) returning whether the product equals c. Treat these separately rather than presuming which was intended.

The original ICLR2025 paper “Discovering Group Structures via Unitary Representation Learning,” https://proceedings.iclr.cc/paper_files/paper/2025/file/09d320a5b92d74bbde3d0c4f52e680a9-Paper-Conference.pdf, p4 Eqs(5),(6) and Appendix C p12 actual implementation define the whole model Jacobian regularizer independently of the training mask. Figures3–5 and discussion distinguish classification accuracy from exact tensor recovery, with a vanishing regularization schedule in experimental training. Current Huh–Horesh–Jeong arXiv:2511.23152v5, 16 November 2026, https://arxiv.org/html/2511.23152v5, Section 2 Eq(2) and full reconstruction Eq(3) use the same whole-pair regularizer for quasigroups (every pair of indices appears once in true Latin support). Their matrix AM–GM Lemma5 and Appendix C.2 Eq(22) prove a sharp pointwise inequality. Section 8 “Limitations and Future Work” explicitly leaves partial/noisy observations and sample-complexity guarantees open. We credit all their full reconstruction structure and do not claim a new AM–GM theorem.

Prior Balister–Illingworth–Scott–Tamitegama, “Reconstructing Groups,” arXiv:2612.23357v1, 14 December, https://arxiv.org/html/2612.23357v1 §2, Lemma1, Lemma2, Lemma3, Thm4 (homomorphism stability from earlier authors), Thm6, establishes ordinary product-query reconstruction at exactly the time ≥n−1 labels are encountered, with query threshold (n/3)log n. They do not consider the independently sampled scalar Boolean tensor entries in the theorem below. Their near-table reduction is an explicitly credited black-box ingredient, not novel here. The earlier repository marked-abelianization paper, GitHub main observed ee147fa1ae04b2d1456aa5f25d8c682a2f0eaecc, Algebra/Balister-Illingworth-Scott-Tamitegama-Marked-Integral-Reconstruction-20261228/Proof.md, gives polynomial exact ordinary-query reconstruction for abelian groups, not scalar queries or HyperCube minimizers. 

## 2. Exact scalar membership-query theorem

Let G_n be any sequence of finite labeled groups, |G_n|=n. Write Q=[n], δ(a,b,c)=1_{a*b=c}, and let X_1,...,X_m be independent uniform Q³ entries, with replacement. The data are (X_i,δ(X_i)). Let C_n be the number of all labeled group laws on Q consistent with the data (all group isomorphism types are allowed). For fixed t∈R and
    m=floor[(n²/6)(log n+t)],
we prove:
- If t>0, C_n converges in distribution to 2^Z, where Z~Poisson(M(t)), M(t)=sum_{ℓ≥2} e^{-ℓt}/ℓ=−log(1−e^{-t})−e^{-t}.
- Thus P(C_n=1)→e^{e^{-t}}(1−e^{-t}). In particular all consistent tables are isomorphic to G_n with probability tending to one.
- If t≤0, C_n→∞ in probability and P(C_n=1)→0.
- If the true table has uniformly random labeling of a fixed known abstract group, the best possible Bayesian probability of exact labeled reconstruction tends, for t>0, to exp(−M(t)/2) and for t≤0 to zero. These conclusions also establish the sharp first-order threshold (n²/6)log n, by monotonicity.
- For the stopping time T when a unique group table first becomes consistent, 6T/n²−log n has limiting distribution cdf F(t)=0 for t≤0, F(t)=e^{e^{-t}}(1−e^{-t}) for t>0.

This is an exact information-theoretic theorem; no efficient algorithm or claim concerning the empirical HyperCube optimizer in the ordinary product-query model.

### 2.1. Scalar sampling and near-table reduction

Acceptance of a uniform tensor entry as positive has probability 1/n, since exactly n² of n³ triples are positive. Condition on acceptance, and the accepted (a,b,a*b) are iid uniform ordinary product queries. The positive count is Bin(m,1/n); for each fixed t it is (1/6+o_P(1))n log n. We may use an infinite iid accepted stream, stopping after a deterministic o(1)-smaller fraction of n log n.

Fix arbitrarily small δ0>0. From BIST Lemma1, after K(ε)n accepted positives there are ≤n^{3εn/2} labeled group laws consistent with them with probability tending to one, for each fixed ε>0. For any remaining law differing in ≥δ0 n² cells, its probability of surviving the next L=⌊n log n/12⌋ iid accepted positives is ≤(1−δ0)^L. Choose 3ε/2<δ0/13, and use K(ε)n=o(n log n) to fit both stages inside the positive count with high probability. Conditional union bound proves all remaining scalar-consistent group laws differ from the true law in <δ0 n² product cells. This is precisely the BIST Lemma2 argument with adjustable closeness, not an independent new proof of Lemma1. 

Take δ0<2/9. BIST Theorem4 and the argument pp where §§2.2 lines188–195 apply to the identity from true group to candidate: a homomorphism σ:G→candidate agrees with the identity on >2/3 n of row-wise tests in the sense σ(a)=a*x (candidate multiplication as in their proof). For exact statement, σ(a)=f(a*x)∘f(x)^{-1} for >2n/3 values x (f is identity on labels). Injectivity follows by intersecting test sets for a,b and canceling to obtain a=b. As in BIST proof, each a with σ(a)≠a contributes >2n/3 disagreeing product cells, hence k=|supp σ|<3δ0 n/2. Thus each consistent law has form σδ where σ acts by simultaneous permutation on all three coordinates, moving at most c0 n labels, with arbitrarily small fixed c0=3δ0/2. In particular all are isomorphic to true G with high probability.

### 2.2. Difference sets and small-support cutoff

Identify δ with its positive support P, a Latin square tensor, meaning that any two coordinate positions determine the third uniquely in P. For a permutation σ moving exactly R, |R|=k, let D_σ=P△σP. A positive triple having exactly one coordinate in R changes to a negative triple under σ or σ^{-1}: the other two coordinates are fixed, and uniqueness of the remaining coordinate prohibits equality. There are at least 3k(n−2k) such triples, since for each moved label and choice of position each of the n possible values of one other coordinate fixes the remaining one bijectively, and at most 2k choices have one other coordinate in R. There are at most 3kn positive triples meeting R. The same bounds hold for σP, whose exactly-one triples changed sign disjointly. Accordingly
    6k(n−2k) ≤ |D_σ| ≤ 6kn.
This also gives |D_σ|=6kn+O(k²).
Further, if σ is consistent then no sampled positive triple has exactly one label in R. For any fixed support R of k labels the probability is at most
    exp[−3mk(n−2k)/n³].
Choose c0≤1/40 by the above near-table step. For n^{3/5}≤k≤c0 n, union over all possible support sets (not all permutations):
    binom(n,k) exp[−3mk(n−2k)/n³]
    ≤ exp{k[1+log(n/k)−(1/2)(1−2k/n)(log n+t+o(1))]}.
Here log(n/k)≤(2/5)log n while the subtracted coefficient is ≥(1/2)(1−2c0)log n≥0.475log n. For every fixed t the exponent is at most −0.05 k log n for large n. The sum tends to zero. Therefore whp all consistent laws are represented by permutations with k<n^{3/5}.

Such a representing permutation is unique for large n: two permutations moving ≤n^{3/5} labels differing by an automorphism have quotient fixing ≥n−2n^{3/5}>n/2 labels. An automorphism's fixed set is a subgroup, so if it has >n/2 elements it is the whole group. Thus these permutations identify distinct labeled tables.

### 2.3. Uniform tightness of support for t>0

For a permutation σ, consistency means all observations miss D_σ, with exact probability (1−|D_σ|/n³)^m. There are at most n^k permutations moving k labels, since choosing k labels and permuting them gives binom(n,k)k!≤n^k. For 2≤k≤n^{3/5}, the union bound from the lower D size gives
    P(exists consistent σ moving k)
    ≤ exp{k log n−(1−2k/n)k(log n+t+o(1))}
    ≤ exp[−(t−o(1))k],
where o(1) is uniform in k because k log n/n→0 uniformly. Thus when t>0, with probability approaching one as K→∞ (after n→∞), every consistent nonidentity permutation moves ≤K labels. This is why a fixed-cycle analysis suffices on the positive t side; no independence is assumed for long permutations.

### 2.4. Finite oriented cycle factorial moments

Let a cycle be a nonidentity permutation with one directed cycle on ℓ distinct labels (ℓ≥2), fixing all other labels. Its orientation matters; cyclic rotations describe the same permutation. For a fixed list of distinct cycles (allow different lengths), let V be their union of vertices, v=|V|, and let E be the union of ordered directed arcs a→b traversed by their permutations, e=|E|. Both are fixed finite numbers independent of n. We claim uniformly over the true group and list embeddings that
    |union_j D_{cycle_j}| = 3(v+e)n + O_{v,e}(1).                         (A)

Proof: restrict first to triples with exactly one coordinate in V. The positive triples in P of this kind number 3vn+O(v²), by the preceding count. Each is moved out of P by at least one cycle acting on its one label. For each directed arc a→b in E, take true positive triples containing exactly one V label, namely a, and replace that label by b. The count is 3n+O(v): three position choices each with n−O(v) valid pairs. The resulting triples are negative for P by Latin uniqueness, but positive for any cycle containing that arc, so belong to the union. The sets for distinct arcs are disjoint: if a triple has exactly one V coordinate, it specifies target b and that position. A different source a′ cannot be another completion of the same two fixed coordinates in P. Reversing the argument accounts for all negative triples with exactly one V member in any D. There is no difference on triples with no V member. For triples with ≥2 positions in V, any given Latin tensor (P or any cycle image) has at most 3v² such positive triples (choose two positions and values; determine the third). The union over the fixed list contributes only O_{v,e}(1), proving (A).

Hence simultaneous consistency probability is
    (1−|union D|/n³)^m = n^{−(v+e)/2} exp[−t(v+e)/2](1+o(1)).
For disjoint cycles e=v. For intersecting distinct cycles, each vertex in their union has ≥1 incoming and ≥1 outgoing arc. Thus e≥v; equality implies a disjoint union of simple cycles, in which distinct constituent cycles cannot share a vertex. Consequently any overlapping list of distinct cycles has e≥v+1, so O(n^v) embeddings of its fixed incidence type contribute O(n^{-1/2}) to each mixed factorial moment. The number of incidence types for a fixed list of lengths is finite.

Let X_ℓ be the count of consistent cycles of length ℓ. For an ordered list containing r_ℓ cycles of each of finitely many lengths, a vertex-disjoint labeled embedding has exact number (n)_v / product ℓ^{r_ℓ}: order oriented vertices in each prescribed cycle and divide by cyclic rotations. Its consistency probability is n^{-v} e^{-tv}(1+o(1)). Hence the mixed factorial moments converge to product (e^{-ℓt}/ℓ)^{r_ℓ}. Standard factorial-moment characterization of independent Poisson variables proves joint convergence for every finite list X_2,...,X_L. The same overlapping argument shows probability of any intersecting consistent cycles among bounded lengths tends to zero.

### 2.5. From constituent cycles to all consistent permutations

For a given permutation σ moving k≤K labels, let γ_1,...,γ_r be its distinct disjoint nontrivial cycles, and let U=union D_{γ_j}. For triples with zero or exactly one coordinate in the full support R, membership of D_σ equals membership of U: on a single moved label σ acts just as its constituent cycle, and other cycles fix that triple. Thus the symmetric difference B=D_σ△U is contained in triples with at least two R coordinates. Every such triple in B is positive in at least one of P,σP,γ_1P,...,γ_rP, each of which has ≤3k² triples with at least two R coordinates. Consequently |B|=O_K(1). 

If σ is consistent but an individual cycle is inconsistent then all samples avoid D_σ and some hit B. Conversely, if all constituent cycles are consistent but σ is not, all samples avoid U and some hit B. Conditional on avoiding either set, samples are iid uniform on its complement in Q³. A union bound gives conditional probability at most m |B|/(n³−O_K(n))=O_K(log n/n) to hit B. Both avoidance events have probability O_K(n^{-k}) for fixed t by D size or (A). There are at most n^k permutations moving k. Summing for k≤K gives probability O_K(log n/n) that such equivalence fails for any bounded-support permutation. This handles both directions, including possible false positive from combining consistent cycles.

For t>0, Step2.3 shows that for sufficiently large fixed K, whp all consistent permutations have k≤K; the excluded probability tends to zero as K→∞. Consistent individual cycles are then bounded in length, asymptotically mutually disjoint, and their total support is tight: for any bounded L, limiting expected total length is sum_{ℓ=2}^L e^{-ℓt}≤e^{-2t}/(1−e^{-t}); tail probability can be made small using Step2.3 for existence of long cycles. More explicitly, choose K large enough so Step2.3 excludes long cycles and large-support consistent permutations with error small; pick a larger bound K′ for the sum of lengths of these finite cycles using Markov's inequality and convergence of the finite first moments. Apply the bounded-support equivalence with K′. All subsets of existing cycles give consistent permutations (including empty subset), and all consistent permutations arise that way. Distinctness follows from the small-support automorphism argument above. Therefore C_n equals 2^{sum X_ℓ} on events whose probabilities approach one after these cutoffs, giving the stated 2^Z limit with Poisson mean M(t). For t≤0, sum_{ℓ=2}^L e^{-ℓt}/ℓ diverges as L→∞, and distinct finite cycles yield distinct consistent labeled tables (a quotient of two fixed-length cycles moves O(L)<n/2 labels and cannot be a nontrivial automorphism). The finite-dimensional Poisson laws thus give C_n→∞ in probability, without any large-support upper bound on that branch.

Uniform prior on labeled orbit of known group gives uniform posterior on orbit members consistent with each observed set of indices and bits, since the indices are independent of the labeling. The exact optimum conditional success is the reciprocal of their number. By Step2.1 all consistent candidates lie in the true orbit with probability tending to one at fixed t. The limiting bounded reciprocal is E[2^{-Z}]=exp(−M/2) for t>0, zero otherwise. This also excludes uniform high-probability exact numerical or symbolic recovery at O(n log n) scalar observations, including any empirical Hessian optimizer, without assumptions on how the optimization is performed. Uniqueness hitting time cdf follows by monotonicity and the stated pointwise probabilities. The leading threshold follows by taking fixed t→±∞ after n→∞.

## 3. Independent deterministic full-Jacobian obstruction under ordinary product-cell data

Let S⊂Q² be any set of m distinct observed product cells; multiple repeated observations simply reduce m. The true underlying operation is any Latin square (in particular any group, arbitrary labeling), δ as above. HyperCube parameterization uses complex n×n slices A_a,B_b,C_c, and T_abc=n^{-1}Tr(A_aB_bC_c). Write ||X||²=n^{-1}Tr(X*X). The whole Jacobian of original Huh ICLR2025 Eq(6) is proportional by a fixed positive normalization to
    H(A,B,C)=sum_{a,b}||A_aB_b||² + sum_{b,c}||B_bC_c||² + sum_{c,a}||C_cA_a||².
The current Huh–Horesh–Jeong v5 Eq(2) equals this whole-pair expression for a Latin-square target, since each pair of coordinate positions occurs exactly once in the true positive support. Exact one-hot observed cells mean T_abc=δ_abc for all (a,b)∈S and all c, stronger than fitting any sampled subset of those scalars.

Define E_{ij} standard matrix units and fix index 0∈Q. For t>0 take
    B_b=t E_{b,0},  C_c=t E_{0,c},
    A_a=(n/t²) sum_{b:(a,b)∈S} E_{a*b,b}.
Then A_a B_b C_c=(n)E_{a*b,c} if (a,b)∈S, and zero otherwise, giving T exactly equal to the observed one-hot table and zero on every unobserved cell. Real parameters already suffice.

The three objective sums are exact:
- B_bC_c=t² E_{b,c} so H_BC=n²*t⁴/n=n t⁴.
- A_aB_b=(n/t) E_{a*b,0} for observed (a,b), zero for others, so H_AB=m n/t².
- C_cA_a=(n/t) sum_{b:(a,b)∈S, a*b=c} E_{0,b}; these matrix units have distinct columns. After summing c,a, orthogonality gives H_CA=m n/t². This calculation holds even for non-Latin operations, though the lower bound below uses Latin.
Thus H=n(t⁴+2m/t²). For m>0 choose t^6=m, so
    inf_{observed-exact parameters} H ≤ 3n m^{2/3}.
If m=0, zero factors give zero.

The authors' already-proved normalized matrix AM–GM Lemma5, v5 Appendix C.2 Eq(22), says for all X,Y,Z,
    ||XY||²+||YZ||²+||ZX||² ≥3|n^{-1}Tr(XYZ)|^{4/3}.
For completeness its inequality follows by forming the cyclic 3n×3n block matrix M with blocks X,Y,Z, applying normalized Schur bound to ||M²||² and Jensen to the magnitudes of the eigenvalues to obtain |Tr_normalized M³|^{4/3}≤||M²||². Apply to all true positive triples (a,b,a*b), each pair term appearing once by Latin square. This proves for arbitrary parameters
    H ≥3 sum_{a,b}|T_{a,b,a*b}|^{4/3}.
In particular recovering the entire numerical tensor exactly requires H≥3n² (authors' prior; group regular representation attains). Whenever m<n^{3/2}, the observed-exact witness has strictly smaller objective, so no minimizer of H subject to interpolation can recover the exact full tensor. If infimum is unattained, the conclusion is still valid for minimizing sequences with objective eventually strictly below 3n². This avoids assuming coercivity.

More strongly for any parameters with H≤3n m^{2/3} (in particular any constrained global minimizer),
    (1/n²) sum_{a,b}|T_{a,b,a*b}| ≤ (m^{2/3}/n)^{3/4}=√m/n^{3/4}.
By Jensen and |1−z|≥1−|z|, their tensor error satisfies, for m≤n^{3/2},
    ||T−δ||_F / ||δ||_F ≥ 1− √m/n^{3/4}.
Also the proportion of correct-label scores having modulus at least u>0 is at most m^{2/3}/(n u^{4/3}). Thus at m=O(n log n), every such minimum-H fit is asymptotically as far from the true one-hot tensor as the zero predictor in the lower-bound sense, despite exact sampled-cell fit. A near-minimizing sequence H≤3n m^{2/3}+o(n²) has the same asymptotic failure. For a nonnegative data loss vanishing on observed-exact fit, the same H≤3n m^{2/3} holds at any minimizer of loss+λH, λ>0, by comparing to the exact memorizer. This is a numerical recovery obstruction, not an argmax classification obstruction. The minimizer could have correct but tiny scores; do not infer classification accuracy from the norm bound.

## 4. Distinction from masked empirical Hessian on ordinary pair data

For squared error over every c at each sampled product cell, its Hessian trace is (up to the common positive factor) H_S^emp = sum_{a,b∈S} [sum_c||B_bC_c||²+sum_c||C_cA_a||²+n||A_aB_b||²]. The sparse whole-Jacobian witness need not beat group factorizations for that different objective: its H_S^emp includes n repeated A_aB_b terms. We do NOT claim to resolve the ordinary-cell empirical-Hessian global-minimizer question, nor the classification-as-argmax version, nor optimization dynamics or schedules. The scalar-query theorem in §2 handles the literal independent scalar tensor sampling interpretation of Huh §3 unconditionally for every learner; the whole-Jacobian theorem handles the exact numerical reconstruction interpretation of the original ICLR regularizer and current v5 future-work question, on adversarial or uniform ordinary observed cells.

## 5. Priority gates and credit

Direct WRS research archive 13,646 papers, live search Dec28: 2605.29885, 2511.23152, Cayley table completion, HyperCube flatness, 2612.23357 and Cayley tensor completion zero matches. “Reconstructing Groups” and “scalar group table” yielded unrelated graph, operator and algebra results, none concerning random Boolean tensor query. Direct Project Diderot 327 papers: 2605.29885 and Huh zero; Cayley table yielded unrelated generator coloring in Batch32; HyperCube yielded unrelated combinatorial hypercubes. Conventional broad search for Huh exact recovery, Cayley table completion, Hessian sparse memorization, Boolean multiplication table reconstruction, EvidencePress/Hexagon/AIProofWatch/LeftToSolve/TrueTuring aliases found source and original theory, BIST ordinary-query prior, traditional group-table deletion/reconstruction (Dénes, Keedwell), and no scalar critical-window result. BIST Lemma1, adjusted Lemma2 and older homomorphism stability in BIST Theorem4 are essential credited dependencies; their exact ordinary-query coupon law is a different model. Current GitHub main code search source 2605.29885 and Cayley table completion found the aforementioned marked integral reconstruction of ordinary product queries, already explicitly separating Huh optimizer, not this scalar-query or whole-Jacobian result. Novelty remains provisional; no first general reconstruction theorem or first AM–GM result claimed.

[Four-page standalone paper](Cayley-recovery.pdf) · [LaTeX source](Cayley-recovery.tex). Formal verification: [SparseMemorizer actual finite whole-Jacobian obstruction](Sparse-Memorizer-Lean/README.md), with explicit prior normalized AM–GM premise; [LatinDifference exact finite symmetric-difference bounds](Latin-Difference-Lean/README.md). 47 distinct Lean declarations, independently replayed. The stochastic threshold and Poisson cycle law remain prose.

[Actual directed-cycle union cardinality Lean companion](Latin-Arc-Union-Lean/README.md): 44 additional declarations on top of the 25 difference-set declarations, with actual union of symmetric differences, distinct directed arcs and finite error, exact overlap excess. Independent root replay 138 reports (69 distinct) standard/fewer. Stochastic factorial-moment convergence, BIST near-table reduction and composition consistency remain prose.
