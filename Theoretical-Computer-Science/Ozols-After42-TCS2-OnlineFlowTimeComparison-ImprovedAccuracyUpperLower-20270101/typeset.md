# Improved accuracy dependence for comparison-based nonclairvoyant flow-time scheduling

Blake Stone — January 1, 2027

## Abstract

Ozols's December 2026 solution of After42 tcs-2 gives a deterministic unit-speed online scheduler with flow time within a factor \(1+\varepsilon\) of optimal using \(O(n/\varepsilon^2)\) comparisons of remaining processing times. His §3.4 explicitly asks whether the known \(O(n/\varepsilon)\) comparison bound for simultaneous releases extends to arbitrary release times. We implement exactly the same scheduling rule with \(O(n/\varepsilon)\) comparisons, improving the dependence by one power while inheriting its full flow guarantee and its lack of advance knowledge of the number of jobs. A doubling-epoch cache of low-ranked waiting jobs eliminates repeated global selection in unsuccessful refill stages. Complementarily, we prove that at least \(\Omega(n\log(1/\varepsilon))\) comparisons are necessary in the uniform near-optimal guarantee, even for randomized schedulers with an expected comparison budget and all release times zero. To make the sorting information lower bound valid despite free completion observations and arbitrary preemption, we show that sufficiently good schedules have their entire completion sequence determined by the comparison transcript alone. For simultaneous releases, a separate balanced rank-partition algorithm achieves \(O(n(1+\log(1/\varepsilon)))\) queries, matching the logarithmic lower dependence in the uniform all-input bound. A separated-batch extension gives the \( \Omega(n\min\{\log n,\log(1/\varepsilon)\})\) lower bound for every sufficiently large general-release problem size. The remaining general-release logarithmic-versus-inverse-linear accuracy gap is not resolved.

## 1. Model and statements

Jobs \(j\) arrive at real times \(r_j\ge0\), each with an unknown positive processing requirement \(p_j\). One unit-speed machine may preempt without cost; no processing time is revealed until completion. The scheduler observes its own service \(a_j(t)\) given to each released job and the completions. An instantaneous ternary query compares \(p_i-a_i(t)\) and \(p_j-a_j(t)\) for two released unfinished jobs. Queries cost no machine time. The objective is total flow time
\[
F_A(I)=\sum_j(C_j^A-r_j).
\]
The clairvoyant optimum is \(\operatorname{OPT}(I)\). This is exactly After42 tcs-2, original online-algorithms-q09.

Ozols [O, Theorem 3.1, printed pp. 4–8] gives a deterministic scheduler not told \(n\), with approximation \(1+\varepsilon\) using at most \(5298n/\varepsilon^2\) comparisons for \(0<\varepsilon\le1\). He proves more directly that for every integer \(d\ge6\) a particular front scheduler has flow at most \((d-1)/(d-5)\) times that of every competing schedule. The source explicitly does not claim the dependence on \(\varepsilon\) is optimal. More precisely, §3.4, printed p. 11, cites the known \(O(n/\varepsilon)\) comparison bound for simultaneous releases and asks whether this is true in general. Theorem 1 below answers that exact question affirmatively.

**Theorem 1.** For \(0<\varepsilon\le1\), Ozols's front scheduler can be implemented using at most \(4000 n/\varepsilon\) comparisons, without knowledge of \(n\), while preserving its complete scheduling decisions. Thus a deterministic unit-speed online scheduler with the same model has
\[
F_A(I)\le(1+\varepsilon)\operatorname{OPT}(I)
\]
on every instance and the stated linear-in-inverse-accuracy comparison bound.

**Theorem 2.** There exist absolute constants \(c>0,\varepsilon_0>0\) such that for every \(0<\varepsilon<\varepsilon_0\), an integer \(n=\Theta(\varepsilon^{-1/3})\) has the following property. Any online scheduler satisfying \(\mathbb EF_A(I)\le(1+\varepsilon)\operatorname{OPT}(I)\) on every \(n\)-job instance, even one told \(n\) and a multiset of all processing lengths in advance, must make at least
\[
c n\log(1/\varepsilon)
\]
comparisons in expectation on some such instance. All jobs in the hard instances arrive at time zero. In particular any all-instance, all-seed comparison cap must be at least this large.

