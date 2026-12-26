# The rank of the first Ferrers block by area: exact exponential limit and all moments

**Current verification status (26 December 2026):** two independent cold mathematical audits passed. Exact frozen source SHA256 `cb270e60f6ceac115a395a58b8db79aebb69db43b4075333ad432feb989d098a`; editorial status update only, mathematical proofs unchanged. External acceptance and novelty provisional.

December 26, 2026. Candidate proof of L. Mutafchiev, “On the Largest Part Size and Its Multiplicity of a Random Integer Partition”, arXiv:1712.03233, 2017, published Pure Mathematics and Applications 28 (2019), 77–90, primary https://arxiv.org/pdf/1712.03233. Source §4, Eq(49) printed p.13 conjectures E R_n \asymp log log n for the smallest rank r at which the rth largest block area equals the area corresponding to the largest part. We prove the stronger E R_n ∼ log log n, full exponential distribution and all positive moments, jointly with the usual largest-part Gumbel law. Ties are treated exactly as source (strictly larger areas count, plus one). Direct title/author/exact conjecture searches, indexed aiXiv exact-ID and source-ID GitHub blakestone-x/math search found no matching proof. Source credits Fristedt's fixed-r largest area asymptotics; our rank is growing randomly rather than fixed. Prior Fristedt conditioning and Pittel's large-part TV theorem explicitly credited, as are classical Hardy–Ramanujan and Euler product asymptotics. Priority provisional and independent independent cold mathematical review passed; external priority provisional; no claim of new proof of those prior results.

## 1. Theorem

Choose uniformly a partition of n, and let C_k be the multiplicity of part size k. Let L=max{k:C_k>0}, and M=C_L. Let
\[
 R=1+\#\{k<L:k C_k>LM\}.
\tag{1}
\]
This is exactly the smallest rank attaining LM in the list of block areas sorted nonincreasingly, as source Eq(49), since areas of unoccupied sizes are zero and all larger sizes absent. Put c=π/√6, α=c/√n, b=log(1/α), and a=log b for n sufficiently large. Then as n→∞,
\[
 \boxed{(\alpha L-b,\ R/a)\Longrightarrow (G,e^{-G}),\qquad
        P(G\le x)=\exp(-e^{-x}).}
\tag{2}
\]
In particular R/log log n⇒Exp(1), because a=log log n+O(1). For every fixed r>0,
\[
 E[(R/\log\log n)^r]\longrightarrow\Gamma(1+r).
\tag{3}
\]
Hence E R∼log log n and Var R∼(log log n)². The answer includes the leading constant 1 in the original expected-rank conjecture. No claim of subleading constant or a distribution for distinct-part/colored partitions.

## 2. Independent-geometric (canonical) representation

Use independent nonnegative integer Z_k with P(Z_k=m)=(1−e^(-αk))e^(-α k m), m≥0, all k≥1. Their weighted total T=Σ k Z_k is finite almost surely (finite expected sum for fixed α). Conditioning on T=n yields the uniform partition multiplicities, because each vector of total n has identical probability e^(-αn)∏_{k≥1}(1−e^(-αk)). This is Fristedt's classical conditioning device. For now analyze independent Z. Write L=max{k:Z_k>0}, M=Z_L as before; on empty partition set L=0, R=1 and give M any value, inconsequential. Independence gives, for l≥0,
\[
 P(L\le l)=\prod_{k>l}(1-e^{-\alpha k}).
\tag{4}
\]
At l=⌊(b+x)/α⌋, Σ_{k>l}e^(-αk)→e^(-x), and Σe^(-2αk)→0. The logarithm expansion proves αL−b⇒G with continuous standard Gumbel CDF; this is also the standard largest-part limit. Conditional on L=l≥1, Z_l is geometric conditional positive, and P(M>1|L=l)=e^(-αl). All Z_k, k<l, retain independent original laws conditional on (L,M), because the event specifies only Z_l and all larger Z_k. Therefore M=1 with probability→1 (since αL−b tight and b→∞).

