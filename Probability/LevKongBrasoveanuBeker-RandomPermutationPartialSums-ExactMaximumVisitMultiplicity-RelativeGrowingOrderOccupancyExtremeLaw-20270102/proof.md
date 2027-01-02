# Exact extreme occupancy laws for partial sums of uniformly permuted finite abelian groups

January 2, 2027. Mathematical manuscript; independent verification pending.

## 1. Statement and exact prior scope

Let G be any finite abelian group of order n, and let (x_1,...,x_n) be a uniformly random permutation of its elements. Put S_j=x_1+...+x_j, T_G=sum_{x∈G} x. For 0≤m≤n define the visit counts and maximum
\[
 L_g(m)=\#\{1\le j\le m:S_j=g\},\qquad M_m=\max_{g\in G} L_g(m).
\]
The initial S_0 is not counted. The final S_n=T_G is deterministic. For an integer threshold k≥1 put
\[
 Z_{m,k}=\#\{g\in G:L_g(m)\ge k\},\qquad
 \Lambda_{n,m,k}=n e^{-m/n}(m/n)^k/k!.
 \tag{1}
\]
All uniform assertions below are over the isomorphism types of G of order n, and arbitrary sequences of such groups are allowed. Logarithms are natural.

**Theorem 1 (uniform maximum law).** For each fixed a>0 with a≤1, as n→∞,
\[
 \sup_{\substack{G:\,|G|=n\\ an\le m\le n\\ k\ge1}}
 \left|\Pr(M_m<k)-\exp(-\Lambda_{n,m,k})\right|\longrightarrow0.
 \tag{2}
\]
Here and below m,k are integers and the supremum over group types is understood only for abelian groups. In particular at m=n this is the same moving integer threshold asymptotic as independent allocation of n balls into n bins, namely exp(-n/(e k!))+o(1).

More precisely, for sequences an≤m≤n, k=k(n)→∞ with k=O(log n/log log n):
* If Lambda converges to a finite lambda≥0, then Z_{m,k} converges in distribution and in total variation to Poisson(lambda).
* If Lambda→∞, then Z_{m,k}/Lambda→1 in probability.
* The conclusions depend on the deterministic endpoint only by an event of probability tending to zero.

Theorem 3 below extends the moving-threshold maximum law to every prefix, including sparse fixed-order collisions. Consequently in the macroscopic prefix range M_m/(log n/log log n)→1 in probability, uniformly over the same prefix range and group types, and in every positive absolute moment. A two-integer concentration statement is given in §5. These results concern the largest *visit multiplicity*, not maximum numerical value of a partial sum, and are distinct from already proved range-size asymptotics.

**Theorem 2 (local joint law).** Let b fixed distinct group elements g_1,...,g_b (possibly moving with n) and an≤m≤n-1. Write beta=m/n. For every fixed A<∞, uniformly over nonnegative integers k_i with r=sum_i k_i≤A log n/log log n,
\[
 \Pr(L_{g_i}(m)=k_i,\ 1\le i\le b)
 = (1+o(1))e^{-b\beta}\frac{\beta^r}{\prod_i k_i!}.
 \tag{3}
\]
If instead each k_i→∞ in that range, the same relative formula holds for all simultaneous inequalities L_{g_i}(m)≥k_i. For fixed k_i, (3) supplies the ordinary independent Poisson local limit. The empirical distribution of the n visit counts converges in probability in total variation to the Poisson law of mean m/n. The deterministic terminal visit causes no change to the empirical limit.

The historical source V. F. Lev [L] asked about the expected number of *different* partial sums, conjecturing (1-e^{-1}+o(1))n. Berend–Mamana–Robinson [BMR], arXiv:2612.22191v1, December 14, 2026, Eq. (1.1), recently improved bounds but left the conjecture open. However three subsequent papers already prove that conjecture: Kong [K], Brasoveanu [B], and Beker [BE]. In particular Kong §2 Lemma 1 already establishes the pair-swap Fourier cancellation method, and §3 Lemma 2 gives the missing probability for every fixed target set. Brasoveanu [B] gives the sharper mean correction
\[
 \mathbb E M_{\rm range}
 =n(1-(1-1/n)^n)+\frac{|G[2]|-1}{e(n-1)}
 +O(\log^2 n/n)
\]
(where M_range denotes the number of distinct partial sums, not our maximum), and variance (e^{-1}-2e^{-2})n+O(log² n). Brasoveanu [BC] also gives a CLT and finite-dimensional range-process convergence, with the functional upgrade proved in our own earlier [FCLT]. No part of the already known Lev expectation, mean correction, variance, range LLN/CLT, or pair-swap method is claimed as new here. Brasoveanu's §6 Lemma 3 already obtains a 2^r n^{-(r-1)} short-block bound for equal-partial-sum collision tuples by revealing the short blocks first and applying conditional Fourier mixing (his §4 Lemmas 1–2 use a Cauchy-integral argument). Our §2 combines this prior short-block exposure method, in its arbitrary prescribed-target form, with Kong's pair-swap estimate. We use the resulting bound to obtain *relative*, growing-order mixed factorial moments and the extreme-value conclusion; neither the short-block idea nor the character-swap idea is claimed as new. The fixed-order local limits follow from the previous kind of block estimates as well, and are not the main novelty claim.

