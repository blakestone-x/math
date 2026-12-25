# The complete near-all-crossing permuton crossover for non-reduced pipe dreams

Internally reviewed mathematical research manuscript, 25 December 2026. The q=1 near-p=1 permuton question is explicitly raised by Morales–Panova–Petrov–Yeliussizov [1], Section 1.6 immediately after Conjecture 1.12 and its resolution by Defant [2]. We derive the deterministic crossover permuton in every regime, with an explicit Bessel-density part and an anti-diagonal atom, prove almost-sure empirical convergence for arbitrary couplings across n, and characterize exactly when an oscillatory parameter sequence has a limit. We use their exact finite one-pipe kernel (Proposition 5.1) as an established identity, not as a new result. Defant's fixed-p inversion asymptotic is prior, not claimed again. No q∈(0,1) result, Tracy–Widom result, external priority or expert acceptance asserted. The mathematical text of the frozen original (20,429 UTF-8 bytes, SHA-256 434ece39e56e5e100b507ed1fbc6035923ed3a9adeca1401e2b82f6d962fcd79) passed two independent internal cold audits. See the accompanying `MPPY-Near-One-Pipe-Dream-Permuton-Director-Independent-Cold-Audit-20261225.md` and `Morales-Panova-Petrov-Yeliussizov-Near-One-Permuton-Independent-Cold-Audit-Predual3-20261225.md`. The second audit independently replayed 5,200 exact kernel entries and 624 row normalizations, including the endpoint probabilities. This reviewed version changes only status wording; the mathematical statement, proof and checker are unchanged. Priority screening remains provisional.

## 1. Statement

Use a staircase pipe dream of order n with n(n−1)/2 independent tiles, cross probability p_n and elbow probability ε_n=1−p_n. Boundary half-elbows are deterministic. Follow the pipes without reductions or double-crossing resolution, i.e. q=1 in [1, Definition 1.8]. Let w_n be the resulting permutation of [n], and let

    μ_n = n^(−1) ∑_{i=1}^n δ_{(i/n,w_n(i)/n)}

be its empirical permutation measure. The conventional permuton with uniform mass on the corresponding n grid squares differs from this atomic version by at most √2/n in bounded-Lipschitz metric, so they have the same weak limits.

Write λ_n=n ε_n. Let μ_0 be the uniform measure on the anti-diagonal (x,1−x), 0≤x≤1, and let μ_∞ be the uniform measure on the diagonal (x,x). For each λ∈(0,∞) define

    μ_λ(dx,dy) = e^(−λ) dx δ_(1−x)(dy) + f_λ(x,y) dx dy,                       (1)

where away from the anti-diagonal

    f_λ(x,y) = e^(−λ(x+y))[
      λ ∑_{k≥0} (λ²xy)^k/(k!)²
      + 1{x+y>1} λ² ∑_{k≥0} (λ²(x+y−1))^k/[k!(k+1)!] ].                    (2)

The first series can be written λ I_0(2λ√(xy)); the second λ I_1(2λ√(x+y−1))/√(x+y−1) on x+y>1, using the usual positive modified-Bessel power series. The series form (2) is well-defined without a removable-singularity convention. The value on the anti-diagonal for the density is immaterial; the explicit singular part in (1) must not be omitted.

**Theorem.** For any sequence p_n∈[0,1] tending to one, the family μ_λ, λ∈[0,∞], consists of deterministic permutons, is continuous in the weak topology on the compactified half-line, and is injectively parametrized by λ. Almost surely under *any* coupling of the independent-tile arrays across different n,

    d_BL(μ_n, μ_{λ_n}) → 0.                                                    (3)

In particular if n(1−p_n)→λ∈[0,∞], the empirical permutation measures converge weakly to (1)–(2) or the corresponding endpoint, almost surely and in probability. If n(1−p_n) has no limit in this compactification, there is no weak convergence to a single permuton, even in distribution; the subsequential limits are exactly the μ_λ for cluster values of λ_n. Conversely each λ occurs, e.g. p_n=1−λ/n for all sufficiently large n when finite, p_n=1 for λ=0 and p_n=1−n^(−1/2) for λ=∞.

As a consequence for every convergent λ_n,

    inv(w_n)/n² → (1/2)∫∫ 1{(x−x')(y−y')<0} μ_λ(dx,dy) μ_λ(dx',dy')

