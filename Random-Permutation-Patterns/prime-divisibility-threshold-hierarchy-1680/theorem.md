# Prime divisors of permutation-pattern multiplicities: a hierarchy of thresholds

## 1. Results

Sample a uniform permutation of size $k+m$ and independently a uniform mask of $k$ positions. Let $M$ be the number of masks realizing its relative order, counting the sample itself. The question here is arithmetic: when does a fixed prime $\ell$ divide this random multiplicity?

For integers $b\ge1$ and $2\le d\le2^b$, Section 2 defines finite nonnegative rational constants $w_{b,d}$ from marked trees. Put
$$
 B_\ell=\min\{b:\ w_{b,d}>0\text{ for some }d\text{ divisible by }\ell\},
 \quad
 A_\ell=\sum_{\ell\mid d}w_{B_\ell,d},\quad
 D_\ell=\sum_d v_\ell(d) w_{B_\ell,d},
$$
where $v_\ell$ is the exponent of $\ell$ in a positive integer. The minimum is finite, with
$$
 \lceil\log_2\ell\rceil\le B_\ell\le\ell-1 .
$$
In fact $B_\ell=\Theta(\log\ell)$ as the prime varies, by the separate expansion argument of §6.

**Theorem 1 (first divisibility).** For each fixed prime $\ell$, as $k\to\infty$ and $m=o(k^2)$, set $B=B_\ell$ and
$$
 \rho=m/k^2,\qquad \gamma_B=k\rho^B=(m/k^{2-1/B})^B.
$$
Then
$$
 \Pr(\ell\mid M)=1-\exp(-A_\ell\gamma_B)+o(1).                 \tag{1}
$$
In particular the transition is at $m$ of order $k^{2-1/B}$. Below this scale in the little-oh sense the probability tends to zero; above it by a diverging factor the probability tends to one. The error in (1) is absolute: it need not estimate relative probabilities far below the threshold.

**Theorem 2 (valuations).** For any finite set of fixed primes having the same index $B$, if $\gamma_B$ is bounded then the law of the vector $(v_\ell(M))_\ell$ differs in total variation by $o(1)$ from the law of
$$
 \left(\sum_{d=2}^{2^B} v_\ell(d) Z_d\right)_\ell,
 \qquad Z_d\ \text{independent Poisson of means }w_{B,d}\gamma_B .
                                                               \tag{2}
$$
The same $Z_d$ are used for every prime in the list. If $\gamma_B\to\infty$, then $v_\ell(M)/\gamma_B\to D_\ell$ in $L^1$. These conclusions concern the valuation of the sampled occurrence's multiplicity, not the number of distinct patterns in a host.

**Examples.** In this table the only contributing $d$ for each prime at its first index is $d=\ell$. Thus the critical valuation limits here are simple Poisson laws. In general (2) does not assume this simplification.

| $\ell$ | $B_\ell$ | $A_\ell=D_\ell$ |
|---:|---:|---:|
|2|1|4|
|3|2|42|
|5|3|320|
|7|4|7,280|
|11|5|83,072|
|13|5|28,496|
|17|6|1,184,288|
|19|6|615,904|
|23|6|50,048|

For example, at $m\sim t k^{5/3}$ with $t>0$, $v_5(M)$ converges to a Poisson variable of mean $320t^3$. At $m\sim t k^{7/4}$ the mean for $v_7(M)$ is $7280t^4$. Every asymptotic sampling statement fixes the primes first; we do not claim uniformity for primes growing with $k$.

## 2. The finite objects

An order template has two ordered lists of runs of sizes $v,w$ (numbers of runs, not points). A **cell** is a nonempty intersection between a first-order and a second-order run. View the runs as vertices of a bipartite graph and the cells as edges. For a leading template we require a tree with $a$ edges, so $v+w=a+1$. Each cell $e$ contains one selected slot and $b_e\ge1$ outside slots; let $b=\sum_e b_e$. Thus $a\le b$. All $a+b$ slots are ordered within each run in both lists, with the two orders referring to the same slots. Index slots canonically by the first order. A choice picks one slot from each cell. It is allowed if in every run its chosen slots occur in the order of the marked selected slots of the corresponding cells. Require **activity**: every slot must occur in at least one allowed choice. Let $d$ count these choices. Define
$$
 w_{b,d}=\sum_{\text{leading templates at } b \text{ with }d\text{ choices}}
             \frac{1}{v!w!}.                                \tag{3}
