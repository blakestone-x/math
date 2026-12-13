# Ten distances with a unit cut: multiedge diameter forests

Let $S$ consist of $n\ge21$ distinct planar sites. Write $D>1$ and one for its two largest distinct distances after normalization, $m$ for its true minimum distance and $\mu(t)$ for the number of unordered pairs at distance $t$. A **cut** is a unit pair between two isolates of the diameter graph. Assume:

* there is a cut;
* the diameter graph is a forest and every nontrivial component contains **at least two edges**;
* the minimum satisfies the weak bound
  $$
       m\ge w:=\sqrt{D^2-1/4}-\sqrt3/2 .
  $$

**Theorem.** If $S$ realizes at most ten distinct positive distances, then two different realized distances have multiplicity at most $n$.

**Pair-budget corollary.** The ten-distance hypothesis may instead be replaced by
$$
                 \binom n2-\mu(D)<10(n+1).
$$
In particular no bound on the number of distances is needed at $n=21,22$ under the three displayed assumptions. Indeed the diameter is rare by acyclicity, so in any counterexample every nondiameter distance occurs at least $n+1$ times. The stated inequality then permits at most nine nondiameter distances. At orders 21 and 22 we have $\mu(D)\ge2$, giving respectively at most $208<220$ and $229<230$ nondiameter pairs.

