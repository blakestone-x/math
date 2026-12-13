# A growing simultaneous deletion radius for greedy permutation insertion

## 1. Result and fixed inputs

Start with a fixed nonempty permutation. At each step insert the next maximum in a gap, maximizing the number of distinct standardized subsequences of all lengths, with arbitrary maximizing ties. Allow arbitrary cyclic shifts throughout, or disallow them throughout. In particular this covers maximizing trajectories for [A371822](https://github.com/oeis/oeisdata/blob/main/seq/A371/A371822.seq). All conclusions concern the **actual chosen linear words** $p_m$, without substituting a more convenient rotation.

Write $\ell(x)=\log_2 x$; $\exp$ denotes the natural exponential. The breadth of a permutation is its minimum over distinct entries of the sum of their absolute position and value differences. Ignore the seed-size initial segment where this or the indicated deletions are undefined.

**Theorem.** Put $M_m=\lfloor(\ell m)^{1/64}\rfloor$. Through row $N$, except at
$$
                O\big(N/\sqrt{\ell N}\big)
$$
indices, the breadth of $p_m$ is **strictly greater than** $M_m$. Consequently for every such row, simultaneously for all integers $1\le k\le M_m-1$, all $\binom{m}{k}$ masks obtained by deleting $k$ entries give different patterns. The constant may depend on the fixed seed but is uniform over the maximizing choices.

Indeed breadth at least $M_m+1$ implies breadth at least $k+2$ for these $k$, so apply [Bevan, Homberger and Tenner, Theorem 2.25](https://arxiv.org/html/1608.06931v3#S2.Thmtheorem25). This gives a growing radius, not an effective prediction about the first rows. It does not preclude infinitely many failures for a fixed $k$. In particular it does not settle the [A371823 conjecture](https://github.com/oeis/oeisdata/blob/main/seq/A371/A371823.seq) at all $m>6$, or even eventually.

[Batch 1615](https://github.com/blakestone-x/math/blob/af665a01c97e6e1b093da8dd421caeca35f26ec4/OEIS/A371823-logarithmic-exception-bound-1615/theorem.md) gives a better $O_k(N/\ell N)$ bound when $k$ is fixed. That estimate does not give the theorem by plugging in a growing $k$. We track the parameter costs in the [stable-prescription argument of 1602](https://github.com/blakestone-x/math/blob/af665a01c97e6e1b093da8dd421caeca35f26ec4/OEIS/A371823-stable-prescriptions-and-common-recut-1602/theorem.md), using a short-block coverage estimate, and run a version of the 1615 insertion-forest argument in which large **simultaneous** occupancy is paid for only on one terminal circle. We give the details rather than assume uniformity of either fixed-parameter theorem.

Let $D(p)$ denote the number of distinct types including the empty one (this does not change the maximizers). Put
$$
 d_m=2^{-m}D(p_m),\qquad \epsilon_m=2\max(0,d_{m+1}-d_m).
$$
We use only the following earlier analytic inputs:

* [1346, §§2–3](https://github.com/blakestone-x/math/blob/af665a01c97e6e1b093da8dd421caeca35f26ec4/OEIS/A371823-summable-greedy-pattern-growth-1346/theorem.md): $d_{m+1}\ge d_m-\eta_m$ for a summable sequence $\eta_m$ independent of the choices. Thus $\sum_m\epsilon_m=O(1)$ since $d_m\le1$.
* [1350](https://github.com/blakestone-x/math/blob/af665a01c97e6e1b093da8dd421caeca35f26ec4/OEIS/A371823-positive-greedy-density-1350/theorem.md): on every path $d_m\to d_\infty>0$.

In particular $d_m\ge c_0>0$ uniformly at sufficiently late rows for the fixed seed. To see uniformity, each path has a prefix with $d_m>2\sum_{j\ge m}\eta_j$, after which every continuation stays above $d_m/2$. These prefixes cover the finitely branching path space and have a finite subcover: otherwise recursively choose a child still admitting paths without such a prefix to arbitrarily large depths. This contradicts the positive limit on the resulting path. Take a minimum over the finite cover, and over the two rules.

Work in $I=[\lceil N/2\rceil,N]$ with $N$ large and set
$$
 M=\lfloor(\ell N)^{1/64}\rfloor,\qquad
 B=\lceil1024 M\ell(2M)\rceil,\qquad H=\lfloor(\ell N)/6\rfloor.
$$
A row in $I$ is **good** if $\epsilon_m\le m^{-7/8}$. The number of others is $O(N^{7/8})$ by summability. All comparisons below are for sufficiently large $N$; the estimates of §§2–3 prior to the use of $c_0$ have absolute constants. In particular $B$ tends to infinity, $B=O((\ell N)^{1/64}\ell\ell N)$ and $B=o(\ell N)$.

## 2. Uniform ambiguity tails

Fix a good row of size $m$, abbreviate $U=2^m$ and $\epsilon=\epsilon_m$, and use the positions $1,\ldots,m$. For a mask $X$ let $B_g(X)=|X\cap[1,g]|$ for gaps $0\le g\le m$; the subscript distinguishes these counts from the parameter $B$. For each old pattern $a$ let $a+r$ mean insertion of a new maximum after $r$ entries. Define
$$
 \begin{split}
 R_g(a)&=\{B_g(X):X\text{ realizes }a\},\\
 S_a&=\{r:a+r\text{ occurs in }p_m\},\qquad n_a=|S_a|,\\
 e_g(a)&=|R_g(a)\setminus S_a|.
 \end{split}
$$
The unrotated child at $g$ has score $D(p_m)+\sum_a e_g(a)$ by erasing the largest entry of each new type. Such a child is always eligible, so
$$
                  \sum_a(e_g(a)-1)\le\epsilon U.                     \tag{1}
$$
Write $F_t=U^{-1}\#\{a:n_a\ge t\}$, $G_t(v)=U^{-1}\#\{a:|R_v(a)|\ge t\}$ and $A_v=G_2(v)$.

For integer $B^7\le t\le m$ set
$$
 b=\lceil B+128\ell t\rceil,\quad L=4096t,\quad
 J=20b\sqrt L,\quad W=100bL .
$$
A top center is the gap immediately before any of the largest $b$ letters. Here $b<t$ throughout for large $N$. We will prove
$$
 F_t+\sup_v G_t(v)\ll \frac{b^3}{\sqrt t}\epsilon+2^{-B}t^{-60},     \tag{2}
$$
and if $v$ is at gap distance at least $12L$ from all top centers,
$$
                        A_v\ll\epsilon+2^{-B}t^{-60}.                \tag{3}
$$

### Regularity and coverage

At an anchor gap $v$ use the window of gaps within $W$ of $v$, truncated to the word. Call a type $a$ regular at $v$ if:

1. every realization of any old $a+r$ uses a top-$b$ letter;
2. for every occurrence $X$ of $a$ and every pair of gaps $h,j$ in the window,
   $|B_h(X)-B_j(X)-(h-j)/2|\le J$;
3. for every such $X$ on every interval of $L$ consecutive gaps in the window, **any set of at most $2t$ rank values** is visited on at most $3L/16$ of those gaps.

The normalized count of irregular types is $O(2^{-B}t^{-90})$. For the first condition, erasing the maximum of an offending mask gives just one type and masks missing the top band cost $2^{-b}$. For the other conditions charge an offending mask to its own type. For the second condition fair independent mask bits give failure probability at most
$$
 2(2W+1)^2\exp(-J^2/W)=2(2W+1)^2\exp(-4b).
$$
Here the two-sided deviation probability for a sum of $h$ fair bits at deviation $a_0$ is at most $2\exp(-2a_0^2/h)$, by exponential Markov and $\cosh z\le\exp(z^2/2)$.

For the third condition partition any tested interval into $64t$ consecutive blocks of 64 gaps. A block is flat if its 63 internal increments are zero. Different blocks have independent flatness events of probability $2^{-63}$. The probability of more than $8t$ flat blocks is at most $2^{64t}2^{-63\cdot8t}=2^{-440t}$. On all other blocks a fixed rank can occur in at most **two** blocks, since three would make the middle block flat by monotonicity. Thus at most $8t+4t$ blocks can meet the rank set, proving the claimed fraction. Union bound over at most $2W+1$ intervals. The asserted error follows since $b\ge B+128\ell t$ and $b<t$.

### Paying for ranks by safe insertions

If $m\ge50bL$, take an interval $I_v$ of $L$ consecutive gaps in the window at distance at least $8L$ from every top center. Indeed in $50bL$ gaps containing $v$, fewer than $16bL$ gaps are excluded in at most $b$ runs, leaving at most $b+1$ complementary runs. The argument below also works for any such $I_v$ when $m$ is smaller.

For a regular $a$ with $n_a<2t$, suppose some $h\in I_v$ has a conflict $r\in R_h(a)\cap S_a$. Take an occurrence $X$ witnessing it at $h$, and erase the maximum of an old $a+r$ to get another occurrence $Y$ with $B_i(Y)=r$ at a top center $i$. From $h$ toward $i$ the first $8L$ steps lie in the window (choose $I_v$ within $50bL$ of $v$). They encounter at least $4L-J\ge3L$ selected positions of $Y$. Thus $|B_h(Y)-B_h(X)|\ge3L$. Their ranks stay distinct throughout $I_v$, since that difference changes by at most one per step. Each trajectory loses at most $3L/16$ gaps to $S_a$ by regularity. Consequently the mean of $e_j(a)$ over $I_v$ is at least $2(1-3/16)>3/2$. Without conflict the mean is at least one.

If also $|R_v(a)|\ge t/b$, take one occurrence per rank at $v$. At a gap $j\in I_v$ each rank among these trajectories has multiplicity at most $2J+1$, by the second condition and distinct ranks at $v$. Counting survivors outside $S_a$ gives mean at least
$$
       \frac{13t}{16b(2J+1)}\gg \frac{\sqrt t}{b^2}.
$$
This tends to infinity uniformly for $t\ge B^7$. In fact $b^3/\sqrt t=O(B^{-1/2})$: bound $b^3$ by a constant times $B^3+(\ell t)^3$ and use eventual decrease of $(\ell t)^3/\sqrt t$.

Average (1) over $I_v$. Each irregular or high-$n_a$ type costs at most one below baseline, the other regular types cost nothing below baseline. Hence the normalized number of regular types with $n_a<2t$ and $|R_v(a)|\ge t/b$ is
$$
        \ll \frac{b^2}{\sqrt t}
            \big(\epsilon+F_{2t}+2^{-B}t^{-90}\big).                 \tag{4}
$$
When $m<50bL$ the whole word lies in the window. Comparing to gap zero shows that a regular type has $|R_v(a)|\le 2J+1<t/b$, so (4) is still true without constructing $I_v$.

For $t\le n_a<2t$ and regularity at all $b$ top centers, each old extension rank lies in $R_i(a)$ at some center $i$ by deleting its maximum. One center therefore has at least $t/b$ ranks. Applying (4) there and allowing irregularities at the centers gives
$$
 F_t-F_{2t}\ll (b^3/\sqrt t)(\epsilon+F_{2t})+2^{-B}t^{-85}.
$$
Sum over $t,2t,4t,\ldots$ up to $m$, noting that $b(2^jt)\le b(t)+128j$ and $F_s=0$ for $s>m$. The sum of weights is $O(b(t)^3/\sqrt t)=o(1)$ uniformly. Since $F_{2^{j+1}t}\le F_t$ this term can be absorbed. Applying (4) once more at any anchor bounds $G_t(v)$ after adding back irregular and high-$n_a$ types. This proves (2).

For (3) use $L$ gaps containing $v$; the distance condition ensures room and the required separation. With $Z=F_{2t}+O(2^{-B}t^{-90})$, the regular low-$n_a$ types with a conflict on the interval contribute a normalized count at most $2(\epsilon+Z)$ by the mean-$3/2$ bound. At the one gap $v$ all remaining regular low-$n_a$ types have $e_v(a)=|R_v(a)|$. In (1) each discarded type costs at most one, and each ambiguous undiscarded type gains at least one. Thus $A_v\le\epsilon+2(Z+2(\epsilon+Z))$, which implies (3) by (2).

## 3. Forcing bits and localizing the visible arcs

### A quantitative one-bit estimate

Take any family of masks realizing at least $\rho U$ different types. Choose one mask $X$ per such type, and fix the membership of one position $z$ to a prescribed bit, producing $Y$. Let $v=z-1$, let $a$ be the output type, and let $r=B_v(Y)$ and $s$ be the number of selected values strictly below $p_m(z)$ in $Y$. From $(a,r,s)$ and the original bit we recover the original type: leave the pattern unchanged, remove the entry at $r+1$, or insert there a point of rank $s+1$, as appropriate. Thus there are at most two records per triple.

For this one-bit step discard records where $r,s$ are not within $B\sqrt m$ of half their respective available counts. Also discard if any band of $j\ge B^{10}$ consecutive values immediately below $p_m(z)$, when available, has fewer than $j/4$ selections. This costs $O(2^{-B})U$ using the fair-bit estimate on **all** original masks ($4\exp(-2B^2)+\sum_{j\ge B^{10}}2\exp(-j/8)$); all tests avoid the changed bit. For each $a$ let $u_a,v_a$ be the numbers of distinct $r,s$ respectively among remaining records. They are $O(B\sqrt m)$ and $u_a\le|R_v(a)|$.

For integer $j\ge B^{10}$,
$$
         U^{-1}\#\{a:v_a\ge j\}\ll\epsilon+2^{-B}j^{-45}.            \tag{5}
$$
For a type counted, compare the largest and smallest $s$. The largest record's top $j-1$ selected values below $p_m(z)$ have ranks exceeding the smallest $s$. Their matches in that other occurrence must therefore have labels at least $p_m(z)$. The $j-1$ values lie in a predetermined band of at most $8j$ labels immediately below $p_m(z)$, by the band test (or take the whole available band if shorter). At each such position the two occurrences either differ in membership or the point has a different positional rank, since its match is not itself. At least one of the two incident gaps is ambiguous. We have at least $(j-1)/2$ ambiguous gaps among at most $16j$ predetermined gaps.

Use $t=\lfloor j^{4/5}\rfloor$. We need only consider $j\le m+1$, and $B^7\le t\le m$ in that range for large $N$. Gaps within $12L$ of the $b$ centers number $O((B+\ell j) j^{4/5})=o(j)$ uniformly, since $j\ge B^{10}$. At least $j/4$ of the witnesses remain. Summing (3) at the remaining predetermined gaps and dividing by $j/4$ proves (5).

Let $P_0$ be the least power of two at least $B^{16}$. Group types with $P\le\max(u_a,v_a)<2P$ for dyadic $P\ge P_0$. A type supplies at most $2u_a v_a$ records.

* If $u_a<\sqrt P$, then $v_a\ge P$, so the normalized record count in this part is $O(P^{3/2}(\epsilon+2^{-B}P^{-45}))$ by (5).
* Otherwise group again by $t\le u_a<2t$ dyadic, where $\sqrt P/2\le t\le 2P$. Nonempty groups have $t\ge B^7$ and $t\le m$. By (2) the normalized count in this part is at most
$$
 \begin{aligned}
 8P\sum_t t G_t(v)
   &\ll P^{3/2}(B+\ell P)^3\epsilon+2^{-B}P^{-28}.
 \end{aligned}
$$
Indeed $\sum_t\sqrt t=O(\sqrt P)$ and $\sum_t t^{-59}=O(P^{-59/2})$ in the dyadic range.

Summing to $P=O(B\sqrt m)$ and including the discards shows the total cost is at most $\eta U$ with
$$
 \eta\ll 2^{-B}+ B^{3/2}m^{3/4}(B+\ell m)^3\epsilon
       \ll 2^{-B}+m^{-1/10}.
$$
We used goodness and the polylogarithmic size of $B$. All other output types have fewer than $2P_0^2$ records. Thus the resulting family realizes a fraction at least $(\rho-\eta)/(2P_0^2)$ of $U$ as distinct types. The error is independent of the starting family and of the changed bit.

Iterate in the **same** word, choosing new representatives from the still constrained family each time. After at most $M$ changes, any such prescription realizes normalized type count at least
$$
           c_0(2P_0^2)^{-M}-\eta \ \ge\ 2^{-B/4}.                    \tag{6}
$$
Indeed the geometrically discounted errors sum to at most $\eta$, $M\ell(2P_0^2)\le M(3+32\ell B)\le B/8$ eventually by the definition of $B$, and $B=o(\ell m)$. These estimates do not assume a density bound on smaller words.

### Simultaneous occupancy in a good row

Draw the word on its oriented circle. A directed arc from one label to a distinct one is $M$-short if its number of clockwise edges plus the absolute label difference is at most $M$. It is visible if the actual cut is not on it. A visible $M$-short arc gives a linear pair at positions $i<j$. Require $i$ present, $j$ absent, and everything strictly between them in either coordinate absent; these are at most $M$ bits. Switching endpoints preserves the pattern and changes every prefix count between them. By (6) we have $A_i\ge 2^{-B/4}$.

Set
$$
 t_*=B^7,\qquad B_*=\lceil B+128\ell t_*\rceil=O(B),
 \qquad R=12\cdot4096t_*+2=O(B^7).
$$
Using (3) at $t_*$ contradicts this lower bound unless an endpoint is within circular distance $R$ of a top-$B_*$ label. Indeed $\epsilon\le m^{-7/8}$ and $B=o(\ell m)$. Thus in a good row the number of all $M$-short directed arcs, including hidden ones, is at most
$$
      P_*:=M^2+4M(2R+1)B_*=O(B^9).                                 \tag{7}
$$
At most $M^2$ cross the cut. For the others choose a nearby endpoint, its orientation as start or end, then the other label among at most $2M$ choices. This polynomial bound is not assumed for bad rows.

## 4. Lifetimes with inheritance, and the terminal forest

The maximal consecutive runs of good rows in $I$ number $O(1+N^{7/8})$. Use one terminal circle at row $N'=N+H$, which need not be good. Each insertion subdivides a single circular edge, so the directed distances among existing labels never decrease, independent of changes of cut. A **lifetime** is the nonempty interval on which a fixed directed pair is $M$-short, intersected with **one** good run. The same pair in a later run is counted again. Total lifetime duration is at most $P_*N$ by (7).

On the terminal circle a general bound suffices. At any threshold $K$ used below the number $J_K$ of its $K$-short arcs satisfies
$$
 J_K\ll (1+K)^3 2^K,\qquad
                 J_{M+2H}+J_{2H}=O(N^{1/2}).                       \tag{8}
$$
Here the first constant can depend on the fixed seed. To see this, ignore at most $K^2$ hidden arcs and greedily extract disjoint endpoint pairs from the rest, losing a factor at most $4K$ by label differences. For each retained pair take the support consisting of both endpoints and everything strictly between in either coordinate, of size at most $K$. Each point lies in at most $2(K+1)$ supports by counting available distinct starting positions and lower labels. Greedily extracting disjoint supports costs at most a further factor $2K(K+1)$. On each disjoint support the two single-endpoint choices give the same pattern in every exterior context. With $s$ such supports the density is at most $(1-2^{-K})^s$ by independent replacements; use $d_{N'}\ge c_0$ to get $s=O(2^K)$. The second bound follows from $M=o(\ell N)$ and $2H\le(\ell N)/3$.

### Heavy edges

From row $\lceil N/2\rceil-1$ through $N'$ label an edge heavy if the length of its descendant interval on the terminal circle is at least $S=\lfloor H/q\rfloor$, where $q$ will be a fixed choice for that pass through the forest, $1\le q\le R$. Here $R=o(H)$, so $S\ge2$ and $S-1\gg H/q$ uniformly. Light edges have only light children. A heavy split with two, one or zero heavy children is a branch, continuation or death.

The subtrees of the death edges are disjoint and each uses at least $S-1$ insertion nodes including its death split. The total number of deaths is therefore $O(q N/H)$. The count of heavy edges increases by one at a branch and decreases by one at a death, ending at zero. Hence there are no more branches than deaths. This whole-interval estimate does **not** restart a forest at every good run.

### Number of lifetimes

Let $V$ be their number. We show
$$
                         V=O(B^9 N/H).                              \tag{9}
$$
At the first row of every run pay $P_*$ lifetimes, regardless of the ages of the two labels or of the earlier bad rows. At any other start, the later endpoint must have just been born: no shortness can return after being lost. There are at most $2M$ short births per row. Pay directly for the last $H$ rows of each run, or the entire run if shorter. These payments total $O((P_*+MH)(1+N^{7/8}))$.

A remaining birth followed by $H$ steps without an insertion inside its arc costs $H$ row-arc incidences, all within the good run. Different births give different directed pairs, so this costs $O(P_*N/H)$ births in total. For any other remaining birth let $t$ be its first internal split, within $H$ steps. Treat each possible initial length $l=1,\ldots,M-1$ separately. Just after this split the two subarcs on either side of the new label $t$ have lengths at most $l$ and endpoint label differences at most $M+H$.

If either subarc has length at most $H$ even at the terminal circle, it gives a pair counted by $J_{M+2H}$. This pair determines $t$ (the larger label), the surviving old endpoint and whether it started or ended the original arc. There is only one directed length-$l$ arc with that prescribed endpoint and role in row $t-1$; its birth time is fixed by its endpoints. This costs at most $J_{M+2H}$ births per $l$.

Otherwise, use the heavy classification with $q=l$. Each of the two sides contains a heavy edge just after the split: at most $l$ light edges would have terminal length at most $l(S-1)\le H$. To count such steps, sum $\min(d,l+1)$ over gaps between successive heavy edges, where $d$ is one plus the number of intervening light edges, using the full turn for a single heavy edge and sum zero for none. At a branch the former gaps retain their counts and a new unit gap occurs. A death can reduce the sum by at most $2(l+1)$. At a continuation or a light split with a heavy edge present exactly one gap grows by one before truncation and the others stay unchanged.

For a step of the remaining kind other than a branch or death, the closest heavy edges on the two sides of the inserted point are distinct and lie within the post-split arc of $l+1$ edges. The gap between them contains the inserted point and has $d\le l$. It is the gap that grew (contract the inserted point), so the potential increases by one also after truncation. The potential ends at zero and starts nonnegative. Thus there are at most $2(l+1)$ times the death count such increases. Including branches and deaths gives $O(l^2N/H)$ steps; at most $l$ directed length-$l$ arcs contained the split edge before each step. Summing over $l$ gives
$$
 V\ll(P_*+MH)(1+N^{7/8})+P_*N/H+M J_{M+2H}+M^4N/H.
$$
All terms satisfy (9) by (7)–(8) and the polylogarithmic parameters.

## 5. Paying for every visible row

Use a new global heavy classification with $q=R$. For each lifetime, each endpoint $x$ and each of the two directions from it, use the steps **after** the first row through the last row of that lifetime as one history. This makes at most $4V$ histories with simultaneous multiplicity at most $4P_*$ and total duration at most $4P_* N$, because they lie within good runs. A hit is an insertion into one of the first $R$ edges from $x$ in the chosen direction, giving a new vertex within $R$ steps at birth.

Mark every branch and death step in every history containing it. The number of marks, with multiplicity, is $O(P_*RN/H)$. Cutting at those marks gives $O(V+P_*RN/H)$ pieces. In each such piece, the heavy slots among the first $R$ edges from $x$ can only move outward, each successive heavy edge having one heavy child and each light split producing two light edges. In precise terms, a heavy edge in slot $i$ keeps its slot or moves to $i+1$, possibly exiting, and no heavy edge enters from farther away. Thus the sum of $R+1-i$ over heavy slots $i\le R$ is nonincreasing and falls by at least one at each change of the heavy slot set. It starts at most $R(R+1)/2$. Mark the changes too, leaving pieces with constant heavy slots. The total number of marks and pieces is now
$$
 O\big(R^2(V+P_* RN/H)\big)=O(B^{30}N/H),                           \tag{10}
$$
using (9) and $R=O(B^7)$, $P_*=O(B^9)$.

In a constant-slot piece let $r$ be the last heavy slot, zero if there is none. A hit splits a slot after $r$, or slot $r$ itself with its nearer child heavy; other hits would change the set. For consecutive hits at times $t<u$ in this piece, no intervening step inserts among the first $R$ edges. Just after $u$ both labels are in positions between $\max(1,r)$ and $R+1$. Every edge between them is light: slots after $r$ through $R$ are light, and the displaced slot $R+1$ is the former light last edge or a light child when the last edge split. The at most $R$ edges therefore have terminal length at most $H$.

When $u-t\le H$, these two labels yield a $2H$-short terminal pair, using the clockwise orientation of the indicated interval. Each such terminal pair fixes both hit times and costs at most $4P_*$ occurrences since the second time lies in that many histories at most. When $u-t>H$, sum the disjoint elapsed times within each piece to bound their total number by $4P_*N/H$. Counting the first hit per piece and all marked steps via (10), the total hit count with multiplicity is at most
$$
  O\big(B^{30}N/H+P_*J_{2H}+P_*N/H\big)=O(B^{30}N/H).
$$

Pay for the first $B_*$ rows of each lifetime directly. At any later **visible** row $m$ of that lifetime, §3 supplies a top-$B_*$ label at distance at most $R$ from an endpoint. This label was born at a step $t\in[m-B_*+1,m]$ strictly after the lifetime started. It was already that near the endpoint in that direction at birth by monotonicity of directed lengths, and the intervening rows are all in the same good run. Thus it is a hit in the indicated history and can serve at most $B_*$ rows. This explicitly accounts for a short arc inherited across a bad run as well as for a freshly exposed old arc.

Consequently the number of rows in $I$ with any visible $M$-short arc, and hence with linear breadth at most $M$, is
$$
 O\big(N^{7/8}+B_*(V+B^{30}N/H)\big)
   =O(B^{31}N/H)
   =O\big(N/\sqrt{\ell N}\big).
$$
Indeed $B_*=O(B)$ and $B^{31}=O((\ell N)^{31/64}(\ell\ell N)^{31})=O(\sqrt{\ell N})$. Since $M_m\le M$ on $I$ this covers all failures of the stated threshold there. Sum dyadically down to $\sqrt N$ (all logarithms then at least $(\ell N)/2$), paying trivially for the smaller indices. This proves the theorem. $\square$

## 6. Checks and interpretation

Run `python3 -IB verify.py` with assertions enabled and compare `replay.txt`. The finite diagnostics check the insertion identity, two-rank reconstruction and endpoint switch on every host through size six; monotonic rank coverage on shorter blocks; heavy-slot changes, paired hits and lifetime restarts on small subdivision histories, including all good/bad masks there. They are not a substitute for the parameter estimates above.

There is a tie-convention issue in the [A371822 record](https://github.com/oeis/oeisdata/blob/main/seq/A371/A371822.seq) (revision 58): among maximizing children of $12$ the ordinary tuple-lex minimum is $132$, but the displayed third row is $312$, also maximizing. See also [the earlier prefix checker](https://github.com/blakestone-x/math/blob/af665a01c97e6e1b093da8dd421caeca35f26ec4/OEIS/A371823-stable-prescriptions-and-common-recut-1602/oeis_prefix.py). The diagnostics separately follow the displayed prefix and the ordinary tuple-lex path through row ten. The proof uses neither convention to exclude a maximizer. No assertion is made about unrestricted optimal permutations, historical priority, or external review.
