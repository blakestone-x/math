# A localized decoder for connected partial symmetries of a permutation

## 1. Finite statement and the remaining regime

Take a permutation $P$ of $m\ge2$ sites with its two linear orders, position and value. A partial symmetry is a bijection $\phi:D\to I$ of two subsets preserving both orders. It is maximal if no pair can be added while retaining this property. Put
$$
                        k=m-|D|=m-|I| .
$$
We consider maps with at least one moved pair $x\mapsto y$, $x\ne y$. Its span is the union of the two closed order intervals from $x$ to $y$. Call the map connected if the intersection graph of its moved spans is connected. Let $S$ be their union and $s=|S|$. Write $b$ for the minimum sum of position and value distances between distinct sites, and $U=2^m$.

Let $N_{k,s}$ count host masks $Y$ contained in the domain of **some** connected maximal partial symmetry with those parameters. We do not count maps with multiplicity. Use natural logarithms in the code estimates, and set
$$
             \delta=2^{-28},\qquad \xi=2^{-40},\qquad B_*=2^{50}.
$$

**Gate A (unbuffered).** If an integer $B$ satisfies $B_*\le B\le b$, then for all $1\le k\le s\le m$ with $s\le k\exp(\xi B)$,
$$
                         N_{k,s}\le 2m\,U\exp(-k/16).                \tag{1}
$$

**Gate B (buffered).** Put
$$
       H_B=\{x:\text{some other site has total distance }<B
                              \text{ from }x\}.
$$
If $B\ge B_*$ is an integer, $|H_B|\le k/B^2$ and $s\le k\exp(\xi B)$, then
$$
                         N_{k,s}\le 4m\,U\exp(-k/16).                \tag{2}
$$
Here $B$ can exceed the breadth. The parameter can be chosen separately for each pair $k,s$. The deliberately large absolute threshold is for elementary bookkeeping.

The [host corollary](application.md) shows why the remaining regime matters. At positive density, outside a small exceptional set, a large difference of two prefix counts between masks of the same standardized type requires a connected maximal map with $s>k\exp(\xi B)$ and even a polynomial separation $s>k^{1+\rho}$ for an absolute $\rho>0$. Neither finite gate excludes such sparse omissions.

The graph step and sampled counts develop the [sparse-pair decoder in 2380](dependencies.md). Here there is no hypothesis of polynomial sparsity of short pairs at all intermediate scales. The finite argument is included in full.

## 2. Active intervals and a list of possible omission regions

A fixed site lies in no moved span by order preservation. Conversely, in a maximal map every site outside $S$ is fixed. It cannot be the endpoint of a moved pair and if absent on both sides could be added by the identity. Thus both omission sets lie in $S$, in particular $k\le s$. We need a description of a possibly larger **known** region $V$ containing them.

In one order number the sites from one, with gaps $0,\ldots,m$. Write $A(j),C(j)$ for the counts through gap $j$ in $D,I$ respectively. The discrepancy $A-C$ is the signed number of pairs crossing each gap. At a given gap all crossings have the same direction, since opposite directions would reverse a comparison. A pair with endpoints at $u<v$ crosses exactly gaps $u,\ldots,v-1$, regardless of which endpoint is its source.

For each maximal consecutive run of nonzero discrepancy, say gaps $u,\ldots,v-1$, use the site interval $[u,v]$. These intervals are disjoint in a single order: a zero gap always separates successive runs. Each is contained in $S$, since every nonzero gap is crossed by a moved pair and its adjacent sites lie in that span.

Select such an interval if some moved pair has displacement at least $B/2$ in this order across gaps of the run. Each selected interval contains at least $B/2$ omissions on one side. In fact for a pair with source at $x$ and target at $y>x$, its entire crossing run lies within the interval, $A(x)=C(y)$ and $A(u-1)=C(u-1)$. Hence $[u,y]$ has $y-x$ more image omissions than $[u,x]$ has domain omissions. For $y<x$ interchange the sides. The intervals are disjoint **within** each order, so their number is at most $4k/B$ there, by charging the two omission sets separately. Across the two orders we use $8k/B$, allowing the same omissions to be charged in both. Their combined lengths are at most $2s$.

### Gate A: connected blocks

In each order partition the host into consecutive blocks of length
$$
                         h=\lceil Bs/k\rceil ,
$$
with the last block shortened as needed. The blocks carry the name of their order. Retain every block meeting a selected interval in its own order. Their total number is at most
$$
                    2s/h+2(8k/B)\le18k/B.                          \tag{3}
