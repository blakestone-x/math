# Selecting from random families with dependent siblings

**Candidate family theorem.** In discrete generations, each parent independently produces one copy of a finite random list $(X_1,\ldots,X_J)$ of real displacements. Use the same law throughout. Keep the $N$ rightmost children globally, with ties decided from the information already revealed. Start at zero. Put
$$
 S(t)=\sum_{i=1}^J e^{tX_i},\qquad \psi(t)=\log\mathbb E S(t).
$$
Suppose $J\ge1$ almost surely, $\Pr(J\ge2)>0$, and for some finite $\theta>0$,
$$
 \theta\psi'(\theta)=\psi(\theta),\qquad \psi''(\theta)>0.
$$
Assume $\psi$ is finite on an open interval containing $[0,\theta]$. For some fixed $0<\delta\le1$ assume
$$
              \mathbb E S(t)^{1+\delta}<\infty
                 \quad\text{in a neighborhood of }\theta .        \tag{1}
$$
Neither family size nor jump size has to be bounded. Dependence among siblings is arbitrary under these hypotheses. The proposed common limiting velocity at fixed $N$ satisfies, for $L=\log N$ and $W=L+3\log L$,
$$
  v_N=v-\frac{K}{\theta W^2}+O(L^{-3}),\qquad
  v=\psi'(\theta),\qquad K=\frac{\pi^2\theta^2\psi''(\theta)}2 .   \tag{2}
$$
In particular the assumptions hold for the unit-time family in [the branching Lévy comparison](levy.md) with $\delta=1$. The argument uses the [exponential-moment strip estimates](../v7/tails.md) and [record method](../v7/binary-upper.md) in the earlier drafts. The main new step is a fractional power of the number of competitors. It permits infinite second moments. The constants may deteriorate as $\delta$ decreases.

For example, take $\Pr(J=k)$ proportional to $k^{-5/2}$ for $k\ge1$ and give every sibling the same standard Gaussian displacement, independent of $J$. Then $\psi(t)=\log\mathbb E J+t^2/2$ and $\theta=\sqrt{2\log\mathbb E J}$. Condition (1) holds for every $0<\delta<1/2$, while the expected number of distinct ordered child pairs is infinite. The proposed estimate becomes $v_N=\theta-\pi^2\theta/(2W^2)+O(L^{-3})$.

## 1. Speed and upper bound

Use independent family lists indexed by generation and decreasing parent rank. The maximum absolute displacement $U$ across all $N$ lists of one generation satisfies
$$
             \Pr(U>t)\le \min(1,CNe^{-ct}),\qquad \|U\|_2\le C(1+L)
$$
by the first-moment assumptions. The rank map is monotone and commutes with translations. Thus the maximum from zero is subadditive over intervals in the family array. Its absolute change is at most $U$ per step since no family is empty. Kingman's theorem gives a deterministic limiting speed of the maximum almost surely and in mean. To see the common speed at fixed $N\ge2$, in a group of $\lceil\log_2 N\rceil$ steps there is positive probability all families have at least two children. On this event the spread after the group is at most twice the sum of $U$ over those steps, by doubling from the former leader. On failure add the old spread to that bound. Conditional on the past, the group success probability is fixed and positive. The triangle inequality in $L^2$ therefore gives a contraction on the old norm plus a finite constant. The spread has uniformly bounded second moment in time at fixed $N$, so divided by time tends to zero in mean and almost surely by Borel–Cantelli.

For clarity write $\Lambda(dx)=\mathbb E\sum_i\delta_{X_i}(dx)$. Under the probability law $e^{\theta X-\psi(\theta)}\Lambda(dX)$ let $Y=\theta(v-X)$ and $\chi(s)=\log\mathbb E e^{sY}$. This centered variable has positive variance and an exponential moment of its absolute value. For small $a$ choose $\chi'(s)=a$ and put
$$
 \lambda=1-s,\quad \gamma=a+\chi(s)-sa,\quad v_w=v-a/\theta .
