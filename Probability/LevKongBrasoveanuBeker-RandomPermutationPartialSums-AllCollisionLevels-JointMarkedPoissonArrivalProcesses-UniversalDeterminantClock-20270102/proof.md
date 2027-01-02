# Joint marked Poisson arrival processes for all collision levels of random-permutation partial sums

January 2, 2027. Mathematical manuscript; independent verification pending.

## 1. Statements and antecedents

Let G be a finite abelian group of order n, let (x_1,...,x_n) be a uniformly random permutation of its elements, and let S_m=x_1+...+x_m for m≥1. The initial S_0 is not counted. For a label g∈G write L_g(m)=#{j≤m:S_j=g}. For each integer k≥2 let
\[
 \tau_{g,k}=\min\{m\in[1,n]:L_g(m)\ge k\}
\]
with value +∞ if the label never attains k visits. Define the deterministic increasing clock
\[
 C_{n,k}(m)=n\exp(-m/n)(m/n)^k/k!,\quad 0\le m\le n,\qquad
 L_{n,k}=C_{n,k}(n)=n/(e k!).
 \tag{1}
\]
(In particular C_{n,k}(0)=0.) We examine the point measure of rescaled first k-visit times:
\[
 \Xi_{n,k}=\sum_{g:\tau_{g,k}<\infty}\delta_{C_{n,k}(\tau_{g,k})}.
 \tag{2}
\]
The clock depends only on n and k, not on G or the observed permutation.

**Theorem 1 (all collision intensities on one clock).** For an arbitrary moving integer sequence k=k(n)≥2 and arbitrary sequence of finite abelian groups of growing order, suppose \(L_{n,k}\to L\in[0,\infty]\). Then
\[
       \Xi_{n,k}\ \Longrightarrow\ \operatorname{PPP}
                  \big(\mathbf1_{[0,L]}(u)\,du\big).
 \tag{3}
\]
Here PPP is a Poisson point process, interpreted as the empty measure for L=0, a finite Poisson random measure if L<∞, and the unit-rate process on [0,∞) for L=∞. Convergence is in the usual vague topology of locally finite measures on [0,∞). If L<∞ it also holds as finite point measures against bounded continuous test functions (no mass escapes to infinity).

**Theorem 2 (joint independence across arbitrary moving levels).** Fix b≥1 sequences k_j(n)≥2, with k_j(n) pairwise distinct at each sufficiently large n, and assume \(L_{n,k_j}\to L_j\in[0,\infty]\). Then the vector of measures \((\Xi_{n,k_j})_{j=1}^b\) converges jointly to **independent** Poisson point processes with the corresponding intensities in (3). This holds even if two thresholds differ by a bounded integer as they both go to infinity.

**Theorem 3 (asymptotic independence of label marks).** The preceding results remain true with independent marks in any fixed compact metric space E. More precisely, assign to the n group elements any deterministic (possibly moving) labels \(z_g\in E\) such that \(n^{-1}\sum_{g\in G}\delta_{z_g}\) converges weakly to a probability measure nu on E. Replace each atom in (2) by the pair \((C_{n,k}(\tau_{g,k}),z_g)\). Then the limiting PPP intensity in (3) becomes
\[
             \mathbf1_{[0,L]}(u)\,du\,\nu(dz).
 \tag{4}
\]
The independence between different threshold levels in Theorem 2 persists for these marked measures. Thus the rare high-visit locations have no asymptotic preference for any deterministic macroscopic class of group labels.

The statements are uniform in the sense that all proofs apply to arbitrary sequences of group types and deterministic marker lists with the stated limit. No assertion of simultaneous convergence over an unbounded number of thresholds or every label individually as a random global permutation is made.

The historical expectation question of V. F. Lev is already solved by Kong, Brasoveanu and Beker in December 2026. The exact range correction and CLT are also prior; our own FCLT companion and maximum-local-time parent explicitly credit them. We use the exact relative factorial estimate developed in the parent [M], with Kong's pair-swap Fourier argument and Brasoveanu's small-block-first exposure already fully credited there. The new mechanism here is the mixed-prefix/domain relative estimate, the shared-label overlap elimination across distinct moving thresholds, and the resulting marked Poisson arrival processes. We do not claim priority for the classical independent-balls birthday point process; we prove its analogue in the dependent uniform permutation partial-sum model for arbitrary abelian groups.

