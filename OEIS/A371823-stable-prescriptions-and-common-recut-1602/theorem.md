# Stable prescriptions and a common recut in greedy maximum insertion

## Main results

Start with a fixed nonempty finite permutation. At step $m$ insert
the new maximum $m+1$ in any gap, optionally making a cyclic shift,
and maximize the number of distinct standardized subsequences of all
lengths. Ties may be broken arbitrarily. This includes the canonical
[OEIS A371822](https://github.com/oeis/oeisdata/blob/main/seq/A371/A371822.seq)
path. We also treat the variant optimizing without cyclic shifts.
Write $D(p)$ for the score **including** the empty pattern, and
$d_m=2^{-m}D(p_m)$ for the density in row $m$. Put

$$
 w_m=m^{3/4}(1+\log_2 m)^4.
$$

Fix an integer $M\ge2$. A short arc runs clockwise between two labels,
with the number of edges along it plus the absolute label difference
at most $M$. In rows of size $>2M$ at most one orientation is short.
An arc is hidden when the cut is one of its edges. Otherwise it is
visible, giving a linear position-plus-value distance at most $M$.

**Theorem 1 (old arcs).** Without any numerical hypothesis on the
limiting density, the following hold.

1. There are integers $h_m=o(w_m)$ such that in every sufficiently
   late circle **one cut simultaneously hides every short arc whose
   endpoints are both at most $m-h_m$**. In the variant without shifts
   these pairs are already absent from the linear word as short pairs.
2. A fixed number $H$ in place of $h_m$ suffices outside a set of
   rows $E$ satisfying $\sum_{m\in E}1/w_m<\infty$.
3. Each fixed pair of labels is linearly short in the actual chosen
   word at most $O(m/\log(2+m))$ times through row $m$, uniformly in
   the pair. Constants may depend on the path and $M$.

In particular take $M=2k$, for any fixed $k\ge1$. In the indicated
linearization, two distinct $k$-deletions that delete the same subset
of the newest $h_m$ labels give **different** patterns. The analogous
conclusion holds with $H$ off $E$. Indeed the surviving recent labels
are the largest, so they correspond exactly in any pattern match.
At any position where the matched labels differ, both would then be
old. Their positions in the full word differ by at most $k$ and their
values by at most $k$, impossible. The word is not shortened before
measuring distances.

For a whole row the exact $k$-deletion criterion is breadth at least
$k+2$ by [Bevan, Homberger and Tenner, Theorem 2.25](https://arxiv.org/html/1608.06931v3#S2.Thmtheorem25).
The cut above need not be maximizing, and the theorem allows short
pairs involving recent labels. It does **not** prove the
[OEIS A371823 conjecture](https://github.com/oeis/oeisdata/blob/main/seq/A371/A371823.seq)
for all canonical rows $m>6$, or even eventual full two-deletion
counts. The case $M=3$ addresses exactly its forbidden distances.

Here is the main tool. A mask is a subset of the positions of a
linear word. A prescription specifies inclusion or exclusion of some
positions.

**Theorem 2 (stable prescriptions).** Given $c>0$ and a fixed
nonnegative integer $s$, there are $\delta,\kappa>0$ with this property
for all sufficiently large $m$. Let $p$ be a permutation of length $m$
with $D(p)\ge c2^m$ and suppose its unrotated maximum insertions $q_g$
satisfy

$$
 D(q_g)\le 2D(p)+\epsilon 2^m\quad\text{for every gap }g,\qquad
 0\le\epsilon w_m\le\kappa .
 \tag{1}
$$

Every prescription on at most $s$ positions still realizes at least
$\delta 2^m$ distinct patterns. In particular one can delete any fixed
number of specified letters without collapsing to zero density in this
regime. We require no greedy history for this statement.

[The earlier recut result](https://github.com/blakestone-x/math/blob/0cc0700d4dbebc656ac81f27cb6969414b9da720/OEIS-A371823/greedy-gap-ambiguity-and-old-arc-recut-1545/theorem.md)
used $d_\infty>1-2^{1-M}$ and obtained a constant recent window
at **all** late rows. The tradeoff here is the exceptional set in
part 2. The issue is that many masks forced to show a collision could
in principle represent very few pattern types. We control this by
bounding large extension multiplicities, then coding a changed mask
with the two ranks of a single point. We give the details, including
the quantitative dependence on the insertion gain.

## 1. Old extensions and a local counting estimate

Write $U=2^m$, $D=D(p)$ and number gaps $0,\ldots,m$. For a mask $X$ put
$B_g(X)=|X\cap[1,g]|$. For any pattern $a$ occurring in $p$, write
$a+r$ for insertion of a largest letter after $r$ letters, and put

$$
 R_g(a)=\{B_g(X): X\text{ realizes }a\},\quad
 S_a=\{r:a+r\text{ occurs in }p\},\quad n_a=|S_a|,\quad
 e_g(a)=|R_g(a)\setminus S_a|.
$$

Erasing the largest letter distinguishes newly created patterns
coming from different $a$. The first bound of (1) is thus exactly

$$
 \sum_a(e_g(a)-1)\le \epsilon U\qquad(0\le g\le m).
 \tag{2}
$$

For now assume only (2), with $\epsilon\ge0$. Set

$$
 F_t=U^{-1}\#\{a:n_a\ge t\},\qquad
 G_t(g)=U^{-1}\#\{a:|R_g(a)|\ge t\},\qquad A_g=G_2(g).
$$

**Rank estimates.** For large integers $t$, set
$b=\lceil64\log_2 t\rceil$, $L=t b^2$. A top center means the gap
immediately before one of the $b$ largest letters. Uniformly,

$$
 F_t+\sup_g G_t(g)\ll b^4 t^{-1/2}\epsilon+t^{-40}.
 \tag{3}
$$

If $g$ is at distance at least $12L$ from every top center, then

$$
 A_g\ll\epsilon+t^{-40}.
 \tag{4}
$$

For (4) take $m\ge t$. For (3) the tails vanish if $t>m+1$, and
$t=m+1>1$ is also impossible: $n_a\le m$ and the length-$m$ pattern
has just one occurrence. All constants in these estimates are absolute.

### 1.1. Regular patterns at one anchor

Choose an anchor gap $v$. Use the gap window within $100 b L$ of $v$,
truncated to the word. Put $J=20\sqrt t\, b^2$. Call a type $a$
regular there when:

* every occurrence of every $a+r$ with $r\in S_a$ uses a top-$b$
  letter;
* for every occurrence $X$ of $a$, no block of $b$ consecutive
  positions with bounding gaps in the window is omitted, and
  for all gaps $j,h$ there,

$$
 \left|B_h(X)-B_j(X)-(h-j)/2\right|\le J .
 \tag{5}
$$

At most $O(t^{-50})U$ types are irregular. Each mask missing the
top band gives at most one $a$ by erasing its maximum. Each mask
violating the second condition gives only its own type. Under uniform
independent fair mask bits, the block failure probability is at most
$(200bL+1)2^{-b}$. For (5) the probability is at most

$$
 2(200bL+1)^2\exp(-2J^2/(200bL))
 =2(200bL+1)^2\exp(-4b)
$$

by the fair-bit tail bound and a union bound. Here and below the bound
for a sum of $n$ fair bits at deviation $u$ is $2e^{-2u^2/n}$, from
$\cosh(\theta/2)\le e^{\theta^2/8}$ and exponential Markov. Only
sufficiently large $t$ are used, so $b<t$ and $J\le L$.

Suppose $m\ge50bL$. For each anchor one can choose an interval $I$
of $L$ consecutive gaps within $50bL$ of it, at distance at least
$8L$ from every top center. Indeed take a block of $50bL$ gaps
containing the anchor. At most $16bL$ gaps are forbidden, leaving
at most $b+1$ components, one long enough. The next arguments also
work for any such $I$ in the indicated neighborhood when $m$ is
smaller.

For a regular $a$ with $n_a<2t$, either there is no rank in
$R_h(a)\cap S_a$ for any $h\in I$, or the average of $e_h(a)$ over
$I$ is at least $3/2$. To see the latter, let $X$ realize $a$ at
a conflicting rank $r=B_h(X)$, and erase the maximum in an occurrence
of $a+r$ to obtain another occurrence $Y$ of $a$. Then
$B_i(Y)=r$ for some top center $i$. The first $8L$ positions from
$h$ towards $i$ lie inside the window and contain at least $4L-J\ge3L$
selected positions of $Y$. Thus $B_h(Y)$ and $B_h(X)$ differ by at
least $3L$, and remain distinct throughout $I$ since the difference
changes by at most one per step. On $I$ each of the two ranks visits
any prescribed value at most $b$ times, by the no-omitted-block
condition. Hence

$$
 \sum_{j\in I} e_j(a)\ge 2L-2b n_a\ge 3L/2 .
 \tag{6}
$$

In either case the average is at least one. This argument localizes
the two-occurrence comparison in the earlier recut proof.

### 1.2. Charging many ranks, including those hidden by old extensions

Assume $a$ is regular with $n_a<2t$ and there are at least $t/b$
different ranks in $R_v(a)$. Choose one occurrence per such rank.
For $j\in I$ their ranks at $j$ differ from their ranks at $v$ by
$(j-v)/2$ up to $J$. Thus each output rank has multiplicity at most
$2J+1$. Each chosen occurrence loses at most $b n_a$ slots to $S_a$.
Counting the surviving incidences therefore gives

$$
 L^{-1}\sum_{j\in I}e_j(a)
 \ge \frac{t}{b(2J+1)}(1-2bt/L)
 \gg \frac{\sqrt t}{b^3}.
 \tag{7}
$$

The right-hand side tends to infinity. Average (2) over $I$.
By (6) all other regular types with $n_a<2t$ cost nothing below the
baseline one; the rest cost at most one each. Thus at any one
anchor, the number of types meeting the hypotheses of (7), divided
by $U$, is at most

$$
 C b^3 t^{-1/2}(\epsilon+F_{2t}+O(t^{-50})).
 \tag{8}
$$

If $m<50bL$, the whole word is inside the anchor window and (5) from
gap zero gives $|R_v(a)|\le 2J+1<t/b$ for regular $a$. In this case
(8) holds with zero such types.

For $t\le n_a<2t$, except for at most $O(b t^{-50})U$ types,
$a$ is regular at every top center. Every old extension rank is then
in $R_i(a)$ at some top center $i$, by erasing the extension's
maximum. Thus at least one of the $b$ centers has $t/b$ ranks.
Using (8) there gives

$$
 F_t-F_{2t}\ll b^4 t^{-1/2}(\epsilon+F_{2t})+t^{-48}.
 \tag{9}
$$

Sum over $t,2t,4t,\ldots$, using $F_{2^j t}\le F_t$.
The weights $b(2^jt)^4/\sqrt{2^jt}$ sum to
$O(b(t)^4/\sqrt t)=o(1)$. Absorbing the resulting multiple of
$F_t$ proves (3) for $F_t$. At any anchor $v$, types counted in
$G_t(v)$ either have $n_a\ge2t$, are irregular there, or satisfy
(7)'s hypotheses. The same bound follows by (8).

Finally for (4) use $v=g$ and take $L$ consecutive gaps including
$g$. The distance hypothesis gives the required separation.
Write $Z=F_{2t}+O(t^{-50})$ for an upper bound on the normalized
count outside the regular low-$n_a$ class. By (6) and averaged (2),
the normalized number of regular low-$n_a$ types with any conflict
on $I$ is at most $2(\epsilon+Z)$. At $g$, all other regular
low-$n_a$ types have $e_g(a)=|R_g(a)|$. Counting each discarded
type at worst as a loss of one in (2) bounds $A_g$ by
$\epsilon+2(Z+2(\epsilon+Z))$. This proves (4).

## 2. A one-bit change cannot destroy positive density at low gain

Suppose a family of masks in $p$ realizes at least $\rho U$ different
patterns, $\rho>0$ fixed. Choose one representative $X$ per pattern.
Fix a point $z$ of the permutation, and change its membership to the
desired bit, obtaining $Y$. Write $a$ for the pattern of $Y$,
$v$ for the gap before $z$, and

$$
 r=B_v(Y),\qquad s=\#\{\text{selected values of }Y\text{ below }z\}.
$$

Here $z$ denotes the label when comparing values. From $a,r,s$ and
the original bit one recovers the original **pattern**: keep it,
erase the point at position $r+1$, or insert a point there of value
rank $s+1$, as applicable. Thus two records at most per triple are
possible. We will show that large numbers of different rank pairs
on the same $a$ cannot account for most of the chosen representatives.

Keep only records satisfying the following bounds, with constants
chosen in terms of $\rho$:

* Both $r,s$ are within $C_\rho\sqrt m$ of half the corresponding
  available counts (positions before $z$, values below $z$).
* Every band of $j\ge j_\rho$ consecutive values immediately below
  $z$, when available, has at least $j/4$ selected values in $Y$.

These counts do not involve $z$'s own bit. The number of discarded
records is at most $\rho U/2$, by the fair-bit bound on **all** $X$
and the summable tail $\sum_{j\ge j_\rho}2e^{-j/8}$. For each
remaining output type $a$ let $u_a$ and $v_a$ count its different
$r$'s and $s$'s, respectively. Both are $O_\rho(\sqrt m)$.
The first count is at most $|R_v(a)|$.

### 2.1. Many value ranks force many positional ambiguities

For all sufficiently large integers $l$, uniformly in the point,
we have

$$
 U^{-1}\#\{a:v_a\ge l\}\ll\epsilon+l^{-20}.
 \tag{10}
$$

Indeed take two records for such an $a$ at the largest and smallest
$s$; the difference is at least $l-1$. In the larger record take
the top $l-1$ selected values below $z$. Their value ranks in $a$
exceed the smaller $s$, so in the other record the corresponding
points all have values **at least** $z$. Moreover the $l-1$ points
of the larger record lie in a *fixed* band of at most $8l$ labels
immediately below $z$, by the second record condition (or take the
entire available band if shorter). At the position $i$ of each such
point the other mask must either omit it or use it at a different
positional rank, since its match in the pattern has a different
label. At least one of gaps $i-1,i$ therefore has two different
prefix counts. This witnesses ambiguity at $\ge(l-1)/2$ different
gaps among a predetermined set of at most $16l$ gaps.

Use (4) at scale $t=\lfloor\sqrt l\rfloor$, removing from those
gaps all within $12L$ of the $b$ top centers for this scale. This
removes $O(\sqrt l\log^3 l)=o(l)$ gaps. Every type being counted
still witnesses at least $l/4$ ambiguities. Summing (4) over the
remaining gaps and dividing by $l/4$ proves (10). We need only
consider $l\le m+1$, so $t\le m$.

### 2.2. Paying for two ranks

Each output type has at most $2u_a v_a$ records. Group the types
by $P\le\max(u_a,v_a)<2P$, with $P$ a large power of two.

* For $u_a<\sqrt P$ we have $v_a\ge P$, so (10) bounds the number
  of records divided by $U$ by $O(P^{3/2}(\epsilon+P^{-20}))$.
* For $u_a\ge\sqrt P$, group further by $t\le u_a<2t$ with $t$
  dyadic. The number of records divided by $U$ is at most

$$
 8P\sum_{\sqrt P/2\le t\le 2P,\ t\ \mathrm{dyadic}} t G_t(v)
 \ll P^{3/2}(1+\log_2 P)^4\epsilon+P^{-18}
$$

by (3), summing the increasing and decreasing geometric bounds
separately.

For a sufficiently large fixed dyadic cutoff $P_0$, summing from
$P_0$ to $O_\rho(\sqrt m)$ bounds all the large groups together by

$$
 C'_\rho U\left(w_m\epsilon+P_0^{-18}\right).
 \tag{11}
$$

Choose $P_0$ large enough, then $\kappa_\rho>0$ small enough, to
make (11) at most $\rho U/4$ whenever $w_m\epsilon\le\kappa_\rho$.
At least $\rho U/4$ records remain with both counts below $P_0$,
giving at least $\rho U/(8P_0^2)$ different output patterns.

This argument applies to any starting family of the stated size
in **the same word $p$**. Iterate it one specified point at a time,
starting at $\rho=c$ and taking the minimum of the finitely many
gain thresholds. Earlier prescribed bits remain fixed. No gain
estimate for a shorter word is required. This proves Theorem 2.

## 3. Applying stability on a greedy path

We use two earlier inputs for both insertion rules:
[1346, §§2–3](https://github.com/blakestone-x/math/blob/0cc0700d4dbebc656ac81f27cb6969414b9da720/OEIS/A371823-summable-greedy-pattern-growth-1346/theorem.md)
gives $\sum_m |d_{m+1}-d_m|<\infty$, and
[1350](https://github.com/blakestone-x/math/blob/0cc0700d4dbebc656ac81f27cb6969414b9da720/OEIS/A371823-positive-greedy-density-1350/theorem.md)
gives $d_m\to d_\infty>0$. Fix $0<c<d_\infty$. In late rows (2)
holds with

$$
 \epsilon_m=2\max(0,d_{m+1}-d_m),\qquad\sum_m\epsilon_m<\infty ,
$$

since every unrotated insertion is admissible. Use Theorem 2 with
$s=M$ and let $\mathcal B$ be the rows with $w_m\epsilon_m>\kappa$,
together with a sufficiently long finite initial segment. Then

$$
 \sum_{m\in\mathcal B}1/w_m<\infty .
 \tag{12}
$$

**Localization.** Off $\mathcal B$, take a linearly short pair at
positions $i<j$. Prescribe the endpoint at $i$ present, the other
absent, and every letter strictly between the endpoints in either
coordinate absent. This uses at most $M$ positions. Switching
endpoints always preserves the pattern while changing its prefix
count at every gap $i\le g<j$. Consequently $A_g\ge\delta$ for
each of those gaps. Choose a sufficiently large **fixed** $t$ in
(4), then take $m$ sufficiently large that $\epsilon_m$ is small.
Each such gap is within $12L$ of a top center. In particular there
are fixed constants $B,R$ such that one of the top $B$ labels is at
circular position distance at most $R$ from an endpoint whenever
a short arc is visible off $\mathcal B$. Enlarge the initial
exceptional segment as needed.

### 3.1. Counting witnesses over time

We recall the packing and history argument from
[1545, §§3–4](https://github.com/blakestone-x/math/blob/0cc0700d4dbebc656ac81f27cb6969414b9da720/OEIS-A371823/greedy-gap-ambiguity-and-old-arc-recut-1545/theorem.md).
In a late linear word at most

$$
 C_K=2K(K+1)2^K\log(1/c)
 \tag{13}
$$

disjoint-endpoint pairs can have position-plus-value distance
$\le K$, for any integer $K\ge2$; here $\log$ is natural.
Use the support consisting of both endpoints and everything between
in either coordinate. Each letter lies in at most $2(K+1)$ such
supports since the lower endpoint in either coordinate is within
$K$ ranks and endpoints cannot repeat. Greedy packing extracts at
least a $1/(2K(K+1))$ fraction of disjoint supports. For each,
identify the two singleton choices, independently of the exterior.
The density is at most $(1-2^{-K})$ to the power of the number of
packed supports, proving (13). In particular there are at most
$J_M=M^2+4M C_M$ short arcs in a late circle. At most $M^2$ cross
the actual cut, and among visible pairs each label has at most $2M$
neighbors by value, so a greedy matching suffices.

Fix a label $x$ present throughout an interval of $T$ consecutive
late rows. Ignore the first $B$ rows and record all distinct top-$B$
letters witnessed within circular distance $R$ of $x$ thereafter.
Each lies among the labels born after the first row of the interval,
can serve at most $B$ times, and at birth was within $R$ of $x$ on
one of the two sides since arcs never shorten. Choose that side and
use the final row's distance from $x$ along that side as coordinate.
These coordinates are distinct per side and at most $R+T$.

On each side read witnesses in increasing birth order. An increasing
subsequence of coordinates has length at most $R$: at the birth of
its last member all the others already lay strictly between it and
$x$ on that side. Coloring by longest increasing subsequence ending
at a member splits the witnesses into at most $2R$ decreasing chains
over the two sides. Pair consecutive members disjointly in each
chain. For $Z$ distinct witnesses this gives at least $Z/2-R$ pairs,
with total coordinate differences plus label differences at most
$2R(2T+R)$ by telescoping. At most one pair per chain straddles
the final cut along its coordinate interval. For the others these
coordinate differences are actual linear position differences.
Consequently (13) gives

$$
 Z/2-3R\le C_K+2R(2T+R)/K .
$$

Taking $K=\lfloor(\log_2 T)/2\rfloor$ for large $T$, the number
of witnessed rows including the ignored ones is
$O(B+BZ)=O(T/\log(2+T))$, uniformly in $x$ and the interval.
Apply this to both endpoints to bound the visible rows of a fixed
short pair **outside** $\mathcal B$. Since $w_m$ increases,
(12) implies $|\mathcal B\cap[1,m]|=o(w_m)$ by splitting off a
finite head. This is $o(m/\log m)$, proving Theorem 1 part 3
(start counting when both labels are present).

### 3.2. Pulling a cut forward

For a late row $m$ and an integer $T\le m/2$, track all its short
arcs with both endpoints at most $m-T$. There are at most $J_M$
and each existed and was short throughout the last $T$ rows.
If at most $T/2$ of these rows are exceptional and $T$ is larger
than a fixed constant, some row hid all tracked arcs: the union of
the nonexceptional visible sets has size $O(J_M T/\log(2+T))<T/2$.
An edge at that cut may have been subdivided since, but every edge
of its descendant interval still lies in all the tracked arcs.

In the no-shift case the new linear cut always descends from the
old one, including when a new maximum was put at an end. Thus the
current linear word itself hides the tracked arcs.

Take $T=h_m=\lceil\sqrt m\rceil+2|\mathcal B\cap[1,m]|=o(w_m)$
for part 1. For part 2 take $T=H$ fixed and sufficiently large.
It suffices to exclude the first finitely many rows and those
whose last $H$ rows meet $\mathcal B$. Each exceptional index
affects at most $H$ later indices and $w_m$ increases, so the
enlarged exceptional set still satisfies (12). This proves Theorem 1.

## Scope and reproducibility

This is a structural argument, not a computation of a new canonical
row. The finite [checker](verify.py) tests the exact counting and
two-rank coding mechanisms, and the deletion implication, not the
large-parameter estimates. Run `python3 -I -B verify.py` with
assertions enabled and compare [the replay](replay.txt).

Literature/status check, 2026-12-12: Thomas Scheuerle's linked OEIS
records, the [public problem statement](https://lefttosolve.com/p/oeis-a371823),
Bevan–Homberger–Tenner above, and the cited earlier repository
results. [Albert, Coleman, Flynn and Leader](https://arxiv.org/abs/math/0609771)
treat the unrestricted maximum, not this greedy process.
The [insertion/deletion mean](https://github.com/blakestone-x/math/blob/0cc0700d4dbebc656ac81f27cb6969414b9da720/A371823/insertion-deletion-mean/README.md)
assumes circular breadth and sums a deletion-layer loss over children;
neither is assumed here. No historical priority or external review
is claimed.
