# Random DFA synchronization with a common word: quenched Kingman limit for growing alphabets

Two independent internal mathematical/source audits passed; external acceptance and priority unconfirmed. In particular, this is NOT a resolution of the original fixed-alphabet Conjecture 2.7.

## 1. Precise question and theorem

M. Quattropani and F. Sau, “On the meeting of random walks on random DFA,” Stochastic Processes and their Applications 166 (2023), 104225, DOI 10.1016/j.spa.2023.104225, arXiv:2204.02827, https://arxiv.org/html/2204.02827 , §2 (2.1), rows 62–90, defines a random DFA on n states and r letters by independent uniformly random injective maps from the letters to the n states, one row for each state. Its theory takes r≥2 fixed. §2.1.2, (2.9)–(2.10), gives the independent coalescing walk analogue of the Kingman law (via Oliveira's mean-field theorem); Conjecture 2.7, (2.12), asks for quenched common-random-word mean synchronization time asymptotic to 2n. The common word is essential: at each step EVERY current state uses the very same random letter. Distinct particles do not have independent choices of letter, and the DFA is sampled once, not refreshed at each step.

This note proves a growing-alphabet version of the conjecture and the stronger law from (2.9), uniformly over all fixed-size initial sets and also starting from all n states. It also treats the standard DFA model with replacement across letters.

Theorem. Let n→∞, and let the independent random table rows be of either type:
(I) uniformly random injections [r]→[n], with r≤n and r/(sqrt(n) log n)→∞;
(II) each of the nr table cells is independent uniform on [n], with r/(sqrt(n)(log n)^(3/2))→∞ (no upper restriction on r).

Conditional on the entire table, use one i.i.d. uniform sequence of letters. Write S_t for the current image of an arbitrary nonempty initial subset S, K_t=|S_t|, and τ(S)=inf{t:K_t=1}. Then, in probability over the table, for each fixed k≥2, uniformly over all initial sets |S|=k, the successive waiting times of rank in states k,k−1,...,2, divided by n, converge jointly to independent exponentials of respective rates binom(k,2),...,1. The probability of skipping any of these ranks tends uniformly to zero. All positive mixed moments of these waiting times converge as well (assign zero to unvisited ranks).

Moreover, starting from S=[n],
              τ([n])/n ⇒ T = sum_{j=2}^∞ E_j,
where the E_j are independent exponentials of rates binom(j,2). This is quenched weak convergence in probability, and every positive moment converges in probability. In particular
              E[τ([n]) | table]/n → 2,
              Var(τ([n]) | table)/n² → 4π²/3−12.
The synchronization time is finite almost surely in the word for every table in a sequence of events of table probability tending to one. It may be infinite on exceptional tables, so these are NOT unconditional moments of a possibly infinite random variable. Both threshold regimes are sufficient, not asserted necessary.

For type (I), this directly preserves the source's row distribution while varying r; for example it applies to r=n and all r=n^a with 1/2<a≤1. Fixed r remains open here. Type (II) follows the usual independent-cell DFA convention; Cheng, “Polynomial-Time Learning of Random Automata from One Label per Word,” arXiv:2611.32959v1, https://arxiv.org/html/2611.32959v1 , Thm 2 (rows 280–287), already proves the shared-word meeting law for a prescribed pair in the fixed binary independent-cell model, including mean n and the n log n tail, contradicting the original Fish–Reyzin coupled-pair conjecture. Cheng's proof uses a logarithmic-lag killed-pair kernel, not the two-step concentration herein. That prior must be credited; neither our pair law nor a first general refutation of Fish–Reyzin is claimed new. Cheng does not supply the full synchronization law in the regimes stated above.

## 2. One-step statistics, table bounds and a useful choice of scale

For a set T of k distinct states and one random-table letter, the k images are independent uniform states under either model. Put
 p_k = 1−(n)_k/n^k,
 p_k^(2) = probability the rank drops by at least two.
For k≤m≤(log n)^2, uniformly for k≥2,
 p_k = (1+O(k²/n)) binom(k,2)/n,
 p_k^(2) ≤ C k^4/n².