$$
Each template includes its marking. No quotient by transposing or reversing the orders is taken. The sum is finite, and
$$
 2\le d\le\prod_e(1+b_e)\le2^b.
$$
With one cell and $\ell-1$ outside slots every choice works, so $w_{\ell-1,\ell}>0$. This proves the elementary bounds on $B_\ell$.

Here is a useful way to enumerate the templates. Choose an ordered-row and ordered-column tree with edge sizes as above. Write the slots in each run as a word of incident edge names, each edge appearing $1+b_e$ times there. For each edge, match its occurrences at its two ends by a bijection. Ignore marks at first.

**Word test.** An active marking is possible if and only if in each word the order of first occurrences equals the order of last occurrences. In that case use that order at every run to count allowed choices; if their number is $d$, there are precisely $d$ active markings.

Necessity follows since for any two cells ordered $i$ before $j$ by the marks, the first occurrence of $j$ must be usable with an earlier $i$, and the last occurrence of $i$ with a later $j$. Conversely, any given occurrence in a run is compatible with the first occurrences of all its predecessors and the last occurrences of all its successors. Fix any slot of one edge and perform this extension at its two incident runs, then outwards recursively. The matched slot on an edge fixes its occurrence at the next run. The tree has no cycles, so no conflicting prescriptions occur. Every slot is therefore globally usable, and any allowed choice can serve as the marking, necessarily giving the same local orders.

## 3. Recovering the templates from a permutation

Use independent uniform points on the unit square with $k$ selected labels $S$ fixed by exchangeability. An occurrence is exactly an injection from $S$ increasing in both coordinate orders. We use the independent-set representation and connected counting proof in the companion *Sparse recurrence of permutation patterns: real moments, uniqueness and large deviations* (Moments), §§2–3, theorem SHA-256 cdd96b240aa6feb8cc36cb82ce9062088a67490eb32801e2c257f1eac33b5e64. We detail the aspects needed here.

For an ordered tuple of successful maps, let $A$ be the union of their moving selected domains, $F=S\setminus A$ their common fixed labels, and $Y$ the union of the used outside labels. Write $a=|A|$, $b=|Y|$, $u=a+b$. In each order take as runs the occupied gaps of $F$ on the active vertices $A\cup Y$, including exterior gaps when occupied. There are $v,w$ runs in the two orders. Every arrow of every color stays in one cell, since it cannot cross a common fixed point. The connected components of the bipartite graph of runs are called clusters. Let $c$ count the components of the graph of arrows on active vertices, ignoring orientation and color. Each contains both a selected and an outside vertex: otherwise the restrictions would all be increasing bijections of the same selected subset onto itself. Thus $c\le\min(a,b)$. Each such component lies in a single cell, so a one-cluster tuple has
$$
 v+w\le c+1 .
$$

A nonidentity map is connected if it has one cluster. The conflict graph $\mathcal G$ has the connected maps as vertices. Two distinct vertices conflict if their active selected sets intersect, their outside sets intersect, or a moving selected point of one is consecutive to a moving selected point of the other in either order on $S$. Then $M$ is exactly the number of independent sets in $\mathcal G$: split a map into run components and fix the rest. Conversely compatible maps recombine since their moving blocks stay separated by fixed selected points in each order. In particular $M$ is the product of the independent-set counts of the components of $\mathcal G$.

A connected collection of vertices in $\mathcal G$ gives a tuple with one cluster. Indeed adding maps does not split previously occupied runs, and conflicts join clusters. For a fixed integer $B\ge1$ call such a collection **regular** if
$$
 b\le B,\quad a=c,\quad v+w=a+1 .                            \tag{4}
