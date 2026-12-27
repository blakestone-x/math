# Exact all-aspect tooth-dominant comb-burning limit and macroscopic gap to the source greedy algorithm

Independently internally audited mathematical result, 28 December 2026. Same research program as the repository's existing fixed-four-teeth disproof of Peca–Medlin's Conjecture 2; this is not a second named resolution. The new result determines the leading burning constant for every fixed tooth/spine ratio and shows a linear rather than one-round greedy gap on a broad range. Ordinary graph burning, not liminal/adversarial burning, and not Cartesian or strong products.

## 1. Source and prior

John Peca-Medlin, *Burning rooted graph products*, arXiv:2603.00304v1 (27 Feb 2026), https://arxiv.org/abs/2603.00304 and https://arxiv.org/pdf/2603.00304. The unversioned current primary source is v1. Source Section 2, Algorithms 1 and 2 (physical pp6–7), Section 3.3, Conjecture 2 (physical p18), says that for tooth-dominant combs n≤m the actual burning number should equal the best GreedyComb over starting offsets S=1,...,n. The source proves the Burning Number Conjecture for all combs, exact formula m−1+ceil sqrt(n−m+1) for spine-dominant n≥m, and only order Θ(sqrt(nm)) bounds in tooth-dominant n≤m, explicitly not a closed optimal formula. Its exact logarithmic distribution for random exponential sizes does not determine our fixed ratio constant.

Internal prior: current main of blakestone-x/math already contains a complete Conjecture 2 disproof on an infinite family with n=4 fixed and m=16q²+8q→∞, actual T=8q+1 and all S require T+1; https://github.com/blakestone-x/math/tree/main/Combinatorial-Games/Peca-Medlin-Comb-Burning-Greedy-Conjecture2-Infinite-Counterexamples-20261226 . Its manuscript gives a precise source algorithm interpretation; credited, no new named count and no first-disproof claim. The growing-width regime here is distinct, and the new gap is order n. Current repository direct searches by arXiv ID, author, GreedyComb and tooth-dominant identified this earlier family but no fixed-aspect closed limit.

External direct searches in specialist sources led to the source and its author current research page https://sites.google.com/view/john-peca-medlin/research (mentions sharp asymptotic bound, not these constants), and Left To Solve source card https://lefttosolve.com/p/peca-medlin-comb-greedy-burning still describes this conjecture. Targeted WRS, Hexagon, certXiv, AIProofWatch and arXiv search for comb burning asymptotic constants/greedy optimality did not identify a matching fixed-aspect result. The Dec 2026 *Burning Number Conjecture for Rakes* arXiv:2612.17645 addresses proving the prior bound for a broader equally-spaced tooth family, not the present optimum constants as far as the indexed abstract indicates. Priority remains provisional.

We use B. Wang and R. Wang, *The complete mixability and convex minimization problems with monotone marginal densities*, J. Multivariate Analysis 102 (2011), 1344–1360, DOI https://doi.org/10.1016/j.jmva.2011.05.002, primary PDF https://sas.uwaterloo.ca/~wang/papers/2011Wang-Wang-JMVA.pdf Corollary 2.9 (physical p13): a nonincreasing density on [a,b] is k-completely mixable if mean≥a+(b−a)/k; a nondecreasing density is so if mean≤b−(b−a)/k. Complete mixability means k random variables each with the specified marginal and a sum almost surely equal to k times the mean. Uniform laws meet both conditions for every k≥2. This prior theorem is used, not claimed new.

## 2. Theorems

Let C_{n,m}=P_n rooted product P_m, where the root of each P_m is an end vertex. This has n teeth of m vertices (including their roots) and an n-vertex spine. For n→∞ and m/n→c∈(0,∞),

b(C_{n,m})/n → B(c),

where

B(c) = c,                          0<c≤1;
       (c+4)/5,                    1≤c≤6;
       (sqrt(1+4c)−1)/2,          c≥6.

