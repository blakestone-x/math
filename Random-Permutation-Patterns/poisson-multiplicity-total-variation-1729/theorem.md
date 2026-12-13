# A total-variation Poisson process for the local components of a random pattern multiplicity

## 1. Statements

Let $\Pi$ be a uniform permutation of $k+m$ letters. Sample a uniform mask of $k$ positions independently of it. Write $P$ for the pattern in those positions and $M$ for its multiplicity, the number of masks giving $P$ in $\Pi$, including this one. This samples an **occurrence**, not a uniformly chosen distinct pattern. Assume
$$
 k\to\infty,\qquad k=o(m),\qquad m=o(k^2),\qquad
 \rho=m/k^2,\qquad \gamma_b=k\rho^b .
$$
In the square representation, take labeled iid uniform points in $[0,1]^2$ and a uniform independently chosen set $S$ of $k$ labels. Use the second-coordinate ranks in first-coordinate order. Write $\mathcal S$ for $S$ and its labeled locations.

For a fixed positive integer $J$, let $\mathcal T_J$ be the finite family of leading marked trees of costs $1\le b\le J$ recalled in §2. Each $T$ has $d(T)$ choices, $v(T),w(T)$ ordered runs, cost $b(T)$, and weight $a_T=1/(v(T)!w(T)!)$. Let $C_T$ count **whole connected components** with that marked tree in the map-conflict graph of §2. Placements that are proper parts of larger components do not count.

**Theorem 1 (component process).** For every such fixed $J$, the total variation distance between the law of $(C_T)_{T\in\mathcal T_J}$ and the law of independent Poisson variables of means $\mathbb EC_T$ tends to zero. The same holds in probability for the conditional law given any one of $\Pi,P,\mathcal S$ separately, against these same deterministic means. In particular the expected conditional distance tends to zero. Here
$$
 \mathbb EC_T=a_T\gamma_{b(T)}(1+o(1)).
$$
Using just this last leading equivalent as the Poisson parameter is not asserted to suffice.

**Theorem 2 (entire integer law).** If, in addition,
$$
 k\rho^{J+1}\longrightarrow0,                                 \tag{1}
$$
use the explicit rational coefficients $z_{i,T}$ of §7 and let
$$
 \nu_T=\left(k\sum_{i=b(T)}^J z_{i,T}\rho^i\right)_+,\qquad
 Z_T\sim\operatorname{Poisson}(\nu_T)\quad\text{independently}.
$$
Then in total variation
$$
 M\quad\text{is approximated by}\quad
 \prod_{T\in\mathcal T_J}d(T)^{Z_T},                            \tag{2}
$$
with error $o(1)$ unconditionally and in probability under each conditioning in Theorem 1. The conclusion applies at any fixed power below quadratic growth, $m=O(k^{2-\eta})$ with $\eta>0$ and $k=o(m)$, by taking $J+1>1/\eta$. There is no claim uniform in $J$.

**Explicit prime example.** For $k=o(m)$ and $m=o(k^{13/7})$ take $J=6$. In (2) one may instead use
$$
 \prod_{p\le23}p^{Z_p},\qquad
 Z_p\sim\operatorname{Poisson}\!\left(\left[k\sum_{i=1}^6 z_{i,p}\rho^i\right]_+\right)
 \quad\text{independently over primes}.
                                                               \tag{3}
$$
Here the rows $z_{i,p}$ in increasing prime order, padding with zeros, are
$$
\begin{array}{c|rrrrrrrrr}
i&2&3&5&7&11&13&17&19&23\\\hline
1&4\\
2&-68&42\\
3&1696&-1536&320\\
4&-53456&39576&-12800&7280\\
5&1738304&-739200&241920&-541856&83072&28496\\
6&-58919040&3330288&-214800&25870320&-6750304&-761904&1184288&615904&50048
\end{array}
$$
The general law (2) preserves shared composite jumps; (3) needs an additional check, in §8. Neither convergence of coordinatewise moments nor weak convergence of normalized coordinates alone would imply these assertions.

## 2. Definitions and proof inputs

We use these companion proofs (theorem SHA-256 identifiers):

