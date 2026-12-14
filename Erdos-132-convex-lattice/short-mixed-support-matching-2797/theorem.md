# Unit support of a short mixed pair in a diameter forest

Let a finite set of distinct planar sites have its two largest distances normalized to $D>1$ and one. Let $m$ be its least distance and put
$$
 \sigma=D-1,\qquad p=D^2-1,\qquad
 w=\sqrt{D^2-1/4}-\sqrt3/2,\qquad p=w^2+\sqrt3 w .
$$
An **active** site has a diameter mate; all other sites are **isolates** of the diameter graph. An isolate is **supported** if some site, active or not, is at unit distance from it. A **mixed** pair joins an active to an isolate. Write $XY$ for the Euclidean distance between sites $X$ and $Y$. We count original sites and pairs throughout.

**Theorem 2797.** Suppose the diameter graph is a forest and satisfies either condition:

* at least two components contain edges; or
* the graph contains a simple path of six edges.

Then:

1. For any mixed pair $XY$ of length $t\le w$, with $X$ active, every unit partner of $Y$ is a diameter mate of $X$.
2. If $m<w$, the minimum pairs between actives and supported isolates form a matching. In particular no isolate in this matching has an isolate unit partner. Each has either one or two unit partners; in the latter case these are two diameter mates of its matched active.
3. Still assuming $m<w$, fix any pivot with $f\ge1$ true leaf mates (vertices of diameter degree one). Let $k$ count minimum pairs among these leaves and $l$ count the leaves matched in part 2. Then
$$
                      k+l\le f-1+\lceil 2f/3\rceil.             \tag{1}
$$
In fact in a run of $b$ leaves joined by consecutive minimum chords at most $\lceil2b/3\rceil$ are matched.

Part 1 includes $t=w$. In part 2 the active end has at most one mixed minimum neighbor **even counting unsupported isolates**. No injectivity at the unsupported-isolate end is asserted. These are structural conclusions, without a richness or palette hypothesis.

## 1. Excluding an extra unit partner

In each alternative there are two vertex-disjoint diameters, and their four endpoints form a strict convex quadrilateral with the diameters as diagonals. The two products of opposite side lengths in Ptolemy's inequality are bounded respectively by $D$ and one, in some order: any two further diameter edges on these four vertices would give a cycle. Thus $D^2\le D+1$, which gives $D\le(1+\sqrt5)/2<\sqrt3$ and $w<1$. To justify the quadrilateral assertion, a diameter endpoint is strictly exposed by the projection along its diameter away from its mate. If the two disjoint diameters were opposite sides, the sum of the diagonals would strictly exceed $2D$ by strict triangle inequalities at their intersection. This is impossible.

Write $Y=0$, $X=(t,0)$ and take any diameter mate $T=(-a,b)$ of $X$. Put $R=|T|\le1$ by inactivity of $Y$. Then
$$
 \sigma\le t,\qquad
 a=\frac{D^2-t^2-R^2}{2t}\ge\frac{p-t^2}{2t}
 \ge\frac{\sqrt3}{2},\qquad |b|\le R^2/2.
$$
Indeed $D\le t+R$, and $p=w^2+\sqrt3 w$ gives the second lower bound. For the last inequality use $b^2\le R^2-3/4\le R^4/4$, since $(R^2-1)(R^2-3)\ge0$.

Let $V=(v,z)$ be a unit partner of $Y$. Since $t\le w<1$, $V\ne X$.

Suppose $XV\le1$. Since $XV^2=1+t^2-2tv$, this gives $v\ge t/2>0$, so
$$
 V\cdot T=-av+bz<R^2/2,\qquad TV^2=1+R^2-2V\cdot T>1.
$$
Hence $TV=D$ for **every** diameter mate $T$ of $X$. There can only be one, since two give a diameter four-cycle through $X,V$. Thus $X$ is a true leaf, and $X,V$ are both mates of $T$.

We now exhibit a diameter $AB$ disjoint from $T,X,V$ such that neither endpoint is a diameter mate of $X$ or $V$.

* With another nontrivial component, take any edge there.
* Otherwise take a six-edge path in the tree and root the tree at $T$. If any site has depth at least four, take the edge at depths three and four on the way to it. Both ends are then at graph distance at least two from each of $X,V$. If all depths are at most three, the endpoints of the given path have depth three and their paths to $T$ use different first edges, since their mutual graph distance is six. Neither first edge goes through the leaf $X$. Choose the branch whose first edge does not go through $V$, and take its edge at depths two and three.

This covers a leaf $X$ strictly intermediate in its fan as well as one at an extreme: no site was suppressed. The edge $AB$ crosses both $TX$ and $TV$ properly, by the disjoint-diameter observation above. Thus $X,V$ are on the same side of the line $AB$, and $AB,XV$ are opposite sides of the strict convex quadrilateral on their endpoints. Both diagonals are at most one by the choice of $AB$. Strict triangle inequalities at the diagonal intersection give
$$
                  D+XV<2 .
$$
To infer a bound on $D$ here we must not assume $XV\ge t$ for a nonminimum pair. Instead $D^2\le D+1$ already gives $D<\sqrt3$. Moreover $XV<1-\sigma$ implies
$$
  v>\frac{t^2+2\sigma-\sigma^2}{2t}\ge\frac{\sigma}{t}>
    \frac{\sqrt3}{2},
