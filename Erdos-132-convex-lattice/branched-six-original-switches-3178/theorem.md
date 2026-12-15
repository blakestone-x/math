# Original switches in branched six-paths with a cut (3178)

Let $S$ consist of $n\ge19$ distinct points in the plane, with the two largest distances $D>1$ and one. A realized distance is rare when at most $n$ unordered pairs realize it. Suppose the diameter graph, apart from isolates, is one tree that retains the path $P_0,\ldots,P_5$ after suppressing only true leaves strictly intermediate between the two extreme mates of their pivot. A **cut** is a unit pair of isolates, a **pin** is an isolate with no unit partner, and a **selector** at a retained pivot is an original isolate unit from its two retained extreme mates. Write $u,i,b$ for the counts of suppressed leaves, pins and selectors, respectively.

**Theorem.** Assume there is a cut. There are two distinct rare distances in each of the following cases: $(u,i)=(1,2)$ or $(2,1)$; or $(u,i)=(1,1)$ and the pivot of the omitted leaf has an actual selector. There is no upper bound on the number of distinct distances.

**Corollary.** With a cut, any failure on a connected retained six-path must have $(u,i,b)=(1,1,3)$ and the sole unselected pivot must be the pivot of the omitted leaf. No no-cut case with omitted leaves is asserted.

## 1. The original switch cells

Assume failure. The small-order result cited in [3160, §1][3160] gives $n\ge25$. By [3160][3160] and [3145][3145] the minimum $m$ satisfies $m>D-1$, and every actual selector has displacement $m$. The original unit ledger from [1960][1960] and [3136, §2][3136] is
$$
               u+i+g+e\le b\le4 ,
$$
where $g\ge1$ counts cut components and $e$ counts missing original switches and outer arms. Thus for $u+i=3$ we have $b=4,\ g=1,\ e=0$. For $u=i=1$, either $b=4$ or $b=3,\ g=1,\ e=0$. All selected retained pivots have the same turn $t$ between their two opposite-orientation diameter vectors, by the strictly increasing near-displacement formula in [3160, §1][3160]. All retained turns lie in $(0,\pi/3)$.

The three original switches are centered on the three retained edges joining consecutive pivots. In the original diameter word, an omitted spoke lies between its pivot's two retained spokes. On either side of the central diameter of a switch, take the spoke next to it in the original word, **not** the next spoke of the retained path. The turns $x,y$ of those two adjacent spokes relative to the central diameter lie in $(0,\pi/3)$; each is at most its corresponding retained turn, and is strictly smaller when its fan has an omitted mate. This is the original cell convention of [1960, §2][1960] and [3136, §2][3136]. By the signed three-vector expansion in [3136, §5][3136], the squared switch length is $D^2-D^2 F(x,y)$, where
$$
 F(x,y)=8\sin(x/2)\sin(y/2)\cos((x+y)/2).
$$
The function is symmetric and strictly increasing in each argument on $(0,\pi/3)$ (the derivative with respect to the first argument has the sign of $\cos(x+y/2)$). The switch pair is never a diameter: its endpoints are already joined by a three-edge path in the original diameter tree. Call a switch **untouched** if neither adjacent spoke changes after suppression.

Suppose $b=4$, so all retained turns are $t$. An untouched unit would force every touched switch longer than one and not a diameter, which is impossible. A single omission affects at most two of the three switches, so this already excludes $(u,i)=(1,2)$. For $u=i=1,b=4$, the one possible missing mark must be the sole untouched switch. The omission is at pivot 2 or 3, each touched switch is an actual unit, $g=1$, and all four arms occur. If $u=2,i=1$, all switches are unit and all must be touched; the two leaves are at distinct pivots, in $\{1,3\},\{2,3\}$, or $\{2,4\}$. In the latter two cases of the theorem (with one or two omitted leaves and four selectors), there is at least one actual unit switch using a split turn at an omitted fan and the **full selected turn $t$** at its other end. For one omitted leaf this is either adjacent switch. For two, choose an outer switch incident to exactly one of the omitted pivots; each of the three displayed sets has one.

Suppose $u=i=1,b=3$. Write $r$ for the pivot of the omitted leaf and $k$ for the unselected pivot. We treat $r\ne k$. All three original switches and four arms occur. Up to reversing the path, $r=1$ or $2$, and $t_j$ denotes the full retained turn at pivot $j$. At $r=1$, with interacting partial turn $x<t_1$, the equations of the three unit switches are
$$
          F(x,t_2)=F(t_2,t_3)=F(t_3,t_4).
