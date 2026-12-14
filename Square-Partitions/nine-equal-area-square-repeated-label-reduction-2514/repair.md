# Deleting satellite blocks versus copying a body's support

Continue the [finite-network lemma](theorem.md) after [concentration](concentration.md). The true satellite area is $z<Z=.067$, with individual root sum at least $R(z)$, where $b=.0573$ is its only interior breakpoint. Put $x=e+z$ and $X=E+Z=.0703<a$. There is one retained **core face** per label.

## 1. A simultaneous assignment

Take the connected components of the adjacency graph of all satellites, regardless of label, with adjacency meaning common interface of positive length. Call these blocks $B$. Every block meets at least one core by a positive-length contact, since the whole face adjacency graph is connected. Distinct blocks share no interface arcs.

For a block let $I_B$ be its internal interface length counted once, let $\ell_{Bj}$ be its contact length with core $j$, and let $n_B$ be the number of cores with $\ell_{Bj}>0$. Assign the entire block to a receiver $j$ maximizing $\ell_{Bj}$, breaking ties arbitrarily. Delete interfaces rendered redundant. This joins each assigned block to its core by a positive-length contact, so each new label has just one connected open face after the erased boundaries are filled in. At a triple, the remaining valence is zero, two (a possible bend) or three. No wall tip is created; existing tips remain distinct or disappear. Thus the repaired network has the regularity required in 2504, isolated loops allowed. It has nine faces and
$$
 e'\le x,\qquad L'=L-\sum_B D_B,\qquad
 D_B=I_B+\ell_{Bj}\ \ge\
 \frac{\sum_{F\subset B} R_F}{\max(2,n_B)}. \tag{1}
$$
Here $F\subset B$ means a constituent satellite face, and $R_F$ is its original relative perimeter. Indeed $\sum_{F\subset B}R_F=2I_B+\sum_i\ell_{Bi}$ and the maximal contact is at least the mean over the $n_B$ neighbors. The estimate of $e'$ uses the changed-label area, at most $z$. The identity for $L'$ counts each deleted arc once.