For later estimates define W=α^(-1)e^(-αL), valid also on empty partition. For y>0, the event W≥y is impossible if y>1/α; otherwise l=floor[α^(-1)log(1/(α y))]≥0, and (4) bounds
\[
 P(W\ge y)\le\exp\left(-\frac{e^{-\alpha(l+1)}}{1-e^{-\alpha}}\right)
 \le e^{-c_1 y}
\tag{5}
\]
uniformly for α small with absolute c_1>0. Thus all fixed positive moments of W uniformly bounded. Also W⇒e^(-G) by continuity.

## 3. Exact conditional mean asymptotic: the harmonic divisor count

For m=M and l=L≥1, let V=R−1. Given (l,m), V is sum of independent indicators over k<l of Z_k≥⌊lm/k⌋+1. Their probabilities are e^(-α k(⌊lm/k⌋+1)). Thus conditional variance ≤conditional mean, and the latter is bounded for every m≥1 by the m=1 mean
\[
 S_\alpha(l)=\sum_{k=1}^{l-1}
       \exp[-\alpha k(\lfloor l/k\rfloor+1)].
\tag{6}
\]
We need uniform upper bound and precise asymptotic on largest-part scale. Put A=αl. Every term ≤e^(-A). There are at most 1/α terms with k≤1/α. For k>1/α, write d=⌊l/k⌋+1≥2, so d≤A+1. The k with this d lie in the interval (l/d,l/(d−1)], intersected with k<l and k>1/α. Their sum is bounded by the full infinite geometric ray starting at floor(l/d)+1:
\[
 \sum_{k:\,\lfloor l/k\rfloor+1=d,\ k<l}e^{-\alpha d k}
 \le\frac{e^{-A}}{1-e^{-\alpha d}}
 \le e^{-A}(1+1/(\alpha d)).
\tag{7}
\]
Summing and adding the small-k portion proves for all l≥1 and α∈(0,1)
\[
 S_\alpha(l)\le C\,\alpha^{-1}e^{-A}
       (1+\log(1+A)+\alpha A).
\tag{8}
\]

Now restrict αl=b+x with |x|≤K fixed. Then A→∞ and α A→0 uniformly. In this regime
\[
 S_\alpha(l)\sim \alpha^{-1}e^{-A}\log A
\tag{9}
\]
uniformly in such l. Upper follows (8) with leading coefficient 1: explicitly (7) sums 1/(αd) for d=2,...,floor(A+1), so harmonic sum ≤log A+O(1); the other terms total O(1/α+A), negligible relative to (log A)/α because α A→0. For lower, choose ω=√(log A) so ω→∞ and log ω=o(log A). Sum only over integers 2≤d≤floor(A/ω). Each complete interval (l/d,l/(d−1)] contains a block of consecutive integers starting k_0=floor(l/d)+1, ending floor(l/(d−1)), with the possible last l itself excluded when d=2. The first term e^(-α d k_0) is e^(-A)(1+o(1)) uniformly since 0<α d k_0−A≤α d≤α A→0. If the count of eligible integers is N_d, then
\[
 \alpha d N_d\ge A/(d-1)-2\alpha d\ge \omega-o(1)\longrightarrow\infty.
\]
Thus the finite geometric factor 1−e^(-α d N_d)=1−o(1) uniformly, and denominator 1−e^(-α d)∼αd uniformly. These intervals therefore contribute (1−o(1))e^(-A)/(αd) each. Their harmonic sum is log(A/ω)+O(1)∼log A. This proves (9). Note the factor log A, not log l: large d corresponding to tiny k are saturated and contribute at most O(α^−1e^−A) in total. This is the essential mechanism for log log n.

On |αL−b|≤K and M=1, (9) yields S_\alpha(L)/a−W→0 uniformly (since log A/a→1). Its conditional indicator variance is ≤S_\alpha(L)=O_K(a). Therefore conditional Chebyshev gives (R−1)/a−W→0 in probability on that event. First α↓0 then K→∞ and use M=1 whp. Thus in the canonical ensemble,
\[
 (\alpha L-b,R/a)\Rightarrow(G,e^{-G}).
\tag{10}
\]