These follow by counting pairs of colliding images: individual probability 1/n, intersections of two distinct equality pairs probability 1/n², including a shared endpoint. Rank drop at least two requires at least two distinct equality pairs. In particular p_k≥c k²/n. All constants here and below are absolute unless marked with fixed k.

For a target set T let C(T) count its letters with collision, and let C_2(T) count the letters with rank drop at least two. Write h(T)=C(T)/r and h_2(T)=C_2(T)/r. The expectation of C(T) over its table rows equals μ_k=r p_k; likewise E C_2(T)=r p_k^(2).

A deterministic uniform bound will be needed. For two distinct rows, their number of coinciding letters has mean r/n. In type (I), for l distinct letters, the conditional probability of each successive match given the previous complete row values exposed is at most 1/(n−l+1). Consequently the lth falling factorial moment of the match count is at most (r)_l/(n)_l≤1. Therefore P(match count≥j)≤1/j!; choosing j=ceil(C log n) and a union bound over n² pairs gives the claimed uniform bound C log n. In type (II), the match count is Bin(r,1/n), so the elementary binomial exponential-moment bound gives uniform max C(r/n+log n) by union bound. Hence with high probability:
 (I) h(T)≤C k² log n/r, every T;
 (II) h(T)≤C k²(r/n+log n)/r, every T.
In (II) also every row and target state occur together in at most C(r/n+log n) cells, by exactly the same binomial tail and union bound over n² row-target pairs. Type (I) has exactly the deterministic bound one for this row-target multiplicity.

Set A_n=r/(sqrt(n)log n) in (I), and A_n=r/(sqrt(n)(log n)^(3/2)) in (II). Let
 ω_n=min(sqrt(A_n), log n),  m=floor(ω_n log n).
For sufficiently large n, m≥2, m≤(log n)^2, m/log n→∞. In both types the uniform one-step h(T) for k≤m tends to zero. Call the table event just established B_n.

## 3. Row-local collision-count moment estimates

We need concentration not of one-step collision rate (which can fluctuate wildly) but of the mean collision rate reached from a set after one noncolliding step. We first state exact estimates for C(T) and C_2(T) using only the rows of T.

(A) In both models
 E C(T)^2 ≤ C(μ_k+μ_k²)   for 2≤k≤m.
For (II), C(T) is binomial. For (I), reveal two prescribed distinct letters in the k rows sequentially. At the second letter each unexposed row value is uniform on a set of n−1 elements, independent across rows conditional on the first complete values. The probability of any match is at most binom(k,2)/(n−1). Thus E[C(C−1)]≤r(r−1)p_k binom(k,2)/(n−1)≤C μ_k². The required bound follows.

(B) For each fixed k, in (I) there is an absolute small positive s_0 and a constant C_k such that, for |s|≤s_0,
 log E exp(s(C(T)−μ_k)) ≤ C_k s² μ_k.
In (II) this holds uniformly in r (with universal C_k) directly by the binomial generating function.

Here is a full verification for (I), avoiding any claim of independence across letters. For l≤floor(n/2), sequentially reveal the l complete letter slots in the k rows. Conditional on previous slots, the probability of a collision at the next slot is at most binom(k,2)/(n−l+1)≤2 binom(k,2)/n. Therefore
 E(C)_l ≤ (r)_l (2 binom(k,2)/n)^l ≤ (C_k r/n)^l.
Let b=floor(n/2). If r<b, C≤r<b automatically; otherwise P(C≥b)≤(C_k r/n)^b/b!≤C_k^b/b!, which is superexponentially small in n. For fixed t>0, expanding (1+(e^t−1))^C and truncating to l<b gives
 E[e^{tC}−1]≤exp[C_k(r/n)(e^t−1)]−1 + e^{tr} P(C≥b) = O_{k,t}(r/n).
The inequality follows because when C<b the polynomial expansion is complete and when C≥b the overcount left out is at most e^{tr}; the latter term is o(r/n) since r≤n and r≥2. Since μ_k≈binom(k,2)r/n, the bound is O_k(μ_k). For fixed s_0, pointwise C²e^{s_0 C}≤C_{s_0}(e^{2s_0 C}−1) for integer C≥0. Taylor's formula for e^{sC} about s=0 consequently gives E e^{sC}≤1+sμ_k+O_k(s²μ_k) for |s|≤s_0. Taking the logarithm (log x≤x−1) and subtracting sμ_k proves (B).

