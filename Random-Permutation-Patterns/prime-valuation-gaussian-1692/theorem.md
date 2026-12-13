# Gaussian prime exponents in the multiplicity of a growing permutation pattern

## 1. Result

Take a uniform permutation of size $k+m$ and an independent uniform mask of $k$ positions. Its selected relative order is a pattern $P$; let $M$ be the number of masks with this pattern, counting the selected mask. For a fixed prime $p$ write $V=v_p(M)$, the exponent of $p$ in $M$.

Use the leading marked trees and rational weights $w_{b,d}$ of *Prime divisors of permutation-pattern multiplicities: a hierarchy of thresholds* (Hierarchy, SHA-256 `6855bd447b3bfb3c49d345810b4cbf57e89e385c8cbfe8c7887c94784ccf5f48`). We recall the definitions in §2. Put
$$
 B=\min\{b:\ \exists d\ \text{with }p\mid d\ \text{and }w_{b,d}>0\},\qquad
 D=\sum_d v_p(d)w_{B,d},\qquad K=\sum_d v_p(d)^2w_{B,d}.
$$
These are finite with $D,K>0$. Write
$$
 \rho=m/k^2,\qquad \gamma=k\rho^B,\qquad E=\rho+k\rho^{B+1}.
$$
All constants may depend on the fixed prime. Limits are for $k\to\infty$ with $m=o(k^2)$.

**Theorem.** If $\gamma\to\infty$, then
$$
 \mathbb E V\sim D\gamma,\qquad \operatorname{Var} V\sim K\gamma,
 \qquad \frac{V-\mathbb E V}{\sqrt{K\gamma}}
                 \ \Longrightarrow\ \mathcal N(0,1).             \tag{1}
$$
In fact let $\mathcal S$ denote the locations of the selected labeled points in the square construction of §2. With $\Phi$ the standard normal distribution function,
$$
 \sup_x\left|\Pr\left(\frac{V-\mathbb EV}{\sqrt{K\gamma}}\le x
                   \ \middle|\ \mathcal S\right)-\Phi(x)\right|
              \longrightarrow0\quad\text{in probability},       \tag{2}
$$
and
$$
 \frac{\mathbb E[V\mid\mathcal S]-\mathbb EV}{\sqrt{K\gamma}}
       \to0\quad\text{in }L^2,\qquad
 \frac{\operatorname{Var}(V\mid\mathcal S)}{K\gamma}
       \to1\quad\text{in }L^1.                                  \tag{3}
$$
Equations (2)–(3) hold also with $\mathcal S$ replaced by the sampled pattern $P$. This conditions on the target in the **sampled-occurrence model**, not on the host, and not on a target chosen independently of the host.

In particular the variance equivalents for $p=2,3,5,7$ in their respective supercritical ranges are $4k\rho$, $42k\rho^2$, $320k\rho^3$ and $7280k\rho^4$, using the enumeration in Hierarchy. The center in (1) is the actual expectation. Equivalence to $D\gamma$ does not alone justify using $D\gamma$ as a center.

The new variance step controls the entire range $m=o(k^2)$, even when a higher-order deterministic correction to the center is larger than the Gaussian scale. Let $H$ count every leading placement of cost $B$ with weight $v_p(d)$, including placements strictly inside larger components. We prove
$$
 \operatorname{Var}(V-H)=O(E)                                  \tag{4}
$$
without requiring $\gamma\to\infty$. Relatively few defective components in expectation would not by itself prove (4); a single vertex can change a prime exponent by much more than one.

## 2. Counts and graph facts

Use independent uniform labeled points in the unit square with a fixed selected set $S$ of $k$ labels and $m$ omitted labels. The coordinate orders induce the stated model by exchangeability. Every occurrence corresponds to an injection of $S$ into the full set increasing in both orders. Its support is its moving selected set. The selected adjacency graph joins consecutive labels in either selected order; its maximum degree is four. Two supports **touch** if they intersect or there is an adjacency between them.

We use the connected-map representation of *Sparse recurrence of permutation patterns: real moments, uniqueness and large deviations* (Moments, SHA-256 `cdd96b240aa6feb8cc36cb82ce9062088a67490eb32801e2c257f1eac33b5e64`, §§2–3) and Hierarchy §§2–5. A vertex of $\mathcal G$ is a successful nonidentity map with connected support in the selected adjacency graph. Two distinct vertices conflict when their supports touch or they use a common outside target. In fact the latter already implies touching: in one coordinate, for each map using a target at least one selected neighbor of that target belongs to the moving set. Otherwise a fixed point intervenes between the target and its source. These two neighbors coincide or are consecutive. $M$ is the number of independent sets in $\mathcal G$, by splitting maps into connected constituents and conversely combining compatible constituents. In particular independent-set counts multiply across components.

