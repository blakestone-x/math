# Universal eventual ranking range for rational positional scoring rules

Candidate December 29 2026. Source Alexander Karpov and Daniel Karabekyan, *A Proof of the Kelly–Qi Conjecture on the Range of Borda’s Rule*, arXiv:2612.15764v1 §11 lines 624–625 asks about other scoring rules, arithmetic obstructions and needed voters; https://arxiv.org/html/2612.15764v1 . This supplies an exact uniform eventual answer for every nonconstant rational positional scoring vector, with explicit polynomial threshold in the normalized integer score range and number of alternatives; it does NOT give a constant small electorate bound, exact characterization of every smaller electorate, or settle source §10 unit-majority tournament score conjectures. The rank-count matrix decomposition is classical Hall/Birkhoff; new scope only the uniform constructive congruence criterion, provisional prior search. Own source ID zero, indexed exact/title searches found source and generic scoring-rule literature, direct WRS/Hexagon/Cinna gate pending.

## 1. Theorem
Fix m≥2 alternatives and a nonconstant rational positional scoring vector. Subtract its minimum and divide by the largest positive rational common divisor of its differences (clear denominators and divide by the positive integer gcd). Its normalized entries are nonnegative integers w_1,...,w_m, at least one zero, gcd of all entries 1, with W=max w_j≥1 and S=Σ_j w_j. Affine increasing rescaling does not change rankings. A weak order has ordered nonempty indifference classes C_1,...,C_T from highest to lowest, sizes m_i, total m, and g=gcd(m_1,...,m_T).

For any n ballots, attainability of the specified weak order implies g divides nS. Conversely for every integer
    n ≥ 2mW(m−1)(W+2),                                   (1)
this divisibility is sufficient, and there is a deterministic finite construction of an n-ballot profile realizing the specified weak order. Hence the range of attainable weak orders is eventually exactly determined by g | nS, uniformly for all weak orders on m alternatives. The constant scoring vector separately gives only the complete tie at every n. No claim for arbitrary irrational scores (their additive group need not be cyclic).

In particular put L=m/gcd(m,S). For all n beyond (1), attainable ranking range depends exactly on gcd(n,L): two n,n' beyond threshold have equal ranges iff gcd(n,L)=gcd(n',L). The least positive eventual period is L, so parity is only one possible arithmetic pattern; all weak orders occur for sufficiently large multiples of L.

## 2. Necessary arithmetic and bounded centered target scores
Each ballot distributes total S and candidate scores are integers. If the weak order has integer class totals u_i, necessarily nS=Σ_i m_i u_i, hence g | nS.

Assume the divisibility and write n=qm+r, 0≤r<m. Since g|m, g|rS. Let P_j=Σ_{i≤j} m_i be prefix sizes for 1≤j≤T, so P_T=m. Let B=Σ_{j<T} P_j. Seek integer t_i with t_1>...>t_T and Σ_i m_it_i=rS. Use
 t_i=a+(T−i)+Σ_{j=i}^{T−1}x_j, x_j≥0,
so the weighted sum is ma+B+Σ_{j<T} P_j x_j.
The residues P_j/g for j<T generate the cyclic group Z/(m/g) because gcd(m,P_1,...,P_{T−1})=g (differences are the class sizes). Their nonnegative semigroup also equals the full group: inverses are nonnegative repetitions in finite group. A shortest directed path from 0 to the residue (rS−B)/g in this Cayley graph uses at most m/g−1 edges, since it has no repeated vertex. Hence choose nonnegative integers x_j with total at most m/g−1 and Σ_j P_j x_j≡rS−B (mod m). Then a=(rS−B−Σ_j P_j x_j)/m is integer. If T=1, gcd=m and group is trivial, target a=rS/m, no extras. In all cases strict successive gaps (when present) equal 1+x_i, so the spread is
 t_1−t_T=(T−1)+Σ x_j ≤ 2m−2.
Because their weighted mean is rS/m, every t_i lies within 2m−2 of rS/m. No restriction of nonnegativity for auxiliary targets t_i; final actual totals will automatically be feasible through the count matrix.

The actual desired scores are qS+t_i for each candidate of level i. They sum to nS and have exactly the desired strict inter-level ordering. Compare to a baseline q neutral cyclic blocks plus r copies of one fixed ballot, giving each candidate x an integer score qS+r w_x after indexing candidates by their rank in that fixed ballot. Denote
 δ_x=t_{level(x)}−r w_x.
Then Σ_xδ_x=0. Since rS/m and each r w_x are between 0 and rW, the uniform bound is
 |δ_x|≤2m−2+rW≤(m−1)(W+2).                      (2)

