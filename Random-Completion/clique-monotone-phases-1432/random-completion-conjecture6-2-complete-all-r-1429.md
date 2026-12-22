# Complete proof candidate: Zhao–Wang–Zhou Conjecture 6.2, all clique orders
Dec 22 14:29 UTC. This is a complete proof candidate for every r≥3 and p∈(0,1), not merely large r. It supersedes the analytic asymptotic phase theorem 1423. Key ideas: tagged block sizes for log-concave Gibbs occupancy, strict monotone likelihood ratios in p and s, and Schoenberg variation diminution in a shifted falling-factorial basis. Independent cold audit requested. Primary prior gate: Zhao–Wang–Zhou arXiv:2612.25514v1 §6 Conjecture6.2 explicitly open; no matching proof in Dec22 searches by paper title/conjecture/phase ordering. Classical total positivity, convolution and partition techniques are credited, novelty provisional.

## 1. Statement
Use primary notation: r≥3, r iid uniform choices of s boxes, M total unordered same-box pairs, ψ_{r,s}(p)=E[p^M 1_{M≥1}], integer s≥r−1, p∈(0,1). Put a=r−1 and b=s_r^(0), the unique near-zero optimizer from primary Proposition5.14. Then there are probabilities τ_{b+1}=0<τ_b<...<τ_{a+1}<τ_a=1, with each phase τ_{s+1}<p<τ_s uniquely optimizer s, and at each interior τ_s precisely the pair {s,s−1} optimizes. If a=b, unique optimizer a throughout. This is exactly Conjecture6.2, no asymptotic cutoff.

## 2. Tagged Gibbs block lemma
For n≥0, k≥0, and t∈(0,1], write
W_{n,k}(t)=Σ_{π partition of [n] into k blocks} t^{M(π)}, M(π)=Σ_{B∈π}binom(|B|,2).
W_{0,0}=1 and W_{n,0}=0 for n>0. For n≥k≥1 the sum is strictly positive. Put
B_t(z)=Σ_{j≥1} t^{binom(j,2)}z^j/j!,
so W_{n,k}=(n!/k!) [z^n] B_t(z)^k.
Under the Gibbs law on partitions of [r] into k blocks proportional to t^{M(π)}, let X_k be the size of the block containing label 1. We claim X_{k+1} is stochastically strictly smaller than X_k for every 1≤k<r.

Indeed for k=1, X_1=r deterministic; all other k have every block size≤r−1. For 2≤k<r, the unnormalized probabilities of X_k=j are
binom(r−1,j−1)t^{binom(j,2)} W_{r-j,k−1}(t), 1≤j≤r−k+1.
The analogous probability for X_{k+1} replaces W_{r-j,k−1} by W_{r-j,k}.
The coefficient sequence d_i=t^{binom(i,2)}/i! for i≥1, zero otherwise, is log-concave with contiguous positive support: d_{i+1}/d_i=t^i/(i+1) strictly decreasing. Convolution preserves log-concavity of nonnegative contiguous-support sequences. For completeness, such a sequence has totally nonnegative Toeplitz minors of order2 (compare successive ratios on its support; outside support the corresponding entries are zero in a contiguous direction). Products of upper/lower triangular Toeplitz matrices preserve these minors by Cauchy–Binet on finite truncations, and matrix product is sequence convolution. Thus V_n=[z^n]B_t^{k−1} log-concave, positive exactly for n≥k−1.
For n≥k−1 the function
[z^n]B_t^k/[z^n]B_t^{k−1}=Σ_{i≥1} d_i V_{n−i}/V_n
is nondecreasing in n, because each ratio V_{n−i}/V_n is nondecreasing for fixed i (products of successive reciprocal ratios by log-concavity, with value zero before numerator support). Only finitely many terms at each n, so the sum is nondecreasing. The factor (n!/k!)/(n!/(k−1)!)=1/k is constant. Hence W_{n,k}/W_{n,k−1} nondecreasing in n.

Consequently ratio of normalized probabilities of X_{k+1}=j to X_k=j is nonincreasing in j on the entire old support (zero at its largest j). This monotone likelihood ratio implies stochastic decrease: under old distribution, ratio R(j) nonincreasing and E R=1; for any increasing function f, Cov(f,R)≤0 by the independent-pair identity. For strictly increasing f(j)=j the covariance is strictly negative because old positive probability at j=r−k+1 where R=0 and positive probability at some j with R>0. Thus E X_{k+1}<E X_k. This suffices for the following strict mean statement.

By exchangeability, E_t M=(r/2)(E X_k−1), since Σ_{v=1}^r (|block(v)|−1)=2M. Therefore
t∂_t log W_{r,k}(t)=E_{t,k}M
strictly decreases with k on k=1,...,r for each t∈(0,1]. This is an exact statement for every r; no coupling of entire partitions is required.

