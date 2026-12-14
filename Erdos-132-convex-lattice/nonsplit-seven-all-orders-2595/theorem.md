# Rare labels on the plane modulo 49 and a nonsplit seven-element metric place

Write $q(x,y)=x^2+y^2$ and $R=\mathbb Z/49\mathbb Z$. The finite theorem concerns **all** pairs inside arbitrary boards, not just a selected collection of directions. The point of the argument is to couple two one-dimensional counting tests by an exact two-dimensional compatibility test. It uses no catalogue of Euclidean few-distance sets.

**Board theorem (computer-assisted).** Take any finite collection of subsets $T_i\subset R^2$, with injective reduction to $\mathbb F_7^2$ separately on each $T_i$. Put $N=\sum_i |T_i|$. Label every unordered pair of distinct points of the same board. There are no pairs between boards in this count. Require only that equal labels, even across boards, give equal values of $q$ of the difference in $R$. Different labels may have identical norm values modulo 49. If at least two labels occur, there are at least two different labels each occurring on at most $N$ pairs.

**Metric theorem.** Let $S$ consist of $n\ge5$ distinct planar points. Let $F\subset\mathbb R$ be generated over $\mathbb Q$ by ratios of positive squared distances. For noncollinear sites let $\delta$ be the Gram determinant of two independent site differences after one squared distance has been normalized to one. Assume $F$ embeds into a complete discretely valued field $K$ of characteristic zero with residue field $\mathbb F_7$, normalized valuation $v$ satisfying $v(7)=1$, and $-\delta$ nonsquare in $K$. Then two distinct positive distances occur on at most $n$ unordered pairs each. Collinear sites need no field condition.

