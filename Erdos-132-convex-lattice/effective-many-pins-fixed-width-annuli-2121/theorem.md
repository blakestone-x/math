# Polynomial dependence on annulus width for many pins and many globally rare distances

Normalize the minimum separation of $n$ planar sites to one. A **rare** length is one occurring on between one and $n$ unordered pairs of the whole set; a realized length with more occurrences is **rich**. About an arbitrary origin $O$, let the least positive radius be $r$ and all positive radii belong to $[r,r+W]$, $W\ge 0$. The origin may be selected; write $S^+$ for the positive sites. For $0<\beta\le 1$ put
$$
                          P=10^6(W+1)/\sqrt\beta.
$$

**Theorem.** If $n\ge P^{25}$, then at least $n^2/P^{15}$ unordered pairs in $S^+$ have globally rare length **strictly below** $\beta r$. At least $n/P^{17}$ positive sites each see at least $n/P^{17}$ distinct such lengths.

In particular $\beta=1$ gives the cutoff $[10^6(W+1)]^{25}$ and the range $H<r$. The estimates are deliberately loose. For fixed width and any fixed $\beta>0$ in this range they give a positive proportion of pins each seeing linearly many globally rare distances. They also apply with varying width or length fraction, without regularity or spacing assumptions on the occupied radii. We give a finite, self-contained argument. No statement about every pin or about unrestricted planar sets is intended.

## 1. Elementary local bounds

Write
$$
 M=50(W+1),\quad C=12000(W+1)^2,\quad
 \varepsilon=P^{-4},\quad \delta=P^{-2},\quad \eta=P^{-3}.
$$
In particular $C\le\beta P^2/10^6$, $\beta\ge P^{-2}$ and $P\ge10^6$. Throughout assume $n\ge P^{25}$. Disjoint open disks of radius $1/2$ around the positive sites give $r\ge P^{24}$. In detail $r\le W+1$ is excluded by the outer disk bound $n-1\le4(r+W+1/2)^2$; otherwise the annulus area bound is $n-1\le4(W+1)(2r+W)\le12(W+1)r$. Also there are at most $(2M+1)^2<C$ sites within distance $M$ of any point.

For $0<H<r$ set $t(H)=2\arcsin(H/(2r))<\pi/3$. A positive pair of length $H$ and minor angular separation $\omega$ satisfies
$$
  2r\sin(\omega/2)\le H\le 2r\sin(\omega/2)+2W,\qquad
                         0\le t(H)-\omega\le 4W/r.             \tag{1}
$$
Use the cosine law, moving both sites to radius $r$, and derivative at least $r/2$. Conversely an angle in $[0,1]$ always gives length below $r$. There are no incidences with the selected origin at lengths below $r$.

At a positive pin take signs $+$ and $-$ for targets reached counterclockwise and clockwise along the minor arc. Coincident rays may count on both for upper bounds. On a fixed sign, two targets at lengths below $r$ differing by at most one have angular difference at most $(4W+2)/r$ by (1); their mutual distance is at most $W+(r+W)(4W+2)/r<M$. Thus any single length below $r$ gives at most $2C$ targets per pin.

The packing bound $C$ does not depend on $\beta$. Transversality in the next estimate does depend on the angle cutoff: later it is used with $u=\beta/2$ and separately with $u$ of order $\varepsilon$.

**Bisector bound.** Fix
$$
                   P^{-4}/101\le u\le1 .
$$
For fixed distinct $Y,Z$, there are at most $2+20W/u$ positive pins $X$ with $|XY|=|XZ|=H<r$, the two targets on one sign and $t(H)\ge u$. Here **the common length may vary**. Indeed $|YZ|\le M$, $H\ge ru/2$, and $X$ is on the perpendicular bisector with unit tangent $e$ directed from the midpoint toward $X$. For the outward unit vector $a_X=X/|X|$ (take $O$ as zero),
$$
 a_X\cdot(X-Y)=\frac{H^2+|X|^2-|Y|^2}{2|X|}
            \ge \frac{H^2}{2(r+W)}-2W .
