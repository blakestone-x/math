# At most three contributors: the full insertion-and-cut deletion histogram

**Theorem.** Fix integers $k\ge1$, $m\ge2k+1$. An oriented circle carries $1,\ldots,m$ in some order, of circular Manhattan breadth at least $k+2$:
$$
               d(x,y)+|x-y|\ge k+2\qquad(x\ne y),
$$
where $d$ is shortest cyclic position distance. Insert $N=m+1$ into one of the $m$ old gaps $g$, and take one of the $N$ new cuts to read a linear child $Q$. Let $L_k(Q)$ be $\binom Nk$ minus the number of different standardized patterns obtained by deleting $k$ entries. Count all $mN$ indexed children, not just maximizers.

Only the cyclic positions of $v_i=m-i$, $0\le i<k$, are needed for the full histogram. At each gap, at most **three** old values can contribute over all cuts together, at most **two** on either side. There are at most **four** possible losses for that gap. All three bounds are sharp.

## Per-child reduction

For each $i<k$ let $h_i$ be the shorter edge count from the inserted $N$ to $v_i$ in the child circle. Call $i$ eligible at $g$ if $h_i\le k-i$, and write $E_g$ for these indices. Eligibility specifies a unique side (the initial direction along the short arc) since $2k<N$. Let $A_i$ be the edge set of that short arc,
$$
                   w_i=\binom{m-i-h_i}{k-i-h_i}.
$$
A cut breaks one edge $e$ of the child circle. Then
$$
                L_k(Q)=\sum_{i\in E_g}w_i[e\notin A_i].                 \tag{1}
$$

Indeed apply the [per-child insertion-and-deletion criterion][base] at the stated breadth: the linear separation is $h_i$ on the cuts outside $A_i$ and $N-h_i>k$ on cuts inside it; a noneligible value never contributes. To recall the criterion, removing $N$ yields a linear ordering of the old circle with breadth at least $k+2$. By [Bevan–Homberger–Tenner, Theorem 2.25][bht], its $k$ and $(k-1)$ deletion layers are each injective (trivially for zero deletions). Thus occurrences retaining $N$ are injective after stripping their maximum, and occurrences omitting $N$ are themselves injective. A coincidence costs one and forces identical old subsets after stripping both maxima. For the occurrence omitting $N$ with maximum $v_i$, this requires deleting the $i$ larger old values and the old entries strictly between $v_i$ and $N$, so the two maxima occupy the same slot. If the linear separation is $h$, any intervening larger value $v_j$ satisfies $k+2\le h-1+i-j$, so the two mandatory sets overlap in at most $(i+h-k-2)_+$ elements, with $r_+=\max(r,0)$. Thus their union has at least $k$ elements for $i+h>k$, and exactly $i+h-1$ otherwise. Choosing the remaining deletions from old values other than $v_i$ gives (1).

## The three-contributor bound

On the same side, $i<j$ forces $h_i>h_j$. Otherwise
$$
  k+2-j+i\le d(v_i,v_j)\le h_j-h_i\le k-j-1
$$
is impossible. Consequently
$$
                 h_i-h_j\ge k+2-j+i,\qquad h_j\le j-2i-2.             \tag{2}
$$
Three indices $i<j<l$ on one side would give $h_i-h_l\ge2k+4-l+i>k-1$, impossible. If there were two on each side, write the pairs $i<j$, $p<q$, exchanging sides so $j<q$. In the **old** circle the walk between the two inner sites through $g$ has length $h_j+h_q-1$: suppressing $N$ shortens it by one. Thus
$$
      d(v_j,v_q)\le h_j+h_q-1
         \le j-2i-2+k-q-1 < k+2-q+j,
$$
again impossible. This proves the bound, including all circle wraps.

For a triple consisting of $i<j$ on one side and $l$ on the other, the same upper bound with $q=l$ forces $l<j$. Hence
$$
 k+2-j+l\le h_j+h_l-1\le j-2i-2+k-l-1,
 \qquad j\ge i+l+3.
$$
In particular a triple needs $j\ge4$ and $k\ge5$.

## Exact counting polynomials