Call a vertex **direct** if all moving arrows land outside $S$. Let $\mathcal G_*$ be the induced graph on direct vertices and let $V_*$ be the valuation of its independent-set count. Direct maps with pairwise nontouching supports combine to a successful direct map on their union, without requiring connectedness of the union.

For a fixed-length tuple of successful maps, write $a$ for the size of the union of the moving sets, $b$ for its number of used outside labels, $u=a+b$ and $c$ for the number of undirected components of the union of nonfixed arrows. In each coordinate take the occupied gaps of the common fixed labels on the $u$ active labels; these are the runs, numbering $v,w$ respectively. A cell is a nonempty intersection of opposite runs. Join the runs of the two lists by one edge per cell. The components of this graph are clusters. Every occupied run contains a nonempty consecutive block of moving selected labels, and every nonfixed arrow stays in one cell by comparison with common fixed labels. Thus connected tuples in the conflict graph have one cluster. Each arrow component contains both a selected and an outside label; otherwise each color on that component would be an increasing bijection to itself. Hence $c\le\min(a,b)$ and for one cluster $v+w\le c+1$.

For one cluster call the tuple **regular** if $b\le B$, $a=c$ and $v+w=a+1$; call it exceptional otherwise. Regularity forces the run graph to be a tree with $a$ cells, each containing a single selected source and at least one outside label. Indeed the number of cells lies between $v+w-1$ and $c$. All moving arrows here are direct. Regularity is hereditary for subcollections that have one cluster: delete unused outside targets and the cells of now-fixed sources, and insert these new fixed separators into the run lists. A retained target remains with its unique source in both orders because a map using their arrow survives. The remaining cells therefore stay single edges; adding separators only splits vertices of the old tree. The result is a forest, hence a tree under the one-cluster assumption.

A leading marked tree has the indicated cell structure, with ordered runs and slot orders within each, a marked selected slot in each cell and $b$ outside slots overall. A choice picks one slot per cell in the order of the marks at every run. Require activity: every slot is used in at least one choice. The number $d$ of choices is at most $2^b$, since a cell of $j$ outside slots gives at most $1+j\le2^j$ options. For each $b,d$, $w_{b,d}$ sums $1/(v!w!)$ over these trees with their markings, indexing slots by the first total order. A single cell with $p-1$ outside slots gives $d=p$, so $B$ is finite.

A placement specifies the moving selected labels and outside labels with their induced runs relative to the other selected labels. In a leading placement the allowed choices give exactly all local maps fixing those remaining selected labels and using only the specified outside labels. All are direct, and their connected constituents form a connected family recovering the placement (Hierarchy §3). In particular every such placement belongs to one component of $\mathcal G_*$. A whole regular component of $\mathcal G_*$ gives a leading placement, with factor exactly $d$: every connected local map moves a selected label used by that component and so lies in it, and conversely independent sets of the component give local choices. If its cost is $B$, it contains only one cost-$B$ placement because the outside set is exhausted and its sources are uniquely determined. At smaller cost there is none and its valuation is zero by minimality of $B$.

Here are the counting inputs used below. For fixed tuple length, the one-cluster expected count summed at fixed $a,b,c$ is at most
$$
 C^u k\rho^b k^{c-a}.                                         \tag{5}
$$
One may multiply this count by any fixed exponential in $u$ and absorb it by increasing $C$. At bounded $a,b$ the additional condition $v+w<c+1$ saves at least one further power of $k$. For several clusters these estimates multiply as upper bounds after summing over the possible ordered interleavings of runs. These are Hierarchy (6)–(7) from Moments. To recall the factorial accounting: per template the order-placement factor is
$$
 (k)_{\underline a}(m)_{\underline b}
  \left(\frac{(k-a)!}{(k+b)!}\right)^2
  \binom{k-a+1}v\binom{k-a+1}w.                              \tag{6}