## 2. Uniform relative moments on different time sets

We work initially with the first n−1 partial sums, so that the terminal deterministic sum T_G is omitted. Denote its visit times and measures by a superscript circle when needed. A time set below is any subset of [1,n−1] of prescribed cardinality, not necessarily a prefix; intervals and prefixes are the applications. Let A>0 be fixed and R=ceil(A log n/log log n)+1. The parent [M, Lemma 2.1] proves the following exact estimates for any r+1 nonempty permutation-position blocks, r≤R, with prescribed block sums adding to T_G, and h=ceil(100(R+1) log n):
* if every block length is at least h, the probability of all equations is \(n^{-r}(1+O(n^{-3}))\);
* otherwise, for arbitrary positive lengths, it is at most \(2^{r+1}n^{-r}\).

The proof in [M] is the previously known short-block-first conditional exposure of Brasoveanu [B, §6 Lemma 3], then the Kong pair-swap character estimate [K, §2 Lemma 1] applied uniformly to the almost-full remaining label population. We invoke that estimate explicitly. It allows any prescribed block target values, including repeated cumulative labels and every finite abelian group torsion type.

Fix q time domains D_i⊂[1,n−1], fixed q, each of cardinality d_i≥n^{1/3}, and integer r_i≥0 with total r=Σr_i≤R. For each i independently choose a uniform r_i-element subset I_i of D_i. This independence is only an auxiliary counting device for all candidate assigned time sets; it is not a claim about the random permutation's actual visits. Give each chosen time in I_i the specified target label g_i. Require all assigned time positions to be mutually distinct, even when two g_i coincide. Let W be the number of such tuples of subsets whose prescribed partial-sum equations all hold in the permutation, summed over all choices (no auxiliary randomness in W). We claim
\[
 \mathbb E W
 =\left(1+O(n^{-1/3+o(1)})\right)
                   \prod_{i=1}^q\frac{(d_i/n)^{r_i}}{r_i!}.
 \tag{5}
\]
For the case g_i distinct and D_i=[1,m_i], W is exactly \(\prod_i\binom{L_{g_i}(m_i)}{r_i}\). When labels coincide, W still counts only disjoint chosen positions, as needed for later upper estimates.

Here are the details of the time-pattern count. After choosing I_i, equip its elements with a uniformly random internal ordering. Each individual chosen position is then uniform in D_i; each ordered pair within one I_i is uniform over distinct pairs in D_i, whereas across two different I_i the two positions are independent uniform variables in their respective domains. Thus for two selected positions, the probability their numeric distance is less than h (including equality in different domains) is at most \(2h/(\min d_i-1)\). Indeed, conditional on the first, there are at most 2h possible positions of the second at that distance, among either all of its domain or all but the first one. A specified selected position lies within h of either 0 or n with probability at most 2h/min d_i. A union bound over at most r(r-1)/2 pairs and r individual positions gives
\[
     \Pr(\text{some duplicate or some gap}<h)
                 \le C(r+1)^2h/(\min d_i-1).
 \tag{6}
\]
If no such event occurs, the increasing order of the r selected positions produces r+1 positive consecutive block lengths, all at least h, and its target equations prescribe those block sums by taking consecutive differences and the final difference from T_G. They are compatible. The good probability is thus \(n^{-r}(1+O(n^{-3}))\). On the bad subset choices which nevertheless have distinct positions, the upper bound \(2^{r+1}n^{-r}\) from [M] applies. Subset choices with a duplicate are excluded outright; their inclusion in (6) only upper bounds the removed mass. The total auxiliary count before exclusions is \(\prod_i\binom{d_i}{r_i}\); each binomial equals \(d_i^{r_i}/r_i!\,(1+O(R^2/\min d_i))\) by its product formula, and fixed q causes no error problem. Multiplying (6) by \(2^{R+1}\) gives \(O(n^{-1/3+o(1)})\) since \(R=O(\log n/\log\log n)\) and \(h\) is a power of log n up to a constant. Multiplication by the good and bad probability bounds proves (5). The case r=0 is exact. The coefficient error is uniform over domain geometry, targets, and all indicated orders.