$$
Then $\gamma=a+O(a^2)$ with derivative $1-s$. Under the additional tilt $e^{sY-\chi(s)}$ the step $Z=Y-a$ is centered with variance $\theta^2\psi''(\theta)+O(a)$. In the coordinate $x=\theta(v_w i-P)$ at generation $i$ and position $P$, the mean offspring increment measure is $e^{\lambda Z+\gamma}$ times that centered law. Thus the walk estimates in Sections 1–4 of [the exponential-moment argument](../v7/tails.md) apply verbatim. They require only this centered law with uniform moment bounds for $0\le a\le 2K/w^2$.

For the upper bound use $w=W+C_0$, $\gamma=K/w^2-A_0/w^3$ and discount $w^{-3}$ as in Section 5 there. Every record witness estimate is a conditional **first moment** over descendants of a single particle with the history fixed through its generation. The mean measure above determines that moment, irrespective of dependence in the list. The number of candidate high particles at a generation is at most $N$. Thus the contraction for ordinary and shortened records and the telescoping argument give the upper half of (2) unchanged.

## 2. Weighted bounds through the first family

For the lower bound set $\gamma=K/w^2$. Kill at the first generation outside $[0,w]$. Let $K_h$ be the centered killed walk kernel multiplied by $e^{\gamma h}$, $d(x)=1+\min(x,w-x)$, $d_j=d(j)$, $I_j=[j,j+1)\cap[0,w]$ for integers $0\le j\le w$, and $f_h=(1+\min(h,w^2))^{-3/2}$. Through $5w^3$ steps the expected descendant kernel and the bounds just cited are
$$
 \begin{aligned}
 a_h(x,dy)&=e^{\lambda(y-x)}K_h(x,dy),\\
 K_h(x,I_j)&\le C d(x)d_j f_h,\\
 K_h(x,I_j)&\le C_\varepsilon d(x)d_j w^{-3}
                         &&(|x-j|\ge\varepsilon w),\\
 K_h(0,[0,A])&\ge c w^{-3}
                         &&(w^3/2\le h\le4w^3)
 \end{aligned}                                                     \tag{3}
$$
for fixed sufficiently large $A$ and each fixed $\varepsilon>0$. Include the identity kernel at zero. The sum of $f_h$ over this horizon is bounded.

At a split write $Z_i=\theta(v_w-X_i)$ for the actual child increments, under the original family law. Choose $\eta>0$ sufficiently small that
$$
 B=\sum_i e^{-\lambda Z_i}(1+|Z_i|)e^{\eta|Z_i|},
                  \qquad \sup_w\mathbb E B^{1+\delta}<\infty .     \tag{4}
$$
Indeed $\theta\lambda\to\theta$ and $v_w$ is bounded, so each summand is at most a constant times $e^{(\theta-\epsilon)X_i}+e^{(\theta+\epsilon)X_i}$ for fixed endpoints inside (1), taking $\eta$ small and $w$ large. For $h\ge1$ let $m_j$ be the conditional expected number in bin $I_j$ at distance $h$ from a parent at $x$, given its entire first family. Since $d(x+Z_i)\le d(x)(1+|Z_i|)$ for surviving children, (3) gives
$$
             m_j\le C e^{\lambda(j-x)}d(x)d_j f_{h-1} B.           \tag{5}
$$
If $|j-x|\ge\varepsilon w$, the factor $f_{h-1}$ can be replaced by $C_\varepsilon w^{-3}$. For $|Z_i|\le\varepsilon w/2$ use the separated bound on the remaining steps. For larger displacements use the spare factor $e^{-\eta\varepsilon w/2}$ from (4). This also treats $h=1$.

Let $U_j=\sum_{l\le j}m_l$. Equation (5) also bounds $U_j$ up to a constant because $d_l\le d_j(1+j-l)$ and $\lambda\ge1/2$. For $x\le w/4$ and $j\ge w/2$ the improved $w^{-3}$ bound holds for $U_j$ too. Use separation for $l\ge3w/8$ and the exponential factor $e^{-\lambda(j-l)}$ otherwise. Corresponding bounds from a seed without exposing its first family follow directly from (3), with $B=1$ and $h$ in place of $h-1$.

