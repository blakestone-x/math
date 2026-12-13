# Three or more multiedge diameter components with cuts: the weak gap at nineteen points

**Theorem.** Consider nineteen distinct planar sites, with the second-largest distinct distance normalized to one. Suppose the diameter graph has at least three nontrivial components, each containing at least two edges. Suppose also that there is a **cut**, a unit pair between diameter isolates. Write $D$ for the diameter and $m$ for the minimum distance. If
$$
                 m\ \ge\ w:=\sqrt{D^2-1/4}-\sqrt3/2 ,
$$
then at least two distinct positive lengths each occur on at most nineteen unordered pairs.

This includes equality, repeated steps in diameter fans, any hull size and any positive number of cuts. Single-edge components are **not** allowed. We first restrict the diameter diagram by exact unit counts and a local seven-site obstruction. We then bound the number of possible third-length pairs, counting on the original sites even in the remaining split fan.

## 1. The unit account

Write $\mu$ for unordered multiplicity. Let $A$ consist of the $a$ active sites, the diameter endpoints. Among the remaining sites, $C$ consists of the cut endpoints, $E$ of sites with unit partners but no cut, and $I$ of sites without any unit partner. Write $c=|C|,\ i=|I|$. A **support** of a site of $E$ is a unit partner, necessarily active. Call a distance high if at least one and low otherwise.

