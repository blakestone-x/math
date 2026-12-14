# Shared mixed minima force adjacent diameter mates

Let a finite set of distinct planar points have largest and second-largest distinct distances $D>1$ and $1$ after scaling. Put $m$ for the minimum and
$$p=D^2-1,\qquad w=\sqrt{D^2-1/4}-\sqrt3/2,\qquad p=w^2+\sqrt3w.$$
Call a diameter endpoint *active* and any other site a diameter-isolate. A *mixed minimum* joins an active site to a diameter-isolate at distance $m$. All graph terms below refer to the original diameter graph.

**Theorem.** Suppose $m\le w$ and an isolate $Y$ is a minimum neighbor of two distinct actives $X,X'$.

1. If $X,X'$ have a common diameter mate $T$, then $m=w$, $XX'=m$ and $TY=1$. In particular when $m<w$ their mate sets are disjoint.
2. If their mate sets are disjoint, **every** diameter mate of $X$ is at distance $D$ from **every** diameter mate of $X'$. This part needs no forest, hull or size hypothesis.

If $m<w$ and the diameter graph is a forest, the graph of mixed minimum edges has degree at most one at each active site and degree at most two at each isolate. Whenever an isolate has two active minimum neighbors, either they are the endpoints of a diameter and at least one is a true leaf, or they are true leaves whose unique diameter mates are adjacent; the latter four sites give an actual three-edge diameter path with these leaves as its ends. If $2m<D$ only the latter alternative can occur. In particular mixed minima form a matching for a bare diameter path on at least five vertices under $2m<D$, and no shared mixed minimum can link different original diameter components.

This is a local geometric classification, not a theorem asserting two rare distances. The partner test of [1434][prior] already gives the true-leaf–adjacent-mates conclusion in its small-scale regime $D\le4/3$ for its mixed-pair setting. It also gives stronger injectivity under additional coverage by hull centers. The proof here removes that scale cap and the hull-interior restriction on the isolate, and separates the mate-set statement before invoking acyclicity.

## 1. A common mate is impossible in the strict band

Write $s=XX'$, so $m\le s\le2m$. Both $T,Y$ are on the perpendicular bisector of $XX'$. Their distance is at least
$$F(s)=\sqrt{D^2-s^2/4}-\sqrt{m^2-s^2/4}.$$
By rationalizing, $F$ is strictly increasing on $[m,2m]$: its positive numerator $D^2-m^2$ is constant and its denominator strictly decreases. Thus
$$TY\ge\sqrt{D^2-m^2/4}-\sqrt3m/2\ge1,$$
where the last comparison is exactly $p\ge m^2+\sqrt3m$, obtained by squaring positive quantities. Since $Y$ is a diameter-isolate, $TY\le1$. Equality throughout gives $m=w$ and $s=m$ and proves item 1, with no use of a forest.

## 2. Disjoint mate sets must be completely joined by diameter edges

Choose any diameter mate $T$ of $X$ and $T'$ of $X'$. Assume $TT'\le1$. The argument will contradict this assumption. Put
$$X=(-s/2,0),\quad X'=(s/2,0),\quad Y=(0,h),\qquad h=\sqrt{m^2-s^2/4}\ge0.$$
The disjoint-mate premise gives $X'T,XT'\le1$; if one of these pairs uses the same site twice, its distance is simply zero. Comparing their squared distances with $D^2$ gives
$$T_x\ge a,\qquad T'_x\le-a,\qquad a=\frac{p}{2s}>0.$$
Under the assumed $TT'\le1$ we have $2a\le T_x-T'_x\le1$, hence $s\ge p$. The isolate constraints $TY,T'Y\le1$ now give
$$T_y,\ T'_y\le h+\sqrt{1-a^2}.$$

