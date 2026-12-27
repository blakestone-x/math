# All three linear-code equivalence counts at small and growing dimension: exact projective-multiset asymptotics and weighted birthday crossover

Internally independently audited theorem; external priority provisional. Mathematical coding theory only, not cryptographic security or decoding claims. Companion to the monomial and semilinear random-code rigidity analyses, now giving the stronger expectation and enumeration result, not a consequence of high-probability rigidity by itself.

## 1. Exact sources and prior

Andrea Di Giusto and Alberto Ravagnani, *The asymptotic number of equivalence classes of linear codes with given dimension*, arXiv:2510.14424v1, https://arxiv.org/pdf/2510.14424, IEEE TIT 72(6),3840–3847 (2026), DOI 10.1109/TIT.2026.3683726. They formulate prescribed-dimension asymptotics under all three equivalence notions in §2 p4 (Problem statement, notation 2.1), Proposition 3.1 condition (⋆), Proposition 3.2 for permutation and semilinear classes, and Theorem4.1. Their condition (⋆) excludes every fixed k and all k=λn with constant λ∈(0,1/2), and covers a near-n/2 range. They explicitly state the result solves the problem only for some parameter ranges (intro p1) and note in §3 p6 the excluded functions. We treat the distinct small-side range m=min(k,n−k)=o(sqrt n), including unbounded logarithmic window and moderate growing dimensions. This does not solve their entire remaining dimension range. Fixed dimension is routine by classical finite-group enumeration and is included for completeness, not claimed new.

Li–Wang–Zhou arXiv:2607.23936v2 §§III–V address typical monomial automorphism size only in the sense of rigidity probability bounds, not expected order or exact orbit counts. Our monomial parent SHA256 6d833c92124e032dbd9bc2fb40dc8934034b1bab3853f854450ed1aacb862f77 and semilinear companion SHA256 22e9d13030e555da61a6ea9eaa1e3ea5eb6589c8c68f7ef2343b851b3b4e0e72 give high-probability and critical group laws. Neither implies enumeration without separate uniform integrability of group order; here a size bias gives precisely the different law needed. We reuse their projective moving-pair geometry.

Classical exact correspondence and Burnside enumeration are prior: *Enumeration of the Semilinear Isometry Classes of Linear Codes*, accessible author PDF https://imsc.uni-graz.at/fripertinger/papers/code_semilin.pdf p115 (projective multiset PΓL action, classical cycle index for finite enumeration), and Betten et al., *Error-Correcting Linear Codes: Classification by Isometry and Applications* (2006). Hou 2005/2009 dimension-averaged monomial/semilinear counts and Di Giusto–Ravagnani prescribed near-balanced results credited. Fixed finite m leading polynomial asymptotic follows already from the finite projective-multiset model and Burnside. Present candidate is uniform growing dimension small-side asymptotic, including exact logarithmic transition factor, using geometric composition weighting to control all global stabilizers in expectation. Standard Burnside, stars-and-bars, Poisson/geometric conditioning, and moving-pair argument are not claimed generically new. Direct exact-title/current source searches found no matching growing-small-side asymptotic; priority provisional. Live repo ID 2510.14424 and author search zero; before publication recheck. 

## 2. Theorem

Fix q=p^f. Let n→infty, k=k(n) integer, m=min(k,n−k)=o(sqrt n). Let N^S_{k,n}, N^M_{k,n}, N^Γ_{k,n} denote numbers of permutation, monomial and semilinear monomial equivalence classes of k-dimensional F_q-linear subspaces of F_q^n (exact source convention). Define
 V=q^m, L=(q^m−1)/(q−1), B=L+1.
For m≥1,
 N^S_{k,n} ∼ binom(n+V−1,V−1)/|GL_m(q)|,
 N^M_{k,n} ∼ binom(n+L,L)/|PGL_m(q)|.
For m≥2,
 N^Γ_{k,n} ∼ binom(n+L,L)/|PΓL_m(q)| = binom(n+L,L)/(f |PGL_m(q)|).