## 2. Uniform joint block estimates at growing order

Partition the n permutation positions into r+1 specified nonempty blocks, of any sizes, and write U_j for each block's sum. Prescribe targets u_j∈G whose sum is T_G. Any r of the target equations imply the last one. Our estimates apply for
\[
 1\le r\le R=\left\lceil A\frac{\log n}{\log\log n}\right\rceil+1
\]
with A fixed and n sufficiently large, and use the big-block cutoff
\[
 h=\lceil 100(R+1)\log n\rceil.
 \tag{4}
\]
In particular (R+1)h=o(n), and h≤n/16 eventually.

**Lemma 2.1.** If every block size is at least h, the probability of the prescribed sums equals n^{-r}(1+O(n^{-3})). For arbitrary positive block sizes it is at most 2^{r+1}n^{-r}. All constants are uniform over the stated range.

Proof. First recall the argument of Kong [K, §2 Lemma 1], with the additional conditional version required below. Suppose we have already exposed some small blocks whose total size is at most (R+1)h=o(n). The remaining entries are a uniform permutation of a subset A_0 of G of size n-o(n). The remaining b blocks have predetermined sizes at least h. Their targets must sum to the deterministic sum of A_0; if not, the prescribed event has probability zero. When compatible, choose one of these b blocks as a reference; its target equation is redundant. If b=1 the conditional event has probability one. For b≥2 use Fourier inversion in G^{b-1}. In a nontrivial Fourier tuple, at least one tested block has a nontrivial character chi while the reference block has the trivial character. Select h disjoint pairs of positions in advance, one position in that tested block and one in the reference.

Conditional on the unordered labels occupying these pairs and on all unpaired entries, their independent orientations are fair, since the underlying order is uniform and labels are distinct. For each pair (a_j,b_j), its Fourier contribution after averaging its orientation has magnitude |(chi(a_j)+chi(b_j))/2|. Other terms have modulus one. Thus the absolute Fourier coefficient is at most the unconditional expectation of the product of these h magnitudes over the random pairs.

Now expose the pair values only, in sequence, without revealing the unpaired entries or future pairs. After preceding pairs are exposed, the next ordered pair is uniform without replacement from a remaining pool A⊂G of size v≥n-(R+1)h-2h≥3n/4 for large n. The complete character sum over G is zero, so |sum_{z∈A} chi(z)|≤n-v≤v/3. Consequently
\[
 \mathbb E[\Re(\chi(a)\overline{\chi(b)})\mid A]
 =\frac{|\sum_{z\in A}\chi(z)|^2-v}{v(v-1)}\le1/9.
\]
The conditional second moment of |(chi(a)+chi(b))/2| is therefore at most 5/9; its conditional first moment is at most sqrt(5)/3<3/4. Iterated conditional expectation bounds the absolute Fourier coefficient by (3/4)^h. This argument includes characters of order two, and holds for every concrete choice of previously exposed small labels. Fourier inversion averages n^{b-1} coefficients; the trivial one contributes n^{-(b-1)}, with absolute error at most (3/4)^h. By (4), n^{b-1}(3/4)^h≤n^{-3}, uniformly b-1≤R. This proves the conditional relative estimate
\[
 \Pr(U_j=u_j\text{ in all remaining blocks}\mid\text{exposure})
 =n^{-(b-1)}(1+O(n^{-3})).
 \tag{5}
\]
In particular taking no previous exposure proves the first assertion of the lemma.

