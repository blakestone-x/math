# The number of erased configuration-model edges: complete regularly varying exponent and exact logarithmic constant for pure power tails

**Candidate for independent review, 26 December 2026.** Primary source: R. van der Hofstad, P. van der Hoorn, N. Litvak and C. Stegehuis, *Limit theorems for assortativity and clustering in null models for scale-free networks*, Adv. Appl. Probab. 52 (2020), 1035–1084, DOI 10.1017/apr.2020.42; arXiv:1712.08097. Published author copy https://ris.utwente.nl/ws/portalfiles/portal/282573833/limit_theorems.pdf, §2.1 p1045 after Theorem 2.1. Section1.3 of arXiv https://arxiv.org/pdf/1712.08097 states iid integer-valued degrees with tail P(D>t)=L(t)t^(−γ), γ>1, and permits one parity correction. The published theorem gives Z_n/n^(2−γ+δ)→0 in probability for γ∈(1,2) and explicitly conjectures Z_n/n^(2−γ−δ)→∞ in probability for every δ>0. This note proves that exact conjecture (no additional degree-mass regularity requirement), and sharpens it to an explicit leading constant when L(t)→C∈(0,∞).

## Statements

Let D_1,...,D_n be iid nonnegative integer degrees with tail above, μ=E[D]∈(0,∞), 1<γ<2. Add one stub to the last vertex when necessary to make the total even; sample a uniform perfect matching of all stubs. Write d_i for the actual degrees, N=Σd_i, X_ij for the number of i-j edges for distinct vertices. Let Z_n be the number of deleted edges when all loops are removed and each parallel-edge class is reduced to one. Thus Z_n=number of loops+Σ_{i<j}(X_ij−1)_+. If a diagonal multiplicity convention counts loops twice, the difference is negligible for both results below.

**Theorem A.** For some fixed c>0, with probability tending to one, Z_n≥c n^(2−γ)L(√n)^2. Consequently the exact §2.1 conjecture holds for every δ>0; combining with the already proved Theorem2.1 gives the exponent 2−γ in probability.

**Theorem B.** If P(D>x)~C x^(−γ), then
$$
 Z_n/(n^{2-\gamma}\log n)\xrightarrow{P}
 \frac{C^2(2-\gamma)\Gamma(2-\gamma)}{2(\gamma-1)\mu^\gamma}.
$$
Natural logarithms. No claim is made that arbitrary slowly varying L has this same normalization or a deterministic constant.

## 1. Pairing moment lemma

For a finite list of distinct unordered pairs e={i,j}, and nonnegative integer exponents k_e, let k=Σk_e and r_v=Σ_{e∋v} k_e. Conditional on the degree sequence,
$$
 E_d\prod_e (X_e)_{k_e}
 = \frac{\prod_v(d_v)_{r_v}}{(N-1)(N-3)\cdots(N-2k+1)}.
$$
Here falling factorials are used. Indeed the product counts ordered lists of distinct matched edges within each specified pair. Choosing distinct incident stubs at every vertex gives numerator, and the probability all prescribed k disjoint stub edges appear in a uniform matching is the reciprocal denominator. The identity includes shared vertices; no independence of edges is assumed.

Suppose N is comparable to n uniformly on a degree event, every endpoint of the one or two tested pairs has degree tending to infinity uniformly, and their ratios λ_e=d_i d_j/N lie in a fixed compact subinterval of (0,∞). For every fixed exponent tuple the displayed factorial moments approach ∏λ_e^{k_e} uniformly. Therefore, uniformly over these pairs, the law of the tested multiplicities approaches independent Poisson laws with the corresponding parameters. A detailed justification of the uniformity is to choose a contrary subsequence and extract convergent parameters in their compact set. All fixed mixed ordinary moments converge by the falling-factorial identities, including higher moments at every order. Tightness follows from bounded means; higher moment bounds give uniform integrability, and any weak subsequential limit has all the moments of the independent Poisson vector. This vector is moment-determinate (its mgf is finite near zero). It follows that bounded-test expectations and expectations of functions bounded by a fixed polynomial also converge along every such subsequence, the latter by uniform integrability. Thus the contrary subsequence is impossible.

