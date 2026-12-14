# One extra site at odd cylindrical breadth: rigidity by overlapping windows

For a circular word on $0,\ldots,m-1$ let $p_i\in\mathbb Z_m$ be the position of label $i$. All positions are distinct. Put $\|z\|_m=\min_{a\equiv z\bmod m}|a|$. The **cylindrical breadth** is
$$
    \min_{0\le i<j<m}\big(j-i+\|p_j-p_i\|_m\big).
$$
Only positions wrap. We count words modulo rotation by fixing $p_0=0$, keeping both orientations.

**Theorem (2783).** Let $r=2t+1$ with $t\ge2$, let $N=(r^2+1)/2=2t(t+1)+1$ and put $m=N+1$. Every word of cylindrical breadth at least $r$ on $m$ sites has its maximum $N$ next to label $0$. Deleting that maximum and closing the gap preserves breadth at least $r$. More precisely, the normalized possibilities are exactly the four words obtained as follows:
* Take the $N$-site word $x_i=\pm ri\bmod N$ with one fixed sign.
* Insert $N$ in either of the two gaps next to $0$.

The size $N$ is the minimum from [2769][min]. The issue here is the **necessity** of these insertions, not the minimum constructions. The argument at $m=N+1$ uses no classification for the even case. In particular one cannot simply follow a persistent overlong gap: as the window slides the defect can leave one gap and appear at another. Instead we compare two windows at distance $t$ and account for all the labels between their common sites. The result is specific to one extra site. The small odd threshold $r=3$ is excluded: for example $p=(0,2,4,1,5,3)$ has breadth three but deleting $5$ leaves $p'=(0,2,3,1,4)$ of breadth two.

## 1. Two types of local constant strides

Take any window of $r$ consecutive labels. After subtracting its first label, two successive labels $u,v$ in circular **position order** have directed gap at least $r-|u-v|$. The sum of the absolute label differences around the circle is at most
$$
 \sum_{j=1}^{r-1}2\min(j,r-j)=2t(t+1).
$$
Indeed each term bounds the number of crossings of that prefix cut. Each crossing count is even. The sum of the lower bounds for the gaps is therefore at least $N$ and would be at least $N+2>m$ if any cut bound failed to be tight. Thus:

1. Every gap attains the bound except one, which has exactly one extra unit.
2. Two members of $0,\ldots,t-1$ are never adjacent, nor are two of $t+1,\ldots,2t$. These follow from the two central cut bounds.

Call the unit excess the *defect*. A stride system on a window will mean one of the following, for all indices with both endpoints in the window and one common sign $s=\pm1$:
$$
 \begin{array}{ll}
 A: & p_{i+t}-p_i=s(t+1),\\
 B: & p_{i+t+1}-p_i=-st
 \end{array}                                                     \tag{1}
$$
in $\mathbb Z_m$.

**Local lemma.** Every window of $r$ consecutive labels satisfies one of (1).

First prove this for a window admitting $t$ further labels to its right. Subtract its first label, so the available labels include $0,\ldots,3t$. Write $W_k$ for the window $k,\ldots,k+2t$ for $0\le k\le t$. The common labels $y_i=t+i$, $0\le i\le t$, divide the position circle into $t+1$ arcs between consecutive common labels. We refer to these arcs as edges of the common cycle, using the indices $i$ as its vertices. They are fixed in all $W_k$.

Inside each edge there is at most one old label $L\in\{0,\ldots,t-1\}$ in $W_0$, by the second observation above. Hence exactly one edge $e$ omits an old label; it touches vertex 0, since otherwise two high labels would be adjacent. Similarly there is at most one new label $r+J$, $0\le J<t$, inside each edge in $W_t$; precisely one edge $f$ omits it, and $f$ touches vertex $t$. We may reflect positions so the edge $e$ goes **from** 0. In this orientation we will prove (1) with $s=1$.

### Matching the two sets of labels

For each common edge with endpoints $a<b$ let $D$ be the length of that arc, in position steps, regardless of which endpoint comes first. Let $\delta,\delta'$ denote the defects on the arc in $W_0,W_t$ respectively. Each is 0 or 1 and each sums to 1 over the edges. Counting the gaps along the arc in the two windows gives
$$
\begin{aligned}
 D&=\begin{cases}
  2t+2-a-b+2L+\delta &\text{if old present},\\
  r-b+a+\delta &\text{otherwise},
 \end{cases}\\
 D&=\begin{cases}
  2t+a+b-2J+\delta' &\text{if new present},\\
  r-b+a+\delta' &\text{otherwise}.
 \end{cases}                                                     \tag{2}
\end{aligned}
$$