$$
Thus $x=t_3$ and $t_2=t_4$. If $r$ is selected, the unselected pivot must be $k=3$; otherwise $t_3=t_1=t$ contradicts $x<t_1$. Here the switch at edge $12$ is a unit using the split turn $x$ and the full selected turn $t_2=t$. At $r=2$, write $x,y$ for the partial turns toward edges $12,23$, respectively, so $x+y=t_2$. The equations are
$$
          F(t_1,x)=F(y,t_3)=F(t_3,t_4).
$$
They imply $y=t_4<t_2$, hence $k=4$ when $r$ is selected. Then $t_1=t_3=t$, both splits are equal, and either touched unit uses a split turn and the full selected $t$. This proves the required switch property in every case still under consideration.

## 2. Farthest selector and a bound on the third length

Take any omitted leaf $L$. In the cases under consideration every omitted pivot $P$ has an actual selector $Y$. Put its two extreme mates at $A=(-a,0),B=(a,0)$, with $P=(0,-\sqrt{D^2-a^2})$ and $Y=(0,-h)$, $h=\sqrt{1-a^2}$. The other unit intersection is farther than one from $P$ and cannot be the selector. Write $L=(x,y)$ with $|x|<a,\ y>0$. Then $L-Y=\alpha(A-Y)+\beta(B-Y)$ with $\alpha,\beta>0$ and $\alpha+\beta=1+y/h>1$. For every $X$ in the unit lens of $A,B$,
$$
 2(X-Y)\cdot(A-Y)\ge|X-Y|^2,\qquad 2(X-Y)\cdot(B-Y)\ge|X-Y|^2.
$$
Consequently
$$
     |X-L|^2\le|Y-L|^2-(\alpha+\beta-1)|X-Y|^2.
$$
Also $|Y-L|<1$, since the unit disk about $Y$ cuts the radius-$D$ circle about $P$ to a short arc containing both mates and strictly containing their intervening open minor arc. Thus the unit disk at $L$ is strictly redundant throughout the lens and there is no unit partner of $L$ among the isolates. As all original isolates belong to this lens and $Y$ is original, at most one pair from $L$ to isolates can be at the third-largest original length $d$, namely $LY$.

Use now the switch from §1 with an actual split turn $q$ at an omitted pivot and a full selected turn $t$ at its neighbor. The omitted leaf $L$ at this pivot is the unique omitted leaf in that fan in every listed case. Given $PY=m$, the two extreme mates are at angles $\pm t/2$ to $PY$, and the omitted mate is at signed angle $q-t/2$ up to reflection. From the squared distances to the omitted and extreme mates,
$$
 1-|LY|^2=4Dm\sin(q/2)\sin((t-q)/2),
 \qquad p:=D^2-1=2Dm\cos(t/2)-m^2.
$$
The actual unit switch supplies $p=D^2F(t,q)$. For $0<q<t<\pi/3$ the ratio
$$
 \frac{\sin((t-q)/2)}{\cos((t+q)/2)}
$$
has derivative $-\cos t/(2\cos^2((t+q)/2))<0$. Comparing it to its value at zero therefore gives
$$
 \frac{1-|LY|^2}{p}
  =\frac{m}{2D\sin(t/2)}\,
    \frac{\sin((t-q)/2)}{\cos((t+q)/2)}
  <\frac{m}{2D\cos(t/2)}.
$$
Since $LY<1$ is an actual original length, $d\ge LY$, and substitution of $p$ yields
$$
                    1-d^2<m^2.                     \tag{1}
$$
We will also use $d\ge LY\ge D-m>2-D>.828$ by the triangle inequality through $P$, $m<2(D-1)/\sqrt3$ and $D<1.172$ from [3160, §1][3160].

## 3. Using the retained unit boundary without deleting original pairs

