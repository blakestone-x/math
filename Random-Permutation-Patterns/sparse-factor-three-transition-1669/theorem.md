# When permutation-pattern multiplicities stop being powers of two

## 1. Results

Choose a uniform permutation of length $k+m$ and, independently, a uniform $k$-subset of positions. Let $M$ be the number of $k$-subsets with the same relative order as the sample, counting the sample itself. Put
$$
 \rho=\frac{m}{k^2},\qquad \tau=\frac{m^2}{k^3}=k\rho^2,\qquad
 \lambda=\frac{4m}{k},\qquad L=\rho+\tau,\qquad
 R=\rho/k+\rho^2+\rho\tau,\qquad \nu=6\rho+42\tau .
$$
Write $\mathcal D=\{1,2,4,8,\ldots\}$, and let $P,T$ be independent Poisson variables with means $\lambda,\nu$. Total variation is the supremum over events.

**Theorem 1 (the factor of three).** As $k\to\infty$ and $1\le m=o(k^2)$,
$$
 \Pr(M\notin\mathcal D)=1-e^{-\nu}+o(\min(1,L)).               \tag{1}
$$
Also
$$
 d_{\rm TV}(\mathcal L(M),\mathcal L(2^P))=1-e^{-\nu}+o(1),    \tag{2}
$$
where the error is $o(\min(1,L))$ if $k=o(m)$. In particular the distance goes to zero precisely when $m=o(k^{3/2})$, goes to $1-e^{-42c^2}$ if $m/k^{3/2}\to c\in(0,\infty)$, and goes to one if $k^{3/2}=o(m)$.

When $\tau$ is bounded we have the stronger joint model behind this transition:
$$
 d_{\rm TV}(\mathcal L(M),\mathcal L(2^P3^T))\to0,\qquad
 d_{\rm TV}(\mathcal L(M\mid M\in\mathcal D),\mathcal L(2^P))\to0.  \tag{3}
$$
The proof establishes independent Poisson approximation of the actual isolated-single count and three types of interacting components in the same host and sample, not just the probability in (1).

**Theorem 2 (the Gaussian center).** Uniformly for large $k$ and $0\le m\le c_0 k^2$ with an absolute $c_0>0$,
$$
 \mu:=\mathbb E\log_2 M
 =\lambda+(6\log_2 3-16)\rho+(42\log_2 3-68)\tau+O(R).          \tag{4}
$$
For $k=o(m)$ and $m=o(k^2)$ the typical-host normal law centered by $\mu$ in the companion *Gaussian fluctuations of pattern multiplicity in a typical permutation* admits the center $\lambda$ with the same standard normal limit **if and only if** $m=o(k^{5/3})$. The explicit center in (4) without the error works up to $m=o(k^{9/5})$.

All statements concern the pattern chosen by a random occurrence. The distributional statements (1)–(3) average over hosts. The case $m=0$ is deterministic.

## 2. Graphs, clusters and exceptional components

Use independent uniform points in the unit square on labeled vertices; the two coordinates give independent orders. Fix the selected set $S$ of size $k$. Each occurrence corresponds to the injection from $S$ matching positions in the first order, which must also be increasing in the second. We use two companion papers:

* *Sparse recurrence of permutation patterns: real moments, uniqueness and large deviations* (Moments), theorem SHA-256 cdd96b240aa6feb8cc36cb82ce9062088a67490eb32801e2c257f1eac33b5e64, §§2–3.
* *Gaussian fluctuations of pattern multiplicity in a typical permutation* (Gaussian), theorem SHA-256 4d6077ce24fb94734000d4aec47dda4b54200253b13aa51ff247f71172f04294, (1), (4) and (9).

Here are the needed definitions and counting facts. For any tuple of successful maps let $A$ be the union of moving selected domains, $F=S\setminus A$ the common fixed set and $B$ the used outside labels. Put $a=|A|$, $b=|B|$, $u=a+b$. In each order the occupied gaps of $F$ are called runs. Let $v,w$ count these runs; exterior gaps are included. Each arrow stays in one run of each order. Form the bipartite graph joining the two runs containing each active vertex in $A\cup B$; its components are clusters. Let $c$ count the components of the union of the arrows on the active vertices, disregarding colors and directions. Each contains a selected and an outside vertex. Hence $c\le\min(a,b)$, and $v+w\le c+1$ for a single cluster.