**Theorem 5 (simultaneous releases).** If all \(n\) jobs share a release time, a deterministic nonpreemptive scheduler using only the permitted residual comparisons achieves the same \(1+\varepsilon\) factor with at most
\[
O\!\left(n\left[1+\min\{\log n,\log(1/\varepsilon)\}\right]\right)
\tag{S}
\]
comparisons for \(0<\varepsilon\le1\), with an absolute constant. In particular this is \(O(n(1+\log(1/\varepsilon)))\), and Theorem 2 shows the logarithmic accuracy dependence is optimal in the uniform bound over all sizes.

Equivalently, for the uniform all-input approximation problem, the worst-case expected number of queries per job is bounded below by order \(\log(1/\varepsilon)\) as \(\varepsilon\downarrow0\), and Theorem 1 bounds it above by order \(1/\varepsilon\). Neither is stated as the exact optimal dependence.

## 2. The existing front rule and its accounting

For clarity, we describe the portion of Ozols's scheduler implemented differently; the rule itself and competitive analysis are from [O, §3.2].

At every operation use a strict total order \(\prec\) on the present jobs given by remaining work, breaking ties by the job identifier. One ternary comparison determines this order for any pair. The scheduler maintains an unsorted front \(F\), on whose smallest-identifier member it works, and a stack of unsorted waiting sets \(W_0,W_1,\ldots\). The anchor \(b_i\) of \(W_i\) is the least job of \(W_i\cup W_{i+1}\cup\cdots\), or the formal symbol \(\infty\) if this union is empty. All anchors are remembered and are nondecreasing down the stack. Front jobs are smaller than the top anchor.

If a release occurs with no present job, the new job starts the front. Otherwise it is compared to the top anchor. A larger job joins \(W_0\); a smaller job joins the front. Let \(f_0\) denote the front size at its formation. If the \(f_0\)-th new job joins this front, interrupt: of the \(z=|F|\) jobs, the \(\lceil z/d\rceil\) smallest become a new front and the rest a new waiting set on top, with its least job the new anchor. Only the front is served; its service preserves the order relations to the waiting stack. Completions precede releases at equal times, and releases are handled one at a time.

When the front empties but jobs remain, there is a *refill*. Take the top waiting set as \(Z\); discard empty sets until a nonempty \(Z\) is available. The following stages then occur, with \(z=|Z|>0\) and \(k=\lceil z/d\rceil\).

1. Find the \(k\)-th smallest job \(v\) in \(Z\). Start \(U=\varnothing\).
2. While the anchor \(b\) of the next waiting set \(W\) satisfies \(b\prec v\), take that set from the stack. If \(|U|+|W|<z/d\), add \(W\) to \(U\) and continue. Otherwise that set \(W\) *triggers*, and the loop stops. No next set uses anchor \(\infty\).
3. In case **A**, no set triggers: use the jobs \(j\preceq v\) of \(Z\cup U\) as the new front, and put the other jobs of \(Z\cup U\) on top as a new waiting set. The new top anchor is the minimum of its own jobs and the anchor of the remaining stack.
4. If a set triggers, form \(G=\{j\in Z\cup U:j\prec b\}\). In case **B**, \(|G|\ge z/(2d)\): use \(G\) as the new front; merge all other jobs of \(Z\cup U\) and the triggering set \(W\) into a new top waiting set, whose anchor is \(b\).
5. Otherwise, case **C**, \(|G|<z/(2d)\): start another stage with \(Z\leftarrow Z\cup U\cup W\).