$$
The two words of domain and image memberships and the run cuts cost at most an exponential in $u$ for fixed tuple length; identifying their arrow components costs at most $c!2^u$. The run factorials give $c!/(v!w!)\le 2^{v+w}k^{c+1-v-w}$. Across clusters their shuffle multinomials cancel the global run factorials, giving the product upper bounds. Here $(n)_{\underline d}$ denotes a falling factorial.

Consequently an exceptional one-cluster sum with any fixed exponential weight is $O(E)$, and the subfamily with $a>c$ costs just $O(\rho)$. Indeed $u\le2b+a-c$; in (5) sum first in $a-c$ and then in $b$ using $c\le b$, taking $k$ large and $\rho$ sufficiently small. For $a>c$ the first sum gains $1/k$. For $b>B$ the second starts at $B+1$. The remaining exceptional cases with $a=c\le b\le B$ have bounded support and lose a power of $k$ in (6). We use these estimates only with fixed tuple lengths and exponential bases.

## 3. Uniform control of reachable direct vertices

The next estimate is conditional on **orders, not spacings**. Specify $k$ selected labels and $b$ distinguished other labels, with arbitrary relative orders of these $k+b$ labels in both coordinates. Any distinguished labels may be declared unavailable for use as targets. Allow at most $m$ further independent uniform points as fresh targets. In this lemma $b$ counts known labels, not the number used by a particular tuple. All constants are uniform in the two prescribed orders, in the choice of known labels and in the subset declared unavailable. No condition is imposed on the fresh points or on the continuous positions within the known order.

Let $R$ be any set of $t\ge1$ selected labels, fixed given these orders. Count by $W_R$ the vertices in $\mathcal G_*$ reachable by a path of direct vertices whose first support touches $R$, including such first vertices. For every fixed integer $s\ge1$ and sufficiently small $\rho$,
$$
 \mathbb E[(1+W_R)^s\mid\text{known orders}]\le C_s^{t+b}.      \tag{7}
$$
This is not a bound conditional on an entire specified component or on its being maximal.

To prove it, let $N_A$ count all direct successful maps with a specified nonempty moving set $A$ of size $a$, not necessarily connected. First
$$
 \mathbb E[N_A^s\mid\text{known orders}]
     \le C_s^{a+b}\rho^{(a-b)_+}.                             \tag{8}
$$
Use $0^0=1$. Consider an ordered $s$-tuple of these maps and let $h$ be the total number of fresh labels used. Then $(a-b)_+\le h\le sa$. Name them in their first-coordinate order, at most $m^h$ choices. Each new target lies in a gap next to a moving selected label, by the fixed-separator argument. In either order there are at most $2a+b$ permitted gaps among the $k+b$ known labels, because each additional known label can split at most one eligible selected gap. Given the order of the $h$ new targets on an axis, assigning these gaps weakly increasingly costs at most $2^{2a+b+h}$ possibilities on that axis by stars and bars.

Specify the image subset of the moving labels for each map, at most $2^{s(b+h)}$ possibilities. The first-coordinate ordering now forces every arrow. To choose the second-coordinate order of the fresh labels, assign each to its first map of use. Within the labels assigned to any one map the second ordering is forced by the second order of their sources; thus at most $s^h$ shuffles suffice. For specified relative positions and orders of the fresh labels among the known ones on both axes, the conditional probability is
$$
 \left(\frac{(k+b)!}{(k+b+h)!}\right)^2\le k^{-2h}.
$$
Summation proves (8), since $h\le sa$ and $\rho\le1$. This calculation works even when known labels can be reused across many maps.

For (7) use a shortest path from the set of vertices touching $R$ to each reachable vertex. Its supports $A_1,\ldots,A_j$ have total size $L=\sum_i |A_i|$. Nonconsecutive supports cannot touch: that would shorten the path. In particular the odd supports can be combined into one direct map and so can the even supports. At least one union has size at least $L/2$. By (8) at $s=1$, for this fixed sequence of supports the conditional probability all are realized is at most
$$
 C^{L+b}\rho^{(L-2b)_+/2}.
$$
Bound its endpoint contribution by $N_{A_j}$ times the event indicator. By Cauchy–Schwarz and (8) at $2s$, its conditional $L^s$ norm is at most $C_s^{L+b}\rho^{(L-2b)_+/(4s)}$.