We also record a coarse bound that applies even when one of the domains is tiny or empty. For any time domains D_i⊂[1,n−1], any prescribed labels (possibly the same), r≤R, the number W counting *disjoint* time choices with satisfied targets obeys
\[
              \mathbb E W\le 2^{r+1}
                         \prod_i\frac{(d_i/n)^{r_i}}{r_i!}.
 \tag{7}
\]
If d_i<r_i the left side is zero and the bound remains true. Otherwise each tuple of disjoint times gives compatible r+1 positive block equations, with probability at most \(2^{r+1}n^{-r}\); use \(\binom{d_i}{r_i}\le d_i^{r_i}/r_i!\). We will use (7) only when a factor from a tiny interval provides a polynomial saving, so its additional \(2^r=n^{o(1)}\) never matters.

## 3. Mixed-prefix rare-event inversion

Suppose g_1,...,g_q are distinct and each m_i∈[n^{1/3},n−1], put beta_i=m_i/n. For any nonnegative orders k_i with Σk_i≤A log n/log log n, apply (5) with D_i=[1,m_i]. This gives the mixed factorial moments
\[
       \mathbb E\prod_i\binom{L_{g_i}(m_i)}{k_i}
         = (1+o(1))\prod_i\frac{\beta_i^{k_i}}{k_i!},
 \tag{8}
\]
with a uniform relative error \(O(n^{-1/3+o(1)})\) as above. Different observation prefixes create no independence assumption: it is precisely the enumeration in (6) that establishes the estimate for the one shared permutation.

We give the weighted inversion for clarity. Let actual counts l_i all be at least k_i (otherwise set the following expression to zero), and let d=Σ(l_i-k_i). For fixed J, the expression
\(\prod_i\binom{l_i}{k_i}\sum_{s=0}^J(-1)^s\binom ds\)
is an upper or lower bound on the indicator of equality l_i=k_i for all i, according as J is even or odd. This follows from the exact finite alternating binomial identity, including d=0. Expand the binomial of the sum by Vandermonde, then use \(\binom lk\binom{l-k}j=\binom{k+j}k\binom l{k+j}\). Taking expectations, inserting (8) with the increased orders k_i+j_i (enlarge A slightly), and dividing by \(B=\prod_i\beta_i^{k_i}/k_i!\) yields
\[
 \sum_{\substack{j_i\ge0\\\sum j_i\le J}}
              (-1)^{\sum j_i}\prod_i\frac{\beta_i^{j_i}}{j_i!}+o(1)
   =\sum_{s=0}^J\frac{(-\sum_i\beta_i)^s}{s!}+o(1).
\]
Every coefficient is bounded uniformly after extracting B, because each beta_i≤1; the factors depending on large k_i cancel exactly. Send n→∞ for fixed adjacent odd/even J then J→∞, using uniform convergence of the exponential series on [0,q]. It follows that
\[
 \Pr(L_{g_i}(m_i)=k_i\;\forall i)
   =(1+o(1))\prod_i e^{-\beta_i}\frac{\beta_i^{k_i}}{k_i!}.
 \tag{9}
\]
Similarly the event of simultaneous upper tails but not exact equality is bounded by a union of nonnegative products of binomial coefficients with one order increased. Equation (8) bounds their sum relative to B by \((1+o(1))\sum_i\beta_i/(k_i+1)\). Consequently, whenever these ratios all tend to zero,
\[
 \Pr(L_{g_i}(m_i)\ge k_i\;\forall i)
   =(1+o(1))\prod_i e^{-\beta_i}\frac{\beta_i^{k_i}}{k_i!}.
 \tag{10}
\]
All errors are uniform in distinct labels and the allowed growing orders. This statement allows different threshold levels as well as different prefix lengths simultaneously. If an observation time is zero, its positive-threshold event is impossible exactly; it may simply be omitted from a difference calculation below.

## 4. Clock inversion and terminal endpoint