The first regime is source prior, rest new candidate. Both joins agree including c=1 and c=6. In addition when m/n→∞ (with n variable or bounded),

b(C_{n,m})/sqrt(nm) →1.

This last ratio is immediate sharpening of source order by the elementary length lower bound and their previously proved BNC upper bound; it is not a claim about the additive correction.

Define g(n,m)=min_S T_greedy^(S)(n,m) for source Algorithms 1–2 in the strict tooth-dominant regime. For every fixed c>7/2 and m/n→c,

liminf_{n→∞} (g(n,m)−b(C_{n,m}))/n
  ≥ (sqrt(2+4c)−1)/2 − B(c) >0.

Thus all sufficiently large combs in that regime violate the literal Conjecture 2, and the gap is genuinely macroscopic. No exact leading greedy constant is claimed. In particular c=6 gives B=2 and g/n≥(sqrt26−1)/2≈2.04951. This strengthens, rather than replaces or re-counts, the earlier fixed-width source counterexample.

## 3. Metric and legal burning

Use coordinates (j,y), 1≤j≤n and 0≤y≤m−1. Same tooth distance |y−y'|, across different teeth distance y+y'+|j−j'|. A t-round burning succeeds if there is a cover by t balls with radii 0,1,...,t−1 (one each, unused balls allowed). Conversely, for any such planned cover, process radii in descending order. If a planned center already burns at its ignition round, some earlier source reaches it within the time difference; triangle inequality shows its entire planned final ball is covered by that earlier final ball. Replace its planned ignition by any currently unburned vertex if one exists, or finish if all burn. This makes a legal sequence no longer than planned. In particular intended spine sources need not all be unburned when scheduled; this standard cover equivalence handles them without changing radii of remaining intended balls. Each integer interval of at most 2r+1 vertices within a tooth is contained in a radius-r ball centered at an integer midpoint of that interval. The ball can extend beyond that interval or into other teeth, which never hurts.

## 4. A lower bound by high tooth tails

Suppose t<m; the vertices at depth y≥t−1 in each tooth are at distance ≥t from every vertex in a different tooth. They can therefore only be reached by centers on their own tooth. There are h_n=m−t+1 such vertices in every tooth. Every ball centered there or lower on that tooth covers at most its nominal odd side L=2r+1 of them, independently of whether it also covers lower depths or other teeth.

Associate to each tooth the multiset of nominal lengths of all balls centered on that tooth which cover any of its high-tail vertices. All n configurations are nonempty and sums≥h_n; the overall multiset is a subset of the odd lengths 1,3,...,2t−1. This holds even for balls centered on the spine and for any overlapping actual coverage. Therefore necessarily t≥n, and

n(m−t+1) ≤ t².                                         (4.1)

A weaker inequality nm≤t²+nt holds trivially also when t≥m. For m/n→∞, (4.1) or this weaker inequality gives liminf t/sqrt(nm)≥1. The source previously proved upper ceil sqrt(nm) gives the stated limit.

For fixed 1<c<∞, t/n stays bounded by the source upper bound. Consider a subsequential limit τ. If τ≥c it already exceeds the desired B(c). Else h_n/n→h=c−τ>0 and t≥n gives τ≥1. Scale sizes by dividing by n. Discrete count of available scaled nominal sizes in any fixed interval [a,b] is n(b−a)/2+O(1). There are t total items and n configurations. Charge each item size≥h_n/n weight 1, all smaller sizes weight 1/2. Each config must have total charge≥1, since if no large item then at least two items are necessary. Consequently if 2τ≥h,

1 ≤ τ−h/4.                                             (4.2)

This follows directly by dividing the discrete charge by n: asymptotic count of large items (t−h_n/2)_+/n=(τ−h/2)_+, plus half low items. At endpoint equality harmless. If 2τ<h then all configs require at least two items, hence 1≤τ/2. The total-length bound (4.1) always gives

h≤τ².                                                   (4.3)