$$
Otherwise call it exceptional. When (4) holds, there are exactly $a$ cells, one per arrow component, since there must be at least $v+w-1=a$ cells. Each cell has exactly one selected label and at least one outside label, and the cell graph is a tree. In particular even a collection not maximal in $\mathcal G$ satisfying (4) has at most $2^B-1$ distinct connected maps, by choosing per cell whether and where to move its selected label.

A **placement** is a specified pair of subsets $A\subset S$, $Y\subset S^c$ with the induced orders and runs relative to $S\setminus A$. Its local maps are all successful maps fixing $S\setminus A$ and using only $Y$ outside $S$. A leading placement is one whose marked data meet §2. For these data the local maps are exactly the allowed choices: each arrow must remain in its own cell and only the run comparisons need checking.

A regular whole graph component gives a leading placement. All active labels are used, and every local map splits into connected maps in the same component: each nonidentity constituent moves a selected point already moved by some component vertex, so it either is that vertex or conflicts with it. Conversely any independent set of the component gives a local map. Consequently the component factor in $M$ is exactly the placement's $d$.

We also need the converse for nonmaximal placements. The connected local maps of any leading placement form a connected subset of $\mathcal G$, and their active support recovers the placement. Indeed decomposing each local map preserves its moved arrows across the resulting constituents, so every selected point moves somewhere by activity and every outside slot is used. The selected points in each run form a consecutive block in the full selected order. Maps moving adjacent members of that block are equal or conflict, as do maps moving the same selected label. Since the cell tree is connected, these links join the entire family. This argument does not require every allowed choice itself to be a connected map.

Finally, if a leading placement belongs to a regular component, each of its outside labels must use the unique source of its cell in that component. In particular a placement with $b=B$ inside a regular component exhausts its outside labels and therefore also all its sources. Such a placement is exactly the component's leading placement, with no further choice of order or marking on that given support.

## 4. Bounding all exceptional mechanisms

Fix $B$ throughout this section. Let $N$ be the number of graph vertices belonging to exceptional components. Let $H_d$ count all leading placements with $b=B$ and $d$ choices, and $C_d$ just the corresponding whole regular components. We claim
$$
 \mathbb E\left[N+\sum_d(H_d-C_d)\right]
   =O_B(\rho+k\rho^{B+1}).                                  \tag{5}
$$
This is the reason a divisibility mechanism on fewer outside labels cannot invalidate the threshold calculation.

We recall the connected weight estimates in Moments. For fixed tuple length $h$, a one-cluster active template with the two ordered runs and its maps has upper weight
$$
 \frac{(m/k)^b k^{v+w-u}}{v!w!}\,e^{(a-v-w)_+}.              \tag{6}
$$
The sum over such templates with fixed $a,b,c$ is at most
$$
 C_h^u k\rho^b k^{c-a}.                                      \tag{7}
$$
These bounds refer to expected counts and hold before any maximality requirement. For clarity, mark for each active slot membership in the domain and each color's image. The two membership words determine the arrows in both orders by rank. Matching the colored graphs costs at most $c!2^u$ choices, by propagating the image of one vertex per arrow component. Choosing cuts also costs only an exponential. Using $c!/(v!w!)\le2^{v+w}k^{c+1-v-w}$ gives (7) from (6). For several clusters the weights multiply as upper bounds after summing interleavings of the run lists, since the two multinomial shuffle factors cancel the global factorial denominators. Colors not used on a cluster can be filled with identities. These are precisely the estimates from Moments (6)–(8).

For $b\le B,\ a>c$ the connected sum is $O_{B,h}(\rho)$ by (7) and a geometric series in $a-c$. For $b\le B,\ a=c,\ v+w<a+1$ there are finitely many templates and (6) has an extra $1/k$, again giving $O_{B,h}(\rho)$. For $b>B$, sum (7) geometrically in $b-B-1$ and $a-c$, using $u\le2b+a-c$ and at most $b$ choices of $c$. This costs $O_{B,h}(k\rho^{B+1})$ for $k$ large and $\rho$ sufficiently small. For any fixed $h$ the exceptional one-cluster bound follows.