$$
Thicken each retained block by including all sites within $B$ steps of a block site in either order, including the block itself. Each thickened block has size at most $6Bh$, and a site lies in at most $12B$ thickened blocks: there are at most $2(2B+1)$ possible nearby sites and each belongs to two original blocks. The graph of all blocks joined by thickened intersection has maximum degree at most
$$
                          \mathcal D=72B^2h .
$$

Under Gate A every moved pair has displacement at least $B/2$ in some order. The blocks meeting its interval in each such order form a connected family (successive blocks touch after thickening), and the two families, if both used, meet at the endpoints. The shorter interval, if any, is covered by thickening at an endpoint. Thus these associated blocks cover the full span after thickening. The remaining blocks meeting the same selected run attach by consecutiveness. Since the spans are connected, so is the entire retained family. The union $V$ of its thickened blocks contains $S$ and has size at most $216Bs$, using $h\le2Bs/k$ in (3).

Set $R=\lfloor18k/B\rfloor$. A connected family of at most $R$ blocks can be recorded by a root from at most $2m$ choices and a depth-first traversal of a spanning tree, using an ordered list of neighbors at each vertex and padding to length $2R$. The list of visited blocks is recovered; one may choose the first description in fixed orders. Thus it suffices to use at most
$$
                         2m(\mathcal D+2)^{2R}                      \tag{4}
$$
region descriptions.

### Gate B: a known buffer and a forest of blocks

Keep the same selected intervals, block sizes, and retained-block rule. Add the fixed buffer $V_0$ of all sites within $B$ steps in either order of $H_B$. It has size at most $6B|H_B|\le6k/B$. Each span of a pair with both displacements $<B/2$ lies in the buffer. For every other span the associated blocks of the preceding proof still cover it and form a connected family. Hence
$$
                    S\subseteq V=V_0\cup
                       \bigcup_{\rm retained}\text{thickened block},
                \qquad |V|\le 222Bs.                               \tag{5}
$$

Either the retained family is connected or each component contains a block whose thickening meets $V_0$. Indeed each component has an associated span; follow a chain of intersecting spans to another component. Passing between components requires a span with both displacements small, since intersecting spans covered by associated blocks would join those blocks. The first such small span is in $V_0$. An empty retained family is impossible here, since $s\ge k>6k/B$.

At most $12B|V_0|\le72k$ known blocks touch the buffer after thickening. Encode a subset of at most $R$ such roots, one per component, then all component traversals in sorted root order. At most $2R$ symbols suffice, since a tree of $j$ vertices needs $2(j-1)$ traversals and one end marker; reserve another marker for padding. The single connected case may instead use (4). Altogether use at most
$$
           4m(\mathcal D+2)^{2R}
                    \exp\big((18k/B)\ln(4eB)\big)                  \tag{6}
$$
descriptions. Indeed the subset count is at most
$\exp((18k/B)\ln(4eB))$ by $\sum_{j\le a}\binom{n}{j}\le(en/a)^a$ for $0<a\le n$, using $a=18k/B$, $n=72k$. This inequality follows by weighting the binomial series with $(a/n)^j$.

## 3. Decoding the pair candidates

For each of the four omission lists (domain and image in each order), record every $L$-th omitted site, starting at the $L$-th, where
$$
                L=\lfloor\delta B\rfloor,\qquad T=\lfloor B/16\rfloor.
$$
Each record is a subset of the now known $V$ with $\lfloor k/L\rfloor$ elements, read in its specified order. The four lists are therefore decoded unambiguously. In either order let $\widetilde A(j)$ be $j$ minus $L$ times the number of recorded domain omissions through that gap, and similarly $\widetilde C(j)$ on the image side. Then
$$
            0\le\widetilde A(j)-A(j)<L,\qquad
            0\le\widetilde C(j)-C(j)<L.
$$
The approximations need not be monotone. For a site we evaluate a count at the gap immediately after it in the order used. Each true pair satisfies
$$
                       |\widetilde A(x)-\widetilde C(y)|<L          \tag{7}
$$
in both orders. We call pairs passing these tests candidates.

### Low-count blocks

Partition the host afresh in each order into blocks of length $T$, ignoring the last if short. Flag a full block starting just after gap $j$ if
$$
                       \widetilde C(j+T)-\widetilde C(j)\le4L .
$$
Its true image count is at most $5L$, so there are at most $k/(T-5L)\le64k/B$ flagged blocks per order. Define the following candidate regions from the recorded data alone:

* $M_I$ includes all sites $y$ with $|\widetilde C(y)-\widetilde C(j)|\le4L$ in the order of some flagged block starting after $j$.
* $M_D$ includes all sites $x$ with $|\widetilde A(x)-\widetilde C(j)|\le5L$ in that order for such a block.
* **Gate B only:** include all $y\in H_B$ in $M_I$ and include in $M_D$ every $x$ with $|\widetilde A(x)-\widetilde C(y)|\le L$ in position order for some such $y$.