almost surely and in every finite L^r, r≥1, with explicit two-dimensional measure (1)–(2) determining the numerical crossover. This equals 1/2 at λ=0 and zero at λ=∞. All fixed pattern frequencies likewise converge by sampling independently from the limit permuton. These are macroscopic normalized inversion counts, not the sharper n^{3/2} scale of the fixed-p theorem [2].

## 2. Exact finite kernel and its critical asymptotics

We apply the exact Proposition 5.1, equation (5.1), of [1] (arXiv v2 printed p27, physical page 27), which gives the exit column j=w_n^{-1}(i) of the pipe entering row i. In the notation below the boundary diagonal is at i+j=n+1. Write p=p_n, ε=1−p. For i,j∈[n], the exact probability is

    P(w_n^{-1}(i)=j)=F_1(i,j)+p^n 1{i+j=n+1}
                               +F_2(i+j−n,n) 1{i+j>n+1},                   (4)

where
    F_1(i,j)=∑_{k≥0} binom(i−1,k) binom(j−1,k) ε^(2k+1) p^(i+j−2−2k),
    F_2(s,n)=∑_{k≥0} binom(s−2,k) binom(n,k+1) ε^(2k+2) p^(n+s−3−2k).

Each sum terminates when a binomial factor vanishes. Only s≥2 is used. The powers of p in nonzero summands are nonnegative. The formula in [1] is stated for inverse permutation; our limiting measure will be invariant under exchanging coordinates, so either convention is allowed. If p=1 the identities follow by direct all-cross reversal or continuity, with 0^0 interpreted appropriately in polynomial expressions. We need only p near 1.

Suppose λ_n→λ finite. For each fixed k, with x=i/n, y=j/n, the scaled binomial coefficients in the first sum satisfy

    n^(−k) binom(i−1,k) → x^k/k!,
    n^(−k) binom(j−1,k) → y^k/k!,

uniformly over the discrete square, including points near either axis. This follows by expressing binomial coefficients as products of k factors, with fixed k, and treating bins below k as zero (the polynomial identity in the integer top is still valid). Also p^(i+j−2−2k)→e^(−λ(x+y)) uniformly on valid summands for each fixed k. Because n ε is uniformly bounded by M, the contribution of any term of n F_1 is bounded uniformly by M^(2k+1)/(k!)²: use binomial≤n^k/k!, p^exponent≤1. This summable bound and finite-term convergence prove

    sup_{i,j} |n F_1(i,j) − λ e^(−λ(x+y)) ∑_{k≥0}(λ²xy)^k/(k!)²|→0.        (5)

Similarly on i+j>n+1 put s=i+j−n≥2, z=(i+j−n)/n=x+y−1. For fixed k,

    n^(−k) binom(s−2,k) → z^k/k!,
    n^(−(k+1)) binom(n,k+1) → 1/(k+1)!,

uniformly on the indicated region. The exponential factor p^(n+s−3−2k) tends e^(−λ(x+y)); each term of n F_2 is dominated by M^(2k+2)/[k!(k+1)!]. Hence

    sup_{i+j>n+1} |n F_2(s,n) − λ² e^(−λ(x+y))
                      ∑_{k≥0}(λ²(x+y−1))^k/[k!(k+1)!]|→0.               (6)

When λ=0 the densities in (5),(6) both vanish uniformly. These arguments remain valid if p_n=1 on some indices.

For a bounded continuous test function h on the square, the expected inverse-permutation empirical average is (1/n)∑_{i,j} h(i/n,j/n) P(w_n^{-1}(i)=j). The F_1 and F_2 terms become Riemann sums with mesh n^{-1} by (5),(6): the limiting series are continuous on their respective compact regions (uniform factorial bounds), with only a possible density jump at x+y=1, a line of Lebesgue measure zero. Strips of width O(1/n) around that line contribute at most O(1/n), because scaled densities are uniformly bounded. The separate anti-diagonal term is

    p_n^n (1/n)∑_{i=1}^n h(i/n,(n+1−i)/n),

which tends e^(−λ)∫_0^1 h(x,1−x)dx. This proves the expected empirical weak limit (1),(2). Taking h=1 proves it integrates to one; taking tests depending on one coordinate proves both marginals are uniform (the finite marginals are uniform on the n-point grid). Positivity of the density is obvious termwise. The formula is symmetric under swapping x,y, so the same limit holds for w_n itself. In particular λ=0 gives the exact reversal measure. This argument does not assume an unverified boundary approximation or a local central limit approximation outside its range.