Two consequences:
(a) b_k(p):=W_{r,k}(p)/W_{r,k}(1)=E[p^M | k blocks under uniform partition] strictly increases in k for 1≤k≤r−1, by integrating the log derivative from p to1 where all b_k(1)=1. (The same holds including k=r if its coefficient is not zeroed.) For the gain define b_r(p)=0 because singleton partition contributes no gain. So b_k sequence rises strictly up to k=r−1 then drops to0.
(b) For 0<p1<p2<1, the ratios W_{r,k}(p2)/W_{r,k}(p1) strictly decrease with k for k=1,...,r−1, by integrating the same derivative from p1 to p2.

## 3. Strict ordered pair comparisons
Extend ψ to all real s≥r−1 by the partition formula
ψ_{r,s}(p)=Σ_{k=1}^{r−1} W_{r,k}(p) K_s(k), K_s(k)=(s)_k/s^r.
This is positive and real analytic on s>0 on its specified domain; all K_s(k)>0 for k≤r−1, and ψ→0 as s→∞ because highest k=r−1. On integer s it is the original gain: partition π of k blocks can be assigned injectively to boxes in (s)_k ways.

For s2>s1≥r−1, the ratio T_k=K_{s2}(k)/K_{s1}(k) strictly increases with k, because its successive factor is (s2−k)/(s1−k)>1 for k≤r−2. Fix p2>p1. The ratio R_k=W_{r,k}(p2)/W_{r,k}(p1) strictly decreases with k by §2(b). Give k probability proportional to W_{r,k}(p1)K_{s1}(k), positive for every k≤r−1. Then
ψ_{r,s2}(p2)/ψ_{r,s2}(p1) = E[R T]/E[T] < E[R] = ψ_{r,s1}(p2)/ψ_{r,s1}(p1)
by strict negative covariance (at least two k values because r≥3). Thus multiplicative advantage of smaller s strictly increases with p. In particular every tie of any two s values is unique if it exists, and strictly switches toward smaller s as p increases; if they are tied at p*, strictly favor larger s for p<p* and smaller s for p>p*. Also no larger s can be optimal at a later p than a strictly smaller earlier optimum.

## 4. Continuous quasiconcavity from variation diminution
Fix p∈(0,1). Let S(r,k)=W_{r,k}(1) be ordinary Stirling number of second kind. For real s≥r−1, polynomial identity Σ_{k=1}^r S(r,k)(s)_k=s^r gives
s^{r−1}(ψ_{r,s}(p)−θ)=Σ_{k=1}^r S(r,k)(b_k(p)−θ) P_{k−1}(x),
x=s−r+1≥0,
P_j(x)=∏_{i=1}^j(x+c_i), c_i=r−1−i≥0 (P_0=1).
Here θ>0 arbitrary; b_r=0 as above. From §2(a), the coefficient vector in this Newton basis has at most two sign changes after removing zero coefficients: negative then positive then negative (either initial run can be absent). We prove the ordinary monomial coefficient vector also has at most two sign changes.

Let C_{h,j}=[x^h]P_j(x), h,j=0,...,r−1. This coefficient matrix is totally nonnegative. Explicit planar network: source S_j=(j,0), sink T_h=(0,h); edges (i,y)→(i−1,y) weight c_i and (i,y)→(i−1,y+1) weight1. Restrict to vertices 0≤i,y≤r−1; sources and sinks at boundary, all weights nonnegative including c_{r−1}=0. Each source-to-sink path chooses h upsteps and remaining stays, weight sum equals C_{h,j}. For ordered sources j<j' and sinks h<h', any crossed assignment of S_j to T_{h'} and S_{j'} to T_h must have an intersecting vertex: at column i=j the first path starts at height0, while second path's height≥0; at i=0 first ends strictly above second; at each step difference changes by at most1. Thus nonintersecting families are order-preserving. The Lindström–Gessel–Viennot determinant cancellation (pair intersecting path families by swapping suffixes at first intersection) yields every ordered minor a sum of nonnegative weights of order-preserving vertex-disjoint families, proving total nonnegativity. This holds also degenerate zero weights and source/sink (0,0), with zero-length path.

By the classical Schoenberg variation-diminishing theorem, multiplying a real vector by a totally nonnegative matrix does not increase its number of strict sign changes after deleting zero entries. Primary citation: I. J. Schoenberg, *On variation-diminishing integral operators of the convolution type*, Proc. Natl. Acad. Sci. USA 34 (1948), 164–169, first paragraph https://pmc.ncbi.nlm.nih.gov/articles/PMC1062943/pdf/pnas01537-0036.pdf explicitly states the needed finite-matrix theorem. Applying to C proves the ordinary coefficient assertion. Descartes' rule of signs now gives at most two strictly positive roots (counted with multiplicity) of the above nonzero polynomial for every θ>0. It is nonzero because ψ→0 and θ>0.