For m=1, N^Γ=N^M=n exactly (monomial equivalence determined by support size of one generator of C or dual), and so the asymptotic uses |PGL_1|=1 instead of f. For m=0 there is exactly one class under every notion. These statements apply along arbitrary fixed or growing small-side dimension sequences; use the stated case at each n if m oscillates. The nontrivial part is uniform for m→infty but m=o(sqrt n); fixed m included via elementary bounds.

Equivalently, for C uniform k-dimensional subspace let A_S(C) be ambient permutation stabilizer and A_M(C), A_Γ(C) ambient monomial/semilinear stabilizers quotiented by scalars Z_q. For m≥1,
 E|A_S| ∼ n! q^{−mn} binom(n+V−1,V−1),
 E|A_M| ∼ n! [(q−1)/q^m]^n binom(n+L,L).
For m≥2, E|A_Γ|∼E|A_M|. For m=1 equality E|A_Γ|=f E|A_M| holds exactly; m=0 full ambient stabilizers are exact. These are relative asymptotics of expectations, not merely typical group size.

In particular if a_n=n²/q^m→a∈[0,infty) and m=o(sqrt n),
 E|A_S|→exp(a/2), E|A_M| and E|A_Γ|→exp((q−1)a/2).
Thus in the actual logarithmic critical window the exact Burnside identity predicts
 N^S_{k,n} ∼ [n choose k]_q/n! × exp(a/2),
 N^M_{k,n} ∼ [n choose k]_q/[n!(q−1)^{n−1}] × exp((q−1)a/2),
 N^Γ_{k,n} ∼ [n choose k]_q/[f n!(q−1)^{n−1}] × exp((q−1)a/2).
The collision factor is nontrivial even though rank of the random quotient has Poisson limit. We prove it by the expectation-weighted measure, not by unproved convergence of group-size moments. For a=0 and dimensions far above o(sqrt n) this expectation theorem is not claimed: high-probability rigidity is insufficient to ensure expected size→1.

## 3. Exact orbit model

Code duality preserves all three equivalence relations (in semilinear case apply same field automorphism and M^{-T} on dual) and uniform measures, so assume k=m≤n/2. 

A full-rank m×n generator matrix encodes a tuple of n columns. Permuting coordinates lets us view columns as a multiset of actual vectors in F_q^m (zero vector included), whose support spans F_q^m. Changing row generator basis is GL_m action. Thus permutation-equivalence classes correspond bijectively to GL_m orbits of spanning multisets of size n on V=q^m vector labels.

For monomial equivalence, scalings per coordinate identify all nonzero vectors on a line. Encode each column by zero symbol or its projective line, yielding a multiset on B=L+1 labels including the extra zero symbol. Full rank is exactly that occupied nonzero lines span. Changing generator basis yields PGL_m action on nonzero lines and fixes zero symbol. Conversely a projective map preserving the multiset counts permits coordinate pairing and scalings as in the monomial parent, so this is an exact bijection of monomial classes with PGL_m orbits of spanning projective multisets including zero.

For semilinear equivalence add coordinate field automorphism, yielding PΓL_m instead; exact by same argument as in semilinear parent. This action on projective labels is faithful for m≥2 (nonidentity moved fraction established there). For m=1 all projective labels (unique nonzero line plus zero) fixed under the field group. Hence semilinear and monomial classes identical; nonzero support size 1,...,n gives exact n classes. m=0 trivial. This is a classical correspondence, used here for asymptotics.

For each case, let b denote total bin count (V or B), Ω all weak compositions of n into b bins, Ω_* subset of spanning compositions. Cardinality |Ω|=binom(n+b−1,b−1). Let H be acting projective/linear group (for m=1 semilinear effective group trivial). Burnside on Ω_* gives
 #classes = |Ω|/|H| · E_{unif Ω}[ |Stab_H(X)| 1_{X∈Ω_*} ].                (1)
It suffices to prove
 P_{unif Ω}(X∈Ω_*)→1, and E_{unif Ω}[|Stab_H(X)|−1]→0.                  (2)
The second statement controls the expectation, not just P(nontrivial stabilizer): its proof sums invariance probabilities over every nonidentity group element.

## 4. Uniform-composition law: independent geometric variables conditioned on sum

