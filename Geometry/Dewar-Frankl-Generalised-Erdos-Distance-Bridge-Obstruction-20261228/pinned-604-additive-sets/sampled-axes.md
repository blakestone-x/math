# Reusing sampled axes in the rank bound

**28 December 2026 · Proposed proof for independent review**

[Project](README.md) · [Pin rank](pin-rank.md) · [Seed sites](seed-pins.md) · [Checks](check_sampled_axes.py) · [Output](sampled-axes-results.txt)

## 1. Statement

Let $P$ consist of $n\ge3$ arbitrary points of the real plane, let $D_x$ be the number of positive distances from $x\in P$ into $P$, and put $\sum_x D_x=\rho n^2$. We use the linearized nullity $r_1$ of [Pin rank §1](pin-rank.md#1-a-smaller-dimension-for-planar-configurations). It counts the dimensions of velocity fields on a set preserving to first order every equality of squared distances at a common pin in that set.

**Claim.** For absolute $c_0,c_1>0$, if $\rho\le c_0$ then
$$
 B=\{x\in P:D_x\le c_1 n\},\qquad
             \boxed{\quad r_1(B)\ll n^{1/3}(\rho+n^{-1/20}).\quad}        \tag{1}
$$
One can still take the better of (1) and [Pin rank (1)](pin-rank.md). The latter remains useful for very small $\rho$. The new bound removes the factor $\log^{2/3}(2/\rho)$ throughout $\rho\ge n^{-1/20}$.

Consequently, if $M=\max_x D_x=o(n/\sqrt{\log n})$ along a sequence, then
$$
                        r_1(P)=o(n^{1/3}/\sqrt{\log n}).                    \tag{2}
$$
For $\rho=o(1/\sqrt{\log n})$ the same conclusion holds on a set of size $(1-o(1))n$, since $|P\setminus B|\le\rho n/c_1$. Both statements apply also to the transcendence degree of the real coordinates by [Pin rank §1](pin-rank.md#1-a-smaller-dimension-for-planar-configurations). Thus even a lower bound by a fixed positive multiple of the scale in (2) suffices for the strong maximum-pin bound in [Erdős 604](https://www.erdosproblems.com/604).

The proof uses the fact that on an axis containing two pins, fixing one reflected pair lets us propagate zero velocity along **every** other reflected pair. We activate axes by sampling some sites just once. If the lists of axes at different sites overlap heavily, we exploit that directly. Otherwise we prove that the activated graph has large components, even though each activation can switch on many edges simultaneously.

## 2. Reduction to an edge-colored graph

Write
$$
 k=\left\lfloor\min(10^{-5}/\rho,n^{1/20})\right\rfloor,\qquad
 H=n^{1/3},\qquad T=H/k,\qquad D=n/T=kH^2,\qquad R=\log(2k).
$$
Here $D$ without a subscript denotes a graph scale. We may assume $k$ and $n$ sufficiently large by reducing $c_0$. Fix $c_1$ small enough for the final round below, then take $c_0$ small enough that $|B|\ge0.99n$.

We follow [Pin rank §§3–4](pin-rank.md#3-choosing-comparisons) with these parameters. The only change to the circle selection is that $k$ may have decreased. In particular the same $A\subseteq B$ has $|A|\ge0.95|B|$ and each $y\in A$ has at least $0.9|B|$ pins in $A$ seeing it with at least $2k+1$ targets of $A$ on its positive circle. On each such circle compare each target with its first $k$ successors and first $k$ predecessors. The multiplicities $d_{yz}$ counting pins of each ordered pair are symmetric and $\sum_z d_{yz}\le 2nk$.

* If at least $0.80\cdot 2kn^2$ triples have $d_{yz}\le H$, the block rank proof there gives $r_1(B)\ll 1+H/k\ll T$. The cutoff $H$ enters this proof only in the bound for the number of rows using a pair of sites.
* Otherwise $\gg n^2k$ triples have $d_{yz}>H$. If at least half of those triples have $d_{yz}>H R^2$, use [Pin rank §§4–6](pin-rank.md#4-many-heavily-repeated-target-pairs) with threshold $H R^2$. Indeed that argument for a high threshold $H'$ uses $H'\ge n^{1/3}$ in its second moment, and costs $O(\sqrt{n/H'}/k)$ inputs per growth step. Here that number is $O(T/R)$, and reaching $H$ sites from $\lceil T/R\rceil$ sites takes $O(\log(kR))=O(R)$ steps. The final batches cost $O(T+\log\log(3n))=O(T)$. This also gives (1).

In the remaining case at least $c n^2 k$ triples have $H<d_{yz}\le H R^2$, for an absolute $c>0$. Put a simple edge $yz$ on $A$ for each such pair with weight $b_{yz}=d_{yz}/H$ and color its perpendicular bisector. Each color is a matching. We have total edge weight $\gg nD$, each vertex weighted degree at most $2D$, and $1<b_e\le R^2$.

Prune this graph to a nonempty graph $G$ on a subset of $A$ with
$$
 \begin{gathered}
       \sum_{e\in G}b_e\gg nD,\qquad
       \text{each edge }e\text{ has a list }\mathcal W_e
         \text{ of }m_e=\lfloor\eta D b_e\rfloor
         \text{ edges in }G\text{ of its color}.
 \end{gathered}                                                           \tag{3}
$$
Here $\eta>0$ is an absolute constant. Write $h_\ell=|B\cap\ell|$. Remove the entire color if $h_\ell>\sqrt n$ or the number of its edges is below $2\eta D h_\ell/H$. The first deletion costs $O(n^2/H)=O(nD/k)$ since $\sum_{h_\ell>\sqrt n}h_\ell\ll n$ and a color has at most $n/2$ edges of weight at most $h_\ell/H$. Choosing $c_0$ sufficiently small makes the first loss an arbitrarily small fixed fraction of the weight, even if $k$ stays bounded along a sequence. The other costs
$$
              \ll\eta D\sum_{H<h_\ell\le\sqrt n}(h_\ell/H)^2
                        \ll\eta D n^2/H^3=\eta nD,
$$
by the rich-line estimates in [Consecutive chords §2](arcs.md#2-a-bound-for-several-steps-in-circular-order). Thus for sufficiently small $\eta$ we can take the lists, excluding $e$ itself. The pins furnishing each color need only belong to $B$.

It suffices now to force zero velocities on **at least $H$ sites of $A$** at cost $O(T)$ input sites in $B$. Indeed the final batches of [Pin rank §6](pin-rank.md#6-completion-and-limitations) start at this size and cost $O(T)$, forcing zero on all of $B$. Here and below a site used as an input is required to have zero velocity. The total number of inputs thus bounds $r_1(B)$ up to a factor of two. The rule we will use is
$$
  \text{if both ends of a witness in }\mathcal W_e
     \text{ have zero velocity, zero at one end of }e
     \text{ implies zero at the other}.                                   \tag{4}
$$
This holds for any pair of edges of the same color by [Pin rank §4](pin-rank.md#4-many-heavily-repeated-target-pairs). The zero velocities on the witness force velocities at pins of its axis to be parallel to that axis. Two distinct such pins determine the velocity at the new target.

## 3. When many axis lists overlap

Let $S(v)$ be the set of colors at $v$ in $G$, so $|S(v)|\le 2D$. Write $\xi=n^{-0.105}$. Suppose some $v$ has at least $n^{0.55}$ vertices $u$ with
$$
                          |S(u)\cap S(v)|\ge\xi D.                          \tag{5}
$$
Let $U$ be that set of vertices. There are $\gg \xi^2 D |U|^2$ ordered triples $(a,b,\ell)$ with $a\ne b$ in $U$ and $\ell\in S(a)\cap S(b)\cap S(v)$. Indeed sum the squares of the populations in $U$ of the at most $2D$ colors at $v$ by Cauchy–Schwarz and subtract the diagonal. For each such triple let $(z,w)$ be the ordered images of $(a,b)$ by reflection in $\ell$. Both belong to $A$.

Choose a uniform $t$-subset $E$ of $U$, $t=\lfloor n^{0.275}/10\rfloor$. We claim that for some choice the triples with $a,b\in E$ give $\gg \xi^2 D t^2$ **distinct** ordered images $(z,w)$. Indeed fix a triple and condition on $a,b\in E$. For another triple with the same images but a different unordered source pair, there are at most two possibilities sharing a source with the first triple. Keeping either source in the same position forces the same axis, since the reflected target specifies the axis. Putting either source in the opposite position determines at most one new axis. There are at most $|U|$ other triples in total, since their first source determines the axis and hence the second source. By a union bound the probability of a competing unordered pair in $E$ is at most
$$
       \frac{2t}{|U|-2}+\frac{|U|t^2}{(|U|-2)^2}<1/2.
$$
Surviving triples have multiplicity at most two per ordered image, from ordering their common source pair. Averaging proves the claim.

Take $E$ as inputs. Choose another uniform set of $\lceil T\rceil$ inputs from $P$ and retain only those in $B$. Each image pair $(z,w)$ with $w$ sampled forces zero at $z$ by the two edges $bw,az$ of the same color. If these are the same unordered edge then $z=b\in E$ is already known. For each fixed $z$ there are at most $t^2$ choices of $w$, since specifying $a,b$ determines the axis from $a,z$. As $t^2/D=o(1)$, the probability of hitting at least one of $j\le t^2$ such $w$ is $\gg j/D$ by the first two terms of inclusion-exclusion. We obtain in expectation
$$
                         \gg \xi^2 t^2\gg n^{0.34}
$$
distinct known $z$, more than $H$ for large $n$. The input cost is $O(T)$ since $t=o(T)$ by $T\ge n^{1/3-1/20}$.

## 4. When axis lists have few large overlaps

We can now assume that for **each** $v$ fewer than $n^{0.55}$ vertices satisfy (5). Sample each vertex of $G$ independently with probability $p=K/D$, for a large fixed constant $K$. Denote the sample by $F$. Form a multigraph by including one copy of $e$ for every witness in $\mathcal W_e$ whose two endpoints are sampled. Such a copy has its own two-element witness. We wish to use long paths in this graph, requiring just the inputs $F$ and a starting vertex to force zero along each path by (4).

Put $W_e=p^2m_e$, and let $W_{uv}=W_e$ on edges, zero elsewhere. This symmetric matrix of expected multiplicities satisfies
$$
   \sum_u W_{vu}\le Q:=2K^2,\qquad
              \max W_{uv}\le Q R^2/D,\qquad
           \sum_e W_e\ge c_2 K^2 n                                      \tag{6}
$$
for an absolute $c_2>0$, taking $\eta<1$. The last estimate uses (3) and $m_e\ge \eta D b_e/2$. Write $\mathsf P=W/Q$ for this matrix divided by $Q$. It is symmetric with row and column sums at most one. For every $j\ge1$ its $j$th power also has entries at most $R^2/D$, by induction.

Choose $K$ sufficiently large in terms of $c_2$, and put
$$
          d=\lfloor c_2 K^2/16\rfloor,\qquad
             l=\lceil\log k/\log(d-1)\rceil .
$$
We may arrange $d\ge3$ and $\log Q/\log(d-1)\le 1.02$. In particular
$$
                         Q^{2l}\le Q^2 k^{2.04}\ll_K n^{0.102}.                \tag{7}
$$

We prove that we can destroy all cycles of length at most $2l$, including double edges, by deleting $o(n)$ edges **in expectation**. A walk specifies the successive edge copies as well as its vertices. In counting walks whose witnesses have pairwise disjoint vertex sets, the probability of each specified list of $j$ witnesses surviving is $p^{2j}$. Thus on each specified base walk their expected number is at most the product of its $W_e$. Consequently closed walks of length $j\ge2$ with disjoint witnesses cost at most
$$
                     n Q^j R^2/D
$$
in expectation by the diagonal estimate on $\mathsf P^j$. Delete an edge from every such short cycle.

### Controlling the first reuse of a sampled vertex

Count also walks of length $j+1\le2l$ with $j\ge1$, for which

* the witnesses of the first $j$ steps are pairwise disjoint,
* the last witness meets one or more of these and the last step does not immediately reverse the very same edge copy.

Delete the last edge copy of every such walk. These two deletions suffice. On traversing any short cycle that has intersecting witnesses, the prefix ending at the first intersection is counted in the second deletion.

We bound the expected number of the specified walks. For each base prefix of $j$ steps, pick the witnesses independently and uniformly from the respective lists. Retain only disjoint choices. The prefix weight before this retention is the product of its $W_e$. Conditional on a fixed retained prefix being present, the other sampled vertices are still independent. A possible last witness with one new vertex costs $p$, one with none costs one. In upper bounds on these counts we may extend the prefix average back to independent choices without imposing disjointness.

**Exactly one vertex reused.** Let $z$ be the current vertex. A reused vertex $u$ from a previous witness can participate in at most $|S(z)\cap S(u)|$ possible last witnesses. Indeed the color determines both the edge from $z$ and the witness edge at $u$. For each earlier step, under the independent witness choice the probability that its witness meets the exceptional set in (5) for $z$ is $O_\eta(n^{0.55}/D)$, since the list is a matching of size $\gg_\eta D$. For all other choices we use the bound $\xi D$. After multiplying by $p$ and summing over possible steps, this contributes at most
$$
                  O_{K,\eta}\big(j(\xi+n^{0.55}/D)\big)
$$
per unit prefix weight.

**Two vertices from different steps.** For an endpoint $u$ of one such witness, the possible partners in a last witness number at most $|S(z)\cap S(u)|$. The independent witness at the other step meets these partners with probability $O_\eta(|S(z)\cap S(u)|/D)$ by its matching property. There are only four choices of the two endpoints once the witnesses are specified, each determining at most one last step. The analogous bound per unit prefix weight is $O_\eta(j^2(\xi+n^{0.55}/D))$.

**Both vertices of the same step.** Its color must be reused at $z$. The immediately preceding step is impossible, as the matching property would force the prohibited reversal of the very same copy. For position $i<j$, writing $v$ for the vertex just after step $i$, sum the product of normalized prefix weights $\mathsf P$ subject to this color condition. For a fixed $v$, each possible incoming vertex has total weight of preceding histories at most one by the column sums of $\mathsf P^{i-1}$. The incoming colors possible at both $v$ and $z$ give at most $|S(v)\cap S(z)|$ choices. Each incoming weight is at most $R^2/D$. The total normalized weight is therefore at most
$$
 \sum_v\sum_z \frac{R^2}{D}|S(v)\cap S(z)|(\mathsf P^{j-i})_{vz}
             \ll n R^2(\xi+n^{0.55}\,R^2/D) .                              \tag{8}
$$
Indeed $j-i\ge1$, so the exceptional set for each $v$ receives mass at most $n^{0.55}\,R^2/D$. On all other entries apply the small intersection bound. This proves the needed control even when one activation allows the same witness to be used at many sites.

Summing over $i,j$, restoring $Q^j$ in (8) and using (6) for the other prefixes gives an expected total deletion bound
$$
   \ll_{K,\eta} n(1+l)^3 Q^{2l} R^4
                                  \left(\xi+\frac{n^{0.55}}{D}\right)=o(n).
$$
Here $n^{0.55}/D\le n^{-7/60}$ and $\xi=n^{-0.105}$. After (7) the factor above $n$ is $O_{K,\eta}(n^{-0.003}(1+\log n)^7)=o(1)$. This calculation also absorbs the disjoint cycles.

## 5. Obtaining the required components

To control the input count, condition on any one witness being sampled. The conditional expected sample size is at most $2+KT$. By Markov's inequality the size is at most $4(2+KT)$ with conditional probability at least $3/4$. Applying this separately to each edge copy, then subtracting the expected deletions, shows that some such bounded sample leaves at least $c_2 K^2 n/2$ edges. The remaining graph is simple with no cycle of length through $2l$.

Remove vertices of degree below $d$ repeatedly. This costs at most $nd$ edges. Consequently the resulting graph has at least $\gg_K\sqrt n$ vertices and minimum degree at least $d$. Every component has at least $k$ vertices. Indeed nonbacktracking walks of length $l$ from one site give at least $d(d-1)^{l-1}\ge k$ different endpoints, since any repetition along a walk or meeting of diverged walks would create a cycle of length at most $2l$.

Take $F$ as inputs and one further input per component until the selected components contain at least $H$ sites. This uses at most $\lceil H/k\rceil$ further sites. Equation (4) propagates zero through the selected components. This proves the required growth and hence (1).

## 6. Scope and checks

The checks in [the script](check_sampled_axes.py) run with Python 3.10 or later and assertions enabled. Compare [the saved output](sampled-axes-results.txt). They test collisions of ordered images, the handling of witness dependence, the first-reuse deletion and the final component argument on finite examples. They cannot verify the asymptotic statements.

This argument improves a dimension test for the actual pinned equalities. It gives no field degree bound in the rank branch and leaves open configurations having only infinitesimal similarities. In particular it does not prove the unrestricted lower bound. The cutoff $n^{-1/20}$ in (1) is a convenience in the short-cycle calculation. A further question is whether the proof can go below the $n^{1/3}$ axis threshold, where sampling $H/k$ inputs need no longer leave a graph of positive average degree.
