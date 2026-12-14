# A decorated six-vertex reduced diameter path without cuts at twenty-one sites

**Theorem.** Let a set of 21 distinct Euclidean plane sites realize exactly ten positive distances. Normalize the two largest to $D>1$ and one. Suppose the nontrivial diameter graph is one tree, and deleting all strictly intermediate diameter mates in its ordered fans leaves the six-vertex path $P_0,\ldots,P_5$. Assume at least one mate is deleted and no two diameter-isolates are at unit distance. Then the original set has two distinct realized distances each occurring on at most 21 unordered pairs.

A deleted mate is strictly between the extreme diameter partners of its same pivot, not an extreme leaf chosen arbitrarily. All multiplicities refer to the original sites. This is the decorated **no-cut** result. It makes no assertion for a different retained path, more than ten distinct lengths, different orders, or an arbitrary diameter forest.

## 1. Original unit roster and scales

Assume failure. All lengths other than the diameter are rich, meaning at least 22 pairs. Define
$$ p=D^2-1,\quad \sigma=D-1,\quad w=\sqrt{D^2-1/4}-\sqrt3/2,\quad m=\min_{X\ne Y}|XY|. $$
The third largest length $d$ has $d^2>1-p$ by [2199].

Write $u$ for the number of removed sites. Each such mate is an original leaf by [1867]. The five retained diameter edges follow the original oriented-diameter list in order, up to reversal; between two retained edges at a pivot there may be intermediate spokes. The four retained turns are therefore sums of four groups of positive original turns, with group lengths $s_1,\ldots,s_4\ge1$ and $s_1+\cdots+s_4=4+u$. The half-period order, unchanged by taking this subsequence, puts the retained sites in the cyclic order $P_0,P_2,P_4,P_1,P_3,P_5$, up to reflection. At each of the three boundaries between consecutive turn groups is one original unlike-step active mark: the fourth corner of the original three-edge window. A missing original mark is not restored using a retained mate. The two ordinary closing-leg marks are $P_0P_4$ and $P_1P_5$. They use the original extreme terminal edges: an intermediate mate does not border an ordinary closing gap [1867], [1960]. These five fixed pairs are the only possible active unit pairs; let $e$ denote the number actually unit. The order and leg positions on the retained path are the geometric facts of [2293, §1], not its no-decoration theorem.

A removed active site cannot be at unit distance from any isolate. Its pivot's two extreme partners are in the isolate's unit disk, which cuts a connected arc of width less than $\pi$ on the pivot's $D$-circle. Thus it strictly contains intermediate partners of the short fan arc. More generally every diameter fan lies in one arc of width at most $\pi/3$: relative to one partner every angle lies within $\pm\pi/3$, so the extreme angular difference is at most $2\pi/3<\pi$, and the diameter bound on their chord reduces it to $\pi/3$. The deleted active disks are consequently strict on the entire intersection of the retained disks, by the same argument for each point of that intersection. The six retained positive boundary arcs occur in center order by [2249, §1], with the two-isolate interior witness and its one/two-mate outside witnesses applied to the retained path. Every actual noncut double uses two consecutive retained supports, by [1867]. There are only six possible junctions: four seams $(P_{l-1},P_{l+1})$, $1\le l\le4$, and two ordinary sides $P_0P_5,P_1P_4$. Denote by $J$ the number selected as actual sites, and by $i$ the number of isolates with no unit contact. Since there are no cuts, every supported isolate has one or two active supports, and counting unit pairs gives
$$
 22\le\mu(1)=e+15-u-i+J,qquad
 e+J\ge 7+u+i,\quad e\le5,\quad J\le6.                     \tag{1}
$$
Consequently $u+i\le4$, and at least $u+i$ seams are selected. In particular $1\le u\le4$ and there is a selected seam.

