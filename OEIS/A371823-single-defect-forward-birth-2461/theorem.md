# One two-deletion defect forces a nearby future circular birth

## 1. Results and scope

For a linear permutation $P$ of size $m\ge1$ set $U=2^m$. A mask selects a subset of the labels, read in the given order. Write $a(X)$ for the standardized pattern of a mask $X$, $\mathcal T(P)$ for the set of distinct types (including empty), $D(P)=|\mathcal T(P)|$, $d(P)=D(P)/U$. At gap $g=0,\ldots,m$ let $B_g(X)$ count the selected letters among the first $g$ positions, and $R_g(a)$ be the set of these counts over mask witnesses of $a$. Put
$$
 \Psi(P,g)=U^{-1}\sum_{a\in\mathcal T(P)} (|R_g(a)|-1),\qquad
                  \psi(P)=\max_g\Psi(P,g).
$$
Linear breadth is the minimum over different labels of their absolute position difference plus their absolute value difference (infinite for a singleton). A bond in a pattern is a pair of consecutive positions carrying consecutive values in either order. Write $b(a)$ for the number of bonds, counting overlapping ones separately. A fair mask has independent bits of parameter $1/2$.

**Finite host theorem.** There is an absolute constant $C_b$ such that for every $P$,
$$
                 \mathbb E_{\rm fair} b(a(X))
                       \le C_b\ln(1/d(P)).                      \tag{1}
$$
For each $0<c\le1$ there is $\delta(c)>0$ such that
$$
       d(P)\ge c,\qquad \operatorname{breadth}(P)\le3
                       \quad\Longrightarrow\quad \psi(P)\ge\delta(c).
                                                                  \tag{2}
$$
No maximizing hypothesis is used in these two inequalities. The pair can involve any labels. In particular there is no requirement that the pair be new, or near either end or a large label.

**Single-defect theorem.** Start from a fixed nonempty permutation seed. Each step inserts the new maximum, allows any cyclic shift and chooses a linear word maximizing $D$, with arbitrary maximizing ties. Consider two-deletion failures only at lengths greater than two. Let $p_m$ denote the actual chosen word. At the step introducing $n$ let
$$
      \beta_n=\min_{x<n}\big(n-x+
               \operatorname{dist}^{\circ}_n(\mathrm{pos}_n(n),
                                               \mathrm{pos}_n(x))\big),
 \qquad \operatorname{dist}^{\circ}_n(i,j)=\min(|i-j|,n-|i-j|).
$$
For this path there exist finite integers $L,H,m_0$ such that for every $m\ge m_0$,
$$
 \#\{\text{types obtained by two deletions in }p_m\}<\binom m2
 \quad\Longrightarrow\quad
                \min_{1\le t\le L}\beta_{m+t}\le H.              \tag{3}
$$
This applies to each individual failure, including an old pair that has remained short for many steps. The witness is strictly later and is measured on the circle. It need not be visible in the later chosen cut, nor involve the original pair.

**Interval corollary.** For every interval of $T$ consecutive rows, including intervals arbitrarily far out, the number of these failures is
$$
                         O_{\rm path}(T/\log(2+T))               \tag{4}
$$
without removing an exceptional set. In particular the path has a finite upper bound on the length of every consecutive run of failures.