There are at most $t C^L$ sequences of total size $L$ to test. Choose the first vertex of a support touching the preceding set in at most five times the preceding size many ways, starting from $R$. A connected support of size $a$ containing that first vertex can be encoded by a spanning-tree walk of length $2(a-1)$ on a degree-four graph, giving at most $4^{2(a-1)}$ possibilities. Products of the preceding sizes and compositions of $L$ both cost at most exponentials in $L$. Sum the endpoint bounds by the triangle inequality in $L^s$. The lengths $L\le2b$ cost at most $t C_s^{b+1}$ after changing constants; beyond them the sum is geometric for small $\rho$. Raising to the $s$th power proves (7).

## 4. Removing nondirect arrows in mean square

For a component with $j$ vertices the independent-set count lies between one and $2^j$, so its valuation lies in $[0,j]$. Every full component containing a nondirect vertex is covered by such vertices together with the direct vertices reachable from their supports: along a path to a direct vertex take the last nondirect vertex. Components not hit are unchanged. Thus
$$
 |V-V_*|\le 2\sum_{Q\text{ nondirect vertex}}(1+W_{\operatorname{supp}Q}).
$$
Square and sum over ordered pairs of nondirect vertices, allowing repetition. For each specified pair condition on the relative orders of the selected labels and all the outside labels used by the pair. Occurrence of the pair is determined by that information alone. Apply (7) with $s=2$ and $R$ the union of the supports. This inserts a weight at most $C^u$ in the pair sum. Each of the one or two clusters contains a selected-to-selected moving arrow, hence has $a>c$ in that cluster. The weighted bound following (6) now gives
$$
 \mathbb E|V-V_*|^2=O(\rho+\rho^2)=O(\rho).                    \tag{9}
$$
This second-moment step does not assume bounded changes under graph vertex deletion.

## 5. Reversible deletion for the exceptional remainder

Let $R_*=V_*-H$ and $J=2^B$. It is a sum over components of $\mathcal G_*$. A regular component contributes zero by §2. An exceptional component $C$ contributes at most $C_B |C|^J$ in absolute value: its valuation is at most its vertex count and each planted tree of cost $B$ is recovered from at most $2^B-1$ connected vertices, with weight at most $B$.

Let $R_{*,-z}$ be the same statistic after deleting point $z$, preserving other selection statuses. The variance bound by reversible deletion is
$$
 \operatorname{Var} R_*\le\sum_z \mathbb E(R_*-R_{*,-z})^2.     \tag{10}
$$
Indeed in the martingale obtained by revealing independent points successively, at the step revealing $z$ one may subtract $R_{*,-z}$ without changing the martingale difference. That difference has squared norm bounded by the second moment of $R_*-R_{*,-z}$ by orthogonal projection.

For omitted $z$, touch the maps using $z$ as target on the original side and none on the smaller side. For selected $z$, touch original maps moving $z$ or any of its immediate selected neighbors in either order. In the smaller model touch maps moving an immediate selected neighbor of the insertion location in either order. A component is touched if at least one vertex is touched. In this paragraph the word 'touch' refers to this deletion rule.

The two induced graphs of untouched vertices coincide under deleting or restoring a fixed arrow at a selected $z$. A reduced untouched map cannot cross the insertion location: the nearest selected point on the side of its source would be that source or a selected point strictly between source and target, which cannot be fixed, contrary to being untouched. Connectivity and adjacency of the untouched supports do not change. For any family of these common vertices, the two run lists on its active labels are unchanged as well. The inserted or deleted separator cannot split or merge occupied runs, since each occupied run contains a moving selected label and an affected run would have such a neighbor of the insertion position. For omitted deletion no selected separator changes. Thus a common untouched whole component has identical tree status and placement contributions: all maps supported on its moving sources and targets correspond, since none moves a touched selected label or uses a deleted omitted target.

An untouched whole component on one side which is not a whole component on the other side is contained in a touched component there. If it is exceptional, that containing component must also be exceptional by heredity in §2 applied to the common connected vertex family. Such contained pieces are disjoint, so the sum of their $J$th powers of size is bounded by the containing size to the same power. We conclude
$$
 |R_*-R_{*,-z}|
   \le C_B\left(\sum_{C\text{ touched exceptional, original}} |C|^J+
              \sum_{C\text{ touched exceptional, reduced}} |C|^J\right).
                                                                  \tag{11}
$$
This charges absorbed components even on the side where they have no touched vertex. In particular it accounts for components created by the deletion or reinsertion.

