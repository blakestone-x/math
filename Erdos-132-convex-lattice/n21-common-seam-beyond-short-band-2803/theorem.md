# The common seam chord lies beyond the short band in two order-21 regimes

On 21 distinct planar sites, call a positive distance *rare* if at most 21 unordered pairs realize it. Suppose fewer than two distances are rare. Normalize the two largest to $D>1$ and one; write $m$ for the minimum, and
$$
 \sigma=D-1,\qquad p=D^2-1,\qquad
 w=\sqrt{D^2-1/4}-\sqrt3/2,\qquad p=w^2+\sqrt3 w.
$$
Write $XY$ for a distance. Diameter endpoints are **active**; all other sites are **isolates** of the diameter graph. A supported isolate has a unit partner, which may itself be an isolate. A mixed pair joins an active to an isolate. A selected seam consists of an active pivot $U$, two of its distinct diameter mates $L,R$, and an isolate $Y$ unit from $L,R$.

**Theorem 2803.** Consider either of the two regimes:

* two nontrivial components of the diameter graph;
* one nontrivial component and $m\ge w/\sqrt2$.

Then the common mate span $\ell=LR$ of all selected seams satisfies
$$
                    \boxed{\sigma<m<w<\ell<1.}                  \tag{1}
$$
Every active site having an isolate at distance $m$ has all chords between its diameter mates of length at most $\ell$. Equality for any such chord forces a selected seam there, using this same isolate. In particular an active site with a larger chord cannot pay a mixed minimum pair.

This is a necessary condition for a putative failure, not an exclusion of either entire regime. It does not treat the other connected minimum range.

## 1. From a mixed minimum to an angle cap

By [2774][frontier] the diameter graph is a forest, with ten actual distances, $m<w$ and at least one selected seam. The diameter is rare, so every other realized length has at least 22 original pairs. In either regime [2795][seams] gives $m>\sigma$, all selected displacements $UY=m$, and a common span $0<\ell<1$ with
$$
     m=q(\ell),\quad q(x)=\sqrt{D^2-x^2/4}-\sqrt{1-x^2/4},
       \qquad \ell^2=4-\left(\frac{p-m^2}{m}\right)^2 .
$$
The function $q$ is strictly increasing on $[0,1]$ by rationalization.

Let $X$ be any active site having an isolate $Y$ with $XY=m$. Every diameter mate $T$ of $X$ satisfies $TY\le1$, hence
$$
 \cos\angle TXY\ge\frac{D^2+m^2-1}{2Dm}
                 =\sqrt{1-\ell^2/(4D^2)} .
$$
The equality of the expressions follows either by squaring or by bisecting the chord at a selected seam. Thus all mate rays are within angle $\arcsin(\ell/(2D))$ of $XY$, and every chord of the mate fan has length at most $\ell$. Equality requires both extreme rays at the limiting angles, so both mates are unit from $Y$, as claimed. Also an active site has at most one isolate at distance $m$ by [2795][seams]: their directions must lie in an arc of width less than $\pi/3$ around any fixed mate ray, whereas two would require separation at least $\pi/3$.

## 2. A short seam forces a star

Assume for contradiction that $\ell\le w$. By [2787, Theorem A][siblings], $L,R$ are true degree-one leaves at $U$. They are the extreme **original** mates there: the closed unit disk about $Y$ covers every mate, and intersects the circle of radius $D$ about $U$ in the closed short arc with endpoints $L,R$. Indeed the condition on a ray at angle $\theta$ from $UY$ is $\cos\theta\ge(D^2+m^2-1)/(2Dm)>0$.

Every strictly intermediate mate is a true leaf. Here is a direct check. Diameter endpoints are strictly exposed in the projection away from their mate. Two disjoint diameters cross properly: if they were opposite sides of the strict convex quadrilateral, its diagonal sum would strictly exceed $2D$. An intermediate mate $W$ occurs in convex order $U,L,W,R$ up to reversal (the order of rays from $U$). A second diameter from $W$ cannot end at $L$ or $R$ by acyclicity. To cross both $UL$ and $UR$ properly its other endpoint would have to be in both open arcs $U$ to $L$ and $R$ to $U$ of that convex order, which are disjoint.