It remains to count an entire exceptional graph component, even though its vertex count could be unbounded. Each vertex in it and each leading placement of cost $B$ in it is contained in a connected subset of size at most $2^B$ which is exceptional. Indeed the connected local maps of a placement number at most $2^B-1$. Take the whole component if smaller than $2^B$; otherwise grow the initial connected subset by adding neighbors up to size $2^B$. That many distinct connected maps are impossible under (4). A tuple of this bounded size covers only boundedly many vertices and placements, since a placement is recovered from a subset of its vertices. Applying the preceding estimates for $1\le h\le 2^B$ proves (5). In fact the same proof bounds the expected number of **all** leading placements with $b\le B$ in exceptional components by the right side of (5).

## 5. The component process and divisibility

For each fixed $B$ the counts $C_d$ have the following laws.
* If $\gamma_B$ is bounded, their joint law is within $o(1)$ in total variation of independent Poisson variables of means $w_{B,d}\gamma_B$.
* If $\gamma_B\to\infty$, then $C_d/\gamma_B\to w_{B,d}$ in $L^1$.

To see this, first use $H_d$. A particular local template with $b=B$ has expected number of placements
$$
 (k)_{\underline a}(m)_{\underline B}
 \left(\frac{(k-a)!}{(k+B)!}\right)^2
 \binom{k-a+1}v\binom{k-a+1}w
 =\frac{(m)_{\underline B}k^{1-2B}}{v!w!}(1+O_B(1/k)).          \tag{8}
$$
Here a falling factorial counts ordered choices of labels for the canonical active slots. Permute $S\setminus A$ in each order and choose its occupied gaps. No restrictions on unused outside labels or other maps are imposed. The estimate uses $v+w=a+1$.

For mixed falling factorial moments, fix an ordered list of $r=\sum r_d\ge1$ distinct placements with prescribed types $d$. Encode each by its connected local maps in a canonical order. These lists are recovered from the resulting tuple and sample with at most a bounded choice of color-block lengths, as each placement has at most $2^B-1$ vertices. In a joint cluster containing two distinct placements, either $b>B$, or $b=B$ and $a>c$. Indeed if $b=B$ both placements use all these outside labels, and when $a=c$ each has a unique source for each outside label. Both active supports must then coincide, forcing equality of the placements.

The connected sum for each colliding cluster is therefore $O_{B,r}(\gamma_B(\rho+1/k))$ by (7). A single-placement cluster costs $O_{B,r}(\gamma_B)$. By the product bound the expected contribution of all tuples with fewer than $r$ clusters is at most
$$
 O_{B,r}\left((\rho+1/k)\sum_{j=1}^{r-1}\gamma_B^j\right).
$$
If there are $r$ clusters, interleave each list of runs in both orders. For prescribed local templates the exact count in expectation is the left side of (8) with aggregate parameters $a,rB,v,w$, times
$v!w!/\prod_{i=1}^r v_i!w_i!$. These interleavings preserve each placement: fixed labels between different runs keep them separate on restriction. Conversely the assigned run positions recover the ordered list, even for repeated template types. There is no symmetry divisor. Since $v+w=a+r$, we obtain
$$
 \mathbb E\prod_d(H_d)_{\underline{r_d}}
  =(m)_{\underline{rB}} k^{r-2rB}
      \left(\prod_d w_{B,d}^{r_d}\right)(1+O_{B,r}(1/k))
    + O_{B,r}\left((\rho+1/k)\sum_{j=1}^{r-1}\gamma_B^j\right). \tag{9}
$$

