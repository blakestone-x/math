# Two rare distances at a nonsplit seven-element metric place, with arbitrary ramification

**Theorem (computer-assisted).** Let $S$ be $n\ge5$ distinct planar sites. Let $F\subset\mathbb R$ be generated over $\mathbb Q$ by the ratios of positive squared distances of $S$. For noncollinear $S$, write $\delta$ for the Gram determinant of two independent site differences after normalizing one squared distance to one. Suppose that $F$ embeds in a complete discretely valued field $K$ of characteristic zero with residue field $\mathbb F_7$, and that $-\delta$ is nonsquare in $K$. Then two distinct positive distances of $S$ occur at most $n$ times each, counting unordered pairs. Collinear $S$ needs no arithmetic assumption.

There is **no restriction on $e=v(7)$**, where $v$ is normalized to have value group $\mathbb Z$. This extends the metric conclusion of [2595][mod49] beyond $e=1$. It is a sufficient condition for the first question in [Erdős–Pach #132](https://www.erdosproblems.com/132), not a statement that such a place always exists. In particular it does not cover split places. The earlier finite theorem for the ring of integers modulo 49 by itself does not suffice for the new case.

The distinction is a carry. In a ramified field the first discrepancy among normalized lengths can appear **before** the integer 7 becomes visible. Its linearized norm equation has many solutions, including large constant-digit boards. We force a large board to have just such a common digit, then exploit the multiplicities of the lengths **outside** that digit on other boards. If only the diameter differs we pass to a later digit, controlling exactly the contribution of boards on which that passage is unavailable.

## 1. Reduction to point sets with distinct residues

Call a realized length rare if its multiplicity is at most $n$. On a line each distance has at most $n-1$ pairs by looking to the right, and there are at least two. Otherwise suppose the theorem fails. By [2199][forest] the diameter $D$ has a forest as its graph. It is rare, so every non-diameter length occurs more than $n$ times.

Place the ends of the normalizing segment at $(0,0),(1,0)$. Polarization puts all inner products in $F$. Taking $\delta$ to be the square of the nonzero vertical component of a site gives every site in the form $(x,\sqrt\delta\,y)$ with $x,y\in F$, by inner products with that site. Replacing the two independent differences changes the determinant by a square in $F^\times$ by change of basis; rescaling the chosen squared distance also does so. Under the embedding, use the local points $z=x+\sqrt{-\delta}\,y$ in $L=K(\sqrt{-\delta})$. Their difference norms are the images of normalized squared lengths. A rational affine identity among the local points transfers back, by injectivity on the two coordinates. For this purpose the points in one part may be translated and multiplied by any common nonzero element of $L$.

Write $\pi$ for a uniformizer and $v(0)=\infty$. A unit with square residue is square: starting at a root modulo $\pi$, the iteration $a\mapsto(a+u/a)/2$ for $a^2=u$ at least doubles the error valuation. In particular a unit congruent to one modulo $\pi^g$ has a square root with the same congruence.

If $v(-\delta)$ is odd, choose a basis $1,T$ with $T^2=\pi u$ for a unit $u$. The norm valuation of $a+bT$ is $\min(2v(a),1+2v(b))$. Let $j$ be the largest norm valuation of a nonzero difference and partition by difference norm valuation at least $j$; this is an equivalence relation by the formula. For $j=2s$ the first coordinates within each part, relative to one origin and divided by $\pi^s$, have distinct residues, and for $j=2s+1$ use the second coordinates. A fixed length within a part prescribes the square of the corresponding residue difference, up to the common unit factor $1$ or $-\bar u$ after dividing the norm by $\pi^j$. Thus its degree is at most two per point across the parts. No length occurs both within and between parts by valuation. There is at least one within-part pair; if at most one non-diameter length occurs within parts the [cluster theorem of 2538][cluster] applies, and otherwise the degree bound already gives two rare lengths.

In the even case $-1$ and the unit remaining after removal of an even power of $\pi$ from $-\delta$ both have nonsquare residue; thus $\delta$ is square in $K$. Use $1,i$ with $i^2=-1$ as basis of $L$. Write $q(x,y)=x^2+y^2$. Anisotropy modulo $\pi$ gives
$$
             v(q(x,y))=2\min(v(x),v(y)).
$$
Take the largest minimum coordinate valuation $j$ of a nonzero site difference and partition by coordinate congruence modulo $\pi^j$. In each part subtract an origin and divide by $\pi^j$. These parts are our **boards**. Their coordinates are integral, their reductions are separately injective in $\mathbb F_7^2$, and within-board norms have undergone a common scaling. Every within-board length has its entire original multiplicity within boards.

Call a within-board non-diameter length a rich label. Write $r$ for the number of rich labels; by [2538][cluster], $r\ge2$. The only possible further label $D$ may be absent. A label determines a single unit norm $Q$ and hence a **color** $c=Q\bmod\pi\ne0$. Boards with collinear residues can now be discarded, including boards of size at most two: each color has degree at most two there by the one-dimensional square equation. Consequently on the remaining boards, of total population $N$, every rich label still occurs **more than $N$ times**, and none disappeared. From now on ignore $D$ if absent on these boards.

The eight residue vectors of any fixed nonzero norm give at most $4N$ pairs of that color, hence at most three rich labels per color, $r\le18$. Summing the rich counts gives some board with more than $rm$ non-diameter pairs for its own size $m$. In particular there is a **large** board, by which we mean
$$
                        m\ge 2r+2.                                      \tag{1}
$$
We will need properties of *every* board satisfying (1), not only one of strict excess.

## 2. Normalizations, linearized norms, and the small cases

We describe a stage on assigned labels. Initially assign all labels. A later stage may assign only the rich labels; then use whole boards without $D$, and specified noncollinear subboards without $D$. A local stage on a single board uses only the labels actually occurring there. All these boards have distinct residues and units as pair norms.

For $1\le c\le6$ put $\widehat c=c^7\bmod49$, using its integer representative. These lifts are multiplicative modulo 49: replacing an integer by another congruent modulo 7 does not change its seventh power modulo 49. Divide by the vector of any assigned pair, scaling the norms so that one assigned $Q$ is 1. Define
$$
 g=\min\big(\{e\}\cup\{v(Q/\widehat c-1):Q\text{ assigned}\}\big),
 \qquad
 \tau=\begin{cases}\pi^g,&g<e,\\7,&g=e.\end{cases}
$$
For each label use its **digit** $H=(Q/\widehat c-1)/\tau\bmod\pi$. Encode $(c,H)$ by the unit
$$
                 w(c,H)=\widehat c(1+7H)\pmod {49}.                       \tag{2}
$$
For $g<e$ this is a convenient multiplicative encoding, not reduction of $Q$ modulo 49. At least two assigned digits differ then, since our anchoring digit is zero and the minimum is attained. We call this the **tangent** case; $g=e$ is the **carry** case.

After translation and norm-one rotation on any noncollinear residue board under consideration, its points can be written $a_i+\tau V_i$ for their ordinary integer residue representatives $a_i\in\{0,\ldots,6\}^2$ and integral vectors $V_i$. Indeed first move an origin to zero. Rotate a second vector onto its residue representative times the square root, congruent to one modulo $\pi^g$, of the ratio of its actual norm to the representative's norm. This rotation is multiplication by a norm-one quotient reducing to one in the residue extension. Take a third vector independent in residue. Its dot product with the second and its squared norm agree with the integer values modulo $\pi^g$ by polarization, since all pair norms do and $g\le e$. Its determinant with the second vector has square fixed by the Gram identity, and its sign modulo $\pi$ picks the unique congruence modulo $\pi^g$ (the opposite sign differs by a unit). Thus this vector too has the required coordinates. Dot products against the two independent vectors give all others by an invertible matrix.

For differences $a=a_i-a_j$ and $V=V_i-V_j$ we therefore have
$$
\begin{array}{ll}
 g<e:& c=q(a)\bmod7,\quad H=2a\cdot V/c\bmod7;\\
 g=e:& w(c,H)=q(a+7V)\bmod49 .
\end{array}                                                              \tag{3}
$$
In the first line integer carries disappear after division by $\pi^g$ and reduction modulo $\pi$. In the second, modulo $7\pi$ one needs only the residues of the velocities, and an integer divisible by $7\pi$ is divisible by 49. In particular no identification of the entire valuation ring modulo 49 with the integers modulo 49 was made.

We may translate and divide by a chosen pair vector to put its ends at $0,(1,0)$, scaling the other boards by the same factor. Then both anchor velocities are zero. The norm codes are divided by that pair's code. More generally colors can be scaled by any nonzero residue factor and digits shifted by any common amount: lift a vector of the prescribed nonzero residue norm and correct its norm to the desired unit by a scalar square root of a ratio congruent to one. Apply the same similarity across boards and use the preceding coordinate normalization as needed. The norm on $\mathbb F_7[i]$ represents every nonzero color, also seen directly from the eight vectors of each color. At a fixed stage keep $g$ unchanged while making these similarities: codes multiply by (2) because the factors used have the specified color and multiplicative expansion modulo $\tau\pi$. In the tangent equation alone we may additionally multiply all digits and velocities by any common nonzero residue scalar.

### A one-label-per-color obstruction

Suppose all pairs in an anchored residue configuration use **one actual label per occurring color**. With ordinary representatives $a_i$, one variable $t_c$ per color other than 1, $t_1=0$, and both anchor velocities fixed at zero, consider the rows
$$
       2(a_i-a_j)\cdot(V_i-V_j)-t_c
         +\epsilon\,(q(a_i-a_j)-c)/7=0\pmod7.                            \tag{4}
$$
Here $c$ is the ordinary integer color, not $\widehat c$. If the homogeneous system ($\epsilon=0$) has zero kernel and the carry system ($\epsilon=1$) is inconsistent, there is no actual lift. Indeed normalize the chosen pair exactly. If any point coordinate or common norm differs from its integer representative at valuation less than $e$, divide the equations by the smallest such power of $\pi$ after subtracting the representatives. The leading nonzero terms solve the homogeneous system. Otherwise subtract and divide by 7 to get the carry system. This argument does not require a noncollinearity assumption.

The following residue bounds and checks are in `profiles.py`. At sizes $3,5,8,10,15$ the minimum numbers of colors are at least $2,3,4,5,6$, respectively. For the first four bounds fix the horizontal pair by similarity, choose every color set containing 1 of the proposed smaller size (padding allowed), and adjoin positions adjacent to every previous one in decreasing order. For the last, a missing color could be normalized to 1; anchor the origin and seek 14 more mutually compatible positions by the clique rule in §4.

For $r=2,3$, respectively, a board with strict excess has size $6,7$ or $8,9$. It uses exactly $r+1$ colors, hence one label per color including $D$. Some color count must be strictly below $\binom m2-rm$. The numbers of anchored residue sets in size order are $50,1,931,36$. The count test leaves $0,0,14,36$; each survivor has zero homogeneous kernel and inconsistent carry equations in (4). Hence $r\ge4$. Every large board now uses at least five colors and, if $r\ge7$, all six.

## 3. Profile constraints

For each of the two color groups $(1,2,4)$ and $(3,6,5)$ use a profile: the three multisets of digits of the rich labels, with repetitions for **actual distinct labels**, not for pairs. Scale an actual assigned $D$ to code $(1,0)$ if present, meaning $c=1,H=0$. Otherwise allow the same extra position as a dummy, without requiring a pair there. Call that group marked and the other free. Identify the free group temporarily with $(1,2,4)$ by division by $\widehat3$. Each group has at least two occupied colors counting the allowance, by a large board, and at least one rich label.

### Projection and the strict witness test

In coordinates for the square group its pairs are exactly those on the four parallel classes of lines of slopes $0,\infty,\pm1$ in the residue plane. In the tangent case write positions on a line as $a_0+x_i u$ with $q(u)=1$ and distinct $x_i$ in $\mathbb F_7$. Put $v_i=u\cdot V_i$. By (3) the pair contributes
$$
            c=(x_i-x_j)^2,\qquad H=2(v_i-v_j)/(x_i-x_j).
$$
In the carry case use unit direction vectors $(1,0),(0,1),(5,5),(5,-5)$ modulo 49. Project the lifts onto the direction by dot product. Differences perpendicular to it vanish modulo 7 and thus their squares vanish modulo 49. The code is just the square of the difference of the longitudinal positions $x_i+7v_i$ modulo 49. Both projections apply after the similarity to identify the free group.

For a profile write $b_t$ for the number of rich labels at position $t=(c,H)$ and $k=\sum b_t$. A compatible line has population $s$ and histogram $a_t$ of all pairs in its projected positions, using only the specified support (allowing the extra marked position). For each nonempty subset $J$ of the positions with $b_t>0$ require **some** compatible line with
$$
                   4\sum_{t\in J}a_t>s\sum_{t\in J}b_t .                  \tag{5}
$$
Each $J$ gets its own witness. Initially this follows by summing over all lines, since every pair in that group occurs once, every site four times, and each rich label has more than $N$ pairs. The possible sharing of a rich position with $D$ only increases the left-hand side. A second use of the profile argument will prove (5) separately.

The enumeration takes every set of $s=2,\ldots,7$ distinct longitudinal residues and every projected velocity list. Fix the first two velocities to zero and restore seven common digit shifts. This is lossless: in tangent coordinates subtract an affine function of $x_i$ from $v_i$, and for carry coordinates apply the affine map taking the first two lifts to their integer representatives. Its slope is 1 modulo 7, so the code digits undergo one common shift. Drop lines using more than four digits at color 1 or more than three at 2 or 4. This leaves 3,682 distinct tangent line supports with 6,139 histograms and 3,829 carry supports with 5,733 histograms.

For each of the three multiset sizes choose 0 through 3. In the free group a cyclic color rotation and common digit shift may put a zero in the first multiset; these transformations are undone below. Generate candidates by taking every line support with some histogram satisfying $4\binom s2>sk$, necessary by (5) on the whole support. In the marked case remove the position $(1,0)$ from that line support if present, since the allowance may supply it. Fill each multiset to the desired size containing the remaining positions, allowing repetitions and allowing $(1,0)$ itself as a rich position. Deduplicate and test (5) for every nonempty $J$ against **all** compatible histograms, not just the preliminary lines. The counts are:

| Regime | Group | Candidates | Pass (5) | Expanded supports |
|---|---|---:|---:|---:|
| tangent | marked | 453308 | 3561 | 1622 |
| tangent | free | 110007 | 634 | 1344 |
| carry | marked | 158136 | 1213 | 656 |
| carry | free | 28443 | 189 | 469 |

For the last column restore all three rotations and all seven translations in the free group and adjoin $(1,0)$ in the marked group. Keep the smallest rich count for identical supports after forgetting repetitions. Separately preserve the multisets for §5.

### Joint masks

Take all pairs of expanded supports with the free positions returned to their original colors. Let $r_0$ be the larger of 4 and the sum of the two stored minima; $r\ge r_0$. Let $h_0=5$ if $r_0<7$, and 6 otherwise. If there are $u$ nonempty color lists, discard $u<h_0$. Of the $u-h_0+1$ shortest lists (tie order $1,2,4,3,6,5$), some list must have an actual pair on any large board. For each code $p$ in these lists divide the entire allowed support by $p$ in the encoding (2), and keep the resulting mask with the smallest $r_0$ wherever repeated. This covers at least one actual choice of anchoring pair on every such board without assuming any particular label occurs on it. The counts are 1,402,009 tangent masks and 204,148 carry masks.

## 4. A large board is flat at the tangent stage

For this section assume (5), a large board whose pairs are assigned and the stage normalization of §2. The **carry case is impossible**; in the tangent case **every pair of this board has the same digit**, before or after a common similarity. Here are the details of the tests and the extra consequences of actual equalities that prove this.

### Anchored search

An index $49(x+7u)+(y+7v)$ encodes a residue $(x,y)$ and velocity $(u,v)$ with all four integers from 0 to 6. Use (3), equivalently the tangent code
$$
                    \widehat c+14\,a\cdot V\pmod {49}
$$
for differences, and zero for coincident residues. Fix indices $0,49$. Take all positions with both anchor codes allowed and join two if their difference code is allowed. No mask includes zero. A large board gives a clique of $2r_0$ more points. In carry mode there are **no such cliques**. This repeats [2595 §§3–4][mod49] in this packet, using (5) rather than requiring that all boards be available to the search.

In tangent mode separate velocities of the form $V=\eta y$ with a fixed vector $\eta\in\mathbb F_7^2$ on the whole board. These are precisely the restrictions of affine velocity fields vanishing at the two anchors. A position with $y\ne0$ forces a type $\eta$, a zero velocity at $y=0$ is neutral and a nonzero velocity at $y=0$ violates the form. Failure of this form can be witnessed by at most two positions and hence retained when restricting to $2r_0$ extra sites. The non-affine search requires such a violation. The local and red tangent searches below instead require some nonzero velocity, using just the type zero for a zero velocity and the violating type otherwise.

The clique rule in `cliques.cpp` seeks $j$ more vertices from a set $U$. Reject $|U|<j$; at $j=1$ check the final type condition directly. Greedily remove $j-1$ independent classes, selecting one vertex at a time and excluding its neighbors only from the class under construction. After $t$ classes fewer than $j-t$ remaining vertices rule out a clique. Otherwise any solution must hit the remainder. If the partial choice has not yet violated the unwanted type form, any solution also has to hit the set of candidates incompatible with a proposed common type: use the forced type, or if none is forced, any frequent candidate type. Either hitting set suffices. Branch on the first hit and recurse on its neighbors in the **original** $U$ minus earlier branch vertices. This covers every sought clique. Carry mode accepts every type. All codes are below 49, calculated with bounded integers; candidate bitsets have capacity up to $38\cdot64>2401$.

### Actual parallelograms

Suppose four lifted sites $i,j,k,l$ have $a_i+a_j=a_k+a_l$ modulo 7, with $a_i,a_j,a_k$ noncollinear. Assume both opposite pairs of sides have equal **actual** lengths, namely $ik=jl$ and $jk=il$. Then the exact local vector identity $z_i+z_j=z_k+z_l$ holds. Indeed the predicted fourth point $z_i+z_j-z_k$ solves the two circle equations at $i,j$. The only other possibility is its reflection across the line $ij$, by resolving into the chord direction and its perpendicular. The chord norm is a unit and the perpendicular component is nonzero in residue, so the reflection has different residue in odd characteristic. This selects the predicted point. We use this only when the codes force actual equality, not by assuming equality of norms from residue alone.

### Non-affine survivors

The search leaves six masks of lower threshold 8 and twelve of lower threshold 9. For each, `terminals.py` enumerates all maximal anchored cliques of size at least $2r_0+2$ **without** a type restriction. There are eight per mask, each of size 21 including the anchors. Each uses nine codes; each code count exceeds three times its maximum vertex degree, so all nine occur even after any three deletions. Hence $r$ is 8 or 9: the lower threshold is at least 8 and $r\ge10$ requires 22 sites. If $r=8$ each of the nine codes has only one possible actual label on this board. If $r=9$ at most one code could split between labels.

On each maximal clique form the rational rows $e_i+e_j-e_k-e_l$ of the preceding parallelograms, initially requiring equality of side codes. The checker finds a partition into three parallel residue lines of seven points each such that every row balances each line (the two pairs of opposite vertices have the same multiset of line indices). For $r=8$ restrict to any 18 sites of a threshold-8 clique. For $r=9$ restrict to any 20 sites of any survivor and discard all rows using an arbitrarily specified possibly split code as a side. The nullities modulo 2 are always 3: 63,840 tests for 18 sites, 27,216 for 20. Thus the rational nullity is at most 3, and the three independent line indicators attaining it span the kernel, also over $K$. All retained rows are actual identities for the appropriate split-code choice. The lifted points would be constant on each retained line, contradicting distinct residues.

Here and below maximal-clique enumeration keeps candidates and already-processed vertices compatible with the partial clique, pivots on either kind and branches on candidates not adjacent to the pivot (including the pivot if available). A not-yet-processed maximal extension must meet this set, or the pivot could be added. After a branch move that vertex to the processed set. Output when both sets are empty. If $f$ more designated candidates are needed one may delete any candidate that even with itself and its remaining neighbors cannot supply $f$ designated vertices, and prune if the total is too small. This loses no qualifying maximal extension. For the present test all candidates are designated.

### Affine survivors

Let $\eta=(A,B)\ne0$. A residue displacement $(x,y)$ of color $c$ now forces the digit $2y(Ax+By)/c$. For each mask and all 48 possible $\eta$, `affine.cpp` computes the allowed 24 displacement pairs up to sign. If even one displacement is forbidden, the board has size at most 21: in each of its seven parallel 7-cycles at most three sites may occur. For $r_0\le9$ search the displacement graph on the 49 residues with the same anchors and clique rule, reusing a failed search for the same displacement set at larger thresholds. At most $r_0$ displacement pairs cannot supply degree $2r_0+1$. There are no partial-step survivors.

In the full-step case the counts of (mask, $\eta$) pairs for $r_0=14,15,16,17,18$ are $12,168,1140,120,504$ and there are no others. Thus $m\ge30$. Every displacement actually occurs since $2m>49$ (intersect the board with its translate). In each survivor the digit counts in one group are $3,3,3$ and in the other $2,2,2$, so 15 codes occur. In the three-digit group each color has at most three rich labels. At most one such color can admit a fourth label, due to $D$. Thus all the codes in this group force individual actual labels except for at most **one** potentially split code, not necessarily the code of $D$. If a split occurs at least 16 labels occur, so $r\ge15$ and $m\ge32$.

For fixed color the four displacement pairs up to sign are paired by perpendicular rotation. The digits of a vector and its perpendicular sum to $2B$. In a three-digit color the sole repeated digit among the four is therefore fixed by $t\mapsto2B-t$ and its two displacement pairs are perpendicular to one another. Consequently an ambiguous digit costs at most one perpendicular pair of unoriented displacements. By residue similarity take the three-digit group to square colors, and in the ambiguous case take the potentially lost displacements to $\pm(1,0),\pm(0,1)$ by dividing by one of them. Such a similarity lifts by multiplication, preserving the exact parallelogram identities.

Use every noncollinear residue parallelogram whose two side vectors are in this square group, omitting the indicated four vectors in the ambiguous test. Each gives an actual equality row since opposite displacements agree up to sign and all relevant codes are unambiguous. For each coordinate write $M$ for the integer row matrix and $x$ for the vector of integer residue representatives. A necessary system is
$$
                    M u+Mx/7=0\pmod7.                                    \tag{6}
$$
Indeed $Mx$ is divisible by 7. If a mod-7 left relation on $M$ is lifted to an integer row $w$, then $wM/7$ is integral and annihilates the actual lifted coordinate in characteristic zero. Reducing modulo $\pi$ gives $wMx/7=0$ modulo 7. This left-kernel criterion proves solvability of (6), **without** claiming that the actual velocities are divisible by 7.

`parallelograms.cpp` generates 2,646 rows on the full plane in the first case and 1,813 in the second. It includes each row using its least vertex $i$, opposite $j$, and the remaining two ordered $k<l$. It searches for a subset of size at least 30 or 32 respectively on which both coordinate systems (6) are consistent. Choose residue rows in decreasing population order, breaking ties by increasing height. Translate a maximal row to height zero and take its least cyclic horizontal translate, legitimate since an actual lifted set can be translated before forming (6). With $p$ points chosen and $s$ rows left including the next, its population must be at least the ceiling of the remaining demand divided by $s$. Try every allowed height and every seven-bit row mask of that population. As each site is added, eliminate every newly completed equation modulo 7, pruning only on inconsistency and undoing pivots on return. No branch reaches either target.

Thus all nonzero affine types have been excluded too. The remaining anchored tangent velocity is zero throughout, so the original board has a common digit as claimed.

## 5. The palette on a large board

Fix a large board at a tangent stage satisfying (5); as before every pair on this board is assigned. Write $h$ for its common digit. At least one assigned label has another digit, by §2. Thus there are at most $r$ **actual** labels available at $h$.

### Local profile test

We give a second, local necessary condition that makes **no** assumption about high multiplicities on a particular board. Suppose the board has size at least $2a+2$, with a bound $y_c$ on the number of its actual labels of each color, $0\le y_c\le4$. Suppose its occupied colors are known, including 1 after normalization, and both groups occur. Start §2 afresh on the actual labels of this board only, choosing a pair of color 1 as anchor. In the tangent case the new assigned digits cannot all agree, so some normalized velocity is nonzero. In the carry case no such requirement is imposed.

In each group, in one parallel class some line has at least
$$
                       \left\lceil(2a+2)/7\right\rceil
$$
sites. Take **all** projected line supports of at least that population as in §3, here allowing up to four digits in each color. Enlarge each support independently to sets of exactly $y_c$ distinct digits, trying every possibility. Even if labels share digits, one such enlargement contains every digit actually occurring on the board. Require 0 in the first color's list. In the tangent case we may take the lexicographically smallest simultaneous nonzero scalar multiple of the three first-group digit sets, sorting each set. The same multiplier acts on the free group; all free possibilities are retained. This is allowed because the tangent equations are homogeneous in velocities and digits and the projected witnesses scale as well. Combine the two groups and seek $2a$ additional sites by the anchored graph search. The local tangent filter is just **nonzero**, not non-affine; restricting to the target size retains a witness if there is one.

First apply this to a board with exactly $b'$ actual labels and size at least $2b'+2$. For $b'=1,2,3,4$ this is impossible by the respective residue bounds at $3,5,8,10$. For $5\le b'\le7$ use $a=b'$ and enumerate the actual label counts $0\le y_c\le4$ with sum $b'$, at least five positive entries (all six when $b'=7$). Under multiplication of the colors by any nonzero residue take the least such vector with first entry positive in order $1,2,4,3,6,5$. This is legitimate by a similarity, then the choice of a pair of color 1. The local check in `small.py` gives:

| $b'$ | count vectors | tangent masks tested | carry masks tested | survivors in either test |
|---:|---:|---:|---:|---:|
| 5 | 1 | 686 | 2401 | 0 |
| 6 | 6 | 11956 | 52822 | 0 |
| 7 | 1 | 4095 | 16632 | 0 |

These are tests after the two local projections, not counts of points or of embedded real configurations. The per-color bound of four holds since at most three rich labels and at most one $D$ are available. Therefore the large board, having at most $r$ actual labels, uses at least eight; $r\ge8$ and **all six colors occur at $h$**.

As an optional independent check of just the last small-palette step, [Amit and Claude, version 3][ac], Theorems 1 and 28, exclude 14 sites with at most six distances and classify 12 sites with at most five and 16 with at most seven as triangular-lattice pieces up to similarity. Noncollinear points on such a piece give determinant class $3$: after normalizing by a lattice distance the squared oriented area of two independent differences is three times a nonzero rational square. Then $-\delta$ would be square in $K$, since $-3\equiv4\bmod7$. The proof here does not require that classification.

### Remaining profiles

Call the rich labels outside digit $h$ **red**, and let their number be $k$. Retain the marked allowance even if it is a dummy. Let $y_c$ count the available labels at $h$ in color $c$, including the allowance if at $h$, and put $b=\sum y_c\ge8$. If the allowance is at $h$ we have $r=b+k-1$; otherwise $r=b+k$. In particular $m\ge2(b+k)$ for any large board. There is no assumption that every available label occurs on the chosen board.

Revisit the passing tangent profiles of §3 with repetitions kept. For each group take every digit common to its three colors and translate it to 0, recording the translated marked allowance separately. This gives 4,134 marked and 468 free triples. Pair them arbitrarily; this can only enlarge the possibilities since the common digit was originally the same in both. In these coordinates $h=0$. Retain $b\ge8$, and count the nonzero-digit entries **excluding the marked allowance** to obtain $k$.

For $k\ge5$, group the vectors $(y_c)$ up to the six color scalings and keep the smallest $k_0\ge5$ for each: there are 63, of which 47 have $k_0=5$ and 16 have $k_0=6$. Apply the local test above with $a=b+k_0-1$. Here all six colors really occur on the chosen large board, so any of the six scalings is allowed before anchoring. Padding may also include an unused dummy position. The 799,316 local tangent tests and 474,362 local carry tests leave no admissible clique. Thus $k\le4$.

## 6. Up to four red labels

Suppose $1\le k\le4$. We prove there is **no board with all its pairs assigned** at this stage for which
$$
                 E_{\rm red}>k m,                                        \tag{7}
$$
where $m$ is its size and only true red pairs are counted. Initially there must be such a board by summing true rich counts. The later stage of §7 will justify the same requirement.

Delete vertices of red degree at most $k$ until none remain. Strict excess persists, so there is a nonempty remaining set with minimum red degree at least $k+1$ and a center of red degree at least $2k+1$. Restrict the existing coordinates to these sites. Use a red neighbor as second anchor; after division by the pair vector the two anchor velocities can be taken zero, by the normalization of §2 (or directly by the first-order similarity). Now the red pair has code $(1,0)$ in color-digit notation and the old flat digit is nonzero. Scale all digits and velocities to make the flat digit $-1=6$.

### Constant stars

If every red neighbor of the center has velocity zero, choose any $2k+1$ of them. The resulting $2k+2$ sites have only digit zero, hence at most $k+1$ actual labels including a possible $D$. They need at least $k+1$ colors by §2, so have exactly one actual label per color. In particular $D$ must be present, on a color missing at the center, forming a forest. The anchored residue enumeration with $k+1$ colors and (4) gives:

| $k$ | anchored sets | missing some color at center | choices of forest color missing there | rejected by (4) |
|---:|---:|---:|---:|---:|
| 1 | 9 | 0 | 0 | 0 |
| 2 | 50 | 0 | 0 | 0 |
| 3 | 931 | 224 | 182 | 182 |
| 4 | 129960 | 51885 | 42597 | 42597 |

In every last-column test the kernel is zero and the carry system is inconsistent.

### Other stars and their entire cliques

Otherwise retain a nonzero-velocity red neighbor. In the translated profile coordinates $h=0$ above let $W$ be the support of the other digits including a possible allowance there. Let $G$ be its rich support only: omit a position occupied **solely** by the allowance. This gives 34,314 triples $(k,W,G)$ for $1\le k\le4$. For each $(c,t)\in G$ the second anchor normalization just used transforms positions by
$$
                  (j,z)\longmapsto (j/c,\ z/t-1).
$$
Keep the full mask consisting of the images of $W$ and all six flat positions at digit 6, and the spoke mask of images of $G$. For a repeated pair of masks keep the smallest threshold $k_0$. All true red pairs remain in the spoke mask, though $D$ could share a position. The anchored clique test now admits candidates only if their code to the origin is in the spoke mask and their code to the second anchor is in the full mask. Use the full mask among them. Require $2k_0$ candidates forming a clique with at least one nonzero velocity. This is necessary by the chosen center and red neighbor, since $k\ge k_0$.

| $k_0$ | mask pairs | passing star test |
|---:|---:|---:|
| 1 | 36 | 9 |
| 2 | 911 | 200 |
| 3 | 7696 | 822 |
| 4 | 7924 | 143 |

For each passing mask pair build the full anchored graph **without restricting the remaining vertices to the spokes**. Mark candidates whose code to the origin is a spoke. Enumerate all maximal anchored cliques with at least $2k_0$ marked candidates, including a marked one with nonzero velocity, by the pivot rule in §4. For the next test count an edge anywhere in the clique as red whenever its code belongs to the spoke mask. This enlarged red graph contains the true red graph. Every actual core above lies in at least one enumerated maximal clique.

In each such clique repeatedly strip vertices of enlarged red degree at most $k_0$. Enumerate subsets by deleting nonanchors in increasing index order and repeating this stripping after each deletion. A desired core cannot itself be stripped: its true minimum degree is at least $k+1$. Stop branches losing an anchor, the required marked count or nonzero witness, or whose remaining enlarged red maximum degree is at most $2k_0$. Record every surviving subset of size $m'$ with enlarged red edge count $E^+>k_0m'$, whether or not still extendible. This covers each required core, as one may delete the vertices outside it in order, skipping those already stripped. Counts here allow repeats across maximal extensions.

Every recorded case has $E^+\le(k_0+1)m'$, so an actual core with (7) requires $k=k_0$. Each has exactly $k_0$ distinct spoke codes and exactly one further nonflat code. The spoke codes must consequently have one actual red label each; the extra code occurs and must be $D$ alone, not a dummy. The exhaustive terminal counts are:

| $k_0$ | $m'$ | $E^+$ | pairs in extra code | cases | contradiction |
|---:|---:|---:|---:|---:|---|
| 2 | 8 | 17 | 7 | 15 | diameter cycle |
| 2 | 8 | 18 | 4 | 5 | diameter cycle |
| 3 | 9 | 28 | 4 | 40 | mixed Gram rank 20 |

A cycle is detected by merging components one edge at a time. For the other 40 cases assign four indeterminates to the four nonflat **squared lengths** in the original plane. In this calculation $Q_{ab}$ denotes that real squared distance, not its local image. At each base site $i$ the matrix with entries $Q_{ia}+Q_{ib}-Q_{ab}$, where $Q_{aa}=0$, is twice a real planar Gram matrix. Consider the three-row and three-column minors for which all required nonzero-distance entries are among those four positions, stopping when the rank certificate is complete. The row and column triples need not agree. Expand in the 20 degree-three monomials on four variables by the signed permutation formula. The integer coefficient rows have rank 20 modulo 101, hence over the rationals. This would force the four cubes, in particular, all to vanish. No equalities are needed on the other digit. This rules out (7).

## 7. When only the diameter differs

At the initial stage we have exhausted all cases except $k=0$. Since some assigned digit differs from $h$, this requires an actual $D$ at a different digit. Here $b=r\ge8$. On each board containing $D$, normalize at any $D$ pair and scale velocities and digits so that its code is $(1,0)$ and every ordinary (non-diameter) pair has digit 6. Call boards containing a $D$ pair **exceptional** and the other boards normal.

With these seven allowed codes there are 54 candidates beyond the two anchors. The maximal-clique test and all subsets containing the anchors in `terminals.py` give the following for every exceptional board, using only necessary constraints. Size two is immediate.
* Its size $m$ is at most 9 and **each ordinary color** contributes at most $4m/3$ pairs.
* If $m\ge6$, some residue line has $s+p$ sites and there are $d=1$ or 2 sites outside. Every $D$ edge goes from that line to an outside site; $p\ge1$ sites on the line are incident to $D$, $p+d\le3$, and $s\ge2$. Here the check tries lines through every two residues and uses the actual code $(1,0)$ to mark $D$, since no ordinary pair shares that digit.

The second fact leaves a noncollinear $D$-free subboard consisting of the $s$ unmarked sites on the line and the $d$ outside sites. The entire exceptional board is **not** presumed to pass to the next stage.

### A new profile test without the diameter

Assign only the $r$ rich labels and use §2 anew. Renormalizing the original norms at a rich pair translates the former common rich digit to zero, so the new $g$ is strictly larger, at most $e$. Use a dummy marked allowance. All normal boards pass to this stage. Some normal board has strict excess in ordinary pairs since the exceptional boards have at most $4m$ pairs each and $r\ge8$. Thus a normal large board exists.

We verify (5) for the new profiles. If $B=\sum_{t\in J} b_t=1$, a single projected pair in its prescribed position is a compatible two-site line with $4>2$; every digit of any prescribed square color is attainable in both projections. Let $B\ge2$ and suppose there is no strict witness. On normal boards the counts in $J$ total at most $B$ times their population by summing the four directions. On an exceptional board of size at most five even all pairs number at most $2m$. For $m\ge6$ use the displayed line description. The residue coordinates in this stage differ at most by similarities from the old coordinates (allow the color rescaling); the lines and the two groups of directions are preserved up to relabeling. The tangent-only rescaling of velocities and digits in the exception test did not change any residue position.

If $J$ belongs to the other group than that line's direction, there are at most $4d+\binom d2\le9$ possible pairs: each outside site has at most one neighbor on the line in each of four directions. For the same group use the new projection on the $D$-free subboard just described; the line of $s$ unmarked sites contributes at most $\lfloor Bs/4\rfloor$ by the absence of a strict witness. Add all other possibilities, allowing only three directions to the line per outside site since one is parallel. The total is at most
$$
             \lfloor Bs/4\rfloor+ps+\binom p2+3d+\binom d2
                       \ \le\ B(s+p+d)=Bm.
$$
For $B=2$ this follows for $(p,d)=(1,1),(1,2),(2,1)$ respectively from $\lfloor s/2\rfloor\le s+1$, $\lfloor s/2\rfloor+1\le s$, and $\lfloor s/2\rfloor\le2$ in the last case where $s+2\le7$. Increasing $B$ only improves the inequality. Hence these exceptional counts also cannot make the total exceed $BN$, contrary to strict richness. This proves (5) without assigning any later digit to $D$.

Apply §4 to the normal large boards. The carry case is impossible; at a tangent stage each such board has a common digit. Choose one and again call that digit $h$. This time some **rich** label is outside $h$, since $D$ is unassigned. The board uses at most $r-1$ true labels. In particular **$r=8$ is impossible here** by §5, even if the dummy happens to share $h$. The same observation applies at the initial stage with no actual diameter on the board when a rich label is missing and at most seven true labels remain. We therefore have $r\ge9$. Section 5 still gives at most four red labels since it used only (5) and one large board, with the allowance explicitly permitted to be a dummy.

### Recovering strict red excess on a normal board

For each board count the new true red pairs $E_{\rm red}$ and all ordinary pairs $E_{\rm all}$. Across all boards,
$$
         \sum\left(\frac{E_{\rm red}}k+\frac{E_{\rm all}}{24-r}\right)
                    >\left(1+\frac r{24-r}\right)N .                      \tag{8}
$$
Both counts use actual assigned lengths, including their occurrences on exceptional boards, not the compatibility of the latter with a later lift. Each red label there is bounded by its original ordinary color. Hence on an exceptional board the left summand divided by $m$ is at most
$$
          \frac43+\frac4{24-r}\le 1+\frac r{24-r}.
$$
The last inequality is equality at **$r=9$**, which suffices because (8) is strict. Any normal large board has common digit $h$: a different digit would use only the at most four red labels, impossible by the color bounds. It therefore has no red pairs, and $E_{\rm all}\le24m$ by $m\le49$. This also gives the non-strict bound in (8). There must remain a normal board of size at most $2r+1$ with strict weighted excess. There $E_{\rm all}\le rm$, so $E_{\rm red}>km$. This is impossible by §6.

The contradiction finishes the theorem for arbitrary ramification under the stated nonsplit hypothesis.

## Reproduction and scope

In a clean working copy of this directory, use Python 3.10 or newer with its standard library, a POSIX shell and GCC with C++17 support. Do not disable assertions. Run:

```sh
sha256sum -c SHA256SUMS
sh replay.sh > check.txt
cmp check.txt replay.txt
```

The replay compiles three local executables and generates the data and survivor streams in the working copy. The graph summaries go to standard error, redirected into the transcript by the replay; the survivor files themselves feed the terminal checks. The only inputs are the included sources; no solver, random seed, external catalogue or timeout is used. The full enumeration takes substantially longer than checking the output hashes. The large tangent stream is recomputed; the integer-carry stream has the same SHA-256 as that in [2595][mod49].

The only imported mathematical conclusions needed are the all-order diameter-forest reduction of [2199][forest] and the separated-cluster theorem of [2538][cluster]. The local tests, projections, carry profile enumeration and terminal exclusions here are included in full. The earlier mod-49 method is the source of the projection, normalization and clique tests. The result is computer-assisted, not formally verified; no novelty priority or solution without the stated place hypothesis is claimed.

[forest]: https://github.com/blakestone-x/math/blob/15df35347889770b84ee129b79f08935beb58a63/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[cluster]: https://github.com/blakestone-x/math/blob/15df35347889770b84ee129b79f08935beb58a63/Erdos-132-convex-lattice/small-separated-clusters-and-binary-norm-residues-2538/theorem.md
[mod49]: https://github.com/blakestone-x/math/blob/5c15a7e97226e31215e4f642384d6e882fe4d8bb/Erdos-132-convex-lattice/nonsplit-seven-all-orders-2595/theorem.md
[ac]: https://hexagonmath.org/pdf/2610.00534v3