For any $S\subseteq E_g$ let $U_g(S)$ be the sum of the largest $h_i$ on each of the two sides in $S$, with empty maximum zero. The arcs on a side nest and opposite sides are disjoint. Expanding $z^{L_k(Q)}$ via (1) gives
$$
  \sum_Q z^{L_k(Q)}
   = mN+\sum_{g}\sum_{\substack{\varnothing\ne S\subseteq E_g\\|S|\le3}}
         (N-U_g(S))\prod_{i\in S}(z^{w_i}-1).                       \tag{3}
$$
Precisely $N-U_g(S)$ cuts miss every selected arc. Coefficients of (3) are the indexed histogram; division by $mN$ gives the probability generating function. This is a single-, pair- and triple-intersection formula for **all** deletion orders, not a prediction for an optimizing child. All moments follow, for example by applying $(z\,d/dz)^r$ and evaluating at one. The analogous count of gaps good at **every** cut is $m-\#\{g:E_g\ne\varnothing\}$ since each eligible arc is avoided by some cut.

There is also a direct nonnegative form. Put $W=\sum_{i\in E_g}w_i$ for one gap. On either side order the eligible indices as $i_1,\ldots,i_b$ by increasing edge count $0< h_{i_1}<\cdots<h_{i_b}$, adjoining a dummy edge count $h_{i_0}=0$. The contributions of that gap are:

* $N-U_g(E_g)$ copies of $W$;
* on each side, for each $1\le t\le b$, $h_{i_t}-h_{i_{t-1}}$ copies of $W-\sum_{j=t}^b w_{i_j}$.

The latter cuts are at edge ranks $h_{i_{t-1}}+1,\ldots,h_{i_t}$ from $N$ on that side. These counts sum to $N$ and give at most four outcomes, combining equal losses if necessary.

## Deterministic sparse computation

Given the top $k$ positions, the entire histogram takes $O(k^2)$ arithmetic operations and comparisons in a unit-cost random-access model. This does not bound bit costs, nor include reading or testing a full parent. Index each gap by its preceding old position in cyclic orientation. If $v_i$ is at position $p_i$, its two ranges have gap indices $p_i+h-1$ and $p_i-h$ modulo $m$ for $1\le h\le k-i$. There are $k(k+1)$ such index-gap incidences. Split ranges at wrap, sort their start and one-past-end events in $O(k\log(k+1))$, and sweep. Each constant-active span has at most three active indices; skip empty spans, crediting $N$ zero losses per empty gap by a single multiplication per span. Handle each occupied gap using the nonnegative formula, with $h$ recovered directly from the side and index. Thus only $O(k^2)$ gap contributions need grouping by loss.

To group without hashing, put $W_t=\binom{m-t}{k-t}$ for $1\le t\le k$. When $k\ge2$ the three old values $m,m-1,m-2$ have cyclic gaps, in some order, at least $k+1,k+1,k$ by breadth. Consequently $m\ge3k+2$ and
$
                 \frac{W_t}{W_{t+1}}=\frac{m-t}{k-t}>3
                           \qquad(1\le t<k).
$
A loss is a sum of at most three $W_t$ with repetitions. Different multisets give different sums: cancel common entries, then a largest remaining term on one side exceeds even three smaller terms on the other. The single-weight case $k=1$ is immediate. Record the sorted contributing indices $t=i+h_i$, padding to length three with the sentinel $k+1$. Three stable counting-sort passes with keys in $1,\ldots,k+1$ group these records in $O(k^2)$ time. Recover $W_t$ by the ratio above starting from $W_k=1$; the frequency of each attained loss is the sum of its grouped multiplicities.

## Sharp control

For $k=5,m=25$, place $v_i$ at $7i\bmod25$ for $0\le i<25$. This is a permutation: $\gcd(7,25)=1$. For value differences $1,2,3,4,5$ the short distances are $7,11,4,3,10$ respectively, ensuring breadth at least seven; larger differences are automatic. Insert between positions $3$ and $4$. The left side has $v_4,v_0$ with distances $1,4$, the right $v_1$ at distance $4$. The corresponding weights are $1,21,1$. Of the $26$ cuts, $18$ give loss $23$, one gives loss $1$, three give loss $2$, and four give loss $22$. Thus a genuine triple contribution is needed and four distinct losses occur.

[base]: https://github.com/blakestone-x/math/blob/5bffe2306e33902b1a9415ce4dd96ac32eb930ec/A371823/insertion-deletion-mean/README.md
[bht]: https://arxiv.org/abs/1608.06931
