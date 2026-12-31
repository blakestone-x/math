# Endpoint-density criterion and complete log-periodic nonconvergence for extreme ranks

Blake Stone — 31 December 2026

## Source and scope

Zbăganu, Răducan and Rădulescu, *Computing Probabilities of Finding Extremes in a Random Set*, Mathematics 13 (2025), 3074, DOI 10.3390/math13193074, https://www.mdpi.com/2227-7390/13/19/3074, study a_n(A)=P(max(U_1,...,U_n)∈A) for iid uniform U_i on [0,1], and in §6 ask when the series of differences of endpoint powers converges. Their §5 Proposition 4 proves nonconstancy for a particular parameter regime of a log-periodic series and Remark A1 leaves the remaining regimes conjectural. We give the precise endpoint-density criterion for every Borel set and settle the complete stated log-periodic range. The Tauberian mechanism is classical (Karamata's Laplace–Stieltjes theorem); the application answers the source questions.

## 1. Exact criterion

**Theorem.** For any Borel A⊂[0,1] and p∈[0,1],
P(max_i U_i∈A)→p iff lim_{t↓0} λ(A∩[1−t,1])/t=p.
The analogous lower-endpoint statement holds for the minimum. In particular for any disjoint interval union A=⋃(α_k,β_k) from §6, the series Σ(β_k^n−α_k^n) converges iff the indicated Lebesgue density exists; its limit equals that density.

Proof. Make the change x=e^{-y}, y≥0. With b(y)=1_A(e^{-y}) and M(t)=∫_0^t b(y)dy, the exact formula becomes
a_n=n∫_0^∞ e^{-ny} b(y)dy.
Here M is nonnegative and 1-Lipschitz, M(0)=0. For each real s>0 set a(s)=s∫e^{-sy}b(y)dy. If a_n→p, then a(s)→p as real s→∞: for n=⌊s⌋≥1 the difference is bounded by ∫|s e^{-sy}−n e^{-ny}|dy, which tends to zero by substitution z=ny and dominated convergence (s/n∈[1,2]). Conversely convergence along real s implies convergence along integers.

Integration by parts gives a(s)=∫_0^∞ e^{-v} s M(v/s)dv. If M(t)/t→p, dominated convergence (sM(v/s)≤v) gives a(s)→p since ∫ v e^{-v}dv=1. For necessity let s_i→∞ be arbitrary. The functions t↦s_i M(t/s_i) are nonnegative 1-Lipschitz with value 0 at0 and bounded by t. By Arzelà–Ascoli and diagonal extraction they have a locally uniformly converging subsequence, say with limit m(t). For every z>0, apply integration by parts at z s_i and substitute to obtain
a(zs_i)=z² ∫_0^∞ e^{-zt} s_i M(t/s_i)dt→z²∫_0^∞ e^{-zt}m(t)dt.
Thus ∫ e^{-zt}[m(t)−pt]dt=0 for all z>0. For completeness, uniqueness here needs only polynomial approximation: taking z=k+1 for every nonnegative integer k and substituting x=e^{-t} shows the finite signed measure with density m(−log x)+p log x on (0,1) integrates every polynomial to zero. This density is absolutely integrable, bounded by a constant times |log x|. Weierstrass approximation implies the measure vanishes, and continuity gives m(t)=pt everywhere. Therefore every subsequence of s M(1/s) admits a further subsequence converging to p, so M(t)/t→p as t↓0.

Finally λ(A∩[e^{-t},1])=∫_0^t e^{-y} b(y)dy, differing from M(t) by at most t²/2. Since 1−e^{-t}~t, the claimed ordinary Lebesgue density is equivalent. Reflection proves the minimum version. The interval identity follows from the density n x^{n−1} of the maximum and countable additivity. ∎

## 2. Complete log-periodic result

For 0<q<1 and 0<ρ<q^{-1}−1, the source's Proposition 4 / Remark A1 considers
A=⋃_{k∈Z} (e^{−(1+ρ)q^k},e^{−q^k})
and a(s)=Σ_{k∈Z}(e^{-s q^k}−e^{−(1+ρ)s q^k}).
The intervals are disjoint because c=1+ρ<q^{-1}. We show nonconvergence of a_n for every such pair, not merely the sufficient inequality (24).

Set α=−log q and c=1+ρ∈(1,e^α). In the y variable the indicator b is multiplicatively periodic: b(y)=1 when y∈⋃(q^k,c q^k). If M(t)/t had a limit as t↓0, then by multiplicative periodicity M(qt)/(qt)=M(t)/t, the ratio would be constant for every t>0 (iterate q^k). This is impossible: M is absolutely continuous with derivative b, which takes value 1 and value 0 on nonempty open intervals. Theorem 1 proves a_n fails to converge for the entire parameter range.

