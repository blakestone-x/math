# A cube root of the log volume in the density loss

**28 December 2026 · AI-assisted proposed proof for independent review**

[Grid guide](README.md) · [Longer lifts](long-lifts.md) · [Spread sieve](spread-sieve.md) · [Checks](check_cube_root.py) · [Output](cube-root-results.txt)

## 1. A further range for the sharp pin sum

Fix $A>0$ and $0\le\gamma<2$. Write $L=\log(2N)$ for the log volume parameter of a planar arithmetic rectangle with arbitrary independent steps. For $n\ge2$ sites $P$ of the rectangle we propose
$$
 \boxed{\quad
   n\ge N\exp\!\left(-A\big(L(\log L)^\gamma\big)^{1/3}\right)
      \quad\Longrightarrow\quad
              \sum_{x\in P}D_x(P)\gg_{A,\gamma}
                           \frac{n^2}{\sqrt{\log(2n)}} .
       \quad}                                                            \tag{1}
$$
Here $D_x(P)$ counts distinct positive distances. We also obtain this improvement for the many rectangles with the common split minima, origin, sides and norm hypotheses of [Longer lifts §1](long-lifts.md) (LL), allowing the same additional dependence there. This gives the single rectangle by LL's reductions. The density condition applies to every fixed positive fraction on increasing $A$. Thus apart from any fixed exceptional fraction of the pins, each pin sees $\gg n/\sqrt{\log(2n)}$ distances, with the corresponding dependence on that fraction.

We use LL, its abbreviations and inputs, in particular the [spread sieve](spread-sieve.md) (SS). We also use the row and ball argument of [Popular powers §3](../pinned-604-additive-sets/popular-powers.md) (PP). These are proof candidates. The sieve and reciprocal prime estimates use the arguments of Price cited there.

The issue in reaching a cube root is that the digits at the labelled primes, the exceptional lists in SS, and the moduli in the moment comparison can each consume the available log volume. We adapt all three estimates. Put
$$
   T=(A+1)\big(L(\log L)^\gamma\big)^{1/3},\qquad
   w=\log T,\qquad B=T^2/w^b,\qquad S=\lceil w^s\rceil ,
$$
where $0<b,s<1$ and $b+s>\gamma$. Work for sufficiently large $N$ at fixed parameters, with $\delta=n/N\ge e^{-T}$. We will advance the primes above $\sqrt T$ just once per $S$ refinements of the smaller primes. This gives room because
$$
                   TB/S=o(L),\qquad S=o(\log T).
$$
The preliminary case of LL §2 carries over with these parameters, since $T^2=o(L)$ and $\exp(O(T))=N^{o(1)}$. We can assume $\log\Delta\le C_1 T$.

## 2. Counting by support product and number of distinct primes

Use SS with the new $T,B$. The proof of SS §§2–3 is unchanged, with the sharper size bound $|J|\le3T^2/\log B=O(T^2/w)$ from $\log l\le3T^2$. Thus $\sum_{p\in J}1/p=O(w^{b-1})=o(1)$.

For a replacement of SS §4 use the notation $g_S$ of SS (5), temporarily writing $S$ for a support. As in [Power density §5](../pinned-604-additive-sets/power-density.md), split the range $1<d_S\le e^{100T^2}$ by $V\le\log d_S<2V$, starting at $\log B$ and doubling. On each band take $h=\lceil10T/V\rceil$. Extract $e^{-V/8}$ in (5), leaving $d_S^{-7/8+1/T}$ in place of $d_S^{-1+1/T}$.

Take supports of size $j\ge1$. Put $m=2hj$. In the independent model any surviving term in the even moment uses $k\le m/2$ distinct primes, since singleton primes vanish. Order the primes within each support, dividing the final count by $(j!)^{2h}$. The number of partitions of the $m$ positions into $k$ nonempty unlabelled blocks is at most
$$
                        k^m/k!\le e^k m^{m-k}.
$$
For a block of size $u\ge2$, summing the prime weights costs at most
$$
                   \sum_{p>B}p^{-u(7/8-1/T)}
                               \le C^u B^{1-7u/8+u/T}.