For the arbitrary-block bound classify a block as small if its size is less than h. There is at least one large block since (R+1)h<n. Select a large block as reference, so every small block has a prescribed target equation. Suppose there are s small blocks and b=r+1-s large blocks. Reveal all small blocks before any large block, one at a time in each block's fixed position order. At the last entry of each block, its target sum specifies at most one possible unused group element; the number of available labels is at least n-(R+1)h≥n/2. Conditioning on earlier successful target equations affects only the exposed entries; for each concrete exposure, the rest is uniformly ordered. Thus the probability all small equations hold is at most (2/n)^s. Given any successful full small-block exposure, the remaining targets are compatible because the total prescribed sum was T_G. Apply (5) to all remaining large blocks. Multiplication gives
\[
 \Pr(\text{all target equations})\le (2/n)^s n^{-(b-1)}(1+O(n^{-3}))
 \le 2^{r+1}n^{-r}.
\]
This proves the lemma. As in Brasoveanu [B, §6 Lemma 3] for collision equations, handling the short gaps using the almost-full unrevealed population removes the growing largest-reservoir factor of [K]; here it is combined with the Kong pair-swap argument for arbitrary prescribed values. None of the short-block targets is assumed generic. \(\square\)

## 3. Relative factorial moments including growing orders

For m≤n-1 and a set of r chosen times 1≤j_1<...<j_r≤m, specifying their partial sums prescribes the sums on the r+1 consecutive blocks, including the initial and final blocks, of lengths
\[
 j_1,\ j_2-j_1,\ldots,j_r-j_{r-1},\ n-j_r .
\]
All lengths are positive and the targets automatically add to T_G. Call a time tuple bad if at least one block has length less than h, with h as in (4). By counting positive compositions of n, the total number of bad tuples even without the additional j_r≤m restriction is at most
\[
 (r+1)h\,\frac{n^{r-1}}{(r-1)!}.
 \tag{6}
\]
Indeed select a short block index and its length (at most h choices), and count remaining r positive integers of that sum by the elementary stars-and-bars bound. This includes both end gaps. For an≤m≤n-1, the full count of time tuples is binom(m,r), and uniformly r≤R,
\[
 \binom mr=\frac{m^r}{r!}\left(1+O_a(R^2/n)\right).
 \tag{7}
\]
This follows from the product of 1-j/m for 0≤j<r and 1-prod(1-a_j)≤sum a_j. Hence the relative number of bad tuples is bounded by
\[
 C_a(r+1)rh\,a^{-r}/n .
 \tag{8}
\]
For fixed A,a the logarithm of any of the multiplicative factors h, R^2, (2/a)^R is o(log n). In particular (8), even multiplied by 2^{r+1}, is n^{-1+o(1)}, uniformly r. This explicitly controls the constants at growing order without a factor of r^r.

Let g_1,...,g_b be distinct targets and nonnegative integers k_i whose sum is r≤R. Expanding the mixed binomial moment counts choices of k_i distinct visit times for label i. Because two different labels cannot occur at the same time, only choices of r mutually distinct times contribute. For each increasing tuple of r times, exactly r!/prod_i k_i! assignments of these times to the labels have the indicated multiplicities; these events are counted with their correct separate coefficients in the expansion. By Lemma 2.1, every good tuple and assignment has probability n^{-r}(1+O(n^-3)); every bad tuple probability ≤2^{r+1}n^-r. The estimate (8) is independent of the assignment and the target values. Thus
\[
 \mathbb E\prod_{i=1}^b\binom{L_{g_i}(m)}{k_i}
 =\frac{\beta^r}{\prod_i k_i!}\left(1+O(n^{-1+o(1)})\right),\qquad
 \beta=m/n .
 \tag{9}
\]
The error notation means that for every fixed epsilon>0 and fixed A,a its absolute relative value is O_{A,a,epsilon}(n^{-1+epsilon}). One can keep the explicit bound O_a(R^2/n+n^-3+(R+1)Rh(2/a)^{R+1}/n). The case r=0 is exact. The estimate is uniform over b as long as r≤R (zero orders can be dropped); for our applications b is fixed. It is stronger at growing orders than the fixed-target avoidance corollary of [K]. In particular it will control probabilities as small as n^{-B} for any fixed B, by choosing A large enough.

## 4. From factorial moments to relative local probabilities

We give the needed finite inclusion-exclusion inversion carefully, as errors must be relative to very small probabilities. Fix b and orders k_i with sum r≤A log n/log log n. In using (9) below we may enlarge A by one to accommodate any fixed truncation J. For a realization with counts l_i≥k_i, put q=sum_i(l_i-k_i), and consider
\[
 \prod_i\binom{l_i}{k_i}\sum_{j=0}^J(-1)^j\binom qj .
 \tag{10}
\]
If any l_i<k_i, set this expression to zero. For q=0 it is exactly one (every l_i=k_i). For q>0 the finite alternating sum is (-1)^J binom(q-1,J), with the binomial interpreted as zero when J≥q. Therefore (10) lies above the indicator of all l_i=k_i when J is even, and below when J is odd.