(C) For each fixed k and fixed small positive s_0,
 log E exp(s_0 C_2(T)) ≤ C_k r/n².
For (II) this is binomial. For (I), each rank-drop-two event requires two distinct collision pairs. Conditional on the previously exposed l−1 slots, each row value is independent uniform on a subset of size n−l+1. If the pairs have disjoint endpoints, the two matches each have conditional probability at most 1/(n−l+1), independently; if they share an endpoint, condition on the shared value and use independent other rows. The bound on the specified two matches is 1/(n−l+1)^2 in either case. Union over O(k^4) choices. The factorial-moment bound is hence E(C_2)_l ≤(C_k r/n²)^l for l≤n/2. Expanding as in (B), with tail P(C_2≥b)≤(C_k r/n²)^b/b!, proves (C), since the remainder e^{s_0r} times this tail is o(r/n²).

All row-local statements also hold for specified pair mergers rather than any collision. They are not yet statements about random target sets sampled from the same table; the next step addresses precisely that dependence.

## 4. Two-step killed hazard, uniformly over starting sets

For a deterministic S of k states, let F_a(S) be its image under letter a. Define its killed one-step kernel Q_k, on distinct k-subsets, by
 Q_k(S,T)=r^(-1) #{a:F_a(S)=T, |T|=k}.
Thus Q_k is substochastic; Q_k h(S) is the probability that the first step preserves rank k and the second step decreases it.

Condition on ALL table rows belonging to S, so the first-step targets are deterministic. Keep only letters a with |F_a(S)|=k and F_a(S)∩S=∅. Let I be this index set and R=|I|. For kept letters a, put T_a=F_a(S). The rows outside S remain mutually independent with the original type (I) or (II) law; in particular C(T_a) has its unconditioned law. Distinct kept letters need not give disjoint sets, nor even distinct sets. Form the dependency graph on the kept LETTER INDICES, joining them if their target sets intersect. Independent sets of that graph give independent variables C(T_a) (because they involve disjoint table rows).

In (I), each target state belongs to at most k such letter sets, since each one of the k initial rows visits that target at most once. The graph can therefore be greedily colored with D≤k²+1 colors. In (II), conditional on the original rows satisfying the row-target multiplicity bound from B_n, each target belongs to at most Ck(r/n+log n) letters, so D≤C k²(r/n+log n) (enlarging D to integer). The number of discarded letters because their target hits S is at most k² in (I), respectively C k²(r/n+log n) in (II). The number discarded due to first-step collision is C(S). On the appropriate local initial-row conditions, which hold simultaneously for all S on B_n, R/r=1−o(1) uniformly 2≤k≤m.

We can condition on each exact row sample in S satisfying these LOCAL properties. The remaining rows remain independent. We do not condition on the entire global event B_n when applying concentration; we only intersect with it later. This distinction is crucial.

Here is the elementary exponential-moment bound using the dependency coloring: if X_a is any function of the rows of T_a with common mean μ, then for any real θ for which the mgf exists,
 log E exp[θ(sum_{a∈I} X_a−Rμ) | rows S]
 ≤ (R/D) log E exp[D θ(X−μ)].
Indeed, apply Hölder with exponent D to the class-wise exponential product, then independence within each color class. D may be increased and padded with empty classes if necessary. A corresponding uncentered bound holds without subtracting means. This proves concentration despite all the overlap between reused target rows.

### 4.1 Uniform lower bound for all k≤m

For X=C(T), by (A) and e^(−sX)≤1−sX+s²X²/2 for s≥0, we have
 log E e^(−sX)≤−sμ_k + C s² μ_k(1+μ_k).
Take s=c_0/(1+μ_k) with c_0 sufficiently small. Hölder with θ=−s/D and Chernoff show
 P(sum_{I} C(T_a)≤R μ_k/2 | rows S)
 ≤ exp[−c R μ_k/(D(1+μ_k))].
