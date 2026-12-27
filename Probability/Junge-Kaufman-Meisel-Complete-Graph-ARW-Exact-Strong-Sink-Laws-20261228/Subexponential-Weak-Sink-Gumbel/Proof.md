# Complete subexponential weak-sink Gumbel window for stationary complete-graph activated random walk

Two independent cold mathematical/source audits passed on the exact frozen proof. The entire previously proved window is credited; the new result removes both polynomial lower-margin and moderate-deviation upper-margin restrictions, using exact binomial centering. No external acceptance or lattice ARW claim.

## 1. Source, dependencies and theorem

Matthew Junge, Harley Kaufman and Josh Meisel, *Scaling limit and density conjecture for activated random walk on the complete graph*, arXiv:2604.04747v2 (19 May 2026), https://arxiv.org/abs/2604.04747 and https://arxiv.org/pdf/2604.04747. The model in §1.1 has n ordinary vertices with self-loops and a sink, p∈(0,1) sleep probability, q_n∈(0,1] sink probability per jump, otherwise uniform ordinary target (including itself). Source Theorem3 Eq.(2) proves Gumbel and variance convergence for n^(1/2+ε) ≪ 1/q_n = exp(o(n^(1/3))) with some ε>0; §1.5 explicitly proposes transition near n^(1/2+o(1)) and extending beyond exp(o(n^(1/3))) using more involved binomial normalization. The exact finite-n purgatory representation Proposition5, classical Ehrenfest urn, earlier Járai–Mönch–Taggi first-order result and Levine–Liang exact sampling are prior. Here the full remaining subexponential weak-sink regime is resolved. Exact positive exponential sinks and full positive/strong-sink crossover are in separate independently audited companions.

We use the previously independently audited exact identities and high-threshold killed spectral method from:

- Junge-Kaufman-Meisel-CompleteGraph-ActivatedRandomWalk-Exact-AllN-ReversedEhrenfestPoissonSupremum-CompleteStrongSink-OU-Gaussian-CriticalWindow-AllMoments-Review-20261228.md (17046B SHA256 5afec020dad0f29cf65da2669dcf7ac7ff114a1bd2d61468e6d9e29bfbc41ea4), exact S_n =_d sup_{t≥0}(Y_n(t)−N_β(t)), Y_n stationary n-coordinate Bernoulli refresh process with rate one per coordinate, independent Poisson N_β rate β=n q_n/(1−q_n).
- Junge-Kaufman-Meisel-CompleteGraph-ActivatedRandomWalk-ExponentialWeakSink-Exact-AllDensity-EntropyPhase-LatticeExtremeQPochhammer-AllMoments-TopDefectBernoulli-Companion-20261228.md (15871B SHA256 d229d92b6aeb4e847d3647415dce0a692742cc007d5a7a90e32bb500421d2ae0), §2 stationary killed spectral gap and exact hitting mean, fully proved there for threshold k/n bounded above p; here we extend uniformly to moderate-deviation thresholds. Classical product refresh gap, birth-death recursions, Dirichlet minmax, Poisson coupling, binomial Stirling asymptotics are credited standard tools.

Exact repo ID and broad source-name/urn searches in earlier companion no paths; indexed title/current ID and WRS/LTS/certXiv/AIProofWatch searches surfaced original and related works not exact full-range Gumbel. Source itself explicitly identifies both omitted regions on p5. Priority provisional; no claim of first Gumbel or first normalization for the previously proved regime.

**Theorem.** Fix p∈(0,1), σ²=p(1−p). Suppose along every prescribed sequence

(1) q_n√n→0 and log(1/q_n)=o(n).

For β=n q_n/(1−q_n), let π_n(j)=P(Bin(n,p)=j). Write k_n for the first integer k at or above a binomial mode for which π_n(k)≤β/(nσ²). It exists for every sufficiently large n. Define d_n=k_n−np and h_n=nσ²/d_n. Then d_n/√n→∞, d_n/n→0 and h_n→∞, and

(2) (S_n−k_n)/h_n ⇒ G,        P(G≤x)=exp(−e^(−x)).

Convergence holds with every positive absolute moment and every integer signed moment. In particular Var(S_n)∼(π²/6)h_n² and E S_n=k_n+γ_E h_n+o(h_n), where γ_E is Euler's constant. Under source's original upper restriction log(1/q_n)=o(n^(1/3)), this exact implicit center and scale reduce to its Eq.(3) even if the original polynomial lower margin is dropped: writing f_n=√(2 log(1/(q_n√n))), b=log(σ/√(2π)), one has k_n=np+σ√n(f_n+b/f_n+o(1/f_n)) and h_n∼σ√n/f_n.