Take b independent geometric random variables Y_i on nonnegative integers with distribution P(Y_i=t)=(1−r)r^t, r=n/(n+b), mean λ=n/b. Their joint mass given sum n is constant across Ω, so the conditional law is uniform composition. Sum T has
 P(T=n)=binom(n+b−1,b−1) (b/(n+b))^b (n/(n+b))^n.
For n,b≥1, Stirling gives P(T=n)≥c sqrt[b/(n(n+b))] (absolute c>0). Indeed binom(n+b−1,b−1) = b/(n+b) binom(n+b,b); apply both-side factorial bounds to the latter with Bernoulli saddle weights, producing constant factor sqrt[(n+b)/(nb)] and then the displayed bound. Conditioning multiplies any upper bound by at most C sqrt[n(1+n/b)]≤C' n for n≥1. 

For two independent Y,Y', exact equality probability is sum_{t≥0}(1−r)^2 r^{2t} =(1−r)/(1+r)=1/(1+2λ). Zero occupancy probability is 1−r=1/(1+λ). Thus disjoint required equalities in geometric bins multiply exactly; forcing bins empty also multiplies. These are the key differences from ordinary multinomial sampling.

For m→infty, b is comparable to q^m with constants depending only on q, and m=o(sqrt n). For constants c_q>0, 
 E(n,m):=b log(1+n/b) ≫ m²+log n.                        (3)
Verify three cases:
* b≥n: log(1+n/b)≥(n/b)/2, so E≥n/2≫m²+log n.
* sqrt n≤b<n: log≥log2, E≥(log2)sqrt n; here m=O(log n), so dominates.
* b<sqrt n: log(1+n/b)≥(1/2)log n, and b→infty, so E≫log n; also m²=O((log b)²)=o(b log n).
This remains valid along arbitrary sequences in claimed unbounded small-side range.

## 5. Expected global stabilizers

For permutation model GL_m acts on vectors. A nonidentity linear map fixes vectors in a proper subspace, at most q^{m−1} of V; so a fraction≥1−1/q moved. In monomial model, every nonidentity PGL_m element moves at least c_q fraction of nonzero projective lines, by parent eigenline count (Section4 of monomial parent). For semilinear model m≥2, same positive fraction for PΓL_m by fixed-basis/affine-chart argument (Section3 of semilinear parent). The zero symbol fixed harmlessly; since L grows and L/(L+1)≥1/2, moved fraction of all labels remains bounded below. Each permutation of labels that moves c_q b points has at least c_q b/3 disjoint adjacent pairs in its moved cycles of length≥2. Invariance of a composition under it requires the two occupancies in every such pair equal.

For unbounded m, condition the independent geometrics. P_uniform(composition fixed by a chosen nonidentity h)≤C n (1+2n/b)^{-c_q b/3}, reducing c_q harmlessly for integer rounding. Number of candidates for H≤f q^{m²}. Therefore
 E|Stab_H(X)|−1 = sum_{h≠1} P(h fixes X)
 ≤ C_q n q^{m²} exp(−c'_q b log(1+n/b)) →0
by (3). This directly proves expected stabilizer negligible without any maximum local multiplicity restriction or rank conditioning. For fixed bounded m, group and b finite. For nonidentity effective label action pick one moved pair. If b≥3, number of compositions with equal two bins is
 sum_{t=0}^{floor(n/2)} binom(n−2t+b−3,b−3)=O_b(n^{b−2}),
while |Ω|=Θ_b(n^{b−1}); ratio O_b(1/n). If b=2, equality only possible at t=n/2, ratio≤1/(n+1). If b=1 there is no nontrivial action. Thus finite sum over fixed group yields o1, including bounded m=1 (GL_1 nontrivial for q>2 but vector labels faithful; PGL_1 trivial; effective PΓL_1 trivial as stated). For any bounded varying sequence m, finite possibilities yield uniform convergence. This completes expectation part (2).

## 6. Spanning compositions

Nonspanning generator support lies in some hyperplane of F_q^m (m≥1); count hyperplanes L=(q^m−1)/(q−1) ≤q^m. In vector model a hyperplane has q^{m−1} allowed bins and excludes (1−1/q)V. In projective model it has (q^{m−1}−1)/(q−1) nonzero lines; together with zero, excludes q^{m−1} of b=L+1, a positive q-dependent fraction. Thus for each hyperplane, conditioned geometric probability no occupied bins outside it is at most C n exp(−c_q b log(1+n/b)). Summing over ≤q^m hyperplanes gives o1 by (3) when m→infty. For fixed m, each forbidden hyperplane leaves b'<b bins allowed. Exact uniform composition probability support within it equals binom(n+b'−1,b'−1)/binom(n+b−1,b−1)=O_{q,m}(n^{−(b−b')})→0. Finite union. This proves spanning part of (2). Combining both parts,
 E[|Stab|1_span] = P(span)+E[(|Stab|−1)1_span]→1