$$
since $t\ge\sigma$ and $w<2\sigma/\sqrt3$ by substitution in $w^2+\sqrt3 w=2\sigma+\sigma^2$. Consequently $TV\ge a+v>\sqrt3>D$, impossible. This excludes $XV\le1$ and proves part 1.

## 2. Both ends of the matching

For a fixed active $X$ with mate $T$, any isolate $Y$ at distance $m<w$ satisfies
$$
 \cos\angle TXY\ \ge\ \frac{p+m^2}{2Dm}
 >\frac{p+w^2}{2Dw}=\sqrt{1-\frac1{4D^2}}>\sqrt3/2
$$
by $TY\le1$ and $w<\sqrt p$. Thus all such neighbors lie in an arc of angular width less than $\pi/3$ at radius $m$ about $X$. Two would violate the minimum distance.

Conversely suppose that $Y$ has unit partner $V$ and a minimum mate $X$ which is active. By part 1, $XV=D$. In coordinates $Y=0,V=(1,0)$ every such $X$ therefore satisfies
$$
             |X|=m,\qquad X_1=-\frac{p-m^2}{2}.
$$
The two possible locations, if distinct, are separated by
$$
           m\sqrt{4-\left(\frac{p-m^2}{m}\right)^2}<m             \tag{2}
$$
since $p>m^2+\sqrt3 m$. Tangency gives just one location. Thus $Y$ has at most one active minimum mate. All its unit partners are simultaneously on the unit circle at $Y$ and the diameter circle at $X$, so there are at most two and none is a diameter-isolate. This proves part 2.

## 3. Leaf runs

All mates of a pivot $T$ lie in an arc of angular width at most $\pi/3$ about $T$: lift angles to within $\pi/3$ of a fixed ray using the diameter bound, and compare the extreme rays (their separation is at most $2\pi/3$ before the comparison). Among the true leaves at $T$ any minimum pair must therefore be consecutive in that order, with angular gap $\delta=2\arcsin(m/(2D))$. The $k$ minimum chords form disjoint paths, counting a lone leaf as a path of one vertex.

If any leaf $X$ is matched, its supported mate $Y$ is unit from $T$ by part 1, since $T$ is its only diameter mate. The angular offset of $TY$ from $TX$ is $\pm\theta$, where
$$
                 \cos\theta=\frac{D^2+1-m^2}{2D}>0 .
$$
Here $m<w<1$. The chord in (2), now comparing the two possible positions of $X$ with $Y$ and $T$ fixed, is $2D\sin\theta<m$. Hence $0\le\theta<\delta/2$.

If consecutive minimum neighbors in a run are both matched, their two different isolate partners on the unit circle at $T$ would have mutual chord at most $2\sin(\delta/2)=m/D<m$ unless their angular offsets are **outward**, first $-\theta$ and then $+\theta$ with $\theta>0$. Indeed the signed gap is positive and at most $\delta$ in every other case. Three consecutive leaves in a run cannot all be matched, since the middle one would need both signs. This gives the run bound by grouping triples and counting the remainder.

For the $f-k$ run sizes $b_j$, including singletons,
$$
 l\le\sum_j\lceil 2b_j/3\rceil
   \le \lceil 2f/3\rceil+f-k-1,
$$
proving (1). Each true leaf belongs to the fan of precisely one pivot, so these leaf charges do not overlap between fans.

## 4. Order 21 and controls

Here failure means fewer than two distinct positive lengths occurring on at most 21 unordered pairs apiece. In either regime of [2795][seams] (a 21-site failure with two nontrivial components, or with one and $m\ge w/\sqrt2$), $m<w$ and the diameter graph is a forest. In the one-component case [2774][frontier] supplies a retained path on at least seven vertices. Its edges are original diameter pairs (only leaves were suppressed), so a six-edge subpath suffices here. Every selected seam has displacement $m$ by [2795][seams]. Therefore every such seam is an edge of the matching in part 2, and conversely its edges whose isolate has two unit partners are exactly the selected seams. A unit pair of isolates rules out both of its endpoints from this matching. In (2) the square root is the common mate span of [2795][seams]. These deductions neither close the remaining order-21 cases nor assert two rare distances at general order.

The equality-minimum result in [2787 B][sibling] is related but different: it assumes $m=D-1$ and $D^2<D+1$, gives a stronger fan count there, and does not need the component/path condition. Here the nonzero angular offset matters. [Controls and sources](sources.md) include exact examples with $f=2,3$ attaining (1), a failure of the matching at $m=w$, and a short connected tree illustrating why a structural premise is needed. The argument above is analytic; the examples are not premises.

[seams]: https://github.com/blakestone-x/math/blob/a3f9f7f66dd0ee1778478050e1f09e79d44301da/Erdos-132-convex-lattice/n21-minimum-selected-seams-2795/theorem.md
[frontier]: https://github.com/blakestone-x/math/blob/a11b9872f61147abb3e0c94baaea0ba2adee16ab/Erdos-132-convex-lattice/n21-two-residual-branches-2774/theorem.md
[sibling]: https://github.com/blakestone-x/math/blob/2952889e87aef4c835b8914ae5425f59e0cc34af/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
