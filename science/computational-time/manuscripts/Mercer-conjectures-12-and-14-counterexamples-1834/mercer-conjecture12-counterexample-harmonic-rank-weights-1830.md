# Counterexample to Mercer Conjecture 12: harmonic ordered barycenter suppresses speed
Dec22 18:30 UTC. **Full counterexamples to published Conjectures 12 and 14 as stated**, independently internally audited (see audit receipts).  or public claim.

## 1. Verify primary formulation exactly
Jacob Mercer, "Branching Brownian motion with rank-based selection and reaction-diffusion equations", arXiv:2605.04860v1, 6 May 2026, §2 lines 219--247 (PDF p.3), defines N particles with independent standard Brownian motions. Rate-N Poisson rank-replacement events: old parent rank I uniform on {1,...,N}, old victim rank J sampled with P(J=j)=∫_{(j−1)/N}^{j/N}ψ(s)ds. At an event replace location of rank J by location of rank I; I=J permitted. Parent and victim marks are independent in standard construction (the primary coupling theorem uses these independent marks). Here ψ≥0 continuous, integral1 (A1); r≡1. His Conjecture 12 (§6, PDF p.21, lines2678–2695) states that if ψ(x)>ψ_* for x∈[0,ε_*] for some ε_*>0 and ψ(1−h)=o(h) then original asymptotic velocity equals √2−π²/[√2(log N)^2]+o((log N)^−2). It does NOT impose F(x)=∫₀ˣψ≥x globally; indeed adjacent discussion distinguishes ψ<1 near bottom and absence of PDE waves. Our density below is strictly positive throughout [0,1) and zero only at1, meets all hypotheses. This explicitly addresses full Conj12 as printed, not separate Theorem2 whose hard cutoff is absent here.

## 2. Statement
Let ε=10^−6, k=200, C=(k+1)(k+2)(k+3)/2. Take the density
 ψ(x)=3 ε (1−x)^2 + (1−ε) C x^k (1−x)^2,   0≤x≤1.
Then ψ is continuous, nonnegative, integrates 1, strictly positive for x<1, positive bounded-away-zero on a bottom interval (e.g. x≤1/4, ψ≥3ε(3/4)^2>ε), and ψ(1−h)=O(h²)=o(h). Hard cutoff nowhere near top. For this fixed density the original common speed (a.s. and L¹, proof §5) satisfies
 v_N^ψ ≤ C_* N^{5/2} exp(−2N)
for all sufficiently large N. In particular limsup_N v_N^ψ≤0, contradicting the conjectural limit √2. No assertion of exact negative limiting speed is needed. Constants independent N.

## 3. Ordered harmonic weight identity and Brownian expectation
Define F_i=F(i/N)=∫₀^{i/N}ψ(s)ds, 0<F_i<1 for 1≤i≤N−1. Let weights w_i>0, Σw_i=1, uniquely determined by
 w_{i+1}/w_i = R_i := ((N−i) F_i)/(i(1−F_i)).
All finite for fixed N. Consider weighted ordered position barycenter f(y)=Σ_{i=1}^N w_i y_(i), sorted ascending. We prove that its **conditional expected jump from each rank-replacement event is exactly zero** for all spatial configurations.

Fix original sorted values y. For any ranks I,J, the new sorted list is the old list with entry J deleted and a copy of entry I inserted; it is a rearrangement by old indices in their numerical order, so f(new)−f(old) is linear in sorted original values (ties give same values, no ambiguity). This linear functional vanishes on constant vectors. Thus its conditional average can be computed by testing each gap basis vector y^(i) comprising i zeros followed by N−i ones: every sorted vector decomposes as y_(1)*1 +Σ_{i=1}^{N−1}(y_(i+1)−y_(i)) y^(i).
On step y^(i), high parent and low victim reduces number of zeros to i−1, increasing f by exactly w_i. Its probability is (N−i)F_i/N. Low parent and high victim increases number zeros to i+1, decreasing f by w_{i+1}, probability i(1−F_i)/N. Otherwise f unchanged. Hence conditional expected increment equals
 ((N−i)F_i w_i − i(1−F_i)w_{i+1})/N =0
by weight recurrence. It is therefore identically zero on every sorted configuration. No inference about sign of an individual jump, and no unverified generator formula at Brownian collisions.

Between Poisson events actual coordinates are independent standard Brownian motions. For each i=1..N−1 let T_i(y)=Σ_{j=i+1}^N y_(j), sum of top N−i positions. T_i is convex as maximum over sums of subsets, and 1-Lipschitz in l¹ norm as each subset sum is. Algebra:
 f(y)=w_1Σ_j y_j+Σ_{i=1}^{N−1}(w_{i+1}−w_i) T_i(y).