By Vandermonde and binom(l,k)binom(l-k,j)=binom(k+j,k)binom(l,k+j), the expectation of (10) equals
\[
 \sum_{\substack{j_i\ge0\\ \sum_i j_i\le J}}
 (-1)^{\sum j_i}\prod_i\binom{k_i+j_i}{k_i}\,
 \mathbb E\prod_i\binom{L_{g_i}(m)}{k_i+j_i}.
 \tag{11}
\]
This identity also holds when a count is smaller than k_i, since all terms in its corresponding product vanish. By (9) every term, after extracting the common positive factor \(B=\beta^r/\prod_i k_i!\), is
\[
 \frac{\beta^{\sum_i j_i}}{\prod_i j_i!}\,(1+o(1)).
\]
In particular no uncontrolled binomial coefficient depending on the large k_i survives. For fixed b,J, the sum of the absolute weights is bounded by e^b. Grouping by j=sum_i j_i using the multinomial theorem, the normalized expression (11) is
\[
 \sum_{j=0}^J \frac{(-b\beta)^j}{j!}+o(1)
\]
uniformly. Choose J even and J+1 odd. The two sums converge uniformly in beta∈[a,1] to e^{-b beta} as J→∞. Taking n→∞ first for each fixed J and then J→∞ proves (3) with relative error, because e^{-b beta}≥e^{-b}>0.

For simultaneous upper tails with all k_i→∞, the event L_{g_i}≥k_i for all i but not equality for all i is contained in the union, over i, of the events L_{g_i}≥k_i+1 and all other L_{g_j}≥k_j. Each such event has indicator bounded above by the product of binomial coefficients with the corresponding indices, all nonnegative. By (9) its expectation is at most (1+o(1))B beta/(k_i+1). Summing over fixed b makes this o(B). Combining with (3) proves the relative simultaneous tail law
\[
 \Pr(L_{g_i}(m)\ge k_i,\ 1\le i\le b)
 =(1+o(1))\,e^{-b\beta}\frac{\beta^r}{\prod_i k_i!}.
 \tag{12}
\]

For completeness, for a fixed j≥0 consider the empirical frequency
\(F_j=n^{-1}\sum_g {\bf1}_{\{L_g(m)=j\}}\).
Equations (3) for b=1,2 and fixed orders show uniformly in the indicated prefixes that its mean differs from e^{-beta} beta^j/j! by o(1), and its variance tends to zero, using the n(n-1) pairs of distinct targets and the n diagonal terms. Thus each fixed coordinate converges in probability to its corresponding Poisson probability. The empirical tail mass beyond J is at most 1/(J+1), because the total number of visits is m≤n. Poisson tail mass has the same uniform bound by its mean ≤1. Sum the finitely many coordinate errors up to J and then send J→∞ to obtain convergence in probability in total variation. The terminal visit changes at most two empirical frequency coordinates by 1/n each. These fixed-order and empirical conclusions are natural corollaries of block estimates and are stated for context; the novel scope is the sharp large-multiplicity asymptotics.

## 5. Maximum multiplicity and exceedance counts

First suppose m≤n-1, beta=m/n∈[a,1]. For any sequence k→∞ with k=O(log n/log log n), define \(\lambda_n=n e^{-\beta}\beta^k/k!\). For fixed b, apply (12) to b distinct labels each with order k; enlarge A for their total order. Summing over the (n)_b ordered distinct labels gives the exact factorial-moment asymptotic
\[
 \mathbb E (Z_{m,k})_b=(1+o(1))\lambda_n^b.
 \tag{13}
\]
It is uniform over the stated group/prefix sequences. In particular:

* If lambda_n→0, the first moment shows Z_{m,k}=0 with probability tending to one.
* If lambda_n→∞, the first two moments give \(\operatorname{Var} Z_{m,k}=o(\lambda_n^2)+O(\lambda_n)\), so Z_{m,k}/lambda_n→1 in probability.
* If lambda_n→lambda in (0,∞), all factorial moments tend to lambda^b. These are the factorial moments of Poisson(lambda). To justify distributional convergence explicitly, the first moment gives tightness; all fixed moments are bounded at one higher order by (13), so subsequential distributional limits on the nonnegative integers have these same factorial moments by uniform integrability. A law with factorial moments lambda^b is uniquely Poisson: monotone summation of \(\mathbb E(1+t)^X=\sum_{b≥0}t^b\mathbb E(X)_b/b!\) for t>0 yields e^{lambda t}, which identifies its generating function and law. Thus every subsequential limit is Poisson(lambda). Point probabilities then converge, and their tails are uniformly tight, which yields total variation convergence on the countable state space.