## 3. Hits without a second moment

Count hits $Z_*$ of $[0,A]$ at integer times in $\mathcal J\subset[w^3/2,4w^3]$ in one killed tree from zero. By (3),
$$
              c|\mathcal J|/w^3\le\mathbb E Z_*\le C.
$$
From any particle at $x$ the expected remaining count, including a possible immediate hit, is bounded by $C g(x)$ where $g(x)=e^{-\lambda x}d(x)$. After exposing its family the expected count strictly below it is bounded by $C g(x)B$, by (4) and summing over its children.

To bound $\mathbb E Z_*^{1+\delta}$ write $Z_*^{1+\delta}$ as a sum over distinguished hits of $Z_*^\delta$. Relative to each such hit partition the hits into itself and descendants, strict ancestors, and branches splitting away at each strict ancestor. Subadditivity of the power $\delta$ allows separate charges. The first group costs at most $C\mathbb E Z_*$ by conditional Jensen at the hit. At an ancestor at $x$, condition on its first family. For each child, the distinguished hits below that child are independent of hits below its siblings, given that family. Jensen bounds the expected $\delta$ power of the sibling count by $(C g(x)B)^\delta$. Summing the distinguished expectations over children, and charging also the ancestor if it is a hit, gives at most
$$
           C g(x)B\big(\mathbf1_{\{x\le A\}}+(C g(x)B)^\delta\big).
$$
After averaging this is at most $C g(x)^{1+\delta}$ by (4). The total ancestor mass in bin $i$ summed over all generations is at most $C e^{\lambda i}d_i$ by (3). Thus the charges sum to at most $C\sum_{i\ge0}e^{-\delta\lambda i}(1+i)^{2+\delta}<\infty$. Hölder now yields
$$
        \Pr(Z_*>0)\ge c\big(|\mathcal J|/w^3\big)^{(1+\delta)/\delta}.
                                                                    \tag{6}
$$

## 4. The fractional charge for competitors

Start $M\le N$ independent killed trees from zero. In addition to strip killing, prune all but the $N$ smallest coordinates in each generation. A first loss on the ancestry of a hit requires at least $N$ other particles with coordinate at most the candidate's coordinate in the **full** killed forest of that generation. If their number is $R$, bound the loss indicator by $(R/N)^\delta$. Given the forest through that generation the candidate's expected completions from coordinate $y$ cost at most $C g(y)$. We may sum this bound over all full candidates.

For a candidate in bin $j$, divide competitors into other seed trees and the groups that split from its path at each strict ancestor. Sum the $\delta$ powers of group sizes. At a split at $x$ with $h$ steps remaining to the candidate generation, expose the family. For a candidate reached via a particular child the other children contribute independent subtrees conditional on the family. Jensen bounds the expected powered competitor count from those subtrees by $U_j^\delta$, allowing every bin through $j$. Summing over candidate children yields the bound
$$
             C N^{-\delta}e^{-\lambda j}d_j m_j U_j^\delta.
$$
In the region $x\le w/4$, $j\ge w/2$, use (5) for $m_j$ and the separated bound for $U_j$. Averaging over the family by (4), summing $f_{h-1}$ over $h$, and including ancestor masses in bins $i$, gives per tree at most
$$
 \begin{aligned}
 &\frac{C}{N^\delta w^{3\delta}}
      \sum_{0\le i\le w}e^{-\delta\lambda i}d_i^{2+\delta}
      \sum_{0\le j\le w}e^{\delta\lambda j}d_j^{2+\delta}\\
 &\hspace{25mm}\le C\left(\frac{e^w}{Nw^3}\right)^\delta .
 \end{aligned}                                                     \tag{7}