One can also identify the continuous log-periodic function exactly by its Fourier coefficients. Let t∈R and S(t)=a(e^{αt})=Σ_{k∈Z}g(t−k) where g(v)=e^{-e^{αv}}−e^{-c e^{αv}}. The series converges uniformly on compact intervals: for v→−∞ use g(v)≤(c−1)e^{αv}, and for v→∞ use g(v)≤e^{-e^{αv}}. Thus S is continuous and 1-periodic. Its Fourier coefficient at integer m is
Ŝ(m)=∫_R g(v)e^{-2πimv}dv
=(1/α)∫_0^∞(e^{-y}−e^{-cy})y^{−1−2πim/α}dy.
For m=0 this equals log(c)/α by writing (e^{-y}−e^{-cy})/y=∫_1^c e^{-uy}du. For m≠0 put z=−2πim/α. The integral converges absolutely and integration by parts gives Γ(1+z)(1−c^{-z})/z = Γ(z)(1−c^{-z}). The gamma function has no zeros and 0<log(c)/α<1, so Ŝ(1)≠0. This is another direct nonconstancy proof and specifies the full log-periodic Fourier spectrum. Its cluster set along integer sample sizes is exactly [min S,max S]: for any θ∈[0,1], n_k=nearest integer to e^{α(k+θ)} satisfies (log n_k)/α−k→θ. Conversely compactness of the phase circle puts every subsequential limit in S([0,1]). The range is the closed interval by continuity.

No novelty is claimed for the classical Laplace–Stieltjes Tauberian theorem, polynomial uniqueness, or Mellin transform separately. These elementary formulations answer the literal 2025 endpoint-series and all-parameter periodic questions.

## 3. Nonfactorization of general joint extreme probabilities

The same paper's §6 notes that all studied examples with convergent limits satisfy c=ab, where a,b,c denote leader, anti-leader and joint probabilities. This is not valid for general distributions of f(U), although the source's indicator-graph examples do not contradict any claim here.

For an explicit example with continuous marginals, fix three labels L,A,B equally likely and independent T uniform on (0,1/4). Set Z=(1−T,1−T) for L, Z=(T,T) for A, and Z=(1−T,T) for B. This is the distribution of a Borel map of a single uniform variable, by splitting the unit interval into three intervals of length 1/3 and rescaling each. On the event that all three labels occur (failure probability at most 3(2/3)^n), maximum second coordinate is attained at the L observation of smallest T, and minimum first coordinate at the A observation of smallest T. Maximum first coordinate is attained at the smallest T of L and B; minimum second coordinate at the smallest T of A and B. Hence the leader event is T_L<T_B, the anti-leader event T_A<T_B, and the joint event both, where T_J denotes the smallest T for label J. By permutation symmetry among the three iid labels conditional on all occurring, these distinct times have all six strict orders equally likely. Therefore
a_n→1/2, b_n→1/2, c_n→1/3≠1/4.
This refutes only a potential generalization of the observed product formula, not the specific graph-indicator theorem.

The example can also be checked without limiting Poisson processes or any regularity assumption on marginal quantiles. It is consistent with the positive joint-extremes theorem of the companion manuscript.

## Related work

- Zbăganu, Răducan and Rădulescu (2025), DOI 10.3390/math13193074, especially §5 Proposition 4, Remark A1, §6. Their construction and sufficient nonconvergence regime are antecedents, and their open all-parameter claim is the precise extension.
- Bingham, Goldie and Teugels, *Regular Variation* (1987), §1.7, classical Karamata Tauberian theory. The proof in §1 is elementary in this special bounded-density setting and explicitly reproduces the needed implication.
- Răducan et al. (2022), DOI 10.3390/math10101623, and companion exact joint-corner criterion, for leader/anti-leader definitions.

No claim about arbitrary weakly converging sequences of probability measures is made: the criterion concerns this specific maximum-law family and the associated endpoint-power series.

Prior update and additional direct reference: Răducan and Zbăganu, *The Leader Property in Quasi Unidimensional Cases*, Mathematics 10 (2022), 4199, DOI 10.3390/math10224199, §6, explicitly reports not finding an example with c different from ab. Section 3 above supplies such an example in the general mapped-uniform setting, without contradicting that paper's specific positive formula cases. Current/historical scoped checks found no matching source-specific endpoint criterion, full log-periodic regime, or this explicit counterexample; classical Tauberian theory remains credited. Independent mathematical review and scoped priority gate completed.