Compare each original diameter square with its partner's square to $Y$:
$$
sT_x+2hT_y\ge p+m^2-s^2/2,\qquad
-sT'_x+2hT'_y\ge p+m^2-s^2/2.
$$
Adding and using the preceding upper bounds yields
$$
s+4h\bigl(h+\sqrt{1-a^2}\bigr)\ge2p+2m^2-s^2 .
$$
Set $r=p/m$, $t=s/(2m)$ and $k=r/4$. Since $4h^2=4m^2-s^2$, this is equivalent to
$$
f(t):=t+2\sqrt{(1-t^2)(1-k^2/t^2)}\ge r-m,\qquad r/2\le t\le1. \tag{1}
$$
The assumption $m\le w$ gives $r\ge m+\sqrt3>\sqrt3$. If $r>2$ this interval is empty. Otherwise $t\ge 2k>\sqrt3/2$. For
$$g(t)=(1-t^2)(1-k^2/t^2)$$
we have $g'(t)=-2t+2k^2/t^3\le-2t+1/(2t)<-1$ and $\sqrt{g(t)}<1/2$ on the interior. Thus $f'(t)=1+g'(t)/\sqrt{g(t)}<0$ there, with continuity at the endpoints. (The singleton interval at $r=2$ needs no derivative.) It follows that
$$
 f(t)\le f(r/2)=r/2+\sqrt3\sqrt{1-r^2/4}<r-m.
$$
For the strict comparison, $r/2-m\ge(\sqrt3-m)/2>0$ since $m\le1$, and
$$
(r/2-m)^2-3(1-r^2/4)=r^2-rm+m^2-3
 \ge m^2+\sqrt3m>0
$$
by $r\ge m+\sqrt3$. This contradicts (1). Therefore $TT'>1$ and, by normalization, $TT'=D$. The mates were arbitrary, proving item 2.

## 3. Graph consequences and a sharp example

At an active site $X$ with any diameter mate $T$, a mixed-minimum direction $\overrightarrow{XY}$ has cosine from $\overrightarrow{XT}$ at least $(p+m^2)/(2Dm)$. The function of $m$ decreases for $0<m\le w<\sqrt p$, and at $w$ it equals $\sqrt{1-1/(4D^2)}>\sqrt3/2$. Thus any two isolate neighbors at distance $m$ would have angle strictly below $60^\circ$ at $X$, contradicting their mutual distance at least $m$. This gives the active-side degree bound.

In the strict band, three active attachments of one isolate would have pairwise disjoint mate sets by item 1. One mate from each would form a diameter triangle by item 2. Hence in a forest there are at most two attachments. If two attachments $X,X'$ are not themselves diameter neighbors, all their mates are distinct from $X,X'$ and from mates in the other set. Two mates of $X$ and any mate of $X'$ would form a diameter four-cycle through $X$ by item 2; symmetrically both attachments are true leaves. Their unique mates give the stated path. If $XX'=D$ and both attachments had another mate, those additional mates would be distinct and adjacent by item 2, giving a diameter four-cycle using $XX'$. Thus in the adjacent alternative at least one attachment is a true leaf. The matching and distinct-component consequences follow without a separate unit-support premise on $Y$.

The leaf-end path alternative really occurs **beyond** the earlier $D\le4/3$ scale. Take
$$
D=7/5,\quad m=21/50,\quad s=(D^2-1)/D=24/35,\quad
b=\sqrt{1-1/(4D^2)},\quad h=\sqrt{m^2-s^2/4}.
$$
Use $X=(-s/2,0)$, $X'=(s/2,0)$, $T=(D/2,b)$, $T'=(-D/2,b)$ and $Y=(0,h)$. The three path edges $XT,TT',T'X'$ have length $D$, and the two crossed contacts $XT',X'T$ are unit. $XX'=s>m$, both $XY,X'Y$ equal $m$, and the two remaining distances $TY,T'Y$ are strictly between $m$ and one. Indeed their squared value is $D^2/4+b^2+h^2-2bh$, with $m^2<D^2/4$ and $4b^2h^2>(D^2/4+b^2+h^2-1)^2$ for these rationals. Also $m<w$ because $m^2+(1733/1000)m<p$, and $2m<D$. Thus the diameter graph is precisely the indicated bare $P_4$ and its isolate really has two mixed minima; no generalized matching claim without the path exception is possible. This example is not a failure of two rare distances.

The proof is analytic. The [exact diagnostic](verify.py) checks only the rational guard and the five-site example, not the geometric reduction. [Sources](sources.md) pin the prior scope.

[prior]: https://github.com/blakestone-x/math/blob/2934a5541d583b79c551bda987a0d4f5eee8bafc/Erdos-132-convex-lattice/mixed-minimum-projection-vacant-junctions-1434/theorem.md#partner-and-support-tests