If $\gamma_B\to t>0$ finite, $m\to\infty$ and these are the factorial moment limits for independent Poisson variables of means $w_{B,d}t$. They imply total variation convergence: for a fixed vector $l$ of counts multiply $\prod_d\binom{H_d}{l_d}$ by the alternating binomial sum at $|H|-|l|$, interpreting the expression as zero if any $H_d<l_d$. This gives the indicator of $H=l$. Truncating the sum after order $s$ has absolute error at most the prefactor times $\binom{|H|-|l|}{s+1}$. Its expectation tends by (9) and the multinomial expansion to
$$
 \left(\prod_d \frac{(t w_{B,d})^{l_d}}{l_d!}\right)
 \frac{(t\sum_d w_{B,d})^{s+1}}{(s+1)!},
$$
which tends to zero with $s$. Thus point probabilities converge; bounded first moments allow truncating the vector. At $\gamma_B\to0$ the first moment suffices. Taking subsequences and using continuity of Poisson probabilities covers varying bounded $\gamma_B$. If $\gamma_B\to\infty$, first and second moments from (9) instead give $H_d/\gamma_B\to w_{B,d}$ in $L^2$. Equation (5) transfers these conclusions to $C_d$, with $L^1$ in the diverging case.

Now set $B=B_\ell$. Every regular component of lower cost is coprime to $\ell$ by (3) and minimality. The exceptional components contribute at most $N$ to the valuation, since an independent-set count on $j$ vertices is at most $2^j$. Thus
$$
 0\le v_\ell(M)-\sum_d v_\ell(d) C_d\le N .
$$
Equation (5) makes this residual zero with probability tending to one at bounded $\gamma_B$, and $o(\gamma_B)$ in $L^1$ above the transition. This proves (2) and the asserted concentration. The probability that every contributing Poisson count is zero is $\exp(-A_\ell\gamma_B)$. Above the transition $D_\ell>0$ forces divisibility with probability tending to one. This proves (1), again using subsequences for arbitrary $m=o(k^2)$.

## 6. A logarithmic bound by positive words

This section is independent of the numerical enumeration. It proves $B_\ell=O(\log\ell)$; the opposite order bound follows already from $d\le2^b$. We need a template with a count **divisible** by $\ell$, not necessarily equal to $\ell$.

Consider the two matrices
$$
 U=\begin{pmatrix}1&1\\0&1\end{pmatrix},\qquad
 V=\begin{pmatrix}1&0\\1&1\end{pmatrix}.
$$
Any positive word of length $r$ in $U,V$ applied to the column $(1,1)^{\mathsf T}$ yields a pair $(x,y)$ for which some leading template of cost $r+1$ has $x+y$ choices. To construct it use a bipartite path, each edge a two-slot cell. A single edge has one choice ending at either slot. Inductively the two counts record the choices ending in the two named slots of the terminal edge. Extend the path at its free leaf by one new edge. At the shared run the four occurrences in order are old, new, old, new. Allowed choices use old before new, hence forbid exactly the second old with the first new. The old order at this former leaf may be chosen freely: a one-edge leaf had imposed no comparison there, and the matching at the old edge can be specified to keep the old slot names. Name the two new slots freely as well. Forbidding old slot 1 with new slot 2 gives counts $(x+y,y)$; forbidding old slot 2 with new slot 1 gives $(x,x+y)$. These are exactly the indicated matrix steps. Both choices satisfy the word test, so the full path has active markings. The run nodes on each side may be put in any fixed order to obtain actual ordered templates; inserting fixed separators between consecutive runs realizes them in two total orders once sufficiently many fixed labels are available.