For 1<c≤6 put τ*=(c+4)/5≤2. It satisfies 2τ*≥c−τ* because c≤6. Any τ<τ* violates either (4.2) when h≤2τ or the count bound τ≥2 when h>2τ. Hence liminf≥τ*. For c≥6 put τ*=(sqrt(1+4c)−1)/2≥2, which is the positive root τ²+τ=c. Then (4.3) excludes every τ<τ*. For c=1 the lower bound τ≥1 if τ<c proves liminf≥1 as well (or monotonicity and the prior spine-dominant formula). For c<1 use the source's exact spine-dominant formula directly. No extrapolation at m/n→0 is intended; the exact prior formula applies when n≥m.

## 5. Exact capacity configurations with uniform resource

For τ>0 let μ_τ(ds)=1_{0<s<2τ} ds/2, a measure of mass τ and first moment τ² representing the scaled supply of available odd lengths per tooth. A configuration is a finite multiset of positive sizes ≤2τ, meeting sum≥h. An assignment measure η on sorted configurations is feasible if its item intensity ∫∑_i δ_{s_i} η(dconfig) is dominated by μ_τ. A feasible mass 1 corresponds to one configuration per tooth in the continuum. We construct exact feasible mass 1 at τ*=B(c) for every c>1 and target h=c−τ*.

First case, h≤2τ*. Assign every size ≥h singly, with configuration measure μ restricted to [h,2τ*). For the small sizes use a pair (U,h−U) with U uniform on (0,h), and give this pair law total measure h/4. Its sum is exactly h; combined intensity is (h/4)·2/h ds=ds/2 on (0,h). Singleton intensity exhausts the remaining supply. Total config mass τ*−h/2+h/4=τ*−h/4=1 by τ*=(c+4)/5. All config sums ≥h. Endpoints h=2τ* and h→0 pose no issue; h>0 for c>1.

Second case, c≥6, τ*=positive root τ²+τ=c, so h=τ*². Normalize u=s/(2τ*). Then μ becomes τ* times the uniform probability density on [0,1], and required normalized sum is x=h/(2τ*)=τ*/2≥1. We show for every real x≥1 the entire uniform probability resource can be partitioned into configurations with exactly sum x, mass 1/(2x).

Choose k=floor(2x)≥2 and a=2x/k−1∈[0,1/k). Define q=(1−ka)/(1+a), β=q/(1−a)=(1−ka)/(1−a²), and p=1−q=(k+1)a/(1+a). Since ka≥a² (a≥0, k≥2, a<1/k), β≤1. All are nonnegative, q>0; p=0 at a=0 and positive otherwise. Split the uniform probability resource into

f_H(u)=β 1_{a≤u≤1}, 
f_L(u)=1_{0≤u≤1}−f_H(u).

The high part is mass q and uniform normalized density on [a,1], mean (1+a)/2=x/k. Its k-mixability follows from the cited theorem (or the uniform special case), including k=2.

For p>0 the low part is nonincreasing on [0,1] with a downward jump at a. Its mean after normalization is (1/2−q(1+a)/2)/p=ka/(2p)=k(1+a)/(2(k+1))=x/(k+1). This is ≥1/(k+1) because x≥1. Hence this law is (k+1)-completely mixable by Corollary 2.9. The possibly zero upper piece at β=1 causes no difficulty (at a=0 the entire low measure is zero; if zero elsewhere it is still monotone). For p=0 omit low.

Take the high complete-mix coupling as a multiset law with total configuration measure q/k. It has exact sum x and aggregate intensity f_H(u)du. The low complete-mix law with measure p/(k+1) similarly has intensity f_L and sum x. Together

q/k+p/(k+1) = (1−ka)/(k(1+a))+a/(1+a)=1/[k(1+a)]=1/(2x).

Thus exact mass and resource use are established for all real x≥1, including noninteger 2x. The variable number of items is essential; no iid grouping is assumed. Scaling back, configuration mass τ*/(2x)=τ*²/h=1. This proves the second construction. At c=6 both pair constructions agree.

