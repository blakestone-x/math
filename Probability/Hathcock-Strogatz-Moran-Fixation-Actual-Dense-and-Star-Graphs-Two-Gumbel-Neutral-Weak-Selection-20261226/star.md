# Exact finite-fitness two-Gumbel fixation law on the Moran star, including deleterious mutants

Candidate rigorous answer to the star-network prediction of David Hathcock and Steven H. Strogatz, *Fitness dependence of the fixation-time distribution for evolutionary dynamics on graphs*, Phys. Rev. E 100, 012408 (2019), DOI 10.1103/PhysRevE.100.012408, arXiv:1812.05652v3 §VI.B.2 p12 (journal p11). They use a birth-death approximation and predict weighted standardized Gumbels G+r²G'. Here we prove the actual two-coordinate Moran process law for every fixed nonneutral fitness r>0, r≠1, with explicit centering, all moments, and either starting location. The deleterious regime is handled by an exact positive harmonic measure change, not a small conditioning-probability estimate. This is separate from the dense quasi-regular theorem for beneficial mutants; the star is highly irregular. No claim about neutral fitness or general amplifier graphs.

Prior, provisional: the finite-star Markov state and fixation probabilities/means are classical (Broom–Hadjichrysanthou–Rychtář 2010/2011 star-graph work, and references 15,19 of Hathcock–Strogatz). The Θ(N² log N) expected fixation order at fixed r>1 is already known (Tkadlec–Pavlogiannis–Chatterjee–Nowak, *Population structure determines the tradeoff between fixation probability and fixation time*, Commun Biol 2,138 (2019), as cited by Kopfová–Tkadlec, *Colonization times in Moran process on graphs*, PLoS Comput Biol21 e1012868 (2025)). Ottino-Löffler et al., *Evolutionary dynamics of incubation periods*, eLife6:e30212 (2017), and *Takeover times for a simple model of network infection*, Phys Rev E96 012313 (2017), give the infinite-fitness star Gumbel law, explicitly distinct from fixed finite nonneutral r. Monk–van Schaik 2021, *Martingales and the characteristic functions of absorption time on bipartite graphs*, R Soc Open Sci8:210657, derives exact characteristic functions for a proxy (number of mutant-count-changing jumps, not all attempts). Their later arbitrary-dimensional martingale work also treats such proxies. Hathcock's later 2022 extinction-time universality concerns one-dimensional birth–death chains. Current live default-branch repository source ID and exact star-title/author searches both before and immediately before freezing returned zero; conventional and WRS/Hexagon/aiXiv/LTS indexed title/source searches found no matching actual finite-fitness star two-Gumbel law with all attempted updates and exact centering. No exhaustive full archive or first-priority claim. No human review.

## 1. Statement

On a star with n leaves and one center, let N=n+1. One Moran birth–death update selects an individual weighted by fitness r if mutant or 1 if resident, and replaces its uniformly random neighbor with a copy. Start at one mutant either at a leaf or at the center. Let T_n count all attempts (including unchanged outcomes) until all mutants or all residents. Condition on fixation (all mutants), which can be exponentially rare for deleterious fitness.

For fixed r>0, r≠1, define
D=|r²−1|,  c=1−min(r²,r^-2)>0,   K=(1+r²)/D.

Then, conditional on fixation,
T_n/N² − K log n  ⇒ (G_1+r² G_2)/D + K log c − (r−1)²/D,             (1)
where G_1,G_2 are independent standard Gumbels, CDF exp(−e^{-x}). Every fixed positive integer moment of the centered variable converges, as do all its absolute moments of positive real order. The law and constants are identical for initial leaf, initial center or any mixture of them.

In particular,
E[T_n|fix]/N² = K(log n+log c+γ_E)−(r−1)²/D+o(1),
Var(T_n|fix)/N⁴ → π²(1+r⁴)/(6D²),
with γ_E Euler's constant. Centering/scaling by actual conditional mean and standard deviation gives the precise source weighted convolution of independent standardized Gumbels (G_std,1+r² G_std,2)/sqrt(1+r⁴). This answers the prediction for the actual star and all fixed nonneutral fitnesses. We do not take a joint limit r→0,1,∞. For r>1 the fixation probability from a leaf tends to 1−1/r², whereas from the center is asymptotically r(1−1/r²)/n; these known amplification facts are also recovered, not claimed new.

## 2. Exact leaf-change kernel

Poissonize updates by an independent clock of rate N². The mutant set is summarized exactly by (k,j), k mutant leaves and j∈{0,1} mutant-center indicator. Set H_j=N+(r−1)(k+j), the total fitness. While 1≤k≤n−1, the only changes are:

from center state 0:
- center switches to 1 at rate a=N² r k/H_0;
- mutant leaf becomes resident at rate b=N² k/(n H_0), giving new (k−1,0).

from center state 1:
- center switches to 0 at rate d=N²(n−k)/H_1;
- resident leaf becomes mutant at rate e=N² r(n−k)/(nH_1), giving new (k+1,1).

Unchanged updates have no effect on these rates. Thus the probabilities that a departure from the given center-state is a leaf-change rather than a center flip are
α=b/(a+b)=1/(rn+1),  β=e/(d+e)=r/(n+r),
independent of k. Put q=α+β−αβ=(r+1/r)/n+O(n^-2). Starting at either center-state j, alternate the center until first leaf change. Each full two-state excursion with no leaf changes has probability (1−α)(1−β)=1−q. The number M of such full excursions before the terminal one has geometric-failure law P(M=m)=(1−q)^m q for m≥0, independent of the direction of the terminal change. The conditional upward probabilities starting at 0 and 1 are respectively
p_0=(1−α)β/q,     p_1=β/q.
Indeed a terminal excursion from 0 has first possible down chance α and then up chance (1−α)β; from 1 it has first up chance β then down chance (1−β)α.

Let A=a+b and B=d+e. Conditional on the sequence of terminal/center decisions, the waiting times spent in each state are independent exponentials at rates A or B, since the direction of a competing exponential jump is independent of holding time. Each full excursion has independent sum of one Exp(A) and one Exp(B), with mean μ_k=1/A+1/B and variance at most μ_k². The terminal excursion has one or both such waits depending on j and terminal direction, independent of M and previous waits, mean at most μ_k and every integer moment at most a constant times μ_k^m.

Observe that at a leaf-count hit of 0 from above the center is 0, and at a hit of n it is 1, so these are exactly the two fully absorbed states. The internal leaf-change chain transitions (k,j)→(k+1,1) with probability p_j and (k−1,0) otherwise, and retains the actual holding durations just derived. It is important that this is not asserted to be a one-dimensional Markov count with exponential holding times.

## 3. Exact harmonic tilt for the deleterious case

For uniform treatment define
θ=(1−p_0)/p_1=α/β=(n+r)/[r(rn+1)],
u=(1−β)/(1−α).
This follows equivalently from 1−p_1=(1−β)α/q. The simple useful identities are p_0 u θ=1−p_1 and p_1 θ=1−p_0.

On the embedded leaf chain define g_0(k)=θ^k, g_1(k)=u θ^k. Direct substitution from the two useful identities shows that g is harmonic at all interior k:
p_0 g_1(k+1)+(1−p_0)g_0(k−1)=g_0(k),
p_1 g_1(k+1)+(1−p_1)g_0(k−1)=g_1(k).
Its values at all-resident and all-mutant boundaries are respectively 1 and uθ^n. Thus the exact fixation probability from interior (k,j) is (g_j(k)−1)/(u θ^n−1) when r≠1; this follows by stopping the bounded harmonic function on the finite chain. The denominator is nonzero: for r>1 both θ,u<1, for r<1 both exceed one. Absorption is a.s., since all interior up/down probabilities are strictly positive and finitely many states exist.

