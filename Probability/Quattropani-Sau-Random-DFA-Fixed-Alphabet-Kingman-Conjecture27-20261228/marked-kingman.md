# Common-word synchronization: full marked Kingman partition and ranked-frequency process

This is a dynamic strengthening in the same Quattropani–Sau program, not a separate named solve. It depends on the parent fixed-r theorem and its all-alphabet safety extension:
* paper.md, 37059B, SHA256 ca17aefd9fa801da4af96ed8735a1735bf93438ec8924cf877edf58521b89edd;
* all-alphabet.md, 8789B, SHA256 4d0393a6185062872628ccd440c4534ea043a44a058331ff98801a1f9a78eb0b.
The parent source and Cheng's prior fixed binary pair theorem/lag mechanism are credited as there. This theorem extends the rank-clock law to merger labels and the FULL population ranked block-frequency paths, not just the final synchronization time. Two independent internal cold mathematical audits passed; priority remains provisional.

## 1. Exact claims

Under the parent theorem, for any prescribed deterministic ordered tuple of k distinct original states, fixed k, identify two indices at time t if their current image under the same random word is equal. Its partition process at time floor(nt) converges in distribution, conditionally in probability over the table, in the Skorokhod J1 topology on each compact time interval, to Kingman's k-label coalescent, with rate 1 for the merger of each unordered current pair of blocks. Thus not only independent exponential rank waiting times but also the exact uniform merger marks are recovered. Conditional law convergence also holds for a uniformly sampled ordered k-tuple of distinct states independent of table and word (averaging over that sample). As usual, no lower uniform law for a tuple adversarially selected after seeing the table.

For the entire [n], let Π_n(t) be the partition into fibers of W_floor(nt). Define N_n(t)=number of blocks, and P_n(t)=(p_{n,1}(t),p_{n,2}(t),...) the descending sequence of block masses |block|/n, padded with zeros. Then for every 0<δ<T<∞,
                (N_n,P_n)|_[δ,T] ⇒ (N_∞,P_∞)|_[δ,T]
conditionally in probability over the table, in D([δ,T], NN × ℓ¹_down) with J1. The target is the number of blocks and ranked asymptotic block frequencies of Kingman's exchangeable coalescent started from infinitely many singleton labels. Equip NN with discrete metric and ℓ¹_down (nonnegative descending sequences of sum one) with the ℓ¹ distance, or bounded equivalents. The assertion is for all alphabet sequences permitted by the uniform safety companion (in particular the exact parent source fixed-r model). At zero time the infinite count is not finite and the full-frequency state is not in this ℓ¹ space, so no convergence through zero in this state space is claimed.

## 2. Pair-specific lag estimate inside a fixed-number partition

Work throughout on the simultaneous good-table events of the parent. Its notation is L=O(log n), A_0=L−1, m=floor(log² n), a_n=(1+1/log n)/n, b_n=(1−1/log n)/n, v_n=o(1), D_n=(log n)^O(1). It establishes:
* pair first-hit lag upper f_L(i)≤a_n;
* pair lag lower f_t(i)≥b_n[q_i(t−L)−v_n q_i(t−2L)] for t≥2L;
* uniform anti-clustering (AC): for every starting set of size≤m, probability that the rank drops by ≥2 units between A_0 and A_0+4L is ≤D_n/n²;
* exact upper first-rank-exit survival (SURV+) from any start and the matching lower from short-window-good starts q_S(L)≥1−γ_n, with γ_n→0 slow enough that L binom(k,2)a_n≤γ_n(1−γ_n). For such starts the block survival ratios q_S((j+1)L)/q_S(jL)≥1−γ_n for all j≥0.

Fix k distinct original labels at a current rank entry, one corresponding to each currently distinct state. The unordered pair e of labels is specified (at later entry these labels can represent the current blocks). Until the first rank exit ξ all k labels remain distinct. Let q(t)=P(ξ>t), f(t)=P(ξ=t). Let f^e(t) be the probability that ξ=t and the only merger at that time is the pair e. Thus simultaneous mergers or a triple merger are not included in f^e. These functions depend on the labeled initial configuration; q does not depend on ordering.

We prove the marked analogue of the parent's total exit inequalities. The upper follows exactly by conditioning at t−L:
          f^e(t)≤a_n q(t−L)                    (t≥L).       (MU)
Indeed if there has been no rank loss up to that time, the images of the two specified labels form a distinct pair; the event of first rank exit exactly L later by that pair implies its next first pair meeting at lag L. Apply the pair bound.