* **Hierarchy**, *Prime divisors of permutation-pattern multiplicities: a hierarchy of thresholds*, `6855bd447b3bfb3c49d345810b4cbf57e89e385c8cbfe8c7887c94784ccf5f48`, §§2–5 and its cost-six enumeration.
* **Single**, *Gaussian prime exponents in the multiplicity of a growing permutation pattern*, `c4b20163fb5b2a2a1c9974f67e19d7c049ae22ef4ebc55be2de8589862d2accf`, §§2–6.
* **Mixed**, *The prime factors of pattern multiplicity in a typical permutation: joint Gaussian and Poisson laws*, `2a57b578f06a5025c2676d29cac0981da41df578efc4686ef2a0208fb3f42f3e`, §§2–5.
* **Inversion**, *An all-orders sparse expansion for the entropy and prime exponents of sampled permutation patterns*, `459b85ba349a639291557d7f8dc961e34dd0e0f2a8c6896cea2d2bb2a8189eee`, §§2–4 and its six rows of coefficients.

A successful map is an injection from $S$ into the labels preserving both relative orders. It is determined by its image and corresponds to one occurrence. For a nonidentity map write $A$ for its moving sources and $Y$ for its targets outside $S$. In each order, group $A\cup Y$ by occupied gaps of $S\setminus A$ (including end gaps); these are the runs. Join the two ordered lists of runs by an edge for each nonempty intersection (cell). The map is connected when this bipartite graph is connected. Each arrow is confined to a cell by comparison with fixed points. The conflict graph has connected maps as vertices, with edges for shared moving sources, shared outside targets, or moving sources consecutive across the two maps in either selected order. Splitting a successful map into its run components gives exactly an independent set and conversely: separated moving blocks cannot interact across fixed separators. Thus $M$ is the product over graph components of their independent-set counts, including empty choices.

A placement prescribes $A\subset S,Y\subset S^c$ and the above induced run and order data. In a leading placement the run graph is a tree, with one selected mark and at least one outside slot per cell. An allowed choice picks one slot per cell in the order of the selected marks at every run. Require activity: each slot occurs in at least one allowed choice. A template records all these data without label names, indexing slots by their total first order. Its cost $b$ is $|Y|$ and $2\le d\le2^b$ counts choices. There is no quotient by reflections or interchanges of orders. Every outside slot has just one owner, the mark of its cell.

By Hierarchy §3 the connected local maps of a leading placement form a connected set of conflict vertices and recover all its marks and targets. To obtain a constituent, keep its entire connected moving cluster and fix all other marks. Comparisons with different clusters remain valid because a fixed separator lies between distinct occupied runs in each order. This does not permit fixing an arbitrary subset within a moving cluster. A component is of type $T$ exactly when its union of moving sources and used outside targets forms that leading placement. Its factor in $M$ is then $d(T)$: every connected map in the component uses only the specified arrows, and every connected local map belongs to it since a moved source is already active there. The local graph is determined by the template. In particular comparisons and adjacency across different runs are blocked by fixed separators, and adjacency within runs is read off the marks. Preceding or following empty gaps are not part of a template.

Write $H_T$ for the number of all leading placements of that type without a maximality restriction, and $b=b(T)$. The following estimates will be used:
$$
 \mathbb EH_T=(m)_{\underline b} k^{1-2b}(a_T+O_J(1/k)),\qquad
 \mathbb E|C_T-H_T|+\operatorname{Var}(C_T-H_T)
    =O_J(\rho+k\rho^{b+1}).                                  \tag{4}
$$
Here a falling factorial counts ordered distinct choices. The first formula is Hierarchy (8). For the first absolute moment use Hierarchy (5) at cutoff $b$: a cost-$b$ placement inside a regular component of cost at most $b$ equals that component. The discrepancy is supported on exceptional components. This already gives the claimed mean equivalent for divergent scales. However for fixed $b$,
$\rho/\gamma_b=1/[k\rho^{b-1}]$ need not be small if $b$ is large. To justify the equivalent also in that case, use the following more precise estimate specifically for the mean. A cost-$b$ placement not equal to its component has an adjoining connected map not internal to its local family, by graph connectivity. Encode the placement by its at most $2^b-1$ connected maps plus that vertex. This single-cluster tuple has at least $b$ targets. More than $b$ costs $O_J(k\rho^{b+1})$ by the connected estimate in Hierarchy §4. With exactly $b$, one arrow component must have two sources: otherwise all targets have their original owners and that extra map would be local. Thus the count gains a factor $1/k$ in Hierarchy (7), giving $O_J(\gamma_b/k)$. This proves the equivalent even for vanishing scales.