The conflict graph $\mathcal G$ has as vertices all nonidentity maps having one cluster, called connected maps. Two distinct such maps are adjacent if their moving selected domains intersect, their outside sets intersect, or their moving selected points contain a consecutive pair across the two domains in either selected order. By Moments (3), $M$ is exactly the number of independent sets of $\mathcal G$. Indeed every map splits uniquely into its connected run components and any compatible collection recombines. For one map, the moving selected points form a connected set under selected-order adjacency exactly when the map is connected: every outside vertex and its source belong to the same two runs. A **single** moves one selected point; $J$ counts these vertices of $\mathcal G$.

A connected set of vertices of $\mathcal G$ gives a tuple with one cluster. Adding maps cannot split retained runs, and a conflict joins the clusters. For fixed tuple length $h\ge1$, the sum of expected counts of one-cluster tuples with given $a,b,c$ is bounded by
$$
 C_h^{\,u}\,k\rho^b k^{c-a}.                                \tag{5}
$$
This is Moments (8). We also use the product bound preceding that equation: a local template (active orders, selected positions, run cuts and colored maps) with one cluster has upper weight
$$
 W=\frac{(m/k)^b k^{v+w-u}}{v!w!}\,e^{(a-v-w)_+}.              \tag{6}
$$
For several clusters with specified local templates, after summing interleavings of their runs the upper weights multiply. For fixed $h$ there are at most $h$ colors; when prescribing which colors occur locally, other colors may be padded by identity maps. Thus products of connected sums bound tuples with a fixed number of clusters up to constants depending only on $h$. Formula (5) holds for the connected weight sums themselves, by the word and automorphism count in Moments. The case $m=0$ can be omitted.

Call a single cluster **ordinary** if it has one of the following parameter sets:
$$
 \begin{array}{c|c|c|c}
 b&a&c&v+w\\ \hline
 1&1&1&2\\
 1&2&1&2\\
 2&1&1&2\\
 2&2&2&3
 \end{array}                                                \tag{7}
$$
Every other cluster is exceptional. For fixed $h$ the connected weight sum for exceptional clusters is $O_h(R)$. Indeed $b=1,a\ge3$ costs $O_h(\rho/k)$ by (5); $b=2,a>c$ costs $O_h(\tau/k)=O_h(\rho^2)$; $b\ge3$ costs $O_h(k\rho^3)=O_h(\rho\tau)$. In each sum use $1\le c\le b$, $u\le 2b+a-c$ and geometric summation for sufficiently large $k$ and sufficiently small $\rho$. For $b=2,a=c=2,v+w=2$ use the extra $1/k$ in (6) directly, since only finitely many such templates occur. These are all omissions from (7).

## 3. Local placements and enumeration

A placement is specified by subsets $A\subset S$, $B\subset S^c$ together with the orders they inherit and the runs given by $F=S\setminus A$. Its local maps are all increasing injections fixing $F$ and sending $A$ into $A\cup B$, including the identity. Their nonfixed arrows stay within runs. Require that all vertices in $A\cup B$ are active for this family. We count a placement once, not once per possible ordering of its maps. A **patch** is such a placement in one of the last three rows of (7), with the parameters taken on the whole family.

First consider a whole connected component of $\mathcal G$, with parameters determined by its vertices together. If ordinary, its local nonidentity maps are precisely those vertices. Indeed there are at most two moving selected points in the union. If there are two they are adjacent in at least one selected order by (7), so any nonidentity local choice is connected. It shares a moving domain point with some component vertex, hence belongs to the component if not that vertex already. The component is a clique. The first row of (7) gives one isolated single; the other rows give the patches in the following table. The same reasoning shows each patch, even without maximality, consists of a clique of two or three maps, besides the identity choice.

Write $d$ for the number of local choices including the identity, and $j$ for the number of single choices. The weight column sums $1/(v!w!)$ over the indicated templates with slots indexed by the first order, with no choice of actual labels. The letter identifies the type of patch.
$$
 \begin{array}{cc|cc|c|c}
 a&b&d&j&\text{type}&\text{weight}\\ \hline
 2&1&3&1&U&4\\
 2&1&3&2&V&2\\
 1&2&3&2&V&18\\
 2&2&3&1&U&16\\
 2&2&3&2&V&8\\
 2&2&4&2&W&32
 \end{array}                                                \tag{8}