At t=2L, consider the individual first pair meeting event for e. By the pair lower its probability is ≥b_n(q(L)−v_n), since survival of the pair to L is at least survival of the full initial rank to L. Its contribution on ξ≤L is at most a_n(1−q(L)), by conditioning on the exact word history to L (already merged pair cannot contribute; distinct pair uses the lag upper). On ξ>L, unless the first rank exit at 2L consists solely of the merger e, the pair first meeting at 2L would require at least two units of rank decrease AFTER A_0 and BY 2L: either another earlier rank reduction followed by this meeting, or multiple simultaneous merging units. This event is bounded by AC. Therefore
          f^e(2L) ≥ b_n(q(L)−v_n) − a_n(1−q(L)) − D_n/n²
                   ≥ (1/n)[2q(L)−1−ε_n],
where ε_n→0 deterministic and uniform over all labeled configurations, k fixed (indeed for all k≤m). This is the pair-specific version of the parent's rank-exit inequality (V).

Convolve with the killed kernel on ordered distinct labeled configurations for t−2L steps. Its positivity gives
          f^e(t) ≥ (1/n)[2q(t−L)−(1+ε_n)q(t−2L)]
                       for t≥2L.                           (ML)
Using ordered rather than unordered configurations here simply retains the identities of the two original labels through the killed prefix. There is no independence assumption between their words.

For a short-window-good arrangement q(L)≥1−γ_n, the block ratio lower bound gives
 q(t−L)/q(t−1) ≤ (1−γ_n)^−2,
 q(t−2L)/q(t−1) ≤ (1−γ_n)^−3,
for t≥2L. For example compare q's monotone values at the floor and ceiling multiples of L, separated by at most 2 and 3 blocks respectively; all denominators are positive by the lower ratio induction. Also q(t−L)≥q(t−1). Hence MU and ML imply uniformly in all t≥2L and all good starts
          f^e(t)/q(t−1) = (1+o(1))/n.
The parent upper for f(t) gives f(t)/q(t−1)≤(1+o(1)) binom(k,2)/n; summing the mutually disjoint marked lower bounds gives the reverse and shows the multi-unit exit hazard is negligible relatively. Consequently, for t≥2L, conditional on a first rank exit at that time, its mark is any specified unordered pair with probability (1+o(1))/binom(k,2), uniformly. The first 2L waiting steps have total exit probability ≤1−q(2L)≤1−(1−γ_n)^2=o(1). The parent exact exponential waiting law and this uniform mark comparison show that (ξ/n, mark) converges jointly to independent Exp(binom(k,2)) and uniform pair mark. Multiple rank losses have probability o(1); this also follows by summing the negligible relative marked deficit at all late exit times. All bounds are uniform over short-window-good labeled starts.

## 3. Actual successive marked rank entries

The parent §7 proves that, from a prescribed fixed initial set, every visited rank is attained by a single merger with high word probability on good tables, and at each actual next-rank entry, q_current(L)≥1−γ_n with probability tending to one. This is the anti-cluster/conditional-entry argument, not a new assertion of uniformly typical arbitrary starts. It applies to the current labeled blocks just as to unlabeled states; the next rank and short-window probability depend only on those states.

At each entry into rank j, conditional on the actual history, use the uniform marked result of §2 for the labels of the current j blocks, including the identities of those blocks (one can order the blocks by their least original index). The finite choice of mark is the uniform pair of these blocks, independent in the limit of the next exponential waiting time. The future word is i.i.d. after this entry stopping time. The conditional transition-law error tends to zero in word probability on good tables, hence also in conditional mean for bounded tests. Inducting over the at most k−1 successive exit steps gives joint convergence of all holding times and merger labels to Kingman's recursive construction: at rank j independently wait Exp(binom(j,2)) and then choose a uniform unordered pair of the j blocks to merge. A skipped-rank event has probability o(1); arbitrary values assigned to the unused holding/mark slots do not change convergence. For a formal tower argument one may use first hitting times of rank≤j (always increasing stopping times); on hitting a rank <j give the slot zero and a dummy mark, so every earlier slot is measurable at the next entry. The conditional comparison is applied only when the actual rank equals j and its good-start property holds. Bounded product tests determine the joint finite-clock/mark distribution. The finitely many limiting holding times are positive a.s. and have continuous laws; thus piecewise-constant labeled partition paths converge in J1 on any fixed compact time interval, by matching the finitely many jump times and marks (probability of a jump exactly at the chosen right endpoint is zero).

For a uniformly chosen ordered tuple of k distinct original states, independent of the table and word, this convergence also holds after conditioning only on the table and averaging both word and sample. To see the quenched-in-probability statement, fix any bounded continuous path test. For each deterministic ordered distinct tuple the error in its conditional expectation tends to zero in table probability, and by permutation invariance of the random-table model the distribution of that error is the same for every such tuple. It is uniformly bounded, so its mean absolute error over the table tends to zero. Average those means over tuples and apply Markov to the averaged conditional error. This proves the stated conditional convergence for uniform samples, without asserting that all tuples in a realized table are typical simultaneously.

