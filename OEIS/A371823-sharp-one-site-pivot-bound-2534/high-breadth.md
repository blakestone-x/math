# One exceptional type in a host with almost all masks unique

Use the notation and the one-cut construction of [theorem.md](theorem.md). Here the comparison is between one type and the entire host. No assumption of a greedy trajectory is made.

For a permutation of length $m$ put $U=2^m$, $d=|\{a:\mathcal F_a\ne\varnothing\}|/U$ (including the empty type), and
$$
             W_p=\sum_{a:\mathcal F_a\ne\varnothing}p(a),
             \qquad W_v=\sum_{a:\mathcal F_a\ne\varnothing}v(a).
$$
Its breadth $b$ is the minimum of $|x-x'|+|y-y'|$ over distinct sites, in the **linear** position and value orders. For a fixed repeated type $a$, write $D_Y^+$ for the number of omitted sites whose separate addition to $Y\in\mathcal F_a$ yields a unique mask. Write $P_Y,Q_Y$ for the sets of first and second slot ranks, respectively, among these additions.

## The extension

For every integer $h\ge0$ let $L_h=136\cdot2^h-6h-30$ as in the main proof. For every multiple $t$ of three with $t\ge6$ and $6t-1>2h+10$, there is a host of length $m=L_ht^2+1$ with
$$
 \begin{aligned}
 b&=t+1,\qquad E=6L_h t(1+t/3)2^{-t/3},\\
 d&\ge1-E,\qquad (W_p+W_v)/U\le 2(m+1)E.                         \tag{7}
 \end{aligned}
$$
Some one repeated type $a$ and one site $z$ in this host satisfy
$$
                N_z(a)\ge4^h,\qquad
                p(a)+v(a)\le2000\,t^2(h+1)2^h.                   \tag{8}
$$
Small-parameter error estimates in (7) can of course be vacuous.

In particular, for all $h\ge4$ and all such multiples $h^2\le t\le2h^2$, the estimates are uniform, $h=\Theta(\ln m)$ and $b=\Theta((\ln m)^2)$. Both $1-d$ and $(W_p+W_v)/U$ are $o(m^{-A})$ for every fixed $A>0$, since $E\le\exp(-(\ln2)h^2/3+O(h+\ln h))$. Still $N_z(a)=\Omega(m^2/(\ln m)^8)$ and $p(a)+v(a)=O(m\ln m)$. In particular
$$
 \frac{\displaystyle\sum_{Y\in\mathcal F_a}\sqrt{D_Y^+}}{p(a)+v(a)}
 \ \ge\ \frac{4^h}{2000\,t^2(h+1)2^h}
 \ =\ \Omega\!\left(\frac m{(\ln m)^9}\right).                    \tag{9}
$$
Indeed each of the $4^h$ different bases contributes at least one **inside the sum of square roots**. Each of $\sum_Y|P_Y|$ and $\sum_Y|Q_Y|$ also dominates $4^h$ on this fiber. The same lower bound on the ratio therefore holds with either of those numerators, even retaining the larger combined denominator rather than a single marginal cost. This rules out a universal constant bound by the combined rank cost even with these global host conditions. It says nothing negative about an upper bound summed over all types.

## A robust grid block

Use the tilted grid of Coleman and Albert–Coleman–Flynn–Leader, with the coordinates
$$
        x=(i-1)t+j,\qquad y=(j-1)t+t+1-i,\qquad 1\le i,j\le t.
$$
Call this permutation $G_t$. See the [source note](reproduction.md) for the grid and the use of descents. In every row require a selected site in each of the three consecutive thirds of the columns, and in every column a selected site in each third of the rows. Call this the one-site condition. The two-site condition requires at least two in each such group. The latter implies the former even after any one deletion.

**Decoding.** A mask satisfying the one-site condition has exactly $t-1$ descents, since each row increases and the row transitions descend. In the inverse pattern it has exactly $t-1$ ascents, since positions decrease within each column in value order and column transitions ascend. Any other mask realizing the same pattern must therefore meet all rows and columns: the within-row and within-column comparisons allow at most one such transition per boundary between occupied rows and between occupied columns, respectively. The descents and inverse ascents locate the same boundaries in both masks, fixing the row and column of each entry and therefore the whole mask. No condition on the competitor is needed.

**Simplicity.** The selected pattern under the one-site condition is simple. A nonsingleton interval cannot lie in just one row. Indeed, take two of its selected sites in columns $j<j'$. If the row is after the first third, a selected first-third row site in column $j$ lies strictly between their values. Otherwise use a last-third row site in column $j'$. Either is outside the row, a contradiction.

