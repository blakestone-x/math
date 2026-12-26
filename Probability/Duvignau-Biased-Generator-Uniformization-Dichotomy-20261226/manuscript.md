# Exact simulation from an unknown biased generator: sharp uniformization cost and impossibility without bias control

## Abstract

For an opaque finite set of unknown size n, an independent sampling oracle may assign unknown unequal probabilities to its elements. We prove a dichotomy. Under a known fixed upper bound R on the largest-to-smallest probability ratio, one can produce exact independent uniform labels without knowing n or the probabilities. The expected number of oracle draws is O_R(n), with a uniform exponential tail on the n-scale. For every R>1 this order is optimal even if n is supplied: every exact algorithm requires Ω_R(n) worst-case expected draws. Consequently the entire exact simulation characterization of Duvignau (2026) for countable output laws carries over unchanged to bounded-ratio biased sources. Without any control on bias, only size-independent scalar output laws are exactly simulable; even allowing approximation, the optimal worst-case total variation error is precisely the radius of the target family in total variation, achieved to arbitrary accuracy by ignoring the oracle. The results provide a precise answer in two contrasting models to the biased-sampling direction posed in Duvignau's conclusion.

## 1. Primary source and exact model

R. Duvignau, *Sampling from an Unknown Uniform Generator*, arXiv:2612.39867v1 (23 December 2026), https://arxiv.org/abs/2612.39867v1. The source's §2.2, Definition 1 and Theorem 1 (printed pp. 9–10) treat an unknown finite opaque set V of n≥a elements with known lower bound a≥1, and an oracle producing independent uniform elements. The algorithm stores labels, compares labels solely for equality, can output labels it has sampled, and has independent local fair bits. The target family ρ_n of laws on nonnegative integers has uniformly computable point probabilities and simulability means almost-sure termination with exact target law at each size. Theorem 1 says that such a family is simulable iff there is a partial computable nonnegative-integer exponent B(w,k), defined exactly on {(w,k): w≥a, ρ_w(k)>0}, with

ρ_n(k) ≥ n^(−B(w,k)) for n≥max(2,w).                    (1)

The source conclusion §6, printed p29, explicitly leaves the effect of biased sampling over unknown V and whether algorithmic corrections compensate for deviations from uniformity for future research. We preserve this opaque-set model, replace uniform draws by independent draws with unknown positive probabilities p_v, and consider two clearly distinguished parameter classes:

- Bounded relative bias: a known rational R≥1 satisfies max_v p_v / min_v p_v ≤ R, for all admitted oracles.
- Unrestricted bias: every strictly positive probability vector on every finite V of size n≥a is admitted, without known lower bound or ratio restriction.

The oracle is iid with fixed probabilities, not time-dependent, correlated or adversarially adaptive. Fair bits are available. The cost counts oracle draws; local computations are not counted, consistent with the source. In particular an output label is required to have actually been observed, as in the opaque-set model: one cannot directly generate a named unseen element from a known enumeration.

A preliminary literature search (26 December 2026) by source ID, biased opaque finite-set sampling, unknown-support uniformization, Bernoulli factories and inverse-probability rejection located no matching sharp theorem in precisely this oracle model. The inverse-probability rejection principle and Bernoulli race are classical and credited; no claim of novelty for them. Nacu and Peres' analytic Bernoulli factory is used explicitly as a prior theorem (see §2). The search is preliminary, not comprehensive; priority remains unresolved.

## 2. Exact uniformization under known bounded relative bias

Theorem 1. Fix known rational R≥1. For every unknown opaque set V of size n≥1 and iid oracle p with ratio at most R, there is a single almost-surely terminating algorithm that returns an exactly uniform element of V using only draws, equality tests and fair bits. Repetition on fresh randomness gives iid uniform oracle outputs. Its oracle-draw cost T obeys, for constants C_R,c_R>0,

P(T > u n) ≤ C_R exp(−c_R u), u≥0,                    (2)

uniformly in all admitted p,n. In particular E T=O_R(n). At R=1 a single draw suffices.

Proof. Let p_min and p_max be the smallest and largest atom probabilities, and let S=∑_v p_v² be the collision probability of two independent oracle draws. These are unknown quantities, not algorithm inputs. Elementary bounds:

p_min≤S≤p_max; 1/n≤S≤R/n; p_min≥1/(Rn); p_max≤R/n.

For the first, S is a p-weighted average of the p_v. The second lower bound is Cauchy–Schwarz, and the bounds on the extreme atom probabilities follow from p_min≤1/n≤p_max and p_max/p_min≤R.