Over a fixed interval of length d with independent standard Brownian increments B_j(d), conditional old positions,
 0≤E[T_i(y+B)−T_i(y)]≤EΣ_j |B_j(d)|≤C N√d,
where lower is Jensen (convex and increments mean0). The linear full sum has zero expected change. Dropping negative coefficients gives
 E[f(y+B)−f(y)]≤C N S_+ √d,
 S_+=Σ_i (w_{i+1}−w_i)_+.
Thus no local-time formula needed (equivalently positive local-time coefficients only). Condition on the complete rate-N Poisson schedule through deterministic time t; interval lengths sum t, Brownian increments conditionally independent Gaussian on each interval and rank marks remain iid independent of them. Apply this expected bound successively at each interval; expected rank jumps are zero conditional on pre-event state. If J_t=Poi(Nt) number of events, then ∑interval√d≤√((J_t+1)t) by Cauchy. Taking expectations,
 E[f(y(t))]−f(y(0))≤C N S_+√((Nt+1)t).
Divide by t→∞ at fixed N: if all ranks have common L¹ velocity, v_N^ψ≤C N^{3/2} S_+. Even if one declined speed existence, Fatou-style upper expectation already contradicts the predicted L¹ common limit; §5 verifies actual speed existence explicitly.

## 4. Explicit attenuation of all positive coefficients
The normalization constant C integrates x^k(1−x)^2 to1, since that unnormalized integral is 2/[(k+1)(k+2)(k+3)]. On x≤a=3/4, main density ≤C a^200<ε. For a completely elementary bound, (3/4)^10<1/16 and C<2^23, so C a^200<2^23 2^−80=2^−57<10^−6. Bottom component ≤3ε. Thus ψ≤4ε and F(x)≤4ε x for x≤3/4. For x=i/N,
 R_i =((1−x)F(x))/(x(1−F(x))) ≤4ε(1−x)/(1−4ε x)≤4ε<1
in this range. Therefore weights strictly decrease throughout the first n0=floor(3N/4) ratios, w_{n0+1}≤w_1 (4ε)^n0. 
For x>3/4 the bottom component yields 1−F(x)≥ε(1−x)^3. Hence
 R_i≤1/[ε x(1−x)^2]≤[4/(3ε)] [N/(N−i)]².
Every upper bound >1. Thus each upper weight w_j, j≥n0+1, satisfies
 w_j/w_1 ≤(4ε)^n0 · (4/(3ε))^m · N^{2m}/(m!)²,
 m=N−n0−1≤N/4.
Use m!≥(m/e)^m and the increasing function m↦m ln(eN/m) for m≤N. Since n0≥3N/4−1 and ln(4ε)<0,
 log(w_j/w_1) ≤−ln(4ε)+(N/4)[3 ln(4ε)+ln(4/(3ε))+2ln(4e)]
 =−ln(4ε)+(N/4)ln(4096 e² ε²/3).
This also handles m=0 by the empty product convention. For ε=10^-6, 4096 e² ε²/3<12288·10^-12<e^-8 (using e²<9 and e^8<3^8=6561). Hence
 w_j≤(4ε)^−1 e^-2N, j≥n0+1,
using normalized w_1≤1. All possible positive increments Δw_i occur at i>n0; the remaining ratios are <1. Consequently S_+≤N(4ε)^−1 e^-2N.
Combine with §3 speed estimate:
 v_N^ψ≤C_ε N^{5/2}e^-2N→0.
This is an exact counterexample to conjectural √2 leading speed. No numerical fit or asymptotic sign guess.

