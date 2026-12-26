# Extreme eigenvalues of random Laplacians under weak fourth tails: a Schur-complement proof of the Campbell–Luh–O'Rourke conjecture

**Post-audit status (December 26, 2026):** Two independent cold mathematical and source checks passed, [geometry-audit.md](geometry-audit.md) and [energy-audit.md](energy-audit.md). Frozen pre-status proof SHA-256 a0711d84fac4140e069e4323fdeb579b756bc3e5f05ee3d1c96ea46c6ed8378e. Candidate wording below describes pre-audit state; internal audit is complete. No external peer review or first-priority claim. [Priority review](priority-screen.md).

Candidate 26 December 2026. Source A. Campbell, K. Luh, S. O'Rourke, *Universality for the extreme eigenvalues of Laplacian random matrices*, arXiv:2610.09076v1 (6 October 2026), https://arxiv.org/html/2610.09076v1, §1.1 Theorems1.4–1.6 and immediately following explicit conjecture (HTML line130) that all main extreme-eigenvalue results hold for a common atom variable of finite fourth moment rather than sub-Gaussian atom. We give a complete proof, in fact under the weaker tail condition x^4 P(|ξ|>x)→0 which allows infinite fourth moment. Our proof uses a direct finite-dimensional Schur complement, high-diagonal block suppression, sparse restriction estimates, and elementary tilted moderate deviations, not the source local law. We also obtain joint asymptotic independence of positive and negative extreme processes by the same argument. Source's Gaussian (2025 EJP30 no104, arXiv:2211.17175) and sub-Gaussian (2026) results credited. Wigner norm convergence is classical: in finite-fourth regime Bai–Yin (Ann. Probab.16 (1988)1729–1741, https://www.math.uci.edu/~rvershyn/teaching/2022-2023/bai-yin.pdf); under weak fourth tails we invoke only the norm convergence corollary of Lee–Yin, *A necessary and sufficient condition for edge universality of Wigner matrices*, Duke Math. J.163 (2014), arXiv:1206.2251, Theorem1.2. This avoids any circular Laplacian input. No claim of new Wigner edge theorem, no necessity claim for Laplacians, no first-priority claim before independent verification. Direct source/title/conjecture searches found primary and related earlier work, no exact new proof. Existing live repository exact ID only mentions conjecture as unresolved prior in Aldous Bayesian-star audit, not solution; final live recheck required.

## 1. Statement

Let ξ real, E ξ=0, E ξ²=1, satisfying
 lim_{u→∞} u^4 P(|ξ|>u)=0.                                  (W4)
For each n let A=(A_ij) be the real symmetric random matrix with independent upper off-diagonal A_ij=ξ_ij/√n and A_ii=0, where ξ_ij are iid copies of ξ. Let D=diag(D_i), D_i=Σ_j A_ij, and L=D−A. Any actual diagonal entries of A in source Definition1.2 cancel from L, so zero diagonal is without loss. No across-n coupling assumption needed.

Write a_n=√(2 log n), b'_n=a_n−[log log n+log(4π)]/(2a_n), b_n=b'_n+1/a_n, exactly source Eq(6)–(7). Let λ_1≥…≥λ_n be eigenspectrum of L. Then for every fixed k≥1,
 (a_n(λ_j−b_n))_{j=1}^k ⇒ (Z_j)_{j=1}^k,
where Z_1>Z_2>… are the descending points of a PPP on R with intensity e^{-x}dx. Consequently largest eigenvalue is standard Gumbel normalized by a_n,b_n, and Σ_j δ_{a_n(λ_j−b_n)} converges vaguely in distribution to that PPP. Moreover, jointly with it, the reflected lower point process Σ_j δ_{a_n(−λ_j−b_n)} converges to an independent PPP with that same intensity; in particular the fixed numbers of upper and lower order statistics converge jointly. The same deterministic shift of the nontrivial eigenvalues handles nonzero common mean atom after centering, as in source discussion. Finite fourth moment implies (W4), answering the literal conjecture; (W4) permits for example symmetric tail proportional to u^{-4}/log u for large u, with E|ξ|⁴=∞ after normalization. No claim (W4) necessary.

## 2. Moderate deviations after one global truncation

By (W4), n² P(|ξ|>√n)→0, so replacing every atom by ξ_n=ξ 1{|ξ|≤√n} changes the entire matrix with probability o(1). This one truncation, rather than a requirement of high finite moments, gives a bounded normalized entry |ξ_n/√n|≤1. From the tail integral formula under (W4),
 E ξ_n = o(n^{-3/2}), E ξ_n²=1+o(n^{-1}), E|ξ|³<∞.
Indeed E|ξ|^j1{|ξ|>R}=o(R^{j−4}) for j=1,2,3 by integrating u^{-4} little-o and adding R^j P(tail). We do not subtract the small mean of ξ_n (avoiding changing equality with original matrices). The following estimates hold also for −ξ_n with identical constants.

For each fixed nonnegative integer r, let S=(1/√n)Σ_{j=1}^{n−r} ξ_{n,j} for independent ξ_n copies. Uniformly for z in any range κ a_n≤z≤ C a_n with κ>0 and C<∞ fixed,
 P(S>z)=(1+o(1)) [1−Φ(z)],                                  (1)
and same for ≥. Here and below o(1) uniform over fixed such ranges and r. We include proof at the required boundary moderate-deviation scale, since an unqualified CLT is not sufficient.

Let c_n(t)=(n−r) log E exp(t ξ_n/√n). For |t|≤C a_n, Taylor remainders controlled by E|ξ|³ and exp(C a_n) give
 c_n(t)=t²/2+O(n^{-1/2+o(1)}),
 c'_n(t)=t+O(n^{-1/2+o(1)}),
 c''_n(t)=1+O(n^{-1/2+o(1)}),                                (2)
uniformly. To see this explicitly, put W=ξ_n/√n, |W|≤1. For the one-atom mgf ψ(t), its difference from 1+tEW+(t²/2)EW² has magnitude ≤|t|³ E|W|³ exp(|t|)/6; derivative differs from EW+t EW² by ≤|t|² E|W|³ exp(|t|)/2, second derivative from EW² by ≤|t| E|W|³ exp(|t|). Here EW=o(n^{-2}), EW²=1/n+o(n^{-2}), E|W|³=O(n^{-3/2}). Since polylog n times exp(Ca_n)=n^{o(1)}, log differentiation and ψ(t)=1+O(n^{-1+o(1)}) yield (2), including the factor n−r.

Under exponential tilt by t=z, S has mean m=c'_n(z)=z+O(n^{-1/2+o(1)}) and variance s²=c''_n(z)=1+O(n^{-1/2+o(1)}). The independent tilted summands still have third centered absolute moments totaling O(n^{-1/2+o(1)}): each raw absolute third is bounded by exp(C a_n) E|W|³/ψ(z), and centering at its tilted mean increases by at most a fixed factor using Jensen. Thus Berry–Esseen under tilt gives Kolmogorov error O(n^{-1/2+o(1)}) relative to N(m,s²), uniformly. Exact change of measure:
 P(S>z)= exp(c_n(z)−z²) E_z[e^{-z(S−z)}1{S>z}].
The bounded-variation test e^{-zy}1{y>0} has variation at most2, so tilted expectation differs by O(n^{-1/2+o(1)}) from Gaussian with mean m−z for y and variance s². Its Gaussian expectation equals
 (1/z)∫_0^∞ e^{-v} [exp(−(v/z−(m−z))²/(2s²))/(√(2π)s)]dv
 = (1+o(1))/(z√(2π)),
uniformly by dominated convergence (z≥κa_n→∞, m−z→0, s→1). Same for ≥ and atom at equality controlled by the same Kolmogorov/BV bound. Since z n^{-1/2+o(1)}→0 and c_n(z)−z²=−z²/2+o(1), Mills asymptotic yields (1). Only the ordinary iid Berry–Esseen theorem and elementary exponential tilt used. In particular for u_n(x)=b'_n+x/a_n at each fixed real x,
 n P(S>u_n(x))→e^{-x},
while P(S>βa_n+s)=n^{-β²+o(1)} for fixed β>0 and uniformly bounded |s|. These refer to truncated atoms; fixed finite tuple estimates below are performed in that model before the global transfer.

## 3. Joint diagonal extremes, including mixed signs

Use truncated matrix \tilde A and its row sums \tilde D. Fix r distinct indices, arbitrary signs ε_i∈{−1,+1} and fixed thresholds x_i. By exchangeability take indices 1,…,r. Decompose
 \tilde D_i=U_i+V_i,
 U_i=Σ_{j>r} \tilde A_ij,
 V_i=Σ_{1≤j≤r,j≠i}\tilde A_ij.
The U_i are independent across i and independent of all internal edges defining V; each is S from §2 with n−r terms. All |V_i|≤r−1. Conditional on internal edges, the probability of all signed exceedances ε_i\tilde D_i>u_n(x_i) is product of tails of ε_i U_i at z_i=u_n(x_i)−ε_i V_i. Uniform estimate (1) and Gaussian Mills ratio give, relative to product of standard Gaussian tails at u_n(x_i), a relative factor
 (1+o(1)) ∏_{i=1}^r [ u_n(x_i)/z_i × exp(u_n(x_i) ε_i V_i− V_i²/2)].
The error uniform because bounded shifts. This random relative factor tends to1 in probability: max_i a_n|V_i|→0 in L1 by E|ξ_n| bounded and r fixed. Its uniform integrability follows directly from the exponential bound
 relative factor ≤C exp(C_r a_n Σ_{1≤i<j≤r} |ξ_{n,ij}|/√n).
The expectation of any fixed power of this envelope is bounded and tends to 1 apart from the constant factor, because for each edge
 E exp(C' a_n |ξ_n|/√n)−1
 ≤ C' a_n e^{C'a_n} E|ξ_n|/√n = n^{-1/2+o(1)}.
Finite number of independent internal edges suffices. Hence expectation of relative factor→1. We obtain
 n^r P(ε_i \tilde D_i>u_n(x_i) for all i≤r) → exp(−Σ_i x_i).     (3)
The same holds with weak inequalities.

For precision of the point process inference, any finite list of disjoint bounded intervals or upper rays in each sign process has membership indicators as differences of exceedance indicators at endpoints. For n large, no row can belong to an upper process bin and a lower process bin simultaneously, since all fixed threshold locations positive in signed coordinates before centering. Mixed factorial moments of the count vector therefore sum only over distinct row indices across all bins, exactly (n)_r times differences of probabilities (3). Their limits are products of the corresponding intensities ∫_I e^{-x}dx. This gives all joint factorial moments of independent Poisson bin counts. To justify moment convergence implies distributional convergence here, expectations of counts bounded imply tightness on the finite-dimensional nonnegative integer lattice; all mixed polynomial moments bounded by expansion in factorial moments, next higher moments ensure uniform integrability. Any subsequential limit thus has the joint Poisson factorial moments. Independent Poisson law is moment-determinate (its joint mgf exists near origin; alternatively its factorial moments give the pgf by monotone expansion for positive increments). Hence joint count convergence. In particular counts above any fixed thresholds converge, which gives fixed leading order-statistic vectors and tightness of largest ones; for vague PPP convergence use disjoint compact interval count convergence and tightness of count on each compact (standard point process criterion, or approximate continuous compact test functions by step functions and bounded count tails). This proves independent upper and reflected lower diagonal point processes. Since original and truncated matrices coincide with probability→1, all distributional claims transfer to D. We deliberately did not transfer factorial moment estimates themselves to original unbounded model by a mere o(1) error, which need not preserve rare-event probabilities.

## 4. Uniform sparse matrix restrictions under (W4)

We need only two generic Wigner estimates, proved by a fixed-truncation comparison. For any deterministic m_n=o(n) with m_n≥1,

 sup_{S,T⊂[n], |S|,|T|≤m_n} ||A_{S,T}|| →0 in probability,       (4)
 sup_{S⊂[n], |S|≤m_n} ||(A^2)_{S,S}−I_S|| →0 in probability.    (5)

Here A_{S,T} is rectangular restriction as linear operator Euclidean, and (A²)_{S,S} Gram of columns with indices S. These uniform assertions are used even for data-dependent row-sum-selected sets. Also ||A||=O_P(1) by Wigner norm theorem. We supply proofs of (4),(5) to avoid unjustified independence of selected sets and A.

For fixed K let ξ^{[K]}=ξ1{|ξ|≤K}−E[ξ1{|ξ|≤K}], let variance σ_K²→1. Decompose centered ξ=ξ^{[K]}+ ζ^{[K]}, both fixed laws (for a fixed K), with Var ζ^{[K]}→0. Let A^{[K]} and B^{[K]}=A−A^{[K]} be corresponding zero-diagonal Wigner matrices; they need not be independent and no such assertion used. Both atoms satisfy (W4), since residual tail differs only by bounded deterministic shift for large magnitudes. By Bai–Yin for finite fourth, or in weak fourth the two-sided norm consequence of Lee–Yin Theorem1.2 (apply to ξ and −ξ, normalized by standard deviation; zero variance trivial), ||B^{[K]}||→2√Var ζ^{[K]} in probability, ||A||→2 and ||A^{[K]}||→2σ_K. These classical theorems are applied only to ordinary Wigner matrices, not L. For arbitrary across-n matrices the in-probability norm statements follow from the marginal laws of a standard Wigner array; no a.s. coupling is required. Thus it suffices to prove (4) and (5) for bounded centered atoms, with I replaced by σ_K² I in (5). Afterwards K→∞: rectangular operator restriction norm≤whole ||B||, and ||A²−(A^{[K]})²||≤||B||(||A||+||A^{[K]}||), giving the desired convergence with two-limit argument (fix target ε, choose K sufficiently large, then n large).

For fixed K and unit vectors x,y, with any prescribed support sets S,T, bilinear form y^T A^{[K]} x is sum of independent upper-triangle bounded centered entries with deterministic coefficients (y_i x_j+y_j x_i)/√n, i<j. Sum of squares of unscaled coefficients ≤2 by Cauchy-Schwarz or expanding all pairs. Hoeffding thus bounds probability of magnitude>ε by 2exp(−c_{K,ε}n), uniformly in x,y. For each support of size ≤m_n choose a deterministic 1/4-net of its unit sphere of cardinal ≤9^{m_n}; if m_n may not integer take floor. Number of supports of size≤m_n at most exp(o(n)) because m_n=o(n) and binomial entropy bound (or sum binomial coefficients). So union over two supports and two nets still exp(o(n)) many tests. Usual net extension to operator norm (sup over unit x,y bounded by twice supremum on such nets) yields (4) for bounded atoms.

For fixed S with |S|≤m_n and unit x supported there, coordinates (A^{[K]}x)_i for i∉S are independent centered sub-Gaussian with variance σ_K²/n: they are sums over j∈S of distinct independent edges for each outside i, and no outside i lies in S. Hoeffding yields P(|(Ax)_i|>u)≤2exp(−c_K n u²). Thus squared variables have centered moment bounds E|Y_i−EY_i|^p≤p!(C_K/n)^p for integers p≥2 by tail integration; the exponential-mgf or standard Bernstein inequality yields
 P(|Σ_{i∉S}(Ax)_i²−σ_K²(n−|S|)/n|>ε)≤2exp(−c_{K,ε} n).
For clarity Bernstein follows by expanding centered mgf for |t|≤n/(2C_K) and bounding log by O(t²/n²) per summand, selecting t a small constant times n for fixed ε. Union over supports and one 1/4-net as before exp(o(n)), and the symmetric quadratic-form net bound (norm≤2 max absolute net quadratic forms) proves uniform operator approximation for (A_{S^c,S})^T A_{S^c,S} by σ_K² (n−|S|)/n I. The remaining Gram contribution A_{S,S}^T A_{S,S} has vanishing norm by (4). Uniform |S|/n→0 gives (5). This completes the proof for bounded and then weak fourth tails. Neither estimate assumes high row-sum vertices are independent of A.

## 5. Small high-diagonal block at the sharper scale

Fix any β with 1/√2<β<1 and let H={i: D_i>βa_n}, R=H^c (we use R now for the index set). For any fixed ε>0, B_ε={i: |D_i|>ε a_n} has |B_ε|=o_P(n). More quantitatively choose m_n=⌈n/√log n⌉ (and min n if necessary for small n); EΣ D_i² = n−1 because Eξ²=1 and row sums independent within each row. Markov gives P(|B_ε|>m_n)≤C_ε/√log n→0. Thus H and B_ε have size≤m_n with probability tending1, and (4),(5) apply to them. But (4) alone is not sharp enough for the high-high block A_{H,H}; its norm must be o_P(1/a_n). We prove this via conditional row tails.

Work again with truncated entries and high set \tilde H determined by \tilde D. For i≠j, conditional on shared atom \tilde A_ij=s, |s|≤1, the remaining two row sums are independent, each a sum of n−2 truncated independent atoms divided by √n. By (1) their probability to exceed βa_n−s is n^{-β²+o(1)} uniformly in |s|≤1. Therefore
 E[\tilde A_ij² 1{i,j∈\tilde H}]
 ≤ E[\tilde A_ij²] n^{-2β²+o(1)}
 ≤ n^{-1−2β²+o(1)}.
Sum over i≠j to obtain E||\tilde A_{\tilde H,\tilde H}||_F² ≤ n^{1−2β²+o(1)}. Since β>1/√2, a_n² times this tends zero, giving a_n||\tilde A_{\tilde H,\tilde H}||→0 in probability by Frobenius dominance and Markov. Transfer to original via probability equality of entire matrix, obtaining

 a_n ||A_{H,H}||→0 in probability.                           (6)

This sharp-suppression step exploits actual dependence through just one shared edge and does not infer it from operator norm concentration on arbitrary subsets.

## 6. Direct Schur complement approximation

For λ in the deterministic window W_n=[a_n−1,a_n+1], we have λ−D_i≥(1−β)a_n−1 for i∈R. On event ||A||≤C (probability→1 for e.g. C=4 by norm theorem), for n large
 B(λ):=λ I_R−D_R+A_{R,R}
is positive definite with inverse norm O(1/a_n), uniformly λ∈W_n. Write B_0(λ)=λ I_R−D_R positive diagonal. Resolvent identity gives
 ||B(λ)^−1−B_0(λ)^−1|| ≤ ||B(λ)^−1|| ||A_{R,R}|| ||B_0(λ)^−1|| = O(1/a_n²).
Thus uniformly in this window
 A_{H,R} B(λ)^−1 A_{R,H}
 = A_{H,R} B_0(λ)^−1 A_{R,H} + O_P(1/a_n²)                 (7)
in operator norm, by ||A||=O_P(1).

We claim
 sup_{λ∈W_n} || λ A_{H,R} B_0(λ)^−1 A_{R,H} − I_H || →0 in probability.  (8)
First (5) on H, and (6), yield
 ||A_{H,R} A_{R,H}−I_H||
 ≤||(A²)_{H,H}−I_H||+||A_{H,H}||²→0.
For each i∈R diagonal multiplier of λ B_0^−1−I is D_i/(λ−D_i). On |D_i|≤εa_n, ε∈(0,1/4) fixed, absolute coefficient ≤Cε uniformly in λ∈W_n for large n. On remaining i∈R∩B_ε its magnitude at most C_β regardless of very negative D_i (because D_i≤βa_n, positive λ; for D_i<0 absolute ratio ≤1). Consequently,
 || A_{H,R} (λ B_0^−1−I_R) A_{R,H}||
 ≤ C ε ||A||² + C_β ||A_{H,R∩B_ε}||².
The latter tends0 in probability for every fixed ε by (4) and the size bounds from §5. Let ε↓0 after n→∞ and use ||A|| bounded in probability. This gives (8) uniformly without a rate assumption on how quickly tails approach their weak fourth bound. If H empty the identity is the zero-dimensional one and statements vacuous, as desired.

Combining (6),(7),(8), define the Hermitian effective high block
 E(λ)=D_H−A_{H,H}+A_{H,R} B(λ)^−1 A_{R,H}.
Then
 sup_{λ∈W_n} a_n || E(λ)−D_H−λ^−1 I_H ||→0 in probability.   (9)
Indeed λ∼a_n, and first-order correction is explicitly identity/λ. This is the source centering shift, established here from Gram mass and bulk diagonal dilution rather than a Stieltjes-transform local law.

## 7. Inertia and transfer of point processes

For λ in W_n on the positive-definite B(λ) event, partition L−λI into H and R:
 [D_H−A_HH−λI, −A_HR;
  −A_RH,        −B(λ)].
By the classical Schur complement congruence (block triangular elimination), inertia equals that of block diagonal with E(λ)−λ I_H and −B(λ). The latter is strictly negative definite, so number of eigenvalues of L strictly above λ is exactly number of positive eigenvalues of E(λ)−λI_H. Weyl's inequality and (9) imply, for any fixed η>0 on event of probability→1 uniformly λ∈W_n,
 # {i∈H: D_i>λ−1/λ+η/a_n}
 ≤ # {j: λ_j(L)>λ}
 ≤ # {i∈H: D_i>λ−1/λ−η/a_n}.
The strict-threshold upper implication is valid as any effective positive eigenvalue forces underlying diagonal > shifted lower threshold (even if ties). Take λ=b_n+x/a_n with fixed x. Then λ∈W_n eventually, λ−1/λ=b'_n+x/a_n+o(1/a_n) because a_n/λ→1. The diagonal thresholds exceed βa_n for n large, so H restriction there is redundant. Adjust η by an arbitrarily small factor (e.g. 2η) to absorb deterministic o. Thus
 # {i: a_n(D_i−b'_n)>x+2η}
 ≤ # {j: a_n(λ_j−b_n)>x}
 ≤ # {i: a_n(D_i−b'_n)>x−2η}                               (10)
with probability→1, simultaneously any fixed finite list x. The diagonal count process converges as proved in §3. A limiting PPP has no point at any fixed x, and the expected number of atoms in (x−2η,x+2η] tends zero as η↓0. Therefore difference of eigenvalue and diagonal exceedance counts at a fixed finite list of thresholds tends0 in probability (bound probability of difference by diagonal interval count plus o(1), then η↓0). This proves joint eigenvalue exceedance-count convergence to that same PPP. Tightness of maximum and distribution of each fixed leading k follow via exceedance counts, vague point-process convergence as in §3. In particular source Theorems1.4,1.5,1.6 hold with exactly their a_n,b_n.

Repeat deterministic estimates for −A, −D, −L. Every proof above applies since (W4) is invariant under changing sign. The two comparison events hold jointly with probability→1 by union bound; §3 established joint independent upper/lower diagonal processes, so (10) transfers their joint independence in the limit to L and −L. This is optional stronger conclusion, not a different source solution count. For nonzero mean atom with same finite weak fourth of centered law, the mean matrix is deterministic μ/√n(J−I) and its Laplacian µ/√n(nI−J), scalar on 1^⊥; all Laplacians share the trivial zero eigenvalue on span{1}. Thus shifted nontrivial spectrum exactly reduces to centered theorem, and original source's stated shift interpretation remains applicable. We do not assert top eigenvalue of an uncentered Laplacian when the trivial zero overtakes shifted nontrivial ones (source also distinguishes nontrivial eigenvalues).

## 8. Scope and prior

The explicit 2026 weak moment conjecture is proved for all fixed common atom distributions satisfying finite fourth moment, and more under (W4). The only heavy-tail ordinary-Wigner input for the stronger weak-fourth extension is the established Lee–Yin theorem; the literal finite-fourth conjecture instead uses Bai–Yin norm only. The core approach gives the exact source correction +1/a_n via high Schur diagonal, using no new random matrix local law or Wigner edge theorem. Source previous Gaussian and sub-Gaussian Laplacian theorems and centering fully credited. Moderate deviation and net arguments supplied elementary derivations with all dependence accounted for. Not a claim about n-dependent atom with varying tails, sparse ER with p_n→0, arbitrary inhomogeneous variances, necessity of weak fourth tail, eigenvectors, or a.s. extrema. No human peer review, formal verification or settled priority.