$$
Indeed the first term and the integral majorant have this bound. In SS (5) factor out $q^{-1+1/T}e^{-V/8}$ in each of the $2h$ copies. The remaining contribution for this $k$ is bounded by
$$
 \frac{C^m m^{m-k}}{(j!)^{2h}}B^{k-7m/8+m/T}
        \le C_2^m (h/B)^{m-k}B^{m/8+m/T}
        \le \big(C_2\sqrt h\,B^{-3/8+1/T}\big)^m .                          \tag{2}
$$
In the first inequality use $(j!)^{2h}\ge(j/e)^m$ and $j^{-k}\le1$. Summing over $k$ is absorbed by increasing $C_2$. After the $2h$ root the bound is the final base to the power $j$, and the base is $O(T^{-0.24})$ since $h\ll T$.

The log moduli and log term counts in passing to the full box are $O(hV+T)=O(T^2)=o(L)$. Indeed $q\le e^{C_*T}$ is common across all copies, and each support is specified by its integer below $e^{2V}$. After extracting the indicated factors, sup norms of the monomials are at most $\exp(O(hV))$. The moment error after taking roots is negligible as in SS. Restricting to the source costs $e^{T/h}\le e^{V/10}$, absorbed by $e^{-V/8}$. Sum over sizes and bands in first moment by Hölder on each band. Thus the low supports have $L^1(E)$ bound $O(T^{-0.2}q^{-1+1/T})$, sufficient in the completion of SS even with any indicator on the source. We have proved the conclusions of SS in this new range.

## 3. Two thresholds for the mass of a symbol

We use LL §3's index data, original site law, reference measures and initial prime set. Change the number of digits $J_p$, the schedule of increments, the candidate range and the rule for adding primes. Use only split primes throughout.

For $p\le e^{3T}$ let $J_p$ be the first depth at which agreement of two original sites on at least one side has probability at most
$$
                           \zeta=T^{-2} w^{2b}.
$$
Then $J_p\log p=O(T)$ by taking the first depth with modulus at least $e^{2T}$ as in LL. For any set $\mathcal B$ consisting of the initial primes through $B$ and additions in $(B,e^{3T}]$ of total log weight $O(B)$ we have
$$
                |\mathcal B|=O(B/w),\qquad
                \sum_{p\in\mathcal B}J_p\log p=O(B).                       \tag{3}
$$
The count is by Chebyshev and $\log B\asymp w$. In the sum, after charging the primes themselves, powers $q_p=p^{J_p-1}\le T^{10}$ cost $O(B)$ by the count. For larger powers, one side has collision probability at least $\zeta/2$ at $q_p$. Symbols of mass at least $\zeta/4$ have total mass at least $\sqrt\zeta/2$ by summing squares. As in LL this charges $\gg \sqrt\zeta\log q_p$ in relative entropy against the uniform law. These charges sum to at most $T+\log2$ on any list of log product $o(L)$ by projection onto independent reference observations. Thus such lists have log product $O(T/\sqrt\zeta)=O(B)$. Taking a first crossing of $B w$ if necessary verifies the bound for the whole list, since $B w+O(T)=o(L)$. This proves (3).

### Refinement

Call primes through $\sqrt T$ low and the rest high. At low and high depths $i,j$ use the modulus
$$
                   \prod_{p\in\mathcal B,\ p\le\sqrt T}p^{iJ_p}
                          \prod_{p\in\mathcal B,\ p>\sqrt T}p^{jJ_p}.
$$
Start at $i=j=1$. Take $\lceil T/S\rceil$ successive stages. In each, advance the high depth once and then advance the low depth by one **$S$ times**. After each low step apply the addition rule below, retaining all previous additions. The full log modulus at any time is
$$
               O(T^{5/2}+TB/S)=o(L) ,
$$
since there are at most $\sqrt T$ low primes, each of weight $J_p\log p=O(T)$. The total relative entropy budget is therefore at most $T+\log 2$ by box counting as in LL.

On classes $E$ of assigned density at least $\delta/8$, say a site is heavy at $p$ if either side's symbol has conditional probability greater than $\tau=T^{-3/2}$ within $E$. Call it medium or heavy if the same holds with $\tau_0=100/B$ instead. Let $b_p,a_p$ respectively be their total masses with the original class weights $|E|/n$. Ignore thinner classes. In the candidate range $(B,e^{3T}]$ outside $\mathcal B$ add any prime with $b_p>w^b/T$ at the current high depth and recompute. This costs $\gg(w^b/T)\log p$ in relative entropy by LL since $\log(\tau p)\gg\log p$. Thus the total added log weight is $O(B)$. To avoid circularity in using (3), stop provisionally on crossing $C_3 B$ for a sufficiently large fixed $C_3$. Even the crossing prime adds only $3T$, so (3) holds through that step and the entropy bound precludes the crossing.