On the local conditions R≥r/2, so uniformly k≤m this exponent in magnitude is at least
 (I): c r²/(n+r m²),
 (II): c r²/[(r+n log n)(1+r m²/n)].
To see this, μ_k≈r k²/n and substitute the stated D bound. Type (II) formula follows upon multiplying the expression by n.

Both lower bounds are much larger than m log n. For (I), the reciprocals split into n/r² and m²/r; the respective comparisons r²/(n m log n)→∞ and r/(m³ log n)→∞ follow from the definition of m, A_n and r≫sqrt(n)log n. For (II), expand the denominator into r+n log n+r²m²/n+r m² log n: comparing each term with r²/(m log n) reduces to r≫m log n, r²/(n log n m log n)→∞, n≫m³ log n, and r≫m³(log n)². All follow from m≤log² n and A_n→∞ (the second requires the stated m choice). Union over at most sum_{k≤m} n^k starting sets is now valid. Thus with high table probability, simultaneously for all 2≤k≤m,
 Q_k h(S)≥ r^(−2) sum_I C(T_a)≥ c k²/n.
The normalization r^(−2) is exactly first-letter probability 1/r times second-letter collision probability C(T_a)/r.

### 4.2 Exact uniform one-collision hazard at a fixed k

For fixed k, use (B) in the conditional coloring inequality. If ε_n decreases sufficiently slowly to zero, the two-sided Chernoff bound for the kept sum, centered at R μ_k, gives
 P(|sum_I C(T_a)−R μ_k|>ε_n R μ_k | rows S)
 ≤2 exp[−c_k ε_n² R μ_k/D].
For example take any ε_n→0 such that ε_n² r²/(n D_max log n)→∞, where D_max=k²+1 for (I) and Ck²(r/n+log n) for (II). The ratios without ε_n² diverge under the assumed r regimes. A union bound over n^k initial sets gives exact uniform concentration. Since R/r→1,
 r^(−2) sum_I C(T_a)=(1+o(1))p_k.

What about the discarded target sets? First-letter collisions are killed and contribute zero to Q_k h. The other discarded targets meet S; by B_n their total contribution is at most
 (I): (k²/r) max_{|T|=k} h(T) = O_k(log n/r²)=o(1/n),
 (II): [Ck²(r/n+log n)/r] max_{|T|=k} h(T)
      =O_k((1/n+log n/r)²)=o(1/n).
This is a deterministic bound and does not assume those targets have independent rows. We conclude, uniformly over all S of size fixed k,
                  Q_k h(S)=(1+o(1))binom(k,2)/n.                 (H)

### 4.3 Negligible multi-merger hazard at a fixed k

For X=C_2(T), (C) and uncentered Hölder with θ=s_0/D show
 P(sum_I C_2(T_a)> ε_n r²/n | rows S)
 ≤ exp[−s_0 ε_n r²/(Dn) + C_k Rr/(D n²)].
Choose ε_n→0 sufficiently slowly that ε_n r²/(D_max n log n)→∞ and ε_n n→∞. Then union over n^k gives sum=o(r²/n). Discarded non-killed targets are bounded as above since h_2≤h. Thus uniformly for fixed k,
                  Q_k h_2(S)=o(1/n).                           (M)

For fixed finite K, all events (H) and (M) can be intersected for 2≤k≤K. No countable intersection at each n is needed; take K fixed and then K→∞, or use a slow diagonal.

## 5. Fixed-number synchronization, and the exact rates despite nonuniform one-step hazards

Fix a good deterministic table from (H), (M) and B_n at a fixed k. Start at an arbitrary k-subset S. Let ξ_k be the first exit time from rank k, q(t)=P_S(ξ_k>t), and f(t)=P_S(ξ_k=t). Then q(0)=1 and f(1)=h(S)=o(1) uniformly. For t≥2,
 f(t)= (Q_k^(t−2) Q_k h)(S).
By positivity of the substochastic kernel, (H) gives
 (1−δ_n)p_k q(t−2) ≤ f(t) ≤ (1+δ_n)p_k q(t−2),