It suffices to square either side's sum separately. For every touched exceptional component start from a touched vertex and take a connected tuple of $\min(J,|C|)$ distinct vertices by successively adding neighbors, starting at that vertex. This tuple is exceptional: either it is the whole component or it has $J$ vertices, impossible in a regular tuple with only $2^B-1$ possible nonidentity choices. Sum over all such exceptional witness tuples with first vertex touched, dropping any maximality or component-size requirement.

A pair of these witnesses produces one or two clusters. If one, it is exceptional by heredity; if two, each is exceptional. For each specified pair, condition on the two total orders of the selected points and its $b$ used outside labels. On the reduced side of a selected deletion include also the ranks of the unavailable insertion point $z$ among these labels on both axes. Witness events and touches are now determined. The two original or two reduced components containing the witnesses are among direct vertices reachable from the union of the two supports (the unions of all moving sets in the witnesses). Their size product raised to $J$ therefore costs at most $C_B^u$ in conditional expectation by (7) with $s=2J$, using $b+1$ known other labels for the insertion and $k-1$ selected labels there. The uniformity in orders is essential: after extracting this exponential we can average the ranks for the **unconditioned planted tuples**. The error scale at $k-1$ is comparable to $E$.

For clarity, here is the remaining count of common touches, as in the deletion argument of *Gaussian fluctuations of pattern multiplicity in a typical permutation* (SHA-256 `4d6077ce24fb94734000d4aec47dda4b54200253b13aa51ff247f71172f04294`, §3).

* For omitted deletion the two witnesses both use $z$, so there is one cluster and at most $u$ possible targets $z$.
* For selected deletion on the original side a one-cluster pair has at most $5u$ possible $z$. In a two-cluster pair, moving selected labels from different clusters cannot be consecutive in either order. A common touched $z$ must be fixed in the joint tuple. Conditional on a planted tuple template with $f=k-a$ fixed labels, each list of occupied gaps is a uniform subset of the $f+1$ possibilities and the fixed labels have uniform order, independently across axes by (6). For $f\ge k/2$, the expected number of consecutive pairs of occupied gaps is $v(v-1)/(f+1)$ and $w(w-1)/(f+1)$ on the two axes, bounding touches from one axis alone. Touches through different axes require membership in both sets of fixed neighbors of occupied gaps; the expected intersection is at most $4vw/f$. Thus the total is $O(u^2/k)$. If $f<k/2$, the bound $k$ also suffices at this order.
* For selected insertion into the smaller model, conditional on the retained relative orders, the two ranks of $z$ are independent uniform among $k+b$ slots each. In each coordinate at most $2a(b+1)$ slots neighbor a moving selected label, counting the at most $b$ used outside labels in selected gaps. One cluster therefore has touch probability $O(u^2/k)$. With two clusters a single coordinate cannot touch both, as that would require consecutive active selected labels from different clusters. The probability is $O(u^4/k^2)$, and in either case one sums over $k$ choices of the absent label.

These polynomial factors are absorbed by the exponential weights in (5). Equations (10)–(11) give $\operatorname{Var}R_*=O(E+E^2/k)=O(E)$. Combining with (9) proves (4).

## 6. The leading placement statistic

Now let $\gamma\to\infty$. Collect leading placements by their $B$-subsets $Y$ of omitted labels. Write $H=\sum_{|Y|=B} T_Y$, with each $T_Y$ the sum of $v_p(d)$ over leading placements with that exact outside set. Given $\mathcal S$, the variables on disjoint sets $Y$ are independent, because they use only those targets and selected locations. Write $N=\binom mB$, $q=\mathbb E[T_Y\mid\mathcal S]$, the latter independent of the particular names in $Y$.

The expectation from (6) is
$$
 \mathbb E H=(m)_{\underline B} k^{1-2B}(D+O_B(1/k)).
$$
We have
$$
 \operatorname{Var}(Nq)=O_B(\gamma^2/k).                      \tag{12}
$$
Indeed, the expected weighted sum over ordered pairs of placements with disjoint outside sets equals $N\binom{m-B}B\mathbb E q^2$. For two clusters the exact interleaving count of Hierarchy §5 is (6) with the aggregate parameters, multiplied by $v!w!/(v_1!w_1!v_2!w_2!)$ for the shuffles. In this case $v+w=a+2$, giving total
$$
 (m)_{\underline{2B}} k^{2-4B}(D^2+O_B(1/k)).
