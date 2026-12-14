# Separated clusters and nonsplit binary norm places

Let $S$ be $n\ge5$ distinct planar sites, $D$ their diameter. A positive realized distance is **rare** if at most $n$ unordered pairs realize it. All geometric arguments concern the original real set.

**Cluster theorem.** Suppose the sites admit a partition with at least one within-part pair, and no distance occurring both within a part and between different parts. If the within-part pairs realize at most one distance other than $D$, then $S$ has two distinct rare distances. The same conclusion holds if the **number of within-part pairs not at $D$** is at most $2n+1$. In particular it holds when every part has size at most five.

**Local theorem.** Suppose the field of ratios of nonzero squared distances embeds into a characteristic-zero complete discretely valued field $K$ with residue field $\mathbb F_2$. For noncollinear sites let $\delta$ be the nonzero Gram determinant class of two independent differences after scaling one squared distance to one, as in §2. If $-\delta$ is **not** a square in $K$, then $S$ has two distinct rare distances for all $n\ge5$. At $n=19$ the same conclusion holds **without** the nonsquare assumption.

This uses the earlier [ramified theorem][ram] for ramification index two and [2535][split] for the split case at nineteen. The [seventeen-point inert argument][old] already used the deepest four-child level and the two-triangle geometry. Here the whole diameter-graph results below let us stop at the deepest level, without a finite few-distance catalogue at the given order or a restriction on the number of distances. No priority or unrestricted solution of [Erdős–Pach #132](https://www.erdosproblems.com/132) is claimed.

## 1. The geometric argument

Suppose there are fewer than two rare distances. By [2199][topo] the entire diameter graph is a forest. In particular $D$ is rare, and **each other distance occurs at least $n+1$ times**. The partition hypothesis makes the within-part pairs a union of whole distance classes. Thus at most $2n+1$ such pairs not at $D$ permit at most one other within-part length; part sizes at most five suffice since $\binom{u}{2}\le2u$ for $u\le5$.

If $D$ never occurs within parts, the within-part sets are equidistant, all on the same length. Each then has at most three sites (two centers at that length have only two equilateral completions, mutually farther apart). Their pair counts sum to at most $n$, a contradiction. Hence **all** diameter edges lie within parts. If they are the only within-part pairs, no part can have three sites since the diameter graph is acyclic. This is a whole diameter matching, impossible by [2072][match], which allows isolated sites.

It remains to consider exactly two within-part labels, $D$ and a shorter $\rho$. Scale $\rho=1$. We first prove that every part has size at most four.

**Four-site test.** Four sites with five short pairs and one diameter force $D=\sqrt3$: choosing as base the two sites not on the diameter, the diameter endpoints must be the two distinct equilateral completions on that base. Their separation is $\sqrt3$.

Conversely, if $D=\sqrt3$, any four sites in one part have exactly one diameter edge. They cannot have zero. To exclude at least two, acyclicity leaves just the following options.

* Two disjoint edges: two common unit neighbors of a diameter pair are at distance $2\sqrt{1-D^2/4}=1$, not $D$.
* Two incident edges: place the two leaves at $(\pm1/2,0)$. The common center and the fourth site are on the perpendicular bisector at signed heights $\pm\sqrt{11}/2$ and $\pm\sqrt3/2$ respectively. The square of their separation is $(7\pm\sqrt{33})/2$, not one.
* Three edges forming a star: its leaves are a unit equilateral triangle, so the common radius is $1/\sqrt3$, not $D$.
* Three edges forming a path $a,b,c,d$: put $a=(0,0), d=(1,0)$. The distances to these two anchors give $b,c$ horizontal coordinates $3/2,-1/2$, so $bc\ge2>D$.

**Five-site test.** Take any five sites in one part. The diameter forest on them has $k\le4$ edges. If $k\le3$, deleting a vertex of largest degree leaves at most one edge (three edges cannot be a matching on five vertices). The same holds if $k=4$ and some degree is at least three. The four remaining sites cannot be equidistant, so the four-site test gives $D=\sqrt3$. Every four-subset then has exactly one diameter, impossible since each edge is counted three times, giving $3k=5$.

The only remaining forest is the path $1,2,3,4,5$ in path order. Sites $1,3,5$ form a unit equilateral triangle. Site 2 is on the perpendicular bisector of $13$, at distance one from site 5. Along the normal from the base midpoint toward 5 the two possible heights are $\sqrt3/2\pm1$; only the plus choice gives distance greater than one to 1. Hence $D^2=2+\sqrt3$, and 2 lies on the ray from the circumcenter through 5 at radius $1+1/\sqrt3$. Likewise 4 lies at this radius on the ray through 1. Their angular separation is $120^\circ$, giving distance $1+\sqrt3>D$, impossible. This proves the part-size bound.

Now the total number of short pairs is greater than $n$, and all are within parts. Only a four-site part can contribute more short pairs than its size. It must have five, so $D=\sqrt3$ globally and **every** four-site part contributes exactly five, with one diameter edge. Each smaller part contributes at most its size in short pairs, and has at most two diameter edges.

If the diameter edges are not a matching, some three-site part must realize two of them, sharing a center. This part has just one short pair, a deficit of two against its size. To reach a strictly positive total surplus therefore requires at least three distinct four-site parts, each with surplus one. The nontrivial diameter components are all stars: each part contributes at most one such component and no diameter crosses parts. There are at least four, counting the two-edge star and the three separate single edges. Hence [2086][stars] gives two rare lengths, with arbitrary isolates and no gap conditions. The matching alternative is already ruled out by [2072][match]. This proves the cluster theorem.

## 2. The local application

The collinear case needs no metric condition: each distance occurs at most $n-1$ times by looking to the right, and at least two occur. Otherwise normalize a squared distance to one and put its sites at $(0,0),(1,0)$. Polarization puts the inner products of all site differences in the squared-distance ratio field $F$. Therefore the sites have coordinates $(x_i,\sqrt\delta\, y_i)$ with $x_i,y_i\in F$ for a common $\delta>0$ in $F$: take $\sqrt\delta$ equal to the absolute vertical component of a nonhorizontal site and use its inner products. That site and $(1,0)$ realize Gram determinant $\delta$ from the origin. Any two independent differences form another basis over $F$ in these coordinates, changing the Gram determinant by a nonzero square. A change of which length is normalized also changes this determinant by a square.

Use the embedding into $K$. If $-\delta$ is nonsquare, $L=K(\sqrt{-\delta})$ is quadratic. The unique extension of the valuation has ramification index and residue degree with product two, by completeness and separability (see [Stacks, Extensions of discrete valuation rings](https://stacks.math.columbia.edu/tag/0EXQ)). Ramification index two is covered by the [all-size ramified dyadic theorem][ram], whose $n\ge3$ and residue-characteristic-two requirements hold here.

For ramification index one, the residue field of $L$ has order four, and a uniformizer $\pi$ of $K$ also uniformizes $L$. With normalized integer valuations,
$$
 v_K(N_{L/K}(z))=2v_L(z)
$$
since both conjugates have the same valuation. The local points $z_i=x_i+\sqrt{-\delta}\, y_i$ have difference norms equal to the images of the corresponding squared lengths. Multiplying all points by the same power of $\pi$ to make them integral introduces only a common nonzero factor in these norms.

Let $j$ be the largest valuation of a difference of two distinct local sites. It is finite because all the original squared lengths are nonzero. Partition by congruence modulo $\pi^j$. At least one pair is within a part, and within any part all points have distinct residues modulo $\pi^{j+1}$ by maximality. Hence each part has at most four sites. Equal positive lengths give equal difference valuations, so a within-part length never occurs between parts. The cluster theorem applies.

Finally, when $n=19$ and $-\delta$ is square, [2535][split] applies directly to $F$ and the same place. This completes the stated binary-residue result. The argument does not treat every split metric for other sizes, or every larger residue field.

## Reproduction

Run **python3 -IB verify.py** and compare [replay.txt](replay.txt). This is an auxiliary exact check of the small forests, the four-site determinant condition and the surplus arithmetic. The geometric proof does not depend on enumeration.

[topo]: https://github.com/blakestone-x/math/blob/8126ed00f401bc308d7998196efdb21d742a6d1e/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md

[match]: https://github.com/blakestone-x/math/blob/8126ed00f401bc308d7998196efdb21d742a6d1e/Erdos-132-convex-lattice/pure-diameter-matchings-all-orders-2072/theorem.md

[stars]: https://github.com/blakestone-x/math/blob/8126ed00f401bc308d7998196efdb21d742a6d1e/Erdos-132-convex-lattice/diameter-star-forests-all-deficits-2086/theorem.md

[ram]: https://github.com/blakestone-x/math/blob/8126ed00f401bc308d7998196efdb21d742a6d1e/Erdos-132-grid/rare-distance-dyadic-ramified-any-residue.md

[split]: https://github.com/blakestone-x/math/blob/8126ed00f401bc308d7998196efdb21d742a6d1e/Erdos-132-convex-lattice/nineteen-site-split-binary-residue-field-2535/theorem.md

[old]: https://github.com/blakestone-x/math/blob/8126ed00f401bc308d7998196efdb21d742a6d1e/Erdos-132-grid/rare-distance-dyadic-inert-17.md