$$

* For $a=2,b=1$ all three points are in one cell. Activity forces a monotone triple: if a map moves both selected points they form with the outside point a directed chain, monotone in either order. If only singles move, both selected points must be replaceable, putting the outside point between them in both orders. Conversely a monotone triple has three choices. There are two relative orders; selecting consecutive members gives $j=1$, selecting the two extremes gives $j=2$.
* For $a=1,b=2$ there are three positions for the selected slot and six second orders, with both singles valid.
* For $a=b=2$ there is one common run in one order and two in the other. The latter each contain exactly a selected and an outside slot. This follows from $a=c=2$: the arrows assign distinct targets to distinct sources. Name these two cells A and B in increasing order in the two-run coordinate. In the shared order list the four slots by cell. A choice of one slot per cell is valid if their comparison is the same as for the sampled choice. For AABB and BBAA all four choices work, with two singles and a simultaneous move. For ABBA and BAAB one cell's choice is forced, violating activity. For ABAB and BABA only the majority comparison allows activity. Its three choices form a path under changing one cell: the two end choices have one single and one simultaneous move, the middle choice two singles but no simultaneous move. The two within-cell orders in the other coordinate are independently free. There are four such order choices. Swapping coordinates contributes a factor of two, cancelling $v!w!=2$. This gives $2\cdot2\cdot4=16$, $2\cdot1\cdot4=8$ and $2\cdot4\cdot4=32$ in the last three rows.

Let $H_U,H_V,H_W$ count all planted patches of each type, whether whole components or not. Write $C_U,C_V,C_W$ for just the whole ordinary components of these types, and $F_1$ for the number of components consisting of a single isolated single.

**Exceptional remainder.** Let $N$ count vertices in exceptional components of $\mathcal G$. Then
$$
 \mathbb E\!\left[N+\sum_{i=U,V,W}(H_i-C_i)\right]=O(R).       \tag{9}
$$
Indeed in an ordinary component each vertex has the same permitted local context described by its row of (7). The only patch inside it is the whole component if it is a patch. To see this directly, in the three-slot cases no smaller active support is a patch. In the four-slot case each outside target is tied to its own unique selected source, so no three-slot patch can arise, and using both targets already gives the same placement.

In any exceptional component of at most three vertices, take the tuple of the whole component. In any larger component every vertex and every patch inside it extends to a connected set of exactly four vertices, by adding neighbors. Such a four-tuple of distinct vertices is necessarily exceptional: in the first three rows of (7) the number of nonidentity choices is at most two. In the last row each moving selected point can only stay or use the one target in its run of the two-run coordinate, so there are at most three nonidentity choices. Each tuple here covers at most four vertices and at most $2^4$ patches, since the active support of a patch is recovered from its nonidentity choices and determines its placement. Summing the exceptional bound of §2 for $h=1,2,3,4$ proves (9).

Independent-set counts multiply over components. Thus on $N=0$ we have
$$
 J=F_1+H_U+2H_V+2H_W,\qquad
 M=2^{F_1+2H_W}3^{H_U+H_V}.                                 \tag{10}
$$
In general every whole type $U$ or $V$ component contributes a factor of three, regardless of other components. The logarithm of the independent-set count of a graph with $l$ vertices lies in $[0,l]$, as does its single count. With $\delta_j=\log_2 3-j$, (9) gives
$$
 \mathbb E\big|\log_2 M-J-\delta_1 H_U-\delta_2 H_V\big|=O(R).   \tag{11}
$$

## 4. Counting planted patches, including overlap

Define
$$
 \Lambda_U=4\rho+16\tau,\qquad
 \Lambda_V=2\rho+26\tau,\qquad
 \Lambda_W=32\tau.
$$
For one local template, fixing the relative orders of its active slots and its runs, its expected number of placements is
$$
 (k)_{\underline a}(m)_{\underline b}
 \left(\frac{(k-a)!}{(k+b)!}\right)^2
 \binom{k-a+1}{v}\binom{k-a+1}{w}.                            \tag{12}