## 5. Fixed-N a.s./L¹ common speed (not relying on Thm2's hard cutoff)
For each fixed N ψ has positive leftmost victim probability p_1>0. Construct a one-unit reset event with probability q_N>0 independent of starting shape. Require exactly N−1 rank events in prescribed disjoint small interior time windows centered j/N (so all gaps including endpoints bounded below by c_N>0); parent rank N and victim rank1 at all these events. Mark the old rightmost particle red, others blue. Between events require red Brownian increments in [0,1], blue in [−1,0], and on the first interval red increment in [1,2] to create strict separation (blue remains at or below old top); on final interval require all increments in [−1,1]. The event is specified at the interval endpoints, not continuous monotonic Brownian paths; all such Gaussian probabilities have positive uniform lower over allowed lengths at fixed N. Given the pre-event colors, Brownian drivers independent over intervals. At each event red lies above every remaining blue, so rightmost birth duplicates red and leftmost deletion removes blue. After N−1 events all N are red, all terminal positions within old top plus an interval of length O(N) regardless of original gaps. Thus conditional with prob q_N, final range≤C_N. N=1 trivially standard Brownian speed0; N≥2 argument as above. 
Always actual ancestral paths embed in unrestricted N-root BBM forest (deleted labels continued independently) over unit duration; full maximum absolute path excursion D has finite moments independent of old positions. On failure range_end≤old_range+2D. Hence E range_end|old≤(1−q_N)old_range+C'_N. Iterate from tied zero and interpolate between unit cuts, uniform expected range finite for fixed N (may grow exponentially in N, irrelevant to counterexample).
Rank process monotone for common parent/victim ranks and common Brownian rank matching at events (matching same rank at old cuts and after sorting; between events keep paired Brownian increments). Thus tied-start expected max A(t) subadditive and min B(t) superadditive, locally bounded, difference uniform finite. Fekete yields common deterministic mean speed. Almost sure common speed follows by comparing in independent fixed-length blocks to tied old maxima/minima (fresh reference increments iid conditionally by translation invariance; separate upper/lower couplings), SLLN then block duration→∞, Gaussian/full-forest excursion interpolation by Borel-Cantelli. Uniform L² of normalized extremes at fixed N follows bounding total displacement by sum of full per-unit path excursions; upgrade a.s. to L¹. Arbitrary finite deterministic initial shape squeezed by tied extremes. Since normalized weighted barycenter lies between min and max, E f(t)/t→same v_N. This rigorously justifies §3 long-run speed bound independently of Mercer's hard-cutoff theorem.

## 6. Interpretation
The mechanism exposes a genuine global selection obstruction not visible in ψ's vanishing upper tail alone. The neutralized rank weights are determined by exact one-event birth/death count drifts; if low deletion density is small across a large part of the rank interval, the harmonic weights concentrate at lower ranks, and only exponentially small total positive convex Brownian coefficients remain. No claim is made about the conjecture when F≥x (separate theorem 1827 passed independent internal audit), and no exact limiting value of v_N below zero is needed. Two fresh independent internal audits passed; see receipts. Primary Mercer Conj12 PDF p21 and §2 exact ranks checked. 
## 7. The same mechanism also refutes Mercer's Conjecture 14 as stated
Added 18:33 UTC. Primary arXiv:2605.04860v1 §6, PDF p22, lines2737–2753, states Conjecture14: ψ(x)≥δ for every x∈[0,1], ψ(x)=δ on [1−p,1] for some p∈(0,1), then actual v_N=√(2(1−δ))−c/(ln N)^2+o((ln N)^−2) for positive c. No cumulative F≥x condition appears in this statement. The immediately preceding proposition about PDE wave speeds had its own extra condition, not included in Conj14; assumption A2 cannot globally apply because it requires ψ=0 near top. Our counterexample meets A1 and all explicit Conj14 conditions, and has strictly positive δ<1.

Let δ=10^-6, a=3/4, b=7/8, and define normalized continuous nonnegative bump q(x)=6(x−a)(b−x)/(b−a)^3 on [a,b], zero elsewhere. Its integral is1 by elementary polynomial integration. Set ψ_14(x)=δ+(1−δ) q(x). Then ψ_14≥δ on entire [0,1], equals δ exactly on [7/8,1] (and elsewhere outside bump); positive continuous density of integral1. F(x)=δ x for x≤3/4, so harmonic ratio R_i≤δ there (same calculation as §4). For x>3/4, 1−F(x)≥δ(1−x), hence R_i≤1/(δ x)≤4/(3δ). Thus with n0=floor(3N/4), m=N−n0−1≤N/4, all upper weights satisfy
 w_j/w_1 ≤δ^n0 (4/(3δ))^m ≤δ^-1 exp{N/4 ln(4δ²/3)}≤δ^-1 e^-2N,
because 4δ²/3<e^-8. All positive weight differences occur in upper region, total ≤N δ^-1 e^-2N. Sections 3 and5 yield actual common speed v_N≤C_δ N^{5/2}e^-2N, whose limsup≤0 contradicts strictly positive √(2(1−δ)). No unknown correction c needed. This is a second explicit refutation via exactly the same harmonic weights, not two unrelated proofs. No claim if one adds F≥x to Conj14. Two independent internal audits passed for this extension.

Targeted literature search 18:32 UTC: exact Conj12/arXiv identifier with counterexample, rank weighted barycenter and stagnation did not find a matching proof or obstruction. Mercer primary arXiv remains v1. Related Groisman–Soprano-Loto arXiv:2008.09460 kills only to left of donor, different model where unrestricted replacement harmonic count chain argument does not apply directly. MathDB entry 374588 for Conj14 lists no posted solutions at search time; primary paper already enough to verify conjectures, external novelty provisional. 
