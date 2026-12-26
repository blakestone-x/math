# Random universal arrays: sharp Gumbel window for growing quotas \(r=o(k^{d-1})\)

**Post-audit status (December 26, 2026):** Two independent mathematical/source cold checks PASSED: [independent-audit.md](independent-audit.md), [prior-audit.md](prior-audit.md). Frozen pre-status SHA-256 e47d44ba1b71a4af2503c8cf3554368aac9f9e3cf74a60175c9fd18c10ba7b96. Historical candidate wording describes pre-audit state. Research priority provisional; no external acceptance or full Lean proof claim. See [priority review](priority-screen.md). 

Private mathematical candidate, 26 December 2026. Companion to the independently audited fixed-quota manuscript 14013 UTF-8 bytes SHA-256 5326fd8164ff8ea5ff8b398875ada3e9d72a47eb9d7b918d085a405df789935e. Its author supplied the fixed-quota real thinning and tilted PGF argument, and this companion adds sharper overlap exponent and quantitative analytic coefficient recovery. Same research program, not another named conjecture. Primary source Pavez-Signé–Quiroz–Sanhueza-Matamala, *Universal arrays*, Discrete Math. 344 (2021), 112626, arXiv:2001.05767, Theorem 3 and Section 3 overlap mechanism credited. Question 10 deterministic explicit construction is distinct (already existing repo packet). Conventional author/title and growing-quota critical-window searches found original and general coupon-collector work, not this array theorem; live exact repository check for universal arrays growing quota empty. Existing fixed-quota theorem is explicitly credited, no definitive priority claim.

## 1. Exact theorem and center

Fix integers d,q≥2. For each k let \(r=r_k\in\mathbf N\) be any sequence satisfying
\[
1\le r=o(k^{d-1}).
\tag{1}
\]
Let the n-by-…-by-n d-dimensional array contain independent uniform letters in [q], and pattern copies be choices of increasing k-subsets in each coordinate as in the source. Put
\[
M=q^{k^d},\quad L=\log M=k^d\log q,\quad
\mu={\binom nk^d\over M},\quad
W=\#\{\text{patterns occurring fewer than }r\text{ times}\}.
\]
Define the exact real center \(b=b(k,r)>0\) as the unique solution
\[
M e^{-b}\sum_{m=0}^{r-1}\frac{b^m}{m!}=1.
\tag{2}
\]
Then if \(\mu-b\to c\in\mathbf R\),
\[
W\Rightarrow\operatorname{Poisson}(e^{-c}),\qquad
\Pr(W=0)\longrightarrow \exp(-e^{-c}).
\tag{3}
\]
If μ−b→−∞ or +∞ the latter probability tends respectively to zero or one. Put
\[
n_*=(k!)^{1/k}q^{k^{d-1}/d} b^{1/(dk)},\qquad
w={n_*\over dk b}.
\tag{4}
\]
For an infinite iid array let H be the least order containing each pattern at least r times. Then
\[
(H-n_*)/w\Rightarrow\text{standard Gumbel}.
\tag{5}
\]
Here n,n_*,w refer to host orders, not total cells. No claim for arbitrary growing dimension, alphabet, or quotas outside (1). For fixed r this reproduces the previous center to o(1) in μ; for growing r, using only the old explicit approximation may not be accurate on the order-one μ scale, so the implicit exact (2) is essential.

To justify (2), \(e^{-b}\sum_{m<r}b^m/m!\) is continuous strictly decreasing from 1 to 0 for b>0 (derivative \(-e^{-b}b^{r-1}/(r-1)!\)), and M>1. Since b≥L by the term m=0, while for any fixed η>0 at b'=(1+η)L the logarithm of the sum is ≤log r+(r−1)\log b'=o(L) by (1), the solution has \(b/L\to1\). In particular if μ−b bounded then μ∼L. For any c_k→c finite,
\[
M e^{-b-c_k}\sum_{m<r}{(b+c_k)^m\over m!}
=e^{-c_k}\frac{\sum_{m<r}(b+c_k)^m/m!}{\sum_{m<r}b^m/m!}
\longrightarrow e^{-c},
\tag{6}
\]
since the ratio is a weighted average of \((1+c_k/b)^m=1+o(1)\) uniformly over 0≤m<r, using r/b→0.