$$
A falling factorial counts ordered selections without repetition. Assign the distinct active labels to their slots, then in each order permute the fixed points and choose the occupied gaps. No requirement is imposed on other occurrences. For patches $v+w=a+b-1$ by the last three rows of (7), so this is
$$
 \frac{1+O(1/k)}{v!w!}\frac{(m)_{\underline b}}{k^{b+1}}.
$$
For $b=1$ the last ratio is $\rho$ and for $b=2$ it is $\tau-\rho/k$. Thus
$$
 \mathbb E H_i=\Lambda_i+O(R),\quad i=U,V,W .                  \tag{13}
$$
From (11), (13) and $\mathbb E J=4km/(k+1)^2=\lambda-8\rho+O(\rho/k)$ by Gaussian (9), we get (4).

Consider mixed falling factorial moments of $H=(H_U,H_V,H_W)$ of any fixed total order $r\ge2$. Such a moment counts ordered lists of distinct patches of specified types. Encode each patch by its two or three nonidentity maps in canonical order (e.g. lexicographic order of their image position lists). A block of these colors recovers its active labels and hence the patch. Every cluster in the joint tuple contains one or more entire patches.

If a cluster contains two or more distinct patches it must be exceptional. With one outside label and two selected points a patch already uses all three slots. With two outside labels and $a=c$, each outside label is assigned to one unique selected source, since every arrow component has exactly one domain vertex. A patch using just one outside label and two selected points is then impossible, because its arrows connect those selected points. All remaining patches in the cluster use both outside labels and hence the same sources, forcing identical placements. This proves the assertion in all ordinary rows of (7). Consequently a cluster with a collision costs $O_r(R)$ and a singleton-patch cluster costs $O_r(L)$ by (5)–(8). By the product bound, all lists with fewer than $r$ clusters have total expected count
$$
 O_r\!\left(R\sum_{j=1}^{r-1}L^{j-1}\right),                  \tag{14}
$$
using $R=O(L)$ for small $\rho$. This argument counts simultaneous moves and overlapping substitutions without assuming independence.

For lists with $r$ clusters, interleave the runs of the prescribed local templates in each order. The clusters are identified by their list positions, even for equal template types. If $a,b,v,w$ are the aggregate parameters, the exact count in expectation is (12) multiplied by
$$
 \frac{v!w!}{\prod_{\ell=1}^r v_\ell!w_\ell!}.
$$
Indeed a run of one cluster cannot merge with another; conversely the global fixed labels between runs keep every placement intact on restriction, since all other clusters occupy different gaps. There is no symmetry divisor for this ordered list. Now $v+w=a+b-r$ by adding the single-patch identities. Hence the leading ratio is $(m)_{\underline b}/k^{b+r}$, and summing choices from (8) gives, for $r_i$ patches of each type,
$$
 \mathbb E\prod_i (H_i)_{\underline{r_i}}
 =\prod_i\Lambda_i^{r_i}
 +O_r\!\left((1/k+1/m)L^r+R\sum_{j=1}^{r-1}L^{j-1}\right).     \tag{15}
$$
Here $(m)_{\underline b}/m^b=1+O_r(1/m)$, also valid if $m<b$ after increasing the constant. For each fixed $r$ take $k$ large and $\rho$ sufficiently small as required by the counting bounds; the asymptotics $m=o(k^2)$ suffice.

## 5. Independence from singles when $\tau$ is bounded

Write $Q_\lambda$ for the law of $P$. Under $m=o(k^2)$ with $\tau$ bounded we prove
$$
 d_{\rm TV}\left(\mathcal L(J,H_U,H_V,H_W),
 Q_\lambda\otimes Q_{\Lambda_U}\otimes Q_{\Lambda_V}\otimes Q_{\Lambda_W}\right)
 \longrightarrow0.                                         \tag{16}
$$

First plant a fixed list with separate clusters as in §4, conditioning on the actual label assignments, active orders and gap choices in each coordinate, but not the identities in the fixed slots. Set $f=k-a$, let $Y$ be the $m-b$ unused omitted labels, and write $j_*$ for the sum of the $j$ entries of these patches in (8). The conditional count of singles from $A$ to $B$ is exactly $j_*$: the placements are separated by $F$ in both orders. We claim that the conditional law of $J$ is within $O_r(\rho+1/k)$ in total variation of the law of $j_*+P$.