Here are the facts of [1960](https://github.com/blakestone-x/math/blob/6fcdf6ab877908f13a7d1a546d4da5f592f53499/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md) §§1–2 in this notation. Every cut crosses every diameter and every disjoint unit pair. Both $A$ and $C$ consist of strictly exposed sites. Choose a cut and take in forward cyclic order the actives in each of the two open chains it defines. A diameter has one end in each chain. Their cells, indexed by the two ends, are ordered coordinatewise by crossing. Every index occurs.

A single step advances one coordinate by one; a **jump** advances both. Include a jump at the wrap back to the first cell with coordinates interchanged. The diameter graph on $A$ is a forest, and its $h$ components are the consecutive blocks separated by these $h$ jumps. Each block has at least one single step by hypothesis. A jump has two sides, the two gaps in the active polygon between the successive values of the advancing coordinates. Every cut joins the gaps of one jump. Write $r$ for the number of jumps occupied by cuts, $g$ for the number of connected components of the cut graph on $C$; thus $c\ge2r,\ g\ge r\ge1$.

Let $u$ count single steps repeating the preceding step type. The active unit slots are the corner opposite each switch between unlike singles and the two crossed legs at each vacant jump. The four possible active-to-cut contacts per occupied jump are the first and last arms at either shore, specified below. Write $k_A,k_C$ for the numbers of unused active slots and arms respectively, $k=k_A+k_C$. For $j$ sites of $E$ with two supports, called **doubles**, the identity of 1960 with all $h$ components multiedge is
$$
              \mu(1)-19=j+2r-g-i-h-u-k .                    \tag{1}
$$

We improve the bound on $j$ using the weak gap. The intersection $K$ of the closed unit disks at $A$ has interior by taking the midpoint of the endpoints of a cut. By [2255](https://github.com/blakestone-x/math/blob/6fcdf6ab877908f13a7d1a546d4da5f592f53499/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md) §2 there are no triple contacts, the tight part of each circle is empty or a positive connected arc, and the only empty ones are for strictly intermediate mates in a diameter fan. Such mates are leaves. The positive arcs occur in cyclic order of their centers: the reversed outward normal at each arc strictly exposes its center among the actives. Thus a double occurs at the transition of two successive arcs, with at most one transition per successive pair since there are more than two arcs. The other sites of $E$ are **singles** with just one support.

Set aside the strict intermediate leaves **only** to describe these arcs. Each run of like steps advances along the mates of one pivot, so shortening the run to one step omits precisely its intermediate mates. This omits $u$ leaves while leaving the original jump sides intact. Each remaining block is a path on two more vertices than its number of runs. The other gaps of the retained polygon are seams: the two ends are mates of the same pivot. Their span $l$ is low, since they lie on the same side of any cut, opposite the pivot. In particular there is a largest low length $d$.

A double on a seam would be at distance
$$
             \sqrt{D^2-l^2/4}-\sqrt{1-l^2/4}<w
$$
from the pivot: the other intersection on the perpendicular bisector is farther than one from it, and rationalization shows that the displayed difference increases strictly with $l>0$. This is impossible even if $m=w$. A double on a side of an occupied jump is also impossible: the two supports straddle a cut through that gap, but both unit edges to a site of $E$ would have to cross the cut. Hence
$$
                        j\le 2(h-r).                          \tag{2}
$$

## 2. A local test and the surviving diagrams

Suppose the conclusion fails. The $a-h$ diameter pairs are rare, so every other length occurs at least twenty times. There are at most seven distinct low lengths since nine nondiameter lengths would require at least 180 of the 171 pairs. By [1319](https://github.com/blakestone-x/math/blob/6fcdf6ab877908f13a7d1a546d4da5f592f53499/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md) the next length from each rich low is at most twice that low. Pad at the bottom with halvings if necessary to obtain a palette
$$
       0<\lambda_1<\cdots<\lambda_7<\lambda_8=1<D,\qquad
       \lambda_{t+1}\le2\lambda_t\quad(1\le t\le7).
$$

Put $b=2(h-r)-j$. From (1),
$$
           b+(g-r)+i+u+k\le h-r-1,\qquad
           j\ge h-r+1 .
$$
Thus $19\ge a+c+j\ge4h+r+1$ since $a\ge3h$. This gives $h\le4$. If $h=4$ then $a\le13$, so there are four stars or at most one four-vertex path and otherwise stars, covered by [2157](https://github.com/blakestone-x/math/blob/6fcdf6ab877908f13a7d1a546d4da5f592f53499/Erdos-132-convex-lattice/mixed-diameter-hinges-and-stars-2157/theorem.md).

Take $h=3$. Now
$$
     r=1\ \text{or}\ 2,\qquad b+(g-r)+i+u+k\le2-r .           \tag{3}
$$
Each vacant jump therefore has at least one side selected by a double: for $r=1$ at least three of four sides, for $r=2$ both sides. In particular $a\le14$.

### A terminal reading

Consider a vacant jump with both legs marked. If the last two single steps entering it differ and their switch is marked, we claim a contradiction. Either direction of reading may be used. Reverse the orientation if required and name the chains so the last single step advances the first coordinate. The last three cells and the first cell beyond the jump are
$$
                    (Z,V),\ (Z,R),\ (W,R),\ (N,S).
$$
Use the chosen **occupied** wrap: the tested jump is vacant, hence is interior to this two-chain display. Neither neighboring block is split at the wrap. These are actual consecutive cells, not cells after shortening a run. In particular $V$ can be an intermediate leaf of an earlier fan. The letters occur in strict convex order $W,N,V,R,S,Z$ up to reflection. On them,
$$
 \begin{array}{c|l}
 D & WR,\ RZ,\ ZV,\ NS\\
 1 & WV,\ WS,\ NR\\
 \text{low} & WN,\ RS,\ WZ,\ VR,\ ZN,\ VS,\ ZS,\ VN .
 \end{array}
$$
The first six low pairs lie within the respective chains of the cut. For the other two use the strict diagonal-sum inequalities
$$
       WR+ZS<WS+RZ=1+D,\qquad WR+VN<WV+NR=2
$$
in the orders $W,R,S,Z$ and $W,N,V,R$. A selected side supplies an actual site $X$ of $E$ supported at just $W,N$ or just $R,S$, with the other four pairs low. The remaining twelve sites are $a-6$ other actives and $19-a-1$ other isolates, including all cut endpoints, with all their distances in the same palette. Thus these are precisely the two modes of the **local** theorem in [2309](https://github.com/blakestone-x/math/blob/6fcdf6ab877908f13a7d1a546d4da5f592f53499/Erdos-132-convex-lattice/three-diameter-one-selected-full-jump-obstruction-2309/theorem.md) §1. Neither mode is possible. We have not used a no-cut or three-block corollary or assumed that the twelve auxiliary sites are mutually low.

### Classes A, B and C

When the three reduced paths all have order three, the original components are stars; use [2183](https://github.com/blakestone-x/math/blob/6fcdf6ab877908f13a7d1a546d4da5f592f53499/Erdos-132-convex-lattice/three-diameter-stars-low-deficit-2183/theorem.md), all-deficit corollary. One original four-vertex path and two stars are covered by [2180](https://github.com/blakestone-x/math/blob/6fcdf6ab877908f13a7d1a546d4da5f592f53499/Erdos-132-convex-lattice/three-components-one-hinge-2180/theorem.md). Call a block long if it has at least two runs, i.e. a retained path of order at least four.

* **A:** For $r=2$ all defects in (3) vanish. The two blocks touching the unique vacancy must be three-vertex paths by the terminal test. The third is an alternating path, with the short cases already covered.
* **B:** For $r=1$ and $u=0$ every block touches a vacancy. If $k_A=0$, a long block is impossible. Otherwise exactly one active slot is missing, all other defects vanishing. A missing leg spoils only one of the two vacant jumps; the other forces both its neighbors short. A missing switch can help only its own block. If a long block lies between both vacancies, the same switch must serve both ends, possible only for a four-vertex path, already covered. Thus the sole remaining long block is an alternating path between the occupied jump and one vacancy, with a missing leg there or a missing terminal switch there. The other blocks are three-vertex paths.
* **C:** For $r=1$ and $u=1$ all other defects vanish. The only possible long block has the extra step at its end facing a vacancy: otherwise the last two original steps at that end are unlike and the reading applies. It cannot face two vacancies, as its two terminal runs are different runs. Thus there is one such block, with a single extra leaf in the terminal fan, and two three-vertex paths. The original four-vertex path theorem is **not** applied to this split block.

In each class, writing $p$ for the **original** order of the long block,
$$
 \begin{gathered}
    a=p+6,\qquad j=2(3-r),\quad g=r,\quad k_C=i=0,\quad
    \mu(1)=20,\\
    5\le p\le7,\qquad
    |E|-j=7-p-(c-2r).
 \end{gathered}                                               \tag{4}
$$
The upper bound on $p$ follows by counting the actives, doubles and at least $2r$ cut endpoints.

## 3. Restoring the entire configuration of high pairs

Let $H$ be the polygon on $A\cup C$ only; it need not be the whole hull. At a jump write its consecutive cells as $(x,y),(p',z)$, so $xy=p'z=D$ and the sides in active order are $x,p'$ and $y,z$. At the wrap take the first cell with coordinates swapped. A vacant jump has both doubles, controlled below, and at least one of its legs $xz,yp'$ is marked. At an occupied jump put the lists $X,Y$ of cut sites respectively into the two gaps in forward order. By (4) the four arms
$$
      xY_{\rm first},\quad p'Y_{\rm last},\quad
      yX_{\rm first},\quad zX_{\rm last}
$$
are all present. A singleton list supplies both roles. By crossing the cuts are ordered coordinatewise, starting at first-first and ending at last-last. Every index occurs. Since the cut graph at this jump is connected by $g=r$, the cells advance one coordinate at a time: it is a tree on $|X|+|Y|$ vertices with $|X|+|Y|-1$ edges. Thus consecutive cut sites on a shore share a cut partner.

Insert all these lists into the **original** active order. The high pairs of $H$ consist exactly of diameters, marked active slots, cuts and arms. In particular every side of $H$ is low (also checked for every word). Each double lies at a vacant gap, with its two supports consecutive in $H$. Each single has any one support in $A$ except the intermediate leaf in C, which is nowhere tight on $K$. This completes the list of high pairs: none of $E$ has an inactive unit partner.

Choose diameters in the two different components adjoining the occupied wrap. Since there are three components, the only possible active marks between these two are the legs at that very jump, which are unavailable. The four cross pairs are therefore low. The midpoint squared-distance identity gives
$$
                    2D^2\le4d^2,\qquad D^2<1+d^2 .            \tag{5}
$$

## 4. Necessary third-length tests

We adapt the local tests of [2210](https://github.com/blakestone-x/math/blob/6fcdf6ab877908f13a7d1a546d4da5f592f53499/Erdos-132-convex-lattice/two-diameter-stars-one-occupied-jump-2210/theorem.md) §§2–3 to the actual polygon and junctions above. In particular we do **not** treat the omitted leaf as a missing site, or assume unit visibility for it. All tests concern the original third length $d$.

### Flanks of the high block

Say a site is visible at scale $L$ if it lies on a circle of radius at most $L$ whose closed disk contains the whole set. Every vertex of $H$ is visible at $D$. All except possibly the intermediate leaf in C are visible at one:

* For a cut site use the disk at its cut partner.
* For an end of a retained seam use the geometric junction in $K$, whether or not selected. In the frame with seam ends $(\pm l/2,0)$, the pivot is $(0,h_1)$ and the junction $(0,h_0)$, where $h_1=\sqrt{D^2-l^2/4}>h_0=\sqrt{1-l^2/4}$. Every inactive site has height at most $h_0$ by its distances to the ends. It is strictly closer to the junction than to the pivot, hence within one. All actives are within one by definition of $K$.
* Any other retained vertex has a pendant diameter mate. Indeed a retained vertex adjacent to a nonleaf is an extreme of that fan, hence a seam end. Use the first sufficient condition of [1899](https://github.com/blakestone-x/math/blob/6fcdf6ab877908f13a7d1a546d4da5f592f53499/Erdos-132-convex-lattice/exposed-targets-pinned-distance-degree-1899/theorem.md), since (5) gives $D<\sqrt2<(1+\sqrt5)/2$. Explicitly the unit step toward a pendant mate gives a disk center: any site other than the starting vertex is within one of that mate and within $D$ of the starting vertex, giving squared distance at most $(D-1)^2+1/D<1$ to the center.

At a pin in $H$ the high neighbors in $H$ form one consecutive block: this incidence is checked on every word. At an $E$ pin the block consists of its one or two supports. From an active pin start at a diameter; from a $C$ or $E$ pin start at a unit. By the acute scan of [1899](https://github.com/blakestone-x/math/blob/6fcdf6ab877908f13a7d1a546d4da5f592f53499/Erdos-132-convex-lattice/exposed-targets-pinned-distance-degree-1899/theorem.md), using (5) for a unit start, a target at $d$ must flank the high block on one side or the other. More precisely, such a target is in the acute sector from the starting ray. In that sector any intervening visible low vertex forces all later targets strictly closer than that vertex, hence below $d$. Thus:

* from an active pin try only the two immediate flanks;
* from a $C$ or $E$ pin try those flanks and, if a flank is the intermediate leaf in C, the **next** site beyond it as well.

Test both ends for a pair in $H$. On the polygon the order used here is the order of its vertices as seen from the pin. At an interior pin it is cyclic. At an exterior $E$ pin all vertices of $H$ remain strictly exposed in the enlarged polygon and the pin is a vertex of that polygon, so the angular order is the same cyclic order cut open at the pin. A pin on a side uses the inward semicircle. The orders have no coinciding rays because all vertices of $H$ are strictly exposed in the whole set.

### Unit lists

First, if an $E$ site is in the closed exterior of a side of $H$, it is strictly closer to both ends than that low side length. Here are all the witness checks:

* On a single-step side (including the split fan) or between successive cut sites of a shore, use the common equidistant witness on the inner side, respectively the pivot or a shared cut partner. With side ends $(\pm l/2,0)$ and witness $(0,H_0)$, a point in its unit disk on the closed exterior has squared norm at most $1-H_0^2\le l^2/4$. Since it differs from both ends, both distances are strictly below $l$.
* At a vacant side use the opposite diameter mates. At the four active-to-cut sides $xX_{\rm first},X_{\rm last}p',yY_{\rm first},Y_{\rm last}z$ of an occupied jump use respectively the witness pairs $(y,Y_{\rm first}),(Y_{\rm last},z),(x,X_{\rm first}),(X_{\rm last},p')$. The two inner witnesses are at distance at least one from their own ends and at most one from the opposite ends, each other and the $E$ site. Apply [1963](https://github.com/blakestone-x/math/blob/6fcdf6ab877908f13a7d1a546d4da5f592f53499/Erdos-132-convex-lattice/matching-junction-locality-1963/theorem.md) comparison (1), a four-point local test with an exterior point, not its matching theorem.

Consequently the unit neighbors of an active $W$ lie in its polygon angle, since an $E$ site outside either incident side cannot be one. Write $P,N$ for its predecessor and successor in $H$. List the unit neighbors from the ray to $N$ toward the ray to $P$, omitting nonexistent entries:

1. the unit extension in $H$ immediately before the diameter mates;
2. a double supported at $P,W$;
3. the singles at $W$, in order;
4. a double supported at $W,N$;
5. the unit extension in $H$ immediately after the diameter mates.

Here “before” and “after” use forward polygon order starting just after $W$. The mate block, at most one extension at each end, and the following extension incidences are checked for every word. A preceding active extension is at $D$ from $P$. A preceding cut extension sees $P$ (then a cut site) at one, whereas every $E$ entry sees that cut site below one. These comparisons put the extension first: on the unit circle from $N$ toward $P$, distance to $P$ decreases strictly. Use increasing distance to $N$ for the last extension. The extensions themselves have polygon order, and the two doubles are ordered relative to the singles by the same strict monotonicities.

For a proposed $d$ pair $T,Q$ consider **every** list containing $T$. Erase entries high to $Q$. Then $T$ must be first or last among those remaining. Indeed the disk of radius $d<1$ at $Q$ clips this unit circle in at most a short arc, and all entries still present are within $d$ of $Q$. Any intermediate entry would be strictly inside the disk since the list spans less than $\pi$. If $Q=P$ require $T$ first, and if $Q=N$ require it last, by the strict distance comparisons. Repeat with the two ends exchanged.

### Controllers only for actual vacant doubles

Let $J$ be a double at the vacant side $U,V$, opposite $Z,W$ in cyclic order $U,V,Z,W$ with $UZ=VW=D$. At least one leg is marked since $k_A\le1$. The controllers of $J$ are $Z,W$. For any distinct site $T$ other than $U,V$ within one of both supports,
$$
                       TJ<\max(TZ,TW).                         \tag{6}
$$
Here is the argument of [2210](https://github.com/blakestone-x/math/blob/6fcdf6ab877908f13a7d1a546d4da5f592f53499/Erdos-132-convex-lattice/two-diameter-stars-one-occupied-jump-2210/theorem.md) (3) in this setting. Reflect if needed so that $UW=1$. On the unit circle at $U$, its step toward $Z$ lies strictly inside the disk at $V$ since $UV<1,\ VZ\le1$; $W$ lies outside. The rays toward $V,Z,W$ occur in order in the polygon angle. The ray toward $J$ lies in this angle by the incident-side comparisons above. Since $VJ=1$, strict monotonicity of distance to $V$ places $J$ strictly between the radial step and $W$. The rays $UT$ and $UW$ are both acute to $UZ$ by the diameter bound. Along the short arc from the step to $W$ the angular difference from $UT$ stays strictly between $-\pi$ and $\pi$; thus distance to $T$ is strictly less internally than the larger endpoint distance. Extending the unit step to $Z$ cannot decrease that endpoint distance since $UT\le1$. This proves (6).

Accordingly if $TJ=d$, either $T$ has a diameter to a support of $J$, or $T$ is high to some controller of $J$. Check this at each end which is a double. No controller test at a single is needed.

## 5. Exhaustion and reproduction

[verify.py](verify.py) uses integer incidences only. It works with all three ordered blocks on the two chains, without quotienting by reflections. Each binary block is a nonempty string of single steps, one per vertex beyond its first two. Their total length is at most eight since $a\le14$. The wrap is occupied; either no other jump or one of the two internal jumps is occupied. For each possible omission of $k_A$ active slots allowed by (3), the code requires room for $a$ actives, $2r$ cut ends and at least
$$
                2(3-r)-(2-r-u-k_A)
$$
doubles. These are coarse diagrams only. In particular a potential missing arm or missing double is not silently assumed present at this stage.

Of the 3,808 coarse diagrams, the disjoint dispositions in order are 80 star cases, 240 four-vertex-path plus stars cases, 3,248 local readings and respectively 48, 144, 48 cases in A, B, C. At a local reading the checker recovers the original four cells and checks the six-letter order, all fifteen statuses and both side names. In each residual diagram it checks that $2-r-u-k_A=0$, so (3) forces all the other saturations in (4). It checks the location of the occupied jumps at the long block and, in B or C, the missing slot or repeated terminal step directly on the original cells.

For a residual diagram, take every $c-2r$ from zero to $7-p$, distribute that many single advances among the occupied jumps, and try every binary cut word there. The start and end cells permit all positive shore sizes, including singletons. Place all remaining singles by weak compositions over the allowed active supports; at a repeated support name the singles in angular order. Each single belongs to exactly one such list. All high pairs are now known. For every one of the 171 pairs, the checker rejects high pairs and applies the tests of §4. Any actual $d$ pair must survive. No candidate is required to be simultaneously realizable with the others.

| class | $p=5$: placements / maximum survivors | $p=6$ | $p=7$ |
|---|---:|---:|---:|
| A | 1,952 / 17 | 256 / 16 | 16 / 15 |
| B | 4,416 / 18 | 672 / 16 | 48 / 15 |
| C | 1,264 / 19 | 208 / 16 | 16 / 14 |

Run **python3 -IB verify.py** with assertions enabled and compare [replay.txt](replay.txt). The 8,848 placements all give $\mu(d)\le19$, contradicting the assumed failure. $\square$

The local interval computation of 2309 is a separate repository input. The check here is a finite combinatorial certificate, not a formal proof-assistant verification.