For r>1 use the unmodified leaf chain. For r<1 replace its jump probabilities by the positive harmonic transform P^g(s,s')=P(s,s')g(s')/g(s). The normalization follows by harmonicity. The upward probabilities in this transformed chain are exactly 1−p_1 from center0 and 1−p_0 from center1. Indeed p_0g_1(k+1)/g_0(k)=p_0uθ and p_1g_1(k+1)/g_1(k)=p_1θ. We retain the original conditional holding-time law at each leaf change given the initial state and terminal direction. Multiplying a joint path law of successive states and waits by these factors telescopes to g(final)/g(initial), constant over every finite fixation-ending trajectory. As a result, the conditioned-on-fixation law of the entire sequence of states and durations is *identical* in the original chain and its tilted version. The same applies to any fixed interior starting state. This transform does not approximate the original extremely rare event.

Write p_j^* for the resulting probabilities, unmodified when r>1. Then uniformly in k,j,
p_j^*= max(1,r²)/(1+r²)+O(1/n) >1/2+η_r
for all large n, where η_r>0. The proof of all subsequent approximation bounds uses this positive-bias chain (with possibly modified direction probability but original conditional holding laws), on which fixation probability from k=1 is bounded below: the supermartingale gambler-ruin bound for a fixed upward bias p>1/2 gives ≥1−(1-p)/p. Conditioned successful durations then transfer exactly to the original model in both fitness regimes by the previous identity.

## 4. Coupling the nonexponential durations to exponential durations

For each interior k,j, direction and M are independent as above. Sample terminal direction according to p_j^*, and an independent X∼Exp(1). Couple
M=floor(X/[-log(1−q)])
so M has the required geometric-failure law. Sample the independent full-excursion holding sums conditional on this M and the terminal holding durations conditional on j and direction. By variance of independent full sums,
E |sum of full waits−M μ_k|≤ μ_k sqrt(E M)≤ μ_k/√q.
The terminal waits cost at most μ_k in mean. Also |M μ_k−X μ_k/q| has expectation O(μ_k), because floor error≤1 and |1/[-log(1−q)]−1/q|=O(1) at q→0. Hence total error in mean between this actual holding time and X μ_k/q is at most C μ_k/√q. The latter new holding time is an exponential of mean μ_k/q independent of terminal direction. Couple independently at successive leaf changes, with both processes taking the identical embedded leaf-change path.

We justify summability over all leaves visited. Uniformly in 1≤k<n, since N≈n and r fixed,
μ_k/q = Θ(1/min(k,n−k)).
Indeed 1/A=H_0/[N² k(r+1/n)] and 1/B=H_1/[N² (n−k)(1+r/n)], while q∼const/n. Thus the per-visit mean absolute error is at most C/[√n min(k,n−k)]. With uniformly upward probability>1/2, the expected number of visits to each k is bounded by a constant uniformly in initial state. To see this, fix p>1/2 below all upward probabilities and ρ=(1−p)/p<1. After an upward jump from k, the probability ever to return to k before absorption at n is ≤ρ by the stopped nonnegative supermartingale ρ^{K_i−k}. Each visit has conditional probability≥p(1−ρ) of being last. Consequently, summing the mean errors over successive visits and levels,
E |τ_orig^*−τ_sur|≤ C log(n+1)/√n.                            (2)
Here τ_orig^* denotes total duration in the positive-bias chain, and τ_sur in the exponential-holding version; both have the same success event.

Both have uniformly in initial states uncentered m-th moments O(log^m(n+1)), for every fixed m. For the exponential surrogate (Markov chain on k,j) this follows from the same visit count bound and conditional mean waiting ≤C/min(k,n−k), giving mean O(log n) uniformly; restart at multiples of twice this bound yields geometric tail. For the original modified-duration chain a similar restart must be at leaf-visit boundaries, since a positive harmonic tilted chain is a semi-Markov construction. The following direct argument avoids any memorylessness assertion for its residual wait at deterministic time. Let H_v denote duration of visit v to level k, conditional on all previsit history. The geometric count and the moments of independent full/terminal waits imply
E H_v^m ≤ C_m (μ_k/q)^m ≤ C_m/min(k,n−k)^m
uniformly, including conditional on terminal direction, since M independent of direction. For example for M full waits, Minkowski gives L^m norm≤C_m M μ_k, and E M^m=O(q^-m); terminal contribution uniformly ≤C_m μ_k. Let L_k be number of visits to k. For the i-th visit define H_{k,i}=0 if that visit is absent. Its conditional m-th moment upon arrival is bounded as above independently of past, and P(L_k≥i)≤(1−η)^{i−1}. Therefore
||sum_i H_{k,i}||_m ≤ Σ_i ||H_{k,i}||_m ≤ C_m/min(k,n−k) Σ_i (1−η)^{(i−1)/m} ≤ C'_m/min(k,n−k).
Summing over k by Minkowski gives the claimed log-moment bound. This works for all real m≥1 as well by raising to a larger integer. Applying interpolation between (2) and a sufficiently high uncentered moment shows that τ_orig^*−τ_sur tends to zero in each fixed L^m. Since the common successful event in the positive-bias chain has probability bounded below, these statements hold also conditionally on fixation.

## 5. A one-dimensional reference chain with uniform rate envelopes

The surrogate count has exponential waiting mean μ_k/q and upward probability p_j^*. It is a Markov process on k,j, but count only is not Markov. Define s=max(1,r²), t=min(1,r²), D=s−t and λ=r−1. Set
b(k)= s k(n−k)/[n(1+λ k/n)²],    d(k)= t k(n−k)/[n(1+λ k/n)²].
Its reference ratio s/t>1. Direct estimates from §2, uniform in interior k, give
μ_k=(1+O(1/n)) (1+λ k/n)²/[r k(n−k)],
q=(r+1/r)/n+O(1/n²).
Consequently q/μ_k=(1+O(1/n))(1+r²) k(n−k)/[n(1+λ k/n)²]. Together with p_j^* this shows that both actual surrogate birth/death rates are within multiplicative 1±C_r/n of b(k),d(k), uniformly in k,j.

Take lower Markov count envelope rates ((1−ε)b,(1+ε)d), upper ((1+ε)b,(1−ε)d), ε=C_r/n. Couple the ordered triple starting at the same k (at this stage k=1), sharing nested births/deaths whenever counts coincide, and using independent residual events where they differ. Single unit jumps cannot cross unequal ordered counts. Updating center indicator after each surrogate jump maintains exactly its own law. Include absorbing endpoints. Thus E_L⊂E_sur⊂E_U for fixation events; on E_L, the upper hitting time≤surrogate hitting time≤lower. Both envelopes are Markov chains with b/d ratio (s/t)(1±ε)/(1∓ε), uniformly positive upward bias and one-dimensional gambler's ruin formula. Their success probabilities at k=1 differ by O(1/n)+O(ρ^n), for some ρ<1. This already suffices to transfer a common conditional limit and all centered moments: mismatch events have small probability and the same geometric-visit log-moment bounds; on common fixation, centered times bracketed and higher centered moments provide uniform integrability. Explicitly Cauchy–Schwarz bounds exceptional m-th absolute centered moment by O(log^m n/√n).

It remains to compute the reference chain and envelope limits. Analyze in common form
b(k)=s_n k(n−k)/[n(1+λk/n)²], d(k)=t_n k(n−k)/[n(1+λ k/n)²],
where s_n=s+O(1/n), t_n=t+O(1/n), s_n>t_n>0 and λ fixed. Both envelopes and central reference have this form. Denote D_n=s_n−t_n. The constant s,t here are *not* the original particle fitnesses; they arise from center alternation and harmonic tilt.

## 6. Reference chain full law and moment convergence

Take a_n=floor(n^{1/4}), written a below. All reference chains have uniformly bounded uncentered moments O(log^m n) by the same visit/hold bound. Split conditional successful trajectory at first hits of a and n−a.

**Early.** At k≤a, both rates equal s_n k and t_n k times common factor (1−k/n)/(1+λ k/n)²=1+O(a/n). Couple exact embedded walk and exponentials up to hit a or0 to linear supercritical branching. Its growth rate D_n>0 and conditional surviving martingale limit W* is Exp(c_n) with c_n=1−t_n/s_n. This standard BD fact can be seen by solving generating function ∂F=s_n F²−(s_n+t_n)F+t_n with F(0,z)=z and putting z=exp(−v e^{-D_n t}), giving limiting Laplace transform t_n/s_n+c_n²/(c_n+v). The martingale is L² bounded (birth/death rates in positive compact sets separated by gap), and after hitting a, W=e^{-D_n τ}Σ_{i≤a}W_i, future iid with mean1 and uniformly bounded variance. Extinction after hit has probability (t_n/s_n)^a. Thus conditional on hitting a (identically on early stage conditional eventual fixation),
D_n τ_early−log a⇒G_1+log c,
where c=1−t/s. All centered moments converge: Doob's maximal inequality gives P(τ_hit≤u,hit)≤e^{D_n u}/a; the alive-at-u linear branching law is geometric with parameter D_n/(s_n e^{D_n u}−t_n), giving P(τ_hit>u,hit)≤C a e^{-D_n u}. These exponential centered tails imply all moment UI and O(log^m a) uncentered moments. The O(a/n) clock distortion is negligible in every L^m.

**Middle.** For x∈(0,1), put
g_n(x)=[log x−r² log(1−x)−λ²x]/D_n.
Indeed g_n'(x)=(1+λx)²/[D_n x(1−x)] because 1+(r²−1−λ²)x+λ²x²=(1+λx)². The reference generator applied to g_n(K/n) has first-order drift exactly one. Stop starting at a when hitting n−a or floor(a/2). On this range and adjacent positions, |g_n'|≤C/min(x,1−x), |g_n''|≤C/min(x,1−x)^2. Taylor remainders multiplied by b+d=O(min(k,n−k)) thus give |L g_n−1|≤C/a and bracket density Γ g_n≤C/a. The stopped duration σ has moments O(log^m n); martingale variance E M_σ²≤C Eσ/a. Lower exit probability exponentially small in a by gambler's ruin. On upper exit the potential increment is
[(1+r²)log((n−a)/a)−λ²(1−2a/n)]/D_n.
Dynkin's identity gives actual duration equal to this increment plus L² error O(sqrt(log n/a)+log n/a), and interpolation with the higher polylog moment bounds gives o(1) in every fixed centered-moment L^m. On the rare lower exit, the full subsequent time to n−a on fixation is bounded by full absorption time; its log moments and exponentially small probability remove this exceptional contribution. Conditioning on success from a affects none of these vanishing estimates. Thus the deterministic middle increment is
[(1+r²)log(n/a)−λ²]/D_n + o_{L^m}(1).

**Final.** For j=n−k≤2a, the remaining-resident chain has birth t_n j/r² and death s_n j/r² times factor r²(1−j/n)/(1+λ(1−j/n))²=1+O(a/n). Up to hitting 2a or zero, couple to linear subcritical BD branching from a individuals. Its extinction-rate gap is D_n/r². Its one-lineage survival probability at time u is
c_n exp(−D_n u/r²)/[1−(t_n/s_n) exp(−D_n u/r²)].
The maximum of a iid such lineage lifetimes therefore has centered limit G_2+log c when multiplied by D_n/r² and subtracting log a. Upper centered tails ≤C e^{-x}, lower centered tails ≤exp(−c_0 e^{x}) (x≥0 and time nonnegative) from the displayed survival probability, give all centered moments. Clock distortion O(a/n) is negligible. The event of reaching 2a first has probability ≤(t_n/s_n)^a, and full absorption/time moments handle its negligible contribution on fixation.
Under reference conditional fixation the count is a Doob Markov chain, and first hits of a, n−a are deterministic states. The strong Markov property gives independence of the early and final times (indeed all three stage times) under this conditioning. Adding the two independent Gumbels and middle increment, cancel log a and replace D_n,s_n,t_n by their limits: D_n−D=O(1/n) makes the log n centering error o(1). Obtain exactly (1) for these reference chains, including all moments. Note c=1−t/s equals the definition in §1.

## 7. Return to actual star and discrete time, including initial center

Section 5 transfers reference law to surrogate with all centered moments, then §4 transfers to the true positive-bias chain. For r<1 the exact telescoping identity §3 transfers the whole conditional successful time law to the original actual process with no division by its exponentially small success probability. This proves (1) for initial state (1,0) and also for (1,1), since p_j^* comparison and all initial state bounds in the approximation were uniform over both initial center states.

For an initial mutant at center, state (0,1), the next change is death of the mutant center or the first mutant leaf, with probability β=r/(n+r) for the first leaf. Its actual waiting rate is B=d+e=Θ(N²), independent of direction. Fixation requires the first leaf birth, after which the state is (1,1). The exponential initial wait remains independent of subsequent trajectory and has each fixed moment norm O(N^-2) even under success conditioning; memorylessness and independent jump type justify this even at deleterious r. Thus same law and moments hold. The initial leaf probability of fixation for r>1 follows from finite harmonic formula in §3 or envelope success probabilities. Initial center success is β times the probability from (1,1), yielding the claimed known asymptotic.

Finally the Poissonized absorption time τ for the original actual process conditional on T_n and on fixation is a sum of T_n independent Exp(1)/N², since inter-attempt waits independent of all discrete update outcomes and the success event. By conditional Jensen, E[(T_n/N²)^m |fix]≤E[τ^m|fix]=O(log^m n) for m≥1; the latter bound was proven after time and state transfers, including the conditional rare case. Thus variance gives E[(τ−T_n/N²)²|fix]=E[T_n|fix]/N⁴=O(log n/N²). For higher even moments the independent centered exponential sum bound E|Σ_{i≤T_n}(E_i−1)|^{2m}≤C_m(T_n^m+T_n) follows by expansion and disappearance of singleton indices; conditional expectations are therefore O(log^m n/N^{2m}) after scaling. The de-Poissonization error tends to zero in every conditional L^m, without dividing by any small fixation probability. This establishes (1) for all attempted discrete updates, and moment/standardization assertions follow.

## 8. Distinction from prior and open scope

The weight r² is the original authors' prediction, not invented here, and star amplification, exact finite probabilities, and leading mean order are already known. This result supplies an actual complete finite-fitness asymptotic distribution, explicit O(N²) centering correction and all centered moments, rather than a heuristic effective chain, count-changing-jump proxy, or infinite-fitness process. The geometric fast center excursion and positive harmonic rare-event tilt are the central proof mechanisms. The original source leaves superstars and general amplifier skew open; they are not resolved here. Neutral r=1, varying-fitness windows and limits r→0 or∞ need separate arguments. Candidate pending independent mathematical and priority reviews.