The statement imposes no hull-size or cut-count restriction other than existence of a cut. It is not a result for arbitrary point sets, a single-edge component, or a smaller minimum. We use the cut accounting of [1960](https://github.com/blakestone-x/math/blob/4b223997621c3016345b7326eff6cb95a9cd8826/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md) and the local seven-site obstruction of [2341](https://github.com/blakestone-x/math/blob/4b223997621c3016345b7326eff6cb95a9cd8826/Erdos-132-convex-lattice/ten-label-full-diameter-jump-obstruction-2341/theorem.md). Compare the two-component cut argument at nineteen sites in [2317](https://github.com/blakestone-x/math/blob/4b223997621c3016345b7326eff6cb95a9cd8826/Erdos-132-convex-lattice/n19-two-multiedge-diameter-trees-weak-with-cuts-2317/theorem.md) and the ten-distance **no-cut** reduction in [2342](https://github.com/blakestone-x/math/blob/4b223997621c3016345b7326eff6cb95a9cd8826/Erdos-132-convex-lattice/ten-label-two-component-diameter-forest-reduction-2342/theorem.md); neither result is invoked outside its scope.

## 1. Palette and original count

Write $h\ge1$ for the number of nontrivial diameter components. Suppose the theorem fails. All distances below one, called low, then fit a list
$$
   0<\lambda_1<\cdots<\lambda_8<\lambda_9=1,\qquad
          \lambda_{r+1}\le2\lambda_r\quad(1\le r\le8).        \tag{1}
$$
Indeed there are at most eight of them, and each is rich, so the next larger distance is less than twice it by [1319](https://github.com/blakestone-x/math/blob/4b223997621c3016345b7326eff6cb95a9cd8826/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md). There is a low pair: two diameter mates of a common pivot are on the same side of a cut, hence low as recalled below. Prepend successively halved lengths if necessary. This changes neither the sites nor $m$.

Let $A$ be the $a$ diameter endpoints and $C$ the $c$ cut endpoints. The other sites form $E$, those with a unit neighbor, and $I$, those without one; put $i=|I|$. Sites of $E$ have unit neighbors only in $A$, and each has one or two of them. Call sites with two such supports **doubles**. Let $j$ be their number.

We use [1960](https://github.com/blakestone-x/math/blob/4b223997621c3016345b7326eff6cb95a9cd8826/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md) §§1–2 on the whole set ($a\ge3$). Open the active polygon at a cut. Every diameter and every unit pair disjoint from the cut crosses it strictly. In particular every pair within either of its two forward active chains is low. Diameter cells in these two lists are coordinatewise ordered. A step advances one index by one, or both by one. The simultaneous steps, called jumps, separate the $h$ component blocks and include the wrap that exchanges the coordinates. Each jump gives two sides, between consecutive active sites in the respective coordinates. An occupied jump has a cut joining its opposite gaps; call the other jumps vacant. Write $q$ for the number occupied, $g$ for the number of connected components of the cut graph on $C$. Then $1\le q\le h$ and $g\ge q$.

Let $u$ count single steps repeating the preceding single-step type. Inside the blocks there are $a-2h$ single steps; each block has at least one. Thus $a-3h-u$ internal mark slots occur, one at each switch of single-step type. Let $k$ count their unused slots. At each vacant jump $J$ let $b_J$ count unused slots among the two crossed legs: at $(W,R)\to(N,S)$ these legs are $WS,NR$. Occupied jumps allow no such marks, but each gives four possible first/last active-to-cut contacts; let $f$ be the total missing among these. The original-site identity is
$$
\begin{aligned}
 \mu(1)&=\left(a-3h-u-k+2(h-q)-\sum_{J\ {\rm vacant}} b_J\right)
            +(4q-f)+(c-g)+(|E|+j), \\
 \mu(1)-n&=j-\sum_{J\ {\rm vacant}} b_J+2q-g-h-u-k-f-i.       \tag{2}
\end{aligned}
$$
The four classes in the first line are active pairs, active-to-cut pairs, cuts and active-to-$E$ pairs. In particular the identity does not replace all cuts by one per occupied jump. The unused-slot conventions are those of [1960](https://github.com/blakestone-x/math/blob/4b223997621c3016345b7326eff6cb95a9cd8826/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md), including any ineligible formal corners.

## 2. All doubles are on vacant sides

The intersection $K$ of the closed unit disks centered at $A$ has interior: the midpoint of the ends of a cut is strictly inside every disk. Apply [2255](https://github.com/blakestone-x/math/blob/4b223997621c3016345b7326eff6cb95a9cd8826/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md) §2 with $M=1<D$. There are no triple contacts. The centers contributing positive boundary arcs are exactly those left after setting aside the strict intermediate mates in diameter fans, and each contributing arc is connected. These arcs occur in cyclic order of their centers: at a smooth point on one arc its reversed outward normal strictly exposes the center among $A$, and the normals turn in order around the convex boundary.

A run of like single steps traverses the mates of one pivot. The strict intermediate mates are leaves; setting them aside shortens such a run to one step, without changing either side of any jump. At least three centers remain, since each multiedge block retains at least one single step. Thus a double can occur only at a transition of two consecutive arcs, at most once per gap. In addition to jump sides the remaining gaps are seams between two mates of one pivot.

For a seam of span $x$, both mates lie on one active chain opposite the pivot, so $0<x<1$. The unit-circle intersection farther from the pivot has pivot distance at least $\sqrt{D^2-x^2/4}+\sqrt{1-x^2/4}>1$, outside $K$. The other has pivot distance
$$
    \sqrt{D^2-x^2/4}-\sqrt{1-x^2/4}
   =\frac{D^2-1}{\sqrt{D^2-x^2/4}+\sqrt{1-x^2/4}}<w ,
$$
since the expression increases strictly up to $x=1$. This precludes a selected seam even at $m=w$.

The ends of an occupied jump side are strictly separated by a cut in its gap. The two unit edges from a double would both have to cross this cut, impossible. Therefore
$$
 j=\sum_{J\ {\rm vacant}} j_J,\qquad 0\le j_J\le2,
$$
where $j_J$ counts actual doubles at the two sides. When $h=1$ the sole jump is occupied and (2) already gives $\mu(1)-n=1-g-u-k-f-i\le0$. This connected case needs no palette.

## 3. Scale for the remaining cases

If $h=2$ and both components are stars (including two three-vertex paths), [2215](https://github.com/blakestone-x/math/blob/4b223997621c3016345b7326eff6cb95a9cd8826/Erdos-132-convex-lattice/two-diameter-stars-all-jumps-2215/theorem.md) gives two rare distances for all $n\ge5$ with arbitrary isolates and cuts. We use only that conclusion here, not rarity of the unit distance.

In all other cases with $h\ge2$ we show $D\le2/\sqrt3$. Consider selected mutually disjoint diameters, and in the two-component case also one cut. Their directions are distinct modulo $\pi$ by crossing. Arrange them on this projective circle of length $\pi$. At a gap $\theta$, orient the two vectors so their angle is $\theta$. Their sum is unchanged by swapping their heads.

* For two diameters of different components both swapped lengths are at most one. Thus $2D\cos(\theta/2)\le2$ and the gap costs at least $2\psi$, where $\psi=\arccos(1/D)$. For two disjoint diameters of one tree at most one swapped length can still equal $D$, since otherwise there is a four-cycle. The cost is then at least $2\tau$, where $\tau=\arccos((1+1/D)/2)$.
* For a diameter and a cut both swapped lengths are at most one since each involves an isolate. Thus $D^2+1+2D\cos\theta\le4$, costing at least $\chi=\arccos((3-D^2)/(2D))$. Here $D\le2$ by the triangle inequality through a cut endpoint.

If $h\ge3$, select one diameter per component. Then $2h\psi\le\pi$ and $D\le2/\sqrt3$.

If $h=2$, one tree is not a star. Choose two disjoint diameter edges there (the ends of a path of at least three edges), one diameter of the other tree and one cut. Of the four gaps two touch the cut. At least one of the remaining two is between components, and the other costs at least $2\tau$, since $\psi\ge\tau$. Hence $\chi+\psi+\tau\le\pi/2$. At $D=2/\sqrt3$ their cosines are $5\sqrt3/12,\sqrt3/2,(2+\sqrt3)/4$, respectively. The angles exceed $.76,.52,.36$ radians: at these three rational arguments $1-x^2/2+x^4/24-x^6/720$ is a lower bound for $\cos x$ and exceeds $.724,.867,.935$, respectively, while $\sqrt3<1.733$. The sum exceeds $1.64>\pi/2$, and all three angles increase with $D$. Thus in this case $D<2/\sqrt3$.

## 4. A full vacant jump cannot carry two doubles

We claim $j_J-b_J\le1$ for every vacant jump. Otherwise $j_J=2$ and $b_J=0$. Keep the word opened at an occupied jump. Our vacant jump lies between successive blocks, so the preceding block ends with at least one single step. Exchange the two chains if necessary so that its last step advances the first coordinate. The actual final two cells and first cell beyond the jump read
$$
                      (Z,R),\quad(W,R),\quad(N,S).
$$
No internal mark or second single step is required. In particular $Z$ is an original active site even if its disk has no arc. The first forward chain contains $Z,W,N$ in that order and the other contains $R,S$. Thus $W,N,R,S,Z$ are strictly convex in the indicated cyclic order up to reflection. We have
$$
  WR=RZ=NS=D,\qquad WS=NR=1.
$$
The distances $WN,WZ,ZN,RS$ are low within chains. The last distance $ZS$ is also low: in the strict quadrilateral $W,R,S,Z$,
$$
                     WR+ZS<WS+RZ=1+D .
$$
This argument uses no third component and works in both orientations.

Let $X$ be the actual double at $WN$, $Y$ the one at $RS$. They are distinct by absence of triple contacts. Their four support distances are one. Every other pair involving either $X$ or $Y$ is low: neither is active, neither has another active support, and a unit contact with any isolate would itself be a cut and disqualify that double from $E$. In particular this includes their distances to **all cut endpoints**, and $XY$ itself.

These seven sites and any fourteen of the other $n-7$ sites meet exactly the local hypotheses of [2341](https://github.com/blakestone-x/math/blob/4b223997621c3016345b7326eff6cb95a9cd8826/Erdos-132-convex-lattice/ten-label-full-diameter-jump-obstruction-2341/theorem.md). The diameter and unit are still present, the palette (1) remains available even if some labels disappear, and the subset minimum is at least the original $m\ge w$. The fourteen auxiliary sites need only be low to $X,Y$, not mutually low. The local exclusion gives the contradiction.

Finally there are $h-q$ vacant jumps. Equation (2) becomes
$$
 \mu(1)-n=-\sum_{J\ {\rm vacant}}(1-j_J+b_J)
                -(g-q)-u-k-f-i\le0.
$$
This contradicts the assumed richness of the unit distance and proves the theorem. The only branch where we used an existing two-rare-distance conclusion instead of this unit estimate was the pair of stars. $\square$