For expansion we use [Bourgain and Gamburd, *Uniform expansion bounds for Cayley graphs of* $\mathrm{SL}_2(\mathbb F_p)$, Annals of Mathematics 167 (2008), Theorem 1, pp. 625–626](https://annals.math.princeton.edu/wp-content/uploads/annals-v167-n2-p07.pdf#page=2). Their criterion applies to a fixed symmetric set in $\mathrm{SL}_2(\mathbb Z)$ generating a non-elementary subgroup, equivalently one with more than two limit points on the boundary of the upper half-plane. For $\{U,V,U^{-1},V^{-1}\}$ the images of $i$ under $U^j,V^j,UV^j$ respectively tend to $\infty,0,1$. This is also their elementary-generator example. Thus for all sufficiently large primes $\ell$ and $G=\mathrm{SL}_2(\mathbb F_\ell)$, the symmetric Cayley graph gives at least $\epsilon |X|$ external neighbors for any nonempty $X\subset G$ with $|X|<|G|/2$, for an absolute $\epsilon>0$.

We need *positive* steps, not inverses in the word. For either generator $g$,
$|gX\setminus X|=|g^{-1}X\setminus X|$ by translation. The symmetric external neighborhood has size at most
$2(|UX\setminus X|+|VX\setminus X|)$, hence at most four times the size of the forward external neighborhood. The same bound holds in the backward direction. Consequently both the ball of positive words of length at most $r$ from the identity and the backward ball of radius $r$ from any target grow by a factor at least $1+\epsilon/4$ until reaching half the group. At exactly half, apply the same argument after removing one element to see that the next ball exceeds half for large $\ell$. Since $|G|\le\ell^4$, both exceed half within $O(\log\ell)$ steps. Their intersection gives a positive word to the target of length $O(\log\ell)$ by concatenation. In particular the target $V^{-2}$ sends $(1,1)^{\mathsf T}$ to $(1,-1)^{\mathsf T}$ modulo $\ell$. The path construction over the positive integers gives a multiple of $\ell$ as required. The finitely many smaller primes use $B_\ell\le\ell-1$.

## 7. Exact enumeration, checks and context

Run python3 -I -B enumerate.py 6 and compare replay.txt. The program loops over $1\le a\le b$, $v+w=a+1$, all $a$-subsets of the ordered $v$ by $w$ cells, retaining connected graphs (hence trees), and all compositions of $b$ into $a$ positive parts. It generates the words of §2, allowing a letter's last occurrence only after every letter introduced earlier has finished. Each local word gives a bit set on the Cartesian product of cell choices. At column runs the algorithm sums over the matchings of their edge occurrences to the row occurrences. If an edge has a leaf endpoint, the endpoint imposes no constraint and relabeling the slots makes every matching equivalent for the count, so a factor of $(1+b_e)!$ replaces this loop. Intersecting bit sets across all runs retains exactly the globally valid choices. Equal masks are combined with multiplicity, then the cardinality $d$ supplies the number of markings and $1/(v!w!)$ the weight in (3). All arithmetic is integral or rational.

As a second route run python3 -I -B brute.py and compare brute.txt. Through cost four this loops over **all** incidence words and all edge bijections without the first/last filter or leaf shortcut, grouping transversals by their actual orders on the cells. A group qualifies precisely when all slots occur in it. The two methods agree; in particular the cost-three and cost-four weights are
$$
 \begin{array}{c|rrrrrrrrr}
 d&4&5&6&7&8&9&10&12&16\\ \hline
 b=3&480&320&864&0&384&0&0&0&0\\
 b=4&0&6000&4080&7280&14784&6120&8320&17856&5632
 \end{array}
$$
with every other weight at those costs zero. The complete lists through cost six are in the replay. In using the table for divisibility one must examine **every multiple** of the prime, not only $d=\ell$.

The local three-choice mechanisms in *When permutation-pattern multiplicities stop being powers of two* are the cost-two prime-three instance, apart from lower-order non-tree defects, which that treatment retains more precisely. The present hierarchy does not depend on its transition law. For broader context see [the random-host result](https://github.com/blakestone-x/math/blob/e8d8dad777eb1eac69571bc30386680cc2876619/Random-Permutation-Patterns/mean-variance-and-limit-law-1619/theorem.md), [Crane and DeSalvo](https://dmtcs.episciences.org/en/articles/3213) on random pattern avoidance and [Janson, Nakamura and Zeilberger](https://arxiv.org/abs/1312.3955) on specified pattern counts. Searches on 2026-12-12 covered random subpermutations, modular pattern statistics, arithmetic multiplicities and sampled-pattern occurrence laws. No priority claim is made.