Use precisely the unions specified. In particular, every true preimage of $I\cap M_I$ lies in $M_D$ by (7).

If a source has two candidate targets $y,y'$ outside $M_I$, their total distance is at least $B$ under either gate. In one order they are at least $B/2$ apart. In that order their true image counts differ by less than $3L$ by (7) and the one-sided rounding errors. The site interval strictly after the earlier and through the later contains a full $T$-block, by the separation. Monotonicity of the true counts flags this block and puts both targets within $4L$ of its starting approximate count, a contradiction. This applies to candidate targets even if not in $I$.

### Two small marked subsets

Take $\gamma=2^{-16}$. We have
$$
        |I\cap M_I|,\ |D\cap M_D|\le\gamma k,\qquad
                      |M_I|,\ |M_D|\le2k.                          \tag{8}
$$
Indeed in each order the true image counts on actual image sites are all distinct. Each flagged block therefore accounts for at most $10L+1$ true targets since their true counts are within $5L$ of a specified number. Likewise it accounts for at most $12L+1$ true sources. Gate B adds at most $|H_B|$ true targets and $(4L+1)|H_B|$ true sources. The two bounds follow from $128(13L)k/B+(4L+1)k/B^2\le\gamma k$, then adding at most $k$ omitted sites per side.

Record $J=I\cap M_I$ as a subset of $M_I$ and $F=\phi^{-1}(J)$ as a subset of $M_D$. These subsets are decoded from the two known regions without the true counts. Pair the two recorded subsets by position order. For sources in $F$ use only the prescribed pair; for every other source take its at most one candidate outside $M_I$, if any. Thus the code supplies a list with at most one pair per source, **containing every true pair**. Unattainable codes violating required sizes or uniqueness can be discarded. The code need not identify a unique domain.

## 4. Entropy and the remaining graph

The full code is read in order: choice of region, four subsets of that region, and two subsets in the respective candidate regions. Use fixed orders on finite choices, so each subset is specified exactly by its index with the permitted size constraint. We count the possibilities, not rounded bit lengths.

Strip off the factor $2m$ or $4m$ in (4) or (6). The log of the remaining count, divided by $k$, is at most the sum of
$$
\begin{aligned}
    &\frac{36}{B}\ln(146 B^3s/k)+\frac{18}{B}\ln(4eB),\\
    &\frac4L\ln(222eB Ls/k),\\
    &2\gamma\ln(2e/\gamma).
\end{aligned}                                                       \tag{9}
$$
The first line uses $\mathcal D+2\le146B^3s/k$; the extra root-subset term can be omitted in Gate A. The second line bounds the four sample lists using $|V|\le222Bs$ under both gates; replacing a floor by $k/L$ in the binomial estimate is valid by monotonicity of $u\ln(en/u)$ for $0<u\le n$. The last line follows from (8) and the binomial series bound.

Each line is less than $1/200$. For the first two, substitute $\ln(s/k)\le\xi B$ and $\delta B/2\le L\le B$. The resulting upper bounds are
$$
    36\xi+\frac{36\ln(146 B^3)+18\ln(4eB)}{B},\qquad
    \frac{8\xi}{\delta}+\frac{8\ln(222eB^2)}{\delta B}.
$$
Both decrease for $B\ge2^{50}$; at that endpoint use $\ln B<35$, $\ln(146)<6$, $\ln(4e)<3$, $\ln(222e)<7$ and $8\xi/\delta=1/512$. The last line of (9) is bounded by $40\gamma$. Hence the number of codes is at most $2m\exp(k/40)$ or $4m\exp(k/40)$ respectively.

Fix one code. Form a graph on sources having a candidate output of the decoder. Join two vertices if the candidates agree or if their pairs reverse either order. The true domain is an independent set of size $m-k$, maximal since an attachable candidate would extend the map. Missing graph vertices count among the omitted sites. We bound the fraction of all host masks contained in **some** such maximal independent set, to allow all map multiplicities.

Take a maximal matching. If it has at least $k/3$ edges, a fair mask must avoid selecting both vertices on each, of probability at most $(3/4)^{k/3}$. Otherwise the endpoints form a vertex cover of size less than $2k/3$. Each maximal independent set is determined by its intersection with that cover: outside it all vertices with no selected neighbor must be present. The union bound over intersections gives at most $2^{2k/3}2^{-k}\le(3/4)^{k/3}$. This argument, as in 2380, does not assume independence of different codes.

Finally $(\ln(4/3))/3-1/40>1/16$ (use $\ln(1+1/3)\ge1/3-1/18$). Union over the codes gives (1) and (2).