## 6. From continuum capacities to actual legal comb schedules

Fix c>1, τ*=B(c), and an arbitrary τ with τ*<τ<c (suffices for limsup). Take the exact mass-one finite-cardinality configuration measure η_* above. Let λ_1,λ_2>1 with λ_1 λ_2 τ*<τ. First dilate all sizes by λ_1 and configuration mass by λ_1. This preserves feasibility against the uniform supply μ_{λ_1 τ*}, because its density is constant ds/2 and the pushed-forward mass factor exactly compensates the size change. Then dilate sizes only by λ_2. The resulting measure has mass λ_1>1, support sizes≤2λ_1λ_2τ*<2τ, intensity bounded by (1/λ_2)ds/2, and each sum≥λ_1λ_2(c−τ*)>c−τ. All configurations have a uniform finite maximum number J of items (1 or 2 in first phase, k or k+1 in second); J depends on c only.

Remove all configurations containing an item below δ>0. Discarded mass at most δ/(2λ_2) by intensity. Choose δ sufficiently small that mass remains H>1. Positive sizes now separated from zero. Divide an interval covering size support into finitely many half-open bins [a_j,b_j), 0<a_j<b_j<2τ, small mesh Δ. Each retained configuration's sum of lower-rounded sizes is at least c−τ+ε for a fixed ε>0 by JΔ and the strict sum margin. Group by resulting finite multiplicity vectors ν, with raw mass w_ν, total H>1. Their aggregate demands

D_j=∑_ν w_ν ν_j ≤ (b_j−a_j)/(2λ_2).

Normalize by H to probabilities w_ν/H. Assign the n teeth to these finitely many types with counts N_ν=n w_ν/H+O(1) summing n, using floors and distributing the fewer-than-number-of-types remaining teeth. Thus bin-j demand in actual distinct radius items is nD_j/H+O(1).

Now choose t_n=ceil(τ n), k_n=ceil sqrt n. Use the first k_n ignitions as planned centers at spine vertices approximately equally spaced, with every spine vertex within distance ≤ceil(n/k_n) of some center (partition into k_n consecutive nonempty groups of lengths at most ceil(n/k_n) and take one midpoint each, for n large). All these planned radii are ≥t_n−k_n. Hence each tooth burns at all depths y≤t_n−k_n−ceil(n/k_n), a nonnegative number for large n. The remaining terminal interval on each tooth has length ≤max(0,m−t_n+k_n+ceil(n/k_n)−1), i.e. at most (c−τ+o(1))n. This remains true for legal replacement of any already-burned center by Section 3.

The remaining radii are 0,...,t_n−k_n−1. For each fixed bin [a_j,b_j), because b_j<2τ, the number of these radii with nominal scaled length (2r+1)/n in the bin is n(b_j−a_j)/2+O(1), for all sufficiently large n. Thus capacity exceeds the actual demand by a positive linear margin, as H>1 and λ_2>1. Allocate distinct available radii with scaled sizes in that bin arbitrarily across prescribed teeth. Each tooth's assigned items have total nominal lengths≥n∑ν_j a_j≥(c−τ+ε)n, sufficient for its uncovered interval. Partition each remaining tooth interval consecutively into subintervals of lengths at most its assigned lengths, omitting excess capacity and unused radii. Choose legal integer midpoint centers for these subintervals; all planned balls plus the first spine balls cover the graph. Fill unused radii with arbitrary ignitions or finish early. The covering-to-burning argument of Section 3 realizes a legal schedule ≤t_n.

Therefore limsup b/n≤τ for every τ∈(τ*,c), implying ≤τ*. This is a deterministic capacity rounding argument, not a probabilistic assertion about independent assignments. For c=1 upper follows from monotonicity in m and comparison with m'~(1+ε)n then ε↓0, or direct multiple spine centers at t=n+O(sqrt n). For c<1 the exact source formula suffices. All limits claimed follow.