Consequently the component of $U$ is a star. If $m=\ell$ it is literally a three-vertex path: an intermediate mate would have a chord shorter than $m$. For one nontrivial component any such star is already impossible by [2244, item 2][small], since the active graph would have graph diameter two. This handles the connected regime, including $\ell=m$.

For two nontrivial components, [2795][seams] says $m$ is the only realized length at most $w$. Thus $\ell=m$, giving the literal three-vertex path. By [2215][stars] the other component is a nonstar, counting a bare edge as a star. All selected seams have this same span, so all lie in the three-vertex component. Its only pivot and two mates admit at most one selected isolate: of their two unit-circle intersections only the near one is within one of the pivot. Consequently at most one internal seam is selected.

Use the original two-component unit ledger [2788 §1, (1)][equal], under its applicability check in [2795 §1][seams]. Write $u$ for strictly intermediate omitted fan mates, $i$ for isolates without any unit partner, $\beta$ for the number of multiedge components and $j_s$ for the selected internal count. The bound
$$
                        i\le j_s+1-\beta-u
$$
uses the original unit count, not the equality $m=\sigma$ in the title case of [2788][equal]. In detail $N-21\ge1$ for the unit count $N$; in that count each of the two ordinary jumps contributes at most one, other losses are nonnegative, and the indicated debits are $\beta+u+i$. Here $\beta=2,\ j_s\le1$, hence $u=i=0$.

## 3. Too few minimum pairs

It remains to contradict the resulting two-component configuration. Its nonstar contains a three-edge diameter path $P_0P_1P_2P_3$. The end diameters cross, and $P_0P_3\le1$ since a diameter would close a cycle. Ptolemy therefore gives
$$
                 (P_0P_2)(P_1P_3)\ge D(D-1).
$$
Each factor is a chord between two mates of one pivot. Either such chord has length **strictly below** $2-D$: take a diameter from the other component. It crosses both pivot rays properly, so the chord and that diameter are opposite sides in a strict convex quadrilateral whose diagonals run between components and are at most one. Apply the strict diagonal-sum inequality. Thus $D(D-1)<(2-D)^2$, or $D<4/3$. In particular
$$
 D+m<D+w<\frac{8+\sqrt{55}-3\sqrt3}{6}<\sqrt3
$$
using $\sqrt{55}<15/2$ and $9\sqrt3>31/2$.

Let $a$ be the number of original actives and $I=21-a$ the number of isolates. Count unordered minimum pairs.

* **Active–active:** at most one. Such a pair must be true siblings by [2787 A][siblings]. In the nonstar two true leaf mates at one pivot are impossible: $u=0$ makes them the only two mates, giving another star. The three-vertex path has just one sibling pair.
* **Mixed:** at most $a-2$. The two internal pivots of the chosen three-edge path each have two mates, at least one of them a nonleaf. A chord between those mates is greater than $w$ by [2787 A][siblings]. By §1 neither pivot can have a mixed minimum pair, since $\ell=m<w$. Every other active supplies at most one.
* **Isolate–isolate:** at most $I$. Since $i=0$, every isolate $Z$ has a unit support $S_Z$. The outward unit normal $n_Z=Z-S_Z$ strictly exposes $Z$ among all isolates by the disk at $S_Z$. For a minimum chord $ZW$ one has $|n_Z-n_W|\le m+D<\sqrt3$. Thus their shorter normal arc has width less than $2\pi/3$. In that direction around their convex hull, all oriented edge directions from $Z$ to $W$ lie between the two corresponding oriented tangents: the outward edge normals turn in convex order between the two strictly exposing normals. Any intervening vertex $V$ would give $\angle ZVW>\pi/3$, since the two successive vectors from $Z$ to $V$ and $V$ to $W$ are sums in this cone of width less than $2\pi/3$. But the shortest side $ZW$ has opposite angle at most $\pi/3$. Thus every such pair is a hull side. This is the local normal argument of [2249 §2][normal], proved here with just $D+m<\sqrt3$; sets of at most two isolates are immediate.