Write $C$ for the cut endpoints, $B_0$ for all supported isolates, and $E=B_0\setminus C$. Define $T_0=\{P_0,\ldots,P_5\}\cup C$ and $K=\bigcap_{X\in T_0}\overline B(X,1)$. The intersection is unchanged if we put back all omitted leaves as disk centers, by §2. The unit boundary construction in [3171, §1][3171] depends only on cut incidences, outer arms, actual selectors, and ordinary singly supported isolates, **not on unit lengths between two retained active sites**. All those incidence inputs hold on $T_0,B_0$ here: every $T_0$-site is supported (all arms are present and at least three distinct seams occur), every $B_0$-site has a unit partner in $T_0$, the one cut component has its connected monotone path and exchanged copy, and the actual arms fill the four outer slots. Nonselection sites in $E$ have exactly one retained unit partner by the occupied-jump rule of [3136, §2][3136], and §2 rules out support by an omitted leaf. The cyclic orders are unchanged after removing the omitted sites from the active-plus-cut order.

There are $|T_0|+|B_0|$ unit incidences when $b=4$, and one fewer when $b=3$, by adding twice the cuts, the four arms, and one partner per $E$-site plus one per selection. Thus all consecutive sides of the two polygons are claimed in the first case, by the short-arc incidence count of [3171][3171]. In the second case that same count in [3172][3172] leaves one unclaimed side on each. Its proof works for the present polygons: all centers have actual contacts, two circles cannot claim the same side since $D<1.172$ and $\operatorname{diam}B_0\le1$ (in the dual the centers have diameter at most one), and two virtual junctions in the open interval would leave a circle's arc without an actual contact. There is thus exactly one virtual junction. The unclaimed $T_0$-side is the missing seam, since every exterior and every internal cut side has its actual partner. The pairing proof of [3173][3173] uses the same actual support lists and the three distinct seam pairs to show that the virtual corner uses the two endpoints of that missing seam (a contrary shared actual contact would make $K$ the full lens of just those two disks). The extra corner is therefore the virtual selector on the pivot side of its chord, exactly as in [3176, §1][3176]. Neither the pairing nor the selector comparison uses the value of the missing turn.

In both cases $\operatorname{diam}K=1$. To recall the argument of [3172][3172], at a smooth endpoint of a diameter above one the circle center would lie strictly between the maximizing endpoints. A retained active center lies outside $K$ by its retained diameter mate and a cut center is exposed within $K$ by a cut mate, so neither is possible. Two original $B_0$-sites are at distance at most one. In the one-gap case the only other corner is the virtual selector $Q$ with its pivot $P_k$; for each $X\in K$, $QX<P_kX\le1$ since the two extreme disks constrain its height on the pivot side of the chord, and $Q$ and $P_k$ are on the same perpendicular bisector with $P_k$ strictly higher. An actual cut supplies equality for the diameter of $K$.

Every $T_0$-site is exposed in $\operatorname{conv}(T_0\cup K)$ by its retained diameter or cut partner. Thus on the circle arcs and corners of $K$ the local-maximum and adjacency arguments in [3171, §5][3171] and [3175, §3][3175] show that a $T_0$–$B_0$ incidence at $d$ has an adjacent unit contact, even in the one-gap case. For claimed adjacencies, the $\alpha\beta$ or $\beta\alpha$ slot rule of [3171, §5][3171] applies: its quantitative exclusion of a skipped center needs only $D<2\sin36^\circ$ (true by $D<1.172$), $\operatorname{diam} B_0\le1$, and $.48>1-d^2$. But here every actual claimed step in either polygon has angle between $\beta_0=2\arcsin(m/2)$ and $\pi/3$: the $T_0$ sides are seams shorter than one or have a cut endpoint, and all $B_0$ sides have length at most one. These corner deficiencies are at least
$$
     F(\beta_0,\beta_0)=2m^2(1-m^2/2)>m^2 .
$$
This contradicts (1). There are therefore no claimed corner incidences at $d$. With one unclaimed $B_0$-side there are at most four exceptional incidences, since for either endpoint the centers at one from it and at $d$ from the other endpoint are intersections of two circles with distinct centers.

## 4. Counting the remaining original pairs

The single pin has no $d$-partner in $E$ by the radius-$(1-d)$ disk argument of [3171, §4][3171] inside $K$ of diameter one. It has at most two in $T_0$ by [1908][1908], since $D/d<3/2$ and every $T_0$-site has a unit mate in $B_0$ (so the middle-target rule cannot force a diameter through that mate). Pairs to omitted leaves have already been accounted for in §2.