In particular, with Y_ij=(X_ij−1)_+ and ψ(t)=t−1+exp(−t), one has uniformly E_d Y_ij=ψ(λ_ij)+o(1), E_d Y_ij²=O(1), and Cov_d(Y_ij,Y_kl)=o(1) whenever the unordered pairs are distinct, **even if they share one vertex**. The last observation follows from the same formula using r_v=k_e+k_f at the shared vertex; the asymptotic product is unchanged. The analogous properties hold for 1_{X_ij≥2}, with positive conditional mean bounded away from zero. For an arbitrary deterministic family of m tested pairs satisfying the conditions, the conditional variance of either sum is O(m)+o(m²), uniformly. No time-uniform independence or matching replacement approximation is required.

## 2. Full conjecture with general slowly varying tail

By the weak law N/n→μ and one correction is negligible. Consider only indices i<n whose original degrees lie in (√n,2√n]. Their count K has binomial law with mean
$$
 E K\sim (1-2^{-\gamma})n^{1-\gamma/2}L(\sqrt n)\to\infty,
$$
by regular variation and γ<2. Its variance is at most the mean, so K/EK→1 in probability. On N∈[μn/2,2μn], each pair from this set satisfies the moment-lemma hypotheses, with λ∈[1/(2μ),8/μ], all endpoints at least √n, and N comparable to n (convergence of N/n not necessary for that lemma). There are m=K(K−1)/2 such pairs. Conditional expectation of the sum of 1_{X_ij≥2} is ≥c_0 m and conditional variance o(m²)+O(m), so conditional Chebyshev yields a sum ≥c_0 m/2 with probability tending to one on K→∞. Each of these pairs contributes at least one deleted edge. This proves Theorem A. The slowly varying positive function satisfies n^δ L(√n)^2→∞, so dividing Theorem A by n^(2−γ−δ) gives the source lower conjecture for every δ>0, without invoking a point-mass bound. Theorem2.1 of the primary source supplies the converse upper exponent.

## 3. Elementary tail estimates for the logarithmic constant

For the remainder assume P(D>x)~C x^(−γ). There is fixed K with P(D>x)≤K x^(−γ) for all x≥1. Integration by parts gives, for fixed 0<a<b,
$$
 E[D^\gamma 1_{n^a<D\le n^b}]
 \sim C\gamma(b-a)\log n.
$$
Indeed this expectation is γ∫_{n^a}^{n^b} x^{γ−1}P(D>x)dx plus endpoint terms bounded uniformly. For arbitrary 1≤A≤B the corresponding expectation is at most K'(1+log(B/A)). 

For independent D,D' write W=DD'. Conditioning on D≤t and D>t gives
P(W>t)≤K' t^(−γ)(1+log t), t≥2: the first term uses t^(−γ)E[D^γ 1_{1≤D≤t}], and the second is the degree tail. Consequently, for fixed 0<δ<1<M,
$$
 \limsup_n\frac{n^\gamma}{\log n}E\left[(W/n)^2 1_{W<\delta n}\right]\le K''\delta^{2-\gamma},
\quad
 \limsup_n\frac{n^\gamma}{\log n}E\left[(W/n)1_{W>Mn}\right]\le K''M^{1-\gamma}.
$$
These follow by layer-cake integration on [0,δn] and [Mn,∞), respectively (including the boundary term for the latter); constants depend on γ and the tail bound, not on δ,M. All subsequent estimates can use the first n−1 unmodified iid degrees. Deleted edges incident to the last vertex are bounded by d_n=D_n+1=O_P(1), hence negligible. If instead the extra parity stub is assigned to an arbitrary vertex, couple the two choices by labeling the added stub identically and changing its assigned vertex. Exactly one matched edge then changes endpoints and the deleted-edge counts differ by at most one (total edges fixed, simple edge count changes by at most one). Thus the parity placement does not affect the conclusions.

Loops also make a negligible contribution. For fixed T≥1, P(max_i D_i>T n^(1/γ))≤K T^(−γ) for sufficiently large n. The expectation of Σ D_i² 1_{D_i≤T n^(1/γ)} is O(T^(2−γ)n^(2/γ)) by integration. This proves Σ d_i²=O_P(n^(2/γ)). On N≥μn/2 the conditional loop mean Σ_i (d_i)_2/[2(N−1)] is O_P(n^(2/γ−1)). Conditional Markov makes the loop count of that same tight order. Since 2−γ−(2/γ−1)=(γ−1)(2−γ)/γ>0, this is o_P(n^(2−γ)log n).