## 3. The other endpoint: identity when n(1−p_n)→∞

Here assume p_n→1 and λ_n→∞. We give a uniform bound for one-pipe displacement, including the chance the pipe touches the forced-elbow boundary. This endpoint cannot be proved by taking λ=∞ in the dominated series from Section 2.

Fix n and write ε=ε_n>0. The same tile probability p must be used for all smaller staircases in the following recursion; it is held fixed as their size decreases. The exact row-peeling representation in the proof of [1, Proposition 5.1] is as follows. For each n and entering row i let X_i^{(n)} be the exit column. A single top-row pipe has the distribution of min(G,n), where G is geometric on {1,2,...} with parameter ε, since it follows crosses until its first elbow or the mandatory last elbow. The conditional increment when adding a row to the staircase is that of an independent Y truncated at the available gap n−X_(i−1)^(n−1), where

    P(Y=0)=p,  P(Y=k)=ε² p^(k−1), k≥1.                                     (7)

Indeed the first new tile can continue vertically (cross, probability p), producing no horizontal increment; otherwise an elbow is followed by a horizontal run of crosses and a terminating elbow, producing the shown geometric positive increment. If the diagonal boundary is reached before a terminating random elbow, the run stops at the available gap. The tail P(Y≥k)=ε p^(k−1) yields exactly the truncated last term in [1]. All new tiles used in this row are independent of prior rows; at the level of one-pipe marginal this proves the conditional recurrence

    X_i^{(n)} =_d min(X_(i−1)^(n−1)+Y,n).

This is a single-pipe law, not a claim of independence of different pipes. Iterating from the staircase of size N=n−i+1 gives the explicit marginal coupling

    T_1=min(G,N),
    T_{r+1}=min(T_r+Y_r,N+r), r=1,...,i−1,                           (8)

where G and the Y_r are independent with above laws, and T_i=_d X_i^(n). Directly summing (7) gives E Y=1 and Var Y=2p/ε. The initial G has mean 1/ε. No asymptotic fixed-p estimates are used.

Set S_r=G+∑_{j<r}Y_j, the unconstrained version. If S_r≤N+r−1 at all steps, then T_r=S_r at all steps by induction. Fix δ∈(0,1), consider i≤(1−δ)n, so N−1=n−i≥δ n. The unconstrained excess above cap is

    S_r − (N+r−1) = G−N + ∑_{j<r}(Y_j−1).

Writing M_r=∑_{j<r}(Y_j−1), the maximal inequality from its variance E M_i²≤2n/ε and E G=1/ε imply

    P(∃r≤i: S_r>N+r−1)
       ≤ P(G>δn/2)+P(max_{r≤i}|M_r|>δn/2)
       ≤ C_δ/(nε).                                                       (9)

For this i, on no truncation, X_i^(n)−i=G−1+M_i under the coupling. The same inequalities show, for every fixed t>0,

    sup_{i≤(1−δ)n} P(|X_i^(n)−i|>tn) ≤ C_(δ,t)/(nε).                       (10)

The constant may depend on t,δ only. Given λ_n→∞, the expected fraction of points whose normalized distance to diagonal exceeds t is at most δ+o(1). Letting δ→0 and t→0 gives convergence of expected empirical average against each continuous h to ∫h(x,x)dx. For example bound deviation from h(i/n,i/n) by its modulus of continuity at t plus 2||h||∞ times the exceptional fraction. Thus the expected inverse and forward empirical measures converge to μ_∞.

