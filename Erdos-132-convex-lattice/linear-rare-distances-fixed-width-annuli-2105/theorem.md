# Linearly many rare distances in any fixed-width annulus

Let $n\ge2$ distinct planar points have minimum separation one. For some point $O$, possibly one of the sites, suppose all **positive** distances to $O$ belong to an interval of width $W\ge0$. There is no restriction on the number or angular distribution of the occupied radii. Call a positive distance rare if it is realized on at least one and at most $n$ unordered pairs, and write $R$ for the number of distinct rare distances.

**Theorem.** Put
$$
 \begin{gathered}
 K=\lceil 2W+2\rceil,\qquad B=1000K^2,\qquad
 \beta_j=B^{j-K-1}\quad (1\le j\le K),\\
 \lambda_1=\beta_1/10^6,\qquad
 \lambda_{j+1}=\frac{\beta_1}{10^7 K^6}\lambda_j
                   \quad (1\le j<K).
 \end{gathered}
$$
Then
$$
 R>\lambda_K n \quad\text{if}\quad n\ge n_0=\frac{1000 K}{\beta_1\lambda_K}.
 \qquad\text{In all cases}\qquad R\ge\frac{n}{n_0}.
$$
Thus for every fixed $W$ the lower bound is linear, with a coefficient at least $\exp(-O((1+W)^2\log(2+W)))$. This is a multiplicity statement, not just a count of distinct lengths. Width is measured in minimum-separation units. No assumption on the multiplicity of any specified rank is made. This does not prove the unrestricted [Erdős–Pach problem](https://www.erdosproblems.com/132) or a useful small-order cutoff.

**Idea.** A short angular interval spanning many sites forces many arrows across a cut if the lengths in a small bin are all rich and most sites have almost full outdegree. A pin of excess outdegree, on the other hand, has a list of close targets. In a wider window the induction hypothesis forces almost every site in a tested sector onto one of a few perpendicular bisectors of that list. This gives both a cut carrying very few arrows and a bound on the number of pins of excess degree. The two cut counts then contradict conservation of arrows. The proof below is self-contained, including the first-point bisector count (a version with exceptions of the large-list argument in [2103, Lemma A](../annular-bad-step-array-scarcity-2103/theorem.md)); no classification of squared-distance arrays is needed.

## 1. Scales and packing

For the all-orders fallback, the diameter is rare. Indeed a diameter pair uniquely realizes the extreme projections in its direction, by equality in the projection bound. It persists as extreme pair on an open interval of directions. Over half a turn these unordered extreme pairs change only at edge normals of the convex hull modulo $\pi$, so the number of diameter pairs is at most the number of hull vertices. For collinear sets it is one. Therefore it suffices to prove the first conclusion.

Assume $n\ge n_0$ and, toward contradiction, $R\le\lambda_K n$. Put $r$ equal to the least positive radius. There are $N\ge n-1$ positive sites. Angles on the circle are in radians; equal angular positions are counted with site multiplicity. For each $j$ let $h_j$ be the least width of a closed angular arc containing at least $\lceil\lambda_j n\rceil$ positive sites. Such a minimum exists by finiteness. We will use
$$
 r\ge\frac n{10K}\ge\frac{100K}{\beta_1^2},\qquad
 0<h_K\le h_j\le h_1\le 4\pi\lambda_1,\qquad
                    rh_K>\frac{100}{\beta_1}.                 \tag{1}
$$

Split the radial interval into $K$ subintervals of width at most $1/2$, assigning shared endpoints once. Two sites within one subinterval at minor angle $\theta$ have squared distance at most $1/4+(r+W)^2\theta^2$. Some subinterval contains at least $N/K$ sites, so summing its angular gaps gives $r+W\ge(N/K)\sqrt3/(4\pi)>N/(8K)$. This implies the first inequalities of (1) by the stated size assumption, $W\le K/2$ and $\lambda_K\le\lambda_2=\beta_1^2/(10^{13} K^6)<\beta_1/K$. In particular $W/r<.01$. Angular averaging gives $h_1\le4\pi\lambda_1$, since the mean number of sites in such an arc is $2\lambda_1 N\ge\lambda_1 n$. In an arc attaining $h_K$ one subinterval has at least $\lambda_K n/K\ge1000/\beta_1$ sites. Hence
$$
       (r+W)h_K\ge(\lambda_K n/K-1)\sqrt3/2,
$$
which gives the remaining claims of (1). Every angular arc of width strictly less than $h_j$ contains fewer than $\lambda_j n$ sites, by the definition with ceiling.

Define the closed windows and bin widths
$$
             I_j=[100rh_j,\,\beta_j r],\qquad
             \delta_j=B\beta_j/16 .
$$
In particular $\delta_K=1/16$. Each window contains only lengths greater than $W$ and less than $r$. Orient a pair of length in such a window forward, meaning counterclockwise along its shorter arc. Both sites have positive radius, and the angular separation $\omega$ is neither zero nor $\pi$. Throughout $I_j$,
$$
                       50 h_j<\omega<2\beta_j .                \tag{2}
$$
Indeed, its length $H$ satisfies $2r\sin(\omega/2)\le H\le W+(r+W)\omega$; use (1) and $\beta_j\le1/(1000K^2)$.

## 2. Capacity on each side of a pin

For any pin $X$, on either side separately, consider targets at lengths in $I_j$ belonging to a single closed bin (real interval) of width at most $\delta_j$. There are at most $K$ targets. We give additional details needed for comparing a target list from a different pin.

Write $x,y$ for the pin and target radii. The outward radial component at $X$ is
$$
       P=\frac{y^2-x^2-H^2}{2x},\qquad
       \frac{|P|}{H}\le\frac W H+\frac{H}{2r}\le K\beta_j ,
$$
using $|y-x|\le H$ and (1). The absolute tangential component is $T=\sqrt{H^2-P^2}$; its sign before taking absolute values is fixed on the chosen side. The radial span of the targets is at most
$$
               W(1+W/r)+\beta_j\delta_j < .51K .
$$
On the convex cone $|P|\le K\beta_j H$, $H>0$, the absolute partial derivatives of $T$ with respect to $H,P$ are at most $2,2K\beta_j$. Thus the tangential span is at most
$$
                  2\delta_j+2K^2\beta_j<3\delta_j .
$$
Any two targets are less than $K$ apart and their radial components differ by at least $\sqrt{1-9\delta_j^2}>.9$ by minimum separation. This precludes $K+1$ targets. In particular a **fixed** length in $I_j$ has at most $2K$ targets at any pin, whether rich or rare.

Ordered by increasing component $P$, all forward differences within the target list make positive dot products with one another: their radial components exceed $.9$ and their absolute tangential components are below $3/16$. Consequently the distances from the first member to successive members strictly increase, starting at zero, by expanding squared norms after adding a forward stride. The first member lies on **none** of the perpendicular bisectors of pairs in the list.

## 3. Inductive assertion and comparison

We prove the following by downward induction from $j=K$ to $j=1$:

> No $j$ distinct rich lengths (each on more than $n$ pairs) in $I_j$ have total spread at most $\delta_j$.

For $j=K$, such a bin would give more than $Kn$ oriented pairs despite the outgoing capacity $K$. Now assume the assertion at $j+1$ and suppose there is such a bin at $j$. Use arrows for all oriented pairs at the chosen $j$ lengths. There are more than $jn$ arrows. At any pin having more than $j$ outgoing arrows select a list $T$ of $j+1$ outgoing targets in the order of §2. The same construction may be made for incoming arrows. Write $Y$ for the first site of the list and
$$
       \beta=\beta_{j+1},\qquad h=h_{j+1},\qquad
                    p=\binom{j+1}{2}\le K^2/2 .
$$

**Comparison.** For any positive site $V$ at minor angular separation $\theta$ from $Y$ with
$$
                    200h\le\theta\le \beta/3 ,                \tag{3}
$$
the lengths from $V$ to the entire list are in $I_{j+1}$ and have total spread less than $\delta_{j+1}$.

In fact $H=|VY|$ satisfies $150rh\le H\le\beta r/2$ by the angular length bounds of §1 and (1), using $\sin z\ge z-z^3/6$. Changing $Y$ to any $Z\in T$ changes this by at most $K$, which preserves membership in $I_{j+1}$. For the sharper spread, transfer the common pin's tangent to $Y$: by (2) the rotation costs at most $2K\beta_j$ in the tangential component of $YZ$. Thus at $Y$ that component has absolute value below $3\delta_j+2K\beta_j$. The unit direction of $YV$ has absolute radial component at most $K\beta$ by §2. Projection along $YV$ and the squared-norm expansion give
$$
 \begin{aligned}
 \big||VZ|-|VY|\big|
 &\le 3\delta_j+2K\beta_j+K^2\beta+\frac{K^2}{2H}\\
 &<4\delta_j+2K^2\beta<\delta_{j+1}/3 .
 \end{aligned}
$$
Here $H\ge1/\beta$ and $\delta_{j+1}=B\beta/16=B\delta_j$. For the norm estimate, the projection gives a lower bound on the norm, and the tangent-line bound on the square root gives the upper bound. This proves the comparison.

If a site satisfying (3) lies on no bisector of a pair in $T$, those $j+1$ lengths are distinct. By induction at least one is rare. For a fixed member of $T$ and a fixed rare length in $I_{j+1}$ there are at most $2K$ such sites by §2. Thus altogether at most $2K^2R$ exceptions of this kind occur, **per list**. The sites with angle below $200h$ in either direction number at most $801\lambda_{j+1}n$ by partitioning an arc of width $400h$ into 801 shorter-than-$h$ pieces. Consequently among all positive sites of angular separation at most $\beta/3$ from $Y$, all but at most
$$
       E=1000\lambda_{j+1}n+2K^2R
                  \le300K^2\lambda_{j+1}n                      \tag{4}
$$
lie on the union of the $p$ bisectors. We have $E\ge K^2$ by $n\ge n_0$. This argument does not require any prior restriction on the number of pairs realizing the diameter: it counts that length as rare when applicable.

## 4. Counting pins of excess degree

Fix the outgoing direction first. Partition the circle into $\lceil40/\beta\rceil\le41/\beta$ equal sectors, assigning boundary points once. Each sector has width less than $\beta/3$. Within a sector count **distinct first sites** of selected lists. If nonempty, choose a reference list whose first site is in that sector. By (4) at most $E$ of the first sites are off its $p$ lines.

For a reference line $\ell$ containing some such first site, take a selected list $U$ with its first site on $\ell$ in the sector. By §2 none of the bisectors of $U$ equals $\ell$. By (4) applied to $U$, all but at most $E$ of the first sites on $\ell$ in the sector belong to those bisectors, giving at most $p$ more by line intersection. Thus the number of distinct first sites in the sector is at most
$$
                   E+p(E+p)\le2K^2 E .
$$
No disjointness of the lists is required. A given first site is a target of at most $K$ pins by the incoming bound of §2. Therefore, including the sector count and (4), at most
$$
        (41/\beta)\,2K^3 E
           \le\frac{24600 K^5}{\beta_1}\lambda_{j+1} n
$$
pins have outdegree exceeding $j$. The same proof works with both directions exchanged.

Let $d^+,d^-$ denote outdegree and indegree, with zero for a selected center. Multiplying by $K$ bounds the aggregate positive excess in either direction:
$$
      \sum_{X}(d^\pm(X)-j)_+ < .003\lambda_j n ,
$$
since $24600/10^7<.003$. In either direction the sum of degrees exceeds $jn$, so the aggregate shortage $\sum_X(j-d^\pm(X))_+$ obeys the same bound. In particular
$$
                 \sum_X|d^+(X)-d^-(X)|<.012\lambda_j n .        \tag{5}
$$

## 5. Two angular cuts

For any angle $t$ not a site direction, let $F(t)$ count arrows whose forward angular arc contains $t$. Between two such cuts $t_1,t_2$, the change $F(t_2)-F(t_1)$ equals the sum of $d^+-d^-$ over positive sites in the counterclockwise interval from $t_1$ to $t_2$. Indeed each arrow starts once and ends once, and tied starts and ends are added together. This works across the angular seam. Thus (5) bounds the difference in absolute value.

**Sparse cut.** At least one pin has more than $j$ outgoing arrows. Use its list and first site $Y$ as in §3. In the forward arc of width $\beta/4$ starting at $Y$, all but at most $E$ sites are on its $p$ lines. Each line meets the closed annulus in at most two segments, each of length at most
$$
                  2\sqrt{(r+W)^2-r^2}<3\sqrt{rK}.
$$
For a line missing the inner open disk this is the outer chord bound. Otherwise subtract the two half-chord lengths on each side, bounding their difference by the square root of the difference of their squares. A segment not through $O$ has angular span at most $\pi$ determined by its endpoints (constant on a radial segment). The span is at most $\pi/(2r)$ times its length by the chord inequality. Thus each segment projects to an angular interval of width below $5\sqrt{K/r}\le\beta_1$ by (1). Each such interval intersects the chosen arc in at most one interval since their widths sum to less than a full turn.

Removing at most $2p$ such intervals leaves total width at least
$$
              \beta/4-K^2\beta_1\ge\beta/4-K^2\beta_j
                      >\beta/5 .
$$
There are at most $K^2+1$ remaining intervals, so one has width more than $4\beta_j$ by $\beta=B\beta_j$. Choose a cut whose preceding $2\beta_j$ radians are inside that interval, avoiding all site directions. Every crossing arrow starts among the at most $E$ exceptions by (2). At this cut
$$
             F\le K E\le300K^3\lambda_{j+1}n<.003\lambda_j n .
$$

**Dense cut.** Take an arc attaining $h_j$ and choose a cut just after it, less than $h_j$ farther and off all site directions. Every outgoing arrow from a site of that closed arc crosses the cut, since it advances by more than $50h_j$ by (2). The bound on the aggregate outgoing shortage gives
$$
                  F\ge j\lambda_j n-.003\lambda_j n .
$$
The two cut values contradict (5). This finishes the induction.

## 6. Forcing many distinct rare lengths

At $j=1$ no rich length in $I_1$ is possible under the standing contradiction hypothesis. Partition the circle into $\lceil40/\beta_1\rceil$ equal sectors. One contains at least $N\beta_1/41>n\beta_1/100$ sites. Choose its first angular site as pin, breaking ties arbitrarily. Exclude all sites less than $200h_1$ ahead, including ties. There are at most $801\lambda_1 n$ excluded by the same short-arc packing as in §3. Every remaining site of the sector is between angles $200h_1$ and $\beta_1/3$ ahead; its distance from the pin belongs to $I_1$ by the angular estimates of §3. These are all rare. The fixed-label capacity on this one side is at most $K$, so
$$
       R\ge\frac{\beta_1 n/100-801\lambda_1 n}{K}>\lambda_K n ,
$$
where $K\ge2$ and $\lambda_K\le\lambda_1/(10^7K^6)$ suffice for the last inequality. This is the desired contradiction. $\square$

The last pin is chosen under a hypothesis on the **total** number of rare labels, which has just been contradicted. The theorem is not an unconditional pinned linear rarity assertion.

**Reproduction.** The proof is analytic. The companion rational checker verifies numerical margins after elementary monotone reductions and tests the angular cut identity with ties and wrap. Run `python3 -IB verify.py` and compare with [replay.txt](replay.txt).