For the variance bound in (4) we explain precisely the change in Single §§3–5. Replace its graph statistic by the sum of indicators of components of exact type $T$, and the associated planting statistic by $H_T$. Removing nondirect vertices (maps moving a selected point onto another selected point) leaves all leading local maps in place. A component of size $s$ contributes at most $s$ to either graph statistic, so the nondirect mean-square comparison in Single §4 applies with no increase of constants: only vertices in components hit by a nondirect map can matter. In the direct graph the discrepancy is zero on regular components of cost at most $b$ and bounded by $O_J(s^{2^b})$ elsewhere, since every planting is recovered from a subset of at most $2^b-1$ vertices. The same is true after deleting one point, not changing other statuses. Untouched common whole components have the same tree data in both graphs by Single §5, including the orders and marks, and an untouched exceptional piece absorbed on the other side must lie in a touched exceptional component there by heredity. Thus the same deterministic difference bound (11) of Single holds, including created pieces, at cutoff $b$. Its squared expectation summed over deletions is $O_J(\rho+k\rho^{b+1})$ by the touched-pair count and the conditional reach estimate there. No covariance or valuation property is used in that bound. This proves (4).

## 3. The weak limits needed for smoothing

Pass along any subsequence on which all $\gamma_b$, $1\le b\le J$, have limits in $[0,\infty]$. Normalize each coordinate as
$$
 \widehat C_T=(C_T-\mathbb EC_T)/\sqrt{\gamma_b}
 \quad\text{if }\gamma_b\to\infty,\qquad
 \widehat C_T=C_T\quad\text{otherwise}.
$$
Then the joint limit is independent across *templates*: a centered normal of variance $a_T$ in a divergent coordinate, a Poisson variable of mean $a_T\lim\gamma_b$ otherwise. This holds conditionally in probability given the host, the selected locations or the pattern.

In detail, in the proof of Mixed §§2–5 use as planting kernel of cost $b$ the sum over placements on the prescribed $b$ outside labels of the indicator of type $T$. This is a bounded nonnegative weight on full order data, invariant under renaming labels. All planting estimates continue to hold: in Mixed (5) the one-template weight is $a_T$ and disjoint-cluster shuffles preserve the individual local orders. In (6) of that proof the diagonal cumulant term for common cost $b$ is
$$
 \gamma_b\,a_{T_1}\mathbf 1_{T_1=\cdots=T_h}+o_{L^1}(\gamma_b).
$$
Indeed identical placements force identical types, while distinct placements on the same targets still pay the extra $1/k$. The split-target bound $O_{L^1}(\gamma_{\max b_i})$ for mixed costs is unchanged. Normalizing and using conditional moments gives the indicated limit given the selected points. In the hybrid two-mask proof, all partial overlap bounds use those same bounded kernels. The complete overlap estimate only uses invariance under renaming selected points and the necessity of a selected anchor within $b$ neighbors on each axis of an outside point. Both hold for the type indicator. The two copies therefore decouple as there, giving the limit given the host. By (4) the remainder after centering and scaling, or uncentered on each bounded scale, is negligible in $L^2$ and hence conditionally in probability as well. Conditioning down to $P$ uses Jensen. These arguments also give $H_T/\gamma_b,C_T/\gamma_b\to a_T$ in probability on divergent scales. The same normalized weak limits hold for independent Poisson variables with means $\mathbb EC_T$ by (4) and the mean equivalents.

## 4. Smoothing at fixed selected locations

We now provide many independent switches, each changing one component count of a given type by a unit plus changes at strictly lower costs. Only divergent coordinates require switches. All high-probability abundance assertions about a random construction are initially unconditional. Given the relevant conditioning data, its failure probability then tends to zero in probability by Markov's inequality.

First fix the selected locations $\mathcal S$. Generate $m$ iid outside points by taking $m-h$ permanent draws and $h=\lfloor m/2\rfloor$ pairs of independent draws, retaining one member of each pair by a separate fair coin. The enlarged list of $m+h$ candidates may equivalently be randomly colored permanent and paired in those counts, then paired uniformly, before the coins. Deleting omitted-label candidates from this enlarged model simply induces a subgraph on maps not using them. Selected orders do not change.

In the enlarged graph, each divergent type $T$ has at least $c_T\gamma_b$ whole components with probability tending to one, by §3 at $m+h$, for some constant $c_T>0$. Keep components with a designated target (the first outside slot in the template) paired, and all other targets permanent. Distinct components have disjoint outside sets. Conditional on the enlarged points the desired color probability is bounded below, and the joint probability on disjoint fixed-size sets differs from the product by $O_J(1/m)$ by sampling without replacement. Conditional Chebyshev leaves a positive fraction with high probability.