$$
A single merged cluster with disjoint outside sets has $b=2B$ and costs $O_B(k\rho^{2B})$ by (5). Multiply by $N/\binom{m-B}B=(m)_{\underline B}^2/(m)_{\underline{2B}}=O_B(1)$ and subtract $(\mathbb EH)^2$ to prove (12). The same argument applies to the sum with individual **placement** weights $v_p(d)^2$, replacing $D$ by $K$.

For overlap pairs, two distinct placements sharing a target give one cluster. Either $b>B$, or $b=B$ and $a>c$, since if every target had a unique source the common outside set would force the moving sets and hence the placements to agree. These pairs cost $O_B(\gamma(\rho+1/k))$ in total expectation by (5). Identical placements contribute the squared weights just discussed. In applying (5) to placements, encode each by its connected local maps, at most $2^B-1$ per placement, allowing repetitions across placements. Fixed tuples of placements thus require boundedly many colors, and a block of colors recovers its placement.

Consequently
$$
 \frac{\operatorname{Var}(H\mid\mathcal S)}{K\gamma}\to1
        \quad\text{in }L^1,\qquad \operatorname{Var} H\sim K\gamma.   \tag{13}
$$
Indeed in the conditional variance only overlapping $Y$ pairs matter, including equality. Their conditional positive products have the identical-placement term of mean $K\gamma(1+o(1))$, concentrating after division by $\gamma$ by the squared-weight version of (12). The other positive terms are negligible in $L^1$ by their expectation. The subtracted product-of-means terms cost $O_B(N^2\mathbb E q^2/m)=O_B(\gamma^2/m)=o(\gamma)$ in expectation, since a random $B$-subset meets another with probability $O_B(1/m)$. Finally use (12), since $\gamma/k=\rho^B\to0$.

## 7. Higher conditional cumulants

For every fixed integer $r\ge3$,
$$
 \mathbb E\left|\kappa_r(H\mid\mathcal S)\right|=O_{B,r}(\gamma).   \tag{14}
$$
Expand the cumulant multilinearly over $r$-tuples $Y_1,\ldots,Y_r$, allowing repetition. A term vanishes unless the overlap graph on these sets is connected: otherwise conditional independence across a split makes the conditional log moment generating function a sum with no joint mixed coefficient. For a connected tuple the joint cumulant is a sum over partitions $\mathcal P$ of $\{1,\ldots,r\}$ of
$$
 (-1)^{|\mathcal P|-1}(|\mathcal P|-1)!
     \prod_{J\in\mathcal P}\mathbb E\!\left[
                    \prod_{i\in J} T_{Y_i}\ \middle|\ \mathcal S\right].
$$
This follows by expanding the logarithm at zero with formal variables, and all moments exist at finite size.

For a fixed partition, the product of conditional moments can be integrated by giving an independent copy of an outside point to each different block using its label. Keep coincidences within a block. The selected locations are **shared** throughout. Suppose the $Y_i$ originally have $b_0$ different labels and after splitting there are $b'=b_0+s$ labels. There are only boundedly many incidence patterns for fixed $B,r$. For any one of them, by exchangeability the sum with the original name assignments has size at most $O_{B,r}(m^{-s})$ times the sum with all split labels assigned distinct actual names: the counts scale as $(m)_{\underline{b_0}}$ versus $(m)_{\underline{b'}}$ up to bounded factors. Here $m\to\infty$ and the conditional products are nonnegative.