In one coordinate use $f+u$ sorted independent uniforms and assign the $f$ labels of $F$ uniformly to their specified slots. The active labels occupy their own prescribed slots, and $Y$ has independent uniform coordinates. Do this independently in both orders. This is the correct conditional model. Couple to an unconditioned sample of $f$ selected labels and $m-b$ omitted labels as follows. For each order choose a uniform $f$-subset of the same $f+u$ slots independently, and transfer the labels of $F$ to it using a bijection determined by the two sets of slots that fixes their intersection. Ignore the other slots and keep $Y$ unchanged. The new selected coordinates are iid uniforms in random label order: the slots are a uniform subsample of the order statistics and the labeling remains uniform. The two axes are sampled independently.

For an anchor in $F$ and an outside label in $Y$, in either version a one-coordinate single test passes with probability at most $(u+2)/(f+u+1)$ given all slot sets and label assignments. Indeed the outside point is uniformly inserted and the two neighboring selected slots or rectangle ends allow at most $u+2$ insertion gaps. A one-coordinate discrepancy requires a moved anchor or a changed neighboring selected slot. There are $O(u)$ exceptional fixed slots, since at most $u$ anchors move and the symmetric difference of old and new selected slot sets has size at most $2u$, each edit affecting at most two neighbors. A given anchor is exceptional with conditional probability $O_r(1/k)$ given the slot sets. The discrepancy thus costs $O_r(k^{-2})$ in one coordinate; the other coordinate must also pass in at least one version and is independent. The expected number of changed single tests over $F\times Y$ is $O_r(m/k^2)$.

For $A\times Y$ the one-coordinate pass bound again gives expected count $O_r(m/k^2)$ over both coordinates. For $F\times B$, each active outside slot has at most two possible neighboring fixed labels per coordinate, giving expected count $O_r(1/k)$ by independent uniform assignments. Thus except with probability $O_r(\rho+1/k)$ the original count is $j_*$ plus the new sample's single count. By Gaussian (4) the latter is within $O_r(\rho)$ of a Poisson variable with mean $4(m-b)/f$, differing from $\lambda$ by $O_r(\rho+1/k)$. Poisson laws at these means are within this same error by independent increments. This proves the claim.

For a fixed integer shift $j_*$, total variation between the laws of $j_*+P$ and $P$ tends to zero if $\lambda\to\infty$, by telescoping the bound $\sum_l |Q_\lambda(l-1)-Q_\lambda(l)|=\mathbb E|P/\lambda-1|\le1/\sqrt\lambda$. Consequently, for each fixed multi-index $(r_i)$, in the sum-of-absolute-masses norm on integer measures,
$$
 \left\|\mathbb E\!\left[\delta_J\prod_i(H_i)_{\underline{r_i}}\right]
          - Q_\lambda\prod_i\Lambda_i^{r_i}\right\|_1\to0 .   \tag{17}
$$
For total order zero use Gaussian (4). For positive orders with $\tau$ bounded away from zero, $\lambda\to\infty$ and this follows by summing the conditional estimate over separated placements and using (13)–(15); collisions have vanishing expected count. On subsequences with $\tau\to0$ all positive-order masses vanish. Together these cover bounded $\tau$ by subsequences.

To deduce (16) without a moment-determinacy assumption on $J$, fix a vector $l$ of three nonnegative integers. For $\Pr(J\in\cdot,H=l)$ use the indicator identity
$$
 {\bf1}_{H=l}=\prod_i\binom{H_i}{l_i}
        \sum_{s=0}^{|H|-|l|}(-1)^s\binom{|H|-|l|}{s},
$$
where $|H|=\sum_i H_i$ and the right side is set to zero if any $H_i<l_i$. Truncation after $s=D$ has absolute error bounded by the same prefactor times the binomial coefficient at $D+1$, by the alternating binomial identity. At any fixed $s$ the unsigned term expands as
$\sum_{|b|=s}\prod_i (H_i)_{\underline{l_i+b_i}}/(l_i!b_i!)$.
By (17) each truncated measure agrees up to $o(1)$ with its independent Poisson model. The expected error on either side is bounded in the limit by $C_l C^{D+1}/(D+1)!$ for a uniform upper bound $C$ on the sum of the means. Send $D\to\infty$. Finally truncate $|H|$ by the bounded first moments in both models, proving (16).

