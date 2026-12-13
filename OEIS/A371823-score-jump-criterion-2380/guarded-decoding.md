# A sparse-pair decoding lemma for occurrence matchings

This is the combinatorial part of the [jump criterion](theorem.md). Here all orders are linear. A mask is a subset of the positions of a host permutation on $m$ positions; there are $U=2^m$ masks. The two orders are position and value. An order isomorphism between two masks is a bijection preserving both orders. It exists exactly when their standardized patterns coincide and is then unique. A partial isomorphism means such a map with its domain and image both subsets of the host. It is **maximal** if no further source-target pair can be added.

Let $H_s$ be the set of endpoints of distinct host pairs whose position distance plus value distance is at most $s$. Fix $A\ge 1$. Assume, up to a finite integer cutoff $K\ge1$, that
$$
                       |H_{2k}|\le A(2k)^5,\qquad 1\le k\le K.       \tag{D1}
$$
No bound for larger scales is required. For $s\le 2K$, rounding up to even gives $|H_s|\le A(s+1)^5$.

**Lemma.** Let $S$ be any fixed set of positions, and let $(X_i,Y_i)$ be a list of mask pairs with no repeated first component and no repeated second component. Write
$$
                       Z_i=(X_i\setminus S)\cup(Y_i\cap S).
$$
Count indices for which some maximal partial isomorphism containing the match from $X_i$ onto $Z_i$ omits exactly $k$ positions per side for an integer $k$ with $k_0\le k\le K$. For positive constants $C,c$ depending at most on $A$, their number is at most
$$
                        C U \sum_{k\ge k_0} \exp(-c k^{1/10}).      \tag{D2}
$$
A missing match never qualifies. The lemma will be used when all counted matches are nonidentity, forcing $k_0$ to grow with the breadth. The scope is not the total number of partial isomorphisms. Different maximal maps may cover some of the same masks.

## 1. A maximal map has a small alphabet for its omissions

Fix sufficiently large $k\le K$, and a qualifying map $\phi$. Write $D,I$ for its domain and image. For either order $j$, number all host sites by $1,\ldots,m$ and write $r_j(x)$ for the index of $x$. In $D$ and $I$ use the compressed indices obtained by subtracting the number of omissions through the given site. Define these compressed counts on all sites, including the omitted ones, so they are nondecreasing along the order. For any matched pair $x\mapsto y$, the compressed counts at $x$ in $D$ and $y$ in $I$ agree in both orders. In particular
$$
                  |r_j(x)-r_j(y)|\le k.                           \tag{D3}
$$
Every nonidentity pair therefore has both endpoints in $H_{2k}$.

Let $V_k$ be the union of all sites in either closed order interval spanned by any pair of total distance at most $2k$. We have $|V_k|=O_A(k^6)$: take the two order neighborhoods of radius $2k$ around each element of $H_{2k}$. Every omission on either side lies in $V_k$. Otherwise, by (D3), a site outside $V_k$ absent on one side must be absent on both. Adding its identity pair preserves both orders: a crossing with any moved site would put it in one of the intervals defining $V_k$. This contradicts maximality.

## 2. Coarse counts determine a single candidate at each source

Set $L=\lfloor k^{1/10}\rfloor$. Impose the following concentration condition for $Z_i$: from each point of $H_{2k}$ in either order and either direction, the next $32L$ sites, excluding that point, contain at least $4L$ members of $Z_i$ whenever the entire interval exists. The number of indices failing this is at most
$$
                          O_A(k^5 e^{-2L})U.                       \tag{D4}
$$
Indeed, at least $16L$ sites of such a deterministic interval lie in $S$ or at least $16L$ lie outside it. Fix $16L$ sites from the larger part. The appropriate mask, $Y_i$ in the first case or $X_i$ in the second, then supplies the count there. Among all masks, fewer than $4L$ selections on those sites cost at most $\exp(-2L)$ by the fair-bit bound ($2(4L)^2/(16L)=2L$). Each marginal has no repeats. This argument does not require the mixed masks $Z_i$ to be distinct or uniformly distributed. Since $I\supseteq Z_i$, the same lower bounds hold for $I$.

For a concentrated map use this code:

1. For $D$ and $I$, separately in each of the two orders, record every $L$-th omission, starting with the $L$-th. These are four lists of $\lfloor k/L\rfloor$ sites from $V_k$.
2. For every target site $y\in H_{64L}$ record its exact preimage or that it is absent. There are at most $2k+2$ options for each by (D3) in the positional order alone.

For sufficiently large $k$ we have $64L\le2k$. The logarithm of the number of codes is bounded by
$$
 O_A\big((k/L)\log(2k)+L^5\log(2k)\big)=o(k),                    \tag{D5}
$$
uniformly in the host size. The second list is essential: close pairs at a smaller scale need not be separated by the coarse count code.

Approximate each compressed count by subtracting just $L$ times the number of recorded omissions through the site. Each approximation is at least the exact count and exceeds it by less than $L$. A source $x$ can only map to a target $y$ satisfying (D3) and having both approximate counts within **strictly less than** $L$ of the corresponding approximate counts of $x$. If $x$ is already an explicitly recorded preimage, keep only the recorded target. Otherwise remove all explicitly coded targets from consideration.

For any code arising from a concentrated map, there is at most one remaining candidate for each source. Indeed two candidates would each belong to $H_{2k}$: for a nonidentity candidate this is (D3), and an identity candidate with a competing target also belongs by that competing pair. In each order their approximate counts differ by less than $2L$, hence their true image counts in this map differ by less than $3L$. If separated by $32L$ or more, the interval after the earlier one in that order would give a difference at least $4L$ by concentration. Their total distance is therefore less than $64L$, making **both** targets explicitly coded, impossible. In this argument true image counts justify the uniqueness property of the code. The list of candidates itself uses only the recorded information, never the masks or the true counts.

## 3. Maximal independent sets cost exponentially little probability

Build the graph on sources with a candidate. Join two sources if their candidates agree or if the two pairs reverse either order. The true domain is independent. It is a **maximal** independent set: any attachable candidate would extend the actual partial isomorphism. It has size $m-k$. Sources without candidates are not graph vertices and still count towards the $k$ omissions.

In any fixed such graph the fraction of all host masks contained in some maximal independent set of size $m-k$ is at most $(3/4)^{k/3}$. Take a maximal matching. If it has at least $k/3$ edges, the mask must avoid selecting both endpoints of every such edge, giving the bound by independence. Otherwise the endpoints form a vertex cover of size less than $2k/3$. Each maximal independent set is determined by its intersection with this cover: every outside vertex with no selected neighbor must be included. Thus a union bound gives at most $2^{2k/3} 2^{-k}\le (3/4)^{k/3}$. This handles isolated vertices as well.

The original mask $X_i$ is contained in the true domain, and the first masks have no repeats. Union over (D5) therefore gives $\exp(-\Omega(k))U$ indices before adding (D4). This proves (D2) by summation, increasing the constant for bounded $k$. $\square$

### Consequence for sparse hosts

For example, if (D1) holds through $K=m$ with fixed $A$ and breadth tends to infinity, then $D(p)/2^m\to1$. For each repeated pattern, cyclically permute its occurrence masks without fixed points to supply $(X_i,Y_i)$; use $S$ equal to the whole host. Every nonidentity match has a maximal extension, and (D3) forces $2k$ at least the breadth. Thus the total number of masks in repeated types is $o(U)$. In particular this conclusion controls masks, not just the number of repeated types.

For the actual greedy rows the polynomial bound will be used only through **arbitrarily large fixed cutoffs**, not through $m$. The preceding example cannot simply be applied to all their repeated types.
