# Certified finite Dirichlet evaluation for the separable asymptotic

December 18, 2026. Companion to finite prefactor theorem (3663) and conditioned ancestry theorem (3667). This note gives an explicit certified finite solver and an exact numerical interval for the limiting root-sign bias. It does NOT give a certified numerical value for C_sep: an effective outer normalization bound is still required.

## A. Effective elementary tails and core killing

Let s=1−1/√2, ρ=3−2√2, and S(z)=(1+z−√(1−6z+z²))/4. The ordinary Boltzmann leaf count N has pgf S(ρz)/s. The side leaf count Q of one size-biased negative record, disregarding its signed order, has pgf (1−S(ρz))^(−2)−1 because a spine continuation can be chosen in k positions with arity probability s^(k−1) each. The displacement J satisfies |J|≤Q. For real t≥1, the square-root discriminant factorization (1−z)(1−ρ²z) with z=e^(−1/t) gives
s−S(ρz) ≤ [ρ/t+1/√t]/4 ≤ (1+ρ)/(4√t).
For any positive random variable W, P(W≥t) ≤ E[1−e^(−W/t)]/(1−e^(−1)). Apply this inequality to the two pgfs, using derivative ≤2/(1−s)^3=4√2 for the second. This gives P(N≥t)≤2/√t and P(Q≥t)≤3/√t (the respective coefficients (1+ρ)/(4s(1−1/e)) and √2(1+ρ)/(1−1/e) are strictly <2 and <3).

A negative-root 1-leaf tree hits displacement 0. If d≠0, a binary skew root with one leaf and one size-|d| sibling, with the singleton on the appropriate side, hits displacement d. At least one such signed shape has ordinary Boltzmann mass ρ^(|d|+1)/s independently of its sibling shape. Thus for integer R≥1 and |x|<R, h_−(−x)≥ρ^R/s. A positive spine level has at least one side child, so P(x)≤1−h_−(−x) and the interior kill probability is at least δ_R=ρ^R/s. The crude exponential bound is sufficient to certify the finite inverse; it is not a claim about efficiency.

## B. A certified solver for every finite R

Write ℓ(x)=log(2+|x|), I={x∈Z: |x|<R}, K_R(x,y)=P(x)ν(y−x), and r_R(x)=P(x)E[ℓ(x+J)^2; |x+J|≥R]. The finite Dirichlet solution is u=(I−K_R)^−1r_R, since the killed row sums are ≤1−δ_R. The inverse has nonnegative entries and infinity norm ≤δ_R^−1.

Fix an integer B≥max(R,2). Enumerate all ordered Schröder shapes with ≤B leaves, determine whether their negative-root permutation hits −x, and sum their exact algebraic weights. This gives h_B(x)≤h_−(−x)≤min(1,h_B(x)+2/√B). Given h, the survival probability is p(h)=[1−s(1−h)]^(−2)−1, decreasing with |p'|≤2s/(1−s)^3=2κ<2. Thus p_B(x)=p(min(1,h_B(x)+2/√B))≤P(x) and P−p_B≤4/√B.

Compute the exact subprobability ν_B(j)=Pr(J=j,Q≤B) by enumerating the size-biased arity ≤B+1, the continuation index, and all sibling sizes of total ≤B (their pgf coefficients are exact). Its omitted total mass is ≤3/√B. Define K_B(x,y)=p_B(x)ν_B(y−x), and r_B(x)=p_B(x)Σ_{j: |x+j|≥R}ν_B(j)ℓ(x+j)^2. Each row sum of K_R−K_B is ≤7/√B. Since |x|<R≤B, on {Q>B} one has ℓ(x+J)≤log(4Q); using layer-cake and the tail in A,
E[ℓ(x+J)^2; Q>B] ≤ T_B:=3[(log(4B))²+4log(4B)+8]/√B.
For Q≤B, ℓ(x+J)≤log(2+R+B). Consequently
0≤r_R−r_B≤[T_B+4 log²(2+R+B)/√B]·1.
The approximate solution u_B=(I−K_B)^−1 r_B is a lower bound. By the positive resolvent identity,
0≤u−u_B≤δ_R^−1[T_B+(4 log²(2+R+B)+7||u_B||∞)/√B]·1.
This interval shrinks to zero for fixed R as B→∞, since 0≤u_B≤u and u is finite. Algebraic arithmetic and directed log bounds suffice for all comparisons. A certified log rectangle follows, e.g., from the series log x=2Σ_{k≥0}[(x−1)/(x+1)]^(2k+1)/(2k+1) with its geometric tail, after rescaling by powers of 2. This algorithm is expensive but terminating and controls row mass and unbounded reward separately.

