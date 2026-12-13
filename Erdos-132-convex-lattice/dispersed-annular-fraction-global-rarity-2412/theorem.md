# A dispersed annular fraction forces globally rare distances

For a set $S$ of $n$ distinct planar points, scale the minimum separation to one. Write $D$ for its number of distinct positive distances, $\mu(d)$ for the number of **unordered pairs of the entire set** at distance $d$, and
$$
 K=\#\{d:1\le\mu(d)\le n\}.
$$
Thus $K$ counts distinct globally rare lengths, not pairs or pins. A realized length with $\mu(d)>n$ is rich. Write $H$ for the largest number of sites on one positive-radius circle.

Fix $0<\rho\le1$ and $W\ge0$. Consider any sequence with $n\to\infty$. Suppose that for each $n$ a subset $Y\subseteq S$, $|Y|\ge\rho n$, is contained in
$$
              R-W\le |y-a|\le R,
\qquad
 B=\sup_{b\in\mathbb R^2}\#\{y\in Y:|y-b|\le\sqrt R\}=o(n).
\tag{A}
$$
Here $R>0$, $a$ and $Y$ may all vary. The last condition means $B/n\to0$, uniformly over disk centers, not merely for each fixed center. The remaining points need not be near this annulus.

**Theorem 1 (global count).** Under (A), eventually
$$
                              K\ge n/2-2 .
$$
In particular this holds with the annulus condition and $R=o(n^2)$ in place of the disk condition: $R/n^2\to0$ suffices. There is no upper bound on the diameter of $S$. A regular $n$-gon has $R=1/(2\sin(\pi/n))$ after scaling and $K=\lfloor n/2\rfloor$, so the leading coefficient cannot be increased.

**Theorem 2 (inverse and contact counts).** Fix also $C\ge1$. Under (A), if $D\le Cn$, then eventually a circle about some $o$ contains at least $\eta n$ sites, and **all** sites except possibly $o$ lie on $k\le k_0$ positive-radius circles centered at $o$, where
$$
 c=\frac{\rho}{48(1+\lceil 10W\rceil)},\qquad
 b_0=\frac{3c^3}{16C^3},\qquad \eta=\frac{c b_0^2}{64},
 \qquad k_0=\left\lfloor\frac{2C}{\eta}\right\rfloor .
\tag{B}
$$
The resulting center need not be the witness $a$. Moreover
$$
 D-K=O_C(n^{2/3}),\qquad
 K\ge (k+1)(n-1)/4-O_C(n^{2/3}).
$$
At most $O_{C,\rho,W}(n^{5/3})$ unordered pairs have rich length. Every pin $u\in S\setminus\{o\}$, including every such pin outside $Y$, sees at least $n/(4k_0)$ **distinct globally rare** lengths. The pin and pair conclusions here require the budget $D\le Cn$.