For each k≥2, C_{n,k} is strictly increasing on (0,n], since the derivative of \(\log(e^{-\beta}\beta^k)\) is k/beta−1>0 when beta∈(0,1]. Work with the truncated process τ^circle using visits through n−1. For u>0 define \(m_{n,k}(u)\) to be the largest integer m∈[0,n−1] with \(C_{n,k}(m)\le u\). For u=0 set m=0. If \(L_{n,k}\to L\in(0,\infty]\), then k=O(log n/log log n) by the elementary Stirling bound (larger orders force L=0). In this case
\[
 C_{n,k}(m_{n,k}(u))\longrightarrow \min(u,L),\qquad
 m_{n,k}(u)\ge n^{1/3}\text{ for large }n.
 \tag{11}
\]
Indeed for k≥2 the clock evaluated at floor(n^{1/3}) is at most \(n(n^{-2/3})^2/2=O(n^{-1/3})\). A fixed positive u is thereafter reached after that time, or the prefix is truncated at n−1, still beyond it. At a cutoff which has not yet reached the final prefix, the clock at m and m+1 bracket u. Their ratio is \(e^{-1/n}(1+1/m)^k=1+o(1)\) uniformly for m≥n^{1/3}. At the final truncated prefix, its ratio to L_{n,k} is \(e^{1/n}(1-1/n)^k=1+o(1)\), so if this cutoff persists it converges to L≤u. These considerations prove (11), including the case u=L and the case L=∞. (Floors in the n^{1/3} inequality can be adjusted by one with no change.)

At such cutoffs, putting beta=m/n, one always has \(\beta/(k+1)\to0\). If k→∞ this is immediate. Along a subsequence of bounded k, pass further to constant k; bounded clock \(C_{n,k}(m)\le u\) forces beta→0. Thus the conditions of (10) are fulfilled for every fixed number of positive time cutoffs at active levels. For labels g_i distinct, threshold levels k_i(n) each with positive limiting endpoint L_i, and positive fixed u_i, we obtain from (10) and (11)
\[
 \Pr(C_{n,k_i}(\tau_{g_i,k_i}^{\circ})\le u_i\;\forall i)
  =n^{-q}\left(\prod_i\min(u_i,L_i)+o(1)\right).
 \tag{12}
\]
The event is false when \(\tau^\circ=\infty\). Uniformity in distinct labels is retained in (12). If one u_i=0 the left side and corresponding product are exactly zero and we use that convention.

For an inactive level with endpoint L=0, there are no hits with probability tending to one, by the parent [M, Theorem 3] with prefix n and threshold k (or directly the factorial moment upper at k and its monotonicity). Such levels may be dropped when proving joint convergence. For all active levels the difference between the truncated and full point measures has probability tending to zero, simultaneously for finitely many levels. If the final step S_n=T_G creates a new high-visit label, it must be the deterministic T_G with its preceding count k−1. For k→∞ the parent (9) at m=n−1 bounds this probability by
\(\mathbb E\binom{L_{T_G}(n-1)}{k-1}\le(1+o(1))/(k-1)!\to0\).
For fixed k the active endpoint is L=∞. A final-step change can only create an atom at the deterministic clock value L_{n,k}\to∞. Hence it has **no effect on any fixed compact clock window** for sufficiently large n, whether or not a new atom is in fact created. For moving levels with bounded and unbounded subsequences the same subsequence argument gives the local conclusion. This is sufficient for vague convergence. If L<∞ and positive, k must grow, so the full finite measure is unaffected with high probability. This distinction avoids assuming that a terminal correction is unlikely at fixed k.

## 5. A shared label cannot contribute to different rare levels in a bounded window

This is the extra issue in joint independence of the processes at distinct thresholds. A single group label can in principle achieve many different multiplicities. We show that sharing labels among rare events, even across very close moving thresholds, has negligible factorial contribution.

Fix finitely many active threshold sequences, pairwise distinct, and a positive bounded clock cap for each. Let m_k denote the corresponding truncated cutoff (11), and beta_k=m_k/n. Along any subsequence these satisfy
\[
       \frac{\beta_k^k}{k!}=O(1/n),\qquad
       \beta_k/(k+1)=o(1),
 \tag{13}
\]
with the clock at the cutoff also bounded below by a fixed positive constant for large n (the cap and limiting endpoint are positive). Constants can depend on the finite cap list. We prove the following general bound. For a fixed finite collection of distinct labels \(g_1,\ldots,g_d\), prescribe for each label at least one of these capped high-visit events, possibly more than one **at different thresholds**. If some label must satisfy two or more different-threshold events, the joint probability is \(o(n^{-d})\), uniformly over the distinct labels. Repeated prescriptions at the same threshold with disjoint arrival windows are impossible and need no estimate.