The span $z$ of any retained seam is below one: in the retained strict polygon choose a disjoint diameter not crossing that side. A length at least one at the seam would force both crossed diagonals to be diameters by the strict diagonal-sum inequality, giving a three-edge diameter path between the seam's ends in addition to their original two-edge path, impossible in a tree. Each original subturn's mate chord is even smaller than the chord of its containing retained turn by the short-arc property. For a selected pivot $U$, its isolate has the unique near position at displacement
$$ q_U=F(z)=\sqrt{D^2-z^2/4}-\sqrt{1-z^2/4}\in(\sigma,w); $$
the other unit intersection is farther than one from $U$. Distinct selected junctions give distinct actual sites since an isolate has at most two active unit supports. Thus $m<w$. By [2715] each selected shift exceeds $1/13$ and hence $D>1.0673$ by comparing $p=w^2+\sqrt3w$ at $w=1/13$.

The upper scale is order-neutral: by the terminal leg and paired-turn head exchanges in [2293, §1], the retained path satisfies $4\tau+2\psi\le\pi$ with $\tau=\arccos((D+1)/(2D))$, $\psi=\arccos(1/D)$. Thus $D<1.2605$, $w<.292$, and $w<2\sigma/\sqrt3$. This estimates only original retained diameter directions and their leg lengths at most one. No assertion of [2293] for bare paths has been transferred to the decorated tree.

## 2. Exact minimum partition

At this slightly enlarged scale the explicit local comparisons in [2293, §2] (extending [2106, §1]) rule out an active pair at distance at most $w$ except sibling leaves. In the no-common-mate case use the projection/Ptolemy lower $p/D>w$; for a common mate with a nonleaf endpoint, extend to an **actual** three-edge path with four distinct sites, whose mate chord is at most one by acyclicity. The displayed scalar inequality in [2293, §2] then applies to this original path. At most one retained mate at a pivot can be a true leaf, since the retained path has six sites. Therefore at most the number of removed leaves in a fan can be adjacent pairs of sibling leaves of that fan. A minimum sibling chord is necessarily consecutive. Also if $m>w/\sqrt2$ then every sibling chord at most $w$ is consecutive: a chord skipping a mate is at least $2m\sqrt{1-m^2/(4D^2)}\ge\sqrt3m>w$ on the increasing short arc. This yields at most $u$ possible short active pairs.

First suppose $m\le w/\sqrt2$. Since $w/\sqrt2<\sigma$, no minimum pair joins an active to an isolate: its distance to a diameter mate of the active would exceed one. The supported isolates are exposed by the unit disks at their supports. Their minimum pairs are boundary pairs by the endpoint-normal comparison of [2249, §2], since $D+m<\sqrt3$. Each individual pin (unsupported isolate) has at most three minimum neighbors in that layer: their support normals lie in an open arc shorter than $120^\circ$ as their pairwise difference is at most $D+2m<\sqrt3$. The usual ray-cell argument in [2249, §2] is pointwise here; no two-pin independence is presumed. Thus, for $i\le2$,
$$\mu(m)\le u+(15-u-i)+3i+\binom i2\le20.$$
By (1), the only remaining small-minimum possibility has $i=3$, $u=1$, all five original marks and all six junctions selected. Section 3 excludes that entire geometry, without presuming anything about its minimum or equalizing its selected shifts.

Else $m>w/\sqrt2$. All isolate edges of length at most $w$ are straight-line planar, since crossed diagonals would include one at least $\sqrt2m>w$ and an intermediate collinear site would require length at least $2m$. The support disks expose at least $15-u-i$ vertices and give a polygon triangulation bound $27-2u+i$ on these pairs. At each active, such rays to isolates are inside the open $60^\circ$ cone toward one diameter mate, by the cosine lower
$$(p+r^2)/(2Dr)\ge (p+w^2)/(2Dw)>\sqrt3/2\quad(r\le w).$$
Three such rays would give two at separation at most $30^\circ$, with squared distance relative to $m^2$ at most
$$ (w/m-1)^2+4(w/m)^2\sin^2(15^\circ)<7-2\sqrt2-2\sqrt3<1. $$
Hence there are at most $27-2u+i+2(6+u)+u=39+i+u\le43$ short pairs, fewer than 44 needed for two rich lengths. It follows that every selected seam displacement equals $q=m$. All selected retained turns have one common value because $F$ is strictly increasing.

