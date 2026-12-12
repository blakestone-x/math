# Three simultaneous exterior comparisons force at least 199 vertices

12 December 2026 · Strengthening of the [191-vertex bound](README.md)

Under the same hypotheses suppose seven points are needed to meet the family.

**Claim.** The union has size $N\ge199$. If any companion quartet has type $(4,4)$, then $N\ge200$.

Take a triangle $A,B,C$ meeting pairwise in seven points with common point $o$ and no other common point. Such a triangle exists by the minimum-pair argument. For each pair use the third edge as its companion through $o$ and choose companions through its other six points. Outside the triangle union of size 73 these three groups give three systems of six disjoint 18-sets. Write $R_{AB},R_{AC},R_{BC}$ for their respective unions of size 108.

Take a companion $D$ at $v\in(A\cap B)\setminus\{o\}$ and a companion $F$ at $w\in(A\cap C)\setminus\{o\}$. Write $s$ for the size of the intersection of their two exteriors. Put $i=|A\cap C\cap D|$ and $j=|B\cap C\cap D|$.

- By the [first trace test](README.md), $3-s\ge0$ always, and $3-s\ge1$ when $j=4$ and $w\notin D$.
- Interchanging the two systems also gives one unit for $v\notin F$ when $|B\cap C\cap F|=4$.
- These charges cannot both occur. The [pivot computation](forced-34.md) gives $w\notin D\Rightarrow v\in F$.

The total available for these charges is

$$
\sum_{D,F}(3-s)=108-|R_{AB}\cap R_{AC}|\le N-181,
$$

since their union lies outside the triangle. Use the same argument for the other two comparisons.

Across the two comparisons involving the $AB$ system, each $D$ contributes $6-i$ if $j=4$ in the comparison sharing $A$, and $6-j$ if $i=4$ in the comparison sharing $B$. Thus it contributes three for either ordering of $(3,4)$ and four for $(4,4)$. Each of the eighteen choices in the three systems has the same accounting. If $c$ of them give type $(4,4)$, summing yields

$$
3(N-181)\ge54+c.
$$

This proves both bounds, since a prescribed $(4,4)$ quartet may be included by starting with its two anchors and one companion and choosing the other companion in the first system.

In particular on at most 198 vertices six points always suffice. Attainment of the vertex bound is unknown. At equality every companion quartet must have type $(3,4)$ up to order. Every exterior loss must be charged and each pair of exterior unions must cover the entire complement of the triangle.