First for a singly constrained label, its event indicator is bounded above by the number of choices of k visits in its prefix. The corresponding counting factor in (5)/(7) is \(\beta_k^k/k!=O(1/n)\). For a multiply constrained label choose its smallest and largest specified thresholds k<l and ignore possible intermediate constraints. Their observation times need not be ordered. Three cases suffice, through subsequences (there are finitely many involved pairs):
1. If \(l-k\to\infty\), occurrence of both events entails a choice of k visits by m_k and l-k additional, disjoint visits by m_l. If m_l≥m_k, select the k early visits first and then use the at least l-k remaining by m_l. If m_l<m_k, all l visits by m_l are themselves eligible as early visits, so choose k of those and retain the others. The product counting factor is
\[
            \frac{\beta_k^k}{k!}\,
              \frac{\beta_l^{\,l-k}}{(l-k)!}=o(1/n).
 \tag{14}
\]
2. If \(l-k\) remains bounded and k remains bounded, pass to fixed integer thresholds. Then beta_l→0 and the same factor is \(o(1/n)\).
3. Suppose k→∞ and \(j=l-k\) remains bounded and positive. If the label has at least k+1 visits already by m_k, choose k+1 early visits and obtain factor \((\beta_k^k/k!)\beta_k/(k+1)=o(1/n)\). Otherwise the early event means it has exactly k visits there, so the l-event requires at least one additional visit in the interval \(J=(m_k,m_l]\), if nonempty. Choose k visits by m_k and one in that interval, all distinct. We show the counting factor \((\beta_k^k/k!)|J|/n\) is \(o(1/n)\).

Indeed if m_l≤m_k, the second branch is impossible. Otherwise beta_l≥beta_k. If beta_l→0, the interval fraction tends to zero. If beta_l stays bounded below along a further subsequence, the two positive bounded clock values imply
\[
      k\log\beta_k=\log k!-\log n+\beta_k+O(1),\quad
      l\log\beta_l=\log l!-\log n+\beta_l+O(1).
\]
Subtracting and using l=k+j gives
\[
      k(\log\beta_l-\log\beta_k)
       = \log(l!/k!)+(\beta_l-\beta_k)-j\log\beta_l+O(1)
       =O(\log(l+1)).
\]
Since k→∞ and j bounded, the log ratio tends to zero, so beta_l-beta_k→0. This proves the interval-fraction claim on every subsequence. In branch 3 the late interval may be tiny, even one time; this will be handled explicitly below rather than appealing to a relative long-domain estimate for it.

To turn these factor bounds into a joint probability bound, select one of the permitted witness branches for each label, taking the union over at most two branches for each constrained label in case 3. All witness choices for different labels must have mutually distinct time positions because those labels are different; for repeated prescriptions of a single label, our witness construction demanded disjoint positions. A realization of the requisite events therefore contributes at least one such tuple of time choices. Its indicator is bounded by the number of tuples satisfying the corresponding partial-sum targets. The total number of prescribed positions is bounded by a fixed constant times the largest relevant threshold plus a fixed constant, hence \(O(\log n/\log\log n)\). Use (5) with all the domains in the current branch, assigning repeated targets where appropriate. The proof of (5) allows such repeated labels because it enumerates mutually distinct positions, not distinct labels. If every used domain has cardinality≥n^{1/3}, the bound is at most a fixed factor times the product of the displayed counting factors; all are O(1/n) for each label, and for at least one repeated label one factor is o(1/n). This gives \(o(n^{-d})\).