Splitting increases the number of connected components of the label-overlap graph by at most $s$. To see this, use its incidence graph between the $r$ indices and the outside labels. Each additional copy splits one label-vertex into two parts and can increase the number of components by at most one. Every overlap edge in the split model still joins two placements in a single cluster by the shared target. Thus the expanded planted tuple has some $j\le s+1$ clusters, each with at least $B$ outside labels. By the fixed-color bound (5) and its product version the expected sum at fixed $j$ is at most
$$
 O_{B,r}(k^j\rho^{b'})=O_{B,r}(\gamma^j).
$$
After the factor $m^{-s}$ this is $O_{B,r}(\gamma)$ because $\gamma/m=\rho^{B-1}/k\le1$. Summing over the bounded choices gives (14). In particular one need not assume that rare placement events remain approximately independent on conditioning on the selected sample.

## 8. Limits and centering

Since $\gamma\to\infty$, (12)–(14) imply convergence in probability of every conditional cumulant of $(H-\mathbb EH)/\sqrt{K\gamma}$ to its standard normal value. Indeed the first cumulant error has second moment $O_B(\gamma/k)$, the second is (13), and higher ones have expected absolute size $O_{B,r}(\gamma^{1-r/2})$. Conditional moments converge in probability as well by the moment-cumulant identities. Along any subsequence one can take a further subsequence with simultaneous almost-sure moment convergence by a diagonal extraction. This implies weak convergence there: tightness follows from the second moment, higher even moments give uniform integrability at each lower order, and the normal moments determine their law, for example by Taylor approximation of the characteristic function with even-order error bounded in the limit by $(t^2/2)^j/j!$. Monotonicity on a finite grid and continuity of $\Phi$ give uniform convergence of distribution functions. This proves (2) for $H$ by the subsequence criterion.

Since $E/\gamma=\rho/\gamma+\rho\to0$, (4) makes $[(V-\mathbb EV)-(H-\mathbb EH)]/\sqrt{K\gamma}$ tend to zero in $L^2$. Conditional Markov and comparison of distribution functions with shifts $\pm\epsilon$ transfer (2). The mean assertion in (3) follows by conditional Jensen and (12). For the variance assertion, the expectation of the conditional variance of the difference is at most its unconditional variance. Conditional Cauchy–Schwarz followed by ordinary Cauchy–Schwarz makes the cross term $o(\gamma)$ in $L^1$ by (13). This proves (3). The pattern $P$ is measurable from $\mathcal S$; averaging (2) gives the corresponding result since the bounded Kolmogorov distance converges also in $L^1$. Conditional Jensen and total variance transfer (3) to this coarser information. Averaging again yields the unconditional distribution and variance in (1); the mean equivalent is Hierarchy Theorem 2.

For an optional explicit center use *An all-orders sparse expansion for the entropy and prime exponents of sampled permutation patterns* (theorem SHA-256 `459b85ba349a639291557d7f8dc961e34dd0e0f2a8c6896cea2d2bb2a8189eee`), which gives
$$
 \mathbb E V=k\sum_{b=1}^J z_{b,p}\rho^b+O_J(\rho+k\rho^{J+1})
$$
for any fixed $J\ge B$ (here $J$ is the truncation order). In (4) of that expansion the first prime contribution is $z_{B,p}=D$: all lower-cost trees are coprime to $p$, and any proper subset of targets gives only lower-cost active components, by splitting runs as in its §3. Thus all $z_{b,p}=0$ for $b<B$. The finite center through $J$ suffices provided
$$
 m=o\left(k^{2-1/(2J+2-B)}\right),
$$
since $k\rho^{J+1}/\sqrt\gamma=\sqrt k\,\rho^{J+1-B/2}$. If $z_{J+1,p}\ne0$ the same condition is necessary for that center to yield a standard normal law, by the next-order deterministic shift. For instance $v_3(M)$ has first center $42k\rho^2$, variance equivalent $42k\rho^2$ when $m/k^{3/2}\to\infty$, and next center correction $-1536 k\rho^3$. The first center suffices precisely for $m=o(k^{7/4})$ within this supercritical regime.

## 9. Checks and context

Run `python3 -IB verify.py` and compare `replay.txt`. The checker uses literal pattern buckets, examines all hosts through size six, and adds two crafted larger examples. It checks conflict and recombination identities, alternating shortest-path recombination, regular support heredity for small components, direct-root coverage and both sides of graph deletion including absorbed components. For every small selected pattern and specified support of size $a$ it also checks the exact first moment of the number of direct maps with that support:
$$
 \frac{(m)_{\underline a}}{[(k+a)!/k!]^2}
     \prod_{\text{runs in both orders}}\binom{2j}{j},
$$
where $j$ is the run's selected size. Indeed each axis allows the $j$ ordered targets and $j$ moving selected points to interleave in exactly $\binom{2j}{j}$ ways within that fixed-label gap. The checks are finite diagnostics, not the proof of any limit.

[Janson, Nakamura and Zeilberger](https://arxiv.org/abs/1312.3955) and [Even-Zohar](https://arxiv.org/abs/1811.07883) treat pattern counts of prescribed sizes. The present statistic is an arithmetic function of the **sampled** growing pattern's multiplicity. A 2026-12-12 search covered prime valuations and modular pattern statistics, normal approximation for permutation patterns and random occurrence counts. No external priority claim is made. The result does not settle fluctuations conditional on a fixed host, primes tending to infinity, or a simultaneous law across primes.