where δ_n→0 uniformly in S. Meanwhile q(t−1)≥(1−h_max)q(t−2), with h_max=o(1). Hence the conditional exit hazard for steps t≥2 lies uniformly between (1−δ_n)p_k and (1+δ_n)p_k/(1−h_max). No mixing approximation beyond the lag-two identity is needed. Iterating the scalar survival ratios,
 ξ_k/n ⇒ Exp(rate binom(k,2))
uniformly over starting sets, with exponential tail uniformly on the n time scale. This also gives uniform all positive moment convergence.

A rank drop of at least two at the first step has probability at most h_max=o(1). For t≥2, its probability at the exit step t equals (Q_k^(t−2) Q_k h_2)(S), bounded by o(1/n) q(t−2). The total is o(1/n) Eξ_k=o(1). Thus exit is a single merger with uniform probability 1−o(1).

After exit, the current subset can be arbitrary and table-dependent. Conditional on history, the future word is still independent i.i.d., so the uniform estimates apply again. For any fixed k, apply induction through each of k−1 ranks. The uniform conditional Laplace transforms at each visited rank converge to those of the corresponding independent exponential, and the probability of any skipped rank tends to zero by a finite union bound. One may formalize joint convergence by successive conditioning on the past rank exits, using products of bounded continuous functions of the holding times, or bounded Laplace transforms. Uniform exponential tails and Hölder give mixed positive-moment convergence, including the zero convention for skipped ranks. The result holds even for initial subsets chosen as a measurable function of the table.

## 6. Coming down from infinity for the actual common-word process

The rank process is not itself assumed Markov; its subset-valued chain is. Work on good tables of §4.1. For any S with 2≤k≤m, after two fresh letters the expected rank decrease is at least Q_k h(S)≥c k²/n. For any k≥m, partition the initial (distinct) states into floor(k/m) disjoint blocks of size m and a remainder. The image of their union under the SAME two-letter word is the union of their images. Thus the total rank decrease is at least the sum of block rank decreases, pointwise, without any independence between these blocks. Conditional expectation gives
 E[K_t−K_{t+2} | S_t=S]≥c k m/n    for k≥m
because floor(k/m)≥k/(2m). The two-step chain is monotone in rank.

Let σ_m be the first two-step-chain time at which rank≤m. Before σ_m, conditional drift of log rank satisfies
 E[log K_{2j}−log K_{2j+2} | S_{2j}]≥ E[(K_{2j}−K_{2j+2})/K_{2j} | S_{2j}]≥ c m/n.
The first inequality is log x−log y≥(x−y)/x for 1≤y≤x. Stop at σ_m∧L and telescope; log rank∈[0,log n]. Then monotone convergence L→∞ gives Eσ_m≤C n log n/m. In ordinary one-step time this is o(n).

For any fixed K≥2 and current rank≤m, stop each dyadic stage going from rank≤2j to rank≤j (for j≥K). Prior to stopping, the expected two-step decrement is ≥c j²/n. Stopping and telescoping the rank, initially at most 2j, gives expected duration at most C n/j two-step units (overshoot poses no problem because rank nonnegative). Choose dyadic j=K,2K,4K,... up to m; the initial last stage can be shortened, and stages already passed can be skipped. Their sum is ≤C n/K. Consequently, uniformly over every starting subset, if σ_{≤K} is the first ordinary time to reach rank≤K,
               Eσ_{≤K}/n ≤ C(log n/m+1/K).                    (D)
Using K=2 and the fixed-k result for the final pair gives a uniform expectation bound Eτ(S)≤C n for ALL starting sets. The constants can be fixed deterministically on an event of table probability tending to one.

In fact there is a uniform exponential tail:
 P_S(τ(S)>j Bn)≤2^(−j), j≥1,
for a sufficiently large fixed B (round Bn upward). Indeed Markov inequality gives the j=1 bound uniformly by the expectation estimate; conditional on the actual subset after each block, and using independence of future letters and the uniform expectation bound for all subsets, iterate. This verifies uniform integrability of every moment on the good tables (and finiteness a.s.). Note that neither an annealed drift nor an assumption of independently evolving block images suffices here; the preceding drift is a deterministic quenched statement on good tables.

