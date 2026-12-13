# Independent internal review of the individual-rank matching inequality (2135)

**PASS** for theorem.md SHA-256
`98acf170ff8928de17feacb577098e2465632c4e7e14c53b1be9a8575f0c58e6`.
Version 2 inserts the needed word “integer” in the general threshold consequence and changes nothing else. The review is mathematical, not formal verification, external peer review or an originality claim.

## The barrier calculation

For the diameter, the two directed versions of each diametral pair are strict opposite extrema over open direction intervals. The two supporting extrema have at most $2a$ changes in all, so the diameter count is at most $a$; the collinear case has one diameter. In 1912's exceptional case $g>0$ is even, hence $3g+1$ is odd. A circumference chord of length the circumradius requires a $60^\circ$ step, impossible. The graph is a star with $3g+1$ edges, matching number one and exactly the center in $J_i$.

Outside that exception apply 1912 to high targets of every pin, including pins that are not themselves high. A pin seeing a low target is on a supporting line of the whole set. In its closed supporting semicircle the median high target has a witness strictly beyond $d$. On one of the two inclusive sides, distances to this witness increase strictly from the median; this bounds that side by $g$ and the total by $2g$. The low contacts are directed incidences: even when a pin also belongs to the low set, the disk-boundary count charges its two orientations separately. A midpoint provides interior when there are two low targets; connected positive arcs, transitions and singleton constraints give at most $|L(X)|+|P|$ incidences. The saving of $g$ per such pin absorbs $|P|$. Summing degrees counts edges meeting $X$ at least once, as required.

The [Tutte–Berge formula](https://homepages.cwi.nl/~lex/files/tutteb.pdf) gives a minimizing $X$ with $\nu=(n+|X|-o(G-X))/2$. Substituting $n-|X|=\sum_C |C|$ gives exactly the decomposition used here. There is no assumption that components of the deletion have the same eccentricity classes as the original graph.

## Local ranks with at least two globally larger distances

For $g\ge2$, if the component has at least one local larger distance, the coefficient of its local larger-distance count in 1918 (2) is $(3(s-j)-u)/2\ge0$. Thus one may use global $g$. For $j=0$ there are at least three local boundary sites: a singleton or a two-site component cannot be in this branch. For $j=1$ subtracting one is legitimate: the cross-edge count is exactly $t$, not $t+1$, and the induced low graph has no edges. For $j\ge2$ the saving is at least $j(3g/2-2)+1\ge3g/2$, since $gu/2\ge t$. This proves the claimed internal estimate; a singleton and a locally diametral component satisfy it directly.

## Why saturation at rank two pays from a new global site

I checked 1867 (theorem 6007cd39…), 1930 (theorem 38561b90…), and the actual [1030 local lemma](../second-distance-local-degree2-1030/README.md). The classical second-distance estimate is also recorded in [Clemen, Dumitrescu and Liu, §2](https://arxiv.org/pdf/2505.04283v5). One can check the bound needed here directly: for a locally unique diameter, the two lists of cut endpoints in 1930 §1 give at most $c-1$ cuts, four active-to-cut contacts and at most $s-2-c$ further unit edges, hence $s+1$ (without a cut, at most $s$). With at least three active and two inactive sites, 1867 (3) gives $2N\le3s$ directly. With no inactive sites the count is at most $s$, and with one inactive at most $s-1+3$ by the supporting and pinned bounds, sufficient for $s\ge4$. Small components are immediate.

An odd component needing the extra unit has $s\ge5$ and local diameter equal to the global diameter. The unique-diameter case gives $s+1<\lfloor3s/2\rfloor$. With just one inactive site, the bound $s+2$ suffices except at $s=5$. Equality there needs four active unit edges, so the two remaining pairs on the four active vertices are disjoint diameters, hence crossing diagonals of a rhombus with equal diagonals. No three corners of that unit square have circumradius one.

In the remaining case the local deficit is exactly one. Every term of 1867 (3) outside the absolute value has coefficient at least two, so $u=b=\rho=q=t=0$. Its definition of $\rho$ therefore gives exactly $|A|$ active unit edges. An inactive-inactive unit pair would consist of two strict hull vertices by the tangent disks, and by 1867's mark rule would give $q>0$. Thus every vertex of $B$ has an active unit neighbor by connectivity. Each vertex of $A$ already has exactly two active unit neighbors by the supporting bound and the edge total. If any $B$ vertex were globally active, its neighbor in $A$ would violate the same bound globally. Consequently every vertex of $B$ is globally inactive with a unit neighbor and hence belongs to $J_2$.

The global inactive-pair exclusion is separate: restrict to $A$ and the two endpoints of any would-be globally inactive unit pair. Every original diameter on $A$ remains, no new diameter arises, and a unit edge on the two inactive sites gives $q\ge1$. Now $e=|A|$ contradicts $e\le |A|-b-u-2q$ from 1867. Finally some $Y\in B$ must have at least two active neighbors inside the component, since otherwise the component would have at most $s$ unit edges. There are at least two globally inactive sites. This is the exact hypothesis of 1030, which bounds the active neighbors of $Y$ by two *globally*, with no assumption that $Y$ is a nonvertex. The inactive-pair exclusion precludes any other unit neighbors. Hence $Y$ has no edge to $X$ and supplies a fresh element of $J_2\setminus L(X)$. Different components pay from distinct sites.

The $J_i$ partition by eccentricity. Each rich rank below the threshold spends strictly more than $(n-a)/t$ of the available $n-a$, so there are strictly fewer than $t$ such ranks. For integer $t$ this is the stated $t-1$ bound. The regular hexagon indeed gives two disjoint triangles at the second distance and no low site there.

Signed by an independent internal referee, 2026-12-13.