If $i=0$, an actual sibling minimum is necessary, since at most $15-u$ supported boundary edges plus at most one mixed minimum at each of the $6+u$ actives pay only 21 pairs. Unused pin capacity does not replace this premise. When $i=0,u=1$, all seven active minimum contacts are necessary, since there is at most one sibling edge and at most 14 supported boundary edges. We use these necessary observations only in the exact roster cases where (1) implies them.

## 3. First checker: the small-minimum residual geometry

This checker has one removed mate, all marks and all six junctions. Reversal leaves two roles: the first or the second retained turn is split. Put $\phi$ for the strictly decreasing complementary full turn of a marked hinge, where
$$H(x,y)=8D^2\sin(x/2)\sin(y/2)\cos((x+y)/2),\qquad H(x,\phi(x))=p.$$
The equation is on **original** consecutive unlike steps. Thus the terminal original raw word is $(a,b,\phi(b),b,\phi(b))$, split after $a,b$; the interior word is $(a,\phi(a),b,\phi(b),b)$, split at $\phi(a),b$. Both ordinary closing legs are unit and have the same length. In any retained word $(\alpha,\beta,\gamma,\eta)$ the two leg vectors are $V_0+K$ and $V_4+K$, with $K=-V_1+V_2-V_3$ and $V_0,\ldots,V_4$ the equally long oriented diameter vectors. Their equality forces $K$ along the angular mean of $V_0,V_4$, giving
$$\sin((\alpha+\beta-\gamma-\eta)/2)
 =2\sin((\alpha-\eta)/2)\cos((\beta+\gamma)/2).              \tag{2}$$
This follows by taking the perpendicular component of $K$ and summing sines; it only uses actual equal legs.

For the terminal role, substituting $(a+b,c,b,c)$ with $c=\phi(b)$ in (2) gives
$$\tan(a/2)=\frac{\sin c-\sin b}{\cos b+\cos c-1}.           \tag{3}$$
The denominator is positive because $b,c<\pi/3$. Thus this role searches only $D,b$. For the interior role, substituting $(a,\phi(a)+b,\phi(b),b)$ in (2) forces $a>b$: otherwise $\phi(a)\ge\phi(b)$ gives positive left sine and nonpositive right side. The exact interval of (2) is then tested in $D,a,b$. Each leg is also checked to be unit, not just equal. The parameterization derives only actual marked turns and does not assert their short seam displacements are equal.

The checker constructs all seven actual active points and all four near seam points. For each ordinary chosen support pair it covers both signs of the intersection of its two unit circles. It verifies the actual marked pairs and considers strictly low measured distances only for pairs that are not diameter pairs or one of the five original marks or listed junction supports. All isolate-to-isolate pairs are strictly below one because there are no cuts. Its broad original chord lower is $1/256$ (eight successive strict rich gaps below one by [1319]), not the selected shift $1/13$. More than eight separated low intervals exclude an assignment. Both terminal and interior rows give zero open boxes, closing this fully marked geometry regardless of its minimum. Thus the same precise roster may be omitted in the next checker as well.

## 4. Normal checker: true rosters with equal selected turns