In all three cases, along that sequence,
\[
 \Pr(M_m<k)=\Pr(Z_{m,k}=0)=e^{-\lambda_n}+o(1).
 \tag{14}
\]
Even if lambda_n has no limit, the conclusion follows by the subsequence criterion by extracting a further subsequence with a limit in the compact extended half-line [0,∞]. The same proof for every sequence of groups and prefixes implies uniformity over those parameters and thresholds in any fixed positive multiple range of log n/log log n. For arbitrary k≥1 one reduces to this range by monotonicity: at \(k_-=\lfloor(\log n)/(2\log\log n)\rfloor\) the parameter tends to infinity uniformly beta∈[a,1], while at \(k_+=\lceil2\log n/\log\log n\rceil\) it tends to zero uniformly. These claims follow from Stirling, \(\log k!=k\log k-k+O(\log(k+1))\), and \(|k\log\beta|\le k|\log a|=o(\log n)\). For k<k_- both the true and predicted cdf tend uniformly to zero, by their monotonicity; similarly for k>k_+ both tend uniformly to one. This proves (2) when m<n.

If m=n, let the preceding prefix be m'=n-1. Only L_{T_G} increases by one between the two prefixes. For each moving k in the middle range [k_-,k_+], the probability that this changes the exceedance count is at most
\(\Pr(L_{T_G}(n-1)\ge k-1)\le\mathbb E\binom{L_{T_G}(n-1)}{k-1}\).
By (9) this is (1+o(1))(1-1/n)^{k-1}/(k-1)!=o(1) uniformly. The respective parameters for m=n-1 and m=n have ratio \(e^{1/n}(1-1/n)^k=1+o(1)\) uniformly on this range. Therefore their predicted cdf differ by o(1), even if the parameters diverge, for example by the same extended-half-line subsequence argument. The monotonicity extension to all k now applies to the final prefix as well. The finite-lambda Poisson law for Z is unaltered because its count differs only on an event of probability o(1); for lambda→∞ a deterministic difference of at most one does not affect the relative law. This proves Theorem 1 exactly with the prescribed endpoint convention.

A useful two-integer form follows. Set \(\ell_n=\log n/\log\log n\), and let j_n be the largest positive integer j such that
\[
 ne^{-m/n}(m/n)^j/j!\ \ge\sqrt{j+1}.
 \tag{15}
\]
For the indicated prefix range such an integer exists for large n, and j_n/ell_n→1 uniformly by the same Stirling estimates. At j_n the parameter diverges; by maximality the parameter at j_n+1 is less than sqrt(j_n+2), and the parameter at j_n+2 is obtained multiplying that by (m/n)/(j_n+2), so it tends to zero. Hence
\[
 \Pr(M_m\in\{j_n,j_n+1\})\to1,\qquad
 \Pr(M_m=j_n)=\exp[-\Lambda_{n,m,j_n+1}]+o(1).
 \tag{16}
\]
All statements are uniform. This gives two-point concentration and the exact crossover probabilities without assuming a continuous limiting centering of an integer-valued maximum.

The convergence \(M_m/\ell_n\to1\) also holds in every positive moment. For a given fixed p>0, choose A>p+3 and K=ceil(A ell_n). Use (9) and the union bound at K (or at K-1 for the terminal prefix) to obtain \(\Pr(M_m\ge K)\le n^{1-A+o(1)}\). Because M_m≤n deterministically, the contribution of this tail to the p-th moment of M_m/ell_n is bounded by \(n^{p+1-A+o(1)}\), tending to zero. On M_m<K the normalized variable is bounded by A+o(1) and converges to one in probability. Bounded convergence in probability gives convergence of this truncated moment to one. This proves the claimed moment result.

### A time-of-first-high-visit corollary