$$
Subtracting at most $M/2$ and dividing by the distance from midpoint to $X$, at most $H$, gives
$$
 |a_X\cdot e|\ge H/[2(r+W)]-(2W+M/2)/H>u/10 .
$$
The numerator before division is positive by $r\ge P^{24}$ and the lower bound on $u$. On either side of the foot of $O$ on this line the radial derivative in absolute value increases with distance from the foot (is constant one for a line through $O$). Thus qualifying sites on each side have linear span at most $10W/u$, proving the claim by separation.

For the rest of the proof assume fewer than $n^2/P^{15}$ rare pairs of length below $\beta r$. All labels tested in §§2–4 have $t(H)\le .9\beta$ and hence length below $\beta r$ by the sine formula. In angular ranges with $t(H)\ge P^{-4}/101$ below $r$, orient each pair counterclockwise along the minor arc, possible without ties by (1). For any collection of such labels consider a signed pin's number of targets at each label. Its **repetition excess** is the sum of $(d-1)_+$ for these counts $d$. A repeated-target event is a pin with an unordered pair of distinct targets on one sign at one common label. The excess is bounded by the number of events since $(d-1)_+\le\binom d2$.

## 2. Near-uniform angles

Suppose for every angular arc $I$, with arbitrary endpoint conventions,
$$
           \left|\#\{X\in S^+:\theta_X\in I\}/n-|I|/(2\pi)\right|
                            \le\varepsilon.                    \tag{2}
$$

**Separating the rich labels.** There exists a closed interval $J\subset[.6\beta,.9\beta]$ of length $\delta$ such that any two distinct rich labels with $t(H)\in J$ differ by more than $\delta$.

Here are details. If a pin $X$ has two forward targets $Y,Z$ at such lengths $H,H'$ with $|H-H'|\le\delta$, the bearing
$$
                 2(\theta_Y-\arg(Y-Z))\pmod {2\pi}
$$
lies within $10\delta$ of $t(H)$. Indeed the absolute projection of $Z-Y$ on the unit direction $YX$ is
$$
             |H^2-H'^2+|YZ|^2|/(2H)
                  \le \delta+(\delta^2+M^2)/(2H)<2\delta .
$$
Since $|YZ|\ge1$, its line direction is within $4\delta$ of perpendicular to $YX$ (use $\arcsin z\le2z$ here). On the circle of radius $r$ the ideal perpendicular line direction is $\theta_Y-\omega/2$ modulo $\pi$. Moving the endpoints to that circle changes the chord direction by at most $4W/H$, by the length-$2W$ perturbation bound and the same arcsine inequality. Apply (1) and $H\ge .3\beta r$.

If an interval fails the assertion, take two close rich labels. Their more than $2n$ arrows give more than $n$ unordered pairs of forward targets counted with the pin, by $\binom d2\ge d-1$ at the combined degree. A target pair determines at most eight pins (four assignments and two circle intersections each). Thus more than $n/8$ ordered nearby target pairs have bearing in the $10\delta$ enlargement. Use intervals starting at $.6\beta+30j\delta$, $j=0,\ldots,\lfloor .009\beta/\delta\rfloor-1$. Their enlargements are disjoint, and there are more than $8C$ intervals. But there are at most $nC$ ordered nearby pairs in total. Here $\beta/\delta=10^{12}(W+1)^2$, so the interval count holds even for arbitrarily small $\beta$. This proves the separation.

**Counting the tested labels.** Fix this $J$, put $p=\delta/(2\pi)$, and test precisely the rich labels with $t(H)\in J$. Let $m$ be their number. Counting all targets, rich and rare, with $t(H)\in J$ gives between $(p-2\varepsilon)n$ and $(p+2\varepsilon)n$ on each sign at each positive pin, by (1), (2) and bracketing the arc by shifting endpoints by $4W/r$. Thus tested forward arrows number at least $(p-3\varepsilon)n^2$ by the assumed rare count and $|S^+|\ge n-1$. Repetition excess over all signed pins is at most $nC(2+40W/\beta)$ by the bisector bound at $u=\beta/2$, since each target pair's pin determines its common label and sign. Comparing to $nm$ plus this excess gives
$$
                         m\ge(p-4\varepsilon)n>0.              \tag{3}
