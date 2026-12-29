# When the shortest ordinal intervals fail to nest

**Main result from the code audit.** [Five-label counterexamples](bisection.md) give 0% coverage at a 90% target under exchangeability, and 86.45% in a separate i.i.d. example. The public implementation corrects two pseudocode issues. Both examples survive those corrections. See [the general first-feasible criterion and repairs](repair.md).

We traced the conformal risk lower bound to an explicit generalization in Xu, Guo and Wei. While checking ordinal prediction we found a separate obstacle to a **coverage** guarantee in Zhang et al. The problem persists after correcting the calibration rank. We give an exact algorithm for the best nested width ratio, and a distribution-free calibration repair.

## 1. A dependent result in the literature

Xu, Guo and Wei, [UAI 2023, §2.2, Theorem 1](https://proceedings.mlr.press/v216/xu23a/xu23a.pdf#page=3), explicitly invoke [Supplementary Theorem 4](https://proceedings.mlr.press/v216/xu23a/xu23a-supp.pdf) to extend the Angelopoulos et al. lower bound to at most $M$ simultaneous jumps. The supplement assumes strictly positive losses and asserts a floor $\alpha-(M+2)B/N$, with $N=n+1$.

Use $N=400$, $B=1$, $M=1$, $\alpha=0.504$, and $e=0.01$. Take i.i.d. pairs of independent $U\sim\mathrm{Uniform}(0,1)$ and $Y\sim\mathrm{Bernoulli}(1/2)$. Predict $\{0\}$ until $t\ge U$ when the set becomes $\{0,1\}$. With miscoverage cost one and coverage cost $e$, the loss is

$$
L(t)=e+(1-e)Y\mathbf1\{U>t\},\qquad 0\le t\le 1.
$$

These paths are strictly positive, nonincreasing and right-continuous. The terminal value is $e$, no two jumps coincide almost surely, and population risk equals the target at $t=1/495$. For $K$ positive labels among all $N$ samples put $m=\lfloor N(\alpha-e)/(1-e)\rfloor=199$. A held-out positive label is missed precisely when its score ranks in the top $m$ among the positives, since calibration can leave $m-1$ of its positives uncovered. By exchangeability,

$$
R=e+\frac{1-e}{N2^N}\sum_{k=0}^N {N\choose k}\min(k,m)
=0.4938455095\ldots < 0.4965.
$$

This directly contradicts Supplementary Theorem 4. Here strict positivity applies to the general loss in that supplement. The main paper's ordinal loss vanishes on the full set, so literal strict positivity cannot hold throughout its path. Under the natural nonnegative reading of its lower-bound application, take $e=0$, $\alpha=0.499$, and the same $m$. Then $R=0.4887328378\ldots<0.4915$ with population crossing at $1/500$. This is an ordinary ordinal miscoverage loss under §2.2. Neither example challenges the exchangeable upper-risk theorem.

**Repair.** For nonnegative paths on a compact interval, the deterministic leave-one-out bound proved in the accompanying risk audit gives $P\le (M-1)_+ B$ for its tie penalty. With $M_N$ the initial average loss this yields

$$
R\ge\mathbb E\min\{M_N,(\alpha-\max(1,M)B/N)_+\}.
$$

Indeed at the latest leave-one-out threshold, at most $M$ losses jump and the largest such jump among those reaching it can be discarded. The initial-risk term is essential.

## 2. Greedy optimality and the cost of nesting

In [Xu et al., pp. 2348–2349, (7), Theorem 2 and Algorithm 1](https://proceedings.mlr.press/v216/xu23a/xu23a.pdf#page=4), grow a contiguous interval from its mode by taking the larger adjacent weight. Equation (7) minimizes width $u-l$ at required mass $1-\lambda$. We give the greedy rule the benefit of including the mode's mass in its initial total, although printed line 3 starts at zero. At a boundary only the remaining side is available.

Set all class weights $h=1$. Normalize these scores by their sum $8m+7$ for any integer $m\ge1$ and use raw units below.

$$
(\underbrace{2,\ldots,2}_{m},\ 4m+4,\ 1,\ 2m+2).
$$

At target $6m+7$ the unique optimum takes the mode and both right labels, of width two. Any interval excluding the last label has mass at most $6m+5$. Greedy first takes all $m$ left labels and ends with width $m+2$, an unbounded ratio. At the smaller target $4m+6$ the unique optimum is the mode plus its left neighbor. **No nested family is simultaneously optimal** at these two targets. A proof assuming such a competing family exists misses this case.

### A replacement for arbitrary nonnegative scores

Fix any anchor and restrict to attainable positive target masses. Write $w(q)$ for minimum anchored width at target $q$. Choose one minimizer per target and take the union of these choices over targets up to $q$. This is nested, feasible and an interval. Each endpoint lies within $w(q)$ positions of the anchor, so its width is at most $2w(q)$. Only finitely many intervals are involved.

We can optimize the worst width ratio exactly. A nested family can be refined to a chain adding one adjacent label at a time, starting at the anchor and ending at the full interval. Returning the first feasible node on that chain never increases width. For an anchored interval $I$ write $s(I)$ for its mass and let $A_j$ be the largest mass at width $j$. A step $I\to J$ of positive added mass serves targets $(s(I),s(J)]$. Its worst width ratio is

$$
c(I,J)=\frac{\operatorname{width}(J)}{\min\{j:A_j>s(I)\}},
$$

since the denominator is the smallest optimal width on that range, attained just above $s(I)$. Assign cost one to zero-mass steps and to the anchor. The recurrence $D(J)=\min_{I\to J}\max\{D(I),c(I,J)\}$ gives the optimal worst ratio at the full interval by conditioning on the last step. Store predecessors to recover the chain. Precomputing masses by prefix sums and binary-searching the nondecreasing $A_j$ takes $O(K^2\log K)$ time and $O(K^2)$ storage for $K$ labels. A result of one certifies simultaneous optimality. For unimodal scores decreasing weakly outwards on each side, greedy merges two sorted lists and is already optimal at all targets.

## 3. A different risk in minimum-length conformal prediction

Zhang et al., [arXiv:2511.16845, pp. 3–5](https://arxiv.org/pdf/2511.16845#page=4), Algorithms 1–2, Definition 1, Lemma 1, Theorem 2 and [Appendices A.2–A.3](https://arxiv.org/pdf/2511.16845#page=10). The paper discusses the limitations of earlier greedy methods and uses a linear-time sliding window. Its coverage argument is separate from the lower-bound argument above. We examine the displayed preprint algorithms, without assuming any particular experimental implementation.

**Nesting fails under the stated radial monotonicity.** Take the fixed probability vector $(.05,.20,.50,.20,.05)$ with labels 1 through 5. It is radially nonincreasing with unique mode 3. Algorithm 1 scans increasing right endpoints and only accepts strictly shorter replacements. At $\tau=.74$ it keeps $[1,3]$ of mass $.75$. At $.80$ it returns $[2,4]$ of mass $.90$. Both are shortest feasible intervals. Label 1 disappears. The first interval is not the maximum-mass interval of its length, an identification used in Appendix A.2. This preserves the individual minimum-length property while invalidating the nesting implication.

**Even with the conformal rank corrected.** For integers $1\le h\le N/2$, uniformly permute $h$ observations of label 1, $h$ of label 4 and $N-2h$ of label 3 with the fixed predictions above. Use the last observation as test and the rest as calibration. This law is exchangeable. Target $1-\alpha=1-h/N$, so Eq. (5) requires $N-h$ calibration hits. Pick the earliest feasible prediction as the threshold grows, resolving open endpoints by taking any point in the first feasible constant region. Equivalently scan $.50,.70,.74,.80,.95,1$, which represents every distinct output here.

* Holding out label 4 makes $[1,3]$ the first feasible interval. Holding out label 1 makes $[2,4]$ the first feasible one. Both omit the test label.
* Holding out 3 always covers it, since it is the anchor.

Coverage is exactly $1-2h/N$. This gives **80% for a 90% target** for arbitrarily large $N$ divisible by ten, and zero for a 50% target with even $N$. This experiment tests an exact first-feasible interpretation of Eq. (5), separately from the printed bisection rule. Symmetry in the calibration sample alone does not imply exchangeability of all calibrated hit indicators as used in Appendix A.3.

**An i.i.d. failure after correcting the rank.** Use one calibration point, target 50% and any positive integer $m$. Draw $j$ uniformly from $1,\ldots,m$, set the true label to 1, and predict

$$
(a,b_j,1-2a-2b_j,b_j,a),\qquad a=1/(100m),\quad b_j=1/8+2ja.
$$

These probabilities obey strict radial decay between different distances. Algorithm 1 first includes label 1 in $[1,3]$ on the window $(1-2a-b_j,1-a-b_j]$. Before this, a shorter interval suffices. Just afterwards $[2,4]$ is shortest and label 1 stays absent until the threshold exceeds $1-2a$. The first windows are disjoint and all end before any second inclusion. Rank one is correct for this target, so the first feasible choice on a grid containing each right endpoint and 1 covers a fresh independent observation exactly when the two indices match. Thus coverage is $1/m$, arbitrarily close to zero.

**Bisection and rank are independent issues.** Algorithm 2, lines 5–6 as printed on p. 4, sets the upper endpoint to the midpoint at low coverage. For initial bracket $[0,1]$, constant predictions $(.6,.4)$, and label 2 always true, it never passes $.5$, giving zero coverage even for i.i.d. data. Reversing that update alone still tests $F>1-\alpha$ rather than Eq. (5). Take $n=11$, $\alpha=.1$, i.i.d. $X$ uniform on $(.5,.75)$, predictions $(X,1-X)$ and label 2 always true. These two-label intervals are nested and cover exactly when $\tau>X$. The strict test targets the tenth calibration order statistic, while Eq. (5) needs the eleventh. The limiting coverage is $10/12$ by uniform rank. With $T$ midpoint updates the final midpoint differs from the tenth statistic by at most $2^{-T-1}$, giving coverage at most $10/12+4\cdot 2^{-T-1}<.9$ for $T\ge6$ by the density bound. The same bound applies if comparing $F\ge.9$ here.

**Repair.** Under radial monotonicity choose the highest-mass interval at each width by the sorted merge above, breaking equal-score ties consistently with that single chain. For general scores use the nested chain construction in §2. Fix an ordered finite threshold grid in advance with an explicit full-set fallback, and record each observation's first inclusion index. Return the calibration order statistic of rank $\lceil (n+1)(1-\alpha)\rceil$, falling back to the full set if the rank exceeds $n$. The test index is at most that value whenever its rank among all $n+1$ indices, with independent random tie-breaking, is at most the requested rank. Uniformity of that rank under exchangeability proves the coverage guarantee.

## Evidence and limits

Run `python3 check.py` in this directory. The checks use integers and rational arithmetic. They enumerate chains independently of the dynamic program, implement the printed sliding-window tie rule, and count every test position of the exchangeable examples. The distributional arguments are mathematical proofs. Searches for errata and related optimality, nesting and coverage results did not establish priority. In particular the greedy heuristic issue has precedents, including discussion in Zhang et al. The [separate implementation audit](bisection.md) tests the authors’ code on synthetic inputs. No empirical benchmark claims are made.