Exclude any such component if the mate of its designated target belongs to **any** conflict vertex in the enlarged graph. The expected number of used outside labels is $O(m/k)$ by the one-map connected bound of Hierarchy §4 with a factor equal to the number of targets, absorbed by a fixed exponential. Thus the touched fraction among paired labels tends to zero. Given points and colors the matching is uniform: the expected excluded proportion is at most the touched count divided by $2h-1$. Hence only a vanishing fraction is excluded in probability. The good components use distinct coins.

For a good component, retaining the designated point leaves exactly type $T$. Retaining its mate instead deletes this target alone from the component, and the mate plays no role anywhere. All resulting components have cost strictly less than $b$ because their used targets are a subset of the other $b-1$ labels. Their types and counts are determined by the template alone via the induced local graph. Different good switches operate on disjoint components. Once the frame (all data except the coins) and all other coins are fixed, the vector is a fixed offset plus independent coin contributions. The on-minus-off step for type $T$ is an integer vector
$$
 \Delta_T=e_T-\sum_{b(U)<b(T)} h_{U,T} e_U,                    \tag{5}
$$
with fixed nonnegative integers $h_{U,T}$. Here $e_T$ is the coordinate unit vector. In particular all shifted coordinates have divergent scales.

## 5. Smoothing in a fixed host

Here the switches must change the sampled mask without changing the host. We use flexible labels and guard against all possible extra maps, even arbitrarily large ones, by a cluster estimate.

Generate the mask in a host of $k+m$ labeled points by a random frame. Let $F$ consist of $K=\lfloor k/2\rfloor$ permanent selected labels, $U$ of $2(k-K)$ optional labels, and $O$ of the $m-k+K$ permanent omitted labels, all chosen uniformly at the given sizes. Match $U$ uniformly in pairs. Choose one member of each by independent fair coins. The selected set consists of these members together with $F$; it is uniform by permutation symmetry independently of the point configuration, so this is valid given $\Pi$. Let $B=F\cup U$. All tests for good switches below precede the coins.

### Potential vertices and plants

A **potential vertex** consists of a nonempty moving set $A'\subseteq B$ and an injection on $F\cup A'$ preserving both orders, fixing $F\setminus A'$ and moving every label of $A'$. It can use targets in $U\cup O$ as well as moving labels; require its active run graph relative to $F\setminus A'$ connected. Every connected map realized by any mask of the frame restricts to such a vertex by omitting fixed optional points. Indeed this removes only separators, so cannot split the run graph. The potential class is allowed to overcount.

Plant type $T$ relative to the larger selected set $B$, with its outside targets $Y$ in $O$ and marks $A$ in $B$. Require exactly one optional mark $s$, in the first marked slot in first order. Before this color test, the number of placements of any divergent type is asymptotic in probability to
$$
 a_T |B|(|O|/|B|^2)^b\asymp\gamma_b
$$
by §3, since $|B|\sim3k/2$ and $|O|\sim m$. To see that enough survive the color test one can use whole components in this auxiliary model, whose mark sets are disjoint. The same sampling-without-replacement variance argument as in §4 leaves at least $c_T\gamma_b$ such plants with high probability. All exclusion estimates below may freely count all placements instead.

Require that the runs on the plant's active slots relative to $B\setminus A$ remain separate when only $F\setminus A$ is used as fixed separator set. Failure costs an expected $O_J(\gamma_b/k)$ plants. Indeed, conditional on planted order data, the occupied gaps of $B\setminus A$ on either axis are a uniform subset, by Hierarchy (8). The probability that any given pair of occupied gaps is separated by exactly $l\ge1$ intervening fixed labels is $O_J(1/k)$, uniformly in $l$, by counting gap pairs at that distance. The same bound holds for ordered gap indices by a union bound over the bounded number of pairs in a uniformly sampled list. Conditional on the mark colors, the probability all $l$ separating labels are optional is at most $(3/4)^l$ for large $k$. Sum over $l$. In particular on surviving plants the original active order comparisons are protected: inside a planted run no external optional point lies between active slots, and different runs have a permanent separator.