These are asymptotic statements along the indicated sequences, with no evaluated onset. They concern [Erdős–Pach #132](https://www.erdosproblems.com/132), not the unrestricted all-orders conjecture. The [whole-annulus theorem 2121](https://github.com/blakestone-x/math/blob/66e2d9fdffd8275c96a2d818e47476ae1ee4864f/Erdos-132-convex-lattice/effective-many-pins-fixed-width-annuli-2121/theorem.md) has no dispersion requirement, gives a finite threshold and controls short lengths, but requires every noncentral site in the band. The [convex-subset theorem 1997](https://github.com/blakestone-x/math/blob/66e2d9fdffd8275c96a2d818e47476ae1ee4864f/Erdos-132-convex-lattice/two-anchors-eleven-twelfths-1997/theorem.md) requires a large strictly convex subset. Our argument allows both outliers and nonconvexity. It adapts the triple-profile method of [Davis](https://itsdavis.com/solved-conjectures/results/fishburn-polygon-rigidity/proof/), [1989 §1](https://github.com/blakestone-x/math/blob/66e2d9fdffd8275c96a2d818e47476ae1ee4864f/Erdos-132-convex-lattice/weighted-frames-fifteen-sixteenths-1989/theorem.md) and [1640 §§1–4](https://github.com/blakestone-x/math/blob/66e2d9fdffd8275c96a2d818e47476ae1ee4864f/Erdos-132-convex-lattice/rare-distance-quarter-power-growth-1640/conics.md). The replacement for strict convexity is a short/long displacement estimate for a selected sector. No priority claim is made.

## 1. Cutting a sector without requiring convex position

We have $R\to\infty$ by packing disjoint open disks of radius $1/2$ around the sites of $Y$. Thus eventually $R>W$. Partition the radial interval into $1+\lceil 10W\rceil$ parts of width at most $1/10$ and the directions into twelve sectors of angle $\pi/6$, assigning ties once. For $W=0$ use one radial part. Some cell contains $M\ge4cn$ sites. Order them by increasing angle, with a continuous choice of argument on the sector. Angles cannot tie by minimum separation.

Every forward chord makes angle less than $\pi/6$ with the tangent in the increasing direction at the sector midpoint. Indeed, putting both endpoints at the smaller radius gives a forward chord along the tangent at their mean angle, at most $\pi/12$ from the reference tangent. The change of vector has norm at most $1/10$ while the original length is at least one. Thus the change of angle is at most $\arcsin(1/10)<\pi/12$. In particular forward chords have pairwise positive dot products, and for every increasing triple $p,q,s$,
$$
                   |s-p|>\max(|q-p|,|s-q|).
$$
The projection along the reference tangent increases by at least $1/2$ per site. Consequently every disk of radius $\sqrt R$ contains at most $1+4\sqrt R$ points in **each** cell. Summing over the bounded number of cells proves the stated automatic dispersion when $R=o(n^2)$.

Retain the chosen cell. The following facts hold for all its subsets.

* A line carries at most $2B$ sites. If the radial interval is $[r_1,r_2]$, its intersection with a line is covered by at most two intervals each of length at most $2\sqrt{r_2^2-r_1^2}\le 2\sqrt{R/5}<\sqrt R$. This follows by cutting the two concentric disks on that line, using $\sqrt{a+b}-\sqrt a\le\sqrt b$ when the inner disk is crossed.
* Each site has at most $B$ sites, itself included, at distance at most $\sqrt R$. Each fixed displacement $v$ with $|v|>\sqrt R$ occurs on at most $B$ ordered pairs. Indeed, for two starts $x,y$ with ends $x+v,y+v$, subtracting the two changes of squared radius gives
$$
 |(x-y)\cdot v|\le r_2^2-r_1^2\le R/5.
$$
For distinct starts the absolute dot product is at least $|x-y|\,|v|/2$ by the chord cone (reverse either chord if needed). Hence all starts have diameter at most $2\sqrt R/5$.
* For a subset $U$ write $r_U(v)=\#\{x\in U:x+v\in U\}$. Then
$$
                            \sum_v r_U(v)^2\le2B|U|^2.            \tag{1}
$$
For short displacements the sum of multiplicities is at most $B|U|$ and each is at most $|U|$; for long ones the corresponding bounds are $|U|^2$ and $B$.

## 2. A positive mass of common three-distance profiles

For the inverse theorem assume $D\le Cn$. Set $m=\lfloor(M-2)/2\rfloor\ge cn$ eventually. Take the first $m+2$ cell sites as anchors and the next $m$ as the pin set $X$. For each $1\le i\le m$ take the consecutive triple starting at anchor $p_i$ and write $F_i(x)$ for the ordered triple of squared distances from $x\in X$ to those anchors. Its entries strictly decrease, and for each $i$ the first entry increases strictly along $X$. Thus $F_i$ is injective on $X$.

For a fixed pin the sum over $i$ of the spans $s$ of the three ranks in the full increasing list of $D$ squared distances is at most $2D$: each adjacent rank drop is used at most twice. With $T=4D/m$, the weights $(1-s/T)_+$ of all $m^2$ occurrences therefore sum to at least $m^2/2$. The sum of squared weights over distinct possible profiles is at most
$$
 D\sum_{s\ge2}(s-1)(1-s/T)_+^2
 \le D\int_0^T x(1-x/T)^2\,dx=DT^2/12
$$
by comparison on $[s-1,s]$ for $s\le T$. There are at most $D$ first ranks and $s-1$ middle choices. Cauchy–Schwarz on profile multiplicities yields
$$
 \mathcal E=\sum_{i,j}|F_i(X)\cap F_j(X)|
          \ge\frac{3m^6}{16D^3}\ge b_0m^3.                    \tag{2}
$$

Two ordered anchor triples have the same shape when congruent, allowing reflection. For different shapes the common profiles number at most $H+o(m)$ uniformly. To see this, translate the first anchor of each triple to zero. For other anchors $u,v$ and translated pin $x$, a profile gives
$$
 |x|^2,\qquad \delta_u=|u|^2-2u\cdot x,\qquad \delta_v=|v|^2-2v\cdot x .
$$
For two noncollinear triples the two differences give an invertible affine relation $x'=Lx+t$ between matched pins. The equality $|Lx+t|^2=|x|^2$ is a nonzero polynomial constraint of degree at most two: an identity would force $t=0$ and $L$ orthogonal, and the two differences would then give congruence. A nonzero quadratic containing a line factors into at most two lines, and one containing a circle is a multiple of its equation (translate the center to zero and compare angular coefficients). The respective caps are $4B$ and $H$. On a remaining degree-two curve, $h$ sites give $\gg h^{4/3}$ distances by [Pach and de Zeeuw, Theorem 1.1](https://arxiv.org/pdf/1308.0177#page=2), uniformly in the curve. Thus $h=O(D^{3/4})=o(m)$; lower-degree, empty or singleton loci cause no problem.

For a collinear triple $v=\tau u$ with $\tau\notin\{0,1\}$, its relation is
$$
                       \delta_v=\tau\delta_u+\tau(\tau-1)|u|^2.
$$
For a noncollinear other triple this imposes a proper line on its pins. For two collinear triples the relations either coincide, giving equal $\tau$ and $|u|$ and hence congruence, or have at most one common value of $\delta_u$, again forcing a line when there is a match. This proves the uniform bound.

## 3. Direct frames, including ties of orientation

Within each shape normalize each ordered triple by the **direct** isometry $h_i(z)=A_i(z-p_i)$ taking the first anchor to zero and the second to the positive horizontal axis. Split the shape into classes by the normalized third anchor (at most two choices). Write
$$
                  E_*=\sum_{\text{classes }I}\ \sum_{i,j\in I}
                             |h_iX\cap h_jX|.
$$
At a fixed shape and fixed profile, its occurrences have at most four types: the normalized third anchor and the normalized pin, the latter having at most two choices by the first two circles. The square of their total count is at most four times the sum of squared type counts. These latter squares contribute to $E_*$, since profiles are injective at an anchor triple and normalized pin equality in a class determines the profile. This also handles collinear anchors or a pin on the edge line. By §2,
$$
                  b_0\le H/m+4 E_*/m^3+o(1).                    \tag{3}
$$

For $z\in X$ and $k\in I$ let $N_{zk}$ count $i\in I$ with $h_i z\in h_k X$. Then $\sum N_{zk}=E_*$ and
$$
                   E_*^2\le m^2 S_*,\qquad S_*=\sum_{z,k} N_{zk}^2.
$$
In a class $I$ of size $t$ a term indexed by $i,j,k,z$ supplies an input $h_k^{-1}h_j z\in X$ carried into $X$ by $h_k^{-1}h_i h_j^{-1} h_k$. For fixed $i,j,k$ this input is injective in $z$.

If $A_i=A_j=A$, the map is translation by $A_k^{-1}A(p_j-p_i)$. For fixed $k$ and $U=\{p_i:i\in I,\ A_i=A\}$, the cost is at most
$$
                    \sum_v r_U(v) r_X(A_k^{-1}A v)
                       \le 2B |U|m
$$
by (1) and Cauchy–Schwarz. Summing over angles and $k$ costs at most $2Bt^2m$, including the diagonal.

If $A_i\ne A_j$, then $h_i h_j^{-1}$ is a nonidentity rotation with a unique center $w$. At $w$ partition the indices of $I$ into fibers by $y=h_k^{-1}w$. Each fiber lies, via its first anchors, on the circle about $y$ of radius $|w|$; at $w=0$ the fibers are singletons. A fiber therefore has size at most $H$. Distinct indices in a common fiber give exactly a pair producing center $w$: the direct relative isometry fixes $w$ and cannot be the identity because the first anchors are distinct.

Call fibers larger than $2\sqrt t$ large. Let $L_w$ sum their sizes at $w$ and $L=\sum_w L_w$. Two different fibers, indexed by $(w,y)$, intersect in at most one index, since agreement of two inverse frames at two distinct inputs would make them identical. There are at most $L/(2\sqrt t)$ large fibers. Counting their intersections by Cauchy–Schwarz on the $t$ indices gives
$$
                       L^2/t\le L+L^2/(4t),\qquad L\le2t .
$$
Thus pairs $i,j$ in large fibers cost at most $\sum_w H L_w\,tm\le2H t^2m$. Pairs in small fibers with $k$ in a large fiber cost at most $\sum_w 2t^{3/2} L_w m\le4t^{5/2}m$.

For the remaining terms let $E_w^s$ count ordered distinct pairs in common small fibers at $w$. We have
$$
              \sum_w E_w^s\le t^2,\qquad
              \sum_w(E_w^s)^{3/2}\ll t^{5/2}.                   \tag{4}
$$
The second is [1640, incidence bound (I3)](https://github.com/blakestone-x/math/blob/66e2d9fdffd8275c96a2d818e47476ae1ee4864f/Erdos-132-convex-lattice/rare-distance-quarter-power-growth-1640/incidences.md#3-a-bound-on-small-inverse-frame-classes), for $t$ direct isometries with distinct preimages $p_i$ of zero. To recall its input: the inverse frames are complex lines $y=\beta w+\gamma$, $|\beta|=1$. Rotate $y$ by a common phase avoiding slope $-1$, then take coordinates $y+w,-\mathrm i(y-w)$, making all slopes real. Applying a common generic real-linear functional to both coordinates preserves distinct lines and distinct intersection points. The real line incidence bound gives $O(t^2/a^3+t/a)$ fibers of size at least $a\ge2$. For sizes $a_j$ of small fibers at a fixed $w$, Cauchy–Schwarz or the weighted power-mean inequality gives $(E_w^s)^{3/2}\le\sqrt t\sum_{j:a_j\ge2}a_j^{5/2}$. Summing dyadically up to $2\sqrt t$ gives (4).

Fix $i,j$ producing $w$. For each $k$ in a small fiber, let $F_k^*$ be the set of inputs in $X$ carried into $X$ by its conjugate rotation. Put $Z=\sum_{k\ {\rm small}}|F_k^*|$. By Cauchy–Schwarz, $Z^2/m$ is bounded above by the number of triples $(x,k,l)$ with $x$ in both domains. These rotations have the same nonzero angle and centers $h_k^{-1}w$, so their outputs on a common input differ by a fixed displacement. If its length exceeds $\sqrt R$, there are at most $B$ inputs for fixed $k,l$, by injectivity and §1. This costs at most $Bt^2$.

For displacements of length at most $\sqrt R$ fix $x$ and weight each output in $X$ by its number of contributing indices $k$. Distinct centers give distinct outputs at a common input, since identity minus the common rotation matrix is invertible. The sum of squared weights is at most the sum of squared small-fiber sizes, at most $t+E_w^s$. Each output has at most $B$ short neighbors, itself included. Using $2ab\le a^2+b^2$ for each ordered neighboring pair bounds the cost by $B(t+E_w^s)$ per input. Therefore
$$
                 Z^2/m\le Bt^2+Bm(t+E_w^s),\qquad
                 Z\le m\sqrt B\sqrt{2t+E_w^s}.
$$
Multiplying by $E_w^s$ and summing via (4) costs $O(m\sqrt B\,t^{5/2})$.

Summing all terms over classes, $\sum t=m$ and $B=o(m)$ give
$$
 S_*\le 2Bm^3+2Hm^3+4m^{7/2}+O(\sqrt B\,m^{7/2})
       =2Hm^3+o(m^4).
$$
Combining this with (3) gives
$$
                          b_0\le H/m+4\sqrt{2H/m}+o(1).
$$
If $H/m<b_0^2/64$ infinitely often, the right side is at most $b_0^2/64+b_0/\sqrt2+o(1)<b_0$ eventually on that subsequence, since $0<b_0\le1$. This proves $H\ge\eta n$.

## 4. Global multiplicities and arbitrary outside points

Apply [1978, Theorem A](https://github.com/blakestone-x/math/blob/66e2d9fdffd8275c96a2d818e47476ae1ee4864f/Erdos-132-convex-lattice/heavy-circle-linear-rarity-1978/theorem.md) with circle fraction $\eta$ and budget $C$ to get $k\le\lfloor2C/\eta\rfloor$ occupied positive shells about the center $o$ of the heavy circle, with no omission except possibly $o$. In [1799, Theorem (1)](https://github.com/blakestone-x/math/blob/66e2d9fdffd8275c96a2d818e47476ae1ee4864f/Erdos-132-convex-lattice/heavy-circle-shell-structure-1799/theorem.md) take $\delta=1/8$, permissible since $\eta n\ge n^{7/8}$ eventually, and the same budget. Applied about that same center, it gives
$$
                     L:=D-K=O_C(n^{2/3}),\qquad
                     K\ge(k+1)(n-1)/4-O_C(n^{2/3})
$$
after dropping its nonnegative imbalance term. This step concerns the **whole set**, not the distance list of $Y$.

For a pin $u\ne o$ any one length has at most two targets on each shell: its circle about $u$ cannot coincide with one about $o$. Excluding $o$, each noncenter pin thus has at most $2kL$ rich neighbors, and at least $(n-2-2kL)/(2k)\ge n/(4k_0)$ distinct globally rare lengths eventually. Counting rich pairs with neither endpoint at $o$ and then all pairs touching $o$ gives at most $knL+n=O_{C,\rho,W}(n^{5/3})$. This proves Theorem 2.

For Theorem 1, whenever $D>n$ fewer than $n/2$ lengths are rich by the pair budget $\binom n2/(n+1)$, so $K>n/2$. On the remaining subsequence apply Theorem 2 with $C=1$. If $k\ge2$ its leading coefficient is at least $3/4$. For $k=1$ a noncentral pin sees at least $(n-2)/2$ distinct positive chords on its circle, each occurring there at most $n$ times by the degree-two bound. Only the shell radius can be made rich by adding a center. Hence $K\ge n/2-2$, as claimed.

## 5. Scope checks

* Dispersion cannot simply be deleted from the inverse theorem. A unit-spaced arithmetic progression of $n$ points centered on the horizontal axis fits an annulus of width one with center $(0,-(R-1))$ and $R=(n-1)^2/8+1$ for $n\ge2$: the largest squared radius is $(R-1)^2+(n-1)^2/4\le R^2$. Here $D=K=n-1$ and no bounded number of circles can cover the line points. This obstructs the inverse, not the global count.
* An annular fraction need not supply a large strictly convex subset. Among integer lattice sites in $[-N,N]^2$ with $\max(|x|,|y|)\ge N/2$, some radial band of width one contains $\Omega(N)$ sites by pigeonholing. Take these as $S$, with $n=\Omega(N)$ and $R=O(N)$ before scaling (minimum separation at least one). Any strictly convex $m$-gon on them has perimeter $O(N)$ by summing absolute horizontal and vertical changes along its boundary. Its oriented edge vectors are distinct nonzero lattice vectors. Only $O(T^2)$ such vectors have length at most $T$ for $T\ge1$, so the perimeter is $\Omega(m^{3/2})$ by taking $T$ a small constant times $\sqrt m$. Thus $m=O(n^{2/3})$. Scaling can only decrease the width and outer radius. This example separates geometric hypotheses, not the resulting distance bounds.

**Diagnostics.** Run `python3 -IB verify.py` and compare [replay.txt](replay.txt). These exact finite checks illustrate the estimates; no finite experiment establishes the asymptotic claims.