Take a stage with entropy increment at most $2S$ and within it a low step with increment at most two, including its additions. At that step's end, in the resulting fine classes,
$$
        \max b_p\le w^b/T,\qquad
              \sum b_p\ll T/w,\qquad \sum a_p\ll T .                      \tag{4}
$$
The bounds extend over all primes outside the labels in the SS extraction range $(B,\exp(200T^2)]$. Indeed above $e^{3T}$ primitive box counting on any qualifying fine class bounds symbol probabilities by $O(e^{2T}/p)<\tau_0$.

To prove the sums, in each adequate class the reference residue probabilities at the two thresholds are at most $2/(\tau p)$ and $2/(\tau_0p)$ times the respective actual probabilities. These ratios are at most $T^{-0.4}$ and $1/50$. Apply the factorial moment argument of LL (6) with $l=\lceil20T/w\rceil$ and $l=\lceil T\rceil$, respectively. For a sum $M$ of actual probabilities and ratio bound $r$ this gives
$$
                (M-l)_+^l\le 2e^{2T}(r M)^l.
$$
The log product of $l$ candidate primes is $O(T^2)=o(L)$ in both applications, and $(2e^{2T})^{1/l}r<1/2$ in each. Thus $M<2l$ and averaging proves (4).

### Two different costs for extra digits

Let $(i+1,j+1)$ be the selected fine depths and use the prime set at this time. At the same prime set take $(i,j)$ for coarse data and $(i,j+1)$ for intermediate data. Going from coarse to fine costs at most $2S$ in relative entropy and going from intermediate to fine at most two. Indeed the coarse data refine the information at the start of the selected stage, and the intermediate data refine the information just before the selected low step. Both refine consistently under the reference as well.

Use the observation labels at coarse depth with original law $\mu$. As usual discard thin fine classes at cost at most $n/8$. Discard fine classes with conditional likelihood ratios above $e^{C_4 S}$ given coarse data or above $e^{C_4}$ given intermediate data. Taking $C_4$ an absolute large constant, the two additional losses are at most $n/32$ each by LL's negative-part bound and Markov. Thus conditional on each label the retained subprobability is dominated on the next $J_p$ digits on one specified side per prime by $e^{C_4 S}$ times uniform. For just the low primes the domination costs $e^{C_4}$ by first conditioning on intermediate data, then mixing given the label. Neither assertion divides by the label's retained fraction.

## 4. Bounding the kernel on small sets

A pointwise bound on the normalized kernel of LL §4 can cost a power of $w$. We instead prove a bound on rectangles using norms close to $L^1$. This matters for small sets of labels, since the main error will come from the probability that **both** sites lie in the same small set.

Fix $\lambda$ as in AP. Reveal the labels in decreasing prime order using the original law. Take the local normalized kernel $K_p$ from MC §3 with the scores and cores of AP §2 at primes above a sufficiently large fixed lower threshold $H_0$. In particular $K_p$ is the test 1 weight divided by $1-1/p$ if eligible and one otherwise. For any pair of histories the following estimates hold on the two conditional probability spaces:
$$
 \begin{gathered}
  0\le K_p\le(1-1/p)^{-1}\le1+2/p,\qquad
      \text{row and column means in }[1-C/p,1],\\
           \mathbb E K_p\ge 1-Cp^{-1-c},\qquad c>0.
 \end{gathered}
$$
These are the local estimates used for MC (6), uniform in depth by AP §2. In particular they use the conditional core laws at this prime only. The absolute row and column means of $K_p-1$ are $O(1/p)$. If either history has no eligible matching cell the constant kernel also satisfies the estimates.

Put $\mathcal K^*=\sup_{Y\ge H_0}\prod_{p\in\mathcal B,\ p>Y}K_p$, the pointwise supremum over common cutoffs. This is independent of subsequent choices of eligible balls. For $r=1+1/w$ we claim for all nonnegative functions
$$
    \int f(x)g(y)\mathcal K^*(x,y)\,d\mu(x)d\mu(y)
                      \ll (\log w)^2\|f\|_r\|g\|_r .                        \tag{5}