There is no selector–selector pair at $d$. The strict selector comparison to its pivot on $K$ forces the two pivots to be adjacent, just as in [3171, §4][3171]. Both selected turns equal $t$, so the adjacent-selector distance is $D-2m\cos(t/2)=(1-m^2)/D<2-D$ since $m>D-1$. To recall the smooth-site argument, a nonselection $E$-site not bordering the possible gap is on the open arc connecting its two original $B_0$ neighbors. A radius-$d$ disk at another $E$-site contains both neighbors (no $E$-site has a cut partner), and hence strictly contains that intervening short arc, ruling out $d$ at the smooth site. For $b=4$ this excludes all $E$–$E$ pairs at $d$. For $b=3$ there are at most two smooth $E$-sites left (the gap endpoints). At most one selector per such site can pair at $d$: strict contraction relative to the selector's pivot forces that pivot to be its unique unit partner. Allowing their possible mutual pair gives at most three $E$–$E$ pairs.

Finally among all original active sites, the number of eligible pairs at $d$ is at most $\binom{6+u}{2}-(5+u)-a_1$, where $a_1$ is the number of actual active unit switches. The original diameter graph is a tree, so $5+u$ diameter pairs are excluded. For $u=2,b=4$ we have $a_1=3$, and for $u=1,b=4$ we have $a_1=2$. For $u=1,b=3$ all three switches are unit, so $a_1=3$. This counts all active pairs touching omitted sites as well. In addition at most $u$ isolate pairs from omitted sites can attain $d$ by §2. Adding the possible pin and exceptional and $E$–$E$ pairs proves the following upper bounds:
$$
\begin{array}{c|c}
 (u,i,b)&\text{upper bound on }\mu(d)\\ \hline
 (2,1,4)& 18+2+2=22\\
 (1,1,4)& 13+1+2=16\\
 (1,1,3)& 12+1+2+4+3=22 .
\end{array}
$$
All are below $n+1$. The diameter is rare, so this contradicts failure and proves the theorem.

For the corollary, no pins are handled by [3167][3167] and no omitted leaves by [3177][3177]. With $u,i\ge1$, the cut ledger forces $u+i\le3$. The theorem disposes of both positive pairs adding to three and of $(1,1)$ with its omitted fan selected. Four selectors necessarily select that fan; the only possible failure has precisely the residual parameters asserted. $\square$

[1908]: https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Erdos-132-convex-lattice/golden-ratio-middle-contact-1908/theorem.md
[1960]: https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[3136]: https://github.com/blakestone-x/math/blob/3607729f1e6d57afb2cc3a8403487da30f3e1146/Erdos-132-convex-lattice/connected-six-full-rarity-3136/theorem.md
[3145]: https://github.com/blakestone-x/math/blob/fbaca48d6d2ee5d8c589f61be3e9009dd8c17238/Erdos-132-convex-lattice/three-pins-short-six-3145/theorem.md
[3160]: https://github.com/blakestone-x/math/blob/3354ae1621b9fe7cb14187eb230886da39352daf/Erdos-132-convex-lattice/second-shortest-cut-six-3160/theorem.md
[3167]: https://github.com/blakestone-x/math/blob/07c778ccad9916ad3aef03a54cd1c486b772dfa8/Erdos-132-convex-lattice/matched-sibling-breaks-3167/theorem.md
[3171]: https://github.com/blakestone-x/math/blob/fdabe9670018335377afa253710650f8c76e0e87/Erdos-132-convex-lattice/saturated-unit-grid-six-3171/theorem.md
[3172]: https://github.com/blakestone-x/math/blob/845bfa161f50c0c8a15928ac9a2046753a731966/Erdos-132-convex-lattice/defective-unit-grid-six-3172/theorem.md
[3173]: https://github.com/blakestone-x/math/blob/b2a6ebc32ef43812235210b3dc83a7794c0b9021/Erdos-132-convex-lattice/paired-gap-angles-six-3173/theorem.md
[3175]: https://github.com/blakestone-x/math/blob/c62cc6e54da224cffb22c17d9f5c5b65035dc126/Erdos-132-convex-lattice/two-cut-components-six-3175/theorem.md
[3176]: https://github.com/blakestone-x/math/blob/201a2aa6cfc1085a0cdc107e9ea95433cfd5dd6d/Erdos-132-convex-lattice/missing-seam-six-3176/theorem.md
[3177]: https://github.com/blakestone-x/math/blob/55151a5f0fb54400d6a728257436bf90b2fd8986/Erdos-132-convex-lattice/bare-six-path-all-orders-3177/theorem.md
