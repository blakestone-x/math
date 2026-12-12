# The exact binary cutoff in ambient dimension eight

December 12, 2026 · Proposed proof with a finite exclusion check

Let $V=\mathbb F_2^8$. An edge consists of the 31 nonzero points of a five-dimensional subspace of $V$. We use the same letter for a subspace and its edge, with zero omitted from point counts. An intersection is called empty if its vector-space dimension is zero. A family is **admissible at cutoff $b$** if every nonempty subfamily whose union has at most $b$ points shares a nonzero point. Its transversal number $\tau$ is the smallest number of nonzero points meeting all its edges.

**Theorem.** Every family admissible at cutoff 98 has $\tau\le2$. Consequently the sharp maximum in dimension eight is

| Integer cutoff | Maximum $\tau$ |
|---:|---:|
| 90 through 97 | 3 |
| 98 through 109 | 2 |
| 110 and above | 1 |

This fills the cutoff interval left by the [binary five-space argument](../five/README.md). The original [Erdős problem 616](https://www.erdosproblems.com/616) for unrestricted set systems uses $3r-3$, which is 90 for $r=31$. We only study projective subspace families here.

The earlier argument gives the upper bound three at 90 and a nine-edge example with $\tau=3$ and minimum union 98 among subfamilies with empty intersection. For the lower bound two through 109, take four coordinate hyperplanes of a four-space, each extended by a different one of four pairwise disjoint two-spaces in a complementary four-space. These two-spaces can be chosen as distinct one-dimensional $\mathbb F_4$-subspaces of $\mathbb F_4^2$. Every triple meets, the four edges have empty intersection and union size $4\cdot31-6\cdot3+4=110$. The upper bound one at 110 follows below. Hence the new issue is the upper bound two at 98.

## 1. How much overlap can an empty witness have?

Suppose toward a contradiction that $\tau\ge3$ and the family is admissible at 98. Take any inclusion-minimal empty-intersection subfamily $E_1,\ldots,E_k$. Choose $p_i\ne0$ in all its edges except $E_i$. In any linear relation among the $p_i$, all terms except the $i$th belong to $E_i$, so its $i$th coefficient must vanish. Thus the $p_i$ are independent, $k\le6$, and in their span $U$ each $E_i$ cuts out the coordinate hyperplane missing $p_i$.

Inside $U$ the union contains all points except the sum of the $p_i$. Outside $U$, counting each edge separately gives

$$
\left|\bigcup_i E_i\right|\le 2^k-2 + k(32-2^{k-1}).
$$

For $k=2,3,4,5,6$ these bounds are $62,90,110,110,62$. This gives the cutoff 110 assertion. At cutoff 98, every minimal witness has size four or five, so every triple meets. The loss from 110, obtained by counting a point of multiplicity $m$ outside $U$ with weight $m-1$ when $m>0$, is at most 11.

For any forest on the witness indices, the sum of the numbers of points outside $U$ in its pair intersections is at most this loss. Indeed, each outside point occurs on at most $m-1$ forest edges among the $m$ indices that contain it.

- In an empty four, each pair meets $U$ in dimension two. A pair with intersection dimension four would cost 12 outside points, so all pair dimensions are two or three. Call a dimension-three pair **high**. Each high pair costs four outside points. If there are three or more high pairs, they must be exactly a triangle, since otherwise three form a forest. The triangle's three spaces must also have a common point outside $U$, or their total cost would be at least twelve. Their triple intersection thus has dimension at least two.
- In a minimal empty five, each pair meets $U$ in dimension three. At most one pair can have dimension four, since two such pairs form a forest costing sixteen. In particular every triple intersection lies entirely inside $U$ and is the corresponding coordinate two-space.

A pair intersection is a transversal since every triple meets. Thus every pair has intersection dimension at least two. We first handle the case when all pair dimensions are at least three.

## 2. The case of a five-edge witness

If all pair dimensions are at least three, an empty four is impossible by the forest bound. Thus every four meet. Take a minimal empty five with core $U$ as above. For any edge $E$, $J=E\cap U$ meets every coordinate two-space, since each is a triple intersection of the original five. In $U/J$ the images of every two coordinate vectors are dependent. They span the quotient, so $\dim(U/J)\le1$.

Discard $U$ itself if present. For each distinct hyperplane cut on $U$ choose one representative edge, keeping the original five for their cuts. Its normal $h\in U^*$ is unique, and the edge projects to a single nonzero vector $v_h$ in the three-space $V/U$. The normals span $U^*$. Any two nonzero core points meeting all representative cuts also hit every original edge, including $U$ itself.

Consider any basis of five chosen normals. If their projected vectors are not all identical, the corresponding five edges have empty intersection, since no nonzero image is common to all and the five cuts have trivial intersection. They are a minimal witness. Two edges with distinct normals and the same projected vector meet in dimension four, since their core hyperplanes span $U$. Hence in such a basis there can be at most one pair with equal projected vectors. In particular the original five have at least four distinct projected vectors.

Group the normals by $v_h$. Each group spans a space of dimension at most two. Otherwise one could choose three independent normals in the group and a fourth independent normal from another group. If the group's rank is three, take the fourth outside its span. If the rank is larger, start with any normal from another group and extend by three members of this group. Extend the four normals to a basis. Its repeated triple is impossible.

Each group with at least two members thus spans a two-space. Any two such spans must meet nontrivially, since disjoint spans would give four independent normals in two equal-image pairs, again extendible to a forbidden basis.

Pairwise intersecting two-spaces either share a common line or all lie in a three-space. To see this, take two distinct ones with sum $T$ and intersection $\ell$. Any member outside $T$ must meet both along $\ell$, with intersection exactly $\ell$ with $T$. It forces all members inside $T$ to contain $\ell$ as well. Zero or one distinct span causes no difficulty.

- If the repeated groups share a line $\ell$ in their spans, pass to $U^*/\ell$, of dimension four. For no repeated groups choose any $\ell$. Each group contributes at most one nonzero vector, so there are at most seven such vectors. These lie in the union of two hyperplanes. Indeed at least eight of the fifteen nonzero vectors are omitted. Two unordered pairs of omitted vectors have the same sum, since $\binom82>15$. Their four distinct members form an affine two-plane missing zero. In the quotient by its direction, choose two independent functionals both taking value one on the image of this plane. Their kernels cover its complement. Pulling the two hyperplanes back to $U^*$ gives two nonzero points of $U$ meeting all cuts.
- Otherwise there are at least three repeated groups and they lie in a common three-space. Cover these normals by one hyperplane. There are at most four other groups, each a singleton, and a second hyperplane covers them.

Both alternatives contradict $\tau\ge3$.

## 3. Finding a four-dimensional core

Now choose $A,B$ with $\dim L=2$ for $L=A\cap B$. Each other edge either contains $L$ or meets it in one of its three nonzero points. Group the latter edges according to this point. Each group is nonempty, since a missing group would leave the other two points of $L$ as a transversal.

For $X,Y$ in different groups, $A,B,X,Y$ is an empty four. Consequently for $C=A$ or $B$ the space

$$
F_C(X)=((C\cap X)+L)/L \ \subset C/L
$$

has dimension one or two. It has dimension two exactly when $C,X$ is a high pair. For $X,Y$ in different groups the two spaces $F_C(X),F_C(Y)$ meet nontrivially, by the triple intersection $C\cap X\cap Y$ outside $L$.

We prove that $A,B$ can be chosen so that, for each $C=A,B$, the spaces $F_C(X)$ have a common line over all three groups. Two groups each providing even one one-dimensional $F_C(X)$ suffice, because these two lines agree and every other member meets at least one of them.

**Choosing the anchors.** If any empty four has two high pairs $C,X$ and $C,Y$ with $X,Y$ not high, use $X,Y$ as the new anchors $A,B$. The edge $C$ is in one group, since the fourth edge meets $A\cap B$ and the four have no common point. In each other group every edge has dimension-two intersection with both anchors. Otherwise there would be a forest of three high pairs on an empty four. This proves the desired property in this case.

We may therefore assume that in every empty four, two high pairs sharing an index force a high triangle. In particular a group member cannot be high with both $A,B$, and high pairs $A,X$ and $A,Y$ across groups force $F_A(X)=F_A(Y)$. For the latter assertion, $A\cap X\cap Y$ has dimension at least two by Section 1 and projects injectively modulo $L$.

**Excluding the only remaining obstruction.** Suppose the spaces $F_A(X)$ have no common line. At most one group has any one-dimensional images. Thus there are two groups, labeled $p,q$, with all images equal to the same two-space $P\le A/L$. All other two-dimensional images agree with it. The third group, labeled $r$, must provide two distinct one-dimensional images in $P$. For $B$ all images in the first two groups are lines, giving a common line for $B$.

Let $M_A\le A$ be the inverse image of $P$, and $M_B\le B$ the inverse image of that common line. Their dimensions are four and three. Put $W=M_A+M_B$, a five-space. For each $Y$ from groups $p,q$, the sum of $A\cap Y$ and $B\cap Y$ has dimension $3+2-1=4$ and lies in $W$. Hence $Y$ cuts out a hyperplane of $W$, since it misses part of $L$. The cuts from these two groups have no common point, or that point together with $r$ would give a transversal. There must be at least five distinct cuts.

We claim distinct cuts require distinct projected points in $V/W$. Otherwise two such members $Y,Y'$ would meet in dimension four, as their cuts span $W$. They must lie in the same group, by the empty four with $A,B$ for different groups. No four edges including $Y,Y'$ can be empty by Section 1. Let $h,h'$ be the two normals on $W$. They agree on $L$ since the group is the same.

Take $Z$ from the other one of groups $p,q$. The two-space $B\cap Z$ lies in $W$, and $Y,Y'$ meet it in the same line. Indeed neither contains it because of the different points on $L$, and the four corresponding edges meet. Hence $h,h'$ agree on $B\cap Z$, and therefore on $M_B=L+(B\cap Z)$. Likewise, for each of the two members $X$ of group $r$ with distinct one-dimensional $F_A(X)$, the two normals agree on $A\cap X$. Those two intersections together with $L$ span $M_A$. Thus $h=h'$, a contradiction.

Fix one such $X$ from group $r$. It meets $W$ in dimension three. It meets $M_A$ in dimension two, giving the upper bound, and $M_B\cap X$ contributes a direction outside $M_A$ since $F_B(X)$ contains the common line for $B$. Each $Y$ from groups $p,q$ meets $X$ in dimension two, since otherwise the high pairs $A,Y$ and $Y,X$ would force $A,X$ high. Moreover $(X\cap W)+(Y\cap W)=W$ because the former contains $r$ whereas the latter is a hyperplane missing $r$. So the two-space image of $X$ in $V/W$ avoids every projected point of those $Y$. Only four points lie outside a two-space in a binary three-space. This contradicts the five distinct points just proved.

The same argument applies with $A,B$ interchanged. We have proved the common-line property. Take the inverse images of the two common lines in $A,B$ and sum them to form a four-space $K$ containing $L$. Every member $X$ of the three groups meets $K$ in a hyperplane, since the two inverse images meet $X$ in two-spaces intersecting in its point of $L$. The anchors also cut out distinct hyperplanes on $K$.

## 4. A finite obstruction on the four-space

Take the two anchors and one representative of every distinct group hyperplane on $K$. For each chosen edge record its normal in $K^*$ and its image, a two-space in $V/K$. The anchor normals span the annihilator of $L$, and their images are disjoint since $A\cap B=L$ and the cuts span $K$.

The normals in each group belong to a different nonzero coset of the anchor span, by restriction to $L$. Any two groups must together span $K^*$. Otherwise a common core point for them together with the remaining group's point of $L$ hits all edges, including every edge containing $L$.

Write the anchor normals as $1,2$ in binary coordinates, with vector addition given by exclusive-or. Their span is $D=\{0,1,2,3\}$. We can select one of the following 28 lists of normals.

1. **All groups have at least two members.** Select a pair from each with three distinct differences. A two-member group has its difference forced, and two such groups cannot have the same difference by the spanning condition. A larger group offers all three nonzero differences in $D$. Use the first chosen normals of two groups as the basis vectors $4,8$. We obtain the 24 lists

$$
(1,2,4,8,z,\ 4+a,\ 8+b,\ z+c),
\quad (a,b,c)\text{ a permutation of }(1,2,3),\quad z\in12+D .
$$

2. **A group has just one member.** Both others have size at least three. Choose the singleton as $4$, and select three members of each other group. In the second coset choose the basis vector $8$ so that the missing member of its selected triple is $8+3$. The second triple is then $8,9,10$. We get the four lists starting $(1,2,4,8,9,10)$ and ending in any three of $12,13,14,15$.

Consider four independent normals in a list. Their edges have empty intersection exactly when their images in $V/K$ share no nonzero point. In fact over any nonzero quotient point $u$, each image containing $u$ gives one affine hyperplane in its fiber, with the corresponding core normal. A system of any subset of these independent equations is consistent. If $h(u)$ images contain $u$, the fiber contributes $16-2^{4-h(u)}$ points to the union. The zero fiber contributes fourteen nonzero points. Thus a necessary condition for each independent quartet without a common nonzero image point is

$$
14+\sum_{0\ne u\in V/K}\big(16-2^{4-h(u)}\big)>98.
$$

The [exact checker](check.py) tries every assignment of two-spaces in a four-space to the normals, pruning as soon as this condition fails. Complementary anchor images are normalized to the coordinate two-spaces. Each other image has all 35 possibilities, including repetitions. For four distinct nonzero binary normals independence is equivalent to their sum being neither zero nor any of the four normals. The checker uses bit sets for the 15 quotient points and precomputes the allowed fourth images for each ordered triple of images.

| Normal lists | Length | Assignments surviving to the penultimate step | Complete assignments |
|---:|---:|---:|---:|
| 24 | 8 | 218,880 | 0 |
| 4 | 9 | 2,160 | 0 |

Neither pattern is possible. This finishes the contradiction and proves the theorem.

## Verification and limits

Run `python3 -B check.py` with Python 3.10 or later. [Recorded output](checks.txt). The finite calculation checks only the last obstruction. The reduction to the two normal patterns is the preceding mathematical argument. The proof does not require the selected representative edges to split as direct sums with a common complement. Their affine shifts disappear from the count because the four normals tested are independent.

This is a computer-assisted proof for one ambient dimension. It does not settle the unrestricted Erdős problem. The [minimum-size supplement](minimum.md) proves that nine edges are necessary at cutoff 97. The classification of all nine-edge equality cases remains open here.