## 4. Rank at a positive time for the full initial population

For each fixed j≥1 define H_{n,j}=inf{t integer: rank of W_t([n])≤j}. Then the parent §8 comparison extends, with the same proof, to
             H_{n,j}/n ⇒ T_j = sum_{h>j} E_h                (HT)
conditionally in table probability, where the E_h are independent rate binom(h,2) exponentials. Here are the details to avoid assuming any prior rank marginal result. For fixed K>j, a fixed K-subset is contained in the full images at all times, so the full first time to rank≤j is at least this sample's first time. The sample holding law from the parent (or §3 here) makes its normalized time converge to ∑_{h=j+1}^K E_h. Conversely (COME) bounds the initial full time σ_{≤K} by Eσ/n≤C(log n/m+1/K). For any actual subset of size≤K, the parent uniform shifted-geometric holding domination applies until rank≤j: by the same conditional-induction/stochastic convolution argument, truncate its dominating sum to h=j+1,...,K. This upper bound is conditional on the history at σ_{≤K}, and its distribution divided by n converges to ∑_{h=j+1}^K E_h for fixed K. Markov for σ>η n and squeeze with K→∞ then η→0 prove HT, since each T_j has continuous law. This uses neither fixed-rank exact lower laws at adverse starts nor a claim of no rank skips at large initial ranks.

The infinite Kingman rank process N_∞(t), t>0, has first time to rank≤j equal in distribution to T_j. One construction is the monotone, consistent family of finite-label Kingman coalescents on [K]; their hitting times of rank≤j converge in distribution to those sums, as above. Their ranks at fixed t are nondecreasing with K; the tail bound P(N_K(t)>M)≤P(T_M>t)≤2/(Mt) ensures the limiting rank finite a.s. Equivalently these are the usual entrance-from-infinity exponential clocks. Hence HT and continuity imply for each fixed δ>0
           N_n(δ) ⇒ N_∞(δ)
conditionally in probability over the table, because P(N_n(δ)≤j)=P(H_{n,j}≤floor(nδ)). In particular these conditional rank laws are tight. The parent's COME also directly bounds the upper tail by C(log n/m+1/M)/δ.

## 5. A finite sample uniformly approximates the full path after δ

Independently of the word and table sample K distinct labels uniformly from [n] (n≥K). Write (N_{n,K}(t),P_{n,K}(t)) for its restricted partition rank and descending block fractions with normalization K (not n). For both full and sample, use the same rescaled time t and word. At every t the sample rank is at most the full rank, because restriction can only remove blocks.

For fixed δ and truncation M, the elementary integer comparison gives
 P(N_{n,K}(δ)≠N_n(δ) | table)
 ≤ E[(N_n(δ)∧M)−(N_{n,K}(δ)∧M) | table]
      + P(N_n(δ)>M | table).
On N_n≤M and unequal ranks the nonnegative difference is at least one. Conditional laws of N_n(δ) and N_{n,K}(δ) converge in table probability to N_∞(δ), N_K(δ), respectively, by §4 and §3. Under the consistent Kingman coupling N_K(δ) increases to N_∞(δ), finite a.s. Therefore the limiting difference of truncated expectations tends to zero as K→∞ for fixed M. First choose M large to suppress P(N_∞(δ)>M), then choose K large. It follows that in the iterated asymptotics n→∞ followed by K→∞, the quenched probability of unequal ranks at δ tends to zero in table probability. If they are equal, every full block at δ contains a sampled label. Each later full block is a union of those blocks, because common-word partitions only coarsen. Thus the sample and full rank processes agree at EVERY time t≥δ, on that event. This avoids a spurious uniform-in-time union bound.

We also approximate frequencies. Conditional on the actual full partition at δ (and word and table), let its B=N_n(δ) blocks have masses p_1,...,p_B. Sample counts X_i of each block are multivariate hypergeometric because the independent K labels are sampled uniformly without replacement. Then E(X_i/K)=p_i and Var(X_i/K)≤p_i(1−p_i)/K. Consequently
 E[∑_{i=1}^B |X_i/K−p_i| | full partition at δ, word, table]
             ≤ sqrt(B/K)
by Cauchy–Schwarz and the variance bound. If B≤M the right side is ≤sqrt(M/K); the remaining event B>M has small conditional probability in the preceding asymptotics.

For every t≥δ, both actual partitions coarsen the δ-blocks; sample masses of any full t-block are exactly the sums of its δ-block sample masses, allowing zeros if a t-block has no sampled label. Full masses obey the same sums. Grouping coordinates is an ℓ¹ contraction, and sorting nonnegative vectors in decreasing order cannot increase ℓ¹ matching distance (elementary rearrangement: for x≤x' and y≤y', |x−y|+|x'−y'|≤|x−y'|+|x'−y|; apply swaps and pad zeros). Therefore pointwise for the entire future interval,
       sup_{δ≤t≤T} ||P_n(t)−P_{n,K}(t)||₁
             ≤ ∑_{i=1}^B |X_i/K−p_i|.