## 7. Exact comparison with source GreedyComb

Source Section 2 lines 230–235 and Algorithm 1 lines6–28: in strict tooth-dominant n<m and T≥n, there is no initial repeated-spine phase, but a single first center on spine tooth S, followed by GreedyPathForest on the remainder. (The dummy indices swapped on Algorithm 1 line1 do not change the intended dimensions: source Proposition 5 explicitly labels j∈[n] teeth, i∈[m] heights.) The remaining unburned portions are vertical paths, updated only within the selected component in Algorithm 2 line15 and succeeding lines. Therefore although another actual ignition might incidentally affect multiple teeth, this algorithm's success test removes at most 2r+1 vertices in one selected component per later step. This exact forest interpretation is also established in the internal fixed-width prior.

For any T with n≤T<m, the first center covers exactly T−|j−S| vertices on tooth j (nonnegative because T≥n). Total first coverage ≤nT−floor(n²/4): the minimum ∑_{j=1}^n |j−S| over integer S is floor(n²/4), attained at a middle spine vertex. All later available radii are 0,...,T−2 with nominal capacity sum (T−1)². Thus source greedy success at such T necessarily entails

nm ≤ nT−floor(n²/4)+(T−1)².                             (7.1)

There is no dependence on S or tie choices in the lower bound. For T<n<m no actual legal cover exists by the high-tail requirement t≥n in Section4, so greedy cannot certify success. A successful algorithm is always an actual cover: each interval removed in the forest is within its same-tooth graph metric ball. If T≥m the lower bound on T/n≥c asymptotically is stronger than the claimed (sqrt(2+4c)−1)/2 for c>7/2. Divide (7.1) by n² on any subsequence with n≤T<m, T/n→v, giving c≤v²+v−1/4 and hence v≥(sqrt(2+4c)−1)/2. Together all possible subsequences prove the stated liminf for g/n (finite upper bound from source). For c≥6 this lower bound strictly exceeds B(c), because it is the root for c+1/4 instead of c. For 7/2<c≤6 calculate

B(c)²+B(c)−1/4−c = (c−7/2)(c−17/2)/25 <0.

Hence in this interval the greedy lower bound again strictly exceeds B(c). At 7/2 itself this argument gives zero gap; no claim for smaller c. This is a broad linear-gap extension of the prior fixed-width one-round counterexample, not a second disproof count and not a claim that source algorithm merely approximates the original greedy rule.

For illustration c=6 has a short entirely elementary construction independent of mixability or binning. Let m=6n,k=ceil sqrt n,T=2n+2k. Use k spaced spine centers as above, covering all depths through at least 2n since ceil(n/k)≤k. Pair the 2n unused radii 0,...,2n−1 into n pairs with r+r'=2n−1, so each pair has total nominal length 4n. Assign one pair per tooth; uncovered tail length ≤4n−1, so legal cover exists. Formula (7.1) fails for every T≤2n+2k when n≥4096: bounding RHS by nT+T²−floor(n²/4) gives 6n²+10nk+4k²−floor(n²/4)<6n², using k≤sqrt n+1. Thus the actual algorithm fails for every S at this explicit horizon even though the comb is burnable. The general theorem additionally fixes the exact leading optimum and asymptotic difference.

## 8. Scope and review checklist

No first claim of Conjecture 2 disproof or comb BNC. New candidate is complete fixed-aspect tooth-dominant constant, elementary sharp far-tooth limit, and strict order-n gap for actual source algorithm for every c>7/2. Check exact high-tail indexing, source legal centered-ball equivalence, scalar two-phase lower, uniform-density splitting and genuine Wang–Wang applicability for variable cardinality, strict supply margin after reserving o(n) spine ignitions, integer bin/teeth rounding, source single-spine algorithm and forest-only capacity, and internal prior explicit. No external review or public edits from this author.