Finally, for all distinct pairs, the exact first and second factorial identities imply on N≥μn/2 and large n
$$
 E_d Y_{ij} \le \min(E_d X_{ij},E_d(X_{ij})_2/2)
 \le K_0\min(d_i d_j/n,(d_i d_j/n)^2).
$$
The pointwise bound uses (x−1)_+≤x and ≤x(x−1)/2. For pairs not incident to the parity vertex the unconditional truncated expectations followed by Markov bound the discarded total with W/n∉[δ,M]: divided by n^(2−γ)log n, its expected value on the N lower-bound event has limsup at most K_1(δ^(2−γ)+M^(1−γ)). This allows δ↓0 and M↑∞ after n→∞.

## 4. Deterministic kernel on the interior degree band

Fix small ε>0 such that a=1−1/γ+ε < b=1/γ−ε; note a>0, a+b=1. Fix δ,M as above. Define the nonnegative bounded function
g(x)=ψ(x/μ)1_{δ≤x≤M}
and kernel H_n(d,e)=1_{n^a≤d,e≤n^b}g(de/n).
We prove
$$
 \frac{\sum_{1\le i<j<n} H_n(D_i,D_j)}{n^{2-\gamma}\log n}
 \xrightarrow{P}
 \frac{C^2\gamma^2(b-a)}2
 \int_\delta^M \psi(x/\mu)x^{-\gamma-1}dx. qquad (1)
$$