If both are present, parity gives $\delta=\delta'$ and $L+J=a+b-1$. The direct endpoint requirement $D\ge r-b+a$ gives $L\ge a-1$, with equality only if $\delta=1$. For the other end of the range, measure from $y_a$ along this arc toward $y_b$. The distances to the old and new labels are
$$
 t+1-a+L+\epsilon,\qquad t+a-J+\epsilon',                       \tag{3}
$$
where $0\le\epsilon\le\delta$ and $0\le\epsilon'\le\delta'$. The first minus the second is $b-a+\epsilon-\epsilon'\ge0$. These are distinct sites. Their positional separation must be at least $L-J$ since their label difference is $r+J-L$. Thus $2L-a-b+1\le b-a+\epsilon-\epsilon'$, giving $L\le b$, and $L=b$ requires $\epsilon=1,\epsilon'=0$.

There is no case $a<L<b-1$. Indeed then $L,J\ge a+1$. In $W_{a+1}$ the old label remains, the new one is not yet present, and $y_a$ and $L$ would be adjacent low labels. We conclude that on doubly occupied edges
$$
 \{L,J\}=\{a,b-1\}\quad\text{or}\quad \{a-1,b\},                 \tag{4}
$$
as multisets. The second choice requires the defect in both windows, so can occur on at most one edge. It also requires $0<a<b<t$.

### The two omissions

If $e=f$, it goes from $0$ to $t$. If they differ, write $e:0\to b$ and $f=\{a,t\}$ for now without assuming the order of $a,b$. By (2),
$$
 2J_e=2b-1+\delta'_e-\delta_e,\qquad
 2L_f=2a-1+\delta'_f-\delta_f .
$$
Both edges change defect bits. In fact
$$
 \delta_f=\delta'_e=1,\quad \delta_e=\delta'_f=0,\qquad
              L_f=a-1,\quad J_e=b.                             \tag{5}
$$
To see this, if $b<t$, the largest label $2t$ in $W_0$ has two old neighbors $u,v<t$. The two gaps through it total $2+u+v$ plus any defect, whereas they need at least $r-|u-v|$. Since $2\max(u,v)\le2t-2$, the defect must be incident to $2t$. This excludes $e$, so the defect is on $f$. If $a>0$, the reversed-label argument at the least label in $W_t$ instead excludes $f$ for $\delta'$. At least one argument applies since distinct edges cannot both join 0 and $t$. Either one forces (5), which in turn implies $a>0$, $b<t$. In particular the $W_0$ defect is on the part of $f$ incident to $y_t$.

### Counting upward neighbors

Let $u_i$ count the two cycle neighbors of vertex $i$ that exceed $i$, so $u_0=2$, $u_t=0$. As a baseline assign to each edge $\{i,j\}$ with $i<j$ the multiset $\{i,j-1\}$. The multiplicity of $k\in[0,t-1]$ in all baseline assignments is
$$
                         2+u_k-u_{k+1}.                         \tag{6}
$$
The actual old and new assignments together have multiplicity two everywhere.

With a shared omission, the baseline loses one 0 and one $t-1$ on $e=f$. If all doubly occupied edges use the first alternative in (4), that is all. If an edge $\{a,b\}$ uses the second, also replace $a,b-1$ by $a-1,b$. With distinct omissions, (5) makes **exactly the same multiset change**: instead of $0,b-1$ and $a,t-1$ we have just $b$ and $a-1$.

Thus in the first case all interior vertices have $u_i=1$. In the cases with the extra replacement, summing (6) up to $i-1$ gives
$$
     u_i=1+\mathbf 1_{i=a}-\mathbf 1_{i=b}\qquad(0<i<t).
$$
This determines the ascents in our oriented cycle:

* With a shared omission it starts $0\to t$ and descends to 0, except that if the replacement occurred it makes one additional ascent $a\to b$. Indeed $a$ is then the only interior local minimum, $b$ the only interior local maximum, and these two are joined. Starting down from $t$, one cannot meet the local maximum first or return to 0 before visiting all vertices.
* With distinct omissions the only ascents are $0\to b$ and $a\to t$. When $a=b$ this follows from $u_a=1$ and the two specified edges. Otherwise $b$ is a local maximum, so the cycle descends from it to the local minimum $a$ before taking its edge to $t$, and descends thereafter to 0.

### Reading off the strides

In the shared case without an extra replacement the descending edges are consecutive steps $i\to i-1$, each with $L=i-1$. The gaps $y_i\to L$ have lower bound $t$, and $L\to y_{i-1}$ and $y_0\to y_t$ have lower bound $t+1$. Only one has a defect. Thus all the gaps in at least one family attain their bounds, which is (1).

