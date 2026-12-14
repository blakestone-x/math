# Long alterations with bounded two-order prefix excursion

## 1. Finite obstruction

In a permutation $P$ of $m\ge1$ labels let $U=2^m$. Read a mask $Y$ of labels in position order and standardize to obtain its type $a(Y)$, including empty. A unique mask realizes a type with just one witness; a repeated mask has an alternative $Y'\ne Y$ of the same type. A pivot $(Y,z)$ consists of a repeated mask, a label $z\notin Y$, and uniqueness of $Y\cup\{z\}$.

Write $B_g(Y)$ for the count in the first $g$ positions and $C_h(Y)$ for the count among the smallest $h$ labels, with $0\le g,h\le m$. The excursion of an alternative is
$$
 \Delta(Y,Y')=\max\left\{\max_g |B_g(Y)-B_g(Y')|,
                            \max_h |C_h(Y)-C_h(Y')|\right\}.
$$
Match the two masks in selected position order, equivalently also in selected value order. Their change count is the number of matched pairs with unequal sites.

Let $E_t$ count all pivots for which **some** alternative has change count at most $t$, as in the [bounded-change argument](decorations.md). Let $F_K$ instead count pivots admitting **some** alternative with $\Delta\le K$. For an unordered host pair $e$ let $S_e$ be the union of its closed position and value intervals, and $r_e=|S_e|$. Put
$$
    \mu=\sum_e 2^{-r_e},\qquad
    b=\min_{u\ne v} \big(|\mathrm{pos}(u)-\mathrm{pos}(v)|+|u-v|\big).
$$
Set $b=+\infty$ and $2^{-b/4}=0$ for a singleton.

**Theorem.** For every fixed positive integer $K$, uniformly over finite permutations,
$$
             F_K\le E_{4K+3}+C_K\,2^{-b/4}\mu U                     \tag{1}
$$
for a finite constant $C_K$. In particular this also bounds the number of pivots admitting an alternative with $|Y\triangle Y'|\le2K$, because each prefix discrepancy is bounded by $|Y'\setminus Y|=|Y\triangle Y'|/2$.

The proof of (1) does not invoke any earlier theorem. It controls alternatives that can change arbitrarily many selected indices or even arbitrarily many labels. See the separate examples in §4.

## 2. Choosing a connected witness without increasing excursion

For a pivot counted by $F_K$, choose an alternative $Y'$ with $\Delta\le K$ minimizing the change count among such alternatives. List the changed pairs as $x_i\mapsto y_i$ for $1\le i\le t$. The two lists may share sites. Write $S_i=S_{\{x_i,y_i\}}$.

At any gap in either order all crossing pairs have the same direction. In fact crossing to the right and to the left at the same gap would reverse the order of the two matched sites. The signed count difference at the gap is the sum over pairs of the source-side prefix indicator minus the target-side prefix indicator. Thus its magnitude is exactly the crossing count. A pair crosses a gap after site $q$ precisely when its earlier endpoint is at or before $q$ and its later endpoint is strictly after $q$. This convention also handles a site used as both source and target in different pairs.

Draw an arrow $i\to j$ for $i\ne j$ if $x_j\in S_i$. Replacing just the sources in any out-closed subset of indices by their matched targets gives an order-preserving replacement. Indeed comparisons within the subset are preserved. An outside source at which the comparison fails, including equality with the target, would lie in the closed span and give a prohibited arrow. A source fixed by the full matching is never in a moved span by order preservation. Distinctness is therefore retained. The new mask uses only additions in $Y'\setminus Y$: a target in $Y$ must coincide with a source also being replaced, not with an unreplaced site. In particular it is not necessary to assume that the two lists are disjoint.

At each gap the replacement's signed sum keeps just a subset of the original nonzero terms, all of one sign. Thus every discrepancy weakly decreases. A nonempty replacement changes the mask, since an increasing bijection of a finite ordered set onto itself fixes all its sites. Its change count is exactly the subset size. Taking a sink strongly connected component would contradict minimality unless the entire directed graph is strongly connected. In particular the family of supports $S_i$ is connected by intersections, because an arrow witnesses a shared site.

Three bounds now hold independently of $t$.

1. The pivot label $z$ belongs to some $S_i$. Otherwise it is neither a source nor a target and could be added by the identity to the matching, giving distinct masks of the same enlarged type.
2. In either order at most $K+1$ intervals cover any specified site. At most $K$ cross the gap just before it; of the others containing the site, at most one can start there. Two different intervals starting at the site would require it to be source of one and target of the other, both crossing the immediately following gap in opposite directions. At the last site no interval can start there. Hence the total site load of the supports is at most $2K+2$.
3. Each defining interval of a changed pair contains at most $K+1$ selected sites of $Y$. For clarity, let $j$ be the common selected rank in the order being used. If the source precedes the target, the $Y$ count through the target is at most $j+K$ and that just before the source is $j-1$. If the target precedes the source, the $Y$ count just before the target is at least $j-1-K$ and that through the source is $j$. Consequently $|Y\cap S_i|\le2K+2$.

## 3. A connected cover of one pivot

Put $L=4K+4$. If $t<L$ the pivot is already in $E_{4K+3}$. Otherwise start with one support containing $z$ and grow a connected family of $L$ members by intersections. This is possible by connectivity. Write $W$ for their union and $r,s$ for their minimum and maximum sizes. The site load and selected-count bounds imply
$$
      |W|\ge \max(2r,s)\ge \tfrac32 r+\tfrac14s,\qquad
      |Y\cap W|\le Q:=L(2K+2).                                     \tag{2}
$$
Indeed the total size with multiplicity is at least $Lr$ and each site contributes at most $2K+2$; the displayed linear combination uses weights $3/4$ and $1/4$ on $2r$ and $s$. The same union has $|W|\le Ls$.

For a fixed minimum pair $e$ and maximum size $s\ge r_e$, there are at most
$$
                    2\,(18s^3)^{L-1}(L-1)!\,Ls                      \tag{3}
$$
ordered descriptions of a covering family and a pivot site, sufficient to include every possibility. Start from either orientation of $e$; rearrange the connected family into an order starting there, each later member intersecting an earlier member. For member $j$ choose a site in the earlier union in at most $(j-1)s$ ways. In at least one of the two orders it lies in the new interval, and each endpoint is within $s$ steps in that order. Thus choose the order and the two endpoints in at most $2(2s+1)^2\le18s^2$ ways. Finally choose $z$ from the whole union. These data determine the sets and the root pair; a completion to all the other changed pairs is neither recorded nor needed. Counting superfluous descriptions is harmless.

For the probability union bound retain only descriptions with actual union satisfying $|W|\ge\max(2r_e,s)$ in (2); every genuine cover is retained, though a superfluous description in (3) need not be. For each retained description, the fraction of all masks with at most $Q$ selections in $W$ is bounded by
$$
           2^{-|W|}\sum_{j=0}^Q\binom{|W|}{j}
                    \le C_K'(1+s)^Q\,2^{-3r_e/2-s/4}.
$$
This counts masks, not types. The description already specifies $z$, so each such mask accounts for at most one pivot in it. Multiply by (3), sum over $s\ge r_e$, and use convergence of a polynomial times $2^{-s/4}$. The total fraction charged to $e$ is $O_K(2^{-3r_e/2})$. Since $r_e$ exceeds the larger of the two coordinate distances, $r_e\ge b/2$; summing now gives (1).

## 4. Why the metrics differ

These arbitrary hosts are examples only. They are not claimed to occur on a maximizing path.

**Two replacements and unbounded change count.** For $n\ge4$, take the standardization of the word
$$
              A_1 B_1 A_2 B_2\cdots A_n B_n,\qquad
                       A_i=2i+3,\quad B_i=2i .
$$
The inversion graph, joining pairs in opposite orders, is the path
$B_1,A_1,B_2,A_2,\ldots,B_n,A_n$: the inversions are precisely $A_i,B_i$ and $A_i,B_{i+1}$ where defined. The type of the first $2n-2$ positions has a connected inversion graph. Every occurrence therefore induces a consecutive subpath of that length, of which there are just three. The middle subpath starts in position order with the ascent $A_1,A_2$, not a descent. The first and last subpaths give the same type by translation. Thus the mask has only one alternative and all $2n-2$ selected indices change, although only two labels are replaced.

Both missing labels are pivots. Indeed the host has no consecutive positions carrying consecutive values: between $B_i$ and $A_i$ in value lies $B_{i+1}$ if $i<n$, or $A_{i-1}$ at the end, and $A_i$ lies between $B_i$ and $A_{i+1}$. Two different single deletions could have equal type only if such a consecutive pair occurred: at the earlier deleted position compare the two original adjacent entries. Each value rank drops by at most one upon a single deletion, so equality requires consecutive original ranks.

**Unbounded replacements at excursion two.** Take $2n$ sites $x_i,z_i$ for $1\le i\le n$, $n\ge4$. In position order use
$$
          x_1,\ (x_2,z_1),\ (x_3,z_2),\ldots,(x_n,z_{n-1}),\ z_n.
$$
In increasing value order interchange $x$ and $z$ in this list. Write $X$ for all $x_i$, $Z$ for all $z_i$. Each is increasing. In both orders the prefix counts of $X$ and $Z$ differ by at most two, attaining two. The pair $x_i,z_j$ is comparable in the two orders (increasing) exactly when $|i-j|\ge2$. Thus an increasing $n$-element mask must choose one site per index and cannot switch letters between adjacent indices. Its only possibilities are $X,Z$, differing on every label.

All missing labels pivot $X$. Inserting $z_i$ into $X$ gives the pair of counts before and below the insertion
$$
                (\min(i+1,n),\ \max(i-2,0)).
$$
These pairs are distinct and their first coordinate is larger. Inserting into $Z$ gives the swapped pairs. In any witness of the enlarged type, deleting the inserted position recovers an increasing $n$-mask and the two counts are read from the deleted index and value rank. This forces the original mask and the inserted label, proving uniqueness.