The square profile of [Brezis and Bruckstein, Theorem 1](https://comptes-rendus.academie-sciences.fr/mathematique/item/10.5802/crmath.243.pdf#page=2) is the lower bound
$$
 \min\{1,\sqrt{\pi f},\sqrt{\pi(1-f)}\}
$$
for the relative perimeter at area $f$. Since every satellite is small, (1) gives universally
$$
 \sum_B D_B\ge \frac{\sqrt\pi}{9}\sum_{\rm satellites}\sqrt{f_F}
 \ge \frac{\sqrt\pi}{9}R(z). \tag{2}
$$
There is a useful refinement. Write $G$ for the **actual simple** contact graph of the nine repaired faces. If the receiver is $j$, every other neighboring core of $B$ is still in contact with $j$ after the deletion. Thus $n_B\le1+\deg_G(j)$. For any upper bound $d_j\ge\deg_G(j)\ge1$ put
$$
 \beta_j=\begin{cases}
 4&\text{receiver has no positive wall trace},\\
 2&\text{receiver has positive trace on only one wall},\\
 1&\text{otherwise},
 \end{cases}
 \qquad \alpha_j=\frac{\sqrt{\pi\beta_j}}{1+d_j}.
$$
The wall traces of all faces of $B$ are contained in those of the repaired receiver. Plane isoperimetry, reflection in one wall, or the square profile respectively give $R_F\ge\sqrt{\pi\beta_j f_F}$. Hence
$$
 D_B\ge\alpha_j\sum_{F\subset B}\sqrt{f_F}. \tag{3}
$$

## 2. Component bookkeeping with one deficit budget

Let $t$ count repaired interface components, not chambers, omitting the square boundary. Isolate each component $C$ by removing the others and call its complementary regions groups. Write $m$ for its number of groups, $k$ for the number of these with a wall interval, $h=m-k$, $H=\sum_C h$ and $\ell_C$ for the component length. By [2504, §1](../nine-equal-area-square-connected-chamber-topology-2504/theorem.md),
$$
 m\ge2,\quad\sum_C(m-1)=8,\quad\sum_C(m+h)=8+t+H,\quad \sum_C\ell_C=L'.
$$
Each group is a union of repaired faces up to null sets. An interface arc still separates different groups when isolated. If the component has tips there are $k$ of them, with distinct groups in the successive wall intervals; otherwise $k=1$. A singleton group (one repaired face) can be a group of only one component, because its nonempty relative boundary up to length-zero sets would belong to that component.

Let $s_C$ be the sum of the area deficits below $a$ of all singleton groups of $C$. Thus $\sum_C s_C\le e'\le x$. A group containing at least two repaired faces has area $\ge2a-x>a$. The same holds for any complement with at least two faces.

Write $p_0=\sqrt{\pi a}$ and $q(v)=\sqrt{\pi(a-v)}$. Charge one $p_0$ per group and one additional $p_0$ per off-wall group against $2\ell_C$. By the square profile and full-plane isoperimetry off the wall, a loss occurs only for a singleton deficit or a singleton complement deficit. For $m\ge3$, a singleton deficit $v$ costs at most $2(p_0-q(v))$; no singleton complement is possible. For $m=2$ and two wall groups, both charges are at least $q(v)$ if one group has deficit $v$, otherwise at least $p_0$. If $m=2$ with one off-wall group of area $A_0$, the two relative perimeters are both the full perimeter of that group. Their sum is at least $4p_0$ for $A_0\ge a$, and otherwise at least
$$
 4q(v)\ge p_0+2q(v),\qquad v=a-A_0,\quad 2q(X)>p_0.
$$
So **at most two** copies of the loss are needed there too. The increasing convex loss $p_0-q(v)$ vanishes at zero; concentrating the deficits into one argument maximizes the sum. If $t+H\ge6$, then
$$
 L'\ge 6p_0+q(X)\ge 3.902974574>T,
$$
a contradiction. Hence $t+H\le5$.

## 3. More than one repaired interface component

Suppose $t\ge2$, so $2\le t\le5$, $m\le8$ and $h\le3$. We use a concave, nonincreasing bound $\ell_C\ge g_C(s_C)$ on $[0,X]$. For $m=2$ take $g_C=q$ by the square profile. For $m\ge3$ and $k\le2$ take
$$
 g_C(s)=\frac{m+h-2}{2}p_0+q(s)
$$
by the preceding loss accounting within $C$.

For $m\ge3$ and $k\ge3$ use the body comparison of [2504, §2](../nine-equal-area-square-connected-chamber-topology-2504/theorem.md) with bodies normalized to unit cross-distance. If $K_i$ are compatible on contacts, put $W=\sum_n\max_i h_{K_i}(n)$, taking each wall maximum only over incident groups for its outward unit normal $n$. Let $u_1\ge\cdots\ge u_m$ be the decreasing rearrangement of the body area square roots. Then
$$
 g_C(s)=2\sum_{i=1}^m u_i\sqrt{v_i(s)}-W,\qquad
 v(s)=(a-s,a,\dots,a,(10-m)a+s).
$$
In fact every proper increasing prefix of $r$ actual group areas has sum $\ge ra-s_C$: only deficit singletons can cost anything. The prefix bounds persist for square roots by integrating the prefix sums of $\min(A,y)$ with weight $y^{-3/2}/4$. For sorted $A$ these truncated prefix sums are the minimum over $0\le j\le r$ of $\sum_{i\le j} A_i+(r-j)y$. Pairing decreasing weights with increasing roots minimizes the dot product, and decreasing nonnegative weights are nonnegative combinations of prefix indicators. This proves the comparison without changing body assignments for contacts or walls. Concavity and monotonicity follow from the formula, since $u_1\ge u_m$ and the first mass is smallest. Each body is contained in a unit disk about any point of a neighboring body. Hence $u_1\le\sqrt\pi$.

The [finite checks](coverage.md) give these endpoint lower bounds, with **one list per tested incidence valid at both endpoints**:

|$m$|$g_C(0)$ at least|$g_C(Z)$ at least|
|---:|---:|---:|
|2|$.5908$|use $q(Z)$|
|3|$1.121$|$.91$|
|4|$1.56$|$1.41$|
|5|$2$|$1.86$|
|6|$2.46$|$2.30$|
|7|$2.93$|$2.73$|
|8|$3.464$|$3.27$|

By the single sum constraint $\sum s_C\le x$, monotonicity and concavity imply
$$
 L'\ge \min_{C_*}\left[g_{C_*}(x)+\sum_{C\ne C_*}g_C(0)\right]. \tag{4}
$$
Indeed the relaxed simplex has vertices zero and the allocations of $x$ to just one component; the zero vertex cannot improve the minimum. This does not require the extreme allocations to be geometrically realized. For $m\ge3$ the worst derivative loss on $[0,X]$ is at most $\sqrt{\pi/(a-X)}<8.8$, and for $m=2$ it is at most half this, less than $P$. Replacing $x=z+e$ by $z$ in (4) and adding $Pe$ costs at most $(8.8-P)E$ if the stressed component has $m\ge3$, and nothing if $m=2$.

For a fixed unordered tuple $(m_C)$ and choice of stressed component, insert the nominal column for the unstressed terms, use $q(z)$ or the linear interpolation of the two columns for the stressed term, subtract the stated cost and add (2) **once**. This gives a lower bound for that branch of (4) plus the penalty and the deletion saving. It is concave separately on $[0,b]$ and $[b,Z]$. At $0,b,Z$, over the four, five, five and three possible unordered tuples for $t=2,3,4,5$ and all stressed choices, [the smallest checked floor](verify.txt) is $3.901423461>T$. This excludes $t\ge2$.

For clarity, the closest case $(3,7)$ means **two connected interface components** contributing respectively $3-1$ and $7-1$ to the eight new regions. Isolating one removes the other, which lies within a single group. Thus after naming the nine faces $A,B,C_1,\ldots,C_6,Y$, the group lists can be written
$$
 (A,\ B,\ C_1\cup\cdots\cup C_6\cup Y),\qquad
 (C_1,\ldots,C_6,\ A\cup B\cup Y)
$$
up to null sets: there are two and six distinct singleton groups respectively. At $z=.067$ the stress on the first component gives the calculation
$$
 .91+2.93-(8.8-7.25)\cdot.0033+
 \frac{\sqrt\pi}{9}\left(\sqrt{.0573}+\sqrt{.0097}\right)>3.901423461.
$$
This illustrates a relaxed branch bound, not a bound for arbitrary competitors without the case hypotheses.

## 4. One repaired component: assigning the two comparison ranges

Now $m=9$, $0\le h\le4$ and $k=9-h\ge5$. The [coverage certificate](coverage.md) gives for each possible actual repaired contact graph and wall word the following simultaneous data:

1. A number $s=.001$ or $.0032$ and degree upper bounds $d_i\ge\deg_G(i)$ such that $\alpha_i\ge6\sqrt{s}$ for all $i$.
2. One or two consecutive closed intervals covering $[s,Z]$, each with nine convex bodies $K_i$. In the following formulas all body coordinates are normalized by $10^6$. All cross-distances on repaired contacts and all body diameters $\delta_i$ are at most 1. Put $u_i=\sqrt{|K_i|}$ **without sorting**, $U=\max u_i\le1$, $W$ the sum of the four incident support maxima on the repaired walls, and
$$
 V=\tfrac23\sum_i u_i-W,\qquad
 C_0=\min_i\max\big\{\alpha_i,\ 2u_i+(1-\delta_i)\alpha_i\big\}.
$$
For both endpoints of each interval and at $b$ when inside it, the certification is
$$
 V-2U\big(\tfrac13-\sqrt{a-z}\big)+C_0R(z)>T. \tag{5}
$$

### 4a. The large range $s\le z\le Z$

Use the bodies of an interval containing $z$. For each block with receiver $j$, choose one of two operations **in the lower bound**, not two successive perimeter savings:

* **Merge.** In the comparison partition actually merge $B$ into core $j$. Omit all the arcs counted in $D_B$ and credit their full length in passing back to $L$. Ignore the resulting gain of core area.
* **Copy.** In the comparison partition retain every constituent face of $B$ individually and give it the very same convex body $K_j$ as the receiver. This adds the area terms $2u_j\sum_{F\subset B}\sqrt{f_F}$. Do not credit $D_B$ as deleted. On each arc counted in $D_B$ (between two such copies, or between a copy and the receiver core) the two opposing supports have sum at most $\delta_j$: their sum is a directional width of $K_j$. Only the unused capacity $(1-\delta_j)D_B$ is credited.

Here is the simultaneous accounting. Let $A_i$ be the original true core areas. In the comparison partition each core, augmented by any blocks merged into it, has area at least $A_i$. For the full boundaries apply the planar anisotropic inequality to each of those regions and to each separate copied face. The latter need not be original labels. Each wall trace is charged a support belonging to the corresponding repaired wall incidence, including traces of copied faces. Traces cover each whole side once, so the sum is at most $W$, also when a wall maximum is negative. Every retained arc not already priced by a same-body width is between bodies of a contacting repaired pair and their opposite supports sum to at most 1. This includes a copied face in contact with a nonreceiver core. No two blocks share an arc: the sets of interfaces contributing to different $D_B$ are disjoint, even when several blocks use the same receiver. The upper bound on total support payment is therefore
$$
 L-\sum_{\rm merged}D_B-\sum_{\rm copied}(1-\delta_{j(B)})D_B+W.
$$
The lower bound is $2\sum_i u_i\sqrt{A_i}+2\sum_{\rm copied}u_{j(B)}\sum_{F\subset B}\sqrt{f_F}$. For a point or segment body the zero area contribution is legitimate by translating to contain the origin and using full-boundary flux. This proves the two options can be maximized independently in each block. Applying (3) then gives
$$
 L\ge2\sum_i u_i\sqrt{A_i}-W+C_0R(z).
$$
In particular no interface shared by two copies earns two independent deletion credits.

The total positive deficit of the cores below $a$ is at most $e+z=x$. Ignore any surplus and use the convex increasing loss $1/3-\sqrt{a-v}$, vanishing at zero. Concentrating the sum of deficits and using $U$ yields
$$
 \Phi\ \ge\
 V-2U\big(\tfrac13-\sqrt{a-z-e}\big)+C_0R(z)+Pe.
$$
For fixed $z$ the right side is nondecreasing in $e$, since $P>1/\sqrt{a-X}$ and $U\le1$. Take $e=0$ **in this bound**. The resulting function is concave separately on either side of $b$ within the selected interval. By (5) this excludes the entire large range.

### 4b. The small range $0\le z\le s$

Now (3) gives $\sum_BD_B\ge6\sqrt{s}\sqrt z\ge6z$. Therefore
$$
 e'\le E+s<.04,\qquad L'+6e'\le\Phi+(6-P)e<T<3.9011.
$$
Invoke the connected-face theorem of [2504](../nine-equal-area-square-connected-chamber-topology-2504/theorem.md) on the **repaired** network. It has one of the three stated fork incidences and $L'+1.6e'\ge3.883298$. In the actual graph each corner face has degree at most 3, each single-wall face degree at most 5 and the interior face degree at most 6. Indeed a peripheral vertex has its two rim neighbors and possibly a center neighbor; only the single-wall vertices can also be endpoints of up to two fork chords. Thus the receiver coefficient in (3), now from actual degrees, is at least
$$
 \min\{\sqrt\pi/4,\sqrt{2\pi}/6,2\sqrt\pi/7\}=\sqrt{2\pi}/6.
$$
So $\sum_BD_B\ge\sqrt{2\pi z}/6>Pz$ for $0<z\le s\le\tau$, with the non-strict comparison also at zero. Consequently
$$
 T>\Phi\ge 3.883298+(P-1.6)(e+z).
$$
At $e+z=\gamma$ the last expression equals $3.9010955>T$. Hence $e+z<\gamma$, finishing the finite-network lemma.
