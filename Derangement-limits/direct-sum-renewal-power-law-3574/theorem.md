# Derangement limits in direct-sum closed classes with power-law block counts

For an infinite permutation class C closed under direct sums, let a_n count its nonempty sum-indecomposable permutations of length n, b_n count the deranged ones, and A(z)=Σ a_n z^n, B(z)=Σ b_n z^n. Let d_n/c_n be the proportion of derangements among all members of length n.

**Theorem.**
1. If A(r)=1 at a positive r strictly inside the radius of A, then d_n/c_n tends to zero exponentially.
2. If A(r)=1 at its positive convergence radius r, and Σ n a_n r^n is finite, then d_n/c_n tends to zero.
3. Suppose r>0 is the radius of A, a_n r^n∼c n^(−s) for c>0 and s>1, and A(r)=1. Then d_n/c_n tends to zero even without a finite mean or a renewal asymptotic.
4. Suppose r>0 is the radius of A, a_n r^n∼c n^(−s) with c>0 and s>1, and A(r)<1. If b_n/a_n→β, the derangement fraction tends to
       
       β [(1−A(r))/(1−B(r))]^2 .
       
   The exact test covers β=0, even if b has no regular coefficient asymptotic.

The assumptions concern the true indecomposable counts of the class. No assertion is made for arbitrary coefficient tails or a general convergence classification.

## Factorization and renewal

The canonical direct-sum factors are the patterns separated by initial segments containing the smallest values. Heredity includes each factor, and sum closure includes all words on the factors. A direct-sum word is a derangement precisely when every factor is. Thus C(z)=1/(1−A(z)), D(z)=1/(1−B(z)) with constant term 1. The singleton is present in A and absent in B. In cases 1 and 2 the tilted a_n r^n is an interarrival distribution of span one. The [Erdős–Feller–Pollard theorem](https://www.renyi.hu/~p_erdos/1949-01.pdf) gives c_n r^n→(Σ n a_n r^n)^−1>0 (automatically finite in case 1). Meanwhile B(r)≤1−r<1 makes Σ d_n r^n finite, so its terms tend to zero. If r is interior choose R>r within the radius of A with B(R)<1. The simple nonnegative series bound d_n≤D(R)R^(−n) gives the exponential statement.

## Local convolution estimates

Set p_n=a_n r^n, h_n=b_n r^n, P=Σ p_n and H=Σ h_n, with p_0=h_0=0. In the power-law setting p_n∼c n^(−s), eventually positive, and 0≤h_n≤p_n. We use two elementary local estimates (compare the general local subexponential framework in [Asmussen–Foss–Korshunov](https://arxiv.org/abs/1303.4709)).

First, if sequences f,g are nonnegative, satisfy f_n/p_n→α and g_n/p_n→γ, and are O((n+1)^−s) globally, then
       
       (f*g)_n / p_n → γ Σ f + α Σ g .
       
Fix a cutoff M and split at the two endpoint windows i≤M or n−i≤M, where p_(n−i)/p_n→1. In the middle, on i≤n/2 the g-term is O(n^−s) while Σ_(i>M) f_i→0; on i≥n/2 reverse roles. Let n→∞ and then M→∞. Convolution is again O((n+1)^−s) by the same two-half bound. Thus for each finite k≥1,
       
       (p^{*k})_n / p_n → kP^(k−1), 
       (h^{*k})_n / p_n → β kH^(k−1)  if h_n/p_n→β .
       
When H=0 treat h≡0 separately.

Second, for any 0≤g≤p and G=Σg>0, the union bound over a maximal component of a composition of n into k positive terms yields
       
       (g^{*k})_n ≤ C k^(s+1) n^(−s) G^(k−1).
       
At least one coordinate is at least n/k. For each marked coordinate, sum all other k−1 unrestricted weights and bound the forced component by C(n/k)^−s. This estimate holds uniformly in k and n≥1, including k>n (zero). Its ratio to p_n is uniformly dominated by a constant times k^(s+1)G^(k−1) for large n.

If P<1, H≤P, so dominated convergence over k gives c_n r^n/p_n→1/(1−P)^2 and d_n r^n/p_n→β/(1−H)^2. If P=1, H≤1−r<1 gives d_n r^n=O(p_n) without assuming h_n/p_n has a limit. The denominator c_n r^n/p_n has liminf at least Σ_(k≤K) k for every fixed K, hence tends to infinity. This proves cases 3 and 4.

## Examples: two different limits at growth 4

Let F(z) denote the common derangement series of Av(321) and Av(132) (including empty); their fixed-point distributions agree by [Elizalde–Pak](https://arxiv.org/abs/math/0212328). Write T(z)=(1−√(1−4z))/(2z) for their familiar Catalan counting series. Av(321) is sum-closed, since a decreasing triple cannot cross a direct-sum cut. Its indecomposable series is 1−1/T=zT. Moreover every sum-indecomposable member other than 1 is a derangement: if a position i is fixed and some earlier entry exceeds i, a smaller value less than i must be after i, producing a 321. If no earlier entry exceeds i, the first i−1 entries are the smallest i−1; if i>1 this yields a nontrivial sum cut, and if i=1 and n>1 the first entry itself gives one. Thus F=1/(1−zT+z). At r=1/4 this gives F(r)=4/3; F_n/T_n→4/9 by the square-root coefficient expansion (or [Vatter's survey, §4](https://dmtcs.episciences.org/en/articles/17543/download#page=16)). This standard first example merely checks the formula.

Now let E be the direct-sum closure of the sum-indecomposable members of Av(132). The alphabet is hereditary under sum-indecomposable patterns, so E is a permutation class. In any sum-decomposable 132-avoider the suffix after its first indecomposable factor must be increasing: otherwise any earlier prefix entry and a suffix descent form a 132. Conversely appending an increasing suffix to a 132-avoider creates no 132, since the last two entries of such a pattern must descend. Unique factorization gives A_E(z)=(1−z)(T(z)−1). Any nonempty 132-avoiding derangement is sum indecomposable, since a nonempty increasing suffix fixes points. Hence B_E=F−1. At r=1/4, A_E(r)=3/4, B_E(r)=1/3; a_n∼(3/4)T_n by the Catalan ratio, and b_n/a_n→(4/9)/(3/4)=16/27. Its detilted block counts fit case 4 by Catalan asymptotics. The limiting fraction is therefore exactly (16/27)( (1/4)/(2/3) )² = **1/12**. The ordinary and derangement series of E are 1/(1−(1−z)(T−1)) and 1/(2−F), respectively. Both examples have proper growth 4. The Catalan and Fine enumerations are prior art; the examples here are applications of the sum-block criterion.

This is a scoped contribution to the convergence classification in [Vatter, published Question 4.3](https://dmtcs.episciences.org/en/articles/17543/download#page=18). The proof is complementary to the finite-mean skew-closed criterion in batch 3566. No claim to classify all direct-sum closed classes, prove a general open conjecture, or establish historical priority.
