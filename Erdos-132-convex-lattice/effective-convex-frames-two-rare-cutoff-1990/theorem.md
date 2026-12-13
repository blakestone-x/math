# An evaluated two-rare-distance threshold from a monotone chain

**Theorem.** Every set of $n$ distinct points in the Euclidean plane with
$$
                        n\ge 2^{96}\,25600^6                          \tag{1}
$$
determines at least two distinct positive distances each occurring on at most $n$ unordered pairs. In particular, $n\ge10^{56}$ suffices.

This improves the sufficient threshold $10^{182}$ in [1603](../effective-six-longest-two-layers-1603/theorem.md). It does not handle all smaller orders or give a computationally practical cutoff. The proof below uses only the finite inequality of [1989](../weighted-frames-fifteen-sixteenths-1989/theorem.md), not its asymptotic threshold transfer.

## 1. The chain in a hypothetical counterexample

We first work with $n\ge10^{36}$ and at most one rare distance (a distance realized on at least one and at most $n$ unordered pairs). Let $D$ be the number of distinct positive distances. Counting pairs gives
$$
                (D-1)(n+1)+1\le\binom n2,\qquad D\le n/2.          \tag{2}
$$
The diameter is rare by the planar diameter bound, so the second-largest length has multiplicity $N>n$. It exists, since an equidistant planar set has at most three points. Normalize this second length to one, and denote the diameter by $d>1$.

