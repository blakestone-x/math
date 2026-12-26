# Small cycles in near-uniform Mallows permutations: odd Poisson law and even/all law of large numbers

**Status:** Independent internal mathematical audits passed. External expert review and novelty remain provisional. Frozen pre-publication proof SHA256: `145a54d56bc14918363d0286c8bdfe17755a93d5f12e8c5c9d173d6e39bc0aca`. 


**Internally audited answer to part of the open near-one phase question in He–Müller–Verstraeten (HMV), arXiv:2201.11610v2 §10 printed p40 (PDF page index39).** Their fixed-q theorems distinguish odd/even counts above one, and ask what happens for q(n)→1. This note establishes the full fixed-bounded-size count laws of large numbers and nondegenerate odd-cycle law in the previously different regime n|log q_n|→∞, q_n→1, no lower rate assumption beyond divergence. The finite n|log q| limit is already Mukherjee's joint Poisson theorem, credited below. We do not yet prove centered fluctuations of the diverging counts; in particular the separate open Gaussian-versus-Poisson fluctuation question is not declared fully resolved.

## 1. Theorems

Let Π_n be Mallows(n,q_n), with weight q_n^{inv(π)}, q_n>0. Put δ_n=|log q_n|, assume δ_n→0 and nδ_n→∞. Let C_k be the number of cycles of length k. Define the logistic probability density
\[
 f(x)=\frac{1}{4\cosh^2(x/2)}=\frac{e^{-x}}{(1+e^{-x})^2}.
\]
All convolutions below are ordinary densities on R, and f^{*1}=f.

(A) If q_n<1 (or eventually so), then for each fixed finite vector of lengths k,
\[
 \frac{C_k(\Pi_n)}{n\delta_n}\longrightarrow a_k:=\frac{f^{*k}(0)}{k}
\]
jointly in probability and in every finite positive moment, with mixed polynomial moment convergence as well.

(B) If q_n>1 (or eventually so), then for each fixed finite vector of odd lengths k, their unnormalized counts converge jointly to independent Poisson variables of means 1/(2k), with convergence of all mixed moments. For every fixed even k,
\[
 \frac{C_k(\Pi_n)}{n\delta_n}\longrightarrow a_k=\frac{f^{*k}(0)}{k}
\]
jointly in probability and in every positive finite moment. All preceding odd/even convergences hold jointly, with mixed moments (even coordinates become deterministic). Both parities of n have the same limit. In particular C_1→Pois(1/2), not merely mean tending to 1/2 after the fixed-q limit.