Thus the exact stationary count scaling is now specified for every q√n→0 with subexponential q, including the previously excluded arbitrarily slow transition from q√n=O(1) and arbitrarily large subexponential logarithmic rates. Together with the two companion regimes this does not leave a scale gap for subsequences of q in the source model (phase-dependent discrete law at positive exponential rate as previously stated). Centering by Gaussian asymptotics outside the moderate range need not be correct; use exact binomial center. No claim about graphs without loops or fixed-dimensional ARW.

## 2. Center and exact binomial local tail calculus

Suppress n subscript on k,d,h,β,π. From (1), β/(nσ²)~q/σ²=o(n^−1/2), while the binomial mode pmf is asymptotic to 1/(σ√(2πn)). Also π(n)=p^n is exponentially smaller than β/(nσ²)=exp(−o(n)). Therefore the first descending threshold exists past the mode. Stirling/entropy bounds show k/n→p (at fixed density above p pmf decays exp(−cn)), while d/√n→∞ (on every fixed centered √n window pmf comparable to n^−1/2 by Stirling). In particular d>0 eventually, k/n→p implies adjacent pmf ratio at k tends to one, and first-threshold definition gives π(k)∼β/(nσ²). Thus

(3) h=nσ²/d→∞, h/d=nσ²/d²→0,
    θ=(k−np)π(k)=dπ(k),       θ h/β→1,       θ→0.

For the last limit, Stirling uniform near p gives π(k)≤C n^−1/2 exp(−c d²/n) and d/√n→∞. For any integer l>np write θ_l=(l−np)π(l). Exact pmf ratios are

π(j+1)/π(j)=p(n−j)/[(1−p)(j+1)].

For j=k+O(h), their log multiplied by h tends uniformly to −1 (Taylor log ratio about np, with d=o(n) and h=o(d)). Summing over integer steps and using h→∞ yields, uniformly for bounded real x,

(4) π(k+floor(xh))/π(k)→e^(−x),
    θ_{k+floor(xh)}/θ→e^(−x).

We need two robust tail inequalities. For any fixed bounded x and integer m≥0 with k+floor(xh)+m≤n, the ratio π(j+1)/π(j) is decreasing in j, and its log at j=k+floor(xh)≤−c/h for all sufficiently large n. Therefore, with x in fixed compact and constants uniform in m,