$$

**Balancing the exact richness threshold.** Call a signed pin deficient if it sees at least $\eta n/40$ rare targets on its sign with $t(H)\in J$. Its number of tested targets counted with multiplicity is then at most
$$
                 (p+2\varepsilon-\eta/40)n
                      \le m-\eta n/50                          \tag{4}
$$
by (3).

All bounds in the remainder of this section can use $H\ge .3\beta r\ge .3P^{22}$ on $J$ and $2+40W/\beta\le P^3$.

For every repeated-target event on a tested label, one of the two targets is deficient on the **reverse** sign. To verify this, let the pin be $X$, the targets $Y,Z$, the sign $\sigma$, and $t=t(|XY|)$. Choose $[t+\eta,t+2\eta]$ or $[t-2\eta,t-\eta]$ toward the longer side of $J$, so that this interval is in $J$ with margin at least $\eta$. From $Y$ take all sites $V$ on sign $-\sigma$ at actual angles in that interval. There are at least $(\eta/(2\pi)-\varepsilon)n$ of them. From $Z$ the sign is the same, since $Y,Z$ differ in angle by at most $2M/r$. By (1), both new lengths have ideal angles in $J$.

The unit directions $YX$ and $YV$ differ in angle by at most $2\eta$: on the radius-$r$ circle the difference is half the difference of the actual angular separations, at most $\eta+2W/r$, and moving the endpoints costs at most $4W/|XY|+4W/|YV|$. The projection of $Z-Y$ on the first direction has magnitude at most $M^2/(2|XY|)$, so on the second it is at most $2M\eta+M^2/(2|XY|)$. Subtracting squares and dividing by $|VY|+|VZ|\ge |VY|$ gives
$$
       \big||VY|-|VZ|\big|\le4M\eta+M^2/|XY|+M^2/|VY|<\delta .
$$
At most $2+40W/\beta$ sites $V$ give equal lengths by the bisector bound. For every other one, at least one length is rare by the separation of tested labels. Splitting these incidences between $Y,Z$ proves the assertion, including at the endpoints of $J$.

If $\mathcal B$ is the set of deficient signs (each with its pin), every repetition event can thus be charged to an element of $\mathcal B$. For fixed charged target and sign there are at most $C$ nearby siblings and at most $2+40W/\beta$ pins per sibling. The total positive excess in tested targets above $m$ per signed pin is therefore at most $C(2+40W/\beta)|\mathcal B|$, since it is bounded by repetition excess. Combine (4) and $C(2+40W/\beta)<\eta n/50$. Summing both signs gives at most $2nm$ tested incidences, even if $\mathcal B$ is empty. This contradicts the strict richness of all $m>0$ labels. Thus (2) is impossible.

## 3. Discrepancy forces few rich small shifts

Put $q=\lceil200\pi/\varepsilon\rceil$ and $s=2\pi/q$, so $\varepsilon/101\le s\le\varepsilon/100$. Consider a rich label with $s\le t=t(H)\le8s$. Let $E$ be its repetition excess summed over both signs and all positive pins. Then
$$
                             E>\varepsilon^2 n/10^5 .          \tag{5}
$$

Otherwise delete at most $E$ arrows so that each positive site has at most one outgoing and one incoming arrow. First reduce outgoing degrees, then incoming degrees, which cannot have increased. The result is an injective partial map on $S^+$ missing at most $E$ source sites, since the original count exceeded $n$. Complete it arbitrarily to a permutation of $S^+$. Every unmodified step advances by $t$ with error at most $4W/r$.