For a sequence k→∞ with \(n/(e k!)\to\lambda\in(0,\infty)\), define
\(\tau_k=\min\{m:M_m\ge k\}\), setting it to +∞ if no such prefix exists. For each fixed t≥0 let \(m_t=\lfloor n(1-t/k)\rfloor\), an admissible prefix for large n. Then
\[
 \Lambda_{n,m_t,k} =\frac{n}{e k!}
  \exp(1-m_t/n)(m_t/n)^k
  \longrightarrow\lambda e^{-t},
\]
since k/n→0 and k log(1-t/k+O(1/n))→-t. By (2),
\[
 \Pr(\tau_k>m_t)\to \exp(-\lambda e^{-t}).
 \tag{17}
\]
At t=0 this includes the terminal convention and gives probability e^{-lambda} of no high visit at all. Conditional on a high visit by n, the backward time \(k(1-\tau_k/n)\) converges to the continuous law on [0,∞) with cdf
\[
 \frac{\exp(-\lambda e^{-t})-\exp(-\lambda)}{1-\exp(-\lambda)}.
 \tag{18}
\]
Indeed the event that the first hit lies after m_t but no later than n has probability \(\Pr(\tau_k>m_t)-\Pr(\tau_k>n)\); the floor changes the scaled boundary by at most k/n→0. This is a consequence of the sharp moving-prefix maximum law, not a claim about the full process of all high-visit locations.


## 5.3. Universal sparse-to-dense prefix law, including all finite collision thresholds

The restriction to macroscopic prefixes in the initial presentation of Theorem 1 can be removed from its maximum law. The following result includes the birthday scale and every higher fixed multiplicity scale; it is not merely a reformulation of the dense maximum.

**Theorem 3 (all prefixes).** Uniformly over all finite abelian group types of order n, all integers 0≤m≤n, and all integer k≥2,
\[
 \left|\Pr(M_m<k)-\exp\left[-n e^{-m/n}(m/n)^k/k!\right]\right|\longrightarrow0.
 \tag{19}
\]
For m=0 set M_0=0 and define beta^k=0. For k=1 the answer instead is exactly \(\Pr(M_m<1)=\mathbf1_{\{m=0\}}\); it is important not to extrapolate (19) to a bounded number of visits at threshold one.

In the rare-target range \(m/n=\beta\to0\) or \(k\to\infty\), for k≥2, the same Poisson and relative-count conclusions of Theorem 1 hold for every moving sequence of prefixes, with the following precise convention: if lambda_n is the parameter in (19) and tends to a finite lambda, Z_{m,k} converges in total variation to Poisson(lambda); if lambda_n→∞, Z_{m,k}/lambda_n→1 in probability. In the dense bounded-k case, (19) still holds, but we make no inaccurate replacement of the entire positive Poisson tail by a single point mass in the exceedance count. This is why the rare-target hypothesis is imposed for that relative-count statement.

In particular, for every fixed integer k≥2 and fixed c>0, along prefixes
\[
                  m\sim c n^{1-1/k},
\]
the count Z_{m,k} converges in total variation to Poisson(c^k/k!). Moreover
\[
 \Pr(M_m\in\{k-1,k\})\to1,\qquad
 \Pr(M_m=k-1)\longrightarrow \exp(-c^k/k!).
 \tag{20}
\]
Thus the first repeated visit has the familiar square-root threshold, the first triple visit has the scale n^{2/3}, and similarly every fixed higher-order collision is classified with its exact crossover constant, uniformly in the abelian group. The time-to-first-k-visit statement is equivalently
\[
 \Pr(\tau_k>c n^{1-1/k})\longrightarrow e^{-c^k/k!},\qquad k\ge2\text{ fixed},
 \tag{21}
\]
with floor conventions harmless; the possible event of no such visit by n has probability vanishing by (19). This is an entire sparse-to-dense phase in contrast to only the range-size law.

Proof. We first improve the bad-time count within the actual prefix. Suppose n^{1/3}≤m≤n-1 and r≤R as in (4), without a lower restriction on beta=m/n. Given a bad initial gap, its first time lies in the first h positions and every other time is freely chosen from [1,m] with an upper bound binom(m,r-1) possibilities. A bad final gap likewise fixes the last time to one of at most h positions near n, some possibly outside the prefix, and the others have at most binom(m,r-1) possibilities. For a bad interior gap j_i-j_{i-1}<h, delete its later time, choose the r-1 surviving times, and insert the deleted one within h positions of the designated preceding time. For each fixed gap index this gives at most h binom(m,r-1) possibilities, irrespective of any further order/positivity restrictions. Union over all r+1 gap indices yields
\[
 \#\{\text{bad tuples in }[1,m]\}\le(r+1)h\binom m{r-1}.
 \tag{22}
\]
The ratio to the total binom(m,r) is at most (r+1)hr/(m-r+1). Also the product estimate (7) now holds with relative error O(R²/m), since m≥n^{1/3}≫R. Lemma 2.1 did not depend on the prefix fraction, and its bad-tuple bound multiplied by (22)'s relative count gives an error
\[
 O\left(n^{-3}+R^2/m+2^{R+1}(R+1)Rh/(m-R+1)\right)
       =O(n^{-1/3+o(1)}).
\]
The last equality holds for each fixed A, since h,R are powers of log n up to constants and 2^R=n^{o(1)}. The same distinct-label assignment count as §3 therefore proves (9) on this entire enlarged prefix range, with relative error O(n^{-1/3+o(1)}). It still holds uniformly for arbitrary prescribed moving labels and sum of orders r≤A log n/log log n. In particular this is a relative estimate even when beta^r is very small.