## 4. Canonical moment bounds

Let A=αL=b−log W. On W≥1, A≤b; on W<1, use log(1+A)≤log(1+b)+|\log W| and W|\log W|≤1/e. Also α W A≤α W b+α W|\log W| on W<1, and ≤α W b otherwise. From (8), for α small and a≥1,
\[
 S_\alpha(L)\le C[(1+a)W+1]
\tag{11}
\]
uniformly, extending S=0 to empty configuration. For each fixed integer r≥1, conditional factorial moment of V given (L,M) is sum of products of independent distinct indicator probabilities, at most S_\alpha(L)^r. Thus (5),(11) give E[(R/a)^r]≤C_r uniformly in α. Choosing larger power proves uniform integrability of every fixed positive moment in the canonical ensemble. But TV transfer alone cannot give corresponding conditioned moments; a separate estimate follows.

## 5. Conditioning estimates uniform enough for moments

We need a local concentration bound for the weighted sum of a moderate consecutive block of part sizes. Let m=floor(1/α) and B_α={m,m+1,...,floor(3m/2)}. Fix integer r≥1. For any B' obtained by excluding at most r indices from B_α,
\[
 \sup_z P\big(\sum_{k\in B'} k Z_k=z\big)\le C_r\alpha^{3/2}.
\tag{12}
\]
Here is a direct proof. On this block e^(-αk) bounded between two constants in (0,1), so
\[
 |E e^{i\theta k Z_k}|=
 \frac{1-e^{-\alpha k}}
 {|1-e^{-\alpha k}e^{ik\theta}|}
 \le \exp[-c_2\sin^2(k\theta/2)] .
\]
For the entire interval of k, and still after omitting finitely many, for |θ|≤1/(2m), use |sin(kθ/2)|≥C k|θ| to get sum ≥c m³ θ². For |θ|≥C_0/m in [−π,π], the identity Σ sin²(kθ/2)=length/2−(1/2)Re Σe^{ikθ} and geometric sum bound |Σe^{ikθ}|≤2/|1−e^{iθ}|≤C/|θ| give sum≥c m by taking C_0 large. Intermediate θ, set s=m|θ|∈[1/2,C_0]; Riemann sums m^−1Σ_{m≤k≤1.5m} sin²((k/m)s/2) converge uniformly to continuous strictly positive integral over [1,1.5], whose infimum on compact s interval is positive. Omitting r terms reduces sum by at most r in the latter two cases, so bounds hold for all sufficiently large m. Fourier inversion over [−π,π] now gives integral ≤C∫exp(−cm³θ²)dθ+Cexp(−cm)≤C_r m^−3/2. This proves (12), with no unverified uniform LLT.

Meanwhile the denominator of conditioning is
\[
 P(T=n)=p(n)e^{-\alpha n}\prod_{k\ge1}(1-e^{-\alpha k})
 \asymp\alpha^{3/2}
\tag{13}
\]
at α=c/√n. Indeed Hardy–Ramanujan p(n)∼(4√3 n)^−1 e^{2c√n} and standard Dedekind-eta/Euler product ∏(1−e^(-αk))∼√(2π/α)e^(−π²/(6α)) cancel exponents and leave α^3/2. The exact positive prefactor is not needed.

For every l≥ceil(2/α), m_l≥1, and distinct k_i<l (r indices), define event E={L=l,M=m_l, k_i Z_{k_i}>l m_l for all i}. This event determines or constrains only Z_l, all indices >l, and those r indices. Remove the latter from B_α, which is disjoint from l and larger. The weighted sum of the remaining B' is independent of E and of all other variables. Conditional on the latter values, its maximal mass is bounded by (12), giving
\[
 P(E\mid T=n)\le C_r P(E).
\tag{14}
\]
The same holds r=0 (or use one omission) and for a single designated small k. Therefore summing over disjoint l,m_l and ordered distinct k_i gives
\[
 E[(R-1)_{\underline r}\,1_{\{L\ge2/\alpha\}}\mid T=n]
 \le C_r E[(R-1)_{\underline r}],
\tag{15}
\]
where integer rounding of threshold understood. For L<2/α, by (4), P(L<2/α)≤exp(−c_3/α), so after conditioning divide by (13); rank at most n (only n possible positive sizes) makes every moment contribution exponentially negligible. Combining (11),(15), factorial-to-ordinary polynomial conversion yields for every fixed integer r≥1,
\[
 E[(R/a)^r\mid T=n]\le C'_r.
\tag{16}
\]
This is enough for all desired moment convergence once distribution transferred.

## 6. Transfer the distribution via the high-part TV theorem

Choose s_α=floor(√a/α), where a=log b→∞, so s_α/√n→∞ yet s_α=o(√n log n), and αs_α=O(√a)=o(a). Let R^{hi}=1+#\{s_α≤k<L:k multiplicity>LM\} when L≥s_α, and R^{hi}=1 otherwise. Define the pair (L^{hi},R^{hi}) solely from counts ≥s_α, with L^{hi}=0 if all these counts absent; then when L≥s_α, L^{hi}=L. Canonical probability L<s_α tends zero by (4) (indeed exp[−C α^−1e^(-√a)]). Conditioned probability also tends zero by the prior total variation theorem below. When L≥s_α the ignored count ≤#\{k<s_α:kZ_k>LM\}, whose canonical expectation is at most s_α E[e^(-αL)] = O(α s_α) = O(√a) by (5), since each conditional exceedance probability ≤e^(-αL). The analogous conditioned expectation restricted L≥2/α is bounded by C times that canonical expectation, by (14) with r=1 summed over all l,m and k<s_α. On L<2/α it is negligible by (13) and rank≤n. Consequently in either ensemble R−R^{hi}=o_P(a), allowing exceptional L<s_α via its vanishing probability (even though defining R_hi=1 there, the deviation event probability negligible). In canonical ensemble all ignored-count expectation statements can simply bound V itself on these same small-k events; no distributional issue.

We invoke the classical theorem of B. Pittel, “On a Likely Shape of the Random Ferrers Diagram”, Adv. Appl. Math. 18 (1997), 432–488, DOI 10.1006/aama.1996.0523, Theorem 1. Authoritative primary publisher abstract https://www.sciencedirect.com/science/article/pii/S0196885896905230 states total variation approximability of integer-partition counts of part sizes at least s_n≫√n by the corresponding independent geometric sequence. Exact formulation with x=e^(-π/√(6n)), upper cutoff s_n<√(3/2)/π √n log n, is reproduced in DeSalvo–Pak, arXiv:1611.06073, Theorem12.1, which our s_α satisfies. Thus the conditional vector of counts for s_α≤k≤n and the independent geometric vector on this same range have TV distance o(1). Any independent counts beyond n are absent with probability→1 by union bound Σ_{k>n}e^(-αk)→0, so they may be ignored. Applying TV contraction under measurable high-only statistic transfers (10) to (αL^{hi}−b,R^{hi}/a) under conditioned law (empty case negligible in both). By the omitted-low estimate and L^{hi}=L whp, this proves (2) for the uniform actual partition.

Finally combine (16) with distributional convergence and choose any integer r larger than a prescribed positive power, giving uniform integrability. The Exp(1) moments are Γ(1+r), so (3) follows for all positive real r, including mean and variance. This is an exact stronger answer to source Eq(49), including the leading constant and full limiting distribution, rather than just a fixed-r maximum-area theorem.

## Scope

The argument is for uniformly random unrestricted integer partitions and source's first Ferrers block ranked by strictly greater areas (ties assigned earliest rank). It uses credited standard large-part TV transfer only for distribution and an independent local Fourier bound for conditioned all-moment control. No unverified moment transfer via TV. No claim for other partition models, joint distribution of all area ranks, subleading expectation terms, or external-review acceptance.
