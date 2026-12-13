# Growing concentric shells: bounded-excess structure and two sharp stability thresholds

Let $P$ have $n$ distinct points in the plane, with $k$ distinct positive radii about some fixed $o$. Call their point sets shells, with populations $m_1,\ldots,m_k$. The center itself is optional. Let $n'=n-\mathbf1_{o\in P}$, let $D$ count distinct positive distances and let $K$ count those occurring on at most $n$ **unordered** pairs, including equality. Set
$$
 L=\frac{k+1}4 n',\qquad N=\binom{k+1}2,\qquad B_k=24\binom N2+k+1 .
$$

Throughout,
$$
 k\longrightarrow\infty,\qquad k^{15}=o(n).
 \tag{1}
$$
For an integer $H\ge1$ let $\mathcal H$ be the subgroup of order $H$ of $\mathbb R/(2\pi\mathbb Z)$. An angle grid is a coset of $\mathcal H$. After a single overall choice of angular origin, call the two cosets $\mathcal H$ and $\pi/H+\mathcal H$ **aligned**. They are exactly the cosets equal to their own negatives.

**Theorem.** Fix $C\ge0$ and assume $K\le L+Cn$. Then for all sufficiently large members of the sequence there are an order $H\sim n/k$ and an angular origin with the following properties.

* All but $O_C(1)$ shells are each contained in one aligned grid, more than half full. Call all such shells good. The total $d$ of missing sites on good grids is $O_C(H)$.
* For each remaining shell $j$ let $m_j$ be its population and $U_j$ the number of grid cosets occupied by its angles **or their negatives**, counting the union only once. Then $\sum_{j\ \mathrm{not\ good}}U_j=O_C(1)$, and
$$
\begin{aligned}
 0\le D-K&=O_C(k^4),\\
 K-L&=\frac n4\left(\frac dH+
 \sum_{j\ \mathrm{not\ good}}\left(2U_j-1-\frac{m_j}{H}\right)\right)
 +O_C(n/k).
\end{aligned}
\tag{2}
$$
Every displayed contribution inside the parentheses is nonnegative. Conversely these structural bounds (boundedly many exceptions and signed cosets and $O(H)$ missing good sites) imply $K=L+O(n)$, with constants depending on those bounds.

**Consequences.** For any fixed $\varepsilon>0$, the following hold eventually:

1. If $K-L\le(1/4-\varepsilon)n$, **every** shell lies in one aligned grid, and at most one shell is at most half full. Moreover
$$
 \frac{k-1}{4}(kH-n')-B_k
 \ \le\ K-L\ \le\ D-L\ \le\
 \frac{k+1}{4}(kH-n')+N+k .
 \tag{3}
$$
2. If $K-L\le(1/8-\varepsilon)n$, **all** the grids are more than half full. In (3) one can now replace $k-1$ by $k+1$ in the lower bound.
3. Both leading thresholds are sharp. With or without prescribing a center site, the two separate minima for all sizes in (1) are $L+O(k^4)$. The stronger lower bound in item 2 gives $kH-n'=O(k^3)$ for minimizers. No exact finite classification is asserted.

**Method.** Estimating the overlap of two full distance lists with constants allowed to depend on $k$ would not justify (1). Instead we maximize the union of just two pinned lists per shell pair. Most pairs are then close to the smallest possible size. Two independent choices of the pin force a shared finite rotation group. Once most shells lie on one grid system, torsion-point bounds control arbitrary exceptional angles.

The proof builds on the cosine-graph argument in [the heavy-circle theorem, §3](https://github.com/blakestone-x/math/blob/df9d88a8a33214390af2ccbf8f4ded2a843efb98/Erdos-132-convex-lattice/heavy-circle-shell-structure-1799/theorem.md) and the [separate fixed-$k$ approach](https://github.com/blakestone-x/math/blob/bd09f9893b810eb0fd9901b956a80cae78c63f6a/Erdos-132-convex-lattice/concentric-shell-extremizer-stability-1801/theorem.md), but rederives the estimates with their needed uniformity. Its only external quantitative theorem is the [Beukers–Smyth torsion bound, §4.1, p. 7](https://webhomes.maths.ed.ac.uk/~chris/preprints/beukers_smyth.pdf#page=7). For related background see [Pach and de Zeeuw, Theorem 1.2](https://arxiv.org/pdf/1308.0177v4#page=2): concentric circles are an exceptional configuration for distances between two curves. Here every occupied pair of shells, including self-pairs, enters the count. Literature check: 13 December 2026. No priority, external peer review, or formal verification claim is made.

## 1. Two pins suffice for the initial bound

Write $M=n'/k$. A label is an unordered pair $ij$ of shell indices, allowing $i=j$. A pinned list for the label consists of the distances from one point of either shell to the whole other shell, including zero when $i=j$. Write $V_{ij}$ for the maximum cardinality of the union of two such lists, allowing repeated lists and either orientation. Pinning on the smaller shell gives
$$
 V_{ij}\ge \tfrac12\max(m_i,m_j).
$$
Indeed a circle of positive radius about $o$ has at most two sites at any one distance from a pin different from $o$.

Put $D_0=D+1$. The nonrare lengths account for more than $n$ pairs each, so $D-K\le n/2$ and $D_0=O_C(nk)$. We claim that any two pinned lists for **different** labels meet in at most
$$
 O_C(n^{2/3}k^2+k^4)
 \tag{4}
$$
lengths. Constants here do not depend on the radii, the angles or $k$.

Represent each shell by its angles $A_i\subset[0,2\pi)$, using **real** differences for this paragraph. Take a largest set $A$ of size $h\ge M$. For any $i$, $|A_i-A|\le4D_0$ since for given positive radii the distance fixes the cosine and there are at most four differences in $(-2\pi,2\pi)$ with that cosine. For pins at angles $p,q$ and targets on shells $i,j$, select differences $u\in A_i-p$, $v\in A_j-q$ realizing each common length. These points are distinct and lie on
$$
 \cos v=\lambda\cos u+\beta,\quad |u|,|v|<2\pi,\qquad
 \lambda=\frac{ab}{ce}>0,\quad
 \beta=\frac{c^2+e^2-a^2-b^2}{2ce}
 \tag{5}
$$
for the two pairs of radii $(a,b),(c,e)$. The positivity of the radii and inequality of their multisets give $(\lambda,\beta)\ne(1,0)$, since the product and sum of squares determine an unordered positive pair.

The locus (5) is covered by an absolute bounded number of exceptional points and graphs with strictly monotone derivative. Split at $\sin v=0$, giving only boundedly many solutions, and take inverse-cosine branches on the remaining intervals. There are boundedly many intervals since $\cos u$ has boundedly many monotonicity intervals here. On each branch
$$
 v''=\lambda\,
 \frac{-\lambda\beta\cos^2 u+(1-\lambda^2-\beta^2)\cos u-\lambda\beta}
      {\sin^3 v}.
$$
The numerator is not identically zero. Split also at its zeros.

Translate a graph carrying $T$ selected points by each vector in $(-A)\times(-A)$, carrying along those points. The $h^2$ translates meet a set of at most $16 D_0^2$ points, namely
$$
 (A_i-p-A)\times(A_j-q-A).
$$
Distinct translates meet at most once, and two distinct points lie on at most one translate. Both facts follow from strict monotonicity of the difference of two distinct horizontal shifts on the common interval, by strict monotonicity of the derivative. Equal horizontal shifts give disjoint vertical translates, and points with the same horizontal coordinate cannot both be on one graph.

For completeness, $Y$ such translates and $X$ points give $O((XY)^{2/3}+X+Y)$ incidences. Join consecutive incident points on each translate. This gives a simple drawing with $E$ edges, at least the number of incidences minus $Y$, and with at most $Y^2$ intersecting pairs of edge interiors. These pairs have disjoint endpoints. Sample vertices independently with probability $p$, retain the induced drawing and delete one edge per intersection as needed to make it planar. Thus $p^2E\le3pX+p^4Y^2$ in expectation. Use $p=6X/E$ when $E>6X$, and otherwise the edge bound is immediate. This also allows several distinct edges to cross at a single nonvertex point.

It follows that $Th^2\ll D_0^{4/3}h^{4/3}+D_0^2+h^2$. Since $h\ge n'/k$ this proves (4), including the boundedly many pieces and exceptional points.

Choose maximizing unions simultaneously for all $N$ labels. Their pairwise overlaps are each bounded by four times (4). Overcount in their sum is at most the sum of pairwise overlaps. Therefore
$$
\begin{aligned}
 \sum_{i\le j} V_{ij}
 &\le D_0+O_C(n^{2/3}k^6+k^8)\le L+o(kn).
\end{aligned}
$$
Here $D_0\le L+O_C(n)$, $n^{-1/3}k^5=o(1)$ and $k^7/n=o(1)$. Setting $E_{ij}=V_{ij}-\max(m_i,m_j)/2\ge0$ gives
$$
 \sum_{i\le j}E_{ij}+\tfrac14\sum_{i<j}|m_i-m_j|=o(k^2 M),
 \tag{6}
$$
by expanding $2\max(m_i,m_j)=m_i+m_j+|m_i-m_j|$.

## 2. A common grid for almost all shells

Regard $E_{ij}$ as symmetric. Choose $i$ whose row sum of $E_{ij}+|m_i-m_j|$ is $o(kM)$, by (6). Thus $m_i=(1+o(1))M$ by comparison with the average, and for $k-o(k)$ indices $j\ne i$,
$$
 m_j=(1+o(1))M,\qquad V_{ij}=(1/2+o(1))M
 \tag{7}
$$
uniformly. For example, omit entries above $M$ times the square root of the row sum divided by $kM$ (the division is inside the root), keeping all entries if that sum is zero.

From now on take angular differences in the **circle group**. For any $j$ in (7) and any $p,q\in A_j$, the union
$$
 (A_i-p)\cup(A_i-q)
$$
has size at most $2V_{ij}$ by the cosine rule. Thus the intersection has size at least $2m_i-2V_{ij}=m_i-o(M)$. Equivalently, for each $x\in A_j-A_j$ at least $m_i-o(M)$ of the starts $t\in A_i$ have $t+x\in A_i$. In particular $A_j-A_j\subset A_i-A_i$. Interchanging the shells gives equality because the maximizing bound used both orientations.

Every $x$ in this common difference set now has more than half of $A_i$ as valid starts. For any two differences $x,y$ some start works for both, giving $x-y\in A_i-A_i$. Hence the difference set is a subgroup, the same for every $j$ in (7). This is the elementary small-difference argument, not a classification assumption. Its order $H$ satisfies
$$
 m_i\le H,\qquad H(m_i-o(M))\le m_i^2
$$
by counting ordered pairs, so $H=(1+o(1))M$. All elements of a subgroup of order $H$ are annihilated by $H$, so the subgroup is precisely $\mathcal H$.

Each $A_j$ from (7) lies in one coset, as does $A_i$. Rotate so that $A_i\subset\mathcal H$. If the coset of $A_j$ differs from its own negative, then for any pin $p\in A_j$ cosine is injective on $A_i-p$, since distinct residues have the same cosine only if they are negatives. This would give $V_{ij}\ge m_i$, contrary to (7). Thus the cosets are aligned.

Declare good **all** shells within one aligned coset with population strictly larger than $H/2$. Write $g$ for their number and $b=k-g$. By (7),
$$
 g\sim k,\qquad b=o(k),\qquad
 n_G=\sum_{\mathrm{good}}m_i\sim n,\qquad
 d=gH-n_G=o(n),\qquad n_B=n'-n_G=o(n).
 \tag{8}
$$
This alone does not control the other shells.

## 3. Torsion bound with arbitrary rotations

For a fixed label, angular differences in any one coset give points $z_0 x$ on the unit circle in complex notation, where $x$ is a root of unity and $|z_0|=1$. Consider two different labels and one coset for each, allowing arbitrary rotations $z_0,w_0$ (not necessarily roots of unity). The two length sets have **at most 44 common lengths, and at most 12 if both rotations are roots of unity**.

Indeed (5) gives a pair of roots of unity $(x,y)$ for each common length satisfying
$$
 w_0 y+(w_0y)^{-1}-\lambda\left(z_0x+(z_0x)^{-1}\right)-2\beta=0 .
 \tag{9}
$$
That pair determines the length. The Laurent polynomial is irreducible over $\mathbb C$ up to units: use $z=z_0x,w=w_0y$ and multiply by $w$. The discriminant in $w$ of the resulting monic quadratic, times $z^2$, is
$$
 (\lambda z^2+2(\beta-1)z+\lambda)
 (\lambda z^2+2(\beta+1)z+\lambda).
$$
The factors differ by $4z$, and neither vanishes at zero. A square in $\mathbb C(z)$ would thus require a double root in each, forcing $(\beta-1)^2=(\beta+1)^2=\lambda^2$, which positivity makes exactly the excluded matched case. The monic quadratic has constant coefficient one and is primitive, giving the Laurent irreducibility.

The Newton polygon is a diamond of area two whether $\beta$ vanishes or not. By the [main theorem of Beukers and Smyth, §4.1, p. 7](https://webhomes.maths.ed.ac.uk/~chris/preprints/beukers_smyth.pdf#page=7), a complex Laurent polynomial of Newton area $V$ has at most $22V$ cyclotomic points unless it has a factor $x^u y^v-\omega$ with integral $(u,v)\ne(0,0)$ and $\omega$ a root of unity. This exception is impossible: such a nonunit factor of the irreducible polynomial would be associated to it but have Newton area zero. Thus the bound is 44, uniformly in all radii and offsets.

If both offsets are roots of unity absorb them into $x,y$. Except at endpoints of $[|a-b|,a+b]\cap[|c-e|,c+e]$, a common length has neither coordinate equal to $\pm1$ and supplies four solutions by independent inversions. The at most two exceptional lengths supply at least one each. Thus $T$ common lengths give at least $4T-6$ solutions and $T\le12$. The argument counts zero when present.

## 4. From almost all to boundedly many exceptions

For each nongood shell $j$, use the $U_j$ signed cosets from the statement. Write $U=\sum_j U_j$, over nongood shells only. Let $0\le t\le U$ be an integer and select a total of $t$ such cosets across these shells, keeping their shell labels. For each good $i$ and selected coset on $j$, one can take at least $m_i$ distinct signed angular differences of actual site pairs in the corresponding difference coset. In detail, if the coset is occupied in $A_j$, pin one such site and subtract the angles of $A_i$. If only its negative is occupied, use a pin there and negate the resulting differences. Negation preserves length and the offset of $A_i$ is self-negative. For fixed $i,j$ the selected cosets therefore give disjoint residue sets before passing to cosines. If $t_j$ cosets were selected on $j$, they give at least $m_i t_j/2$ distances for label $ij$.

Two good shells have their full difference coset, since both are more than half full. This also holds for a self-pair. Each such label gives at least $H/2$ distances including possible zero. For $t\le k$ the chosen good-good and mixed lists use at most $g(g+1)/2+gt=O(k^2)$ cosets. Different labels have total pairwise overlap $O(k^4)$ by §3 applied coset by coset. Within one mixed label, the counting of signed residues already allowed for all coincidences. Therefore
$$
 4D\ \ge\ g(g+1)H+2n_G t-O(k^4).
 \tag{10}
$$
Here and below the error includes removing zero. Taking $t=\min(U,k)$ gives $U=o(k)$: indeed $4D\le(k+1)n'+O_C(n)$, while $g(g+1)H\sim kn$, $n_G\sim n$ and $k^4=o(n)$ by (1). Thus $t=o(k)$, so eventually $t=U$.

Let $b_1$ count the nongood shells with $U_j=1$. Each is aligned but has at most $H/2$ sites, since its single coset is self-negative. All other nongood shells have at most $U_j H$ sites, giving
$$
 n_B\le (U-b_1/2)H,\qquad U-b+b_1/2\ge U/2.
$$
The second inequality uses $U\ge b_1+2(b-b_1)$. Substitute $n_G=gH-d$ into (10) with $t=U$. Then
$$
\begin{aligned}
 4(D-L)
 &\ge (k+1-2U)d+g(2U-b)H-(k+1)n_B-O(k^4)\\
 &\ge (k+1-2U)d+
 \left[g(U-b+b_1/2)-(b+1)(U-b_1/2)\right]H-O(k^4)\\
 &\ge \tfrac{k}{2}d+\tfrac{k}{3}UH-O(k^4)
\end{aligned}
\tag{11}
$$
eventually, since $g\sim k$ and $b,U=o(k)$. As $D-L\le(C+1/2)n$, we have $d=O_C(H)$ and $U=O_C(1)$, whence $b=O_C(1)$ as well.

## 5. Counting the excess and resolving each shell

We now count **all** labels. Each good shell uses one coset, and the rest use at most $U$ in total. Hence every difference set comes from a combined total of $O_C(k^2)$ cosets, counted with labels. Different labels have total overlap $O_C(k^4)$ by §3. A positive length appearing for only one label occurs on at most $n$ unordered pairs from shells: on one shell its chord graph has degree at most two, while for different shells the bound is $2\min(m_i,m_j)\le n$. The center, when present, contributes only $k$ possibly affected lengths. This proves $D-K=O_C(k^4)$, also when a single label attains the threshold exactly.

For good-good labels the full coset gives between $H/2$ and $H/2+1$ distances by inversion orbits. A mixed label $ij$ with $i$ good has between $m_i U_j/2$ and $H U_j/2+1$ distances. The lower bound was proved in §4. For the upper bound, the $U_j$ shifted cosets form a negation-invariant union and negation fixes at most two residues. Finally all nongood-nongood labels together involve $O_C(1)$ cosets and hence $O_C(H)$ distances. Summing, using $d=O_C(H)$ and $U=O_C(1)$, gives
$$
 4K=g(g+1)H+2gHU+O_C(H+k^4).
 \tag{12}
$$
Here the loss of replacing $n_G$ by $gH$ is at most $2dU$. Because $H\sim n/k$ and $k^{15}=o(n)$ we have $k^4=o(H)=o(n)$. Now $n'=gH-d+n_B$, $b=O_C(1)$ and $n_B=O_C(H)$, so
$$
\begin{aligned}
 4(K-L)
 &=gH(2U-b)+(k+1)(d-n_B)+O_C(H)\\
 &=n\left(2U-b+\frac{d-n_B}{H}\right)+O_C(H).
\end{aligned}
$$
The second line uses $gH=n+O_C(H)$, $n/H=k+O_C(1)$ and $d-n_B=O_C(H)$. This proves (2). Conversely, given the structural bounds alone, $n=kH+O(H)$, and the same counting in this section gives $K=L+O(n)$.

For a nongood shell with $U_j=1$ the term $2U_j-1-m_j/H$ is at least $1/2$. For $U_j\ge2$ it is at least $U_j-1\ge1$. The error in (2) is $o(n)$, so under the first threshold no shell with $U_j\ge2$ can remain, and at most one with $U_j=1$ remains. The second threshold leaves none. This proves the two grid assertions, taking e.g. $C=1$ in the theorem.

In either case every label now uses one coset with torsion offset, so all pairwise overlaps cost at most $12\binom N2$. Thus $D-K\le12\binom N2+k$, and $D\le NH/2+N+k$. With no deficient shell all lists have size at least $H/2$, yielding $K\ge NH/2-B_k$. With just one deficient shell of size $m_*$, put $R=kH-n'$. Compared with $H/2$ per list, its mixed lists lose at most $(H-m_i)/2$ each by pinning on the deficient shell, and its self-list loses at most $(H-m_*)/2$. Thus the loss in the sum is at most $R/2$, and $K\ge NH/2-R/2-B_k$. Subtracting $L$ proves (3) and its improvement.

For the minima choose $H=\lceil n'/k\rceil$, use full aligned polygons and remove fewer than $k$ vertices in total. Each shell remains occupied eventually and $D\le NH/2+N+k=L+O(k^2)$. Therefore either kind of minimizer satisfies the stronger threshold, giving the lower bound $K\ge L-B_k$ and $kH-n'=O(k^3)$, as claimed.

## 6. Sharpness examples

Take $k-1$ shells filled by aligned regular $H$-gons, all at offset zero. Choose distinct positive radii throughout. Let $H$ tend to infinity fast enough that $k^{14}=o(H)$, so (1) holds. The following calculations omit the center; adding it changes $n$ by one, and the count estimates below still have the same error orders.

**At $1/4$.** Fill the last shell with **two** full $H$-gons at offsets $\pm\theta$, where $\theta/\pi$ is irrational. No finite system of the two allowed grids, of any order, can contain this example: some angular differences are irrational multiples of $\pi$. Here $n=(k+1)H$. The first $k-1$ shells give $k(k-1)/2$ lists of $H/2+O(1)$ lengths each. Each mixed list has $H$ lengths, since the two cosets are exchanged by negation, while the last self-list has $3H/2+O(1)$ from cosets with offsets $0,\pm2\theta$. Different labels overlap in $O(k^4)$ lengths in total by §3, and the same argument as in §5 bounds $D-K$. Hence
$$
 K=\frac{k(k-1)}4H+(k-1)H+\frac32H+O(k^4)
 =L+\frac n4+O(k^4).
$$

**At $1/8$.** Take $H$ even and on the last shell keep just the alternating vertices of the aligned polygon. Now $n=(k-1/2)H$. All lists except its self-list have $H/2+O(1)$ lengths; that list has $H/4+O(1)$. As before
$$
 K=\frac{NH}{2}-\frac H4+O(k^4)
 =L+\frac{k-1}{8}H+O(k^4)
 =L+\big(1/8+o(1)\big)n .
$$
No representation with all shells more than half full is possible. The difference group of any full shell has order $H$ and must be contained in that of the proposed grids. Their order would be a multiple of $H$, leaving the last shell at most half full. The stronger lower bound also fails here since $k^4=o(H)$.

**Checks.** Run `python3 -B verify.py` with assertions enabled and compare with [replay.txt](replay.txt). The finite checks include two-pin recovery, coset occupancy with non-torsion offsets represented in a free angular coordinate, counting with half-empty shells, the sharpness formulas and the powers in (4)–(6). These diagnostics do not prove the analytic estimates or verify the cited theorem.
