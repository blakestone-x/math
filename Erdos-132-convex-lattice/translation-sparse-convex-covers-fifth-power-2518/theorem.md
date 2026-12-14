# Translation-sparse convex covers at the fifth-power scale

For distinct planar sites $P$, write $n=|P|$ and let $D,H$ count their distinct positive distances and their largest population on a positive-radius circle, respectively. A length occurring on at least one and at most $n$ unordered pairs is rare; let $\mathcal R$ count the rare lengths. For $Y\subseteq P$ define
$$
 \Lambda(Y)=\max_{t\ne0}|\{x\in Y:x+t\in Y\}|.
$$
A strictly convex subset consists of vertices of its own convex hull. Cover members may overlap. Set
$$
         a=\frac3{256\cdot 10^5},\qquad
         c(\alpha,C)=\frac{a\alpha^3}{64C^2}.
$$

**Geometric theorem.** Fix $0<\alpha\le1$, $C\ge1$. Suppose $D\le Cn$ and $Y\subseteq P$ consists of $M\ge\alpha n$ distinct sites covered by
$$
 \quad k\le c(\alpha,C)n^{1/5}\quad\text{strictly convex subsets},
 \qquad \Lambda(Y)\le M^{1/5}.
$$
For all sufficiently large $n$ depending only on $\alpha,C$,
$$
                              H\ge n^{31/40}.                   \tag{1}
$$
Consequently all of $P$ lies on $b=O_C(1)$ concentric circles apart from a possible site at their center, and
$$
             D-\mathcal R=O_C(n^{2/3}),\qquad
             \mathcal R\ge(b+1)(n-1)/4-O_C(n^{2/3}).
$$
Under $D\le(3/4-\delta)n$ for fixed $\delta>0$, eventually there is just one occupied positive radius and the noncentral sites occupy more than two-thirds of a regular polygon.

**Arithmetic theorem.** Write $s$ for the rational dimension of the span of all **squared** distances and $r=D-s$. For all sufficiently large $n$ the sets satisfying
$$
        n\ge2D,\qquad r\le\tfrac12 c(1/2,1)n^{1/5}              \tag{2}
$$
are exactly the vertices of a regular polygon of odd prime order, such a polygon with one vertex removed, or the full polygon plus its center, up to similarity. All their distances are rare. No bound on $\Lambda(P)$ is assumed in (2).