Enumerate $1\le u\le4$, positive four-part compositions of $4+u$, every nonempty seam selection, each of the four ordinary-selection masks, and every subset of the five original mark positions. For a roster put $I_{\max}=e+J-7-u$. A negative value is impossible. If $I_{\max}=0$, branch over every possible actual minimum sibling gap. A zero-based raw gap $l$ in group $k$ consists of two leaves exactly when $k=0$ or $l>0$, and $k=3$ or $l+1<s_{k+1}$. All intermediate mates are leaves, and the only possible retained leaf extremes are $P_0$ at the first left extreme or $P_5$ at the last right extreme. If no qualifying gap exists then this required branch is impossible. True rosters with positive $I_{\max}$ need no sibling condition. At the actual roster the mark bits and chosen-junction bits are its true statuses, not a selected subset of its unit pairs. This justifies treating all other active pairs strictly below one; other unit supports of a selected site would contradict the two-tight condition. The excluded all-five/all-six one-leaf roster is exactly the scope of §3.

The two ordinary-junction bits are individually invariant under path reversal, while the closing-leg mark bits interchange and the original three switch bits and the four seam indices reverse. A chosen one-based raw gap $r$ maps to $5+u-r$. Taking the lexicographically earlier reflected code therefore covers each actual roster state. The total is 971 representatives.

The variables are $D$, the original raw half-angles, and the common selected retained half-angle $T$. In these charts $m=q>\max(1/13,D-1)$, so every original half-sine is greater than $1/28$: for $D\le14/13$ use $(1/13)/(2D)$, and for $D\ge14/13$ use $(D-1)/(2D)$. Thus the outward half-angle root $.032$ is safe even at the larger no-cut diameter cap. Every group sum is the retained half-angle, with the physical upper bound $\arcsin(1/(2D))$, and equals $T$ when selected. The entire sum is at most $\pi/2-\psi$ by the retained closing-leg bound. Each true marked group boundary requires the complementary turn equation. For existing marks the required half-sine squared is the smaller root
$$
 \frac{2K^2}{B+\sqrt{B^2-4K^2}},\qquad
 K=(1-D^{-2})/(8\sin(x/2)),\quad B=1-\sin^2(x/2)-2K\sin(x/2).
$$
This follows from $K=\sin(y/2)\cos((x+y)/2)$ by squaring. Both sides in the unsquared root formula have the same positive sign, and the physical root lies on the increasing quadratic branch because $H$ increases in $y$. The complementary half-angle is nonincreasing in the other half-angle and nondecreasing in $D$, so evaluation at the correct outward corners supplies a safe contraction. The physical raw cap here is below .49 radians, and monotonicity of the complementary equation holds through the upper clipped boundary .524 of the other half-angle. A missed or indeterminate corner only widens the enclosure.

Mark edges act by the involution; unsplit selected turns equal $T$. A connected parity component has one representative and possibly its complement, with the unique self-complement where a parity constraint is inconsistent. Interval propagation then enforces the selected sums and the actual chosen sibling minimum $2D\sin\theta=q$ if required. Only representative widths are split, and a component may also be left unsplit if directly constrained by a selected group sum with a unique variable occurrence, or by the explicit sibling relation from $D,T$. This does not assert a missing interval is infeasible: only the stated necessary equations can exclude it, and a still unresolved terminal interval is recorded open.

Two particular rosters use the additional actual equal-leg equation (2). Their turn group lengths are $(1,1,1,2)$, selected seam indices $1,3$, and both ordinary junctions selected. Both closing legs and the first two original switches are marks; the last switch is either absent or present. Their retained word is $(x,y,x,E)$ with $y=\phi(x)$. Substituting in (2) and using addition identities gives
$$\tan(E/2)
 =\frac{2\cos((x+y)/2)\sin(x/2)-\sin(y/2)}
        {2\cos((x+y)/2)\cos(x/2)-\cos(y/2)}
 =\frac{\sin(x+y/2)-2\sin(y/2)}{\cos(x+y/2)} .                \tag{4}$$
The denominator is positive since the original full turns are below $\pi/3$. When the last switch is absent these exact bits force $i=0$, and the external gap of the terminal split is the unique eligible sibling gap, fixing its half-angle from $q$. When the last switch is present the internal split gap is $y$ by its actual mark. In either case (4) determines the other subturn. These relations are not applied to boards lacking both actual unit legs or the named true-roster consequences.