Let $A$ be the diameter endpoints, $B$ the sites outside $A$ with a unit neighbor, $a=|A|$ and $b=|B|$. All diameter and unit edges remain on $A\cup B$. Thus [Vesztergombi's bound](https://doi.org/10.1016/0012-365X(87)90027-6), also recorded in [Clemen, Dumitrescu and Liu, §2.2](https://arxiv.org/pdf/2505.04283v5#page=5), gives $N\le3(a+b)/2$ and
$$
                         \max(a,b)>n/3.                             \tag{3}
$$

We claim there is a chain as defined in [1989](../weighted-frames-fifteen-sixteenths-1989/theorem.md) with at least $n/6-50$ sites.

**Large active set.** If $a>n/3$, take any diameter edge. The sites of $A$ are strictly exposed by their mates' radius-$d$ disks, and any two disjoint diameter edges cross (the sum of diagonals in a strictly convex quadrilateral exceeds the sum of either pair of opposite sides). The larger open arc of the active polygon cut by the chosen edge therefore contains at least $(a-2)/2$ sites and no internal diameter.

For clarity, the projection argument of [1968 §2](https://github.com/blakestone-x/math/blob/71d2b98c0da42f567607b747da81ed5d51457331/Erdos-132-convex-lattice/linear-matching-linear-rarity-1968/theorem.md) applies on this arc at length $d$. If $U,V,Z$ occur in order, translate $U$ to the origin and let $p,v,z$ be vectors to a diameter mate of $U$, to $V$, and to $Z$. The mate is off the open arc, so $z$ lies angularly strictly between $p$ and $v$. The angle between $p$ and $v$ is acute since $|v-p|\le d=|p|$. If $|v|\ge|z|$, write $z=\alpha p+\beta v$ with $\alpha,\beta>0$. Projection perpendicular to $p$ gives $\beta<1$, and strict extremality gives $\alpha+\beta>1$.

Let $w$ be the vector to a diameter mate of $Z$. Then $|w-p|,|w-v|\le d=|w-z|$. Using also $|p|=d>|z|$ and $|v|\ge|z|$ gives
$$
           w\cdot p\ge0,\qquad w\cdot p>w\cdot z,\qquad
           w\cdot v\ge w\cdot z .
$$
The first inequality follows from $|w-p|\le|p|$. Consequently
$$
       w\cdot z\ge(1-\beta)w\cdot p+\beta w\cdot v>w\cdot z,
$$
a contradiction. Reversal gives the other comparison, proving the chain claim in this case.

**Large nonactive unit set.** If $b>n/3$ and there is a unit pair within $B$, the [open-cut construction of 1953, §§3–4](../general-open-cut-concyclicity-1953/theorem.md) gives a chain of size at least $b/2$. We use the construction, not a population condition in its application.

Otherwise suppose $b>n/3$ with no such pair. Let $\nu$ count the largest number of vertex-disjoint diameter edges. The [1974 envelope](https://github.com/blakestone-x/math/blob/3694f891d3413550b981d0f5275ce95700118772/Erdos-132-convex-lattice/diameter-matching-linear-rarity-envelope-1974/theorem.md), applied with $N>n$, gives more than
$$
             \min\{(n-85\nu)/32,\,(n-68\nu)/224\}
$$
rare distances. If $\nu\le n/100$ this exceeds one. Thus $\nu>n/100$. Assign each site of $B$ to a unit neighbor in $A$, which exists in the no-cut case. Some edge of a maximum matching has at most $b/\nu\le100$ assignments to its two endpoints. Delete those assignments. The two open arcs of $A$ cut by that edge have no internal diameters, so the [block lemma of 1968, §§2–3](https://github.com/blakestone-x/math/blob/71d2b98c0da42f567607b747da81ed5d51457331/Erdos-132-convex-lattice/linear-matching-linear-rarity-1968/theorem.md) makes the sites assigned to either arc into a chain. Take the larger group, of size at least $(b-100)/2$. This proves the claim.

## 2. A circle of size $n/25600$ already for $n\ge10^{36}$ under the contradiction hypothesis

Set
$$
      u=\lfloor n/10\rfloor-30,\qquad v=\lfloor n/15\rfloor-30,
       \quad \alpha=99999/10^6,\quad\beta=66666/10^6,\quad Q=25600 .
$$
Then $u+v+2\le n/6-58$, $u\ge\alpha n$, $v\ge\beta n$. Apply [1989, finite inequality (1)](../weighted-frames-fifteen-sixteenths-1989/theorem.md) to the chain:
$$
     \frac{3u^2v}{16D^3}\le
       \frac{\max\{H,9D^{3/4}\}}{v}
       +\sqrt{\frac{100H^2}{99u^2}+\frac{21}{\sqrt u}
                       +\frac1u+\frac2{\sqrt v}},
$$
where $H$ is the maximum circle population of the whole set. If $H\le n/Q$, the same bound holds for $9D^{3/4}$ since $9Q\le10^9\le n^{1/4}$. Also $u,v\ge n/16$, so $1/\sqrt u,1/\sqrt v\le4\cdot10^{-18}$ and $1/u\le16\cdot10^{-36}$. By (2) this would imply
$$
   \frac{3\alpha^2\beta}{2}\le
   \frac1{Q\beta}+\sqrt{\frac{100}{99Q^2\alpha^2}+\frac{93}{10^{18}}}.
$$
This is false: the left side exceeds $999/10^6$, while the right side is less than $980/10^6$, as verified by rational squaring. Hence
$$
                              H>n/Q .                              \tag{4}
$$

## 3. The numerical threshold

Now impose (1). This is larger than $10^{36}$. Apply [1596, §2, circle estimate](https://github.com/blakestone-x/math/blob/d235ba14999d8d237ab00e4b58a2056317dc7e02/Erdos-132-convex-lattice/effective-normalized-frames-and-ring-energy-1596/theorem.md) to the **entire set**, with at most $K=1$ rare distances. The hypothesis $n\ge\max\{128K,2^{96}Q^6\}$ is satisfied, so no circle can contain $n/Q$ or more of its sites. This contradicts (4).

The comparison $2^{96}25600^6<10^{56}$ and all rational margins are reproduced by **python3 -IB verify.py**; compare **replay.txt**. This calculation checks the scalar implications, not the geometric lemmas. No formal verification, priority claim, or resolution at every order is asserted.
