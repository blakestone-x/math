# A positive fraction of pairs have globally rare lengths in a fixed-width annulus

Let $S$ consist of $n$ distinct planar sites of minimum separation one. A length is **rare** if realized by at most $n$ unordered pairs and by at least one. All other realized lengths are **rich**. These tests always refer to the entire set $S$.

Fix $W\ge0$. About some $O$, possibly a site itself, let the positive radii of $S$ lie in $[r,r+W]$ with $r$ the least positive radius. Write $S^+=S\setminus\{O\}$.

**Theorem.** There are constants $\xi(W)>0$ and $n_0(W)$ such that for $n\ge n_0(W)$ at least $\xi(W)n^2$ unordered pairs in $S^+$ have rare length at most $3r/2$. Consequently at least $c(W)n$ sites each see at least $c(W)n$ **distinct** globally rare lengths, for some $c(W)>0$.

No rate in $W$ or explicit threshold is claimed. This goes beyond a set-wide count of distinct rare lengths or the existence of a single pin seeing many of them. It does not assert a conclusion for every pin. For instance the center of a centered regular polygon sees only one length. The width restriction, in units of minimum separation, is essential to the argument.

## 1. A uniform local bound and a pin conversion

Use angular coordinates $\theta_X$ modulo $2\pi$ about $O$ for $X\in S^+$. For a length $0<H\le3r/2$ write
$$
                       t(H)=2\arcsin(H/(2r)).
$$
For any realization by two positive sites, their minor angular separation $\omega$ satisfies
$$
      2r\sin(\omega/2)\le H\le2r\sin(\omega/2)+2W,\qquad
                     0\le t(H)-\omega\le 4W/r.                  \tag{1}
$$
The first inequality follows from the cosine law and the second by moving both points to radius $r$. Use derivative $r\cos(\omega/2)>r/2$ up to $t(3r/2)$ for the angle bound.

We will consider sequences $n\to\infty$ with $W$ fixed. Necessarily $r\to\infty$ by packing. On either side of a positive pin $X$ separately, all positive targets at lengths $\le3r/2$ in a common interval of length one are within a fixed distance $M=50(W+1)$ of one another, for all sufficiently large $n$. Indeed on that side their angles differ by at most $(4W+2)/r$ by (1) and the derivative bound. The radial spread is at most $W$. Here sides are counterclockwise and clockwise along the minor arc; a coincident ray may be included on both sides for this upper bound. There is no opposite-ray ambiguity. Packing disjoint open radius-$1/2$ disks gives a bound $C=\lceil(2M+1)^2\rceil$ on the number on either side. The same $C$ bounds the number of other sites within $M$ of any site.

In particular **if** the pair bound of the theorem holds, the graph of those pairs has degree sum at least $2\xi n^2$. At least $\xi n$ sites must have degree at least $\xi n$, since the degree is at most $n$. Each such pin sees at least $\xi n/(2C)$ distinct globally rare lengths by the two side bounds. It remains to prove the pair bound.

## 2. Sequences and multiplicity conventions

A failure of that bound yields a sequence with $n\to\infty$ and only $o(n^2)$ unordered pairs in $S^+$ at rare lengths $\le3r/2$. Assume this henceforth. The total number of incidences of these pairs is also $o(n^2)$. In particular all but $o(n)$ positive sites are **good**, meaning each has $o(n)$ such incidences, uniformly. For example, if the incidence count is $a_n n^2$, discard sites with more than $(\sqrt{a_n}+1/n)n$ incidences. No deletion of sites in the definition of rare or rich is made.

Use the measures on the angle circle
$$
 \mu_n=\frac1n\sum_{Y\in S^+}\delta_{\theta_Y},\qquad
 \nu_n=\frac1n\sum_{\substack{Y,Z\in S^+,\,Y\ne Z\\|Y-Z|\le M}}
                  \delta_{2(\theta_Y-\arg(Y-Z))} .
$$
The second sum is over ordered pairs. The factor two encodes a line direction, independent of reversal of the vector inside the argument. It has bounded mass by §1. By weak subsequential compactness of bounded nonnegative measures on a compact circle, assume $\mu_n\to\mu$ and $\nu_n\to\nu$ weakly, with $\mu$ a probability measure. We use only the standard consequences of weak convergence: the lower bound on open arcs, the upper bound on closed arcs, and convergence on sets with null boundary. If $\mu$ is uniform, then
$$
     \#\{X\in S^+:\theta_X\in J\}
                 =n|J|/(2\pi)+o(n)                             \tag{2}