## 3. A short integer rank correction
We require an integer rank vector b=(b_1,...,b_m) with Σ_j b_j=0 and Σ_j w_j b_j=1, and bound ||b||∞≤2W. Let a_0 be the smallest positive w_j. If a_0=1, choose coefficient 1 at a score-one rank and −1 at a zero rank. Otherwise work in Z/a_0Z. The signed generators ±w_j generate this group, since gcd(w_j)=1. A shortest path from 0 to residue 1 has length ≤a_0−1 and uses generators with integer sum R≡1 mod a_0, |R|≤(a_0−1)W. Collect signed coefficients into an integer vector c at positive-score ranks, with ℓ1 norm ≤a_0−1. The integer h=(R−1)/a_0 has |h|≤[(a_0−1)W+1]/a_0≤W (using W≥1). Subtract h from the coefficient at any a_0-rank. The resulting vector on positive-score ranks has weighted sum exactly 1 and ℓ1 norm ≤a_0−1+W≤2W−1. Put at a single zero-score rank the negative of the sum of positive-rank coefficients, setting all other zero-rank coefficients zero. The final b has ordinary sum zero, weighted sum one, and each |b_j|≤2W. The construction uses only finite residue path finding and exact integers. It handles repeated score values and multiple zero ranks.

## 4. Rank-one perturbation of regular count matrix
A profile of n ballots has an integer m×m rank-count matrix C, with C_{xj} the count of ballots placing alternative x at rank j. Its row and column sums all equal n. Conversely each nonnegative integer matrix with these row and column sums is realizable by n ballots: regard entries as multiplicities in an n-regular bipartite multigraph with candidate and rank vertices; Hall's theorem gives a perfect matching (for any subset of candidate vertices, n times its cardinality counts incidences into its neighbors, each neighbor has at most n incidences, so cardinality condition), remove it and iterate. Equivalently integral Birkhoff decomposition. This classical step is not a novelty claim.

Index candidates by the fixed ballot used above and let C^0=qJ+rI with J all-ones, I identity. Its row/column sums n and row scores qS+r w_x. Set
 C_{xj}=C^0_{xj}+δ_x b_j.
All entries integer. Each row sum unchanged because Σ_j b_j=0, each column sum unchanged because Σ_xδ_x=0. Each row score changes by precisely δ_x because Σ_j w_j b_j=1. Thus rows achieve qS+t_level. By (2) and ||b||∞≤2W, if q≥2W(m−1)(W+2) then every entry is nonnegative, since C^0_{xj}≥q. Condition (1) implies this q inequality because the right-hand side of (1) is an integer multiple of m. Decompose C into n permutation matrices as above. The resulting strict linear ballots have the desired weak order exactly. Algorithm is explicit, finite, polynomial in m,n and W (residue BFS modulo a_0≤W, target BFS ≤m, perfect matchings repeated n times); the threshold is polynomial in numerical W, not its bit length. No assertion of efficient enumeration of exponentially many ballots given n in binary other than output-sensitive construction.

## 5. Exact eventual period and range classes
For each g|m, the condition g|nS is equivalent to g/gcd(g,S)|n, and g/gcd(g,S) divides L=m/gcd(m,S) by prime valuations. Thus gcd(n,L) determines all eventual attainable orders (above threshold). Conversely for every d|L one can find g|m with g/gcd(g,S)=d: for each prime p with exponent e_p(d)>0 choose e_p(g)=e_p(S)+e_p(d), which is ≤e_p(m) as d|L; other primes exponent zero. Then partition m alternatives into m/g equal-sized levels of size g, in any order. Their gcd equals g. The attainment criterion for such a weak order is exactly d|n. Distinct gcd(n,L) values give distinct sets of divisors d|L dividing n, hence distinct attainable ranges. The complete tie has g=m and is attainable exactly when L|n above threshold. Therefore any eventual period must be a multiple of L (choose sufficiently large multiple n and compare n+period); L is itself a period. This proves exact least eventual period.

Examples: Borda normalized w=(m−1,...,0), S=m(m−1)/2, giving L=1 for m odd and L=2 for m even, consistent with source much sharper threshold n≥2. Plurality S=1, L=m, so eventual periods genuinely exceed two for m≥3. k-approval (1 repeated k, 0 otherwise) has S=k, L=m/gcd(m,k). No inference that these examples require our large bound.

## Scope and prior
This theorem answers the eventual version of the source's broad §11 arithmetic-range question for all nonconstant rational positional score vectors, with universal explicit polynomial voter threshold, exact period, and constructive rank-one count correction. It does not solve unit-majority tournament score conjectures, optimal thresholds for general scoring vectors, exact small-n characterization, or irrational vectors. Standard integer matrix/permutation decomposition and Bézout arguments are credited, and original Borda range theorem remains source's. Conventional indexed prior queries found no general eventual congruence result, exact direct registry gate and double independent audit required before public release.