If instead any domain is shorter than n^{1/3}, it can only be a case-3 extra interval J, since all initial cutoff prefixes satisfy (11). Its counting factor has the stronger polynomial saving \((\beta_k^k/k!)|J|/n=O(n^{-1} n^{-2/3})\). Apply the crude estimate (7) to all domains in this branch. The extra factor \(2^r=n^{o(1)}\) is dominated by the n^{-2/3} saving; every other label has total counting factor O(1/n). This gives \(O(n^{-d-2/3+o(1)})=o(n^{-d})\). Empty intervals cause no event at all. Summing the finitely many witness branches proves the required joint probability bound. All subsequence reductions were on the finitely many threshold/time parameter sequences, not on the actual random outcomes or labels; if a uniform o statement failed we could choose a violating sequence and repeat this argument on its subsequence. Thus the bound has the required uniformity.

In particular the probability that any group label hits two distinct active prescribed thresholds inside their fixed bounded clock windows tends to zero, by summing the single repeated-label bound over n labels. But we will use the stronger joint bound just proved to control higher factorial moments as well, so no uniform-integrability assumption is implicit in this conclusion.

## 6. Factorial moments of disjoint marked arrival windows

Fix finitely many disjoint time intervals in a bounded clock window for each active threshold, and use intervals of the form (a_i,b_i] with \(0\le a_i<b_i<\infty\). For one threshold the intervals are disjoint, and for distinct thresholds they belong to different measure coordinates. Let label marks be included or omitted. When included take Borel sets V_i⊂E with \(\nu(\partial V_i)=0\), making the rectangles (interval × mark set) disjoint within each threshold coordinate. We can first take a common finite disjoint mark partition and time partition, which suffices for the convergence theorem. Write X_i for the number of truncated arrival points in each such cell, and let
\[
          \mu_i=(\min(b_i,L_i)-\min(a_i,L_i))\nu(V_i)
 \tag{15}
\]
(with the evident full mark factor one if marks are omitted). The atom at clock zero is always absent, and the limiting process has no atoms at any time endpoints, including 0 and finite L.

Take any fixed tuple of nonnegative integer orders q_i and set q=Σq_i. The joint factorial moment \(\mathbb E\prod_i (X_i)_{q_i}\) is the sum over ordered assignments of group labels to all q cell slots, distinct within each cell, of the probability of those arrival events. For assignments with **all q labels distinct**, and with each label satisfying its deterministic marking predicate, each arrival interval event is the difference of two cumulative events \(\tau^\circ\le m_{n,k}(b_i)\) and \(\tau^\circ\le m_{n,k}(a_i)\). Expand the product over the finitely many choices of endpoints. Equation (12) gives for each distinct-label assignment the probability
\[
    n^{-q}\left(\prod_i
       [\min(b_i,L_i)-\min(a_i,L_i)]^{q_i}+o(1)\right).
 \tag{16}
\]
The error is absolute on the n^{-q} scale and uniform; if an endpoint is zero the corresponding cumulative event is false. This finite subtraction is valid even if some limiting intervals have zero intensity, since we need absolute, not relative, convergence of their normalized probabilities. The number of distinct-label assignments with the marking predicates is
\[
     n^q\prod_i [\nu(V_i)+o(1)]^{q_i}+O_q(n^{q-1}).
\]
Indeed ignoring distinctness first gives the product of counts of the deterministic marker lists in each V_i, divided by n tending to \(\nu(V_i)\) by the boundary-zero hypothesis. Excluded assignments with some equality of labels are at most a constant times n^{q-1}, irrespective of the marks. Multiplying by (16) gives contribution \(\prod_i\mu_i^{q_i}+o(1)\).

For assignments with a label repeated across slots within the same threshold but different disjoint cells, the event is impossible, because a single label contributes only one kth-hit point and that point belongs to at most one of the cells. Thus any nonzero assignment with a repeated label necessarily involves repeated labels at different thresholds. Group the slots by their distinct labels, say d<q labels. There are O_q(n^d) assignments for each partition of the finitely many slots into such groups. Ignore the lower interval bounds and all marks, keeping only the positive capped cumulative events. By §5 their joint probability is \(o(n^{-d})\) uniformly. Therefore the total contribution of all repeated-label assignments is o(1). This proves
\[
             \mathbb E\prod_i (X_i)_{q_i}
                    \longrightarrow \prod_i\mu_i^{q_i}.
 \tag{17}
\]