The derivation (10)–(11) of the relative point law does not actually require beta bounded away from zero: after factoring out B=beta^r/prod k_i!>0, the finite sums have beta∈(0,1], and their limiting exponential e^{-b beta} is bounded below by e^{-b}. Thus (3) holds uniformly on this new range. The error in replacing simultaneous tails by their point event is bounded, after extracting B, by \((1+o(1))\sum_i\beta/(k_i+1)\). Hence for fixed b and all equal thresholds k in the rare-target regime beta→0 or k→∞, formula (12) holds on the new range, including fixed k≥2 when beta→0. More generally it suffices that all these ratios tend to zero. This establishes (13) and the exceedance conclusions by the same first/second moment and Poisson factorial-moment arguments whenever k=O(log n/log log n).

If beta stays bounded away from zero and k stays bounded, pass along any subsequence to beta→beta_0>0 and to a fixed k. The relative point law for b=1,2 shows that the number of labels with exactly k visits has mean asymptotic to \(n e^{-\beta_0}\beta_0^k/k!\), a fixed positive fraction of n, and its variance is o(n²). In particular some label has k visits with probability tending to one. The cdf in (19) tends to zero as its parameter tends to infinity. This handles the remaining dense bounded-threshold case without making a false tail approximation.

For larger thresholds than \(k_+=\lceil2\log n/\log\log n\rceil\), uniformly beta≤1 the parameter at k_+ tends to zero. The first-moment bound for Z at that single threshold follows from (9) even without any point-to-tail step, since its expectation is at most \(n(1+o(1))\beta^{k_+}/k_+!\to0\). Thus (19) holds for all larger thresholds by monotonicity. The rare-target exceedance-count statement there is only relevant in the case lambda_n→0 and follows by the same monotonicity (factorial limits are unnecessary). For k≤k_+, all preceding estimates apply. If beta or k do not converge in the specified distinctions, take a subsequence and then a further subsequence, either beta→0 or beta bounded away zero, and either k→∞ or k stabilizing. Similarly the extended-half-line lambda subsequence argument from §5 handles arbitrary parameter regimes. This gives uniformity over the entire range n^{1/3}≤m≤n-1.

To finish the genuinely short prefixes, for any indices i<j≤m<n^{1/3} the equality S_i=S_j is the equation that the sum of the j-i permutation labels in that interval is zero. Exposing all but its last position leaves a uniform last unused element among n-(j-i)+1≥n-m+1 choices, of which at most one can satisfy the equation. Thus
\[
 \Pr(S_i=S_j)\le1/(n-m+1)\le2/n
\]
for large n. This elementary conditional counting includes interval lengths one and two, all group torsion types, and any interval positions; no stronger one-block asymptotic is needed. A union bound gives probability \(O(m^2/n)=O(n^{-1/3})\) of any repeated visit. Consequently M_m≤1 with high probability throughout this range, and for all k≥2 the parameter satisfies \(\lambda_n\le n\beta^2/2=O(n^{-1/3})\). Both the cdf and its predicted value then approach one uniformly. Z is zero with high probability, giving the asserted zero-parameter count limit. At m=0 the statement is exact. The sole deterministic final step m=n is handled by the terminal-visit proof of §5: for bounded k the parameter diverges and the dense maximum cdf is already zero in the limit, so no small probability correction is needed; at growing k the terminal change is an event of probability o(1). This establishes (19) and every stated count limit.

Finally, at the fixed k scale m∼c n^{1-1/k} the parameter tends to c^k/k!, since beta→0 and n beta^k→c^k. At threshold k+1 it tends to zero. At threshold k-1 it tends to infinity when k≥3, while for k=2 we simply have M_m≥1 deterministically. Applying (19) and the rare-target count result proves (20). Monotonicity of M_m in m gives (21), with the same constant and scaling. This completes the proof. \(\square\)


## 6. References, prior gate and limitations