(5) θ_{k+floor(xh)+m} ≤ C_x θ exp(−c' m/h).

Indeed the extra prefactor ratio ≤C(1+m/d), which is absorbed in exp(c m/(2h)) for large n since h/d→0. Beyond n take θ_l=0 for this bound. The same argument at x=0 gives uniform θ_{k+m}≤Cθ exp(−c'm/h).

For integer l between k−d/3 and k, the reversed pmf ratio from l up to k is at least exp(c/h) per step for all n large: on j between these levels the displacement j−np is ≥2d/3−1, hence log reciprocal ratio≥c d/n≥c'/h. The prefactor ratio (l−np)/d is bounded below. In particular

(6) θ_l/θ ≥ c exp(c'(k−l)/h),  k−d/3≤l≤k.

These inequalities use only exact binomial ratios and h/d→0. No fixed-rate Stirling argument is used for locally shifted probabilities.

## 3. Killed Ehrenfest eigenvalue uniformly through the moderate tail

For Y=Y_n as above, birth rate a_j=p(n−j), death rate b_j=(1−p)j, reversible π_j. Let τ_l=inf{t≥0:Y(t)≥l}. The positive self-adjoint operator L=−generator in L²(π) has spectral gap one: tensor refresh eigenvalues 0,1,…,n, restriction to sum invariant, centered Y−np eigenfunction of eigenvalue1. Let L_{<l} be kill-on-entry restriction to functions supported on {0,…,l−1}, with positive lowest eigenvalue λ_l and normalized eigenvector φ_l≥0. Its second eigenvalue (if any) ≥1 by Dirichlet minmax. Exact mean from the earlier companion (also directly by first-step recursion and detailed balance) is

(7) E_π τ_l = Σ_{j=0}^{l−1} F_j²/(π_j a_j),   F_j=Σ_{i≤j}π_i.

We prove for any prescribed sequence l with l−np≫√n and l−np=o(n) that λ_l∼θ_l, and for every larger l in [np+d/2,n] this equivalence is uniform. Write D_l=l−np, H_l=nσ²/D_l, and u_j=1/(π_j a_j). For j≥1,

u_{j−1}/u_j=a_j/b_j=p(n−j)/[(1−p)j].

Choose b=floor(np+D_l/2) for this proof. On b≤j≤l−1, F_j→1 uniformly by Chebyshev; ratios u_{j−1}/u_j≤exp(−c/H_l). For j=l−1−O(H_l), the log ratio times H_l tends uniformly to −1 (D_l≫√n, H_l=o(D_l), D_l=o(n)). Consequently u_{l−1−m}/u_{l−1}→e^(−z) uniformly m/H_l=z in any fixed nonnegative compact, and geometric domination with step 1/H_l gives

(8) Σ_{j=b}^{l−1} F_j² u_j ∼ H_l u_{l−1},  and  Σ_{j=b}^{l−1}u_j∼H_l u_{l−1}.

For completeness control all lower indices, which is important if D_l/√n diverges arbitrarily slowly. Let M=floor((n+1)p) be a binomial mode. For j≤M, π_i is nondecreasing up to j and

π_{j−m}/π_j ≤ exp[−c m(m−1)/n], 0≤m≤j.

Indeed the reciprocal adjacent ratio π_{i−1}/π_i=(1−p)i/[p(n−i+1)] increases with i, its logarithm increases by at least c/n per increment in i (for 1≤i<n), and is ≤1 at i=j≤M. Summing the ratios gives F_j/π_j≤C√n. As a_j≥c n for j≤M, the total contribution Σ_{j≤M} F_j²u_j≤CΣπ_j≤C, independent of n. For M<j<b, u_j is nondecreasing beyond np (mode differs from np by at most one, any exceptional index is harmless), so contribution ≤C(D_l+1)u_b. Compare to H_l u_{l−1}: u_b/u_{l−1}≤exp(−c D_l/H_l) by the geometric ratio bound above; (D_l+1)/H_l grows at most a constant times D_l/H_l, so the ratio tends to zero. H_l u_{l−1}=H_l/(π_l b_l)∼1/θ_l→∞ by Stirling near p. Thus (7) gives Eτ_l∼1/θ_l.

The indicator-C Rayleigh bound alone may fail to prove λ_l→0 in this moderate regime because π_l b_l can be large. Instead choose trial vector g=1 on j≤b and zero on j≥l, with drop g(j)−g(j+1)=u_j/(Σ_{i=b}^{l−1}u_i) for b≤j≤l−1. Detailed balance gives Dirichlet form Σπ_j a_j(g(j)−g(j+1))²=1/Σ_{i=b}^{l−1}u_i. Its squared L² norm≥F_b→1. By (8), λ_l≤(1+o(1))θ_l→0. Poincaré applied to zero extension of φ_l now gives α_l=⟨1,φ_l⟩²≥1−λ_l. Stationary survival expansion is

P_π(τ_l>t)=α_l e^(−λ_l t)+Σ_{j≥2}α_{l,j}e^(−λ_{l,j}t),

with λ_{l,j}≥1, α_{l,j}≥0 and Σ_{j≥2}α_{l,j}≤λ_l. Integration shows Eτ_l∼1/λ_l. Thus λ_l∼θ_l as claimed.

If l/n→s∈(p,1], the earlier exponential companion §2 proves the same λ_l∼θ_l by the last-geometric-terms formula and indicator-C test; at s=1 still valid. For any sequence l∈[np+d/2,n] with d from §2, take a subsequence l/n→s∈[p,1]. If s=p then l−np≥d/2≫√n and (l−np)/n→0, so the just proved moderate estimate applies. If s>p use that earlier result. This subsequence argument proves uniform equivalence on the entire range. In particular for all sufficiently large n,

(9)  C^−1 θ_l≤λ_l≤C θ_l for np+d/2≤l≤n,
     P_π(τ_l≤T)≤ λ_l(T+1) for all T≥0,
     P_π(τ_l>T)≤e^(−λ_l T).

First bound as above; second follows from 1−α_l≤λ_l and 1−e^(−λ_l T)≤λ_l T, third from all killed eigenvalues≥λ_l and total spectral coefficients π(C)≤1. These estimates are stationary-start bounds, which will only be used unconditionally or conditional on independent clock times, not conditional on having avoided an earlier barrier.

## 4. Killed operator product with deterministic linearly increasing threshold

Fix real x and L>0. The objective over finite window of length T_L=Lh/β is to avoid Y(t)≥the integer threshold k+floor(xh)+N_β(t). Start stationary. First analyze deterministic line l(t)=ceil(k+xh+βt), with integer rounding convention immaterial at scale h.

Write Δ=θ^(−3/4). By (3), θ→0, number of full blocks of length Δ in [0,T_L] is of order Lθ^(-1/4)→∞, and βΔ/h∼θΔ=θ^(1/4)→0. On each block j, sandwich the deterministic increasing threshold by constant integer values given by its left and right endpoints. Avoidance for the smaller threshold implies avoidance for the actual one, which implies avoidance for the larger threshold. We can also sandwich the finite window by the first floor(T_L/Δ) or ceil(T_L/Δ) blocks, adding or removing at most one, whose scaled length βΔ/h tends zero. Both endpoint thresholds on these blocks lie in k+O(h) for fixed x,L. They exceed np+d/2 eventually.

For constant barrier l over duration Δ, define Q_l(Δ) as the killed heat semigroup e^(−Δ L_{<l}), acting on functions supported below l, extended by zero to full L²(π) before and after; positive self-adjoint contraction. If constant barrier is assigned on successive deterministic adjacent blocks, survival from stationarity is

⟨1, Q_{l_1}(Δ) Q_{l_2}(Δ) ... Q_{l_M}(Δ) 1⟩.

This is just the Markov property with killing on intervals, valid for all choices of l_i. At deterministic times no urn jump occurs a.s., and the projections at endpoints impose exactly both relevant avoidance conditions. Raising barrier at a block junction causes no problem: old threshold is the stricter requirement, and a path equal to it at that junction would also equal it on an earlier nearby interval, almost surely. No independence between adjacent urn blocks assumed.

Let Π be rank-one orthogonal projection on constant function 1 (normalized in probability space). Then using killed gap and α_l≥1−λ_l, choose sign φ_l so mean nonnegative. We have ||φ_l−1||²=2(1−sqrt(α_l))≤2λ_l. Thus

(10) ||Q_l(Δ)−e^(−λ_l Δ)Π|| ≤ e^(−Δ)+2√(2λ_l).

The spectral remainder after first eigenfunction has norm ≤e^(−Δ), and difference of rank-one projections bounded by 2||φ_l−1||. For l=k+O(h), (4),(9) give λ_l∼θ e^{−(l−k)/h} uniformly in this bounded scaled range, so the bound is O_{x,L}(√θ+e^(−Δ)). Both original and replacement operators are contractions. Telescoping the entire product yields total operator error at most M O(√θ+e^(−Δ))=O_{x,L}(θ^(1/4))+o(1), tending to zero. Repeated replacement operators are scalar multiples of the same Π; hence survival probability differs by o(1) from exp(−Δ Σ_j λ_{l_j}).

The endpoint thresholds satisfy (l_j−k)/h=x+(βΔ/h)j+o(1), uniformly j, for either left/right convention. By (4),(9), Δ Σ_j λ_{l_j} is asymptotic to a Riemann sum for

(θ h/β) ∫₀ᴸ e^(−x−t) dt → e^(−x)(1−e^(−L)).

Thus both step bounds converge to same survival exp[−e^(−x)(1−e^(−L))], proving the deterministic linear boundary limit. This method avoids needing a logarithmic-in-n total variation mixing time shorter than the slowly varying boundary time; only the uniform spectral gap enters.

## 5. Independent Poisson boundary and infinite horizon

On the same window T_L=Lh/β, Poisson martingale maximal inequality yields

E sup_{t≤T_L}|N_β(t)−βt|²/h² ≤4βT_L/h²=4L/h→0.

For any fixed ε>0, w.h.p. this random threshold lies between deterministic increasing lines k+(x−ε)h+βt and k+(x+ε)h+βt, rounded to integers with at most an extra two integers, absorbed since h→∞. Thus the stochastic finite-window avoidance probability is sandwiched by the two deterministic limits from §4 (with additive o(1) failure probability; no conditioning on Poisson path needed). Let ε↓0 to get exp[−e^(−x)(1−e^(−L))].

We next bound probability of any later crossing uniformly as L→∞. Cover [T_L,∞) by intervals [j,j+1] for integers j≥floor(T_L). Clock monotonicity implies each crossing of k+floor(xh)+N_β(t) in such interval entails hitting the static level l=k+floor(xh)+N_β(j) within it. Condition only on independent N_β(j). Urn still stationary at deterministic time j, so by (9) with T=1 this hit has probability ≤2C θ_l if l≤n, zero otherwise. For fixed x and n large (even x<0), l≥np+d/2. By (5) and the Poisson generating function,

P(any crossing in [j,j+1]) ≤ C_x θ E exp(−c'N_β(j)/h)
 = C_x θ exp[−βj(1−e^(−c'/h))].

Summing the geometric bound from floor(T_L), and using h→∞ and β/h∼θ→0, gives

(11) limsup_n P(any crossing after T_L) ≤ C_x exp(−c'' L),

with c''>0 independent of L. Here the reciprocal geometric denominator is O(h/β), cancelling θ by (3). Thus L→∞ removes late crossing. By exact supremum identity, avoidance of integer level k+floor(xh) for all t is exactly S_n below this integer. We obtain P(S_n<k+floor(xh))→exp(−e^(−x)) for each real x, which is equivalent to (2) by h→∞ and continuity of Gumbel distribution. No claim based on heuristic independence of high excursions.

## 6. Uniform tails and convergence of all moments

Let Z_n=(S_n−k)/h. We show simple uniform exponential tails outside a fixed compact for all sufficiently large n. For x≥1, cover [0,∞) by unit intervals and use static threshold l=k+floor(xh)+N_β(j). The same proof as (11), now using (5) at x=0 with total offset floor(xh)+N_β(j), gives

P(Z_n≥x) ≤ C exp(−c x) θ Σ_{j≥0}exp[−βj(1−e^(−c'/h))] ≤ C' exp(−c x),

uniformly in x≥1 (beyond feasible n maximum probability zero). Rounding alters constants only. No prefactor h loss because stationary killed hit bound is at most rate times (duration+1).

For the lower tail first take 1≤x≤d/(2h), a nonempty interval for large n because d/h→∞. Let t0=xh/(4β). Poisson mean at t0 is xh/4; Chernoff gives P(N_β(t0)>xh/2)≤exp(−c xh) (integer rounding can only improve upper event bound). If Z_n<−x, the supremum representation ensures Y(t)<k−xh+N_β(t) for all t under that coupled law. On the good clock event, for all t≤t0 this barrier is ≤k−xh/2. Hence event entails no hit of l=ceil(k−xh/2) on [0,t0]. This l≥k−d/4≥np+d/2, and lies in the range (6) for n large. With (6),(9),(3) we have λ_l t0≥c x exp(c' x). Consequently

P(Z_n<−x) ≤ exp[−c x exp(c' x)] + exp(−c'' xh),

uniformly on 1≤x≤d/(2h). The no-hit bound uses unconditional stationary killed survival (9), and we upper bounded by the event ignoring the independent clock after separately accounting for its failure. No conditional law at a moving time needed.

For x between d/(2h) and 2d/h use monotonicity and the preceding bound at x0=d/(2h). Since x≤4x0 and h≥1, this gives P(Z_n<−x)≤C exp(−c x) uniformly there.

For x≥2d/h use the exact supremum bound S_n≥Y_n(0) in representation. Then Z_n<−x implies Y_n(0)−np<d−xh≤−xh/2. Hoeffding gives exp(−c x²h²/n)≤exp(−c' x) since x≥2d/h and d h/n=σ². Thus uniform exponential lower tail on all x≥1. Integrating both tails gives uniform integrability of every fixed positive absolute moment; weak convergence therefore implies every stated absolute/signed moment and mean/variance constants.

## 7. Agreement with the earlier Gumbel formula and finite regimes

Under log(1/q_n)=o(n^(1/3)), define f_n and b as in §1. From π(k)∼β/(nσ²)∼q_n/σ² and Stirling, log π(k)=−log(σ√(2πn))−d²/(2σ²n)+O(d³/n²+d/n+1/n). Initially the leading entropy term and threshold imply d²/n=O(log(1/q_n)) (use near-p KL bounded below by c(d/n)² and Stirling prefactor; log(1/(q√n))≤log(1/q)). Thus d³/n²=o(1), all remainder terms vanish. Rearrange to get

d²/(2σ²n)=log(1/(q_n√n))+b+o(1),

then d/(σ√n)=f_n+b/f_n+o(1/f_n) since f_n→∞. This proves exact agreement with prior Theorem3 normalization when its conditions hold and all the broader local Gaussian-tail range with same upper restriction. Beyond that upper restriction, the exact binomial center is chosen rather than imposing this expansion unjustifiably.

The positive-v OU and fast Gaussian crossover in first companion, and positive exponential-rate lattice extreme law in second companion, address the complementary regions. Here q√n→0 and log q=o(n) necessarily gives h→∞ and continuous Gumbel; the exact exponential regime has h bounded and requires separate lattice treatment. No priority inflation for parent source theorem or distinct external models.

Both independent cold audits checked the moderate killed harmonic trial and lower-index estimate, operator product error summation for arbitrarily slowly vanishing θ, independent Poisson tail bound over all future unit windows, and centered lower-tail dilution bound. This is a fully mathematical result with all moments; no simulation required.