During a refill no actual service or release intervenes, so the order \(\prec\) is fixed throughout its stages. In case C the next size is \(z'=z+\Delta\) with
\[
\Delta=|U|+|W|\ge z/d,\qquad |U|<z/d.
\tag{1}
\]
In particular \(\Delta\ge1\), and \(z'\ge(1+1/d)z\). At a terminal stage (A or B) its size \(z_{\rm end}\) and the resulting front formation size satisfy
\[
f_0\ge z_{\rm end}/(2d).
\tag{2}
\]
Indeed A includes the first \(k\) jobs of \(Z\); B is defined by the displayed cutoff.

We use the following parts of Ozols's accounting [O, Lemmas 3.3–3.4 and proof of Theorem 3.1]. First, the rule above yields \(F_A(I)\le (d-1)F_S(I)/(d-5)\) for every competing schedule \(S\). We do not reprove that competitive assertion; the implementation below leaves every choice and strict-order cutoff unchanged. Second, the sum of all front formation sizes satisfies
\[
\sum f_0\le2n.
\tag{3}
\]
Every completed front either empties, so at least its formation size many jobs finish during its lifetime, or ends by an interrupt, for which exactly its formation size many new jobs joined. Each job is released and finishes just once. Third, across all refills the waiting sets taken from below the top while testing anchors correspond to sets placed below the top by interrupts; the total number of such taken sets is at most the number of interrupts, at most \(n\). These are the extra anchor comparisons separately counted by [O, printed p. 8]. At most one final loop test per stage must also be counted.

The source uses deterministic linear selection and partition, costing at most \(s z\) comparisons on \(z\) distinct ordered keys with \(s=7\), by its cited Blum–Floyd–Pratt–Rivest–Tarjan selection bound plus partition comparisons. We use that same primitive: selecting the smallest \(K\) elements as an unsorted set (and identifying the \(K\)-th), or just the \(K\)-th element, costs at most \(7z\). All keys are distinguishable by the fixed identifier tie-break even if remaining works are equal. The cost counts only actual residual comparisons; identifiers, formal anchors \(\infty\), copying list members and testing cardinalities need none.

Ozols's implementation repeatedly selects from the full \(Z\) in case C, costing order \(z\) per stage. Summing over successive \(1+1/d\) growth leads to order \(d z_{\rm end}\) cost per refill and hence order \(d^2n\) total. We replace this accounting by a single linear-in-\(z_{\rm end}\) implementation.

## 3. Doubling-epoch low-rank cache

**Lemma 3 (refill implementation).** With the same exact front rule, a refill with last nonempty stage size \(z_{\rm end}\) can be performed with at most \(90z_{\rm end}\) comparisons, apart from one per waiting set actually taken from below the initial top during the refill. Empty discarded sets need no selections.

At the first nonempty stage start an epoch with start size \(z_0=|Z|\), and set
\[
K=\lceil2z_0/d\rceil.
\tag{4}
\]
Because \(d\ge6\) and \(z_0\ge1\), \(1\le K\le z_0\). Make a cache consisting of exactly the \(K\) smallest jobs of \(Z\), unsorted. If a case C merge produces size \(z'\ge2z_0\), begin a new epoch with start size \(z'_0=z'\) and rebuild the cache from its entire \(Z'\). Otherwise remain in the epoch. At every stage within its current epoch, \(z_0\le z<2z_0\), and therefore
\[
k=\lceil z/d\rceil\le K.
\tag{5}
\]
The cache contains the exact \(K\) smallest jobs of the currently accumulated \(Z\), not a sample, approximation or order-statistic estimator.

At a stage, compute the \(k\)-th smallest \(v\) by selection in the cache alone, at cost at most \(7K\). The result is exactly the original \(v\) by (5). Perform the original anchor loop unchanged. If a set triggers, its anchor satisfies \(b\prec v\); thus every job of \(Z\) smaller than \(b\) is among the \(k-1\) jobs of \(Z\) strictly preceding \(v\), all in the cache. Comparing cached jobs and the \(|U|\) added jobs to \(b\), at cost at most \(K+|U|\), therefore determines the exact set \(G\) that would have been obtained by scanning all of \(Z\cup U\). This determines the same A/B/C outcome as the original rule.

For a C-stage within an epoch, put \(Y=U\cup W\), of size \(\Delta\), disjoint from \(Z\). The \(K\) smallest jobs of \(Z\cup Y\) lie in the old cache union \(Y\): each discarded job in \(Z\) already has at least \(K\) strictly smaller jobs in \(Z\) alone. Thus a single linear selection on the \(K+\Delta\) listed keys updates the cache exactly. If this merge instead starts a new epoch, rebuild from the new entire \(Z\), as specified above. The actual \(Z\) list is retained in both cases, and cached membership is merely an auxiliary data structure; no waiting jobs or comparison relationships are discarded from the actual schedule.

On terminal A, the original front is exactly the \(k\) smallest of \(Z\) plus those \(U\)-jobs at most \(v\). On terminal B it is exactly \(G\). We may make a final full scan if convenient to realize the new stack and find the new anchor. In B the anchor is already known to be \(b\) by the source rule and no scan of the triggering set \(W\) is required even if \(W\) is much larger than \(Z\). These actions yield the identical front set and waiting sets, with the identical named anchors, as the unmodified implementation. Retaining the source's rule of working on the smallest-identifier member of \(F\) therefore leaves the entire service trajectory unchanged. In particular no timing or tie-breaking change is being used to inherit the competitive guarantee.

Here is the comparison accounting. Let the successive epoch start sizes be \(z_{0,1},\ldots,z_{0,J}\). They at least double and never exceed \(z_{\rm end}\); hence their sum is at most \(2z_{\rm end}\). All epoch-cache constructions including the initial one cost at most \(14z_{\rm end}\).

For a C-stage, (1) and (4) imply
\[
K\le 2z_0/d+1\le2z/d+1\le3\Delta,\qquad |U|\le\Delta.
\tag{6}
\]
The selection of \(v\) and determination of \(G\) cost at most \(8K+|U|\le25\Delta\). A cache update within an epoch costs at most \(7(K+\Delta)\le28\Delta\). When a new epoch begins, the full cache rebuild belongs to the previous epoch-construction accounting instead. A single terminating anchor comparison for the stage, if not already counted as the comparison that took a set, costs at most \(1\le\Delta\). Thus these C-stage costs are at most \(54\Delta\) per stage, in addition to the epoch constructions and comparisons for actually taken waiting sets. The sum of all C-stage growth increments is exactly \(z_{\rm end}-z_{\rm first}\le z_{\rm end}\).

In the terminal stage, \(K\le z_{\rm end}\) and \(|U|<z_{\rm end}/d\le z_{\rm end}\). Selecting \(v\) uses at most \(7z_{\rm end}\) comparisons. Forming \(G\) if it triggers, or classifying \(Z\cup U\) relative to \(v\) if it does not, uses at most \(2z_{\rm end}\) additional comparisons. Finding the new top anchor in A uses at most \(2z_{\rm end}+1\) comparisons (scan the leftover part of \(Z\cup U\) and compare to the stored next anchor); B requires none, as noted. Allow one final anchor test beyond the actual taken-set tests. These terminal costs are at most \(13z_{\rm end}\), using \(z_{\rm end}\ge1\).

Therefore the total, excluding the counted tests for actually taken sets from below the initial top, is at most \((14+54+13)z_{\rm end}=81z_{\rm end}\le90z_{\rm end}\). Empty sets discarded before a stage need no selection, and a taken set's stored anchor is queried at most once on the loop iteration that takes it. This proves the lemma.

The key amortization is from exact incremental minimum-set maintenance: before the next doubling, every C-step adds at least as many new keys, up to a constant, as the cache holds. That is why the repeated selections can all be charged to new insertions, rather than spending linear time in the entire previous \(Z\).

## 4. Proof of Theorem 1

Release comparisons cost at most \(n\). The source's interrupts cost at most \(2(s+1)n=16n\): \(z\le2 f_0\) when a front is interrupted by its \(f_0\)-th joining release; each such interrupt requires at most \(sz\) for selection and partition and at most \(z\) for its new anchor; the sizes \(f_0\) charged specifically to such interrupts sum to at most \(n\) because each new joining release is charged once. These operations are unchanged.

By Lemma 3 and the source's taken-set accounting, all refills together cost at most \(90\sum z_{\rm end}+n\). Equations (2) and (3) give
\[
\sum_{\text{refills}}z_{\rm end}\le2d\sum_{\text{refill fronts}}f_0\le4dn.
\]
The total query count is at most
\[
(360d+18)n.
\tag{7}
\]
This allowance is conservative; the exact constants of the original unmodified implementation are not needed beyond its primitive selection bound and unchanged event accounting.

Choose \(d=5+\lceil4/\varepsilon\rceil\). Then \(d\ge9\), \(d\le10/\varepsilon\) for \(0<\varepsilon\le1\), and
\[
\frac{d-1}{d-5}=1+\frac4{d-5}\le1+\varepsilon .
\]
The bound (7) is at most \(3618n/\varepsilon<4000n/\varepsilon\). By Lemma 3 the actual choices of front sets, anchors, and waiting-stack partitions are unchanged, so the flow-time guarantee follows directly from [O, Theorem 3.1 and its proof]. No knowledge of the final \(n\), any processing requirement or any processing-time ratio is required. This proves Theorem 1.

## 5. Comparison lower bound despite free completion observations

We give a lower bound for the uniform accuracy dependence, rather than the already known linear-in-\(n\) necessity at fixed competitiveness.

Consider \(m\) jobs all released at time zero whose processing lengths are a hidden permutation of the known multiset
\[
\ell_j=1+j/m,\qquad j=1,\ldots,m.
\tag{8}
\]
The scheduler may be told this multiset and \(m\). The labels carrying its distinct lengths are unknown.

For a schedule with finite flow time, index jobs by their order of completion, breaking any completion-time ties arbitrarily. Write \(i\prec_C j\) if job \(i\) is earlier in that order. Denote by \(a_j(C_i)\) the amount of service given to \(j\) by the time \(i\) completes. Work on a job after its completion is unnecessary; if a schedule idles, its idle time contributes a nonnegative amount to flow. A pairwise decomposition gives
\[
F_A\ge \sum_i p_i+\sum_{i\prec_C j}\big(p_i+a_j(C_i)\big).
\tag{9}
\]
Indeed \(F_A=\int N_A(t)\,dt\), where \(N_A\) counts unfinished jobs. Each unit of useful work on one job contributes one unit for itself and one for every other unfinished job. For an unordered pair the total work contributed while both are unfinished is exactly \(p_i+a_j(C_i)\), with \(i\) finishing first; equality still holds with completion ties since time points themselves have zero duration. Any idle contributions are nonnegative. This proves (9). Equivalently the inequality follows by summing at each earlier completion the machine service used up to that time across all jobs.

For a common zero release time, completing jobs in increasing processing order without preemption attains
\[
\operatorname{OPT}=\sum_i p_i+\sum_{\{i,j\}}\min(p_i,p_j),
\tag{10}
\]
since every term of (9) is at least the corresponding term of (10). Subtracting gives
\[
F_A-\operatorname{OPT}
\ge\sum_{i\prec_C j}\left([p_i-p_j]_+ + a_j(C_i)\right).
\tag{11}
\]
Call a run *good* if its additive gap is strictly less than \(1/m\). Because any two lengths in (8) differ by at least \(1/m\), every good run completes the jobs in strictly increasing length order. Moreover for any earlier/later pair in that order we have
\[
a_j(C_i)<1/m<\ell_1.
\tag{12}
\]
Completion ties cannot occur on a good run, because then the later-listed job's cumulative service at the tied time is its full length, at least one, contradicting (12).

**Lemma 4 (transcript injectivity on good inputs).** Fix a deterministic scheduler, possibly obtained by fixing the random seed of a randomized scheduler. Among all good hidden permutations of (8), its complete word of ternary comparison answers determines the permutation uniquely.

To prove this, simulate the scheduler using its deterministic control, the known multiset and one proposed answer word, supplying comparison answers sequentially as requested. Its only other input information is the service it allocates and which jobs have completed, in addition to the common known releases and time. We claim that on a word arising from a good run, the completion events can be supplied without knowing the actual permutation.

Before the first completion, the completed job in the good run has length \(\ell_1\). Every other job has cumulative service less than \(1/m<\ell_1\) at that completion by (12), hence never reached \(\ell_1\) before it. The first completion must therefore occur precisely when the first job reaches cumulative service \(\ell_1\), with this unique job as its identity. The simulator can detect this using its own service allocations; there is no need to know any hidden label assignment. Inductively, after the first \(s-1\) completions are supplied, the next completion is forced to be the first time an unfinished job reaches cumulative service \(\ell_s\). Every job completing later has cumulative service less than \(1/m\) at that time in a good run, while the next job is exactly of length \(\ell_s\). Observing service is permitted by the model; its cumulative values are continuous in real time. The argument does not require a finite bound on the number of preemptions. For two good runs with the same answer word, deterministic causality gives identical allocated service and queries up to the first possible differing completion event, and the preceding forced-completion rule precludes such a difference inductively. All completion identities and times thus agree, with the order revealing the assigned lengths. This proves the lemma. Queries at an exact completion time can be ordered by the scheduler's prescribed event convention; the unique completion identity and time are common in the two runs.

In particular, with a cap of \(Q\) comparisons on the runs counted, there are at most
\[
\sum_{q=0}^{Q}3^q<3^{Q+1}
\tag{13}
\]
good permutations for a fixed scheduler or fixed seed. This accounts for *all* free completion information, including exact completion times, and uses the ternary (rather than only binary) comparison oracle of the actual source model.

## 6. Accuracy choice and randomized query budget

Let \(0<\varepsilon\) be sufficiently small and take
\[
m=\left\lfloor (1/(8\varepsilon))^{1/3}\right\rfloor\ge2.
\tag{14}
\]
The optimum for (8) is no greater than \(m(m+1)\), because every length is at most 2 and the ordered completion times sum to at most \(2(1+\cdots+m)\). Thus
\[
\varepsilon\operatorname{OPT}\le\varepsilon m(m+1)
\le 1/(4m),
\tag{15}
\]
using \(m+1\le2m\) and \(\varepsilon m^3\le1/8\).

For a randomized scheduler with the stated expected flow guarantee on each input, the nonnegative additive gap has expectation at most \(1/(4m)\) on each hidden permutation. By Markov its probability of being at least \(1/m\) is at most \(1/4\). Choose the permutation uniformly from its \(m!\) possibilities independently of the random seed. Under this joint law the probability of a good run is at least \(3/4\).

Let \(q_*\) be the expected comparison count under this joint law. If it is infinite the lower bound is immediate. Otherwise the probability that the comparison count exceeds \(4q_*\) is at most \(1/4\), by Markov (if \(q_*=0\), all counts are zero almost surely). Hence at least one half of the joint probability consists of good runs with at most \(\lfloor4q_*\rfloor\) comparisons. There exists a seed for which at least half of the \(m!\) permutations have both properties, by averaging over the random seed. By Lemma 4 and (13),
\[
\frac{m!}{2}<3^{\lfloor4q_*\rfloor+1}\le3^{4q_*+1}.
\]
Thus
\[
q_*\ge\frac{\log(m!/2)}{4\log3}-\frac14
=\Omega(m\log m).
\tag{16}
\]
For example \(\log(m!)\ge\lfloor m/2\rfloor\log(m/2)\). By (14), \(m=\Theta(\varepsilon^{-1/3})\) and \(\log m=\Theta(\log(1/\varepsilon))\). The average \(q_*\) over the hidden permutations cannot exceed their maximum expected comparison count, so some input requires \(\Omega(m\log(1/\varepsilon))\) expected comparisons. This proves Theorem 2. A uniform all-input, all-seed cap also bounds their average and is subject to this lower bound.

The same argument for deterministic schedulers is even simpler: (15) makes every permutation good, so (13) alone gives an order-\(m\log m\) necessary comparison cap. The proof of the randomized statement is included to retain the source's expected-flow formulation and to allow expected, rather than necessarily hard, comparison bounds on the lower side.


## 6.1. Optimal uniform accuracy dependence for simultaneous releases

We prove Theorem 5, independently of the front schedule. If all jobs are released together, the entire batch is known at its common release and no service has yet been given. Therefore every residual comparison is a comparison of the initial lengths. As before, break equal-length ties by identifier to make a strict total order. Producing a total order of all jobs is unnecessary.

Assign rank \(i\) to the \(i\)-th smallest job in this strict order, and let \(p_{(i)}\) be its length. The optimum, by (10), is
\[
\operatorname{OPT}=\sum_{i=1}^n(n-i+1)p_{(i)}.
\tag{17}
\]
Construct a rank partition recursively, beginning with the whole rank interval \([1,n]\). At a node \([a,b]\) of size \(r=b-a+1\), the associated unsorted list is exactly the jobs of these ranks. If
\[
r-1\le\varepsilon(n-b+1),
\tag{18}
\]
stop splitting this node. Otherwise use one deterministic linear selection and partition to split it into left and right contiguous rank intervals of sizes \(\lfloor r/2\rfloor\), \(\lceil r/2\rceil\) respectively, taking the appropriate smallest keys. Internal nodes have \(r\ge2\), so both children are nonempty. This process terminates at latest at singleton lists, which always obey (18). Each leaf is an unordered consecutive rank block; the blocks are already ordered by recursion without any additional length comparisons. Complete the jobs nonpreemptively, in increasing block order and, within each block, arbitrary identifier order.

For a job of rank \(i\in[a,b]\), its actual position \(j\) in this schedule is in \([a,b]\). Its coefficient in the total completion time measured from the common release is \(n-j+1\), so
\[
n-j+1\le n-a+1=(n-b+1)+(r-1)
\le(1+\varepsilon)(n-b+1)\le(1+\varepsilon)(n-i+1).
\tag{19}
\]
Multiplying termwise by the length of this job and summing proves the desired flow factor against (17). There is no dependence on ratios of the processing lengths, and the comparisons are all asked before any processing, at zero machine-time cost.

For the comparison count, the selection and partition at each internal node cost at most \(7r\). At recursion depth \(h\) every node size is at most \(\lceil n/2^h\rceil\), by induction from the balanced split. The rank intervals of the internal nodes at any depth are disjoint. A particular internal node fails (18), implying
\[
n-b+1<(r-1)/\varepsilon<n/(\varepsilon2^h).
\]
Every rank \(i\) in that interval therefore satisfies
\[
n-i+1\le (n-b+1)+(r-1)
< (1+1/\varepsilon)n/2^h.
\tag{20}
\]
Thus the sum of all internal-node sizes at that depth is at most
\[
\min\{n,\ (1+1/\varepsilon)n/2^h\}.
\tag{21}
\]
In particular this upper bound is zero in the integer sense once the right-hand tail length drops below one. Summing over all depths, using the unit bound for the first \(\lceil\log_2(1+1/\varepsilon)\rceil\) levels and the geometric series for the rest, gives a total internal-node size at most
\[
n\big(\lceil\log_2(1+1/\varepsilon)\rceil+2\big).
\tag{22}
\]
Also the tree depth is at most \(\lceil\log_2 n\rceil\), so the sum is at most \(n\lceil\log_2 n\rceil\). Taking the better of these two bounds, and multiplying by the comparison constant 7, proves (S), including the \(n=1\) zero-comparison case. This rank partition is an ordinary selective use of the classical linear selection primitive; no new selection or sorting method is claimed in isolation.

The all-input simultaneous-release upper is therefore logarithmic in inverse accuracy, rather than the inverse-linear bound noted in the source. Theorem 2 shows that every uniform simultaneous-release guarantee on all input cardinalities must pay order \(\log(1/\varepsilon)\) queries per job on some size \(n=\Theta(\varepsilon^{-1/3})\). This is the stated optimal uniform dependence; it does not assert sharp constants or a matching lower for every fixed pair \(n,\varepsilon\).


## 6.2. All-size lower bound for general release times

For completeness, the expected-query lower bound extends to all sufficiently large problem sizes, not just the simultaneous-release family of Theorem 2. In the **general release-time** model, for all sufficiently small \(\varepsilon>0\) and all integers \(n\ge8\), some \(n\)-job instance requires
\[
\Omega\!\left(n\min\{\log n,\log(1/\varepsilon)\}\right)
\tag{23}
\]
expected comparisons under any randomized uniform \((1+\varepsilon)\) expected-flow guarantee, with an absolute constant. This is not a simultaneous-release lower bound for each individual size.

Set \(m=\min\{n,\lfloor(1/(64\varepsilon))^{1/3}\rfloor\}\ge8\), \(B=\lfloor n/m\rfloor\ge1\). Release \(B\) batches of \(m\) jobs with independent hidden permutations of (8), separating their release times by \(4m+1\). If \(n-Bm>0\), release that many deterministic length-one jobs as an additional batch after the same gap. The scheduler may be told all batch sizes, releases and length multisets in advance. The clairvoyant optimum is exactly the sum of the batch optima: each restricted schedule has at least its own batch optimum, and processing each batch by increasing length finishes it before the next release. Denote the common \(m\)-job batch optimum by \(F_*\). It is independent of its permutation and at most \(m(m+1)\). Including the leftover batch, the total optimum is at most \(3Bm^2\) by \(m\ge2\) and \(B\ge1\).

Write \(D_b\ge0\) for the difference between the actual flow of batch \(b\) alone and \(F_*\), for \(b=1,\ldots,B\). Jobs from other batches may have interfered, but ignoring their processing gives a feasible batch-only schedule with possible idle periods, so (9)–(12) still apply to each batch with its own release time as origin. In particular \(D_b<1/m\) forces its own exact increasing completion order and small cumulative service on every later-completed batchmate before that earlier completion. The sum \(\sum_{b=1}^B D_b\) is at most the full schedule's nonnegative additive error, since the gap for the leftover batch is also nonnegative. Call a batch bad if \(D_b\ge1/m\). Under the expected-flow guarantee and iid uniform permutations of the \(B\) batches, the expected number of bad batches is therefore at most
\[
m\varepsilon\operatorname{OPT}\le3B\varepsilon m^3\le3B/64.
\]
By Markov, the probability that more than \(B/2\) batches are bad is at most \(3/32\). Let \(q_*\) be the expected total comparisons under this input/seed law; if it is infinite the claimed bound is immediate. Markov also gives probability at most \(1/4\) that more than \(4q_*\) comparisons are made. Thus with joint probability exceeding one half, at most \(B/2\) batches are bad and the total comparison count is at most \(Q=\lfloor4q_*\rfloor\).

Fix a seed for which at least half of the \((m!)^B\) input tuples satisfy these two restrictions. For that deterministic scheduler, encode such an input tuple by three things: the set of bad batches; their actual hidden permutations; and the complete word of ternary comparison answers. This code is injective. To verify this, simulate the deterministic scheduler, with the fixed releases, and with the actual lengths of all jobs of bad batches and the leftover batch supplied as simulation information. For such jobs the simulation detects completions when their cumulative service reaches their known individual lengths. For a good batch, its next completion is the first unfinished job of that batch reaching its next known sorted length, exactly as in Lemma 4. Its other unfinished batchmates have received less than \(1/m\) by each such earlier completion, so no spurious event can be predicted. These rules simulate all completions even if the scheduler delays a batch into the release of another, or interleaves jobs of different batches: each candidate completion uses only its own batch's cumulative service and already supplied completion events. Equivalently, two tuples with the same code and deterministic seed cannot have a first different completion event, because each event is forced by the known lengths or the good-batch rule given their common prior history. In either description the scheduler's comparisons can be answered sequentially from the coded word. The complete simulated completion order within each good batch determines its hidden permutation. This proves injectivity without assuming that the online scheduler actually knows which batches are good or bad.

There are at most \(2^B\) choices of bad set, at most \((m!)^{B/2}\) choices of their hidden permutations, and fewer than \(3^{Q+1}\) choices of the answer word. Since at least \((m!)^B/2\) tuples were encoded, we get
\[
\frac{(m!)^B}{2}<2^B(m!)^{B/2}3^{Q+1}.
\]
Taking logarithms and using \(Q\le4q_*\) yields
\[
4q_*\log3\ge \frac B2\log(m!)-(B+1)\log2-\log3
=\Omega(Bm\log m)
\]
uniformly for \(m\ge8\) and \(B\ge1\); for example \(\log(m!)\ge\lfloor m/2\rfloor\log(m/2)\), and the finite smallest values also give a strictly positive lower difference. Finally \(Bm\ge n/2\) and \(\log m\) has order \(\min\{\log n,\log(1/\varepsilon)\}\) for sufficiently small \(\varepsilon\). Averaging over input tuples proves (23) for some fixed tuple. As in Theorem 2, this lower bound on the expected comparison count also applies to any uniform hard cap. No completion information in the bad batches is charged as if it were a comparison: their entire permutations are separately encoded, which is why even arbitrary preemptive interleaving causes no difficulty.

## 7. Scope and sources

This work improves the accuracy dependence of a published schedule and establishes a complementary lower bound; it does not claim the original linear-query constant-competitive After42 question as a first resolution. The exact model is After42, *Can Linear Comparisons Suffice for Online Flow Time?*, question tcs-2, original online-algorithms-q09, expert-reviewed October 2026, https://after42.org/questions.html (the actual public structured statement is https://after42.org/data/questions_data.js). It asks for a constant competitive factor and a hard linear query cap; Ozols has already affirmatively answered it.

- [O] C. Ozols, *Answers to four questions posed by an AI*, Hexagon 2612.12700v1, December 31, 2026, https://hexagonmath.org/pdf/2612.12700 ; also aiXiv:2612.13560. Direct §3.1–3.4, Theorem 3.1 and Lemmas 3.3–3.4, printed pp. 4–11. We import the exact scheduling rule and its complete flow analysis, and explicitly use its accounting of front formation sizes and stack-anchor tests. The earlier fixed-factor \(\Omega(n)\) lower bound is acknowledged in Ozols's proof and the source itself; its dependence differs from Theorem 2. The source of the linear selection comparison constant is his reference to Blum–Floyd–Pratt–Rivest–Tarjan.
- M. Blum, R. W. Floyd, V. Pratt, R. L. Rivest, R. E. Tarjan, *Time bounds for selection*, J. Comput. System Sci. 7 (1973), 448–461, DOI 10.1016/S0022-0000(73)80033-9. Classical linear worst-case comparison selection; no new selection algorithm is asserted.

The front-cache implementation, its exact general-release accuracy bound answering [O, §3.4], the simultaneous-release rank-partition approximation, and the lower-bound control of completion information are the present contributions. The known simultaneous-release inverse-linear upper from After42 and [O, §3.4–3.5] is explicitly credited. Preliminary exact source and priority searches used own repository title/ID searches, raw WRS 14,045 and AIRR 5,021 entries for the Ozols/After42 comparison-scheduler terms, and targeted historical/current public searches. They found the Ozols solution itself and adjacent nonclairvoyant scheduling models, but no corresponding \(\varepsilon\)-dependence improvement or lower bound in this exact comparison model. Independent mathematical and priority reviews remain required before publication.