Attach to a plant all its ownership arrows from marks to their outside slots. Say a potential vertex **meets** the plant if the union of their active data is one cluster: take the run graph on the union relative to $F\setminus(A\cup A')$. This relation includes common active labels and adjacency of moving sources in any realized selected order. Each family by itself stays connected when these additional fixed points are removed.

### Excluding intrusions

Discard a plant if any potential vertex meeting it uses even one arrow not among its ownership arrows. We claim the expected number discarded for this reason is
$$
 O_J(\gamma_b(\rho+1/k)).                                    \tag{6}
$$
Here and throughout this section nontrivial arrows are the only arrows counted.

For a plant and one meeting potential vertex, let $l$ count distinct active labels in $B$, $o$ count those in $O$, $u=l+o$, $r$ count active permanent labels in $F$, and $c$ count components of the undirected graph of all their arrows on active labels. Let $v,w$ be the two run counts relative to the remaining $f=K-r$ fixed labels. Every arrow stays in one cell. Each arrow component contains at least one $B$ label and has at least two vertices. Therefore
$$
 c\le l,\qquad 2c\le u,\qquad v+w\le c+1 .
$$
For fixed parameters the expected count is at most
$$
 C_J^u\,k\rho^o k^{c-l}.                                      \tag{7}
$$
To verify this, first index active slots canonically in their first-coordinate order. There are at most $C_J^u c!$ admissible templates including roles in $F,U,O$, the two orders, arrows and cuts. Indeed, in each order choose the potential vertex's moving domain and image words. They determine its arrows by rank since the map is increasing. Mark the boundedly many plant slots by their distinct template indices, determining every ownership arrow, using a separate color per plant arrow. The words and cuts cost at most an exponential. Matching the two colored arrow graphs costs at most $c!2^u$: match components, choose the image of one vertex per component, then propagate since each color has at most one incoming and one outgoing arrow per vertex. This includes optional points used as targets and maps containing selected-to-selected arrows.

Label assignments cost at most $(2k)^l m^o$. For each assignment the probability of the given two orders and run cuts on active slots relative to the $f$ fixed points is
$$
 \left(\frac{f!}{(f+u)!}\right)^2\binom{f+1}v\binom{f+1}w .
$$
This only tests the active and fixed data; additional requirements such as the finer planting relative to $B$ can be dropped for an upper bound. Since $f+u\ge K$, the factorial quotient is at most $(e/K)^u$ before squaring, by the geometric mean of the largest $u$ factors of $(f+u)!$. Hence the expected count is at most $C_J^u\rho^o k^{v+w-l}c!/(v!w!)$. Use $c!/(v!w!)\le 2^{v+w}(2k)^{c+1-v-w}$, since $c\le2k$, to obtain (7). Choices of integer parameters cost only another exponential.

Here $o\ge b$. If $o=b$ and $c=l$, each arrow component has just one $B$ label, and all $O$ labels are already attached to their plant owners. There is no other nontrivial arrow possible: an additional $B$ label would need another $O$ target in its own component, and only $B$ labels can be sources. Thus an intrusion has $o>b$ or $l-c\ge1$. With $t=l-c$, the inequality $2c\le u$ gives $u\le2(o+t)$. Summation of (7) is geometric in $o-b,t$ for all sufficiently large $k$ and small $\rho$, proving (6).

Call an optional label **touched** if it is active in any potential vertex, or belongs in either order to any occupied gap of that vertex relative to $F\setminus A'$. The expected number touched is $O(k\rho+1)$. Indeed apply (7) without a plant to a single potential vertex. Now $o$ may be zero, but then $t\ge1$. Besides its at most $u$ active labels, a vertex touches only $O(u)$ additional optional labels in expectation in this sum: for a specified vertex event conditional on its active and fixed relative orders, a further optional label has uniform insertion rank among $f+u+1$ slots per axis, of which at most $u+v$ and $u+w$ lie in occupied gaps. Since $f+u\ge K$ and $|U|=O(k)$, the assertion follows. This argument conditions only on the orders that define the potential vertex, not on its isolation. Absorb the factor $O(u)$ into (7) and sum.

Finally exclude plants whose optional mark has a touched mate. All tests to this point except for the mate are independent of the random matching on $U$. Conditional on the frame sets and locations the expected proportion excluded is at most the touched count divided by $|U|-1$; its expectation tends to zero. By (6), the gap estimate and Markov's inequality, for every divergent type at least $c'_T\gamma_b$ good plants remain with probability tending to one, with $c'_T>0$.

### Why the retained coins are free

We may work just with candidates that were whole components in the auxiliary $B$ model before applying guards. Distinct such candidates already have disjoint marks and targets. Every mark is touched by activity: a slot other than that mark in its cell is usable, and splitting a local map realizing that option gives a potential vertex moving the mark. Thus the retained optional marks use distinct pairs.

Fix a good plant. For every orientation of the coins, any realized connected map interacting with one of its marks or targets must use only a subset of its ownership arrows. This follows by restriction to a potential vertex: an active label in common puts the two families in one cluster, so the intrusion guard applies. If the mark $s$ is absent it cannot be used as an outside target either, since this would be an unlisted arrow. The local maps have no conflict edges to exterior maps: sharing an active label or having moving sources consecutive across the maps in a selected order gives the same one-cluster test. In fact any exterior vertex meeting even the full plant relative to the reduced fixed set is forbidden.

We detail invariance of the exterior under swapping $s$ and its mate. Neither label can be used by an exterior map. If an inserted fixed label spoils an order comparison, it lies strictly between the source and image of some moving arrow on an axis, hence in an occupied gap of its potential vertex. The mate is untouched, and for $s$ such a gap forces meeting the plant, both impossible. If restoring or deleting a fixed separator changes a vertex's connectivity, that point also lies in an occupied gap of its potential vertex. This argument applies in both directions, starting on the orientation where the vertex is present. If two exterior moving sources become consecutive or cease to be so, the switched point between them has no permanently selected separator between itself and either of those sources, again impossible. Finally even the **ordered tree data** of an entire exterior component are unchanged: to split or merge its occupied run data a switched point would need to lie between active labels of one gap of the common fixed set. A closest active label along that gap has no intervening permanent label (all permanent labels there must themselves be active), so one vertex using that label has the switched point in an occupied gap relative to its own reduced fixed set. This is the same contradiction. Empty gaps and label names are not recorded.

With $s$ selected, all local choices are exactly those of the original template, regardless of other coins. Fixed external optional points cannot intervene inside a planted run and distinct runs remain separated by permanent labels. Thus the component is precisely $T$. When $s$ is absent, remove its cell, including its outside slots. No other source can target any of these by the intrusion guard. On the remaining cells take the same words with the removed slots erased. All choices preserving the residual marked orders are valid, because the same separator checks suffice. Every remaining slot is active by projecting a choice that used it before erasure. Deleting one edge from the tree and dropping empty runs gives a forest, each nonempty part a leading template, of total cost strictly less than $b$. These are exactly the local components: in distinct forest parts all comparisons and adjacencies are separated in both orders, and each part's local maps connect by activity. For a one-cell plant the forest is empty. Thus the on-minus-off vector again has form (5), possibly with different lower entries than in §4, determined solely by the template. Since a mate plays no role and the guards were imposed before the coins, these conclusions hold simultaneously for all retained switches and every orientation.

## 6. From independent switches to total variation

For either frame construction, given its geometry, matching and the other coins, the vector of counts is an offset plus
$$
 \sum_{T:\,\gamma_{b(T)}\to\infty}\Delta_T\,\mathrm{Bin}(N_T,1/2)
$$
with independent binomials, $N_T\ge c_T'\gamma_{b(T)}$ except with probability tending to zero. In (5) all lower-cost coordinates are divergent whenever the given one is. The integer matrix of the steps on the divergent coordinates has ones on the diagonal and is triangular by cost. It is invertible over the integers. The unit vector $e_T$ is therefore a fixed integer combination of $\Delta_T$ and lower-cost steps only. The scales at lower costs are larger.

The distance of a binomial from its unit shift is its maximal atom, $O(1/\sqrt{N_T})$, by unimodality and the central binomial bound. By taking deterministic images, translating, and mixing over the remaining random frame, for any integer shift $h$ supported on divergent coordinates,
$$
 d_{\rm TV}(\mu,\mu+h)
 \le o_{\mathbb P}(1)+C_J\sum_T\frac{|h_T|}{\sqrt{\gamma_{b(T)}}}.  \tag{8}
$$
Here $\mu$ is the conditional law given $\Pi$ or $\mathcal S$ and $\mu+h$ denotes its translate in the full integer lattice. The same bound holds given $P$ by mixing. The probability error is uniform in $h$: apply the whole translation inside a good frame and pay its conditional failure probability just once. Independent Poisson laws of the prescribed means satisfy (8) without the error, by the Poisson maximal atom bound and the mean equivalent.

For completeness, partition each divergent coordinate into consecutive integer blocks of length $h_T'=\lfloor\delta\sqrt{\gamma_{b(T)}}\rfloor$ starting at $\lfloor\mathbb EC_T\rfloor$ and extending in both directions, with $\delta>0$ fixed. Keep every bounded-scale coordinate as singletons. At large $k$ the block lengths are positive. By §3 the laws of the block indices are within $o_{\mathbb P}(1)$ in total variation: each fixed box has limiting mass given by the same independent normal and integer limits, with null boundaries in the normal coordinates and half-integer boundaries available in the others. This remains true for moving scaled endpoints converging to the prescribed grid, by squeezing. Retain finitely many boxes of limiting mass arbitrarily close to one to control both tails.

Replace a measure on the full lattice by its uniformization within each box. Its TV cost is bounded by $2^r$ times the largest distance to a translate with $|h_T|<h_T'$ and zero shift in the other coordinates, where $r$ counts divergent coordinates. Indeed average the pairwise mass differences within each box, divide by the common box cardinality, and group terms by their displacement; there are at most $2^r$ times that cardinality many displacements. By (8) this costs $O_J(\delta)+o_{\mathbb P}(1)$ for either law. The uniformized distance equals the distance on block indices. Let $\delta$ decrease to zero. This proves Theorem 1 conditionally, and unconditionally by boundedness and mixing. Passing to subsequences at the start incurred no restriction, since every subsequence admits further limits of all the finitely many scales.

## 7. Explicit parameters for whole components

For a leading tree $R$ with outside set $Y_R$, let $G_R(D)$ be its connected local map graph induced on vertices using only outside labels from $D\subseteq Y_R$. In particular deleting all targets leaves no vertices. Let $c_T(R,D)$ be the number of components of this graph of exact type $T$. These are finite combinatorial data: build the local graph from the template as in §2. Put
$$
 \psi_T(R)=\sum_{D\subseteq Y_R}(-1)^{|Y_R|-|D|}c_T(R,D),
 \qquad
 z_{i,T}=\sum_{R:\,b(R)=i}a_R\psi_T(R).                       \tag{9}
$$
For $i<b(T)$ the coefficient is zero, and $z_{b(T),T}=a_T$: a component using that many targets at equal cost must use the entire set, with the full tree $T$. Also $|\psi_T(R)|\le i2^i$ because distinct components have disjoint nonempty outside sets.

We claim
$$
 \mathbb EC_T=k\sum_{i=b(T)}^J z_{i,T}\rho^i+
                O_J(\rho+k\rho^{J+1}).                       \tag{10}
$$
We give the inversion argument to separate this assertion from merely taking logarithms of component factors. Inside a whole regular component $R$ of cost at most $J$, perform Boolean inversion of $D\mapsto c_T(R,D)$. At a subset $D$ the full difference over all $E\subseteq D$ vanishes if some target in $D$ is unused by $G_R(D)$, by pairing opposite signs. It vanishes also when $G_R(D)$ has two or more components: they have disjoint target sets, and further restrictions act separately on each. Their contributions add and depend on proper subsets. At the empty set the count is zero.

The remaining subsets $D$ have every member used and a connected nonempty graph. By the subplacement correspondence of Inversion §3 these are precisely the outside sets of planted leading templates $R_D$ in this component. Indeed the marks are exactly the owners of the retained targets; deleting other cells and restoring fixed marks may split run vertices but cannot merge them or create cycles. An arrow that is used cannot be split by a restored separator. Connectivity of the map family makes the resulting forest connected, and activity holds by construction. Conversely a planting uses all its targets and every map restricted to those targets can move only their owners, giving exactly its family of local connected maps. For every $E\subseteq D$ the restricted graphs, including the component types read on their actual supports, agree in $R$ and $R_D$. Thus this difference is $\psi_T(R_D)$. Summing by inversion counts the contribution to $C_T$ of the whole regular component exactly once.

Do not expand larger or exceptional components. The expected number of their vertices plus the expected number of plantings of costs at most $J$ in them is $O_J(\rho+k\rho^{J+1})$ by Hierarchy §4. The individual count bound and the bound on $\psi_T$ control the expected error from ignoring them. Average the resulting placement sum by (4), replacing falling factorials by powers: the relative $O_J(1/k)$ contributes $O_J(\rho)$, and for $i\ge2$ the factorial replacement costs $O_J(\rho^{i-1}/k)$; for $i=1$ it is exact. This proves (10).

Under (1) all exceptional components are absent with probability tending to one, including conditionally in probability by averaging. Then $M=\prod_T d(T)^{C_T}$. By (10) the parameter discrepancy from the claimed $\nu_T$ is $o(1)$ in each of finitely many coordinates. Independent Poisson parameters can be increased by adding independent Poisson increments at TV cost at most the sum of the increases. Apply Theorem 1 and the deterministic product map to prove (2).

## 8. Reduction to independent prime powers when the first jumps are simple

For each prime dividing any $d(T)$ in $\mathcal T_J$, let $B_p$ be the least cost of such a tree. Suppose that **every** tree at that cost with $p\mid d(T)$ has $d(T)=p$. This finite condition holds at $J=6$ by the full support table from Hierarchy. It is not needed in Theorems 1–2.

In (2), let $N_p$ count all Poisson arrivals with $d(T)=p$, and let $Y_p$ be the remaining exponent of $p$ from composite jumps. The $N_p$ are mutually independent and jointly independent of the possibly dependent $Y_p$. Since $\nu_T\sim a_T\gamma_{b(T)}$ and all contributions to $Y_p$ have cost at least $B_p+1$,
$$
 \mathbb E N_p\asymp\gamma_{B_p},\qquad
 \mathbb EY_p+\operatorname{Var}Y_p=O_J(\rho\gamma_{B_p}).
$$
Compare $N+Y$ to $N+Y'$ where $Y'_p$ are independent Poisson variables of means $\mathbb EY_p$ independent of all original variables. Condition on both shift vectors. The TV distance is at most
$$
 C_J\sum_p \frac{\mathbb E|Y_p-Y'_p|}{\sqrt{\gamma_{B_p}}}
       =O_J(\sqrt\rho)
$$
by unimodality of the independent Poisson coordinates of $N$, the unit-shift bound and Cauchy–Schwarz. This argument does not ignore shared composite contributions; it absorbs their means while controlling their fluctuations.

The resulting independent parameters equal $\sum_T v_p(d(T))\nu_T$. The positive parts in $\nu_T$ are inactive eventually, since the first nonzero coefficient is positive. Moreover $\sum_T v_p(d(T))z_{i,T}=z_{i,p}$ of Inversion: for any restriction $G_R(D)$ each component is regular by heredity, so summing its valuation over components gives the valuation of the total allowed-choice count for $D$. Substituting this in (9) gives precisely the finite difference in Inversion (4). This proves (3).

## 9. Limits of the statement

This is a lattice approximation in total variation, not a relative-error estimate of individual tiny probabilities. Conditioning on both host and pattern would determine $M$ and is not included. For the host conclusion the restriction $k=o(m)$ is significant: at positive finite limiting $m/k$ the conditional multiplicity law need not approach any deterministic law, as explained in Mixed §6. There is no growing-cost bound for the entire component catalogue arbitrarily close to the quadratic regime. No external priority claim is made.

## 10. Context and finite diagnostics

The Poisson variables here count whole map components, not occurrences of an independently prescribed target. In particular, [Crane and DeSalvo, *Pattern Avoidance for Random Permutations*](https://arxiv.org/abs/1509.07941) study approximation of occurrence indicators for prescribed patterns. [Borrás-Serrano, Byrne, Godbole and Veimau, *A Lower Bound on the Expected Number of Distinct Patterns in a Random Permutation*](https://arxiv.org/abs/2601.13194) study an expectation over distinct patterns. These are related but different statistics. The literature check (13 December 2026) does not establish priority.

Run `python3 -IB verify.py` (Python 3.10+) and compare `replay.txt`. The independent slot-order enumeration gives 4, 130 and 7,360 marked templates at costs one through three. It checks the two erasure operations, formula (9) and its contraction to the first three rows of (3). The cost-six input remains the cited companion calculations. A separate full-map search checks the deterministic switch identities on six-label frames with three permanent selected, two paired and one permanently omitted label (all 43,200 labeled-order representatives up to renaming within the three classes). It also checks larger fixed-host examples with nontrivial erasure forests and simultaneous switches. Frame sizes in these finite tests are chosen to exercise the deterministic guard implications, not to estimate asymptotic abundance. None of the finite diagnostics substitutes for the limiting arguments.
