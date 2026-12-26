# A dimension-dependent spectral dissipation–coherence inequality for finite continuous-time Markov chains

## Abstract and precise result

The dimension-free spectral dissipation–coherence conjecture of Oberreiter, Barato and Seifert is false, as shown by Shiraishi (arXiv:2609.34352v1). Its counterexample uses an increasing number of states. We establish an explicit strictly positive dimension-dependent repair for the original spectral ordering hypothesis, independent of the smallest stationary probability, jump-rate magnitudes or dynamical activity. The proof uses endpoint relative entropy, a reversible-support approximation of a stochastic transition matrix, perturbation of its spectrum, and a simple Perron spectral-sector obstruction.

**Theorem 1.** Let L be the backward generator of an irreducible continuous-time Markov chain on n≥3 states, with unique stationary distribution π and finite rates k_ij (i≠j). Let −R+iω, R>0, ω>0, be an eigenvalue whose real part is maximal among every nonzero eigenvalue of L; its conjugate is also an eigenvalue. Let σ be the stationary entropy production per unit time, using natural logarithms and the convention that each unordered edge is counted once:

    σ = Σ_{i<j} (π_i k_ij−π_j k_ji) log[(π_i k_ij)/(π_j k_ji)].

If one directed transition has positive rate and the reverse one has zero rate, set σ=∞; a pair of zero rates contributes zero. Define

    θ = π/n, t = θ/ω, r = exp(−Rt),
    h = min{ (1−r)/4, r sinθ/2,
             r(secθ−1)/[2(2+tanθ)] },
    C_n = n · n! · 3^(n−1),
    ε = h^n/(2 C_n), γ = ε/(2n).

Here π in θ means the circle constant rather than the stationary distribution; all the quantities θ,t,r,h,C_n,ε,γ are strictly positive, with r,γ<1. Then

    σ ≥ γ^(2n)/(2t) = [ω/(2θ)] γ^(2n).                       (1)

Thus for any fixed dimension and any fixed positive ratio ω/R, the normalized entropy production σ/R is bounded below by a positive constant depending only on that dimension and ratio, even along sequences with arbitrary unbounded rates or arbitrarily small stationary weights.

**Theorem 2 (dimension-only bound in the original coherence regime).** Put

    h_n = min{ [1−exp(−θ tanθ)]/4, exp(−θ) sinθ/2,
               exp(−θ)(secθ−1)/[2(2+tanθ)] },
    γ_n = h_n^n/(4 n C_n),
    c_n = γ_n^(2n)/(2θ cotθ)  >  0.

Under the hypotheses of Theorem 1, if ω/R≥1, then

    σ ≥ c_n ω²/R.                                             (2)

Equivalently, if the coherence number N=ω/(2πR)≥1/(2π) and entropy per period ΔS=2πσ/ω, then ΔS≥4π² c_n N. The constant is deliberately conservative and no sharpness is claimed. It depends only on n and does not assume any lower bound on individual π_i. When n is so small that ω/R≥1 is impossible, (2) is vacuous.

The ordering condition is essential to this proof. We do not claim (1) or (2) for an oscillatory eigenmode that is slower than other complex modes but faster than a real relaxation mode.

## 1. Primary source and scope

Oberreiter–Barato–Seifert, arXiv:2112.01607, Phys. Rev. E 106, 014106 (2022), conjectured a dimension-independent lower bound 4π²N on the entropy per period in the regime N≥1/(2π). Gu, arXiv:2606.05498v1, Phys. Rev. E 113, 064130 (2026), DOI 10.1103/zxw1-zdb7, obtained the rigorous eigenvector-weighted inequality σ≥η ω²/R for η=||v||²_{2,π}/||v||²_∞, and explained the importance of localization; his dominant oscillatory mode convention is weaker than requiring a maximal real part among all nonzero eigenvalues. The new bound here contains neither η nor a minimal stationary mass.

Shiraishi, arXiv:2609.34352v1, 28 September 2026, gives a rare oscillatory-layer construction with vanishing entropy and nonvanishing leading complex-eigenvalue coordinates as the number of states 3L tends to infinity. In particular the original dimension-free conjecture is already disproved, and this manuscript does not claim an original disproof. Shiraishi's exact definition at Eq. (3)–(5) uses the second eigenvalue by real part; our maximal-real-part hypothesis matches this version. Theorem 2 shows that increasing dimension is necessary to drive the normalized dissipation to zero at fixed nontrivial coherence under that ordering. We present a new quantitative repair, not a first solution of the original conjecture.

## 2. An elementary stochastic spectral-sector lemma

We first prove the classical sector estimate that is needed twice, including its nonnegative reducible-matrix version.

**Lemma 3.** If B is a real nonnegative matrix of size m≤n with nonreal eigenvalue z=a+ib and Perron radius ρ(B), then

    ρ(B) ≥ a + |b| tan(π/n).                                 (3)