## 2. Exponentially sharp relative avoidance at scale \(K=k^{d-1}\)

For the rest of the proof assume μ−b bounded. As already in the fixed-quota theorem, binomial bounds give
\[
n\sim (k/e)q^{k^{d-1}/d},\qquad k^2/n\to0.
\tag{7}
\]
For clarity, n≥(k!)^{1/k}q^{K/d}\mu^{1/(dk)} from binom≤n^k/k!, hence k²/n→0; then \(\binom nk=(n^k/k!)(1+O(k^2/n))\), μ∼L and Stirling give the asymptotic.

Fix any integer s≥1 and distinct pattern tuple τ_1,…,τ_s. Pattern-box events depend on iid letters; independently retain each event of pattern j with any probability t_j∈[0,1]. Events adjacent in the strong dependency graph exactly when their boxes share cells. Let p_* be maximal individual event probability, m total mean, δ maximal sum of adjacent probabilities, and Δ sum of unordered-edge intersection probabilities. As in the parent, p_*≤1/M, m≤sμ, δ≤sμ(k²/n)^d, since independent coordinate choices intersect each fixed k-set with probability at most k²/n. Thus
\[
mp_*+m\delta=O(e^{-c_1 K})
\tag{8}
\]
for some c_1>0 and every sufficiently large k (polynomial factors absorbed), uniformly in patterns and retention probabilities. Indeed \(n^d\sim (k/e)^d q^K\).

