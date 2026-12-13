# A convex fraction and linearly many distances force boundedly many concentric circles

Let $S$ be a set of $n$ distinct points in the Euclidean plane. Write $L$ for the number of distinct positive distances in $S$ and $\mathcal R$ for the number attained on at most $n$ unordered pairs. Strict convex position means that every point of the indicated subset is a vertex of **its own** convex hull.

**Inverse theorem.** Fix $0<c\le1$ and $C\ge1$. There exist $\gamma>0$, $k_0<\infty$ and $n_0$, depending only on $c,C$, with the following property. If $n\ge n_0$, at least $cn$ sites are in strict convex position and $L\le Cn$, then a circle contains at least $\gamma n$ sites. In fact the entire set lies on at most $k_0$ concentric circles about that center, together with possibly the center itself.

**Rarity consequences.**

1. If at least $cn$ sites are in strict convex position, $\mathcal R=\Omega_c(n)$, with no hypothesis on $L$.
2. If the second-largest distinct distance occurs more than $n$ times, $\mathcal R=\Omega(n)$, with no restriction on the diameter graph.

The constants are asymptotic. These results concern [Erdős–Pach #132](https://www.erdosproblems.com/132); they do not establish an unrestricted linear bound or a finite cutoff for the two-distance assertion. No priority claim is intended.

The argument uses two rank counts at the **same fixed** block size. First we find many equal chords with both endpoints moved only a short way. Complete rectangles of such equalities either give a circle directly, give too many distances on a conic, or come from direct isometries. A bounded-product argument aligns many of the motions. The second rank count then forces many disjoint short circular fragments to have the very same radius. This last step avoids taking a block size that grows with $n$.

## 1. A cap and a rank-span lemma

Choose a strict exposing unit normal at each of the convex subset's vertices. Partition the direction circle into 100 equal half-open intervals and take a largest class. Use coordinates $(x,y)$ with positive $y$ along its central direction. At each retained point there is a strictly supporting line from above of slope of absolute value less than $1/10$. Consequently the retained points have distinct $x$ coordinates and each chord has slope of absolute value less than $1/10$, by using the supporting lines at both ends. Ordered by increasing $x$, the points form a strictly concave chain: each interior point lies strictly above the line joining its two neighbors, and the same holds in any subsequence.

Call this ordered list the cap. Chords directed forward have positive mutual dot products. Thus if $i<j<k$, the $ik$ distance exceeds both the $ij$ and $jk$ distances. All increasing triples have the same nonzero orientation. In particular, between any earlier and later sublists the matrix of squared distances, or of their increasing ranks among the $L$ squared lengths, strictly decreases down each column and strictly increases along each row. The cap has size at least $cn/100$.

**Rank-span lemma.** Take $B$ disjoint nonempty ordered row blocks, followed by $B$ disjoint nonempty ordered column blocks of the cap. Blocks may omit points, but all indices in a block precede every index in the next. Write $r_{ij}$ for one plus the difference of the largest and smallest ranks in block pair $(i,j)$. Then
$$
                       \sum_{i,j}r_{ij}\le B^2+2BL.                  \tag{1}
$$

Indeed, on the submatrix of a block pair the extreme entries are at top right and bottom left. Subtract them by going from bottom left to top left and then to top right. For fixed column block the vertical increases along its left column sum to at most $L$, since the row intervals are disjoint and the ranks monotone. For fixed row block the horizontal increases on its top row sum to at most $L$ in the same way. This proves (1), including singleton blocks.

All unmarked comparison constants below depend at most on $c,C$. The integer $d$ will be chosen sufficiently large in terms of those constants **only**, then held fixed while $n$ is taken sufficiently large in terms of $c,C,d$. Dependence on $d$ is explicitly allowed for a possible circle obtained from one rectangle, and for negligible terms and lower thresholds in $n$.

## 2. Many local equalities, and what they imply

Take two successive cap sublists $P,Q$ of the same size $p\ge cn/300$, discarding an end site if necessary for parity, and form $B=\lfloor p/d\rfloor$ consecutive full blocks of $d$ on each side. Thus $B\asymp n/d$. By (1) at least half the block pairs have $r_{ij}\le C_0d$ for a fixed $C_0$. On each such pair the number of ordered equal-entry pairs, including identities, is at least $d^4/(C_0d)$ by Cauchy–Schwarz. Subtracting $d^2$ identities and dividing by two still leaves at least $d^3/(4C_0)$ for $d\ge2C_0$. Strict monotonicity means that both indices increase together when passing from one entry to its equal.

Form the bipartite graph on **all** ordered forward pairs of sites in $P$ at index difference at most $d$, and similarly in $Q$. Use the entire edge relation
$$
                  (x,x')\sim (y,y')\quad\Longleftrightarrow\quad
                         |x-y|=|x'-y'|.                            \tag{2}
$$
Each side has at most $nd$ vertices. Each of the equalities just counted is a different edge, as both blocks are determined by the two entries. For an $a>0$ independent of $d,n$ the edge count is at least $a n^2d$.

The [motion extraction lemma](motions.md) applies to these two cap lists and this graph. Its precise alternatives, for $d$ sufficiently large and $n$ sufficiently large thereafter, are:

* A circle already has $\gg_d n$ sites (the constant may also depend on $c,C$); or
* There are two points $O_1,O_2$ and a set $E$ of angles modulo $2\pi$ such that
  $$
          |E|\asymp d,\qquad |E-E-E|\ll d,                         \tag{3}
  $$
  and each direct motion
  $$
                        z\longmapsto O_2+R_\alpha(z-O_1),
                      \qquad\alpha\in E,                           \tag{4}
  $$
  sends at least $\delta n$ sources $P_i$ to sites $P_{i+t}$ with $1\le t\le d$. Here $R_\alpha$ denotes rotation about the origin. All constants in this alternative, including $\delta>0$, are independent of $d$.

## 3. Fragments and the second rank count

In the second alternative, omit a possible source equal to $O_1$. Summing the number of motions working at a source gives at least $(\delta n-1)|E|$. Each summand is at most $|E|$ and there are at most $n$ sources. Hence at least $\delta n/4$ sources work for at least $\delta |E|/4$ angles when $n$ is large. At any one of these sources the images are distinct since the source differs from $O_1$. The images lie in the next $d$ sites of $P$ (truncated at the end if necessary). Greedily choosing the leftmost available source and skipping the next $d-1$ possible indices yields $\gg n/d$ pairwise disjoint ordered image windows.

Take the images for each chosen source as one fragment. Fragment $i$ contains at least $b d$ sites for a fixed $b>0$, and at most $d$. About $O_2$ its radius is the positive distance of its source from $O_1$; write it as $\rho_i$. Its angles are a subset of $\phi_i+E$, where $\phi_i$ is the argument of the source relative to $O_1$. The ordering of the fragments is by their disjoint cap windows; no polar ordering is required.

After discarding at most one fragment, split them in half into $B'$ row fragments then $B'$ column fragments, with $B'\asymp n/d$. The rank-span lemma applies unchanged. At least half of these $(B')^2$ fragment pairs have rank span at most $C_1d$, where $C_1$ is independent of $d$. Assign each such pair to the bucket given by the floor of its minimum rank divided by $d$. There are at most $1+L/d=O(B')$ buckets and every bucket uses at most $(C_1+2)d$ ranks in total. Each fragment pair contributes at least $bd$ distinct ranks, since distances from any one point of the earlier fragment strictly increase along the later fragment.

Use [1978 §1, (2)–(3)](https://github.com/blakestone-x/math/blob/8873f4e9da38e14a1a6f384c6ec5f41528ee4678/Erdos-132-convex-lattice/heavy-circle-linear-rarity-1978/theorem.md): for two different unordered radius pairs the squared-distance lists have intersection $O(d^{2/3})$, uniformly in the radii, provided the angular-difference domains each admit $O(d)$ shifts and $O(d)$ destinations with $\gg d$ shifts sending any given member to a destination by subtraction. Here the actual domain for fragment pair $(i,j)$ is contained in
$$
                    \phi_i-\phi_j+E-E .
$$
All shifts in $E$ work with destination set $\phi_i-\phi_j+E-E-E$, by (3). The asserted overlap therefore holds with constants independent of $d$, even when the radii vary with $n$.

Each bucket now uses just $O(1)$ unordered radius pairs. In detail, choose an integer $K$ with $Kb>C_1+3$. If $K$ different radius pairs occurred, one list per pair would give at least $Kbd-O(K^2d^{2/3})>(C_1+2)d$ distinct ranks for large enough $d$, impossible. This is the last lower bound needed on $d$ and it involves only $c,C$ and constants obtained independently of $d$.

By pigeonholing, some bucket and one fixed unordered radius pair therein account for $\gg B'$ fragment pairs. A fixed row fragment can participate only $O(1)$ times in this bucket: pin one point of that row fragment, and its ranks at **all** sites of the participating column fragments are distinct, while the bucket has at most $(C_1+2)d$ ranks and each column fragment has at least $bd$ sites. Consequently $\gg B'$ distinct row fragments participate. At least half of those have the same radius about $O_2$. Their sites are disjoint, proving a circle of size $\gg B'd\gg n$.

This proves the heavy-circle conclusion. To spell out the quantifiers, all thresholds on $d$ in the motion lemma and the bucket argument use constants from $c,C$ alone. Choose one such $d$. Take $n$ beyond the thresholds in both arguments for this fixed choice. The smaller of the two positive circle fractions from the alternatives in §2 is a valid $\gamma=\gamma(c,C)$.

## 4. Shells and rarity

[1978, Theorem A](https://github.com/blakestone-x/math/blob/8873f4e9da38e14a1a6f384c6ec5f41528ee4678/Erdos-132-convex-lattice/heavy-circle-linear-rarity-1978/theorem.md) now gives the bounded-shell conclusion, with $k_0=\lfloor 2C/\gamma\rfloor$. If all we assume is the convex fraction, first consider $L\le n$ and apply the inverse theorem with $C=1$ and then 1978, obtaining $\mathcal R\ge\gamma n/4$ for all sufficiently large $n$. If $L>n$, fewer than $n/2$ distances can each use at least $n+1$ unordered pairs, so $\mathcal R>n/2$.

Finally let $N$ be the multiplicity of the second-largest distance and normalize that distance to one. Let $A$ be the diameter endpoints and $B$ the other sites with a unit neighbor. Each site of $A$ is strictly exposed in $A$ by the tangent at that site to a diameter-radius disk centered at a mate. Each site of $B$ is likewise strictly exposed in $B$ by a unit disk centered at any unit partner: all of $B$ lies in this disk since no member of $B$ has a diameter edge, and the tangent meets the disk only at the given site. By the [diameter matching bound 1964](https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md),
$$
                 N\le |B|+5\nu\le |B|+\tfrac52|A|,
$$
where $\nu$ is the diameter graph's maximum matching size. Thus $N>n$ gives $\max(|A|,|B|)>2n/7$, and the first rarity consequence applies. More generally any fixed positive lower bound on $N/n$ suffices with the corresponding change in the convex fraction.

## Reproduction and scope

Run **python3 -IB verify.py** and compare **replay.txt** for finite diagnostics. These do not substitute for the asymptotic selection of constants or either cited external theorem. The proof uses Pach–de Zeeuw for noncircular quadratic curves and Tao for a bounded partial product in a discrete group, as specified in the motion lemma, and the two linked repository results. It uses no large-matching, gap, or near-extremality hypothesis.