First, as t→∞, the measures t^γ P(D/t∈dx) converge on each compact subinterval of (0,∞) to Cγ x^(−γ−1)dx. This follows from tail convergence on intervals; the limiting measure is continuous, so the integral against bounded g with only endpoint discontinuities converges as well. Since this is an ordinary limit as t→∞, the error is uniform over t≥n^(1−b). Choose fixed B>max(1,1/δ,M). If Bn^a≤d≤n^b/B, then all e with δ≤de/n≤M automatically lie in [n^a,n^b], using a+b=1. For such d, set t=n/d; the conditional expected kernel equals
$$
 E[H_n(d,D')]=(d/n)^\gamma\left(C\gamma I+o(1)\right),\quad
 I=\int_\delta^M\psi(x/\mu)x^{-\gamma-1}dx,
$$
uniformly. The two boundary strips [n^a,Bn^a], [n^b/B,n^b] contribute only O(n^(−γ)): for all n^a≤d≤n^b the conditional expected kernel is bounded by K_2(d/n)^γ, and the truncated γ-moment in each fixed-ratio strip is bounded. Endpoint inclusions may be handled by the same fixed-ratio bound. Together with the truncated γ-moment asymptotic in §3, this gives
E H_n(D,D')~C²γ²(b−a)I n^(−γ)log n.

For the variance of the unordered-pair sum, disjoint pairs are independent. Since the kernel is bounded, each diagonal variance is at most O(EH_n). For a shared-vertex pair of terms, their joint expectation is E[p_n(D)^2], where p_n(d)=E H_n(d,D'). The conditional bound and d≤n^b imply sup_d p_n(d)≤K_2 n^(−γ+γb), so E[p_n(D)^2]≤sup p_n·EH_n. The total variance is thus at most
$$
 O(n^2EH_n+n^3 n^{-\gamma+\gamma b}EH_n).
$$
After division by (n^(2−γ)log n)^2, the terms are O(1/(n^(2−γ)log n)) and O(n^(γb−1)/log n), both tending to zero. This proves (1).

The same argument with g=1_{[δ,M]} instead shows that the number m of tested interior pairs is O_P(n^(2−γ)log n) (indeed has a positive asymptotic constant on this scale).

## 5. Actual matching and removal of the band cutoff

For the family of interior pairs defining H_n, all endpoint degrees are at least n^a and their products are in [δ n,M n]. On N/n→μ, λ_ij varies in a fixed compact positive interval. The pairing lemma yields
Σ_{tested}Y_ij=Σ_{tested}ψ(D_i D_j/N)+o_P(n^(2−γ)log n);
indeed the conditional mean error is o(m), while conditional variance is O(m)+o(m²) and m=O_P(n^(2−γ)log n). Uniform continuity of ψ on the compact ratio interval and N/n→μ allow substitution of μn for N, with total error o_P(n^(2−γ)log n). Thus the normalized actual interior-pair deletion sum has limit (1).

For completeness we now control all omitted pairs with compact products. With probability tending to one, max_i D_i≤n^(1/γ+ε), since the degree tail and n P(D>n^(1/γ+ε))→0. On that event and δ≤DD'/n≤M, each degree belongs to [δ n^(1−1/γ−ε), n^(1/γ+ε)]. If one endpoint lies outside [n^a,n^b], then it lies in one of the two strips
$$
 [\delta n^{1-1/\gamma-\varepsilon},n^{1-1/\gamma+\varepsilon}]
 \quad\text{or}\quad
 [n^{1/\gamma-\varepsilon},n^{1/\gamma+\varepsilon}].
$$
All indices i<n are iid. Fixing D=d in either strip, P(δ≤dD'/n≤M)≤K_3(δ)(d/n)^γ. For large n the thresholds δn/d tend uniformly to infinity, since 1/γ+ε<1 (choose ε smaller if needed). The truncated γ-moment in the union of strips is at most K_4(4ε log n+O_δ(1)). Thus the unconditional probability that one designated degree is in a strip and the product is in [δn,Mn] is O_δ(n^(−γ)(ε log n+1)).

On the degree event N≥μn/2, conditional expected Y for compact products is bounded by a constant depending on M. Combining the preceding estimate with symmetry, the expected omitted compact-product deletion sum on both high-probability degree events, divided by n^(2−γ)log n, has limsup at most K_5(δ,M)ε. Markov's inequality lets this remainder vanish in probability in the iterated limit ε↓0 at fixed δ,M. Together with §3 discarded large/small products and negligible loops and parity edges, this proves convergence in probability of the full normalized count to
$$
 \frac{C^2\gamma^2}2(2/\gamma-1)
 \int_0^\infty\psi(x/\mu)x^{-\gamma-1}dx.
$$
More explicitly, for each desired probability/error tolerance first choose δ small and M large to make tail Markov bounds small, then ε small for the compact-band remainder and deterministic interior constant, then n large for (1) and the degree events. This supplies ordinary convergence in probability, not only iterated subsequence statements.

## 6. Integral evaluation

Substitute u=x/μ. The resulting factor is μ^(−γ). For ψ(u)=u−1+exp(−u), ψ(u)=O(u²) near zero and O(u) at infinity. Twice integrating by parts, using 1<γ<2 and ψ'(u)=1−exp(−u), gives
$$
 \int_0^\infty\psi(u)u^{-\gamma-1}du
 =\frac1\gamma\int_0^\infty(1-e^{-u})u^{-\gamma}du
 =\frac{\Gamma(2-\gamma)}{\gamma(\gamma-1)}.
$$
All boundary terms vanish by the indicated powers. Multiplying the prefactors gives exactly Theorem B. Notice that the coefficient includes the typical maximum-degree cutoff through the log-band length 2/γ−1; simply using the unconditional independent-product tail would give a different coefficient, because extremely large degrees absent in a typical sample can dominate annealed expectations.

## 7. Source and priority scope

Primary published PDF §2.1 Theorem2.1 and subsequent conjecture verified directly, and arXiv §1.3 verified the iid regularly varying tail and parity convention. The full lower conjecture is unnumbered. The separate published Conjecture1.1 for Pearson correlation in the non-erased configuration model is not addressed. The source Assumption1.1 pointwise mass bound concerns later clustering results, not Theorem2.1; neither theorem here uses it. The source’s established upper exponent is explicitly credited, not re-proved.

Direct primary and current conventional searches for the deleted-edge lower conjecture, asymptotic erased-edge count, and logarithmic normalization surfaced the source paper and adjacent works, including C. Stegehuis, *Networks with communities and clustering* dissertation §2.3.1 (https://pure.tue.nl/ws/files/114257924/20190131_Stegehuis.pdf), which bounds expected degree loss at an individual vertex using the same natural kernel ψ, not the global logarithmic leading constant. Credit that prior for the local ψ expression. Repository exact source-ID search 1712.08097 returned no matches when begun. Current conventional indexed searches including aiXiv/TrueTuring found no exact prior solution; priority remains provisional pending independent source gate. No human review or Lean formalization is claimed.

## 8. Audit checklist

Test all falling-factorial identities including shared pairs; min endpoint polynomial growth; uniform integrability; joint U-statistic overlap bound and gamma moment endpoints; exact central degree band a+b=1; high-probability maximum degree restriction and strip widths; conditional Markov on degree event; loop exponent identity; parity coupling; exact integral constant and source normalization. No claim about finite mean of normalized counts, because rare large-degree events can alter it. No claim about arbitrary slowly varying exact constant.