This is a refinement of the [convex-cover method of 2505][base]. It strengthens the rational-defect exponent from $1/6$ to $1/5$ with a small fixed constant. Its **geometric** part imposes an extra translation hypothesis, so does not replace the geometric theorem of 2505. Neither statement addresses all sets in [Erdős–Pach #132](https://www.erdosproblems.com/132). We do not give an effective onset or claim priority.

The new points are a reflected-isometry alternative for collinear pin matches, dual families of nonscalar conics with controlled shapes, and charging circles through a fixed exchanged radius. The proof uses [Sharir–Zahl, Theorem 1.3](https://arxiv.org/pdf/1604.07877#page=14) and [Szemerédi–Trotter](https://doi.org/10.1007/BF02579194); the full ranges and positive exponent losses entering the argument are detailed in [incidences.md](incidences.md). See [2505][base] for the underlying frame, match and rigidity references. Sources checked December 14, 2026.

## 1. Energy and normalization

Assume for a contradiction $H<n^{31/40}$. Since $M\ge\alpha n$ with $\alpha$ fixed, take $M$ sufficiently large that $H\le M^{39/50}$. We have $k\le M^{1/5}$. Use the following extraction and notation from [2505 §1][base]. Although its final theorem assumes $k\le M^{1/6}$, we only use the lower-bound construction, as checked here.

Throughout, $M$ is the size of $Y$ **before** extraction, not a sum of cover sizes. Assign the covered sites disjointly to cover members, keep a common quadrant of exposing normals containing at least $M/4$ assignments, and rotate its center up. Sites within each class now have increasing horizontal coordinates and strictly decreasing successive slopes in $(-1,1)$ by the strict supporting inequalities. Take the lowest $m=\lfloor M/8\rfloor$ sites as anchors and the highest $m$ as pins $X$, splitting height ties disjointly. Form all directed consecutive edges $i=(A_i,B_i)$ on each class's selected anchor chain in increasing horizontal order. Starts are globally distinct, as are ends. For every pin $x$ the squared distance along a chain is strictly convex in horizontal coordinate by concavity of the chain below the pin. Use the ordered distance-rank profiles $F_i(x)$ to $A_i,B_i$ with the two ranks different.

Let $E$ count ordered occurrence pairs $(i,x),(j,y)$ with matching retained profiles, including self-pairs. At most one tie per chain and pin and total absolute rank variation at most $2D$ per chain and pin suffice for
$$
 E\ge\frac{3m^5}{256kD^2}\ge a\,\frac{M^5}{kD^2}
                          \ge64 M^{14/5}.                      \tag{3}
$$
Indeed $m\ge M/10\ge4k$ eventually; the triangular weights $(1-\text{absolute rank gap}/(8kD/m))_+$ sum to at least $m^2/4$ over occurrences, and the sum of their squares over distinct profiles is at most $16kD^2/(3m)$ by integration as in [2505 §1][base]. Apply Cauchy–Schwarz. The last comparison uses $a M^{11/5}/(kD^2)\ge64\alpha^{-4/5}$.

## 2. Matches of equal edge lengths

Group edges by length, mapping each directly to the ordered template of its class via $h_i$. For each pin $x$ and edge $l$ let $N_{xl}$ count indices $i$ of the same length with $h_i x\in h_l X$. As in [2505, rotation argument][motions], splitting by the two sides of a segment and using Cauchy–Schwarz yields
$$
                    E_{=}^2\le4 M^2\sum_{x,l}N_{xl}^2 ,
$$
where $E_{=}$ denotes the contribution of equal lengths. In $\sum N_{xl}^2$, diagonal index pairs and distinct parallel pairs together cost at most $(1+k)M^3$: each class of $u$ edges has at most $ku$ ordered parallel pairs since directions do not repeat in a chain.

For nonparallel $i,j$ the rotation $h_i h_j^{-1}$ has center $w$. On conjugating by $h_l$ its center is $y=h_l^{-1}w$. Let $r_{w,y}$ count indices $l$ in this fiber, $f_w=\max_y r_{w,y}$ and $B_w=\sum_y r_{w,y}(r_{w,y}-1)$. The ordered pairs giving $w$ number $B_w$, and $\sum_w B_w\le u^2$. For each such pair, the term of the expansion is bounded by $W$, the sum over $l$ of the number of pins mapped to pins under $h_l^{-1}h_i h_j^{-1}h_l$. As in [2505][motions], this follows by sending an input $x$ to $h_l^{-1}h_j x$. Here we have directly
$$
   W^2/M\le f_w W+\Lambda(Y)u^2,\qquad
   W\le M f_w+\sqrt{M\Lambda(Y)}\,u .
$$
In fact, apply Cauchy–Schwarz on the input pins. Equal centers give identical maps of multiplicity at most $f_w$. For different centers the outputs differ by a fixed nonzero vector since the angle is the same and nonzero, so at most $\Lambda(Y)$ inputs work for a given pair of indices: both outputs belong to $X\subseteq Y$, and the first uniquely determines the input.

Use the elementary fiber estimate [2505, (8)][motions],
$$
             \sum_w f_w B_w\le(14/3)u^{5/2}+(4/3)uH^2 .
$$
Its only premises are distinct direct normalizations (edge starts are distinct), fibers of size at most $H$ (pull back a template endpoint different from $w$), and pairwise intersections of distinct fibers of size at most one (two direct isometries agreeing at two distinct points agree everywhere). Here and throughout the centers counted in the sum come from actual nonparallel pairs. Summing over classes gives
$$
 \sum N_{xl}^2\le (1+k)M^3+
 (14/3+\sqrt{\Lambda(Y)})M^{7/2}+(4/3)M^2 H^2
 \le 9M^{18/5}.
$$
Thus $E_{=}\le6M^{14/5}$. No concentricity premise enters this step.

## 3. Ordered witnesses of unequal lengths

Put
$$
                    B=M^{2/5},\qquad L=\lceil B\rceil .
$$
Use the next match of [2505, bundles §1][bundles]. For a fixed ordered pin pair $x,y$ and ordered pair of chains, the matches of unequal edge lengths form an increasing partial matching within each of the two signs of the rank change: on the corresponding strictly monotone runs the first ranks on both chains change strictly in the same direction. Per pin pair there are at most $2k^2$ last entries, and the index increments on both sides sum to at most $4kM$ over chain pairs and signs. Thus last entries and entries followed by an increment exceeding $L$ on either side cost at most
$$
                       M^2(2k^2+4kM/L)\le6M^{14/5}.            \tag{4}
$$

Charge every remaining match to its next one, retaining the quadruple $i,j,i',j'$ of original and next edges. Each $i'$ is later than $i$ on its chain within $L$ indices, similarly $j'$ from $j$. The anchor correspondences
$$
 (A_i,A_j),\ (B_i,B_j),\ (A_{i'},A_{j'}),\ (B_{i'},B_{j'})
$$
have the middle two equal on one side exactly when they are equal on the other, by strict monotonicity in the run. Thus each side has three or four distinct anchors in one chain, including a noncollinear triple. Subtracting the equation $|x-a|^2=|y-b|^2$ for the first correspondence from equations for two others at distinct anchors gives an invertible affine map $y=T(x)=Kx+t$ valid for every charged pair. No pin repeats on either side for this quadruple.

Quadruples receiving at most two pairs cost at most
$$
                            2M^2L^2\le8M^{14/5}.              \tag{5}
$$

**Three or more pairs.** For fixed $i,j,i'$ at most **three** choices of $j'$ are possible.

* With three noncollinear source pins, the polynomials
  $$
                       |x-a|^2-|T(x)-b|^2                      \tag{6}
  $$
  are identical across all four correspondences: each difference is affine and vanishes at three noncollinear points. In particular an invertible affine map with linear part $K^{-\mathsf T}$ realizes the anchor correspondence. This yields at most one $j'$ by [2505, bundles §1][bundles]. In brief, shared endpoints correspond. Otherwise the intersection of the two nonparallel source support lines maps to a known point on the line of $j$, determined by the known images of $A_i,B_i$. It is exterior to the target chain hull since the two target supports touch disjoint edges. There are only two supporting lines through that exterior point, and one is known.
* Otherwise the source pins lie on a line. Equation (6) vanishes identically on this line at each correspondence, since it has degree at most two and three distinct roots there. Its quadratic term shows $T$ restricts to an isometry between lines. There are two plane isometries extending that restriction, differing by reflection in the source line before applying one extension. Each correspondence is realized by one of these two extensions: its distances agree from the whole line, so the projections and absolute perpendicular distances coincide after pulling back. The two endpoints of the first edge must use opposite choices, since the matched edge lengths differ (an endpoint on the line would permit a common choice and is also excluded). The correspondence of $A_{i'}$ thus uses a choice matching $A_i$ or $B_i$. In the first case $|A_{j'}-A_j|=|A_{i'}-A_i|$ and in the second $|A_{j'}-B_j|=|A_{i'}-B_i|$. Either equality determines at most one $j'$ in its prescribed chain: distances from a fixed site to successive sites at or after it strictly increase because all forward chords have slope of absolute value less than one, hence have positive mutual dot products. This includes the possibility of initial distance zero at $B_j$.

So the quadruples receiving more than two but fewer than $B$ pairs together cost at most
$$
                          3 M^2 L B\le6M^{14/5}.               \tag{7}
$$

For the remaining quadruples $B>4k$ eventually. Each has noncollinear source pins and hence the common polynomial (6), which is nonzero since otherwise $T$ would be an isometry matching both ends of edges of unequal lengths. There are at least $B$ source pins on its zero set and at least $B$ target pins on the affine image. These are nonsingular conics: a line contains at most $2k$ pins, and the real locus of a singular projective quadratic is empty, a point or contained in two lines. By [incidences.md](incidences.md) the combined cost is $o(M^{14/5})$.

Now (4), (5), (7), this last estimate and §2 contradict (3), since $6+8+6+6<64$. This proves (1). The consequences concerning the whole set and $\mathcal R$ follow from [1799 (1)][shell] with exponent addition $1/40$. For the one-circle deduction use that $b\ge2$ would give at least $3(n-1)/4-O(n^{2/3})$ rare lengths. The subgroup argument of [2505 §3][base] then applies to the angles.

## 4. Application to rational defect

Translate one site to the origin, put $V=\operatorname{span}_{\mathbb Q} P$ in these coordinates and let
$$
 W=\left\{w\in\mathbb Q^n:\sum w_i=0,\ \sum w_i p_i=0\right\},\qquad q=\dim W .
$$
There is a set of at most $4q$ sites whose deletion leaves no repeated nonzero ordered vector. Indeed a repetition $p_i-p_j=p_u-p_v\ne0$ with distinct ordered pairs gives a nonzero relation $e_i-e_j-e_u+e_v\in W$ using all its participating indices. Either all four indices are distinct, or consecutive translations share an endpoint and give coefficients $1,-2,1$ up to sign. A common start or a common end would give identical pairs. Choose a basis of the span of these repetitions from the repetition relations themselves. The union of the basis supports has size at most $4q$ and contains every repetition's support.

Under (2), [2496, parts 1–2 and (6)][field] give
$$
 q\le r^2+r+1,\qquad s\ge(n-r^2-r-2)/2>2(r^2-r+2)
$$
eventually, and at least $n-2r^2-4$ sites on the first $r+1$ convex layers. From this covered subset remove the sites just specified if present. There remain
$$
                M\ge n-6r^2-4r-8\ge n/2
$$
sites $Y$ covered by $k\le r+1\le c(1/2,1)n^{1/5}$ strictly convex sets, with $\Lambda(Y)\le1$. Thus the geometric theorem applies with $\alpha=1/2,C=1$, including the one-circle consequence using $\delta=1/4$.

For clarity, on this circle the noncentral sites occupy a coset of a finite cyclic subgroup of order $h$ up to deletions, with all $\lfloor h/2\rfloor$ polygon chords present. Indeed the difference set of the angles has size at most $2D+1$ and hence less than $3/2$ times the number of angular sites. Two translates of the angular set inside its difference set then have intersection larger than half its size; as in [2505 §3][base] this gives closure under subtraction. An extra center adds one label unless $6\mid h$. If $h$ were composite, the squared chords and possible squared radius all belong after scaling to the real cyclotomic subfield, giving
$$
             r\ge\lfloor h/2\rfloor-\varphi(h)/2
               \ge(\sqrt h-1)/2 .
$$
Here the multiples of a least prime divisor omit at least $\sqrt h$ residues from the units, and $h\ge n-1$. This contradicts (2). So $h$ is odd prime for large $n$; $n\ge2D$ allows deletion of at most one vertex without the center, and none with it. Conversely, by [2496 §4][field] the defects in the three stated families are respectively $0,0,1$. Each chord gives maximum degree two on the angular sites, and the optional radius is a separate length, so all are rare.

## Replay

Run `python3 -IB verify.py` and compare [replay.txt](replay.txt). These are supplementary exact checks of the exponents, reflected alternatives, dual equations, and deletion supports, not proofs by sampling.

[base]: https://github.com/blakestone-x/math/blob/960e4e7813898c5576f2909dd0f39e594abc7b25/Erdos-132-convex-lattice/convex-cover-energy-and-prime-rigidity-2505/theorem.md
[motions]: https://github.com/blakestone-x/math/blob/960e4e7813898c5576f2909dd0f39e594abc7b25/Erdos-132-convex-lattice/convex-cover-energy-and-prime-rigidity-2505/motions.md
[bundles]: https://github.com/blakestone-x/math/blob/960e4e7813898c5576f2909dd0f39e594abc7b25/Erdos-132-convex-lattice/convex-cover-energy-and-prime-rigidity-2505/bundles.md
[field]: https://github.com/blakestone-x/math/blob/960e4e7813898c5576f2909dd0f39e594abc7b25/Erdos-132-convex-lattice/rational-defect-convex-layers-2496/theorem.md
[shell]: https://github.com/blakestone-x/math/blob/960e4e7813898c5576f2909dd0f39e594abc7b25/Erdos-132-convex-lattice/heavy-circle-shell-structure-1799/theorem.md
