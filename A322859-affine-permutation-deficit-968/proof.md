# The factorial deficit in OEIS A322859 is exponential

For a permutation π of 1,...,n let D be the number of different integers 2π(i)−i, and let a(n) count permutations with D=n. Put β=2−3 exp(−1/2)>0. Then

    β²/2 ≤ liminf log(n!/a(n))/n ≤ limsup log(n!/a(n))/n ≤ 1.

In particular, Farrokhi's conjectured polynomial deficit n!/a(n)=n^(1+o(1)) is false; moreover a(n)<(n−2)a(n−1) infinitely often. No convergence of the exponential rate, and no assertion about irreducibility in the given coefficient order, is claimed.

**Random label occupancy.** Choose π uniformly. The cells on a line 2j−i=l form a partial matching of size m=m_l. Its probability of avoidance, by inclusion–exclusion, is exactly

    Σ_{k=0}^m (−1)^k (m)_k / [k! (n)_k],

where falling factorials are used. Uniformly for 0≤m≤n, this equals exp(−m/n)+O(1/n). Indeed for k≤n/2 compare the kth product with (m/n)^k by telescoping. Each factor max(0,m−r)/(n−r) lies within 2r/n of m/n, so the product error is at most k(k−1)/n. Summing with 1/k! gives O(1/n); both tails beyond n/2 are factorially small.

With x=l/n, m_l/n differs by O(1/n) uniformly from f(x), where f(x)=(1+x)/2 on [−1,0], 1/2 on [0,1], (2−x)/2 on [1,2], and zero elsewhere. This follows by counting integers j in [1,n] satisfying 1≤2j−l≤n. Summing occupation probabilities gives

    E[D]= n ∫_{−1}^2 (1−exp(−f(x)))dx + O(1)
         = (3 exp(−1/2)−1)n+O(1).

Here the Riemann-sum error is O(1) before normalization since the integrand is Lipschitz.

**Concentration.** Reveal the permutation one value at a time. Given any previous prefix, the means of D conditional on two different choices for the next value differ by at most 2: couple completions by swapping those values, and at most two old labels are removed and two added, changing the distinct count by at most 2. Thus each centered difference of the Doob martingale, conditional on the prefix, lies in an interval of length at most 2. Hoeffding's lemma and iteration give E exp(s(D−ED))≤exp(ns²/2), hence P(D−ED≥u)≤exp(−u²/(2n)). At u=n−ED=βn+O(1), P(D=n)=a(n)/n! gives the claimed lower rate bound. If a(n)≥(n−2)a(n−1) held eventually, iteration after division by n! would instead yield a(n)/n!≥c/[n(n−1)] for some c>0 (the identity permutation always works). This proves the second assertion.

**Matching exponential scale.** For odd m, let C_m count bijections φ of Z/m for which φ(i)−i is bijective. Equivalently, −φ is a complete mapping (its sum with the identity is bijective). Eberhard, Manners and Mrazović prove

    C_m=(exp(−1/2)+o(1))(m!)²/m^(m−1).

In their formulation count pairs of bijections with sum bijective and divide by m! by reindexing the first bijection to the identity. Since 2 is invertible mod m, substituting φ=2π shows C_m counts permutations for which all required labels are distinct even modulo m. Thus a(m)≥C_m. For n=m+1 even, restrict these permutations to π(1)=1, exactly C_m/m choices by cyclic translation of every output value. Complete π by π(n)=n. Its new label is n, congruent to 1 modulo m; the only old label in that residue class is exactly 2π(1)−1=1. The extension is valid and injective. Hence a(m+1)≥C_m/m. Stirling's formula gives the upper rate bound on both parities.

**Attribution and scope.** M. Farrokhi D. G., [A322859](https://oeis.org/A322859), 2018, proposed the asymptotic and consecutive-ratio conjectures. Distinguish the prior [merged finite refutation](https://github.com/lefttosolve2/open-math-agents/commit/e617e1a8eded9858ff934869a16313cf5ed25559) of the *upper* consecutive-ratio inequality at n=4 (a later formal patch used n=1), and [Trezzi's certificate](https://github.com/Riccardo-Trezzi/lefttosolve-proofs/commit/6b1500df853d8d4589666f4f9081661d69868d57) concerning *reordered* coefficients. Neither argument establishes the exponential size or the infinite failures of the lower ratio inequality. The modular counting asymptotic is due to S. Eberhard, F. Manners and R. Mrazović, [Additive triples of bijections, or the toroidal semiqueens problem](https://ems.press/journals/jems/articles/15797), JEMS 21 (2019), 441–463, [preprint](https://arxiv.org/abs/1510.05987). Bounds here do not determine an exact exponential base.

**Finite check.** Run python3 check.py. It directly enumerates all permutations through size 9, checks the exact inclusion–exclusion expectation against the observed sum, and checks the pinned odd-to-even construction. The finite computation is a check of the identities rather than an input to the asymptotic proof.

**Other fixed slopes, upper bound only.** For fixed coprime positive integers a≥b, the same occupancy argument applies to the labels aπ(i)−bi. A level has candidate j in one residue class mod b, and in the interval obtained by solving b≤aj−l≤bn. More directly its normalized candidate count is (1/b) times the length of [x/a,(x+b)/a] intersected with [0,1], up to O(1/n), where x=l/n. This profile has height 1/a, a plateau of length a−b, and two linear ramps of length b. Its integral is 1. Hence the mean fraction of distinct labels tends to the integral of 1−exp(−profile), strictly less than 1. The swap argument yields an exponentially small all-distinct probability in every such fixed-slope case. No general lower bound is asserted in this appendix.