Propose a fresh y~p. We can generate independent coins of bias p_y by comparing fresh draws with y, and of bias S by comparing pairs of fresh draws with each other. To generate a coin of bias Q_y=S/(S+p_y), repeat this race: with equal fair probability choose the S-coin or the p_y-coin, run it, restart if it fails; when it succeeds, output 1 if the S-coin was used, 0 otherwise. Attempts independent conditional on y; success probability h_y=(S+p_y)/2>0. The bias of the output coin is exactly the ratio Q_y. Each attempt costs at most two oracle draws. All races use fresh oracle draws and fair bits, hence coin outputs are iid conditional on y.

Because p_min≤S≤p_max, the ratio S/p_y lies in [1/R,R]. Thus Q_y lies in the fixed compact interval I=[1/(R+1),R/(R+1)] within (0,1). For R>1 apply the following prior theorem: Ş. Nacu and Y. Peres, *Fast simulation of new coins from old*, Annals of Applied Probability 15 (2005), 93–115, arXiv:math/0309222, Theorem 2 and Remark following Definition 1 (uniformity Proposition 21): a real-analytic f:I→(0,1) on a closed interval in (0,1) admits an exact Bernoulli factory, using iid coins of unknown bias q∈I, whose input-coin count has an exponential tail uniform over q∈I. In this application the function is explicitly rational with known coefficients,

f(q)= q/[2R(1−q)].

For q∈I, f takes values in [1/(2R²),1/2], strictly inside (0,1), and is analytic on a neighborhood of I. Thus the theorem applies with known factory depending only on R. It uses no knowledge of p_y, S or n. Run the factory on the race coins to accept proposal y with probability

f(Q_y)=S/(2R p_y).

When a proposal is rejected, restart with entirely fresh randomness. This is precisely inverse-weight rejection, implemented using only oracle calls despite the unknown weights. For each v∈V the unconditional probability of accepting v in a given attempt is p_v S/(2R p_v)=S/(2R), independent of v. The attempt acceptance probability A=nS/(2R) lies in [1/(2R),1/2], so the attempt count is finite almost surely, and the conditional accepted label has uniform distribution. This proves exactness, including n=1 (where repeated races simply make fair coins). For R=1 take one oracle draw and do not run the factory.

Expected oracle complexity: h_y≥1/(2n), so each input-coin race costs at most 4n draws in expectation, conditional on all preceding information and y. Nacu–Peres gives a uniform finite expected input-coin count M_R. By summing over requested coins (their requests depend only on the past), a proposal attempt has expected cost ≤1+4nM_R. The attempts restart independently; E T is this mean cost divided by A, even if success and cost correlate within an attempt, since whether the current attempt is reached depends only on earlier attempts. Thus E T≤2R(1+4nM_R).

For completeness the stronger tail (2) follows as well. Conditional on y, the number G of trials in a race is geometric on {1,2,...} with parameter h_y. It is independent of the successful coin type: P(G=j, type=1)=(1−h_y)^(j−1) S/2, which factors as P(G=j) Q_y, and similarly for type=0. Hence each race cost is at most 2G, with G independent of its output; all pairs for consecutive races independent conditional on y. For h_y≥1/(2n), G is stochastically dominated by Geo(1/(2n)). For θ>0 sufficiently small, uniformly in n, E exp(2θG/n)≤1+Cθ for an absolute constant C. One elementary justification is the tail P(G/n>u)≤ exp(1/(2n)−u/2)≤e^(1/2)e^(−u/2), obtained from (1−1/(2n))^floor(nu), followed by integration of the exponential moment. By the uniform exponential tail on factory input count N, there is λ_R>0 for which sup_q E exp(λ_R N)<∞. Choose θ sufficiently small that log(1+Cθ)<λ_R/2. Since N is a stopping count based on input-coin outputs and local bits, it is independent of the sequence of G lengths conditional on y (fresh races); the actual draw costs are bounded above by those lengths. Consequently the normalized attempt cost D/n satisfies sup_(n,p,y) E exp(θ D/n)<∞, including the one proposal draw. Reducing θ further, the uniform bound implies sup E[exp(θD/n)−1]→0 as θ→0, for example by convexity e^(θx)−1≤(θ/θ_0)(e^(θ_0x)−1) for 0≤θ≤θ_0. Thus for sufficiently small fixed θ_R,

B=E[exp(θ_R D/n) 1_reject]≤1−A+1/(4R)≤1−1/(4R).

Write C=E[exp(θ_R D/n)1_accept], uniformly bounded. Independent restarts yield E exp(θ_R T/n)=∑_(j≥0) B^j C=C/(1−B), uniformly bounded. Markov proves (2). Fresh repetitions of the entire procedure are independent conditional on the fixed oracle p, and since the output law does not depend on p they give the desired iid uniform source.

## 3. Sharp lower bound for exact uniformization

