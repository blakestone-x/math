# One partner suffices on a union of concentric circles

We use this estimate on the heavy-shell branch of [the prefix proof](theorem.md). It does not by itself prove an exponent for arbitrary configurations.

## Statement

Let $n\to\infty$ and suppose the original set has at most $n$ distinct distances including zero. Let $Y$ be any ordered pool of $M$ sites on at most $k$ positive-radius circles centered at $O$. Put $Q=n/M$. Assume:

* Every radius circle has at most $R$ pool sites.
* Every line has at most $C_0B$ pool sites for a fixed constant $C_0$. Here $B$ is a positive integer with $B=o(M)$. Each test in $Y$ has at most $B$ steeply related sites in $Y$, with the steep-pair convention of [batch 1664](../rare-distance-thirteen-forty-eighths-growth-1664/selection.md).
* For each test $z\in Y$ and each original distance-rank gap, the corresponding disk column is active (both bits occur among sites not steep to $z$) in only $O(1)$ consecutive blocks of length $CB$, for a fixed sufficiently large integer $C$.

Then
$$
1\ll \frac{Q^3(R+B k^2)}{n}.\tag{E}
$$
The implied constant may depend on the fixed block and activity constants. No hypothesis that $O$ itself belongs to the original set is necessary.

For the geometric pools of [1670, §2](../rare-distance-two-sevenths-growth-1670/theorem.md), the block assumptions hold also in any fixed-positive-fraction subsequence, rebuilding its consecutive blocks. Indeed each line has at most $2(2B+2)$ sites by [1640 (S3)](../rare-distance-quarter-power-growth-1640/selection.md). The proof of [1664 (S1)](../rare-distance-thirteen-forty-eighths-growth-1664/selection.md) bounds each side's interleaving zone by $3B+2$ sites or gives a single change of bit among nonexcluded sites. Enlarging the block size from $B$ to $CB$ preserves boundedly many mixed blocks, including the block straddling the test. This is not a claim that active columns on the old blocks alone imply the analogous assertion on merged blocks.

## 1. Disjoint pairs with a balanced normalized center

Take $C$ a multiple of eight with $C\ge8(C_0+1)$. Discard the last partial block (of size $o(M)$). In each full block reserve $CB/8$ owners in advance. The set $P$ of owners has $m\asymp M$ sites. For each owner $i$ choose one partner $u$ from its block, not a reserved owner, not previously used, and not on line $Oi$. At least $CB-CB/8-CB/8-C_0B\ge CB/2$ possibilities remain before the label quota below. In particular all the pairs are disjoint and $O,i,u$ are noncollinear.

Let $h_i$ be the direct isometry taking $i$ to zero and $u$ to the positive horizontal axis. Limit each label $(|u-i|,h_i(O))$ globally to
$$
L=\lceil 8R/(CB)\rceil
$$
owners. For fixed $i$, each label determines $u$: the vector $O-i$ is nonzero and its image $h_i(O)$ fixes the rotation. A label only occurs on the owner radius $|i-O|=|h_i(O)|$. At most $R/L\le CB/8$ labels for that radius can already be full. Thus greedily satisfying the quota always works; no owner or test is deleted by it.

At most $mB=o(m^2)$ ordered pairs $(i,z)\in P^2$ have $i$ or its partner steeply related to $z$, by disjointness. For all remaining pairs, each unit of the rank difference between $|z-i|$ and $|z-u|$ splits a pair inside an active block. The sum of the usable widths is $O(Bnm)$ since there are at most $nm$ test-gap columns for $z\in P$, each active in $O(1)$ blocks of size $CB$. Retain $\gg m^2$ pairs of rank difference $O(BQ)$ by Markov, then keep a single weak order between $|i-O|$ and $|z-O|$, still with $\gg m^2$ pairs. Ties may belong to either selected order but count only once.

## 2. Ellipses as pair-distance records

Take $O$ as origin. For each owner $i$ let $D_i$ be the set of retained ordered squared-distance pairs $(x,y)=(|z-i|^2,|z-u|^2)$. Each pair has at most two preimages at a fixed owner, since its two pins are distinct. Thus $\sum_i|D_i|\gg m^2$. The union has size $O(n BQ)$ by the rank difference. No normalization by a selected common shape is required.

For $|z|=\rho>0$, the pair record lies on the ellipse
$$
(x,y)=(\rho^2+|i|^2,\rho^2+|u|^2)-2\rho\,(i\cdot v,u\cdot v),\qquad |v|=1 .
$$
It is nondegenerate by the partner restriction. The center and the squared coordinate half-widths of its projection intervals determine $\rho^2+|i|^2$, $\rho^2+|u|^2$, $4\rho^2|i|^2$ and $4\rho^2|u|^2$. If a second retained-record ellipse is identical, its first coordinate therefore specifies the same unordered pair $\{\rho^2,|i|^2\}$. The common weak order determines these two values individually, even at a tie. The second center coordinate now specifies $|u|^2$. The squared projection half-width in the functional $x+y$ is $4\rho^2|i+u|^2$, hence determines $i\cdot u$. Consequently the two labels coincide up to reflection in the horizontal axis: the triangles $O,i,u$ have all corresponding side lengths equal, and the normalized image of $O$ has just the two possible reflected positions.

For each owner, therefore, at most $2L$ owners can have even one coincident ellipse among the retained radii, diagonal included. Allow their intersections $|D_i\cap D_j|$ to be as large as $m$. Every other pair has at most $4k^2$ common records. Indeed a quadratic equation for a second ellipse restricted to a nonsingular parametrization of the first above is a trigonometric polynomial of degree at most two. If not identically zero it has at most four roots in one period. If it vanishes identically, transforming the first ellipse to the unit circle forces the second quadratic to be a multiple of its equation, hence the ellipses coincide.

## 3. Consequence

On these same owners and records, Cauchy–Schwarz gives
$$
m^4\ll n BQ\sum_{i,j}|D_i\cap D_j|
\ll n BQ\,m^2(L+k^2).
$$
Since $k\ge1$ and $BL\le B+8R/C$, this gives (E).

In particular, at the scale $X=BQ^4=o(n^{1/3})$ and $Q\ll B$ one has $Q\ll X^{1/5}$. If $k=O(n^{1/3})$ and $R=O(n^{3/4})$, the right hand side of (E) is
$$
O(Q^3 n^{-1/4}+(X/Q)n^{-1/3})=o(1),
$$
a contradiction with no $Q=o(n^{1/16})$ condition. More generally a fixed fraction of such a pool cannot lie on $o(\sqrt{n/(BQ^3)})$ concentric circles if $Q^3R=o(n)$. This last assertion is uniform even when the center varies: restrict to the supposed fraction, then apply (E) with $Q$ changed by a bounded factor, discarding an eventual center site.

For the [1670 preparations](../rare-distance-two-sevenths-growth-1670/theorem.md) at $H^5/D^4=o(n^{1/3})$, $H/D=o(n^{1/12})$ still makes the preliminary $O(n^{11/12})$ removal negligible. Also $B=O(H^2)=o(n^{2/3})$, $M\gg nD/H$, $Q\ll H/D\ll B$, and $X\ll H^5/D^4$ for any fixed-positive-fraction subsequence of the pool. Thus all size hypotheses used here hold in that regime. For the other branches see the [prefix proof](theorem.md) and [pinning estimate](pinning.md).