With distinct omissions or with a shared omission and $L=a-1$ on the extra ascent, every edge starting at $i>0$ has its old label $L=i-1$. Indeed this holds for $a\to t$ or $a\to b$ by assumption or (5); for a descent to $j<i$ the options $j,i-1$ are both at most $i-1$. Since all old labels occur, equality is forced by summing. Hence $y_i\to L$ has length $t$ unless it carries a defect. With distinct omissions the defect is at the other end of $f$ by (5). On a shared-omission extra ascent $a\to b$, if the defect were on $y_a\to L$, then the path from $L=a-1$ through $y_b$ to old label $b-1$ would have length
$$
                t-(b-a)+t<r-(b-a),
$$
a violation. This proves system $B$.

Finally suppose the shared-omission extra ascent $a\to b$ has $L=b$. Every edge ending at $j<t$ has old label $j$, since this is true on the ascent, the options on every descent to $j$ are at least $j$, and sums agree. By (3) the defect was on $y_a\to L$. All $L\to y_j$ gaps and the $y_0\to y_t$ gap have length $t+1$. This is system $A$.

This completes the local argument with $t$ further labels available. For windows with $t$ earlier labels, reverse the label order to apply it, changing only the sign of the strides. These two ranges cover all windows, since $N\ge4t$. This proves the lemma.

## 2. There must be a change of system

Choose one system for each window. Two successive windows with the same type $A$ or $B$ also have the same sign: they share at least one stride of that type, including when $t=2$. If every type were the same, after reflection the entire permutation would satisfy
$$
             p_{i+d}=p_i+s_0
 \quad\text{with}\quad (d,s_0)=(t,t+1)\text{ or }(t+1,-t)
$$
whenever $i+d\le N$.

Write $h=|s_0|$, so $m=2dh+2$. These $d$ label chains start at $i=0,\ldots,d-1$, and their lengths are $2h+\mathbf 1_{i<2}$. They partition the position circle into runs along the orbits of addition by $s_0$. If $d$ is odd, $h$ is even and there are two orbits of size $dh+1$. One must accommodate at least $(d+1)/2$ chains, requiring at least $(d+1)h>dh+1$ positions. If $d$ is even, there is one orbit. The chain $j$ after chain $i$ in that orbit satisfies
$$
          p_j-p_i=(2h+\mathbf 1_{i<2})s_0\pmod m.
$$
This successor map must be a single cycle.

* For $A$ the displacement is $2t$ when $i\ge2$, and $3t+1$ when $i<2$. In the first case compare $j$ with $i+t$: the position distance is $t-1$, so breadth requires $j\le i-2$. In the second case compare $j$ with $i+2t$: the same distance requires $j\le i+t-2$.
* For $B$ the displacement is $2t+2$ when $i\ge2$, and $t+2$ when $i<2$. In the first case compare $j+t+1$ with $i$: the position distance $t+2$ requires $j\ge i-2$. In the second case compare $j$ with $i$ directly: $|j-i|\ge t-1$ forces $j\ge i+t-1$, since here $d=t+1$ is even and $t\ge3$.

Thus in either case the permutation of successors is bounded coordinatewise on one side by the permutation $i\mapsto(i-2)\bmod d$ in ordinary representatives $0,\ldots,d-1$. Equality follows by summing. But the latter permutation is not a single cycle for even $d$, a contradiction.

## 3. A change forces all consecutive increments

Call a window regular if, up to a common reflection, all increments $d_i=p_{i+1}-p_i$ in it belong to $\{-r,-r-1\}$ modulo $m$. Consider a change from $A$ on labels $0,\ldots,2t$ to $B$ on $1,\ldots,2t+1$, after a local shift of labels. Reflect so the first sign is positive. Then for $1\le i\le t-1$,
$$
         d_i=p_{i+t+1}-p_i-(t+1)\in\{-r,-1\}.
$$
The second value violates breadth. Hence all these increments are $-r$, with the positive sign in $B$. Summing to $p_t-p_0=t+1$ gives $d_0=t+1+(t-1)r=-r-1\bmod m$. The $A$ strides repeat $d_0,\ldots,d_{t-1}$ at indices $t,\ldots,2t-1$, and $d_{2t}=-t-(t+1)=-r$. Both windows are regular. The reverse change follows by reversing labels.

Across two adjacent windows of the same type the entering increment is a repeat of an earlier one in the overlap, by subtracting two strides in the second window. Likewise the departing increment repeats one in the overlap by the first window. Thus regularity propagates in both directions. Since some change occurs, all windows are regular, with consistent orientation since the two reflected increment sets are disjoint ($m>2r+2$). We may assume
$$
 d_i=-r-\epsilon_i\pmod m,\qquad
 \epsilon_i\in\{0,1\}\quad(0\le i<N),\qquad p_0=0.