Let $k=\lfloor 2\pi/t\rfloor$, so $75/\varepsilon\le k\le640/\varepsilon$. At most $kE$ starting sites use a completion arrow in their first $k$ steps, by bijectivity at every iterate. At every other start the first $k$ positions, including the initial one, are within circular error
$$
           k(4W/r)+k|2\pi/k-t|\le 4kW/r+t<\varepsilon/10
$$
of a rotated regular $k$-gon, term by term. For any arc $I$ the fraction of those positions lying in $I$ differs from $|I|/(2\pi)$ by at most $2/k+\varepsilon/(10\pi)$: use the regular grid in the arc expanded and contracted at both ends, truncating at full and empty. This holds for any endpoint conventions, including tied site directions. Average over starts, dividing by $n$. The averaged empirical count equals the positive-site count divided by $n$, by the permutation property. Its discrepancy is at most
$$
             2/k+\varepsilon/(10\pi)+ kE/n+1/n<\varepsilon ,
$$
where $1/n$ allows for the center. This gives (2), proving (5).

Over **all** these labels the total repetition excess is bounded by $nC(2+20W/s)\le nP^7$ by the bisector bound at $u=s$. Consequently there are at most $10^5P^{15}$ rich labels with $s\le t(H)\le8s$.

## 4. Clusters and the two trimmed tails

Partition the angular circle into $q$ half-open bins of width $s$, and put $h=P^{-7}$. A bin is heavy when containing at least $hn$ positive sites. Two heavy bins cannot have cyclic index distance in $\{2,3,4,5,6\}$. Otherwise every pair between them has angular separation in $[s,7s]$, hence ideal angle in $[s,8s]$. At each pin of the first bin at most
$$
                   2C\cdot10^5P^{15}<hn/2
$$
of those targets have rich length, by §3. This gives at least $h^2 n^2/2>n^2/P^{15}$ rare pairs, contrary to assumption.

Thus the runs of consecutive heavy bins have length one or two. Positive sites of different runs have minor angular separation at least $6s$, whereas within a run it is at most $2s$. There is a heavy bin, because the light bins contain less than $qhn\le630P^{-3}n$ sites. Unwrap each run individually and order its sites by angle, breaking ties arbitrarily.

Discard for reference all light-bin sites, and from each run trim $\lfloor hn/8\rfloor$ sites at each end. There are fewer than $2qhn$ discarded sites in total. This is only a classification: multiplicities are still computed on the original set. In each run the retained set is nonempty. Choose a run with largest retained angular span $\theta$, measured from its first to its last retained site. In this run take its two trimmed tails. In either tail exclude from consideration sites within angular distance $10(W+1)/r$ of the adjacent retained endpoint. At most $C$ sites per tail are excluded, since they are within $M$ of that endpoint by the radial width and angle bound. Hence each tail still contains at least $hn/16$ sites.

Every pair between these two remaining tails has angle greater than $\theta+20(W+1)/r$ and at most $2s$. Its ideal angle is at most $2s+4W/r<.9\beta$, so its length is below $\beta r$, and exceeds every length internal to any one retained run: compare $2r\sin(\omega/2)$ with the upper bound $2r\sin(\theta/2)+2W$, using derivative $\ge r/2$. It is also smaller than every length between different retained runs, by the lower bound $2r\sin(6s/2)$ there versus $2r\sin(2s/2)+2W$ here. Neither comparison requires any pairing of different runs. No center edge has this length. Thus every realization touches a discarded site, and the multiplicity is at most
$$
                            2C\cdot 2qhn<n .
$$
The tails provide at least $h^2 n^2/256>n^2/P^{15}$ rare pairs, the final contradiction.

The proved rare-pair count gives degree sum at least $2n^2/P^{15}$ in the graph of such pairs. At least $n/P^{15}$ positive pins must have degree at least $n/P^{15}$, since no degree exceeds $n$. At each of them each length contributes at most $2C$ targets by §1, giving the stated pin conclusion. $\square$