since residual nonnegative and bounded by o1. Hence (1) proves every asserted orbit equivalent. This argument explicitly accounts for weighted rank loss; no need to assume usual iid full-rank error stays negligible under weighting.

## 7. Expectation equivalences and current birthday factor

For permutation action on Gr(k,n), group size n! and Burnside gives N^S=[n choose k]_q E|A_S|/n!. For monomial action modulo scalars, size n!(q−1)^{n−1}; analogously semilinear quotient ambient group has size f n!(q−1)^{n−1} even though scalars normal rather than central. Combining orbit equivalents with these exact identities and [n choose k]_q=[n choose m]_q gives expectation statements, using full-rank matrix identity
 [n choose m]_q |GL_m(q)| = q^{mn} P(rank of iid m×n uniform matrix=m),
where rank probability tends to 1 because m≤n/2 and failure≤q^{m−n}. Also |PGL_m|=|GL_m|/(q−1). For monomial expectation,
 E|A_M|∼ n!(q−1)^{n−1} · binom(n+L,L) / ( |PGL_m| [n choose m]_q )
 ∼ n! ((q−1)/q^m)^n binom(n+L,L).
Permutation formula similar without (q−1). m=1 semilinear equality of class counts gives expectation factor f because ambient semilinear group order factor f, also direct group product result.

For intuition, the iid column model weighted by local kernel group order gives exactly this uniform composition law. In permutation case local kernel order product_v N_v!, which cancels all multinomial factorials, leaving constant mass n! q^{−mn} for every occupancy composition. In monomial case local kernel K=(q−1)^{N_0} N_0! product_L N_L! cancels factorials and converts zero probability q^{-m} to same weight ((q−1)/q^m) as ordinary lines, so weighted mass constant n! [(q−1)/q^m]^n. Thus uniform-composition bounds directly establish relative first moment control in precisely the law that matters, not simply under iid labels. In full rank, quotient group order = local kernel order times projective stabilizer order by the exact homomorphism of monomial parent. Rank-failure contributions vanish in this weighted law by Section6. This is an alternative proof of expectation theorem, equivalent to exact Burnside above.

Finally in a_n=n²/q^m bounded and converging to finite a, q^m→infty and n/q^m→0. For permutation expectation, elementary algebra yields
 n! q^{−mn} binom(n+V−1,V−1) = prod_{j=0}^{n−1}(1+j/V).
Taking logs and using log(1+x)=x+O(x²) uniformly for x=o1, first term n(n−1)/(2V)→a/2, error O(n³/V²)=O(1/n)→0. For monomial,
 n! p^n binom(n+L,L)=prod_{j=1}^{n} p(L+j),
 p=(q−1)/q^m, p L=1−q^{-m}.
Thus product prod_{j=1}^{n}(1 + ((q−1)j−1)/q^m); logs first sum [(q−1)n(n+1)/2−n]/q^m→(q−1)a/2 and square error O_q(n³/q^{2m})→0. Semilinear expectation same when m≥2. This proves exact critical prefactors. Fixed small dimensions are not falsely inserted in the finite-a regime (m→infty necessary there).

## 8. Scope

Three distinct notion counts of the 2026 IEEE TIT source are now estimated in the entire unbounded small-side range m=o(sqrt n), including subcritical, critical and supercritical logarithmic regimes, with fixed m included as a classical consequence. Middle linear or larger sublinear dimensions not covered by that theorem or the near-balanced theorem remain open for expectation/orbit asymptotics; the separately verified high-probability rigidity theorem does not solve that stronger problem by itself. All field sizes q fixed. No claim of an optimal maximal valid dimension range, growing q, practical code-security analysis or external acceptance.