$$

First work locally with $f,g$ of mean one on the two conditional probability spaces. Write $H(f)=\mathbb E f\log f$ and similarly for $g$. Expand the excess over one using $K_p-1$. The terms with fewer than two centered inputs sum to at most $1-\mathbb E K_p$, since each uncentered single-input term is nonpositive by the row or column bound. In the remaining term
$$
                  \mathbb E (K_p-1)(f-1)(g-1)
$$
the positive part of $K_p-1$ costs at most $2\|f-1\|_1\|g-1\|_1/p$. For its negative part to give a positive contribution one centered input must be negative, then of absolute value at most one. The row and column bounds give cost $O((\|f-1\|_1+\|g-1\|_1)/p)$. Pinsker and the elementary quadratic inequality now give, for $c'=\min(c,1/2)$,
$$
            \mathbb E K_p f g
             \le 1+O(p^{-1-c'})+O(p^{-1/2})(H(f)+H(g)).
$$
For example $p^{-1}\sqrt{H(f)}\le p^{-3/2}+p^{-1/2}H(f)$. For $p>w^4$ and sufficiently large $w$, Jensen gives $\log\|f\|_r\ge (r-1)H(f)/r$ with coefficient larger than the last implied coefficient times $p^{-1/2}$. Thus
$$
             \mathbb E K_p f g\le (1+C p^{-1-c'})\|f\|_r\|g\|_r.
$$
By homogeneity this holds without normalization. Apply successively from the last revealed symbol back to the first, replacing each function by its conditional $r$-norm. The estimates are uniform in the two histories and the new functions depend only on their own histories. This proves an absolute bound at fixed parameters for any fixed product restricted to primes above $w^4$, since the excess factors are summable. Unused primes have kernel one and the same norm bound.

To pass to the supremum, the entire product at primes above $B$ costs $O(1)$ pointwise by the count in (3). Primes through $w^4$ cost $O(\log w)$ pointwise by the clipping bound $K_p\le(1-1/p)^{-1}$ and Mertens. On $(w^4,B]$ double the logarithm of the lower endpoint at each step. There are $O(\log w)$ such intervals. Any partial product in one interval costs $O(1)$ by Mertens. Bound the maximum over the remaining products of complete intervals above a cutoff by their sum. This proves (5). It holds also on the full original site laws, by averaging each function conditional on its label and using Jensen.

## 5. Pruning rows before choosing a ball

Apply the SS partition to each retained target fine class with the final labelled primes excluded from the search. No tests have been chosen yet. For each pair of retained fine classes mark the pair under any of the following conditions.

* The sites agree on some side through $J_p$ digits for some labelled $p$. This is determined by the labels.
* The unsieved fraction of extra agreements at the SS list $J(F')$, weighted by the original subclass proportions within the target fine class $F$, exceeds $1/100$ for the uniform source in the source class $E$. Equivalently average $\Pr_E(D_{F'})$ from SS (1), giving zero to the omitted target remainder.
* The same condition holds in the reverse direction.

This relation is symmetric. Its total mass with the original class weights times $\mathcal K^*$ is $o(1)$, as follows.

First, if a partition into cells of masses $v_i$ has collision probability $z=\sum_i v_i^2$, (5) bounds the weighted collision probability by
$$
              C(\log w)^2\sum_i v_i^{2/r}
                           \le C(\log w)^2 z^{2/r-1} .                    \tag{6}
$$
Use Jensen under the masses $v_i$. At each labelled prime and side, take the cells given by that side through $J_p$. Since $\zeta^{2/r-1}=O(\zeta)$, the first marking costs $O((\log w)^2 w^{b-1})=o(1)$ by (3).

For the extra agreements write very light for a site which is neither medium nor heavy, and medium for a site above $\tau_0$ but not heavy. These definitions apply separately at each candidate prime in the fine class. Fix the target subclass first. The very light source contribution to its agreement probability is at most $2\tau_0|J(F')|=O(w^{b-1})$, uniformly, also after averaging over the target subclasses in a fine-class pair. This is eventually below $1/200$, so subtract it from the marking threshold before applying weighted Markov to the remaining agreements.

For the remaining agreements drop the list condition and sum over all candidate primes in the extraction range. When both sites are heavy, their weighted cost by (5) is at most
$$
 C(\log w)^2\sum_p b_p^{2/r}
    \le C(\log w)^2(w^b/T)^{2/r-1}\sum_p b_p
                        \ll(\log w)^2 w^{b-1}=o(1).                      \tag{7}
$$
Here the weights on the sites are the original masses and $b_p$ is the bound before the likelihood deletions. If the source is medium or heavy and the target is not heavy, sum back into the original fine class to charge $2\tau\sum_p a_p$ without kernel. For a medium source and heavy target use the source probabilities to charge $2\tau\sum_p b_p$. The total remains $o(1)$ even multiplying by the pointwise bound $\mathcal K^*\ll w$, by (4). These arguments use that each class has one label, so the same kernel multiplies every subclass pair. Markov and symmetry prove the claim.

Discard any retained fine class whose row of marked pairs, weighted by $\mathcal K^*$ and the original masses, exceeds $\sqrt{\varepsilon_N}$, where $\varepsilon_N=o(1)$ bounds the total just proved. This discards $o(n)$ sites. Keep labels $T_0$ retaining at least half their original mass before the SS remainder. Thus $\mu(T_0)>1/2$. Impose the unmarked relation on the surviving classes. In particular each actual order on the labelled primes is less than $J_p$, so all required order information is visible, and every marked row loss at **any** test cutoff is $o(1)$.

### Getting the reserve

Use the eligible balls of PP §3 as in [Many squares §4](../pinned-604-additive-sets/shared-lifts.md). Intersect with $T_0$, and require mass at least a sufficiently small fixed $b_0>0$ to be eligible. Use both the cuts and **either** history far as success conditions, orienting in the latter case by smaller pin label mass. Use the variation, largest witnessing scale $R$, $\eta$, $Y$ and normalized kernel $\mathcal K$ of LL §4 with this modification. LL (8) still holds by the entropy bound on the coarse data. In the fixed case use $Y=\max(\Delta^a,H)$ and $\eta=1$. In each case $H\ge H_0$ and $\log Y\le(C_1+1)T$ for large $N$.

On an unmarked retained pair of fine classes apply the SS lower bound and sum over target subclasses. The average exceptional loss is at most $1/100$. Proceed with the cap and log score restriction of LL (10), costing at most $1/8$ of the independent free product by SS (7). Thus the mean arm weight lies between constant multiples of $\Omega\mathcal K$ on each such pair, up to removal of the diagonal. Here $\Omega\gg_a\sqrt{\log Y/L}$ is LL (9).

For clarity, on a label rectangle in an eligible ball of smaller mass $u\ge\eta$ and larger mass at least $b_0/2$, MC (6) gives kernel mass comparable to product mass before deletions, since its error is $O(Y^{-1/30}\sqrt u)$. Restricting to retained classes keeps at least a quarter. The marked pairs cost $o(u)$ by the row estimate and symmetry. Each success event contains such a rectangle. For either-far use its symmetry before imposing the orientation, then the class estimate above. The target partition need not be symmetric. Thus PP gives the interval reserve $\gg\eta^2\Omega n^2$ including the success fraction, each surviving arm succeeding on at least $a_0=c_0\eta^2$ of the witnesses. In the fixed case use PP's six-cycle selection and removal of ineligible balls about the reference. These balls are nested, so the latter removal costs at most $b_0$ before class restrictions. Marked pairs cost $o(1)$ in kernel mass. This gives the fixed reserve $\gg\Omega n^2$ after orientation and list pruning. As in PP each use of a ball for a retained arm in the prefix and first-power estimates is at an eligible scale.

## 6. Only changes above the low primes need the larger cost

Use the groups and rotation integral of LL §5. In particular for a denominator norm $q=q_bq_f$ the part $q_f$ outside the labels is at most $Y^{C_5}$ and SS supplies $1/q_f$ with constant cost in LL (14). For the part on the label primes, at $p^l\Vert q_b$ only the expanding side uses extra digits and $l\le J_p$. At every unchanged prime the output label is known without extra digits. Thus the integral estimate LL (14) holds with the following two costs outside the estimates for the integral:
$$
 \begin{array}{ll}
   O(1) & \text{if all labelled changes are at primes at most }\sqrt T,\\
   \exp(O(S)) & \text{otherwise}.
 \end{array}                                                             \tag{8}
$$
Indeed after using SS on fine classes, apply the respective subprobability domination of §3 once per input. All restrictions on actual labels may be retained. Reversal is on the actual comparisons, and (8) applies in either direction.

We check that (8) suffices in LL §6. The same order implications hold on the labelled primes, and the log weight of the free part in the fixed case is at most $C_5\log Y$, vanishing unless $Y=\Delta^a>B$. Thus AT's marked weight argument in LL §6 applies with $a$ small in terms of $C_5,\lambda$. We use also the integral tails detailed in [Thin masks §8](thin-masks.md) (TM).

* In the fixed case the slow graph has bounded clique number. Among the nonedges with largest changed prime above $\sqrt T$, the total integral estimate is $O(T^{-c})$ for some fixed $c>0$. Indeed above $Y$ the small-variation prefix sum has dyadic decay $U^{-0.006}$ at largest prime in $[U,2U)$. In the nonreal, small-variation discriminant estimate through $\max(H,\Delta)$, having such a change forces $\Delta\ge\sqrt T$ for large $N$, and QR (4) gives the decay as in TM. The other nonedge bins have exponential decay in the pair total, which dominates a fixed multiple of the log largest prime for those changes, by AT §6 and LL §6. This gives the claimed tail as in TM item 2. It absorbs $\exp(O(S))=T^{o(1)}$. All smaller changes need only the first cost of (8), and the diagonal and real comparisons cost at most twice total arm weight. Thus TL §7 and Cauchy–Schwarz give (1) as in LL.
* In the interval case for largest changes above $Y$ the same prefix decay suffices. On terms needing the larger cost we have $U\ge\sqrt T/2$, so after multiplication we still have dyadic decay $O(U^{-0.005})$. The sum is $o(\eta^2)$ as $H$ increases, since $Y\ge\exp(R^{0.19})$.
* For changes through $Y$ in this case the larger cost can enter only if $Y\ge\sqrt T$. If $Y=\Delta^a>\exp(R^{0.19})$, the decay $\Delta^{-1/16}$ in LL §6 still absorbs the new factor and the losses $\exp(16R^{0.04})(\log(2Y))^{O(1)}$. Otherwise use the cutoff $\log q>R^{0.42}$ of TM §8 item 3. Its integral cost is at most $\exp(O(R^{0.04}+\log R)-c R^{0.23})$. For remaining rotations use the cut or far argument there, with either input history far sufficient for the deficit as in PP §5. In the far case order endpoints by label mass using reversal. The orientation supplies the comparison of their masses with that of the pin. The cost is $\exp(O(R^{0.42})-c' R^{0.52})$, and the shared cut case would require $\gg R^{0.64}$ primes dividing $q N(1-u)\le4q$ for a nonidentity rotation $u$. When needed, the extra $\exp(O(S))$ is absorbed since $w/2\le R^{0.19}$.

The interval estimates therefore leave the same reserve after independent sampling and one deletion per joined pair, as in LL. The sum of success fractions is bounded per group and $\eta^2\sqrt{\log Y}\ge R^{0.015}$. This proves (1) in the interval case as well. Take the SS truncation and $\theta$ as in LL. Its preliminary discriminant constant then fixes the log-score cutoff constant $C_5$. Choose $\lambda$ small and $a$ small enough for the marked weight. Fix the eligibility threshold $b_0$ as in PP. The local kernel threshold $H_0$ and then $H\ge H_0$ may be taken sufficiently large. All local parameters are fixed before taking $N$ large. The larger factor of (8) is used only on tails, never as a loss in the bounded-clique argument itself.

## 7. Limitations and checks

The conditions $b<1$ and $s<1$ serve different purposes. The first makes the marked-pair losses vanish, and the second permits the high-prime cost in (8) to be absorbed. We have not proved (1) at $\gamma=2$ or for arbitrary densities. The dependence on a rectangle or the common-minimum hypotheses remains substantial for [Erdős 604](https://www.erdosproblems.com/604). Can one control the conditional digits only at primes of a given rotation without revealing all potential changes?

The [finite checks](check_cube_root.py) and [output](cube-root-results.txt) examine the moment enumeration, the conditional kernel argument and the two likelihood bounds. See also the SS and LL diagnostics. They do not establish the asymptotic estimates or verify the cited proof inputs.