The total is at most $1+(a-2)+I=20$, contradicting the required 22. This proves (1). $\square$

## 4. A missing-side corollary for common unit support

Suppose $X,X'$ are diameter mates of $T$, $XX'=m$ and there are isolates $Y,Y'$ with
$$
                   XY=X'Y'=m,\qquad TY=TY'=1 .
$$
Then $Y,Y'$ are distinct and consecutive in the convex order of supported isolates, and $YY'>m$. In particular the four indicated sites do not give a minimum four-cycle in that order of contacts $X,X',Y',Y$. The unit conditions at $T$ are explicit hypotheses here.

Indeed let $\delta=2\arcsin(m/(2D))$ be the separation of $TX,TX'$, ordered counterclockwise on their short arc. The offsets of $TY,TY'$ from these rays are each $\pm\theta$, with
$$
 \cos\theta=\frac{D^2+1-m^2}{2D},\qquad
 2D\sin\theta=m\sqrt{4-\left(\frac{p-m^2}{m}\right)^2}=m\ell<m .
$$
Thus $0<\theta<\delta/2$ (use $m>\sigma$ and $m<1$), forcing distinct isolates. Their angular gap is positive and at most $\delta$ unless they move outward, first $-\theta$ and then $+\theta$. Such a gap at most $\delta$ would give chord at most $m/D<m$. Consequently their actual gap is $\delta+2\theta<2\delta<2\pi/3$, using $m<D$.

If $YY'=m$, the two chords of length $m$ centered angularly on the same bisector have matching endpoints with identical transverse projections. Their radial separation gives $XY=q(m)$. But $m=q(\ell)$ and $\ell>m$, impossible. Hence $YY'>m$.

Finally consider the intersection of the closed unit disks centered at all original sites. It contains all isolates, including $Y,Y'$, and the short unit arc about $T$ between them: for any other center $S$, its disk cuts the unit circle at $T$ in an arc of width less than $\pi$ containing both endpoints. A supported isolate whose exposing unit normal lies between $Y-T$ and $Y'-T$ on the shorter normal arc must itself be on that unit arc. In fact the point on the arc with that normal is in the intersection and uniquely maximizes projection in that direction in the disk at $T$, while the supported isolate maximizes the same projection in the intersection by its own supporting disk. Any intervening supported vertex in this direction of convex order would have such a normal, because both endpoint normals strictly expose their vertices among the supported isolates. But fitting an intermediate site requires angular separation at least $4\arcsin(m/2)>2\delta$. This proves consecutiveness (immediate if there are just two supported isolates). $\square$

[seams]: https://github.com/blakestone-x/math/blob/a3f9f7f66dd0ee1778478050e1f09e79d44301da/Erdos-132-convex-lattice/n21-minimum-selected-seams-2795/theorem.md
[frontier]: https://github.com/blakestone-x/math/blob/a11b9872f61147abb3e0c94baaea0ba2adee16ab/Erdos-132-convex-lattice/n21-two-residual-branches-2774/theorem.md
[equal]: https://github.com/blakestone-x/math/blob/239f3e92f8ecc31b805578251a19e1e6aa647dee/Erdos-132-convex-lattice/n21-two-components-equality-minimum-2788/theorem.md
[siblings]: https://github.com/blakestone-x/math/blob/2952889e87aef4c835b8914ae5425f59e0cc34af/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
[stars]: https://github.com/blakestone-x/math/blob/82860c4e24b94a4966f6552d89d56482cede2574/Erdos-132-convex-lattice/two-diameter-stars-all-jumps-2215/theorem.md
[small]: https://github.com/blakestone-x/math/blob/db6e8d6f3027dc252ebacf2e9470ff2fcb60a1dc/Erdos-132-convex-lattice/at-most-five-diameter-endpoints-rarity-2244/theorem.md
[normal]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/n19-bare-six-vertex-diameter-path-rarity-2249/theorem.md#2-minimum-pairs