Theorem 2. For every fixed R>1 there is b_R>0 such that, for every sufficiently large n, any exact uniform-label sampler in the bounded-ratio opaque model has an admitted distribution p of size n with E_p T≥b_R n. The lower bound holds even if the algorithm is given n. More strongly, for such p, P(T>c_R' n)≥c_R'' for positive constants depending only on R.

Proof. Fix a rational r with 1<r≤R (e.g. (1+R)/2). Partition V into light labels L of size l=floor(n/2) and heavy labels H of size h=ceil(n/2). Define p_x=1/(l+rh) on L and p_x=r/(l+rh) on H. This satisfies the promise. The sampler cannot access light/heavy status or label identities beyond equality.

For integer t≥0, let E_L(t) be the event that the sampler halts after at most t oracle draws and outputs a light label; similarly E_H(t). A halting transcript consists of a finite sequence of oracle labels and fair-bit outcomes, with their schedule determined by the algorithm. Its probability is the product of drawn label weights and powers of 1/2; deterministic local choices do not change this. The halting transcripts are countable and prefix-disjoint as events. Arbitrarily many local bits cause no issue, since each terminating transcript is finite.

Take any transcript in E_L(t), outputting x∈L. For every heavy label y∈H not sampled in that transcript, interchange names x and y throughout its sampled-label list and retain all fair bits. The result is a valid halting transcript in E_H(t): all equality tests, computations and stopping decisions have the identical result, with output y. This remains true if the algorithm knows n. The probability multiplier is r^m≥r, where m≥1 is the number of occurrences of x (every output label is observed). There are at least h−t choices of unseen heavy y. Conversely a resulting heavy transcript with output y can have arisen from at most l original transcripts, by swapping its output y with an unseen light x, with preimage determined by x. Therefore summing weighted transcript probabilities over all such pairs and using the inverse multiplicity bound gives

l P(E_H(t)) ≥ r(h−t) P(E_L(t)).                         (3)

This argument uses actual label transcripts for analysis only; the algorithm still uses opaque equality. It remains valid for any countable union of halting transcripts by nonnegative summation.

Exact uniformity means P(output in H)=h/n and P(output in L)=l/n. For t≤h(r−1)/(2r), (3) implies

P(E_L(t)) ≤ (h/n) l/[r(h−t)] ≤ (l/n) 2/(r+1).

Hence
P(T>t) ≥ P(output in L,T>t) ≥ (l/n)(r−1)/(r+1).

For all n≥2, l/n≥1/3. Set t=floor(h(r−1)/(2r)), which is at least (r−1)n/(8r) for sufficiently large n. Multiplying t by the last probability gives e.g.
E T≥[(r−1)²/(24r(r+1))] n.
Integer roundings only affect the finite initial range. This proves the claimed lower bound. Combining with Theorem 1 shows optimal Θ_R(n) worst-case expected cost at each fixed R>1, in sharp contrast to one draw at R=1. The constants are not claimed optimal as a function of R.

An approximate variant follows from the same inequality: if output law is within ε in total variation of uniform, then P(output in H)≤h/n+ε, P(output in L)≥l/n−ε. Substituting these two marginal estimates into (3) gives
P(T>t) ≥ l/n−ε − (h/n+ε)l/[r(h−t)].
For fixed sufficiently small ε depending on r, this still implies Ω_R(n) as above. The exact result requires no such approximation premise.

## 4. Preservation of the complete source characterization

Theorem 3. Fix a known rational R≥1 and known a≥1. Let (ρ_n)_(n≥a) be a family of probability distributions on a countable effectively indexed output alphabet, with uniformly computable point masses. In the bounded-ratio biased opaque model it is exactly simulable if and only if (1) holds with its precise partial-computability clause.

Proof. Necessity: the model contains the uniform oracles for all n, so Duvignau's Theorem 1 applies to any putative simulator and yields (1). Sufficiency: if (1) holds, the same source theorem supplies a single uniform-oracle simulator. Substitute Theorem 1's uniformizer for each original oracle call, using fresh draws and bits and retaining output labels for equality just as in the source. Since every uniformizer invocation returns an iid uniform label and terminates almost surely, the simulated oracle has exactly the joint law required by the original simulator. The latter halts almost surely after a finite number of calls; a countable union of zero-probability nontermination events shows composed termination almost surely. The output law is unchanged. This proves the exact iff, including countably infinite support. The statement extends any source algorithm with labeled outputs as well: any such uniform-oracle construction works after replacement. If its number of uniform calls has finite mean M(n), expected underlying oracle calls are O_R(n M(n)), by conditionally fresh invocations. No claim is made about optimal costs for those composed target laws.

## 5. Unrestricted positive bias: exact and approximate impossibility

Theorem 4. Suppose the class contains every strictly positive probability vector on every finite unknown support of size n≥a. Any almost-surely terminating algorithm that outputs a specified scalar law ρ_n depending solely on n, uniformly over the admitted oracle probabilities, can do so exactly only if all ρ_n are identical for n≥a. Conversely every constant law with computable point masses is simulable by ignoring the oracle.

In fact an exact minimax formula holds for approximating an arbitrary scalar target family (ρ_n) on the same countable effective alphabet. For an algorithm A terminating almost surely for every admitted source, let
err(A)=sup_(V,p) TV(Law(A(V,p)),ρ_|V|).
Then
inf_A err(A)= inf_ν sup_(n≥a) TV(ν,ρ_n),                  (4)
where ν ranges over all probability distributions on the target alphabet. The equality concerns infima (no claim of minimizer existence/computability). Consequently arbitrary biased draws cannot improve worst-case accuracy over constant randomized output, even allowing unbounded random running time.

Proof. Fix a support W with |W|=a, choose any full-support probability p on W, and let ν be the algorithm output law there. For any n>a extend W by n−a fresh labels, and let p^ε put mass 1−ε on W with conditional distribution p and mass ε on new labels with uniform conditional distribution there. Each p^ε is admissible for every 0<ε<1. Couple the oracle draws on W and on extended support by a sequence of iid mixture indicators: on old-label indicators draw the corresponding old source values, on new-label indicators output independent new labels. Use identical fair bits in the algorithm runs. Fix t. The probability of any new label among the first t draws is at most tε. If the W algorithm halts in at most t draws and none of those first t draws on extended support is new, the runs have identical transcripts up to termination and output the same scalar. Let T_W be the number of draws on W; coupling gives
TV(Law(A(V,p^ε)),ν)≤ P(T_W>t)+tε.
As T_W finite almost surely, first choose t large and then ε small. The left side tends to zero as ε↓0 for each n≥a. If exact simulation holds, ν=ρ_a and Law(A(V,p^ε))=ρ_n for every ε, hence ρ_n=ρ_a. Conversely a constant computable law can be produced with local fair bits (ordinary exact simulation using uniformly computable point masses, as recalled in Duvignau's introduction).

For an arbitrary approximate algorithm, its supremum error is at least TV(ν,ρ_n) by this limiting argument, for each n≥a. Thus err(A)≥sup_n TV(ν,ρ_n)≥the right side of (4). For the reverse inequality, finite rational distributions are dense in total variation in the probability space on a countable effective alphabet. For any δ>0 choose ν within δ of attaining the infimum and approximate it by a finite rational distribution ν' within δ in TV; sample ν' using fair bits only (ordinary finite rational categorical randomization). Its worst-case error ≤inf_ν sup_n TV(ν,ρ_n)+2δ. Let δ→0. This proves (4) without choosing a noncomputable center.

An opaque label-output analogue: suppose the goal is an exactly uniform j-element subset of the support, with fixed 1≤j≤a, and output labels must have been observed. On the smaller support W, all outputs are subsets of W. Under the same coupling on extended size n, the algorithm's law gives probability tending to 1 to outputs contained in W. In contrast uniform j-element subsets of V have probability binom(a,j)/binom(n,j) to lie in W. Thus the worst error at each n≥a is at least 1−binom(a,j)/binom(n,j), and over unbounded n is exactly 1 (the universal upper bound for TV). Consequently no exact uniform label sampler exists without bias control, and no nontrivial uniform worst-case approximation is possible there.

## 6. Scope and references

The four theorems form a quantitative two-regime answer to the source's biased-sampling direction. Intermediate unknown-n classes such as ratio bounds growing with n, or dependent/adaptive oracle draws, are not addressed. BFT oracle behavior needs additional precise probabilistic assumptions before applying these results. The all-R bounded-ratio theorem uses independent oracle draws and local fair bits; no efficiency claim is made for local Bernoulli factory computation or the growth of constants in R. The lower bound is for label output, not for all scalar target laws. The minimax result only assumes almost-sure termination; unbounded expected running time cannot avoid it.

References:
- R. Duvignau, arXiv:2612.39867v1 (2026), §2.2, Theorem 1; §6 biased source direction.
- Ş. Nacu, Y. Peres, *Fast simulation of new coins from old*, Ann. Appl. Probab. 15(1A) (2005), 93–115, arXiv:math/0309222, Theorem 2 and Proposition 21. DOI 10.1214/105051604000000549.
- M.S. Keane, G.L. O'Brien, *A Bernoulli factory*, ACM Trans. Modeling and Computer Simulation 4(2) (1994), 213–219, foundational general simulation theory.
- Classical rejection sampling and Bernoulli race constructions, used with unknown collision/reference probabilities; no new claim for these established tools.

The mathematical arguments have received independent internal review. No external peer review or formal proof-assistant verification is claimed. Priority remains provisional pending broader literature review.