[L] V. F. Lev, *Permutations in abelian groups and the sequence n! mod p*, European J. Combin. 27 (2006), 635–643, DOI 10.1016/j.ejc.2005.03.003.

[BMR] D. Berend, S. Mamana and T. J. Robinson, *Random Sums in Finite Abelian Groups*, arXiv:2612.22191v1, Dec. 14, 2026, https://arxiv.org/html/2612.22191v1, actual lines 31–76 and Eq. (1.1). Historical Lev conjecture explicitly stated and improved bounds, now superseded for the expectation by the results below.

[K] Weiming Kong, *On Lev's conjecture on random partial sums in finite abelian groups*, arXiv:2612.33544v1, Dec. 20, 2026, https://arxiv.org/html/2612.33544v1, actual §2 Lemma 1 lines 50–77 (the exact reservoir pair-swap and character cancellation argument reproduced and credited in §2), §3 Lemma 2 lines 78–113 (fixed-cardinality missing targets via quantitative Bonferroni), Theorem 1 expectation. Its arbitrary short-block bound is ((r+1)/n)^r. The first-small-block exposure estimate of [B, §6 Lemma 3] already removes that factor for collision tuples. We combine the two prior mechanisms to obtain arbitrary-target relative estimates and apply them to rare local laws at the extreme scale. Kong explicitly distinguishes adjacent-difference Poisson results from partial sums and does not claim an independent full partial-sum process.

[B] Andrei Brasoveanu, *Distinct partial sums of a random ordering of a finite abelian group: a proof of Lev's conjecture*, arXiv:2612.33393v1, https://arxiv.org/html/2612.33393v1, exact second-order mean correction and variance as above. Actual §4 Lemma 2 lines 132–139 gives the conditional large-block relative estimate over an almost-full remaining population; §6 Lemma 3 lines 148–160 gives the 2^r n^{-(r-1)} short-block collision bound via short-block exposures, explicitly credited. No expectation, first correction, variance, or small-block exposure priority claim here.

[BE] Adrian Beker, *On the number of distinct partial sums in random orderings of finite abelian groups*, arXiv:2612.41925v1, https://arxiv.org/html/2612.41925v1, actual Theorem 1.1 lines 53–59 gives high-probability range LLN, already resolves that conclusion; its joint equidistribution theorem states this at a fixed number of blocks and is another antecedent.

[BC] Andrei Brasoveanu, *A central limit theorem for the number of distinct partial sums of a random ordering of a finite abelian group*, arXiv:2612.43290v1, https://arxiv.org/html/2612.43290v1, CLTs and finite-dimensional range-process convergence.

[FCLT] Our earlier *Functional CLT for finite abelian permutation partial-sum range*, December 29, 2026, immutable canonical repository commit 59b2297936057a972a2bc72e984b2b9e1e194973, Probability/Brasoveanu-Finite-Abelian-Permutation-Partial-Sums-Functional-CLT-20261229/manuscript.tex, https://github.com/blakestone-x/math/blob/59b2297936057a972a2bc72e984b2b9e1e194973/Probability/Brasoveanu-Finite-Abelian-Permutation-Partial-Sums-Functional-CLT-20261229/manuscript.tex . That paper gives the full range-process FCLT and moments under the source assumptions; its exact statement concerns range, not large visit multiplicities.

D. Berend and S. Mamana, *On random permutations of finite groups*, DOI 10.1007/s10801-020-00999-4 (2020/2021), Theorem 1(b) and subsequent joint laws concern occurrences of specified adjacent cyclic differences or sums (not cumulative partial sums).

Current prior gate January 2, 2027: direct arXiv searches for Lev conjecture, finite abelian random ordering/partial sum occupancy/visit multiplicity/maximal local time/extreme visits, the three successor authors, and the actual papers above show that the expectation, LLN, first correction, variance and CLT are prior, the character pair-swap mechanism is Kong's, and the small-block-first improvement already appears in Brasoveanu's collision estimate. We found no exact growing-order relative local law, sharp integer maximum law or exceedance count process in those direct sources. Actual WRS raw index 14,045 records and AIRR catalog 5,379 records on this date, screened broad aliases Lev/Berend/Mamana/Robinson/partial sums + permutation/group/occupancy; no exact maximum visit law, only unrelated random-sign maximal sums and other group permutation problems. Canonical own tree at 59b2297936057a972a2bc72e984b2b9e1e194973, all relevant subtree trees untruncated, located exactly the already credited FCLT packet. This is a scoped prior check, not a claim of universal priority. No proof of arbitrary nonabelian group extension, CLT for the maximum, or global independent distribution of all partial sums is asserted.