Combining this with rank equality and Markov's inequality proves that for every η>0,
 lim_{K→∞} limsup_{n→∞}
 P_A( P_{W,sample}(d_{J1}((N_n,P_n),(N_{n,K},P_{n,K}))>η | A)>η ) =0,
on D([δ,T],NN×ℓ¹_down). Indeed use the identity time change in the J1 distance, bounded by the uniform state-distance mismatch controlled above. This is a coupling estimate for the actual shared word, not a comparison between independent synchronization experiments. It is stronger than fixed-time frequency approximation.

## 6. Infinite Kingman rank and block frequencies: the limit of finite samples

For completeness, the standard consistent exchangeable Kingman coalescent can be constructed by its finite-label chains: restricted to fewer labels, the current represented blocks have rate 1 per represented unordered pair, regardless of mergers with blocks containing only outside labels; this follows from the finite-label generator acting on functions of the restriction. Thus finite restrictions are consistent (use the elementary finite CTMC uniqueness theorem), and Kolmogorov extension yields a nested family of càdlàg finite-label partitions, defining the exchangeable partitions of NN at each time. At each fixed δ>0 their number of blocks has the monotone finite a.s. limit N_∞(δ) described in §4. After δ only finitely many possible rank losses occur: each merge lowers that finite count, and no new blocks ever appear. The infinite process is thus a finite sequence of actual block mergers on [δ,T] (each merger visible in a sufficiently large finite restriction). The times of its rank changes have no atoms at deterministic endpoints by the hitting laws T_j. 

Every infinite block at fixed δ has an asymptotic frequency a.s. For each fixed i∈NN, its block-membership indicators indexed by j≠i are exchangeable under permutations fixing i; the exchangeable Bernoulli sequence strong law (equivalently elementary de Finetti plus conditional i.i.d. SLLN) yields the frequency limit almost surely. Take a countable intersection over i. Since the number of blocks at δ is finite, the distinct block frequencies sum to one. In fact each is positive a.s.: if the block of fixed i has zero frequency, de Finetti forces all its other-label membership indicators to be zero a.s. on that event, so it is a singleton. By exchangeability the probability a fixed i is a singleton is E[number of globally singleton labels among 1,...,K]/K≤E[min(N_∞(δ),K)/K]→0, since rank finite a.s. Take again a countable intersection. This also verifies that the ℓ¹ mass vector lies in the advertised state space. Later blocks are unions of δ blocks and therefore have the corresponding sums as frequencies. The descending frequency process P_∞ is càdlàg of finitely many jumps on [δ,T].

Under this consistent coupling, for sufficiently large K every δ-block has a representative among the first K labels (each block has a finite least label, and there are only finitely many blocks). Therefore finite-K rank process equals infinite rank thereafter. Their empirical block fractions at δ converge a.s. in ℓ¹ to the true frequencies, by the above limits and finite rank. By exactly the grouping and sorting contraction of §5, the frequency paths converge uniformly on [δ,T]. Thus the finite-K Kingman empirical rank/frequency paths converge a.s. under this coupling, hence in law in J1, to (N_∞,P_∞).

## 7. Completion of conditional path convergence

For each fixed K, §3 provides conditional convergence in table probability of the finite sampled labeled partition paths to the finite Kingman labeled paths on compact intervals; restricting to [δ,T] and mapping to rank plus descending normalized block frequencies preserves J1 convergence at paths with no jump exactly at δ or T and no coincident limiting merger times. These hold a.s. The sample mass/rank vectors are deterministic functions of the finite partition states; alternatively their convergence follows directly by jump-time matching.

Take a bounded Lipschitz test on the path metric. Its difference of conditional expectations between full and sample rank/frequency processes is at most a constant times η plus a constant times the conditional probability that their path distance exceeds η. That probability vanishes in the iterated sense of §5. For fixed K the sampled conditional law converges by §3; then the finite Kingman empirical processes converge as K→∞ by §6. These approximations show that the full conditional expectation of every bounded Lipschitz path test converges in table probability to that under (N_∞,P_∞). This is quenched weak convergence in probability (equivalently convergence in probability of the conditional probability measures in their weak topology; a countable convergence-determining class on this Polish path space and the usual subsequence argument suffice). All double-limit approximations can be taken in the order M large, K large, n large, then η small. No uniform control through t=0 is required or asserted.

This establishes the merger-marked finite-partition law and the full positive-time rank/frequency path law under the exact parent common-word DFA model. It is a single dynamic strengthening of the same named Conjecture 2.7, not a new priority claim; source and Cheng pair method remain as explicitly attributed in the parent.