If the interval spans two or more rows, it contains the last selected site of a row and the first of the next, hence sites in both outer column thirds. It must therefore contain all selected sites in the middle column third, so it meets every row. By position it then contains all selected sites in every middle-third row, so it meets every column. Since it spans all rows and columns, any missed selected site must lie both in the first or last row and in the first or last column. But if selected, $(1,1)$ and $(t,t)$ are forced by the value span, using interior-row witnesses in their columns; $(1,t)$ and $(t,1)$ are forced by the position span, using interior-column witnesses in their rows. Thus no proper nonsingleton interval exists.

## Construction and proof

Inflate **every site except $z$** of $P_h$ in the main proof by $G_t$, leaving $z$ a singleton. Call these $L_h$ size-$t^2$ blocks ordinary tiles. Use as $a$ the inflation of every entry of $a_h$ by $G_t$.

**Localization.** Any pattern selected in $G_t$ under the two-site condition is simple of size at least $6t$, and stays simple after one deletion. It cannot occur in the uninflated $P_h$: if a copy used $z$, erase the corresponding entry, otherwise keep the copy intact. This would give a simple pattern of size at least $6t-1>2h+10$ in $Q_h$, whose largest simple subpattern has size at most $2h+10$ by the separator and (3). By simplicity, a copy in the inflated host spanning several of its blocks (including the singleton) would use only one site per occupied block, giving exactly the excluded occurrence in $P_h$. So every such copy lies in a single ordinary tile.

**Exceptional fiber.** A full $G_t$ satisfies the two-site condition. Each copy of $a$ therefore uses full ordinary tiles only, and projects bijectively to a copy of $a_h$. In particular it avoids $z$ and fills all separator tiles. The $4^h$ choices in (5) still give private pairs at $z$: the ranks are simply multiplied by $t^2$. In any competitor to an enlarged occurrence, erase the designated insertion as before. Only $z$ can be before and above the filled separator. Thus the enlarged occurrence is unique among all masks.

Write $J=t^2$, $n=n_h$, $C=2h+10$. In either order, at offset $j=0,\ldots,J-1$ within an ordinary tile, the prefix count equals $J$ times the old count just before that site of $Q_h$, plus $j$ times its membership bit. Thus the new excess is at most twice the old excess plus one. Classifying gaps by the site **after** them, this accounts for all but the gap before $z$ and the final zero-excess gap. The former has excess at most $2n+C$, since the counts there are multiples of $J$. By (4) the combined cost is at most
$$
        4J(p_h+v_h)+2JL_h+2(2n+C)
                      \le 2000\,J(h+1)2^h.
$$
This proves (8).

**Global estimate.** A fair mask (independent selection with probability $1/2$) satisfies the two-site condition in every ordinary tile except with probability at most $E$ by a union bound on $6tL_h$ groups of size $t/3$. We claim that every such good mask is unique, with either status of the singleton.

In any occurrence of its type, each selected ordinary-tile subpattern must be realized inside a single ordinary tile by localization. Two of these subpatterns cannot land in the same tile: each has $t-1$ descents, whereas every subsequence within one tile has at most $t-1$. Thus the $L_h$ subpatterns map bijectively to the $L_h$ ordinary tiles, necessarily in position order. The decoding argument fixes all corresponding selected sites. If $z$ was selected, its counterpart has to lie before and above every selected separator site. No left tile has high enough values; no right tile is early enough. Within the separator only its first tile could be early enough, but that tile has rank two in $\Gamma$ and a higher separator tile is occupied. Thus only $z$ is possible, even when the competitor was not assumed good. If $z$ was absent there is no extra entry. This proves the claim.

At least $(1-E)U$ masks are unique, proving the density bound. At most $EU$ masks belong to repeated types. Each type has combined cost at most $2(m+1)(|\mathcal F_a|-1)$, which proves the weighted estimate in (7).

**Breadth.** Within a tile, coordinate increments from a grid difference $(u,v)$ are $tu+v,tv-u$. The distance is $t+1$ when $|u|+|v|=1$ and at least $(t-1)(|u|+|v|)\ge t+1$ otherwise for distinct sites. For a tile site the sum of its two inclusive distances to the nearer boundaries in the respective orders is
$$
          \min(x,J+1-x)+\min(y,J+1-y)\ge t+1.
$$
Indeed if the first minimum is less than $t$, then either $i=1,j<t$ or $i=t,j>1$, both giving second minimum at least $t$. The corresponding sum at a singleton is two. Between blocks the total distance is at least the sum of these two boundary contributions minus two, one correction per order, since their intervals are disjoint in each order. Thus it is at least $t+1$, with equality attained inside a tile. This completes (7) and the proof.