## 5. Exact metric and optional-slot checks

Original actives are recovered by alternating oriented diameter vectors and inserting each removed mate at its actual raw prefix turn. Selected seams use the near bisector. Selected ordinary junctions are treated with both possible signs for their two unit circles. These are actual measured sites, not proposed substitutes. The measured low intervals are strictly low by their roster roles, and any nine pairwise disjoint intervals suffice for exclusion.

When exactly eight disjoint measured intervals pin all low labels, tighten unique rank intersections, pin rank one to $q^2$, and apply [1319] and the inequality on $d^2$. From a measured selected seam $U,Y$, every further original isolate has $UW>YW$ by [2695, §1]. It has $UW$ low or unit, $YW$ strictly low by no cuts. Thus each such ordered radii pair gives at most two signed slots; interval-enlarging tangency copies are harmless. Compatible slots cover all unmeasured sites. Now **every** unmeasured pair is strictly low; this graph has no requirement of a potential cut. Since all actual doubles are already measured by the roster, a slot forcing two unit active contacts is unavailable for an unmeasured site. At least the number of unmeasured sites minus $I_{\max}$ can have a unit active contact. These facts and the seven necessary active minimum contacts only when $u=1,i=0$ may be tested conservatively from the masks.

The optional choices form a clique. Remove inadequate degree slots and greedily form graph-independent color groups; a true clique chooses at most one slot from each group. For each rich rank bound its total count by eligible measured pairs plus half the sum of the top requisite group maxima. A candidate's score is twice its eligible measured neighbors plus an upper bound on its eligible unmeasured neighbors, the smaller of eligible independent groups and its maximum clique degree. If the bound is below 22, the box is impossible. If fewer than eight measured ranks have been isolated, no optional-position rejection is made. No unknown-radius atlas or assumed location of a pin enters this proof.

## 6. Exact replay

Use Node 20 or later, no packages:
```
node small.js
node normal.js
```
Compare concatenated output to [replay.txt](replay.txt). The general checker can additionally emit all ordered chart rows with `ROW_DETAIL=1`; the default prints their SHA-256 together with exhaustive counts. Directed grid $2^{-23}$ integer operations check products, divisions and square roots, using BigInt where needed. The normal checker's sine uses the alternating series through its negative eleventh-order term with one grid unit for the rigorously bounded upper remainder. Each inverse sine floating guess is verified by directed sine tests; it is not used as a final enclosure. The small checker instead works directly in half-sines and square roots. Every resource cap only reports open boxes. Both small role charts and all 971 normal role charts end with zero open boxes.

[1319]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[1867]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/second-distance-occupancy-defect-1867/theorem.md
[1960]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[2106, §1]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/minimum-distance-rarity-supported-forests-2106/theorem.md
[2199]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[2249, §1]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/n19-bare-six-vertex-diameter-path-rarity-2249/theorem.md
[2249, §2]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/n19-bare-six-vertex-diameter-path-rarity-2249/theorem.md
[2293, §1]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/bare-six-vertex-diameter-path-strict-no-cuts-all-orders-2293/theorem.md
[2293, §2]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/bare-six-vertex-diameter-path-strict-no-cuts-all-orders-2293/theorem.md
[2695, §1]: https://github.com/blakestone-x/math/blob/1df88bc60e5b94d3b36742e90f04faf3f7e1d1c0/Erdos-132-convex-lattice/twentyone-selected-seam-radial-gap-2695/theorem.md#1-rank-and-seam-geometry
[2715]: https://github.com/blakestone-x/math/blob/5f822ce6167d29e8d96cd1a877b37a3464a95868/Erdos-132-convex-lattice/generic-signed-radial-band-2715/theorem.md