$$
uniformly over all arcs, with any endpoint conventions: first bracket by unions of intervals of a fixed fine equal partition, then let its mesh go to zero. In particular every arc of width $o(1)$ contains $o(n)$ sites, uniformly.

For a length $H>W$ under consideration, the positive pairs have distinct angular rays by the radial width bound. Orient each counterclockwise along its shorter arc. In the arguments where these orientations are used, each rich length $H\le3r/2$ has at least $n+1$ pairs before omitting the center. A warning: **a selected center could contribute at a length in $[r,r+W]$**. We will therefore use rich-label counts only at lengths $H<r$, with angles strictly below $\pi/3$ or tending to zero. At such lengths every realizing pair is positive and the full strict inequality holds.

Here are useful facts about nearby targets. At an oriented sign $s=+1$ or $-1$ at a pin $X$ we count forward targets or backward targets, respectively. For a pair of distinct targets $Y,Z$ on that same sign with lengths $H=|XY|,H'=|XZ|$ differing by at most $\delta\le1$, we have $|Y-Z|\le M$ by §1. If $t(H)$ stays in a fixed compact subinterval of $(0,\pi/3)$, then
$$
  \operatorname{dist}_{2\pi}\big(2(\theta_Y-\arg(Y-Z)),\,s\,t(H)\big)
                      \le 4\delta+o(1)                         \tag{3}
