# A within-part versus across-part obstruction at nineteen and twenty sites

Let $S$ be a set of $n$ distinct points in the Euclidean plane. A realized positive distance is **rare** if it occurs on at most $n$ unordered pairs. Call a partition **separating** if it has at least two nonempty parts, at least one nonsingleton part, and no positive distance occurs both within parts and across parts. No ordering of the two sets of lengths is required. In particular a part need not be a geometric cluster.

**Theorem A (nineteen sites).** If $n=19$ and $S$ admits a separating partition, then $S$ determines two different rare distances.

**Theorem B (twenty sites).** The same implication holds for $n=20$.

Thus, in any counterexample at either order, every nontrivial partition as above has at least one length shared across the two kinds of pairs. Equivalently no nonempty proper union of distance classes is the edge set of a disjoint union of cliques, allowing isolates. This gives in particular a restriction at every nonsplit metric place (§4). It is not an unrestricted solution of [Erdős–Pach #132](https://www.erdosproblems.com/132).

## 1. Tools for the small parts

We use the planar classifications of [Erdős and Fishburn, *Maximum planar sets that determine k distances*, Discrete Math. 160 (1996), 115–125, Theorem 1 and §3][EF]: the maximum sizes at two, three and four distances are $5,7,9$. The five-point extremizer is a regular pentagon. At seven points the extremizers are the regular heptagon and the regular hexagon with center. There are exactly four nine-point four-distance types up to similarity, allowing reflection.

Here is an explicit way to read that last input using only the **number** of types. Write lattice coordinates $(a,b)$ for $a+b\exp(i\pi/3)$, with squared norm $a^2+ab+b^2$. Consider
$$
\begin{aligned}
 A={}&\{(0,0),(-3,1),(-2,3),(-1,2),(-1,0),\\
     &\quad(-3,2),(-1,1),(-2,2),(-2,1)\},\\
 B={}&\{(0,0),(-2,1),(-2,-1),(0,-2),(-1,-2),\\
     &\quad(0,-1),(-2,0),(-1,0),(-1,-1)\}.
\end{aligned}
$$
Take $C$ to consist of all nine products $s e$ where $e$ is a cube root of unity and $s$ belongs to $\{1,1-\sqrt3,\sqrt3-2\}$. For the same root use squared distance $(s-t)^2$, for different roots $s^2+st+t^2$. The following table results by subtraction; the fourth row uses cyclic step sizes $1,2,3,4$.

| Type | Squared lengths in increasing order | Multiplicities in that order |
|---|---|---|
| $A$ | $1,3,4,7$ | $15,9,6,6$ |
| $B$ | $1,3,4,7$ | $16,9,7,4$ |
| $C$ | $21-12\sqrt3,\ 6-3\sqrt3,\ 12-6\sqrt3,\ 3$ | $6,18,6,6$ |
| Regular nonagon | four increasing squared chords | $9,9,9,9$ |

The four multiplicity multisets differ, so these exhaust the classification. If the part diameter equals the global diameter $D$ and the diameter graph is a forest, only $B$ is possible. In $A$ the first three displayed points form a diameter triangle; in $C$ the three roots themselves do; the regular nonagon has a diameter cycle.

**A three-ray test.** Suppose all within-part squared lengths in the entire partition belong to one of the two palettes in this table, after one common scaling.

| Palette | Tested radius | Cosines between rays to neighbors at that radius | Squarefree classes of squared sines |
|---|---|---|---|
| $1,3,4$ | $\sqrt3$ | $5/6,1/2,1/3$ | $11,3,2$ |
| $1,3,4,7$ | $2$ | $7/8,5/8,1/2,1/8$ | $15,39,3,7$ |

At a fixed site consider only neighbors in its part. The cosine lists follow from the cosine rule. The rays cannot coincide or be opposite, since the listed cosines are strictly between zero and one. Given three rays choose two consecutive circular gaps $\alpha,\beta$ less than $\pi$: at most one gap can exceed $\pi$, and any two gaps among three are consecutive cyclically. The cosine of their sum, measuring the two end rays, is also on the same list. Thus $\sin\alpha\sin\beta$ is rational. The squarefree classes in each row are pairwise distinct, so $\cos\alpha=\cos\beta$ and $\alpha=\beta$. But for each listed cosine $u$, the value $2u^2-1$ is not on its row. This contradiction bounds the degree at the tested radius by two in every part. If that radius occurs internally in a separating partition, there are therefore at most $n$ pairs at that radius in the entire set.

## 2. Proof of Theorem A

Suppose there are fewer than two rare distances. By [2199][forest] the diameter graph is a forest, so $D$ is rare and every other length occurs at least $20$ times. Since $1+9\cdot20>171$, there are at most nine positive lengths in total.

Let $t$ be the largest part size and $M$ the sum of $\binom{|P|}{2}$ over parts $P$. Every length appearing internally contributes its **entire** multiplicity to $M$. The geometric cluster theorem of [2538][clusters] excludes $t\le5$, since some internal pair exists.

**Large parts, $t\ge10$.** We give this step for either $n=19$ or $20$ under the nine-length bound and the same failure assumption. By the computer-assisted distribution in [2521][core], any planar set of order at least nineteen with at most nine lengths and a ten-point subset determining at most six lengths has at least four rare lengths. This is the only large-core catalogue input here. Any ten sites of the largest part therefore use at least seven internal lengths, leaving at most two external lengths. Two sites outside that part would give two distinct anchor centers. Each of the $t$ sites would be one of at most $2\cdot 2^2=8$ intersections: at most four ordered choices of the two radii and at most two intersections per choice. This is impossible.

If there is just one outside site, all $n-1$ external pairs meet it and hence every external length is rare. They must all have length $D$. All other sites lie on its radius-$D$ circle and every pair of their rays subtends a minor angle at most $\pi/3$. Unwrap about any one of the rays into $[-\pi/3,\pi/3]$; the span is at most $2\pi/3<\pi$, so the extreme pair forces span at most $\pi/3$. Chords from one extreme to the other $n-2$ sites of the arc are strictly increasing, contradicting the nine-length bound.

**Middle sizes.** For $t=6,7,8,9$ the respective upper bounds on $M$ at nineteen sites are
$$
45,\quad52,\quad59,\quad72.
$$
They follow by filling as many parts of size $t$ as possible and using one remainder: shifting a site from the smaller of two nonfull parts to the larger increases the sum of binomial coefficients, deleting a part if it becomes empty.

* For $t=6,7$ there are at least three internal lengths by §1. Since $M<3\cdot20$, there must be exactly three, including $D$. Each size-$t$ part realizes all three.
* For $t=8$ at least four internal lengths are needed, impossible since $59<3\cdot20$.
* For $t=9$ at least four are needed, and $72<4\cdot20$, so there are exactly four including $D$. A nine-site part uses all four.

In a six-site part at $t=6$ there must be at least two diameter pairs. Indeed, if there were just one, deleting either endpoint would leave a five-site set with at most two lengths, hence a regular pentagon by §1. Two such pentagons sharing four vertices coincide: three shared vertices fix their circle, and a shared vertex fixes the regular pentagon on it. That would identify the two distinct endpoints. With exactly $z=1,2,3$ six-site parts, filling the remainder in parts of size at most five gives respectively
$$
 M\le38,\quad41,\quad45.
$$
Thus $M-2z\le39<2\cdot20$, insufficient for the two other internal lengths.

For $t=7$ a regular heptagon has a diameter cycle, so the seven-site part must be a centered regular hexagon, giving the entire internal squared palette $1,3,4$ with $D=2$ in this scaling. The three-ray test makes $\sqrt3$ rare. For $t=9$ the forest condition forces $B$ of §1, fixing the entire internal squared palette $1,3,4,7$ with $D=\sqrt7$. The same test makes $2$ rare. Neither tested radius is $D$. The argument applies to every part at the same actual radius, even if two nine-site parts occur: it uses the shared numerical palette, not a choice of correspondence of local labels. These contradictions prove Theorem A.

## 3. Proof of Theorem B

Again [2199][forest] gives a diameter forest under failure. Every length other than $D$ now occurs at least $21$ times. [1930][uniq] says for $n\ge5$ that a unique diametral pair forces another realized distance on at most $n$ pairs. Consequently there are at least two diameter pairs under failure, and ten labels would require at least $2+9\cdot21=191>190$ pairs. The nine-length bound follows. The arguments for $t\le5$ and $t\ge10$ in §2 apply unchanged.

For $t=6,7,8,9$ the new maxima of $M$ are respectively
$$
46,\quad57,\quad62,\quad73.
$$
The first three are below $3\cdot21$ and the fourth is below $4\cdot21$, giving exactly the same internal palette sizes and presence of $D$ as in §2, and excluding $t=8$. At $t=6$ the maxima with $z=1,2,3$ six-site parts are respectively $41,43,46$, whence $M-2z\le40<2\cdot21$. This contradicts the same two-pentagon bound. At $t=7,9$ the same forest and three-ray arguments make a non-diameter length rare and prove Theorem B.

## 4. Separate local consequence

For either order, suppose that the sites are noncollinear and that the field $F$ generated over $\mathbb Q$ by ratios of positive squared distances embeds in a characteristic-zero complete discretely valued field $K$. Normalize one squared length to one, and let $\delta$ be the nonzero Gram determinant of two independent differences, up to squares in $F$. Suppose $-\delta$ is **not** a square in $K$, and put $L=K(\sqrt{-\delta})$.

**Corollary.** Under failure, every ratio of positive squared lengths is a unit for this valuation, and the residue field of $L$ contains at least $n$ elements. In particular failure is impossible at any such nonsplit place with residue field of $K$ of size $2,3$ or $4$.

Indeed, as in [2538, §2][clusters], in the real plane place the normalized pair at $(0,0),(1,0)$. Polarization gives coordinates $(x_i,\sqrt\delta\,y_i)$ with $x_i,y_i\in F$ on choosing as $\sqrt\delta$ the absolute height of one site off the horizontal axis: the products of any two heights belong to $F$. A change of basis of differences changes the Gram determinant by a nonzero square. Using the embedding, the points $z_i=x_i+\sqrt{-\delta}\,y_i$ have difference norms equal to the corresponding normalized squared lengths. For normalized integer valuations,
$$
 e\,v_K(N_{L/K}(z_i-z_j))=2v_L(z_i-z_j),
$$
where $e$ is the ramification index. The conjugates have equal valuation by uniqueness of the extension; the residue degree $f$ satisfies $ef=2$ by completeness and separability ([Stacks Project, Remark 15.113.6][dvr]).

If two difference valuations occurred, let $j$ be the largest. Put sites in the same part exactly when $v_L(z_a-z_b)\ge j$, with $v_L(0)=+\infty$. This is an equivalence by the ultrametric inequality. It has a nonsingleton part and at least two parts, and equal real distances give equal valuations, so it is separating. Theorems A and B forbid this. All differences thus have a common valuation, necessarily zero since a normalized squared length is one. All the ratios are units, and the differences $z_i-z_1$ including zero are integral with pairwise distinct residues. For a residue field of size $Q$ downstairs, this gives $n\le Q^f\le Q^2$, proving the assertion. In particular at $Q=4$ even residue degree two supplies only sixteen possible residues. No split-place conclusion is drawn from this argument.

## Reproduction and scope

Run **python3 -IB verify.py** and compare [replay.txt](replay.txt). The script checks proper size profiles, the explicit nine-site distance counts and the three-ray obstructions (also by rational Gram determinants). These are local arithmetic checks, not a new replay of the upstream catalogue in [2521][core]. No priority claim is made.

[EF]: https://www.math.ucdavis.edu/~deloera/MISC/LA-BIBLIO/trunk/Erdos2.pdf#page=2
[dvr]: https://stacks.math.columbia.edu/tag/0EXQ
[forest]: https://github.com/blakestone-x/math/blob/e80d9bd73253161fc32b6d43a1a3beda772fa968/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[clusters]: https://github.com/blakestone-x/math/blob/e80d9bd73253161fc32b6d43a1a3beda772fa968/Erdos-132-convex-lattice/small-separated-clusters-and-binary-norm-residues-2538/theorem.md
[core]: https://github.com/blakestone-x/math/blob/e80d9bd73253161fc32b6d43a1a3beda772fa968/Erdos-132-convex-lattice/ten-site-six-distance-cores-2521/theorem.md
[uniq]: https://github.com/blakestone-x/math/blob/e80d9bd73253161fc32b6d43a1a3beda772fa968/Erdos-132-convex-lattice/unique-diameter-two-rare-distances-1930/theorem.md