Since $R=o(1)$ here, (9)–(10) show that one may replace $J$ in (16) by $F_1$ and $H_i$ by $C_i$. Indeed the shift $H_U+2H_V+2H_W$ is tight and is independent of $P$ in the comparison law, so shifting $P$ down by this amount costs $o(1)$ by the fixed-shift estimate when $\lambda\to\infty$. If $\tau\to0$ the shift is zero with probability tending to one. One can work on all integers when shifting. Similarly $J-H_U-2H_V$ may replace $J$. Applying (10) with this last shifted count proves the first assertion of (3). In the independent law $2^P3^T$ is a power of two exactly when $T=0$, of probability $e^{-\nu}$ bounded below. Conditioning in total variation proves the second assertion. In particular the approximation does not treat overlapping replacements as independent Bernoulli choices.

## 6. Sharp transition and centering

When $\tau$ stays bounded away from zero and infinity, (1) follows from (3). When $L\to0$, write $H_3=H_U+H_V$. By (13) and (15),
$$
 \mathbb E H_3=\nu+O(R),\qquad
 \mathbb E[H_3(H_3-1)]=O(L^2+R).
$$
Thus $\Pr(H_3>0)=\nu+O(L^2+R)$, and (9) bounds the chance of any exceptional component by $O(R)$. On its complement (10) is exact, proving (1) since $R=o(L)$. If $\tau\to\infty$, (13) and (15) instead give $H_3/\nu\to1$ in probability by the second moment bound. Equation (9) makes the number of its non-component patches $o_{\Pr}(\nu)$, so with probability tending to one a whole component contributes a factor of three. This proves (1) in every regime, using subsequences if necessary.

For (2), testing the event of not being a power of two gives the lower bound in (1). The coupling to $2^J$ gives the matching upper bound for bounded $\tau$: on $N=0$, $M\ne 2^J$ exactly when $H_3>0$, equivalently when $M\notin\mathcal D$. Therefore
$$
 0\le d_{\rm TV}(\mathcal L(M),\mathcal L(2^P))-\Pr(M\notin\mathcal D)
 \le O(R+\rho)
$$
by Gaussian (4) and (9) here. This is $o(1)$ for bounded $\tau$ and $o(L)$ if in addition $k=o(m)$ and $L\to0$. For $\tau\to\infty$ the lower bound alone suffices.

Finally in the Gaussian regime $k=o(m)$, $m=o(k^2)$, (4) yields
$$
 \frac{\mu-\lambda}{\sqrt\lambda}
   =(42\log_2 3-68+o(1))\,\frac{m^{3/2}}{2 k^{5/2}} .
$$
The coefficient is strictly negative since $3^{21}<2^{34}$. Subtracting $\lambda$ instead of $\mu$ shifts the standardized law by this deterministic quantity. A shift bounded away from zero along a subsequence cannot give the same standard normal limit, including for conditional convergence in probability, which would imply unconditional convergence. Conversely a vanishing shift preserves the conditional limit by uniform continuity of the normal distribution function. The remaining error after subtracting the explicit center in (4) is $O(R/\sqrt\lambda)$ on the standardized scale; its largest-order contribution in this range is $O(m^{5/2}/k^{9/2})$. This proves the two centering assertions.

## Context and reproducibility

The three- and four-slot enumeration also occurs in the proportional-mask paper *Rare multiplicities and the first correction to the number of distinct permutation patterns*. The present argument replaces its fixed-multiplicity truncation by bounded connected witnesses, allowing a diverging single count and simultaneous interacting patches. Related context: [distinct classical patterns in a uniform random permutation](https://github.com/blakestone-x/math/blob/e8d8dad777eb1eac69571bc30386680cc2876619/Random-Permutation-Patterns/mean-variance-and-limit-law-1619/theorem.md), [Blackburn, Homberger and Winkler](https://arxiv.org/abs/1706.01557) and [Janson, Nakamura and Zeilberger](https://arxiv.org/abs/1312.3955). Searches on 2026-12-12 for multiplicities, repeated subpermutations, growing patterns, powers of two and random permutation occurrence counts did not identify the stated transition. No priority claim is made. No Poisson model for all components beyond bounded $\tau$ is claimed.

Run python3 -I -B verify.py and compare replay.txt. The finite checks test exact enumerations and graph identities, not the limiting formulas by extrapolation.