The previous [1615] estimate for general fixed deletion order leaves a weighted-summable exceptional set in its **interval** statement. We use only its separate birth count; see §6 and [dependencies.md](dependencies.md). Neither (3) nor (4) rules out infinitely many individual failures. In particular this is not a resolution of the [A371823](https://github.com/oeis/oeisdata/blob/main/seq/A371/A371823.seq) conjecture at every row after six of [A371822](https://github.com/oeis/oeisdata/blob/main/seq/A371/A371822.seq).

## 2. The mean number of bonds and disjoint endpoints

Identify a site with its label; its first coordinate is its position. For each pair $e=\{x,y\}$ of host sites let $S_e$ be the union of its two **closed** intervals in the position and value orders. Write $r_e=|S_e|$. This includes both endpoints and all the intervening sites in either order (equivalently, $S_e$ is the two endpoints together with their open span in [Bevan, Homberger and Tenner, Definition 2.10](https://arxiv.org/html/1608.06931v3#S2)). Write $d_{\rm max}$ for the larger of the two coordinate distances. Then
$$
  d_{\rm max}(x,y)+1\le r_e\le
       |\mathrm{pos}(x)-\mathrm{pos}(y)|+|x-y|\le2d_{\rm max}(x,y),
$$
since the two closed intervals share at least their endpoints. The pair forms a bond in the mask exactly when its endpoints are selected and the rest of $S_e$ is omitted. Thus the left side of (1) is
$$
                               \mu=\sum_e 2^{-r_e}.              \tag{5}
$$

Choose a matching $\mathcal M$ of disjoint endpoints by repeatedly taking a pair of minimum $r_e$ on the remaining sites and removing both endpoints. The sizes $r_e$ throughout refer to the **original** host. Put $\lambda=\sum_{e\in\mathcal M}2^{-r_e}$. We claim
$$
                                  \mu\le275\lambda .             \tag{6}
$$
When a pair of size $r$ is taken, the remaining sites just before this removal are mutually separated by at least $r/2$ in $d_{\rm max}$. For each endpoint the number of possible partners with support size at most $t\ge r$ is at most $(1+4t/r)^2\le25(t/r)^2$, by packing disjoint interiors of squares of side $r/2$ in the centered square of side $2t+r/2$. Charge each pair to the step removing its first endpoint, including the chosen pair only once. Its step's charge is at most
$$
        50\cdot 2^{-r}\sum_{u\ge0}(1+u/r)^2 2^{-u}
                 \le275\cdot2^{-r}
$$
because $r\ge2$ and the three series with factors $1,u,u^2$ have sums $2,2,6$. This proves (6).

## 3. Exponential avoidance of the replacement events

For $e\in\mathcal M$ let $F_e$ be the event that just the **later endpoint in position** is selected in $S_e$. Its probability is $p_e=2^{-r_e}$. Replacing that endpoint by the earlier one changes neither order of the selected pattern. Consequently the lexicographically earliest position list per type avoids all $F_e$, so
$$
                         d(P)\le\Pr(\text{no }F_e).               \tag{7}
$$
The supports may overlap. Call two different events neighbors when their supports meet, and order events by nondecreasing support size, breaking ties arbitrarily. We show with $A=8192$ that for every $e$,
$$
 \sum_{f>e,\ f\sim e}p_f\le A,\qquad
 \sum_{f>e,\ f\sim e}\Pr(F_f\mid F_e)\le A.                       \tag{8}
$$

For a prescribed site, at most $8t^2$ pairs of support size $t$ can contain it in their support: both endpoints must be within $t-1$ of it in at least one common order, with at most $(2t)^2$ choices there. Thus there are at most $8t^3$ neighbors of size $t\ge r_e$. This gives the first bound. It also deals with the second for neighbors with $|S_e\cap S_f|<t/2$, since the conditional probability is then at most $2^{-t/2}$, including inconsistent prescriptions.

For the remaining neighbors we use a pointwise bound. In a given mask, every site lies in at most four supports of **occurring** matching events. In one order, an interval of such a support has a single selected site, its selected endpoint. For an omitted site that it contains, the endpoint must be a nearest selected site to the left or to the right. For a selected site that it contains, the endpoint must be that site. Each endpoint belongs to at most one matching pair. There are thus at most two such intervals for each order. Any remaining neighbor has overlap at least $t/2\ge r_e/2$, so at most eight can occur simultaneously by summing the site loads on $S_e$. This proves (8), since $8+8\sum_{t\ge1}t^3(3/4)^t=7016<A$ and $2^{-1/2}<3/4$. The series is obtained by applying $(x\,d/dx)^3$ to $1/(1-x)$ at $x=3/4$.

### An elementary avoidance bound

Write $a_e=\sum_{f\sim e}p_f$. By (8)
$$
 \sum_e p_e a_e\le2A\lambda,\qquad
 \sum_{e<f,\ e\sim f}\Pr(F_e\cap F_f)\le A\lambda .
$$
Discard events with $a_e>4A$, losing at most half the total probability sum. On the remaining events independently require an extra bit of success probability $q=1/(32A)$, one separate bit per event independent of all host bits. Write $E_e$ for these thinned events, $p'_e=q p_e$ and $\lambda'=\sum p'_e$. We have
$$
 \lambda'\ge q\lambda/2,\qquad
 \max_e\sum_{f\sim e}p'_f\le1/8,\qquad
 \Delta'=\sum_{e<f,\ e\sim f}\Pr(E_e\cap E_f)
          \le q^2 A\lambda\le\lambda'/16 .                       \tag{9}
$$

For a collection $S$ of other retained indices let $N_S$ mean that no event in $S$ occurs. All conditioning events have positive probability by the independent thinning. We first prove
$$
                              \Pr(E_e\mid N_S)\le2p'_e.           \tag{10}
$$
Use induction on $|S|$. Partition $S$ into neighbors $T$ of $e$ and nonneighbors $R$. If $T$ is empty there is independence because of disjoint underlying bits. Otherwise $|R|<|S|$ and by induction $\Pr(N_T\mid N_R)\ge 1-2\sum_{f\in T}p'_f\ge3/4$. Since $\Pr(E_e\mid N_R)=p'_e$, division gives (10).

Also, for $f\in T$,
$$
                  \Pr(E_e\cap E_f\mid N_R)\le2\Pr(E_e\cap E_f).
$$
Indeed remove the neighbors of $f$ from $R$, leaving indices independent of the joint event. By (10) and (9), conditioning on absence at all the remaining removed indices costs at most a factor $4/3$. Thus
$$
 \Pr(E_e\mid N_S)
 \ge \Pr(E_e\cap N_T\mid N_R)
 \ge p'_e-2\sum_{f\in T}\Pr(E_e\cap E_f).
$$
Take $S$ to be the preceding indices in turn. Multiplying the conditional avoidance probabilities and using $1-z\le e^{-z}$ gives
$$
   \Pr(\text{no }F_e)
       \le\Pr(\text{no }E_e)\le \exp(-\lambda'+2\Delta')
       \le\exp(-\lambda/(128A)).
$$
For an empty matching the conclusion is immediate. Equations (5)–(7) now give (1) with $C_b=275\cdot128A$.

## 4. Coding a bond at two specified host sites

Fix two sites $x,y$ in position order $x$ before $y$. Count the types admitting a realization that selects both and makes them a bond in the selected pattern. The number is at most
$$
                     4U\Psi(P,g_x)\le4U\psi(P),                 \tag{11}
$$
where $g_x$ is the gap immediately **after** $x$. Indeed take one such witness per type and delete $y$ from it. Deleting $x$ instead gives the same standardized type $a$ because the two letters formed a bond, but changes the rank at $g_x$ by one. Thus $|R_{g_x}(a)|\ge2$. The type $a$, the rank at $g_x$ after deleting $y$, and the sign of the bond recover the input type: just after that rank insert a letter immediately above or below its value in the selected order. Hence the number is at most
$$
               2\sum_{a:|R_{g_x}(a)|\ge2}|R_{g_x}(a)|
                       \le4U\Psi(P,g_x).
$$

As a separate aggregate consequence,
$$
                 \sum_{a\in\mathcal T(P)} b(a)
                            \le4U\sum_{g=0}^m\Psi(P,g).           \tag{12}
$$
Choose one realization per distinct type and perform the same charge for every bond of that realization. At a fixed $g_x$ the data recover both the input type and the index of its bond. So no two such charges agree, even for overlapping bonds. Unlike (5), (12) counts each type once, not once per mask.

## 5. One blocker can be removed

Suppose $d(P)\ge c>0$ and there are two labels $x,y$ in this position order at total linear distance at most three. Let $\psi=\psi(P)$ and let $N$ count the types with a witness selecting both endpoints. We have
$$
                         N/U\ge c/4-3\psi/4.                     \tag{13}
$$
To require any additional selected site, take one witness per type satisfying the preceding requirements and add that site if absent. Unchanged inputs number at most the new type count. A changed input is determined by its output type and prefix count through the newly selected site: erase the corresponding entry. Thus the changed inputs number at most the new type count plus $U\psi$. The new count is at least half the old count minus $U\psi/2$. Apply this twice.

At distance two the pair automatically forms a bond when selected, so (11) proves the claim directly. At distance three there is exactly one intervening site $z$ in one of the two orders and none in the other order. Choose one witnessing mask for each of the $N$ types in (13). Inputs omitting $z$ already have a bond there and number at most $4U\psi$.

Let
$$
          B=\max(1,\lceil 16 C_b\ln(1/c)/c\rceil),\qquad
          J=\lceil\log_2(16/c)\rceil.
$$
Discard inputs whose type has more than $B$ bonds. This loses at most $cU/16$ by (1) and Markov's inequality: the chosen input masks are distinct and lie in the set of **all masks** satisfying that bond count, whose cardinality is the fair probability times $U$. We do not assume fair distribution on the chosen representatives.

For each remaining input selecting $z$, delete $z$ from that mask. The resulting type $a$ has a bond at $x,y$. All outputs thus lie in a family $\mathcal A$ with $|\mathcal A|\le4U\psi$ by (11). Each such output used here has at most $B+2$ bonds: removing one letter creates at most one new adjacency in each of the position and value orders, and each new bond needs at least one such new adjacency. For any single specified gap $g$,
$$
                 \sum_{a\in\mathcal A}|R_g(a)|
                             \le|\mathcal A|+U\psi\le5U\psi.     \tag{14}
$$

* **The intervening site is in value.** The positions of $x,y$ are adjacent, and their values differ by two. Specify which bond of $a$ corresponds to them. This determines the value rank at which to reinsert $z$, between those two consecutive ranks. Its position slot is the output mask's selected count through $z$. By (14) there are at most $5(B+2)U\psi$ input types.
* **The intervening site is in position.** Here the values of $x,y$ are consecutive. Specify the bond of $a$; its positions give the slot of $z$ between them. To recover the missing value rank, use as proxies the $J$ host labels immediately below $z$ in value, or all lower values if fewer. When the list has length $J$, discard inputs selecting none, losing at most $2^{-J}U\le cU/16$ distinct input masks. The deleted label is not in the list. Among the undiscarded inputs, if a proxy survives, specify the largest retained proxy and the output mask's selected count through that proxy's position. The entry at this index in $a$ is the proxy's value rank, precisely the number of selected values below $z$. The missing rank is one higher. If no proxy survives on a short list, the missing value is smallest. By (14) and the bound on $|\mathcal A|$, these at most $J+1$ cases cost at most $5(J+1)(B+2)U\psi$ input types.

In either case the data recover the standardized input, which suffices because there was just one input witness per type. There is no count of two independently varying prefix ranks. Combining with (13) gives
$$
       c/4-3\psi/4\le 4\psi+c/8+5(J+1)(B+2)\psi.
$$
Thus (2) holds in both distance cases with
$$
                       \delta(c)=\frac{c}{40(1+(J+1)(B+2))}.
$$

## 6. Application to the greedy path

By [1350] fix $c>0$ with $d(p_m)\ge c$ on all sufficiently late rows. By [Bevan, Homberger and Tenner, Theorem 2.25](https://arxiv.org/html/1608.06931v3#S2.Thmtheorem25), for $m>2$ the failure in (3) is equivalent to linear breadth at most three. Equation (2) therefore forces $\psi(p_m)\ge\delta(c)$ on every such late failure.

### The individual witness

Use [2452, (1)–(2)]. That theorem is for the same full-rotation maximizing path, not a changed cut. Choose a sufficiently large **fixed** integer $j$ so that its upper bound $C_1j^6 2^{-j}$ on $\psi$ is below $\delta(c)$, with $C_1$ the absolute constant implicit there. Set $L=10j$ and $H=\lceil Cj^2\rceil$, where $C$ is the birth-threshold constant of [2452]. After its starting threshold at this $j$, absence of any birth at most $H$ in the next $L$ steps would contradict the forced lower bound on $\psi$. This proves (3); no history of the defective pair was used.

### The interval bound

The input here is precisely the **birth** estimate in [1615, §3, (1)]: for any fixed $K,l$ the number of directed arcs born at their later label's insertion, having length $l$ then and label difference at most $K$, is $O_{K,l,\rm path}(T/\log(2+T))$ on every interval of $T$ steps. Its proof prunes the edge-subdivision forest and uses the bound $J_M\ll_{\rm path}(1+M)^3 2^M$ on directed arcs with length plus label difference at most $M$ in any row. It does not remove the weighted exceptional set used later in [1615] to treat **visibility**.

For completeness the required arc hypothesis also follows here from (1). Each visible such arc contributes a different pair with $r_e\le M$ to (5), so their number is at most $2^M C_b\ln(1/c)$ in sufficiently late rows. At most $M^2$ further arcs cross the cut when the row length exceeds $2M$; for smaller rows bound all ordered pairs by $4M^2$. Enlarge the constant for the finite initial segment. The only circular operation is subdivision of one edge at each insertion, as required.

Every $\beta_n\le H$ supplies at least one directed birth of length $1\le l<H$ and label difference at most $H$. Thus summing the cited estimate with $K=H$ gives $O_{\rm path}(T/\log(2+T))$ such birth steps in an interval. For $I=[a,b]$ of length $T$, charge every qualifying late defect in $I$ to one birth in $[a+1,b+L]$. Each birth has at most $L$ possible charged rows. In particular the extra right boundary contributes at most $L^2$ charges, even if all the extra $L$ rows are births. Including the bounded initial segment, the count is at most
$$
                  m_0+L^2+O_{\rm path}(LT/\log(2+T)),
$$
which proves (4). A sufficiently long interval cannot consist entirely of failures since this bound is $o(T)$ uniformly in the starting index.

## 7. Reproduction

The [exact diagnostic](verify.py) checks finite identities and charges including simultaneous bonds, replacement supports, and both one-blocker decoders. Printed example tuples give, in order, $D$, the total number of bonds over distinct types, $U\sum_g\Psi(P,g)$, the number of distinct types with at least two bonds, $U\mu$ and $U\lambda$. The calculations do not establish the infinite-path statements. Run with Python 3.9+ and assertions enabled, comparing with [the replay](replay.txt):

~~~bash
set -eo pipefail
python3 -IB verify.py | cmp - replay.txt
~~~

This is a conditional witness for every late failure, not a claim that there are no failures. No priority or external-review claim is made.