Suppose ψ has a strict valley, i.e. there exist r−1≤s_1<s_2<s_3 with ψ(s_2)<min(ψ(s_1),ψ(s_3)). Choose θ strictly between these values (θ>0), then choose s_4>s_3 sufficiently large that ψ(s_4)<θ. Signs of ψ−θ at the four points alternate +,−,+,−. Intermediate value theorem gives three distinct roots, all with x>0 even if s_1=r−1, contradiction. Thus ψ is quasiconcave (every superlevel set interval). Since ψ>0, continuous, tends to0 at infinity, it attains a global maximum. If two distinct continuous maximizers existed, quasiconcavity would make ψ constant on the intervening interval; real analyticity would make it constant throughout, contrary to its positive values and zero limit. Therefore unique continuous maximum and strict increase up to it and strict decrease after it, allowing a boundary maximum with empty increasing side. Indeed quasiconcavity implies nondecreasing before the unique maximum and nonincreasing after; equality at two points on either monotone side would force a constant interval, impossible analytically. It follows that integer-grid maximizing s is either unique or a pair of consecutive neighbors bracketing the unique continuous maximum. No nonconsecutive ties and no triple ties.

## 5. Exact all-r phase diagram
Primary Theorem1.4/Lemma5.13 bound all relevant s by finite S_r; Proposition5.14 gives unique optimum b=s_r^(0) near p=0 and a=r−1 near p=1. By §4 at every p the maximizing set is singleton or two consecutive integers. By §3 strict ratio comparisons, every pair has at most one tie and at a tied maximizing pair the larger s wins strictly just before the transition and smaller s strictly just after. The finite set makes all remaining strict gaps persistent in a neighborhood. Thus all maximizing ties are isolated and each is exactly a one-step downward transition. Between ties the optimal integer is constant by continuity. There are finitely many ties (one per pair), all directionally decreasing, hence starting at b and ending at a requires precisely b−a unit steps through every intermediate integer. Each phase interval is nonempty since no triple tie and gaps persist locally around each transition. If b=a, no transition. This proves the entire primary Conjecture6.2 for all r≥3.

## 6. Sources and scope
Primary target: X. Zhao, Y. Wang, J. Zhou, *Extremal Gain of Graph Copies under Random Completion*, arXiv:2612.25514v1, https://arxiv.org/html/2612.25514v1, §6 Conjecture 6.2 (all r), Theorem1.4/Lemma5.13, Prop5.14. Endpoint explicit s_r^(0) credited there to X. Liu, D. Mubayi, C. Reiher, *The feasible region of induced graphs*, JCTB158 (2023), 105–135. Classical Schoenberg theorem source above. Ordinary log-concavity convolution proof and planar path determinant proof supplied, no novel claim for these standard tools. This proof supersedes 1423 large-r proof and combines with independent Problem6.3 solution 1410; does not resolve full tree Conjecture6.1. Internal independent audit requested; no external peer review.

## Elementary substitute for the total-nonnegative variation theorem (§4)
Parent supplied simpler direct signed-coefficient proof, preferred for manuscript. For any real a_0,...,a_m and c_1,...,c_m≥0 the polynomial Σ a_j∏_{i=1}^j(x+c_i) has no more strict coefficient sign changes (zeros ignored) than the sequence (a_j). Use backward nested Horner F_i=a_i+(x+c_{i+1})F_{i+1}, starting F_m=a_m. If the ordinary coefficients of F_{i+1} are b_0,...,b_ℓ, replace the consecutive vector (a_i,b_0,...,b_ℓ) by (a_i+c b_0,b_0+c b_1,...,b_{ℓ−1}+c b_ℓ,b_ℓ), c=c_{i+1}≥0. Each nonzero output's sign agrees with at least one of its one/two adjacent input entries (choose a nonzero such entry with that sign); the selected input indices are nondecreasing in output order because successive supports overlap only at a boundary. Thus the output nonzero sign sequence cannot have more changes than the input sign sequence with zeros removed. This remains true with any unchanged prefix (a_0,...,a_{i−1}), so iteration proves the assertion. Apply with a_j=S(r,j+1)(b_{j+1}(p)−θ). Descartes and the rest of §4 unchanged. This bypasses all LGV/Schoenberg prerequisites and handles c_i=0 exactly. Classical total positivity interpretation remains valid but not required.