$$
The first sum is bounded and the second is $O(e^{\delta\lambda w})$ by measuring distances from the right wall. Elsewhere $j-i\le3w/4+1$, so the exponential saving absorbs polynomial losses even without separation. For each ordered pair of distinct seed trees the same calculation uses the seed bounds at $x=0$ with no ancestor sum. Hence all expected lost hits cost at most $CM^2(e^w/(Nw^3))^\delta$. Using the separated factor on the **competitor** is important. It leaves the summable factor $f_{h-1}$ on the candidate, avoiding a possibly divergent sum of $f_{h-1}^\delta$.

If at least $M$ actual particles start at or above zero, the actual system dominates this pruned forest at every rank by matching parents in decreasing physical position and giving paired parents the same list. Deleting children in the lower process preserves the comparison. Thus the probability that the actual leader misses $v_w h-A/\theta$ at every $h\in\mathcal J$ is bounded by
$$
 \exp\left[-c M (|\mathcal J|/w^3)^{(1+\delta)/\delta}\right]
       + C M^2 \left(\frac{e^w}{Nw^3}\right)^\delta               \tag{8}
$$
by (6), independence of the full trees and Markov's inequality for lost hits.

## 5. Preparing seeds and stopping

Begin a block at the current leader, translating its position to zero. Let $\rho=\Pr(J\ge2)$. For integers $1\le r\le R=\lceil D\log L\rceil$ set
$$
       b=\left\lceil 2(1+\delta)/\delta\right\rceil+2,\qquad
       M=r^b,\qquad H=\lceil 2M/\rho\rceil,\qquad w=W-r.
$$
All such $H$ are $o(L^3)$ uniformly for the fixed law. At time $H$ at least $M$ actual particles are above or at $-B_0H$ except with probability $C e^{-cM}$ for a sufficiently large constant $B_0$. Indeed track a population from the leader capped at $M$ by keeping its best offspring and coupled by rank. Until full its size increases by at least one whenever a designated parent has two or more children. The saturation failure is bounded by a binomial lower tail. Regardless of saturation the probability of any endpoint in the entire unselected tree below $-B_0H$ is at most $\exp[H(\psi(-t)-tB_0)]$ by the first moment, for fixed small $t>0$. This avoids any assumption about a jump conditional on the family size.

At integer times $n$ in the window
$$
 \left[\left\lceil (2-1/r)L^3\right\rceil,\
          \left\lceil(2-1/(r+1))L^3\right\rceil\right)
$$
test the actual leader against $-B_0 H+v_w(n-H)-A/\theta$. The window translated by $-H$ lies in $[w^3/2,4w^3]$ and contains at least $c w^3/r^2$ times. With $e^w/(Nw^3)\le C e^{-r}$, (8) gives failure probability at most $C e^{-c r}$ for each window conditional only on the initial state. No alteration of the actual process is made for a particular test.

Stop at the first success or at $n_*=\lceil2L^3\rceil$ on total failure. Set $v_*=v-K/(\theta W^2)$. On success in window $r$ the positive loss relative to $v_*$ times the duration is at most $C(1+r^b)$ since $|v_*-v_w|\le C(1+r)/L^3$. Reaching window $r>1$ entails failure in window $r-1$. Hence the expected positive loss from successes is bounded. On total failure the absolute loss is at most $C n_*+\sum_{i=1}^{n_*} U_i$ for the generation maxima of Section 1. By conditional Cauchy–Schwarz its contribution is at most $C n_*(1+L)e^{-cR/2}$, bounded by taking $D$ large. All these estimates are uniform at the start of a block.

Repeat with fresh lists from the new leader. At most $1+n/L^3$ blocks start before deterministic generation $n$. Their expected positive losses, including the block containing the deadline, sum to at most $C(1+n/L^3)$ by conditioning at each start. Returning from that block's end to $n$ costs in expectation at most $C n_*(1+L)$ using the next $n_*$ generation maxima. Divide by $n$ and take $n\to\infty$ at fixed $N$. This proves the lower half of (2).

The borderline with only logarithmic integrability of the tilted family mass remains outside this argument. The sums in (7) and the cost of preparing polynomially many seeds both use $\delta>0$ fixed.