These are exactly the mixed factorial moments of independent Poisson random variables with means \(\mu_i\). For completeness, this yields joint distributional convergence: tightness follows from the bounded first moments, every moment has a higher bounded moment by (17), so along integer-valued subsequential limits all mixed factorial moments converge by uniform integrability. The limiting moments identify the law, since for t_i≥0 monotone summation of the product expansion gives its joint generating function at (1+t_i)_i equal to
\(\exp(\sum_i \mu_i t_i)\).
This is the independent Poisson generating function, which identifies the probability law by its power series, for example using its finite exponential moments in a neighborhood of the origin. This proves independent Poisson convergence for all such disjoint cell counts, simultaneously across the finitely many levels.

To obtain the point-process statements rather than just cell counts, on each compact clock interval [0,T] the expected total mass is bounded: it equals the sum over labels of the one-label capped probabilities in (12), giving limit min(T,L). If T=0 it is zero. This proves tightness of masses on compact windows by Markov's inequality. For marked processes the marker space E is compact. For a nonnegative continuous compactly supported test function on [0,∞)×E, uniformly approximate it on a sufficiently large compact window by step functions constant on finitely many disjoint time and mark rectangles of small diameter, whose mark boundaries have nu-measure zero. Such partitions of a compact metric E exist by taking finitely many small metric balls covering E, selecting the radii to avoid the at most countably many positive-measure sphere boundaries, and making them disjoint by successive differences. Include suitable half-open time intervals; the limiting intensity has no atoms at their endpoints. At clock zero there are no points, and near zero choose first interval (0,delta]. If the uniform approximation error is at most epsilon, the difference in integrals against the random measures is at most epsilon times their masses on the window, with uniformly bounded expected value. The same holds for the limiting Poisson measures. For the step functions the joint Laplace transforms converge by the independent Poisson cell convergence just proved. Let epsilon→0 and use the elementary Lipschitz bound on \(e^{-x}\) for x≥0 to deduce convergence of all joint Laplace functionals for continuous compactly supported tests. These determine the law and give vague convergence of locally finite point measures (equivalently use the above mass tightness and identify every subsequential limit by these transforms). This proves Theorems 1–3. If L<∞, all atoms of this coordinate are deterministically supported in [0,L_{n,k}] with L_{n,k}→L, hence no probability mass escapes to infinity and the same argument on that compact window applies to bounded continuous tests. Terminal and inactive-level changes were addressed in §4.

## 7. Explicit consequences on the original time axis

For a fixed k≥2, all finite positive clock caps are achieved at prefixes of order \(n^{1-1/k}\). On compact original rescaled time intervals, setting \(m=\lfloor t n^{1-1/k}\rfloor\) gives
\[
                      C_{n,k}(m)\longrightarrow t^k/k!
\]
uniformly in bounded t≥0. The clock deformation is continuous and strictly increasing for t>0, and (3) therefore yields the point-process version
\[
     \sum_{g:\tau_{g,k}<\infty}
         \delta_{\tau_{g,k}/n^{1-1/k}}
           \Longrightarrow
           \operatorname{PPP}\left(\frac{t^{k-1}}{(k-1)!}\,dt\right)
                      \quad\text{on }[0,\infty).
 \tag{18}
\]
This can also be read directly from the disjoint interval count proof with Λ limits \(t^k/k!\); it requires no subtle interchange at time zero. For any finite selection of distinct fixed collision thresholds their limiting processes are independent, by Theorem 2. The first-arrival law (21) of [M] is recovered from absence of points before t, but (18) controls every higher arrival jointly.

If k=k(n) grows and \(n/(e k!)\to\lambda\in(0,\infty)\), consider the backward time mark
\(Y_g=k(1-\tau_{g,k}/n)\ge0\) for labels that hit. For each fixed t≥0, by the calculation in [M, §5], the clock corresponding to the prefix \(n(1-t/k)\) tends to \(\lambda e^{-t}\). Thus the limiting number of marks ≥t has mean \(\lambda e^{-t}\), and disjoint windows have independent Poisson limits:
\[
       \sum_{g:\tau_{g,k}<\infty}\delta_{Y_g}
            \Longrightarrow
            \operatorname{PPP}(\lambda e^{-t}\,dt),\quad t\in[0,\infty).
 \tag{19}
\]
One may verify directly using (12), subtracting cumulative events for these decreasing clock cutoffs. Total mass convergence holds here as well: expected number of marks exceeding t tends to \(\lambda e^{-t}\), so the tails are tight by Markov and then t→∞. In particular conditional on the limiting number of labels (Poisson(lambda)), their backward hit times are independent Exp(1), and with deterministic label marks their extra marks are iid nu independent of these times. Sparse fixed thresholds and this moving dense threshold have independent joint limits by Theorem 2. This contains, and substantially extends, the one-dimensional maximum/first-hit statements of the parent.