For Δ, distinct patterns in the same box are mutually exclusive. Distinct overlapping boxes with coordinate intersection sizes i_l∈[1,k], not all k, have union of size 2k^d−Πi_l, so compatibility gives joint probability at most \(q^{-2k^d+\prod i_l}\). Number of potential second boxes for fixed first exactly \(\prod_l\binom{k}{i_l}\binom{n-k}{k-i_l}\). Ordered pair upper bound yields
\[
\Delta\le s^2\mu\sum_{\substack{i_l\in[1,k]\\\mathrm{not\ all}\ k}}
q^{-k^d+\prod i_l}\prod_l\binom{k}{i_l}
\frac{n^{k-i_l}}{(k-i_l)!}.
\tag{9}
\]
AM–GM \(\prod i_l\le d^{-1}\sum_l i_l^d\) bounds each summand by \(\prod_l F(i_l)\), with F(k)=1 and
\[
F(i)=q^{(i^d-k^d)/d}\binom{k}{i}\frac{n^{k-i}}{(k-i)!}.
\]
We sharpen the parent F(i) bound to \(F(i)\le e^{-c_2K}\) uniformly for every 1≤i<k. Write j=k−i. For arbitrarily small fixed η>0, (7) yields n≤(1+η)(k/e)q^{K/d}, and j!≥(j/e)^j. Therefore
\[
\log F(i)\le -\frac{\log q}{d}i(k^{d-1}-i^{d-1})
+\log\binom{k}{j}+j\log(k/j)+j\log(1+\eta).
\tag{10}
\]
If i≥k/2, then \(k^{d-1}-i^{d-1}\ge(d-1)i^{d-2}j\), so \(i(k^{d-1}-i^{d-1})/d\ge [(d-1)/d]2^{-(d-1)} K j\). Positive terms in (10) at most \(Cj\log k\), by elementary binomial bound; hence log F≤−c_d(\log q)Kj/2 for large k, where \(c_d=(d-1)/(d\,2^{d-1})>0\). If i<k/2, then \(i(k^{d-1}-i^{d-1})/d\ge c'_d K i\), with \(c'_d=(1-2^{-(d-1)})/d>0\). Here \(\log\binom{k}{j}=\log\binom{k}{i}\le i(1+\log k)\), while \(j\log(k/j)=j\log(1+i/j)\le i\); together ≤\(\frac14 c'_d(\log q)K i\) eventually. Choose η so small that \(\log(1+\eta)\le\frac14 c'_d\log q\). Since j≤k≤K and i≥1, the final term is also ≤\(\frac14 c'_d(\log q)Ki\). Hence log F≤−½ c'_d(\log q)Ki. Both cases yield fixed c_2>0 depending on d,q. In (9) some i_l<k, and at most k^d terms, so
\[
\Delta\le s^2\mu k^d e^{-c_2 K}=O(e^{-c_3K}).
\tag{11}
\]
All constants can depend on fixed s,d,q but not tuples, marks, or r.

Use the independently audited parent conditional-local-lemma avoidance identity with quantitative bounds:
\[
-m-O(m\delta+mp_*)\le\log\Pr(\mathrm{avoid\ all})\le -m+\frac{\Delta}{1-(1+2\delta)\delta}.
\]
Its strong graph assumptions verified above; no positive association assumption. Substituting (8),(11) gives the exact relative estimate
\[
\Pr(\mathrm{no\ retained\ copies})=
\exp\left[-\mu\sum_{j=1}^s t_j+O(e^{-c_s K})\right].
\tag{12}
\]
Here and below c_s>0 may shrink at each step; all estimates uniform over pattern tuples and real thinning probabilities.

## 3. Quantitative analytic propagation lemma

We supply elementary polynomial proof of the small-real-interval to complex-disk propagation needed for growing coefficients; no unproved extension of avoidance to complex probabilities is used.

Fix \(\rho=1/(16e)\). Suppose F is analytic on unit disk with sup |F|≤2 there and \(|F(x)|\le\delta\) for all x∈[0,ρ], where 0<δ<1. Then there are absolute constants C,β>0 such that
\[
\sup_{|z|\le\rho}|F(z)|\le C\delta^\beta.
\tag{13}
\]
Indeed Taylor coefficients at zero have magnitude ≤2 by Cauchy's estimate with radii tending to 1. Truncate at degree N≥1. Tail on disk |z|≤ρ is ≤\(2\rho^{N+1}/(1-\rho)\). Write polynomial \(P_N\) by Lagrange interpolation on N+1 equispaced nodes \(z_j=j\rho/N,\ j=0,\ldots,N\). For |z|≤ρ the numerator of its j-th interpolation basis has magnitude ≤(2ρ)^N, denominator magnitude \((\rho/N)^Nj!(N-j)!\). Hence
\[
\sum_{j=0}^N|\ell_j(z)|\le (2N)^N \frac{2^N}{N!}\le(4e)^N.
\]
Each |P_N(z_j)|≤δ+Cρ^{N+1}. Therefore
\[
|F(z)|\le(4e)^N\delta+C(4e\rho)^N+C\rho^{N+1}.
\]
Choose \(N=\lfloor\log(1/\delta)/(2\log(4e))\rfloor\) for sufficiently small δ (≥1); first term ≤δ^{1/2}, second decays because 4eρ=1/4, third likewise. Floors give only a fixed factor; for remaining bounded δ enlarge C. This proves (13).

For s fixed, if F analytic on unit polydisk, uniformly bounded by 2, and ≤δ on real cube [0,ρ]^s, apply (13) successively in each variable, holding previously extended coordinates in |z_j|≤ρ and later ones in [0,ρ]. Each application has the same full-unit-disk bound ≤2 for the chosen variable because all other coordinates lie in unit disk. The result is
\[
\sup_{|z_j|\le\rho,\ \forall j}|F(z_1,\ldots,z_s)|\le C_s\delta^{\beta^s}
\tag{14}
\]
with fixed s-dependent constant. Iterated one-variable Cauchy extraction then bounds the absolute coefficient at any nonnegative multi-index m by \(C_s\delta^{\beta^s}\rho^{-\sum_j m_j}\).

## 4. Growing Poisson tilt and uniform relative low counts

Let \(X_j=X_{\tau_j}\). Since r/μ→0, use real retentions \(t_j=1-r z_j/\mu\) for z_j∈[0,1]. Conditional no-retained probability is \(\prod_j(r z_j/\mu)^{X_j}\) (0⁰=1). Equation (12) gives
\[
E\prod_j(r z_j/\mu)^{X_j}=
\exp[-s\mu+r\sum_j z_j+O(e^{-c_sK})].
\tag{15}
\]
Normalize by its value at all ones
\[
Z=E(r/\mu)^{\sum_j X_j}
=\exp[-s\mu+sr+O(e^{-c_sK})]>0.
\]
The tilted probability law weights each count vector by \((r/\mu)^{\sum X_j}/Z\). Its PGF G is a finite polynomial with nonnegative coefficients summing to one, hence |G|≤1 in unit polydisk. The comparison PGF \(P(z)=\exp[r\sum(z_j-1)]\) of s independent Poisson(r) variables likewise has absolute magnitude ≤1 there. For real z_j∈[0,1], division in (15) gives
\[
G(z)=P(z)\exp[O(e^{-c_sK})],\qquad |G(z)-P(z)|\le C_s e^{-c_sK}.
\tag{16}
\]
The bound is absolute and uniform despite r varying, since real P≤1. Apply (14) to G−P with δ=C_s e^{-c_sK}. Under a decreased positive c_s', Cauchy coefficient estimate on fixed polydisk gives
\[
\left|\Pr_{\rm tilt}(X_j=m_j,\forall j)
-e^{-sr}\prod_j\frac{r^{m_j}}{m_j!}\right|
\le C_s e^{-c_s'K}\rho^{-\sum_j m_j}.
\tag{17}
\]
For every m_j in [0,r−1], the comparison mass is ≥e^{-sr}, since \(r^{m}/m!\ge1\) for 0≤m<r, including r=1. Dividing (17) by this mass bounds relative error by
\[
C_s\exp[-c_s'K+sr(1+|\log\rho|)]=o(1)
\tag{18}
\]
from r=o(K) for each fixed s. This establishes uniform relative probability across all low multi-indices and distinct tuples, not just top index. Undo tilt exactly using Z:
\[
\Pr(X_j=m_j,\forall j)
=Z(\mu/r)^{\sum_j m_j}\Pr_{\rm tilt}(X_j=m_j,\forall j)
=(1+o(1))e^{-s\mu}\prod_j\frac{\mu^{m_j}}{m_j!}.
\tag{19}
\]
The uniform relative error bound allows summing over all r^s low multi-indices even though r grows: weighted positive terms sum with the same relative error. Thus
\[
\Pr(X_j<r,\forall j)
=(1+o(1))\left[e^{-\mu}\sum_{m<r}\frac{\mu^m}{m!}\right]^s.
\tag{20}
\]
This proves the multivariate low-tail calibration at growing quota without claiming ordinary Poisson approximation is accurate in such rare-event region. We never use complex thinning marks, only complex analytic continuation of bona fide tilted PGFs.

## 5. Factorial moment, host-order and scope

The factorial moment \(E(W)_s\) is sum over distinct tuples of pattern low-count probabilities, exactly (M)_s times the uniform expression (20). Combining (6) with μ−b→c and (M)_s/M^s→1 gives \(E(W)_s\to e^{-cs}\) for each fixed s. The Poisson factorial-moment method (tightness by first moment, higher moment uniform integrability, determinacy) gives (3), including convergence of the atom W=0.

By (4) and b∼L, n_* is exponentially large in K, and w→∞. For an integer host order \(n=n_*+cw+o(w)\),
\[
\mu=b(n/n_*)^{dk}(1+O(k^2/n))^d=b+c+o(1).
\]
This follows from \(dk\log(n/n_*)=c/b+o(1/b)\), b k²/n→0, and binomial expansion. Integer rounding negligible. Nested finite host arrays within the infinite iid array make all pattern counts nondecreasing in n. For divergent μ−b, compare to fixed ±C order window in (4) and then send C→∞, obtaining zero or one outside limits. For each fixed k, r is finite, and infinitely many mutually disjoint k-boxes provide independent positive chances for each of finitely many patterns; all occur at least r times eventually almost surely. Then \(\{H\le n\}=\{W=0\}\) and (5) follows.

For fixed r, the implicit b differs from \(L+(r-1)\log L-\log((r-1)!)\) by o(1): since b∼L, the top term of the finite sum in (2) dominates and hence b=L+(r−1)log b−log((r−1)!)+o(1), replacing log b with log L incurs o(1). For r varying, no such replacement on the μ-window scale is asserted. The regime \(r=o(k^{d-1})\) is sufficient from exponential overlap and analytic propagation; no claim of necessity, no result for \(r\asymp k^{d-1}\) or larger, no external peer review or publication.