(HMV normalized m_1 asymptotic below one already gives the constant 1/4 in the ordered limits n→∞ then q↑1; our first two constants are a_1=1/4, a_2=1/12 since ∫f²=1/6. HMV's fixed-q above-one mean 1/2 as q↓1 is already known, not new. Our joint triangular-array proof explains the factor 1/2 for every odd cycle through an exact geometric determinant.)

The proof establishes a stronger mesoscopic finite prescribed-edge local limit: for Σ_n∼Mallows(n,e^{-δ_n}), any fixed m distinct prescribed rows i_s and distinct columns j_s with
\[
 \delta_n\min(i_s,n+1-i_s,j_s,n+1-j_s)\to\infty,\qquad
 |\delta_n(j_s-i_s)|\le M
\]
uniformly over such configurations, their assignment probability obeys
\[
 \mathbb P\{\Sigma_n(i_s)=j_s,\ 1\le s\le m\}
 =\delta_n^m\left(\prod_{s=1}^m f(\delta_n(j_s-i_s))+o(1)\right). \tag{1}
\]
Here uniformity is interpreted for any diverging lower bound on distances in δ units; equivalently every sequence satisfying these assumptions has vanishing error. For all assignments with distinct rows and columns, even near boundaries or of arbitrary displacement,
\[
 \mathbb P\{\text{all assignments}\}
 \le K_m\delta_n^m\exp\left(-\delta_n\sum_s|j_s-i_s|\right) \tag{2}
\]
for sufficiently large n. These are actual finite-permutation probabilities. No approximate coupling to a fixed-bias infinite permutation with an uncontrolled error is needed.

## 2. Exact deletion of prescribed entries

Set q=e^{-δ}, N=n-m. The Mallows normalization is
\[
 Z_{n,q}=\sum_\pi q^{inv(\pi)}=\prod_{h=1}^n\frac{1-q^h}{1-q}
\]
by the usual independent insertion-rank decomposition (or direct induction by the position of the largest value). Fix m assignments i_s→j_s. Remove their rows and columns and relabel both ordered complements increasingly to [N]. Each residual permutation τ on [N] expands uniquely to the originally prescribed permutation. Let I_s count residual row indices strictly before i_s, J_s residual column indices strictly below j_s. Let
\[
 B_s=\#\{r\le I_s:\tau(r)>J_s\}.
\]
The inversions involving the prescribed point s and a residual point equal
\[
 D_s=J_s-I_s+2B_s\ge|J_s-I_s|.
\]
Indeed B_s counts chosen large values to its left, while there are J_s−(I_s−B_s) residual small values to its right. Let D_0 count inversions among the m prescribed points, fixed. Exact probability is therefore
\[
 \frac{Z_{N,q}}{Z_{n,q}}\,E_{\tau\sim\mathrm{Mallows}(N,q)}
 \left[e^{-\delta(D_0+\sum_s D_s)}\right]. \tag{3}
\]
Because m fixed, nδ→∞ and δ→0,
\[
 Z_{N,q}/Z_{n,q}=(1-q)^m/\prod_{h=N+1}^n(1-q^h)
 =\delta^m(1+o(1)).
\]
Also |J_s−I_s−(j_s−i_s)|≤m (numbers of removed rows and columns differ by at most m−1). Each D_s is nonnegative, D_0≥0, which proves the global bound (2).

To obtain (1) we need only a concentration result for the prefix cross-count B_s inside the *unconditional* residual Mallows law. No delicate dependence between the finitely many different crossing counts is needed.

## 3. Prefix subset as conditioned independent Fermi–Dirac occupancies

If τ∼Mallows(N,q), for any 0≤I≤N the unordered set of its first I entries has law on I-element subsets S⊂[N] proportional to q^{Σ_{j∈S}j}. This follows because crossing inversions between the first block and the rest equal Σ_{j∈S}j−I(I+1)/2, while sums over orders within the two blocks contribute Z_{I,q}Z_{N−I,q}, independent of S.

For 0<I<N choose real fugacity center a with
\[
 p_j=(1+e^{\delta(j-a)})^{-1},\qquad \sum_{j=1}^N p_j=I.
\]
There is a unique a by continuity and strict monotonicity. If X_j independent Bernoulli(p_j), the set of indices where X_j=1 conditioned on ΣX_j=I has exactly the above prefix-subset law: unconditioned weight is common factor times ∏_{j∈S}p_j/(1-p_j)=e^{\delta aI}q^{Σ_{j∈S}j}. Thus the cross-count B at threshold J has the law of Σ_{j>J}X_j conditional on total I.

Suppose δ min(I,N−I)→∞ and d=δ(J−I) bounded. Then
\[
 \delta(a-I)\to0,\quad
 \delta\sum_{j=1}^N p_j(1-p_j)\to1,\quad
 \delta\sum_{j>J} p_j-\log(1+e^{-d})\to0. \tag{4}
\]
Here and below errors uniform along all configurations with these bounds. For a=I+c/δ with fixed real c, subtract the deterministic count I and use Riemann sums on the shifted lattice x=δ(j−I):
\[
 \delta\sum_{j=1}^N[(1+e^{\delta(j-I)-c})^{-1}-1_{j\le I}]
 \to \int_{\mathbb R}[(1+e^{x-c})^{-1}-1_{x\le0}]\,dx=c.
\]
The integrand is integrable, piecewise continuous, exponentially bounded outside a fixed interval; endpoints go to ±∞, so ordinary shifted-lattice Riemann sums with uniformly bounded tails apply. For each c>0 and −c this brackets the fugacity solution, proving the first assertion. Now apply the same Riemann argument to p(1−p) whose integral over R equals one, and to p over x>d whose integral is log(1+e^{-d}), with bounded d and δ(a−I)→0. Uniformity of the last moving threshold follows from bounded continuous integrands and monotonic integral comparison (or subsequence compactness for d).

For completeness the conditioning probability satisfies
\[
 \mathbb P\{\sum X_j=I\}\sim (2\pi v)^{-1/2},\quad
 v=\sum p_j(1-p_j)\sim\delta^{-1}. \tag{5}
\]
Proof: the mean is exactly the integer I. For a real Fourier variable t in [-π,π], the absolute characteristic function is bounded by exp(−2v sin²(t/2)) since each Bernoulli characteristic modulus squared equals 1−4p(1−p)sin²(t/2). For |t|=O(v^{-1/2}), the centered log characteristic expansion is −v t²/2+O(v|t|³) uniformly in all p_j: E|X_j−p_j|³≤p_j(1−p_j), Taylor remainder bounded by |t|³ times that quantity, and log expansion's quadratic correction bounded by O(t⁴ p_j(1−p_j)). This uses a small fixed range where each centered factor is uniformly close to 1. Fourier inversion at the mean integer after scaling by √v converges by dominated convergence to the Gaussian integral, using sin(|t|/2)≥|t|/π. This proves (5), no assumption on nδ rate.

Unconditionally Var(Σ_{j>J}X_j)≤v=O(δ^{-1}), so by Chebyshev δ-scaled deviations from the mean of fixed size have probability O(δ). Conditioning on total I divides by a probability of order √δ, still giving o(1). Combining with (4), under the prefix subset law
\[
 \delta B-\log(1+e^{-d})\to0 \quad\text{in probability}.
\]
Consequently δD=δ(J−I)+2δB converges in probability to
\[
 d+2\log(1+e^{-d})=-\log f(d)
\]
uniformly for bounded d and bulk endpoints. For multiple prescribed entries, apply this to each (I_s,J_s) under the same τ; a finite union bound gives simultaneous concentration, without independence requirements. D_0=O(m²). As the integrand in (3) lies in [0,1], bounded convergence in probability gives expectation tending to ∏f(d_s), with d_s=δ(j_s−i_s)+O(mδ). This proves (1).

## 4. Reversal and the two geometric scales

For q_n<1, directly use Σ_n. For q_n>1 let Π_n=r_n∘Σ_n with r_n(j)=n+1−j and Σ_n∼Mallows(n,e^{-δ}); indeed inv(r_n∘σ)=n(n−1)/2−inv(σ).

Each directed cycle of length k is represented exactly k times by an ordered tuple of k distinct vertices (i_1,...,i_k) with prescribed arcs Π_n(i_l)=i_{l+1}, i_{k+1}=i_1. For a product of falling factorial counts (C_k)_{s_k}, it is represented by ordered disjoint tuples for each cycle, divided by ∏ k^{s_k}. Distinct cycles of a permutation cannot intersect, so no additional configurations contribute, and the factorial convention excludes repetitions. For a prescribed collection with total D vertices, apply (1) and (2), using targets j_l=i_{l+1} below one, and j_l=n+1−i_{l+1} above one. All target values distinct when the cycle vertices globally distinct.

In the formulas below, center C=(n+1)/2, x_l=δ(i_l−C). The lattice δ(Z−C) is either integral or half-integral shift in units δ, and all Riemann arguments hold uniformly in this shift.

### 4a. Reversed odd k

For q_n>1 and k odd, each δ displacement in the underlying Σ_n is −(x_l+x_{l+1}). The linear map A_k x=(x_l+x_{l+1})_{l=1}^k has determinant 2 in absolute value when k odd, including k=1 where it is twice the argument. For example its eigenvalues are 1+ζ where ζ runs over the kth roots of unity, whose product is 1−(−1)^k=2. Since the map is invertible in fixed dimension, Σ|x_l+x_{l+1}|≥c_k Σ|x_l|. Therefore the tail of the sum of assignment upper bounds (2) outside a fixed box |x_l|≤M tends to zero uniformly as M→∞ after multiplying by δ^k and summing over the shifted lattice. This follows directly from product geometric sums bounded uniformly after δ scaling. On that fixed box all indices are bulk since nδ→∞, and (1) gives the uniform local approximation. Removal of coincident vertices costs O_M(δ) in the Riemann sum (each equality removes one free lattice coordinate; there are finitely many equalities). Hence
\[
 EC_k\to \frac1{k}\int_{\mathbb R^k}\prod_{l=1}^k f(x_l+x_{l+1})\,dx
 =\frac1{2k}(\int f)^k=\frac1{2k}. \tag{6}
\]
Similarly any fixed ordered disjoint collection of odd cycles has a block-diagonal invertible transformation with determinant 2 per cycle. Upper bound factorizes over blocks, collision equalities vanish after compact truncation, and the identical Riemann integral gives all mixed factorial moments ∏(1/(2k))^{s_k}. These are precisely those of independent Poisson variables. Tightness and moment convergence follow by the multivariate factorial moment method: larger-order bounds give uniform integrability of lower moments, and the product Poisson law is moment determinate (exponential moments). This proves the nondegenerate odd law without an n-parity assumption.

### 4b. Ordinary cycles and reversed even cycles

For q_n<1, define y_l=δ(i_l−i_1) and y_1=0. Below one all successive displacement variables become y_{l+1}−y_l. For q_n>1 with k even put s_l=(−1)^{l-1} and use instead
\[
 y_l=\delta[(i_l-C)-s_l(i_1-C)],\qquad y_1=0.
\]
Then x_l+x_{l+1}=y_l+y_{l+1}, including the last/first edge because k even. These coordinates form an exact shifted integer lattice independent of the anchor i_1: for s_l=1, y_l=δ(i_l−i_1); for s_l=−1, y_l=δ(i_l+i_1−n−1). Both are integer multiples of δ. In either case the linear map from (y_2,...,y_k) to the vector of k displacement values (with one linear relation) is injective, and the sum of displacement absolute values dominates c_k Σ_{l≥2}|y_l|. This follows by recursively solving y_{l+1} from the lth displacement and y_l. For k=1 below one no relative variables; interpret integral in dimension zero. For k even above one, set z_l=s_l y_l. Then y_l+y_{l+1}=s_l(z_l−z_{l+1}) and absolute values, and f, are unaffected since f even. Thus both models have the same limiting relative integral
\[
 \int_{\mathbb R^{k-1}}\prod_{l=1}^k f(z_{l+1}-z_l)\,dz_2\cdots dz_k=f^{*k}(0), \quad z_1=z_{k+1}=0. \tag{7}
\]

The global bound (2), anchored at i_1, gives uniformly O_k(δ) for the sum over its relative vertices (δ^k times O(δ^{-(k-1)})); all excluded boxes |y_l|>M contribute o_M(1)δ uniformly. Restrict anchors to εn≤i_1≤(1−ε)n; then all relative bounded box vertices, normal or reflected, and all underlying target sites are bulk at δ scale. The local approximation (1) is uniform over these anchors and bounded relative vertices. Coincidence constraints COST o(1) after the normalized nδ sum. Below one equalities are y_l=y_h, removing a lattice variable, including one anchor equality y_l=0; for reversed even same sign l,h also removes a variable, and opposite sign equality imposes one affine relative-coordinate relation (or if one is anchor, fixes the other relative coordinate). All such relations cost O_M(δ) uniformly for each anchor. The free anchor fraction tends to 1−2ε; boundary anchor contribution bounded by O_k(εδn), negligible after ε→0. This proves mean C_k∼nδ f^{*k}(0)/k.

For joint factorial moments of any collection of these dimension-one-anchor cycles, choose each anchor independently in [n]; select their relative coordinates bounded by M and anchor bulk εn. The product bound (2) shows large relative variables and boundary anchors negligible after dividing by (nδ)^b for b such cycles. On compact relative boxes the local limit (1) holds uniformly and product-factors. A collision equality between different cycles costs O(δ) relative volume if at least one of the equal vertices is relative/nonanchor (condition all other coordinates, the equality fixes one relative lattice coordinate). If both are anchors it costs O(1/n) in their count. These bounds also cover k=1 anchored cycles where only anchor-anchor equalities possible. Within each tuple use preceding same-cycle bounds. Therefore the product Riemann sum divided by (nδ)^b tends to ∏ f^{*k}(0)/k per anchored cycle, with all multiplicities included. Falling factorial moments imply the corresponding ordinary normalized mixed moments because nδ→∞ and lower factorial orders are uniformly bounded after their own normalizations. In particular second moments match the squares of means, proving joint L² convergence to constants, and all higher moment bounds give convergence in every finite positive L^p.

### 4c. Mixed reversed odd and even orders

For a collection of odd cycles and even anchor cycles, take absolute centered boxes for odd cycles and relative boxes plus bulk anchors for even cycles. Then the same global exponential upper bound (2) factors and gives negligible odd-coordinate and even-relative tails, plus negligible even-boundary anchors under the total normalization (nδ)^{number of even cycles}. Collision constraints within/between blocks vanish as before: among odd vertices they remove one relative δ-lattice degree of freedom; between odd and even nonanchor vertices they fix an even relative or odd lattice coordinate once all others fixed; if an even anchor equals an odd chosen vertex they fix the anchor, costing O(1/n). Thus (1) and Riemann sums factor into the product of odd integrals (6) and even integrals (7) with the right normalization. This gives all mixed factorial moments and the announced joint convergence (odd product-Poisson and deterministic even vector), with convergence of all mixed ordinary moments as well.

## 5. Explicit explanation of the transition and already-known finite window

When q>1 is fixed, HMV Theorems 1.2–1.3 give diverging even counts and parity-dependent tight odd counts, and Theorem1.6 shows the expected number of fixed points in either parity limit tends to 1/2 as q↓1. They ask for near-one triangular analysis in §10. Here the geometry is explicit: reflection forces alternating locations across the midpoint. Odd cycle length closes the alternation only in an O(δ^{-1}) window around the midpoint, and the exact odd linear system has determinant 2; even length leaves one unrestricted anchor spanning n sites and hence gives nδ scaling. This accounts for all fixed odd means 1/(2k) and their full Poisson laws. At q=1 the uniform Poisson(1/k) law remains different.

The nδ bounded window was already answered by S. Mukherjee, arXiv:1509.04552, EJP 2016, Corollary 1.5, using uniform prescribed-point local probabilities (Theorem1.1/Eq1.5), and Starr's permuton. If n log q_n→β∈R, the cycle vector has independent Poisson laws with means
\[
 \kappa_k(\beta)=\frac1k\int_{[0,1]^k}
 \prod_{l=1}^k \rho_{-\beta}(x_l,x_{l+1})\,dx,\quad x_{k+1}=x_1,
\]
where ρ_a is Starr's Mallows permuton density for q≈e^{-a/n}. In particular κ_k(0)=1/k. We credit these fully as prior. To illustrate the first-cycle crossover on the reflected side β>0, the integral from that prior formula is explicitly
\[
 \kappa_1(\beta)
 =\int_0^1\frac{(\beta/2)\sinh(\beta/2)}
 {[e^{\beta/4}\cosh(\beta(x-1/2))-e^{-\beta/4}]^2}\,dx.
\]
This is from the original positive-parameter density ρ_β on the antidiagonal y=1−x. As β→∞ put t=β(x−1/2); dividing by β leaves integrand tending to (1/4)sech² t, and for β≥1 bounded by C sech² t since denominator proportional to cosh t−e^{-β/2}≥(1−e^{-1/2})cosh t. Thus κ_1(β)→1/2. At β=0 it is one. This interpolation is a simple consequence of prior permuton formulas, explained here but not claimed as our new theorem. Our mesoscopic theorem applies uniformly even when nδ→∞ arbitrarily slowly; it goes beyond taking β fixed first and then β→∞.

## 6. Prior scope and exact source

- J. He, T. Müller, T. W. Verstraaten, *Cycles in Mallows random permutations*, Random Structures Algorithms 63(4), 1054–1099 (2023), DOI10.1002/rsa.21169, DOI 10.1002/rsa.21169, https://arxiv.org/pdf/2201.11610v2. Source §10 last page of body (PDF index39) explicitly asks near-one from-above phase analysis and separately intermediate centered fluctuations; §1 Thms1.1–1.7 fixed-q and ordered-limit 1/2. The current theorem gives all fixed small cycle count mean scales and odd Poisson joint laws in the broad mesoscopic triangular-array regime, but not the centered fluctuation problem for diverging counts.
- A. Gladkich and R. Peled, Ann. Probab.46 (2018) 1114–1169, studied large cycle structure and total count for q<1 approaching one. Those are distinct from the fixed-size counts here.
- S. Mukherjee arXiv:1509.04552 and S. Starr arXiv:0904.0696 cover finite n log q_n→β prescribed-point local limit and cycle Poisson laws, expressly prior. Bufetov–Chen arXiv:2409.10415 concerns height-function local CLT in Starr's fixed β/N limit; not relied on at β→∞.
- A. Gnedin and G. Olshanski, two-sided infinite Mallows model, Adv. Appl. Math.48 (2012) 615–639, Theorem5.1 and associated q-hypergeometric formulas give infinite-model displacement law and exact prior. Related product logistic blocking ASEP structure is also prior (Adams–Balázs–Jay, ALEA23 (2026) 367–416, DOI10.30757/ALEA.v23-15). Our direct finite deletion and conditioned prefix subset proof supplies the uniform simultaneously diverging n and vanishing δ regime rather than presuming an infinite-volume approximation error.
- Exact live repository 2201.11610 search returns JSS fixed-point-forest papers citing HMV for fixed-bias parity and Mukherjee for bounded n log q windows, not a duplicate mesoscopic small-cycle theorem. Conventional current author/source and cycle-phase searches found the same HMV open discussion, later fixed-beta local work, and Gladkich–Peled large-cycle results, no exact mesoscopic odd joint Poisson plus even/all LLN. Provisional priority only; no external review or claim of all follow-up questions resolved.