Also, if L is an irreducible n-state Markov generator with eigenvalue −R+iω then ω/R≤cot(π/n).

**Proof.** It suffices for the first assertion to consider the irreducible diagonal block B_0 in Frobenius triangular form containing z. Its Perron radius ρ_0 is positive, and ρ_0≤ρ(B). By Perron–Frobenius there is a strictly positive right eigenvector d of B_0 at ρ_0. Hence D^{-1}B_0D/ρ_0 is an irreducible stochastic matrix Q (D=diag(d)), and z/ρ_0 is one of its eigenvalues. It remains to prove that for any irreducible stochastic matrix Q of size m_0≤n, every nonreal eigenvalue λ satisfies

    1−Re λ ≥ |Im λ| tan(π/m_0).

We may suppose Im λ=b'>0 by complex conjugation, and write α=1−Re λ; α≥0 by the stochastic spectral-radius bound. Let v be a complex eigenvector and K its convex hull in the plane, i.e., the convex hull of its coordinate values. Irreducibility implies existence of a stationary probability vector with strictly positive weights, and its weighted sum of v is zero since λ≠1. The convex hull cannot be contained in a real line: its weighted mean is zero, so such a line would pass through zero, and λv would not have all coordinates in that line although Qv, a vector of convex combinations, would. Thus the origin is strictly inside the polygon K. Let its distinct vertices in counterclockwise order have polar angles with consecutive positive angular differences φ_j∈(0,π), mod 2π, and strictly positive radii s_j. The number l of vertices is between 3 and m_0. The fact φ_j<π follows from 0 strictly inside and the absence of a supporting line through 0; otherwise the vertices would all lie in a closed half-plane through 0. The angle gaps sum to 2π.