## C. The exact remaining gate for a certified C_sep enclosure

Batch 3663 constructs global harmonic barriers F±(x)=ℓ(x)^2±Dℓ(x)logℓ(x)±C. Once a numerical D,C are certified, define ε_R=D log ℓ(R)/ℓ(R)+C/ℓ(R)^2 for ℓ(R)>e. Then the full exterior obeys (1−ε_R)ℓ(y)^2≤V(y)≤(1+ε_R)ℓ(y)^2. The alive-exit stopping identity transfers this to (1−ε_R)u_R(0)≤V(0)≤(1+ε_R)u_R(0). The P0 interval and step B then give a certified interval for C_sep=V(0)(1+1/P0)/2. The qualitative O(loglog R/log R) boundary error alone supplies no numerical ε_R.

It is enough to extract explicitly three constants from the proofs already cited: c1 and c2 with the generator errors |EΔ−b/√x|≤c1 x^(−1/2−γ) and EΔ²≤c2/√x, and c3 with |(P(x)^−1−1)√xℓ(x)/(2b)−1|≤c3 log ℓ(x)/ℓ(x) for x above a supplied threshold. For a fixed real d, the error in the drift of g_d(ℓ)=ℓ²+dℓlogℓ, after pulling out b/√x, is at most [c1 x^(−γ)(2ℓ+|d|(logℓ+1))+(2+|d|/log2)c2/2]/b. The remaining killing error is bounded by 2c3 logℓ+2|d|c3(logℓ)^2/ℓ. Choose D≥max(1,8c3); then for all sufficiently large ℓ the sign difference between killing and drift is ±D logℓ, up to an error strictly smaller than it (use the displayed bounds and monotone tail bounds). Select a numerical cutoff by these explicit formulas. On the finite core, certify shifts ±C by interval residuals and the explicit δ_R. This is a reduction of the numerical prefactor task to effective occupation and generator constants; it does not claim they have already been extracted.

## D. Certified interval for the limiting ancestry sign

Exact negative-root enumeration through 11 leaves gives, by n=1,...,11, shape counts
1,1,3,11,45,197,903,4279,20793,103049,518859
and counts hitting displacement zero
1,0,1,5,19,90,425,2054,10185,51278,261817.
For each unsigned Schröder shape, recursively construct its permutation with alternating root signs, at a positive node concatenating direct-sum child blocks and at a negative node concatenating skew-sum blocks. The singleton works at both signs. Summing ρ^n/s over the counted hit shapes supplies a lower bound for h_−(0); summing it over counted misses and subtracting from one supplies an upper bound without any floating approximation or unknown tail constant. The accompanying checker sandwiches √2 by exact rationals and propagates the correct inequalities. Its certified brackets are 0.6586<h_−(0)<0.8000 and 0.1283<P(0)<0.2345. By the independent conditioning result 3667, the limiting negative-root probability for a uniform finite separable derangement is 1/(1+P(0)); it therefore belongs to (0.810, 0.887). This sign interval is unconditional and exact; it is not a numerical estimate of C_sep.

### Faster exact recurrence through 140 leaves

Let H_±(n,d) count shapes with some point of displacement d under root sign ±, and s_n denote total shapes. For n=1, both counts are 1 only for d=0. Let a_t=[z^t](1−S(z))^−1, the number of arbitrary ordered sibling lists of total t leaves. From S=z+S²/(1−S), we have a_0=1, a_1=1, a_t=2s_t for t≥2. For n≥2 at a negative root, any chosen child of j leaves has displacement offset R−L where L,R denote total sizes of the left and right sibling lists, L+R=n−j. The possible displacement intervals of distinct children are disjoint: their adjacent centers differ by the sum of their sizes, but their two radii sum to two less. Thus summing a_L a_R H_+(j,d−R+L) over 1≤j<n and L,R≥0 with L+R=n−j counts occupiers exactly without overcounting. At a positive root, no-hit child trees are independent and their shifts all vanish. If f_d(z)=Σ(s_n−H_−(n,d))z^n, the no-hit positive-root generating function is z·1_{d≠0}+f_d(z)^2/(1−f_d(z)). Maintain coefficients of 1/(1−f_d); for a coefficient of order n≥2 in f_d²/(1−f_d) only earlier coefficients enter. These two triangular formulas give the exact recurrence in the checker, independently cross-validated with direct tree enumeration through 11 leaves. At 140 leaves the exact rational brackets sharpen to 0.7158<h_−(0)<0.7560 and 0.1599<P(0)<0.1899. Therefore the limiting negative-root mass of uniform separable derangements lies in (0.8404,0.8622).