## 7. Full synchronization limiting law

Fix K. A fixed K-subset is contained in [n] and all its images remain contained in the full images under the same word. Thus τ([n])≥τ(S_K) pathwise, whose normalized law tends to T_K=sum_{j=2}^K E_j uniformly on good tables.

For the opposite direction, by (D) the probability that σ_{≤K}>δ n is at most C(log n/m+1/K)/δ. At this stopping time, pad the current nonempty subset to some K-subset (unless already K) by a deterministic rule depending on table and current set. Under the same future i.i.d. word, the extra time for the current set is bounded by synchronization time for the padded set. The latter normalized law converges uniformly to T_K conditional on all past. For each bounded time x and each fixed δ>0,
 limsup_n P_table(τ([n])/n>x) ≤ P(T_K>x−δ)+C/(Kδ)
in the sense of a uniform upper bound up to deterministic o(1) on the events in §§4–6. The lower tail inequality from S_K is analogous. Since E_j are independent and sum E E_j=2, T_K increases to finite T a.s.; T has a continuous law (independent E_2 is continuous). Take K→∞, then δ→0 to conclude weak convergence to T in table probability. This argument does not require the process to hit every very large rank or the time to K to be identical to the corresponding sum of Kingman waiting times.

The uniform exponential tail in §6 gives all positive-moment convergence by truncation, in probability over tables. Independence of the exponentials gives
 E T=∑_{j≥2} 2/[j(j−1)]=2,
 Var T=4∑_{j≥2} 1/[j²(j−1)²]
      =4∑_{j≥2}(1/j²+1/(j−1)²−2/[j(j−1)])
      =4(2ζ(2)−3)=4π²/3−12.
Also E exp(−sT)=∏_{j≥2} binom(j,2)/(binom(j,2)+s), s≥0.

## 8. Prior/duplicate gates and limitations

Direct source read: arXiv:2204.02827 HTML §2 lines 62–90 verifies there are no repeated row targets (injective rows), and lines 159–190 verify (2.9) independent-walk Kingman law and literal Conjecture 2.7 common-word mean. Source's asymptotic line 90 explicitly fixes r, so this note is NOT a full literal resolution; it establishes a large-class growing-alphabet theorem.

Direct current related paper read: arXiv:2611.32959v1 Thm 2 establishes prescribed binary independent-cell pair law and refutes Fish–Reyzin, and notes a pair deliberately selected for identical rows meets on first letter. Our uniform start property in the stated growing-alphabet range does not claim it at fixed r. The Cheng logarithmic-lag method and independent-walk Kingman prior are credited. The literature on shortest reset words (e.g. Nicaud; SODA 2023 “Short Synchronizing Words for Random Automata”) concerns existence of selected short words, not distributions of uniform common words. MathDB https://mathdb.com/p/354191/random-dfa-synchronization-time-mean-field-conjecture records Conj2.7 without a solution at access; registry absence is not proof of priority. Searches of the contemporary literature for Quattropani–Sau synchronization Kingman growing alphabet, random automata common word Kingman many letters, and Conj2.7 did not locate an exact prior growing-alphabet theorem. Searches of current repository main for "Quattropani Sau synchronization" and "random DFA Kingman" returned no files, and "synchronizing random word" returned only unrelated Grimmett–Holmes coupling and other packets (current returned public blob revision 58ca3d53c4347c8c1125fe06d3bef54adf70a688). Independent current prior review remains provisional; direct specialty registry coverage incomplete. Priority is provisional; no claim that absence of search matches establishes novelty.

The contribution is the two-step killed-kernel concentration from independent rows after conditioning on the original set, careful deterministic exclusion of intersecting rows, and uniform coming-down from infinity under the real common word. This gives a broad growing-alphabet quenched theorem in a regime where one-step pair hazard need not concentrate, even in the literal injective-row model. No fixed-r result, no necessary lower threshold, no actual Cesaro convergence of exceptional-table expectations, no shortest-reset-word optimization, and no external acceptance/Lean claim.
