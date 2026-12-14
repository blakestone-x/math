# Bounded changes cannot account for a large pivot boundary

## 1. A finite theorem

Let $P$ be a permutation of $m\ge1$ labels in value order $1,\ldots,m$, with label $z$ at position $i_z$. A mask $Y$ is a subset of labels, read in position order; $a(Y)$ is its standardized pattern, or type, including empty. Write $\mathcal T$ for the set of types, $\mathcal F_a$ for the masks of type $a$, $U=2^m$, $d=|\mathcal T|/U$. A mask is unique if its fiber has size one and repeated otherwise. Put
$$
 \begin{aligned}
 R_g(a)&=\{\#\{z\in Y:i_z\le g\}:Y\in\mathcal F_a\},&
 p_g(a)&=|R_g(a)|-1,\\
 V_h(a)&=\{|Y\cap[1,h]|:Y\in\mathcal F_a\},&
 v_h(a)&=|V_h(a)|-1,\\
 p(a)&=\sum_g p_g(a),& v(a)&=\sum_h v_h(a),\\
 W_p&=\sum_a p(a),& W_v&=\sum_a v(a),
 \end{aligned}
$$
using all gaps $0\le g,h\le m$. Logs are base two except $\ln$.

A pivot $(Y,z)$ consists of a repeated mask $Y$, $z\notin Y$, with $Y\cup\{z\}$ unique. A change from $Y$ to another mask of its type is measured by the number of **selected position indices** at which the two lists differ, matching the lists in order. This is not half the symmetric difference: a single removal and addition can shift many entries. For integer $t\ge1$ let $E_t(P)$ be the number of pivots for which $Y$ admits at least one other mask of the same type with at most $t$ changes.

**Finite theorem.** For each fixed $t\ge1$ and $0<c\le1$ there are constants $\eta(t,c)>0$, $C(t,c)<\infty$ such that for every permutation with
$$
              d\ge c,\qquad W_p\le\eta(t,c)U,
$$
we have
$$
          E_t(P)\le C(t,c)\left[\log(2m)(W_p+W_v)+m^{-5}U\right].       \tag{1}
$$
This is a finite host assertion. There is no maximization hypothesis and no assumed relation between the host and any trajectory.

## 2. From alterations to decorations

Refer to position and value as the two orders. In either order an interval includes both endpoints. The span of a pair is the union of its two intervals. The following definition applies to any permutation, in particular to a selected type $a$.

A decoration consists of two lists $X=(x_1,\ldots,x_k)$ and $Z=(z_1,\ldots,z_k)$ of sites, $1\le k\le t$, each increasing in position with distinct sites, of the same type. Allow overlaps between the two lists but require $x_i\ne z_i$ for every $i$. Impose two more conditions:

1. Every site in the union of the spans of the pairs $(x_i,z_i)$ belongs to the union of the lists.
2. On $[k]$ draw an arrow $i\to j$, $i\ne j$, if $x_j$ lies in the span of $(x_i,z_i)$. Require strong connectivity (automatic at $k=1$).

Lists are ordered, so reversing their roles is not automatically the same decoration. Let $D(a)$ count decorations of $a$. When used as sets the lists mean their sets of sites.

To see the relevance, take $Y$ contributing to $E_t$ and choose an alternative $Y'$ with the fewest changes. Match the entries in selected position order. At changed indices list the old and new sites as $X,Z$. The unchanged sites cannot lie inside any moved interval in either order: the matching preserves both comparisons to every unchanged site. The digraph is strongly connected. Otherwise take a nonempty proper sink component. Replace just its sources by their targets. Comparisons within it hold by the alternative, and comparisons to unchanged or unreplaced sites hold because there is no crossing, equality included, with an outside source. This constructs an alternative with fewer changes. Thus on $W=Y\cup Y'$ we obtain a decoration of $a(W)$.

Conversely, given a decoration on a selected set $W$, put
$$
                 Y=(W\setminus Z)\cup X,\qquad
                 Y'=(W\setminus X)\cup Z .
$$
These are distinct masks of the same type. The prescribed matching fixes every site outside the two lists and sends $x_i$ to $z_i$, preserving both orders by condition 1. An order-preserving bijection of a finite total order onto itself is the identity, so the masks cannot be equal.

## 3. Counting decorations on distinct types

We claim
$$
                  \sum_{a\in\mathcal T} D(a)\ll_t W_p .              \tag{2}
$$
For each type and decoration choose one witness $W$ and construct $Y,Y'$ as above. Put $b=a(Y)$. If $z_1$ moves right from $x_1$, let $g$ be the gap immediately after $x_1$; otherwise take the preceding gap. The two masks give different prefix counts at $g$, because the matched entries at this index straddle the gap. Equivalently the two selected lists have different lengths on its left. Record $b,g$, the prefix count of $Y$ there and the direction. This locates the selected index of $x_1$ in $b$. There are at most $2\sum_{b,g:p_g(b)>0}|R_g(b)|\le4W_p$ such records.

We detail why each record permits only $O_t(1)$ original decorated types.

* In the source mask, $x_j$ for any arrow $i\to j$ lies within $k$ selected ranks of $x_i$ in at least one order, by condition 1. The union of the moved intervals contains no unchanged sites. Strong connectivity locates all the other sources by at most $k-1$ steps of this kind from the known source, with $O_t(1)$ choices for the spanning tree, indices, orders and offsets. The type $b$ converts between the two selected orders.
* Specify the coincidences $z_i=x_j$ and add just the targets not already present. For each such target its slot relative to the source mask in **each** order lies within $k+1$ ranks of the corresponding source, again by condition 1. Record these two slots and the orders among targets sharing a slot. This recovers the enlarged standardized pattern and both lists. The number of possibilities is bounded in terms of $t$ alone.

This proves (2), which counts decorations on distinct types only, not their total over all masks.

## 4. Full events and exponential tails

For a fair uniform mask $W$ we now prove
$$
        \mathbb E \exp(\alpha_t D(a(W)))\le C_{t,c}                \tag{3}
$$
with some $\alpha_t>0$ under the hypotheses of the finite theorem. We include the argument because an arbitrary choice of representative per type need not have the fair-mask law.

### Events, geometry and variance

Take host pairs of lists obeying the list requirements and condition 2 in §2, **without** requiring condition 1 in the full host. Index them by $e$. Write $S_e$ for the union of their two-order spans and $r_e=|S_e|$. The event $F_e$ prescribes selection of every list site and omission of every other site of $S_e$. Thus $p_e=\Pr(F_e)=2^{-r_e}$ and
$$
                   D(a(W))=\sum_e\mathbf1_{F_e}.
$$
Indeed induced orders preserve the arrows and condition 1 is precisely the remaining prescription. Write $\lambda=\sum_e p_e$.

Here are two bounds with a constant $K$ depending only on $t$:

* At a fixed host site, at most $K s^{2t}$ supports of size $s$ contain it, counting event indices.
* In every realization, each host site belongs to at most $K$ supports of **occurring** events.

For the first, choose a span containing the site. One source of it is within $s$ steps of the site in one order. All other sources can be reached along a directed tree by steps of at most $s$ in one order, and each target is within $s$ of its source. There are at most $2k$ choices of offsets in this construction, with a bounded number of choices for all discrete data such as the tree and orders. For the second bound use the same construction in the selected orders with at most $2t$ selected sites in any defining interval. If the host site is unselected, the first choice is among the nearest $2t$ selected sites in one of the four directions. This also bounds the initial choice up to including the site itself when selected. Increase $K\ge1$ to cover both statements.

Call distinct events neighbors when their supports meet. For a fixed $e$ and $s\ge r_e$ there are at most $K r_e s^{2t}$ neighboring events of size $s$. Neighbors $f$ at these sizes whose overlap with $S_e$ is less than $s/2$ satisfy $\Pr(F_f\mid F_e)\le2^{-s/2}$ by the independent unprescribed bits. Among the other neighbors of size at least $r_e$, at most $2K$ occur simultaneously, by summing site loads on $S_e$. Therefore
$$
        \sum_{f\sim e,\ r_f\ge r_e}\Pr(F_f\mid F_e)
          \le K\sum_{s\ge1}s^{2t+1}2^{-s/2}+2K=:A_t.
$$
Nonneighbors are independent. Charging covariance terms to the smaller support (ordering ties arbitrarily) gives
$\operatorname{Var} D\le(1+2A_t)\lambda$.

On the other hand (2) gives $\Pr(D=0)\ge d-C_t W_p/U$ since each type with no decoration has at least one mask. Choose $\eta$ small enough for this to be at least $c/2$. As $\operatorname{Var}D\ge\Pr(D=0)\lambda^2$, we get $\lambda\ll_{t,c}1$, also true for $\lambda=0$.

### A color choice and a rooted forest bound

Call a set of events thin if, for each member $e$, the sum of the sizes of its overlaps with the other members is at most $r_e/2$. This is hereditary. In any realization color the occurring events with $q=\lceil 2K\rceil$ colors, minimizing the sum of overlap sizes over monochromatic pairs. Each event's same-color load is at most its total overlap load divided by $q$ by comparison with all single-event recolorings. The total load there is at most $Kr_e$ by the pointwise bound. Thus each color class is thin; one has size at least $D/q$.

For $x>0$ the sum of $x^{|F|}$ over all thin subsets $F$ of the occurring events is consequently at least $(1+x)^{D/q}$. To bound its expectation, join members of each such $F$ along overlaps. In each connected component take as root a minimum-size support, breaking ties by index. Order the events there root first. The joint probability is at most
$$
           \prod_{\rm roots}2^{-r_e}
                       \prod_{\rm nonroots}2^{-r_e/2} ,
$$
since at most half of a nonroot support has already been prescribed, and distinct components use disjoint host bits. Inconsistent prescriptions only lower the probability.

Choose a rooted spanning tree in each component. We sum over a larger family of labeled forests with the displayed weights and a factor $x$ per vertex. For clarity here is the full majorization. Allow a nonroot with index $e$ any subset of its neighbors as children, ignoring distinctness across different branches and generations. Let $B_N(e)$ majorize the weight of the resulting nonroot subtrees of depth at most $N$, including their initial vertex. Take
$$
 B_0(e)=x2^{-r_e/2},\qquad
 B_{N+1}(e)=x2^{-r_e/2}\prod_{f\sim e}(1+B_N(f)).
$$
Choose $0<x\le1$ so small that
$$
             xK\sum_{s\ge1}s^{2t+1}2^{-s/4}\le(\ln 2)/4 .
$$
Then $B_N(e)\le x2^{-r_e/4}$ uniformly by induction: the product is bounded by
$\exp(xKr_e\sum_{s\ge1}s^{2t}2^{-s/4})\le2^{r_e/4}$.
For a root keep the restriction that each child has support size at least $r_e$. Its subtree weight including the root is then bounded by
$$
         x2^{-r_e}\exp\left(xK r_e\sum_{s\ge r_e}s^{2t}2^{-s/4}\right)
                                   \le 2x2^{-r_e}.
$$
The bound for a root with no children holds as well. Take depth at least the number of event indices; all actual spanning forests fit. Taking an arbitrary subset of indices for roots and ignoring inter-tree restrictions bounds the total by $\prod_e(1+2x p_e)\le \exp(2x\lambda)$. Every thin set had at least its chosen spanning forest in this count. This proves (3) with $\alpha_t=\ln(1+x)/q$.

## 5. Removing rare witnesses

Call a mask $W$ exceptional if $D(a(W))>C_{t,c}'\log(2m)$ or some block of $\lceil 12\log(2m)\rceil$ consecutive sites in either order is unselected. By (3) with sufficiently large $C_{t,c}'$ and a union bound over at most $2m$ blocks, the number of exceptional masks is $O_{t,c}(m^{-10}U)$.

For each pivot counted by $E_t$, choose one minimal alternative and use $W=Y\cup Y'$ and its ordered lists from §2. Those yielding exceptional $W$ contribute $O_{t,c}(m^{-5}U)$ edges. Here a bound on the multiplicity of this map is needed: the pointwise site load in §4 gives at most $Km$ possible decorations on any $W$. Each determines $Y$ and has at most $m$ candidate pivot labels. This pays for the exceptional witnesses without any assumption that the chosen $W$ are distinct.

## 6. Recovering the pivot from a full decoration

Fix a type $a$ with a nonexceptional realization and one of its decorations. The two lists identify the ordered source and target inside $a$. We count all pivots assigned to these data. They may use different realizations $W$ of $a$. In each case the unique type of $Y\cup\{z\}$ and the selected index of $z$ there determine the pivot edge itself.

If $z\in W$, it is target-only. Specifying which target gives the required data by erasing the other target-only sites of $a$; this costs at most $t$ possibilities. Otherwise $z$ must lie strictly between the sites of some moved pair in at least one order. If it did not, the matching $Y\to Y'$ could include $z\mapsto z$, contradicting uniqueness.

Suppose first that $z$ lies between such a pair in position order. The insertion rank $r$ in $W$ (number strictly before $z$) belongs to a fixed list $I$ of at most $2t$ ranks in $a$: the union of the slots between the endpoints of the marked intervals in that order. All sites in these intervals belong to the two lists, so each such slot has a marked site immediately before it. Given $r$ and the number $s$ of selected labels of $W$ below $z$, insert $z$ in $a$ at this slot with value rank $s+1$, then erase the target-only sites. This recovers the unique enlarged type and the position of its new site. For each $z$ the number of choices is at most
$$
 \big|R_{i_z}(a)\cap I\big|\,(1+v_z(a))
             \le |R_{i_z}(a)\cap I|+2t\,v_z(a).                 \tag{4}
$$
We use the gap through $z$ since $W$ omits $z$.

To sum the first term over $z$, fix a nonexceptional witness of $a$. Its actual rank visits each specified rank at most $1+\lceil12\log(2m)\rceil$ times, by absence of long unselected runs. At gap $g$ any other ranks cost at most $p_g(a)$, even though the pivot witnesses may differ from this one. Thus (4) sums to $O_t(\log(2m)+p(a)+v(a))$. The case where $z$ lies between endpoints in value order has the same bound: the value insertion rank now has at most $2t$ possibilities, the fixed witness bounds its visits, and the positional excess costs at most $2t p(a)$. Double counting overlaps is harmless.

Summing over the types with a nonexceptional witness, the baseline is at most $O_t(\log(2m)\sum_a D(a))=O_t(\log(2m) W_p)$ by (2). The excess is at most $O_{t,c}(\log(2m)(W_p+W_v))$ since each included type has $D(a)\le C'_{t,c}\log(2m)$. Together with §5 this proves (1).