For u≥0, exp(u(Q−I)) is stochastic, as is seen directly from the Poisson series exp(−u) Σ_{k≥0} u^k Q^k/k!. Its action on v multiplies by exp(u(λ−1)). Consequently exp(u(−α+ib'))K⊂K. At a vertex s_j e^{iθ_j}, the instantaneous tangent vector of this inward spiral is (−α+ib') s_j e^{iθ_j}. Rotate coordinates so that the vertex is (s_j,0) and the next vertex is (s_{j+1}cosφ_j,s_{j+1}sinφ_j). The oriented polygon edge has the interior on its left. The cross product of the edge vector with the inward tangent therefore is nonnegative:

    s_j [ b'(s_{j+1}cosφ_j−s_j)
                         + α s_{j+1}sinφ_j ] ≥ 0.

This gives

    s_j/s_{j+1} ≤ cosφ_j + (α/b') sinφ_j.

The right side is positive for each j. Multiplying over j yields 1≤∏ f(φ_j) where f(φ)=cosφ+(α/b')sinφ. On its positive interval within (0,π) the function log f is concave: write f(φ)=sqrt(1+(α/b')²) cos(φ−arctan(α/b')), and the second derivative of log cos is negative there. Jensen's inequality yields

    1 ≤ f(2π/l) = cos(2π/l) + (α/b') sin(2π/l).

Because l≥3, sin(2π/l)>0, so α/b'≥[1−cos(2π/l)]/sin(2π/l)=tan(π/l)≥tan(π/m_0). This proves the stochastic sector estimate. Scaling back gives ρ_0−a≥|b|tan(π/m_0)≥|b|tan(π/n) and hence (3).

For the generator assertion the same polygon proof works word for word with the stochastic semigroup exp(uL) and eigenvalue −R+iω, setting α=R,b'=ω. In that proof exp(uL)v rotates/contracts by exp(u(−R+iω)), and the stationary mean/strict interior argument applies because the eigenvalue is nonzero. This proves the generator sector bound and completes the lemma. The stochastic-matrix sector estimate is classical (Dmitriev–Dynkin 1946); its use is credited and no originality is claimed for the sector itself. ∎

## 3. Endpoint entropy and a reversible-support approximation

Assume σ is finite, so every allowed transition has its reverse allowed. Let P=exp(tL), a stochastic matrix with row index the initial state. It is stationary for π. Define two probability distributions on ordered pairs,

    M_ij=π_i P_ij,   M^T_ij=π_j P_ji.

We have the endpoint inequality D_KL(M || M^T)≤tσ. For completeness, the stationary time-reversed chain has offdiagonal rates k^*_{ij}=π_j k_ji/π_i. Its escape rate from i is Σ_j k^*_{ij}=Σ_j k_ij by stationarity, so the waiting-time factors in the forward versus reversed likelihood ratio cancel. Both processes start in π. The logarithm of the path-likelihood ratio on [0,t] is a sum over jumps of log(k_ij/k^*_{ij}). Under stationarity the expected number of i→j jumps is tπ_i k_ij, giving path relative entropy t Σ_{i≠j} π_i k_ij log[(π_i k_ij)/(π_j k_ji)] = tσ, grouping the two orientations of each unordered edge. The endpoint joint law of the reversed stationary process is M^T: its transition matrix is diag(π)^{-1}P^T diag(π), from the exact adjoint identity for the two generators. Taking only the endpoints is a measurable projection, so data processing for relative entropy gives the bound. This argument uses standard path likelihoods for a finite-state, finite-rate jump chain; all path counts have finite expectation. Pinsker's inequality then implies

    D := Σ_{i,j}|π_i P_ij−π_j P_ji| ≤ sqrt(2tσ).              (4)

In particular, if σ<γ^(2n)/(2t), then D<γ^n. We show in this case that there exists a stochastic matrix Q, within ε of P in every entry, whose upper-left block is reversible and whose lower-right block is nonnegative and substochastic.

Arrange the positive stationary masses in nonincreasing order π_1≥…≥π_n. Let k be the first index 1≤k<n with π_{k+1}<γπ_k, if it exists; otherwise k=n. Let S={1,…,k}, T={k+1,…,n}. Because no earlier gap occurred and π_1≥1/n,

    min_{i∈S}π_i = π_k ≥ γ^(k−1)/n ≥ γ^(n−1)/n.             (5)

Moreover π(T)≤nγπ_k if T is nonempty, and zero otherwise. Stationarity implies π_i P_ij≤π_j termwise. Consequently for i∈S the deleted flow probability to T is bounded by

    Σ_{j∈T} P_ij ≤ π(T)/π_i ≤ nγ.                            (6)

Define Q by leaving every row in T unchanged; in rows i∈S, put Q_ij=0 if j∈T, and for distinct i,j∈S put

    Q_ij = min{P_ij, π_j P_ji/π_i}.

Set Q_ii in rows i∈S so that the row sums are one. All offdiagonal modifications decrease the original entry, so Q_ii≥P_ii≥0, and all entries lie in [0,1]. The row error, in the largest-entry metric, is at most the total probability deleted from that row, including the compensating diagonal increase. By (5)–(6) this is bounded by

    nγ + D/π_i ≤ nγ + nD/γ^(n−1)
               < 2nγ = ε.                                    (7)

For rows in T the error is zero. The block Q_SS is stochastic, with detailed-balance relation π_i Q_ij=π_j Q_ji=min{π_i P_ij,π_j P_ji}, so it is similar by diagonal weighting to a real symmetric matrix. All its eigenvalues are real and at least one is 1; irreducibility is not needed. The block Q_ST vanishes, so Q is block triangular and Q_TT=B is substochastic and nonnegative, possibly absent when T is empty.

## 4. Uniform eigenvalue perturbation and the exact leading complex mode

For any two n×n matrices P,Q with entries in [0,1] differing by at most ε in every entry, and any complex z with |z|≤2, determinant expansion over permutations and telescoping the n factors in each product give

    |det(zI−P)−det(zI−Q)| ≤ n · n! · 3^(n−1) ε
                          = C_n ε = h^n/2.                   (8)

Indeed all factors are bounded in modulus by 3, and the discrepancy in each individual factor is at most ε. Since the spectra of both stochastic matrices lie in the closed unit disk, (8) implies that every eigenvalue of either matrix is within distance strictly less than h of an eigenvalue of the other. For instance, at a root z of det(zI−P), the modulus of det(zI−Q), the product of the distances to the n roots of its monic characteristic polynomial, is at most h^n/2, so at least one distance is <h. This proximity assertion alone does not control algebraic multiplicities. We need the following additional separation.

The irreducible continuous-time chain has P=exp(tL) with simple eigenvalue 1; the original spectral-order assumption and spectral mapping theorem give modulus at most r=e^{−Rt} for every other eigenvalue. Let d=(1−r)/3. On the circle |z−1|=d, each other eigenvalue of P is at distance at least 1−r−d=2d, hence

    |det(zI−P)| ≥ d(2d)^(n−1) ≥ d^n > h^n/2

since h≤(1−r)/4<d. The entire circle has |z|<2, so by (8) and Rouché's theorem the characteristic polynomial of Q has exactly one root there (inside the circle), counted with algebraic multiplicity. This is the root 1 contributed by the stochastic block Q_SS. All remaining roots of Q are at distance at least d from 1, and consequently by the two-way spectral proximity and h<d, each is within h of a nontrivial eigenvalue of P. In particular all eigenvalues of B satisfy

    |z| < r+h, so ρ(B) ≤ r+h.                                (9)

This reasoning never presumes simplicity of the nontrivial eigenvalues or diagonalizability of either matrix.

On the other hand the assumed eigenvalue −R+iω of L yields the eigenvalue r exp(iθ) of P because tω=θ. By (8) there is an eigenvalue z of Q with |z−r exp(iθ)|<h. It cannot be real because h≤r sinθ/2; in fact Im z>0. Since Q_SS is similar to real symmetric, z must belong to the rare-state block B; this also proves T is nonempty in this argument. Lemma 3 then gives

    ρ(B) ≥ Re z + |Im z| tanθ
          ≥ r cosθ + r sinθ tanθ − h(1+tanθ)
          = r secθ − h(1+tanθ).                             (10)

The identity cosθ+sinθ tanθ=secθ is exact. By definition h≤r(secθ−1)/[2(2+tanθ)], so the final quantity in (10) exceeds r+h: indeed

    r secθ−h(1+tanθ) −(r+h)
      = r(secθ−1) − h(2+tanθ)
      ≥ r(secθ−1)/2 >0.

This contradicts (9). The contradiction arose from σ<γ^(2n)/(2t), which proves (1), including the non-strict bound asserted there.

## 5. The dimension-only original-coherence corollary

Let κ=ω/R≥1. By the generator part of Lemma 3, κ≤cotθ, so

    exp(−θ) ≤ r=exp(−θ/κ) ≤ exp(−θ tanθ).

These bounds imply h≥h_n as defined above, and hence γ≥γ_n. Inserting this into (1),

    σ ≥ ω γ_n^(2n)/(2θ)
      ≥ (ω²/R) γ_n^(2n)/(2θ cotθ),

since ω = (ω²/R)/κ and κ≤cotθ. This proves (2). The argument allows all finite jump rates with no bound on how large they may be, all irreducible finite chains, and every permissible stationary distribution. If σ=∞ the conclusion holds automatically.

The bound is homogeneous under a rescaling of time: multiplying rates by a common c>0 scales σ,R,ω by c while leaving r,h,γ unchanged. Thus it forbids the vanishing of σ/R at fixed n and fixed positive coherence, rather than the irrelevant vanishing obtained by slowing all dynamics together.

## 6. Interpretation and limitations

The earlier localization inequality σ≥η ω²/R is valuable and often much stronger numerically, but its η can shrink along a sequence with a rare mode. Theorem 1 instead shows that one cannot simultaneously send total entropy per spectral decay time to zero, keep finitely many states and positive coherence, and insist that the complex mode itself have the maximal nonzero real part. Theorem 2 quantifies the impossibility with a single (very small) dimension-dependent coefficient throughout the OBS-relevant regime. This is consistent with Shiraishi's counterexample as dimension grows, and does not contradict the fact that an oscillatory mode which is not the leading relaxation mode can be localized on rare states. The proof does not produce a sharp coefficient, experimental claim, or an optimized prescription for biochemical oscillators.

### References and priority

1. L. Oberreiter, U. Seifert, and A. C. Barato, *Universal minimal cost of coherent biochemical oscillations*, arXiv:2112.01607, Phys. Rev. E 106, 014106 (2022), DOI 10.1103/PhysRevE.106.014106.
2. J. Gu, *Dissipation-coherence tradeoff for stochastic oscillations*, arXiv:2606.05498v1, Phys. Rev. E 113, 064130 (2026), DOI 10.1103/zxw1-zdb7. Equations (4)–(11), especially localization-weighted inequality (10).
3. N. Shiraishi, *Second largest eigenvalue does not bound stationary entropy production*, arXiv:2609.34352v1, Eq. (3)–(5), (6)–(18), existing dimension-free counterexample and general eigenvalue-only no-go. The result here accepts that known negative conclusion and gives a dimension-dependent repair.
4. A. Kolchinsky, N. Ohga, S. Ito, *Thermodynamic bound on spectral perturbations, with applications to oscillations and relaxation dynamics*, arXiv:2304.01714, Phys. Rev. Research 6, 013082 (2024), DOI 10.1103/PhysRevResearch.6.013082. Prior spectral perturbation approach comparing a nonequilibrium generator with a reference equilibrium generator and incorporating kinetic quantities; not claimed new.
5. N. Dmitriev and E. Dynkin, classical stochastic-matrix eigenvalue sector estimate (1946). We supplied a direct polygon proof in §2, including reduction to Perron-scaled irreducible blocks, to avoid depending on a more detailed eigenvalue region theorem.

Conventional literature searches on 26 December 2026 for fixed-state spectral dissipation/coherence lower bounds independent of stationary minimum and the Shiraishi/Gu sources retrieved the credited works and other related thermodynamic spectral perturbation results, not an exact matching dimension-only repair. Priority remains provisional; the new claim is the explicit dimension-dependent theorem, not the original conjecture's disproof or a sharp constant. The complete derivation has passed two independent internal mathematical audits. No formal verification or external human review is claimed.