$$
for $0\le\delta<1/10$, uniformly. Indeed the projection of $Z-Y$ on $(X-Y)/H$ is
$$
                  \frac{H^2-H'^2+|Y-Z|^2}{2H},
$$
of absolute value at most $\delta+O_W(1/H)$ (constants may also depend on the compact interval). Since $|Y-Z|\ge1$, its line direction differs from the perpendicular by at most $2\delta+o(1)$ using $\arcsin u\le2u$ for small $u$. On the radius-$r$ circle the perpendicular to the chord has line direction $\theta_Y-s\omega/2$ modulo $\pi$. Moving the endpoints by at most $W$ changes that line direction by $o(1)$ because $H$ is comparable to $r$. Now use (1).

## 3. Uniform angular distribution is impossible

Assume for this section that $\mu$ is uniform. Every line contains $o(n)$ sites, uniformly over lines. Indeed its intersection with the closed annulus is at most two segments, each of length at most $2\sqrt{(r+W)^2-r^2}=O_W(\sqrt r)$, by subtracting half-chord lengths or taking the outer chord when the inner open disk is missed. Each segment has angular span $o(1)$ by (1) or the chord inequality, since it misses $O$ and lies on a line. Apply (2).

Choose a positive-length closed interval $J=[a,b]\subset(\pi/6,\pi/3)$ and a $\delta\in(0,1/10)$ such that the closed $6\delta$-neighborhood of $J\cup(-J)$ has $\nu$-mass below $1/32$. This is possible by taking a point in that open angle range which, along with its negative, is not an atom of the finite measure. Call the collection of all rich lengths with $t(H)\in J$ the tested labels. For large $n$ there are **no two distinct tested labels within $\delta$ of one another**.

Indeed otherwise their $>2n$ arrows give more than $n$ unordered pairs of distinct outgoing targets sharing a pin, counted with the pin: at degree $d$ use $\binom d2\ge d-1$. Such a target pair is recorded by (3) in the specified neighborhood, whose $\nu_n$-mass is below $1/16$ eventually. Even allowing both labels at either target there are at most eight pins per target pair by circle intersection (four assignments and at most two intersections each). This yields fewer than $n$ such events. The separation follows.

Put $p=|J|/(2\pi)$. Each positive site sees $pn+o(n)$ positive targets on each sign at **all** lengths with $t(H)\in J$, uniformly by (1) and (2); angles just inside the interval also give lengths below $r$ for large $n$ since $b<\pi/3$. Thus there are $pn^2+o(n^2)$ tested arrows, using the assumption of $o(n^2)$ rare pairs. For any signed pin, count repeated targets at an individual tested label by the excess of their count over one if positive. Summed over all labels and signed pins this excess is $o(n^2)$: charge at most one per unordered pair of coinciding-length targets at a pin. Such pairs are within $M$ of each other, giving $O_W(n)$ choices, and the pin lies on their perpendicular bisector, giving $o(n)$ choices uniformly. Each pin and target pair determines the common label. It follows in particular that the number $m$ of distinct tested labels satisfies
$$
                              m\ge pn-o(n),                    \tag{4}
$$
by bounding the tested arrow count by $nm$ plus the outgoing excess.

We next localize this last excess count. Fix a constant $\eta>0$ so small that $8\eta<|J|$ and $10M\eta<\delta$. Call a signed pin **deficient** if it sees at least $\eta n/(10\pi)$ targets on that sign at globally rare lengths with $t(H)\in J$. These pins, with sign included, form a set $\mathcal B$.

Suppose $X$ sees two targets $Y,Z$ at the same tested length on sign $s$, and put $t=t(|XY|)$. We claim that at least one of $(Y,-s),(Z,-s)$ is deficient. To prove it choose either
$$
                    [t+\eta,t+2\eta]\quad\text{or}\quad
                    [t-2\eta,t-\eta]
$$
lying inside $J$ with distance at least $\eta$ from its endpoints. One exists by choosing toward the longer side, even at an endpoint of $J$. Use all positive sites $V$ on sign $-s$ from $Y$ at an angle in that interval. There are $\eta n/(2\pi)+o(n)$ such sites. The sign from $Z$ to $V$ is also $-s$ and both new ideal angles $t(|VY|),t(|VZ|)$ lie in $J$ for large $n$, since $Y,Z$ differ by at most $M$ and hence by $O_W(1/r)$ in angle. Both lengths are therefore tested if rich.

Further, the direction of $YV$ changes from that of $YX$ by at most $\eta+o(1)$: on the radius-$r$ circle this is the half-angle formula, and moving endpoints changes directions by $o(1)$. The projection of $Z-Y$ on $YX$ has magnitude $|Y-Z|^2/(2|XY|)=o(1)$. Its projection on the new direction thus has magnitude at most $M\eta+o(1)$. Expanding the square or using the projection lower bound and the tangent-line upper bound for the square root gives
$$
                \big||VY|-|VZ|\big|\le M\eta+o(1)<\delta .
$$
Equality of the two lengths occurs for only $o(n)$ such sites on the perpendicular bisector. Every remaining $V$ yields at least one rare length by separation of tested labels. Splitting those incidences between $Y,Z$ proves the claim.

Now a deficient signed pin misses the incidence benchmark $m$ by a linear amount: counting tested targets **with** multiplicities there are at most $pn+o(n)-\eta n/(10\pi)$ by (2). Thus by (4) it misses at least $\eta n/(20\pi)$ for all sufficiently large $n$. At any other signed pin the positive part of the excess over $m$ is bounded by the sum of the individual tested-label excesses. Each such excess can be paid by pairs of equal-length targets as above, and each pair-event can be assigned to one of its deficient target signs. For a fixed assigned sign $(Y,-s)$ there are at most $C$ possible siblings $Z$ by §1, and for each, only $o(n)$ possible pins $X$ on the perpendicular bisector, uniformly. Hence the total positive excess is at most $o(n)|\mathcal B|$.

Summing **both** signs is essential: the sign charged to a target is opposite to the sign at the original pin. The sum of tested incidences is at most
$$
             2nm-\frac{\eta n}{20\pi}|\mathcal B|
                                    +o(n)|\mathcal B|\le 2nm .
$$
This includes the case of no deficient signs, when there is no positive excess at all. But $m>0$ by (4), and each tested length contributes strictly more than $2n$ incidences, a contradiction.

## 4. A non-atomic component would force uniformity

Suppose $\mu$ is not purely atomic. We can choose two support points whose positive forward difference $t$ is in $(0,\pi/3)$, is an irrational multiple of $2\pi$, and has neither $t$ nor $-t$ an atom of $\nu$. Indeed a short arc contains uncountably many support points; fixing one point with uncountably many others just to its right in that arc leaves only countably many forbidden differences.

There is a subsequence of rich lengths $H$ with $t(H)\to t$. For any sufficiently small fixed disjoint open arcs around the two support points, each contains a positive fraction of all sites by weak convergence. The resulting positive fraction of all pairs cannot all be rare by the standing hypothesis (these lengths are below $r$). Shrink the two arcs and take a diagonal subsequence, using (1).

For such a chosen length the total excess over one at either side, summed over the pins having positive degree on that side, is $o(n)$. Indeed same-side target pairs at a pin satisfy (3) with $\delta=0$, hence concentrate in a shrinking neighborhood of $t$ or $-t$ for the measure $\nu_n$. The number of possible ordered target pairs is $o(n)$ by the closed-arc upper bound, taking the neighborhood arbitrarily small after the limit. Each has at most two pins by circle intersection at the fixed length. Since richness gives more than $n$ forward pairs, each of the two degree lists consequently differs from the all-ones list by $o(n)$ in total absolute deviation, including zero degrees.

Every arrow advances by $t+o(1)$ uniformly. Summing any continuous test function over the target directions, or first rotating the source directions by $t$ and summing, gives after division by $n$ the same limit. The degree estimates show that $\mu$ is invariant under rotation by $t$. The multiples of an irrational rotation are dense, so by continuity $\mu$ is invariant under every rotation and is uniform (equally sized arcs have equal mass). Section 3 rules this out.

## 5. Purely atomic limits: a maximal number of close rich labels

It remains to exclude purely atomic $\mu$. In this section we allow further subsequences. Say that $k\ge1$ is **attainable** if on some infinite subsequence there are $k$ distinct rich lengths of total spread $o(1)$ such that their minimum $H$ satisfies
$$
         H\longrightarrow\infty,\qquad H/r\longrightarrow0 ,
$$
and some angular arc of width $H/r$ contains at least $c n$ positive sites for a constant $c>0$ on that subsequence. The constant may depend on the subsequence. These lengths are eventually below $r$. Section 1 bounds $k$ by $C$: the total outdegree of the $k$ lengths exceeds $kn$ and each pin contributes at most $C$.

At least $k=1$ is attainable. Around an atom of positive mass take shrinking arcs containing at least a fixed positive fraction of the sites along a subsequence, using the lower bound on each fixed open arc. Order within each such arc, breaking ties arbitrarily, and take pairs between the first and last quarters. All their angular spans contain the middle half. For an arc of width $z=o(1)$ the number of positive sites on it is $O_W(1+rz)$: divide it into pieces of width at most $1/r$, each of bounded Euclidean diameter, and use unit separation. Thus every such quarter-to-quarter pair has $r\omega\to\infty$ uniformly. Its length is below $r$ eventually and satisfies $H/r=(1+o(1))\omega$ by (1). An interval of width $H/r$ contains a positive fraction of the sites by splitting the spanned arc into two equal parts. Among these quadratically many pairs at least one is rich for large $n$, as required.

Choose the **largest** attainable $k$ and fix a witnessing subsequence, lengths and density constant $c$. All arrows now refer to these $k$ lengths. They advance by $(1+o(1))H/r$ uniformly by (1). Call a pin overfull on a specified side if its degree on that side exceeds $k$.

**Claim.** On each side separately there are only $o(n)$ overfull pins.

Suppose not; pass to a subsequence with a positive fraction on that side. Pins incident by an arrow with a site not good number only $o(n)$ by the two-sided capacity in §1. For each remaining overfull pin, choose $k+1$ targets on the specified side. All selected targets are good. The pins have positive mass at some limiting angle, in the following precise sense. Pass to a further subsequence on which the measure assigning weight $1/n$ per remaining overfull pin converges weakly. Its limit is nonzero and dominated by the purely atomic $\mu$ (test nonnegative continuous functions). It therefore has an atom. By the open-arc bound and a diagonal choice there is a shrinking arc containing at least $d n$ such pins for some constant $d>0$. All their selected lists also lie in one shrinking arc, by the uniform arrow advances.

At each such pin the selected targets have tangential spread $o(1)$ in that pin's radial-tangential frame. Indeed the outward radial component at radius $x$ to a site at radius $y$ and distance $H'$ is
$$
                  P=(y^2-x^2-H'^2)/(2x).
$$
The ratio $|P|/H'$ is $o(1)$ by $W/H'+H'/(2r)=o(1)$. The radial spread of those components is bounded by $M$ from §1. Thus for the same-side tangential magnitudes $\sqrt{H'^2-P^2}$ the derivatives in $H'$ and $P$ are bounded by $1+o(1)$ and $o(1)$ on the relevant common cone, and the length spread is $o(1)$. By unit separation, ordering a list by increasing radial component gives forward differences with positive dot products. Its first site is on none of its own pair bisectors: squared distances from the first increase strictly along the list. The angular frame can be transferred from the pin to any list site with $o(1)$ change in the tangential component of each bounded list displacement, since the angle advanced is $o(1)$.

Fix an arbitrarily small constant $\rho>0$, less than $d/2$, and let $h$ be the least angular width containing $\lceil\rho n\rceil$ sites of $S^+$. It tends to zero along this subsequence because of the shrinking arc above, while $rh\to\infty$ by the arc packing estimate. For any chosen list with first site $Y$, consider any site $V$ in the common shrinking arc with angular separation $\omega$ from $Y$ at least $3h$. All distances from $V$ to this list diverge, are $o(r)$, and have spread $o(1)$ uniformly. Indeed $|VY|/r=(1+o(1))\omega$ by (1); moving by at most $M$ preserves this estimate. For the spread, the direction of $YV$ is asymptotically tangential at $Y$ by the radial component formula, so the projection onto it of every list displacement from $Y$ is $o(1)$. The error beyond the projection in comparing lengths is at most $M^2/(2|VY|)$ by the tangent-line bound for the square root. In particular the smallest of these lengths divided by $r$ is at least $h$, so an arc of that width contains at least $\rho n$ sites.

For sufficiently large indices, whenever those $k+1$ lengths are all distinct, one must be rare. Otherwise choosing one violation along infinitely many indices would give attainability of $k+1$, with $\rho$ now fixed. For any one list the number of such exceptional sites $V$ is $o(n)$ uniformly, since all its members are good. The sites nearer in angle than $3h$ number at most $7\rho n$ by covering the arc of width $6h$ with seven arcs of width strictly below $h$. Thus all but at most
$$
                         E=7\rho n+o(n)
$$
sites in the shrinking arc belong to the union of the $p=\binom{k+1}{2}$ perpendicular bisectors of the list. The estimate is uniform for the fixed $\rho$.

For clarity, count the distinct first sites directly. Taking one reference list leaves at most $E$ first sites off its bisectors. On each reference line with any first site take a list starting at that site. None of its bisectors coincides with the reference line, so at most $p$ points there are covered by the new bisectors. Including exceptions gives at most $p+E$ first sites on that line. Hence the distinct first sites number at most $E+p(E+p)$. Each serves at most $C$ pins by the opposite-side capacity of §1. This gives
$$
                      d\le 7C(1+p)\rho+o(1),
$$
impossible by taking $\rho$ small enough first and then $n$ large. This proves the claim. The order of choices matters: $k$ was maximal over all subsequences and all fixed positive density constants before $\rho$ was chosen.

## 6. The angular flow contradiction

By the claim and the capacity bound, total positive excess over $k$ of either degree list is $o(n)$. The sum of either list exceeds $kn$, so its total shortage below $k$ is also $o(n)$. In particular the sum over all sites of the absolute difference between outgoing and incoming degrees is $o(n)$.

At a cut angle not equal to a site direction count arrows crossing that cut counterclockwise along their minor arcs. The difference of the counts at any two cuts is bounded by the total absolute degree imbalance: on sweeping the angle, each arrow starts once and ends once, with simultaneous starts and ends added together. This includes wrap across the angular seam. The mean count over cut angles is $o(n)$, since there are at most $Cn$ arrows, each of angular span $o(1)$. Therefore all cut counts are $o(n)$.

But an arc of width $H/r$ contains $cn$ or more sites. One half contains at least $cn/2$. Choose a cut shortly beyond that half (by less than $H/(10r)$), avoiding all site directions. Every outgoing arrow from the half crosses the cut by the uniform advance estimate. Thus the cut count is at least $kcn/2-o(n)$, impossible. This excludes the purely atomic case, finishes the pair bound, and by §1 proves the pin assertion. $\square$

**Scope and methods.** The proof uses only elementary Euclidean estimates and the standard compactness and convergence properties for bounded measures on the circle. The angular flow and list-bisector counting methods also occur in [2105](../linear-rare-distances-fixed-width-annuli-2105/theorem.md); no quantitative constants from that result are required here. The result concerns fixed-width annuli, not arbitrary planar sets.