This is an all-order sufficient condition for [Erdős–Pach #132](https://www.erdosproblems.com/132), not an assertion that the place always exists. In particular it is not a split-place or arbitrarily ramified base-field theorem. The metric application imports only the geometric cluster theorem in [2538][cluster]; the board theorem needs no other batch. The line histograms are built directly below, without assuming a bound for a single coset.

## 1. The application

On a line each distance has at most $n-1$ pairs by looking to the right, and at least two distances occur. Otherwise use the normalized coordinates of [2538, §2][cluster]. Place a unit pair at $(0,0),(1,0)$. Polarization puts all inner products of differences in $F$. Using for $\delta$ the square of a nonzero vertical component gives all sites in the form $(x,\sqrt\delta\,y)$ with $x,y\in F$, by taking scalar products with that nonhorizontal site. Replacing the two independent differences changes the Gram determinant only by a square over $F$; changing the distance normalization also does so.

Suppress the embedding on $F$. The images $z=x+\sqrt{-\delta}\,y$ in $L=K(\sqrt{-\delta})$ have difference norms equal to the embedded squared lengths. Let $v(0)=\infty$. Every unit in $K$ with square residue is square: from a nonzero root modulo 7 iterate $a\mapsto(a+u/a)/2$, doubling at least the valuation of the error in $a^2-u$. Completeness gives the root.

If $v(-\delta)$ is even, after division by a square power of 7 the corresponding unit has nonsquare residue. Since $-1$ is nonsquare modulo 7, $\delta$ is square in $K$. In a basis $1,\sqrt{-1}$ of $L$ the norm is $q$, with
$$
 v(q(a,b))=2\min(v(a),v(b))
$$
because its reduction is anisotropic. Let $j$ be the largest minimum coordinate valuation of a nonzero site difference. Partition by coordinate congruence modulo $7^j$. Within a part subtract an origin and divide by $7^j$. All resulting residues in each part are distinct, by the maximality of $j$. The squared lengths within parts have undergone a **common** scaling by $7^{-2j}$. No length appears both within and between parts by strict valuation separation.

In the valuation ring of $K$, reduction modulo 49 is exactly reduction into $R$: each class has a unique integer representative $a+7b$ with $0\le a,b\le6$, since 7 is a uniformizer. Thus these parts give the required boards, with actual lengths as labels. The board theorem applies if there are two or more within-part labels. Every such label has its entire multiplicity inside the parts. There is at least one within-part pair; if only one label occurs, use the [cluster theorem][cluster], since in particular there is at most one within-part non-diameter length.

For completeness, if $v(-\delta)$ is odd, use a basis $1,T$ with $T^2=7u$, $u$ a unit. The norm valuation of $a+bT$ is $\min(2v(a),1+2v(b))$, with no cancellation. Take the largest such value $j$ over nonzero differences and partition by norm valuation of the difference at least $j$, an equivalence relation by this formula. Again the within-part pairs are nonempty and separated by valuation. If $j=2s$, the first coordinates in each part relative to one origin, divided by $7^s$, have distinct residues; if $j=2s+1$ use the second coordinates divided by $7^s$. The scaled norm of each within-part difference, after dividing by $7^j$, reduces to the squared digit difference times a fixed factor (1 or $-\bar u$ respectively). Hence a given label has at most two neighbors at each point by the digit-square equation. All these labels occur at most $n$ times. If there is just one, apply the same cluster theorem. This proves the metric implication in both cases, conditional only on the board theorem still to be proved.

## 2. A surplus board

Call an occurring label **rich** if it has more than $N$ pairs. If the board theorem fails, there is at most one label not rich. Designate that one by $D$ when present. If all labels are rich, allow $D$ to be **absent**. The argument needs no order or geometry for $D$, no lower bound on its count, and no separation of its norm from those of other labels.

Let $r$ count the rich labels other than $D$. There is a board with $m$ points and more than $rm$ non-$D$ pairs: summing over all boards gives at least $r(N+1)$ such pairs, with $r\ge1$. Call it a surplus board. In particular
$$
 m\ge 2r+2. \tag{1}
$$

The reduction of the norm of a pair is its **color**, always nonzero by injectivity and anisotropy. Each color has degree at most eight per point: there are eight vectors of each nonzero norm over $\mathbb F_7$, by counting or by the field norm in $\mathbb F_{49}$. Thus each color allows at most three rich labels, since four would need $4(N+1)$ pairs, exceeding $4N$. So $r\le18$. The residue field $\mathbb F_{49}$ here is not the ring $R$ of the theorem.

Identify a vector over $R$ with $x+iy$ in $R[i]$, $i^2=-1$. A nonzero residue vector lifts to a unit (its inverse is conjugate divided by norm), so dividing by any pair difference normalizes the pair to horizontal separation 1 after translation. This scales every norm by one common unit if done on all boards. Moreover we can scale norms by **any** desired unit: lift a residue vector with the prescribed nonzero norm modulo 7, then correct one nonzero coordinate by a multiple of 7 using the nonzero derivative to obtain the prescribed norm modulo 49. Multiplication by the lifted vector gives the required similarity.

### 2.1. Small cases

Here and throughout, `profiles.py` and `cliques.cpp` are the exact finite checks. The residue color lower bounds used are:

| subset size at least | 3 | 5 | 8 | 10 | 15 |
|---|---:|---:|---:|---:|---:|
| colors at least | 2 | 3 | 4 | 5 | 6 |

For the first four bounds, translate and divide by any difference over $\mathbb F_7[i]$. This fixes $(0,0),(1,0)$ and permutes the colors. For each allowed set of colors including 1 (padding to the tested upper limit), append in fixed decreasing order each possible new residue having an allowed color to every earlier one. No subset of the prescribed size occurs. For the last bound, if a color is missed, scale the missed color to 1 and translate a site to the origin. A clique on fourteen additional residues is impossible in the graph allowing every color except 1, as checked by the independent-class search of §4. In each test ruling out a given size rules out every larger one by restriction.

If $r=1$, a surplus board could have size at most four, by the five-site bound. But no color makes a triangle by the three-site bound. On four vertices a triangle-free graph has at most four edges, contradicting surplus. For $r=2,3$ the bounds and (1) leave respectively $m=6,7$ and $m=8,9$. In each case at least $r+1$ colors occur, hence exactly $r+1$ labels, one per color including $D$. The smallest color count must be strictly smaller than $\binom m2-rm$.

Normalize an actual lifted pair to $(0,0),(1,0)$. For the residue sets surviving the count test, use the integer representatives $(x_i,y_i)$ of residues with lifts $(x_i+7u_i,y_i+7w_i)$, fixing both velocities zero at those two anchors. For each color $c$ introduce a shared norm $c+7d_c$ with $d_1=0$. For each pair of color $c$ with representative differences $h,k$, require
$$
 2h(u_i-u_j)+2k(w_i-w_j)-d_c+(h^2+k^2-c)/7=0\pmod7.
$$
This follows by direct expansion modulo 49 and the carry is an integer before reduction. The checker eliminates over $\mathbb F_7$, rejecting only a zero coefficient row with nonzero constant.

| $m$ | normalized residue subsets | passing count test | inconsistent systems |
|---|---:|---:|---:|
| 6 | 50 | 0 | 0 |
| 7 | 1 | 0 | 0 |
| 8 | 931 | 14 | 14 |
| 9 | 36 | 36 | 36 |

We may now assume $r\ge4$. The surplus board uses at least five colors; for $r\ge7$ it uses all six.

## 3. Two line profiles

Scale all norms so that $D$ has norm 1 in $R$; if $D$ is absent, we may still reserve this value as an extra allowance. Call colors $(1,2,4)$ the **marked** group and $(3,6,5)$ the **free** group. Each has at least two occurring colors since the surplus board uses at least five. Each group contains at least one rich label.

For any unit $Q$ of color $c$ write
$$
 Q=\widehat c(1+7d)\pmod{49},\qquad
 \widehat c=c^7\bmod49,\quad d\in\mathbb F_7.
$$
This is unique. The representatives are multiplicative since replacing an integer by one congruent modulo 7 does not change its seventh power modulo 49. Scaling by $\widehat a(1+7t)$ sends $(c,d)$ to $(ac,d+t)$. For the analysis of the free group alone we divide norms by $\widehat 3$ to identify it with $(1,2,4)$ without changing its digits.

A **profile** lists in these three colors the three multisets of digits of the rich labels. Denote their total size by $k$ and their positive multiplicities by $b_{c,d}$. Multiplicities count labels, not edges. In the marked group the additional value $(1,0)$ is always allowed, whether or not a rich label has it. We do not count the allowance as one of the $k$ labels.

### 3.1. Necessary inequalities

In coordinates where our group is the square colors $(1,2,4)$, its pairs are exactly those in one of four directions on the residue plane: horizontal, vertical and slopes $\pm1$. The four unit vectors over $R$
$$
 (1,0),\ (0,1),\ (5,5),\ (5,-5)
$$
point in these directions. The remaining slopes $\pm2,\pm3$ give nonsquare norms. On one residue line project longitudinally by the dot product with its unit vector. Perpendicular coordinates are congruent modulo 7 so their squared differences vanish modulo 49. Each pair norm equals the square of the longitudinal difference, and projected positions are distinct modulo 7. Every pair of the group appears on exactly one such line; the sum of all line populations across all boards is $4N$.

For a line of population $s$ let $a_{c,d}$ count pairs giving the indicated norm, including any $D$ pairs when that value is allowed. The line histogram is **compatible** if it uses only the designated profile support with the extra allowance in the marked case. For any nonempty subset $J$ of the positive positions of $b$ it is impossible that
$$
 \sum_{(c,d)\in J}(4a_{c,d}-s b_{c,d})\le0
 \quad\text{on every compatible line}. \tag{2}
$$
Indeed the count at each of those positions over all lines is at least $b_{c,d}(N+1)$, even when $D$ shares the norm with a rich label. Thus summing would give a strictly positive quantity. In particular some compatible line must satisfy $4\binom s2>sk$ by taking all positive positions. This last weaker test lets us generate candidate profiles before checking (2) fully.

### 3.2. Complete profile generation

Enumerate every $s=2,\dots,7$, every set of $s$ longitudinal residues and their lifts modulo 49. A line of smaller size never violates (2). To save work, fix the first two lifts at the integer representatives of their residues. Indeed the affine map sending the first two lifts to these representatives has slope 1 modulo 7; it preserves all residues and shifts all norm digits by one common amount. The checker restores all seven shifts. No global compatibility of the individual line normalizations is assumed. Drop line histograms requiring more than four distinct digits in color 1 or more than three in color 2 or 4. This leaves 3,829 supports and 5,733 histograms.

For each group try all three multiset sizes in $\{0,1,2,3\}$, requiring at least two occupied colors with the extra allowance counted as available. For the free group alone choose a cyclic color rotation and common digit shift placing a zero digit in the first multiset. This is permitted by a temporary norm scaling, and **all** relative rotations and shifts will be restored. In particular this choice does not further normalize the simultaneously fixed value of $D$.

For each line support having a histogram with $4\binom s2>sk$, remove $(1,0)$ from its required support in the marked case. Try every multiset of each prescribed size containing the remaining support of its color. The extra digit is still permitted as a rich digit in its own right. Deduplicate identical multiset triples. This generates every needed profile, by the preceding necessary line test. For each profile try (2) for every nonempty $J$ until one rejects it, using **all** compatible histograms, not only those satisfying the preliminary strict inequality. Keep a profile if no such rejection is found.

Finally expand every retained free profile by the three cyclic rotations and seven common translations of its digits. In the marked group add the allowed $(1,0)$. Discard digit repetitions **only now**, retaining for each identical support the smallest possible $k$ among the retained profiles that produce it. These steps give the following counts.

| Group | Candidate triples | Not rejected by (2) | Resulting supports |
|---|---:|---:|---:|
| marked | 158136 | 1213 | 656 |
| free | 28443 | 189 | 469 |

## 4. Joint masks and forced cliques

Take the Cartesian product of the support lists. Interpret the free list once more as actual colors $(3,6,5)$, with its digits unchanged. Each support specifies a list of allowed **units modulo 49** in each occupied color. Consider the nonempty lists in order $1,2,4,3,6,5$ and let $u$ be their count. With stored group lower bounds $k_1,k_2$ put
$$
 b=\max(4,k_1+k_2),\qquad h=5\text{ if }b<7,\quad h=6\text{ if }b\ge7.
$$
Any actual configuration covered by this pair has $r\ge b$. Its surplus board uses at least $h$ colors by (1) and the residue bounds. Discard $u<h$. Otherwise choose the $u-h+1$ shortest nonempty lists, breaking ties in the displayed color order. **At least one** chosen color occurs on that board, since the unchosen lists number just $h-1$.

For every unit $p$ in the chosen lists take the union of **all** lists and divide all its values by $p$ in $R$. Keep the resulting sorted unit mask $M$, with the smallest $b$ if the same mask is generated more than once. In particular this step does not presume that a specified color, digit or diameter occurs on the surplus board. For a choice corresponding to an actual pair, translating and dividing by its **vector** difference sends that pair to $(0,0),(1,0)$ and scales norms by $p^{-1}$. Thus one retained test must allow a set containing those two anchors and at least $2b$ additional points, by (1). Relaxing a lower bound or allowing unused digits only enlarges the search.

There are 204,148 tests. Their counts in order of $b=4,\dots,17$ are

```text
1358 6538 23632 12138 19705 27692 25753
27573 26152 18060 10437 3892 1050 168
```

There is no further test at 18 after the support and mask reductions.

For each test take all $49^2$ lifted positions and retain the ones with both anchor norms in $M$. Join two retained positions exactly when their difference norm belongs to $M$. Adjacency requires distinct residues because every element of $M$ is a unit. It remains to check for a clique of size $2b$. There are **no such cliques**.

Here is the exhaustive search rule used both in `profiles.py` for the residue bound and in `cliques.cpp` for the lifted graph. To find a clique of size $t$ inside a vertex set $U$, reject $|U|<t$ and accept $t=1$ after this check. Greedily remove $t-1$ independent classes one at a time. Each class is built by choosing an available vertex, then discarding it and its neighbors from the candidates for that class. Only the chosen vertices leave the residual set. If after $j$ classes fewer than $t-j$ vertices remain, reject since a clique uses at most one per class. Otherwise a sought clique must meet the residual set. Branch on its first residual vertex $v$ in the loop order and recurse for $t-1$ in its neighbors in the **original** $U$ minus earlier branch vertices. This retains vertices from the independent classes as potential clique members. Every sought clique is covered by its first such branch.

The C++ position index is $49x+y$; indices 0 and 49 are the anchors. The bit at position $d$ of the mask tests exactly membership of norm $d$ for $0\le d<49$. All distance calculations before reduction are bounded by $2\cdot48^2$. Vertex sets use arrays of unsigned 64-bit words sized to contain the candidate list, with a final capacity of $38\cdot64>49^2$. The search makes no numerical or geometric approximations.

This contradicts the forced clique and completes the board theorem, hence also the stated metric theorem.

## Reproduction

Use Python 3.10+ (standard library) and a C++17 compiler with the GCC bit-count and trailing-zero builtins. Keep assertions enabled. In the packet directory run:

```sh
python3 -IB profiles.py > masks.txt
g++ -std=c++17 -O3 -Wall -Wextra -pedantic cliques.cpp -o cliques
./cliques < masks.txt
```

Check the Python diagnostics on standard error against `profiles.txt` and the C++ result against `cliques.txt`. The ASCII stream `masks.txt` is generated, not an input premise. It lists the lower bound and decimal mask per line, sorted by the tuple of allowed residues. Its SHA-256 is `48b15620b2102e033762619beec685fdc262b2326945c4dc0b9d37d8abd37a75`. The checks do not require downloads, a solver or a choice of a search timeout. This is a computer-assisted proof, not formal proof-assistant verification; no priority claim is made.

[cluster]: https://github.com/blakestone-x/math/blob/15df35347889770b84ee129b79f08935beb58a63/Erdos-132-convex-lattice/small-separated-clusters-and-binary-norm-residues-2538/theorem.md