# Exact eventual ranking range and minimal period for every real positional scoring vector

Candidate December 29 2026. Strengthening joint prior/proof lane (prior suggested score-coordinate extension) of dual-gated rational candidate /agent_notes/Karpov-Karabekyan-AllIntegerPositionalScoring-ExactEventualRankingRange-MinimalPeriod-20261229.md (9519B). Source Alexander Karpov and Daniel Karabekyan arXiv:2612.15764v1 §11 explicitly asks about other scoring-rule ranking ranges, arithmetic constraints and needed voters. We provide the exact eventual answer for every nonconstant finite real positional score vector, not exact small-n ranges or source §10 unit-majority tournament conjecture. Classical free abelian group structure and integral Birkhoff/Hall decomposition credited. Direct WRS exact source0 and conventional rational scope prior gate clear (prior lane), broader all-real priority gate still pending. Two independent audits distinct from prior contributor required.

## Theorem
Fix m≥2 alternatives and a real nonconstant positional scoring vector w. Subtract its minimum, so one w_j=0 and all w_j≥0; this changes all candidate totals by same constant. Put the additive group Γ=Σ_j Z w_j⊂R and S=Σ_j w_j∈Γ. A weak order has ordered nonempty indifference classes of sizes m_1,...,m_T, g=gcd(m_i). For any n≥1 voters its attainability requires nS∈gΓ (equivalently S's n-fold multiple divisible by g within Γ, not divisibility within R). Conversely, for all sufficiently large n with this condition the weak order is attainable, uniformly for all weak orders on m alternatives, with deterministic constructive finite threshold below.

The additive group Γ is finitely generated and torsion-free, hence free abelian of some rank s between 1 and m−1. Choose a Z-basis η_1,...,η_s, each positive real by independently flipping signs; it is then Q-linearly independent. Write w_j=Σ_ℓ a_{jℓ}η_ℓ with a_{jℓ}∈Z, and S=Σ_ℓ S_ℓ η_ℓ, S_ℓ=Σ_j a_{jℓ}. Let A=max_{j,ℓ}|a_{jℓ}|≥1. For each ℓ choose any integer column vector b^(ℓ)∈Z^m such that
 Σ_j b_j^(ℓ)=0,    Σ_j a_{jν} b_j^(ℓ)=1 if ν=ℓ and 0 otherwise.
These exist by the generating property of w_j and one zero score rank. Define B=max_j Σ_ℓ |b_j^(ℓ)|. A uniform sufficient threshold is
   n≥2m(m−1)(A+1)B.                                  (1)
For fixed arbitrary reals this is an existence and explicit finite-construction statement conditional on exact basis/coordinate relations of Γ, not a claim of an algorithm to discover rational dependencies of unspecified real-oracle inputs. For algebraic scores or supplied exact group coordinates the arithmetic construction is executable.

The attainable ranges for all n beyond (1) have exact least positive eventual period
   L=m/gcd(m,S_1,...,S_s).
Two voter counts beyond (1) give the same range iff gcd(n,L) agrees. This is independent of the chosen basis, since nS∈gΓ intrinsic. In particular every weak order occurs for sufficiently large multiples of L. Constant scoring vectors separately attain only complete tie for every n.

## Proof
The necessary condition follows because all actual totals lie in Γ and the total of all m candidate scores is nS. If each class has one common total u_i∈Γ, then nS=Σ m_i u_i belongs to gΓ. In basis coordinates, necessary condition is g|nS_ℓ for each ℓ.

Let n=qm+r with 0≤r<m; g|m implies g|rS_ℓ for all coordinates. As in rational base note, set P_j=Σ_{i≤j} m_i (P_T=m) and B0=Σ_{j<T}P_j. For each coordinate ℓ separately choose integer class score targets t_{iℓ} of the form
 t_{iℓ}=a_ℓ+(T−i)+Σ_{j=i}^{T−1} x_{jℓ}
with x_{jℓ} nonnegative. In the finite cyclic group Z/(m/g) the prefix residues P_j/g generate the group. A shortest directed path to residue (rS_ℓ−B0)/g has ≤m/g−1 edges because no repeated vertex; nonnegative generators suffice in finite group. (If T=1 group trivial, no steps.) Thus choose x_{jℓ} with Σ_j x_{jℓ}≤m/g−1 and weighted congruence Σ_j P_j x_{jℓ}≡rS_ℓ−B0 mod m. Set a_ℓ=(rS_ℓ−B0−Σ_jP_j x_{jℓ})/m. Then
 Σ_i m_i t_{iℓ}=rS_ℓ,
 t_{iℓ}−t_{i+1,ℓ}=1+x_{iℓ}>0,
 spread t_{1ℓ}−t_{Tℓ}≤2m−2.
These hold despite possibly negative score coordinates a_{jℓ}; no coordinate positivity is needed. Crucially we selected all basis reals η_ℓ positive, so coordinatewise strictly descending t_{iℓ} gives strictly descending real targets Σ_ℓη_ℓ t_{iℓ}. This avoids choosing a gap depending on sizes or separation of irrational reals. For T=1 the target t_{1ℓ}=rS_ℓ/m is integer and no strict comparisons.

Index candidates x by a fixed ballot. Baseline rank-count matrix C^0=qJ+rI has each row and column sum n, and each candidate coordinate score qS_ℓ+r a_{xℓ}. For x in class i set δ_{xℓ}=t_{iℓ}−r a_{xℓ}. For each coordinate Σ_xδ_{xℓ}=0. The weighted mean rS_ℓ/m of the t-values lies between their min and max, so each lies within 2m−2 of the mean. Also |r a_{xℓ}|≤rA and |rS_ℓ/m|≤rA. Therefore
 |δ_{xℓ}|≤2m−2+2rA≤2(m−1)(A+1).

For each basis η_ℓ, since w_j generate Γ, choose integer coefficients c_j with Σ_j c_j w_j=η_ℓ. This is precisely Σ_j a_{jν}c_j=δ_{νℓ}. Replace the coefficient at one zero-score rank by the negative sum of all other coefficients; this leaves that identity unchanged and ensures ordinary sum zero, producing b^(ℓ). If integer coordinate matrix is given, these coefficients can be found by integer normal form (surjectivity onto Z^s), no real approximation.

Define integer matrix
 C_{xj}=C^0_{xj}+Σ_ℓ δ_{xℓ} b_j^(ℓ).
Its row sums remain n by zero ordinary sums of b, and column sums remain n by Σ_xδ=0. Each row score coordinate ν is corrected by
 Σ_j a_{jν} Σ_ℓδ_{xℓ}b_j^(ℓ)=δ_{xν},
so desired final coordinate totals are qS_ν+t_{iν}. Thus candidate totals are exactly ordered by the specified levels in the real score rule. The perturbation magnitude is ≤2(m−1)(A+1) Σ_ℓ|b_j^(ℓ)|≤2(m−1)(A+1)B. Under (1), q=floor(n/m)≥this integer constant, so C nonnegative. Any nonnegative integer m×m matrix of constant row and column sum n decomposes as n permutation matrices, by Hall's theorem on the associated n-regular bipartite multigraph, repeatedly deleting a perfect matching. The matrices are n actual strict ballots producing precisely C and hence the desired weak order. No assumption of bounded denominators of real scores or rational independence among the scores themselves, only integer basis of their generated group; finite generated subgroup of R is always torsion-free free abelian.

## Period
Let d0=gcd(m,S_1,...,S_s)>0 and L=m/d0. For g|m, g divides nS_ℓ for every ℓ iff g/gcd(g,S_1,...,S_s)|n, a divisor of L by prime valuations. Thus eventual range determined by gcd(n,L). Conversely every d|L is g/gcd(g,S_1,...,S_s) for some g|m: for each prime p with e_p(d)>0 take e_p(g)=e_p(d)+min_ℓ e_p(S_ℓ), finite because d|L forces the latter minimum less than e_p(m); interpret v_p(0)=∞. All other prime exponents zero. Choose m/g levels each of size g; their gcd is g, the criterion exactly d|n. Distinct gcd(n,L) produce distinct divisor subsets and hence distinct ranges. The complete tie has g=m and criterion exactly L|n. Consequently any eventual period must be multiple of L, and L itself is an eventual period. Basis coordinate change is unimodular (integer inverse), so gcd(m,S_1,...,S_s) invariant. Equivalently L is the additive order of class S in Γ/mΓ.

## Scope
For rational scores, s=1 and choosing normalized positive basis recovers prior rational theorem (its tighter score-range bound still valid). For an irrational example, m=3 scores (1,√2,0) have Γ=Z+√2Z, S=(1,1) in this basis and period3; complete tie only for multiples of three, every weak order eventually attained according to the same lattice rule. This is all-real eventual classification, not exact small voter count, optimal threshold, unit-majority score sequence resolution or unrestricted oracle computation. Classical algebra and Hall/Birkhoff acknowledged. No external peer review, formal Lean or first-priority claim.