$$

## 4. Compression is exact

In any $t$ consecutive steps there is at most one $\epsilon=1$: the net displacement is $t+2-\sum\epsilon$ modulo $m$ and must have norm at least $t+1$. In any $t+1$ consecutive steps there is at least one: without it the displacement would be $-(t-1)$. Thus on **every** interval of $q$ steps the number of ones is between $\lfloor q/(t+1)\rfloor$ and $\lceil q/t\rceil$, by dividing into blocks.

Let $E_i=\sum_{j<i}\epsilon_j$. Then $2t\le E_N\le2t+3$ and $p_N=r-E_N\bmod m$. The value $E_N=2t+1$ repeats $p_0$. At $2t+3$ the ones are at least $t$ apart in a span of $N-1=(2t+2)t$, hence at $0,t,\ldots,N-1$ with exact spacing $t$. Every $t$-step stride is then $t+1$, which §2 ruled out. This leaves
$$
       (E_N,p_N)=(2t,1)\quad\text{or}\quad(2t+2,N).
$$

For $0<i<N$ put
$$
 w_i=\lceil ri/N\rceil,\qquad x_i=Nw_i-ri,\qquad
 \Delta_i=w_i-E_i,\qquad p_i=x_i+\Delta_i\bmod m .
$$
Here the $x_i$ permute $1,\ldots,N-1$ since $r^2=2N-1$. For each old label the following displacements are small:

* If $E_N=2t$, the prefix and suffix bounds give
$$
 \lfloor i/(t+1)\rfloor\le E_i\le
 2t-\lfloor(N-i)/(t+1)\rfloor=\lceil(i-1)/(t+1)\rceil .
$$
Since $0<ri/N-i/(t+1)=ti/(N(t+1))<1$, we get $0\le\Delta_i\le2$.
* If $E_N=2t+2$, then
$$
 \lfloor(i-1)/t\rfloor=2t+2-\lceil(N-i)/t\rceil
                       \le E_i\le\lceil i/t\rceil.
$$
We have $w_i\le\lceil i/t\rceil$ and $i-tw_i<i(t+1)/N<t+1$, so $-1\le\Delta_i\le1$.

In the first case the largest possible unwrapped position is $N+1$, which would repeat 0, and position 1 is taken by the maximum. In the second case the range is $[0,N]$ with the endpoints already taken. Thus $x_i+\Delta_i$ gives the physical representative without any further wrap. Delete $N$ and close the gap. The old nonzero positions now form a permutation of $1,\ldots,N-1$ differing from the baseline $x_i$ by at most one: the displacement is $\Delta_i-1$ in the first case and $\Delta_i$ in the second.

Any nonidentity permutation moving positions by at most one has an adjacent swap, by examining its smallest moved position. This would give $x_j=x_i+1$ with $\Delta_i-\Delta_j=2$. As $r^2=-1\bmod N$ we obtain $j-i=r\bmod N$.

* If $j-i=r$, then $w_j-w_i=(r^2+1)/N=2$, so $E_j-E_i=4>\lceil r/t\rceil$.
* If $i-j=N-r=2t^2$, then $w_i-w_j=r-2$, so $E_i-E_j=2t-3<\lfloor 2t^2/(t+1)\rfloor$.

Both contradict the interval bounds. Hence the compressed baseline is exact.

## 5. Converse and scope

The baseline $x_i=-ri\bmod N$, including $x_0=0$, and its reflection have toroidal breadth at least $r$ by [2769, formula (1)][min]. Placing the new maximum in either gap next to 0 does not shorten any old positional distance. Its positional distance to each $i\ne0,N$ is at least the old distance from 0 to $i$: the two arcs inherit the old arc lengths, one with an extra step. Its label difference $N-i$ is at least the old cyclic label distance from 0 to $i$. For $i=0$ the label difference alone suffices. Thus all four words work, and they are distinct by the sign of the recovered parent and the side of the insertion.

Equivalently, in the ordinary permutation interpretation, these are the four rotation-normalized circular words at this length for which every cut is individually $(r-2)$-prolific: minimize the ordinary positional distance over cuts and use [Bevan–Homberger–Tenner, Theorem 2.25][bht]. No distinctness across different cuts is required. There is no conclusion about a greedy optimizer, longer words or external review. The [finite diagnostics](verify.py) are not premises of the proof.

[min]: https://github.com/blakestone-x/math/blob/aee1735e7527683880680b994fc853d54c4f5fc8/A371823/minimum-cylindrical-breadth-and-insertions-2769/theorem.md
[bht]: https://arxiv.org/pdf/1608.06931v3#page=11