For use in the almost-sure theorem we also need an exponentially decaying version of (9),(10). For p near 1, ε∈(0,1/2], the geometric tail gives E[Y²e^{c εY}]≤C/ε for some absolute c∈(0,1), uniformly in ε. Indeed from (7) and p≤e^(−ε) this expectation is at most C ε²∑_{k≥1} k² e^{−(1−c)εk} ≤C/ε. The same estimate gives E[(Y−1)²e^{c' ε|Y−1|}]≤C/ε. Taylor expansion with remainder and E(Y−1)=0 yields

    E e^{u(Y−1)} ≤ exp(Cu²/ε),  |u|≤c'ε.                                 (11)

Apply the exponential martingale maximal inequality (or Doob's inequality to the nonnegative exponential submartingale) for positive and negative M_r: for fixed a>0 and r≤n,
    P(max |M_r|≥an) ≤ 2 exp(−u an+C n u²/ε)
for any 0<u≤c'ε. Choosing u=c_a ε with sufficiently small c_a>0 gives 2e^(−c''_a nε). The geometric G tail satisfies the same type of bound P(G≥an)≤C e^(−a nε). Therefore (9),(10) improve to

    sup_{i≤(1−δ)n} P(|X_i^(n)−i|>tn) ≤ C_(δ,t) e^(−c_(δ,t)nε).             (12)

This uses the correct independent, untruncated increments and stops only at the cap; it does not rely on the conditional equality in [1, (5.4)], whose printed left side mixes a boundary event and an increment law.

## 4. Concentration and almost-sure coupling-independent conclusion

Let h be any bounded continuous test on [0,1]² and F=∫h dμ_n. Changing one tile from elbow to cross or conversely changes the permutation by exchanging the eventual outgoing endpoints of the two pipes entering that tile, and no others. One way to see this is that the physical routes are uncolored, deterministic once all remaining tiles are fixed; at one tile the two bijections between the same incoming and outgoing edges differ by a transposition. Following the two outgoing routes to endpoints is unaffected by the labels. The network is acyclic since pipes move only north/east, so the two incoming labels are determined by preceding tiles and the two outgoing routes never return to this tile. Thus for the empirical test,

    |F(tile=cross)−F(tile=elbow)| ≤ 4||h||∞/n.                            (13)

The same statement follows using the ordinary group product representation of a non-reduced pipe dream and a missing simple generator conjugated by other factors. It is specifically q=1, so holds irrespective of double crossings. It is not asserted for a color-dependent reduction.

Order the independent tile variables arbitrarily, and consider the Doob martingale for F. Given past tiles, the difference of the two conditional future expectations between cross and elbow is at most B=4||h||∞/n by coupling future tile choices identically. Hence the centered increment is bounded in absolute value by B and its conditional variance is at most p_n(1−p_n) B². With n(n−1)/2 tiles, the sum of conditional variances is at most 8||h||∞² ε_n, deterministically. Freedman's standard bounded-jump martingale inequality gives for each t>0

    P(|F−E F|>t) ≤ 2 exp{−t²/[2(8||h||∞² ε_n+B t/3)]}.                  (14)

The zero or constant test can be removed trivially. This shows concentration in probability for every p_n→1 and exponentially strong concentration at critical λ_n bounded. The variance bound also follows directly from Efron–Stein; the martingale form is useful for almost-sure convergence.

We now prove (3) even if p_n varies oscillatingly and the arrays for different n are coupled arbitrarily. For those n with ε_n≤n^(−1/2), the probability in (14) is bounded by 2e^(−c_(h,t)√n), summable; hence almost surely F−E F→0 along this subset for each fixed h. For those n with ε_n>n^(−1/2), λ_n>√n and (12), followed by a union bound over all i≤(1−δ)n, shows that except for a summably small probability, every such entry has |w_n^{-1}(i)−i|≤tn. All remaining at most δn+1 entries affect any bounded test by at most O(δ). Taking countably many rational δ,t→0 proves almost-sure convergence to the diagonal measure along this subset. No cross-n independence is needed for either Borel–Cantelli step. This argument covers arbitrary p_n→1, and in fact the second case would also handle any fixed p bounded away from zero and one with adjusted uniform constants; our theorem assumes near one only.

To pass from pointwise parameter convergence to uniform tracking of its varying deterministic target, first note that for every sequence with λ_n tending to a finite value, Section 2 gives convergence of E μ_n, and for λ_n→∞ Section 3 gives convergence to μ_∞. We must also establish continuity of μ_λ at infinity: for any sequence θ_j→∞ choose n_j sufficiently large and p_j=1−θ_j/n_j so that p_j→1 and the deterministic expected empirical measure is within 1/j of μ_(θ_j) in d_BL, possible by Section 2 applied separately to each fixed θ_j. The unbounded-scale endpoint Section 3 then yields μ_(θ_j)→μ_∞. At finite λ continuity follows directly from the series bounds with bounded λ, including λ=0. The same reasoning gives continuity on the compactified parameter interval.

If d_BL(E μ_n,μ_(λ_n)) did not tend zero, choose a violating subsequence and then a further subsequence of λ_n converging in [0,∞]. The relevant endpoint/critical convergence and continuity of the target contradict the violation. Thus the deterministic mean measures always track the target. For the small ε subset, use (14) and countably many tests in a uniformly dense subset of C([0,1]²), then compactness of the square implies d_BL(μ_n,E μ_n)→0 a.s. For the large ε subset, μ_n→μ_∞ a.s. as just proved, and μ_(λ_n)→μ_∞. Combining the two subsets proves (3).

At λ∈(0,∞) the mass of the anti-diagonal line is exactly e^(−λ); all remainder mass is absolutely continuous. At λ=0 this mass is one, at λ=∞ it is zero because the uniform diagonal law meets the anti-diagonal at only one point, of zero mass. Therefore all μ_λ are pairwise distinct, yielding the exact convergence classification and subsequential limits. The inversion event indicator has discontinuities only where x=x' or y=y'; those have zero probability under product of any permuton with itself, since its marginals are uniform. Thus the continuous mapping theorem for weak convergence of product measures gives the claimed normalized inversion limit, as the empirical double integral is exactly 2 inv(w_n)/n². Boundedness then gives every finite moment convergence. The same argument for finitely many coordinates yields every fixed pattern frequency.

## 5. Exact kernel checker

Supplementary exact integer checker `Morales-Panova-Petrov-Yeliussizov-Near-One-Pipe-Dream-Permuton-Exact-Kernel-Checker-20261225.js`, 1,250 UTF-8 bytes SHA-256 fd382527c0bcff3fec42265fd37c3cfe788db2f3ef2b0e3ea8cf6fd1b2c4e672, verifies the single-pipe conditional recurrence (8) against (4) using exact rational arithmetic with common power denominators. Four probabilities 1/10,37/100,4/5,999/1000 and all n≤16, i,j∈[n] yield 5,984 exact equality checks as well as all row normalizations; all passed in an actual JavaScript run. This confirms the printed kernel's coefficients and indices, including p^n in its separate anti-diagonal term (the F_1 term supplies any additional contribution there), and the precise truncated row representation. The exact computation is a supplementary check, not a substitute for the source identity or limiting proof.

## 6. Primary source and priority

[1] A. H. Morales, G. Panova, L. Petrov, D. Yeliussizov, *Grothendieck shenanigans: Permutons from pipe dreams via integrable probability*, Advances in Mathematics 480 (2025), Part C, 110510; arXiv:2407.21653v2, https://arxiv.org/html/2407.21653v2 . Section 1.6 explicitly raises the near-p=1 non-reduced (q=1) question after Conjecture 1.12; Figure 3 illustrates a near-one example with n=1000 and p=.9985 and visible anti-diagonal mass. We use the exact one-pipe Proposition 5.1 and its row-peeling recurrence; the published finite kernel and fixed-p identity permuton are prior. The model's distinct q∈(0,1) Conjecture 1.13 is not addressed. Source PDF https://arxiv.org/pdf/2407.21653v2 .

[2] C. Defant, *Random subwords and pipe dreams*, arXiv:2408.05182, https://arxiv.org/abs/2408.05182 . Settles [1] Conjectures 1.12/5.5 on fixed-p non-reduced inversion asymptotic with coefficient 2√2/(3√π). Our normalization and p_n→1 regimes differ; no claim to resolve that already-solved conjecture. Its general word results likewise do not establish this explicit moving-parameter permuton.

The prior finite kernel and geometric row increments are explicit and credited; the new proposed contribution is their sharp moving-parameter asymptotic, global empirical concentration and full phase classification, which directly addresses the stated expectation. Conventional indexed searches for “rare elbows pipe dreams permutation crossover”, “near-critical pipe dreams permuton Bessel”, “non-reduced pipe dreams permuton critical Bessel” and the exact source title yielded [1], [2] and unrelated sources, not an exact matching theorem. Supplemental direct WRS search over 12,447 works for exact 2407.21653, author phrase and rare-elbow telegraph permuton terms returned zero; exact internal repository source search returned zero. These are provisional checks, not comprehensive priority validation. Independent internal mathematical review completed; no external expert review, settled priority or machine-formalized proof claimed.