## 8. Exact sources and scope

[M] Companion *Exact extreme occupancy laws for partial sums of uniformly permuted finite abelian groups*, January 2, 2027, §2 Lemma 2.1 (absolute and relative prescribed block estimates), §5.3 Theorem 3 (all-prefix maximum and fixed birth scales), immutable public repository version https://github.com/blakestone-x/math/blob/9df0772b15540d82bcf6cad91610478981aa8564/Probability/LevKongBrasoveanuBeker-RandomPermutationPartialSums-ExactMaximumVisitMultiplicity-RelativeGrowingOrderOccupancyExtremeLaw-20270102/proof.md. Its exact theorem is assumed here; the new mixed-domain and repeated-label estimates are proven explicitly above.

[K] Weiming Kong, *On Lev's conjecture on random partial sums in finite abelian groups*, arXiv:2612.33544v1, Dec. 20, 2026, https://arxiv.org/html/2612.33544v1, actual §2 Lemma 1 pair swaps, §3 Lemma 2 fixed-target missing probabilities and expectation.

[B] Andrei Brasoveanu, *Distinct partial sums of a random ordering of a finite abelian group: a proof of Lev's conjecture*, arXiv:2612.33393v1, Dec. 20, 2026, https://arxiv.org/html/2612.33393v1, actual §4 Lemma 2 conditional large-block character estimate and §6 Lemma 3 short-block-first exposure with the exact \(2^r n^{-(r-1)}\) collision bound, exact mean correction and variance. Both mathematical mechanisms are prior; used jointly in [M].

[BE] Adrian Beker, *On the number of distinct partial sums in random orderings of finite abelian groups*, arXiv:2612.41925v1, Dec. 25, 2026, https://arxiv.org/html/2612.41925v1, fixed-number joint block equidistribution and high-probability range law.

[BC] Andrei Brasoveanu, *A central limit theorem for the number of distinct partial sums of a random ordering of a finite abelian group*, arXiv:2612.43290v1, https://arxiv.org/html/2612.43290v1, range CLT and finite-dimensional process.

[L] V. F. Lev, *Permutations in abelian groups and the sequence n! mod p*, European J. Combin. 27 (2006), 635–643, DOI 10.1016/j.ejc.2005.03.003. Original expectation problem, now resolved by the above authors, not re-claimed.

[D] D. Berend and S. Mamana, *On random permutations of finite groups*, DOI 10.1007/s10801-020-00999-4, Poisson occurrence limit for adjacent cyclic differences/sums rather than cumulative partial sums.

Current scoped search for cumulative partial-sum arrival process, high visit multiplicity, local time, birthday thresholds and moving threshold joint Poisson marks on uniformly permuted finite abelian groups returns the above recent range papers, the adjacent-difference Poisson result and the classical independent-allocation birthday problem, with no exact arrival-process counterpart found. The parent's current/raw/own-tree gate is recorded there; a fresh January 2 11:57 UTC raw registry check returned WRS 14,045 and AIRR 5,380 titles and abstracts, with no exact partial-sum arrival, cumulative permutation visit or local-time process match. The actual complete, untruncated 14,311-entry Probability subtree at main 9df0772b15540d82bcf6cad91610478981aa8564 contains only the pinned extreme-visit parent and the unrelated Beker permutation-order profinite collision paper under these broad aliases. We deliberately distinguish classical independent occupancy point processes, and make no conjecture-solution claim for already proved Lev range results. We prove a finite collection of moving threshold processes, not an unrestricted simultaneous infinite-dimensional label process or a nonabelian extension.
