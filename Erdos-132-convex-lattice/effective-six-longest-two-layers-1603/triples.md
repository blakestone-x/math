# Rigid triples and an order-three incidence bound

Let $\Lambda$ be the $J$ largest distinct distances of a finite planar set $A$. A long edge is any pair with length in $\Lambda$. We give two finite lemmas. The first uses the classical classification of the two Dixon mechanisms; the second refines the lifting-and-triples device used by [Cinna Davis, §§3 and 6](https://itsdavis.com/solved-conjectures/results/erdos-132-rare-distances/rate/). Neither lemma requires a global rarity hypothesis.

## 1. A list for three-by-three configurations

There is a list $\mathcal R$ of at most $2^{11}J^9$ positive lengths, depending only on $\Lambda$, with the following property. Suppose three distinct bases $p,u,v$ form a strictly obtuse triangle, and three distinct sites $x,y,z$ are long neighbors of all three bases. Then $|p-u|\in\mathcal R$. We require no noncollinearity on the $x,y,z$ side.

All six joints are distinct: an overlap between the two sides would give a zero-length cross edge. By [Kovalev and Orevkov, *Complete bipartite graphs flexible in the plane*, Theorem 1](https://arxiv.org/pdf/2212.11231#page=1) ([journal version](https://doi.org/10.4213/sm9867e)), a non-overlapping Euclidean complete bipartite framework with at least three vertices in each part has a nonconstant continuous motion preserving all cross lengths and fixing a joint in each part only in the following cases: the two parts lie on perpendicular lines, or they lie at corners of respective axis-parallel rectangles with a common center in some orthogonal coordinates. The first would make the bases collinear, the second would give a right triangle. Both are excluded. We use rigidity of the *realization*, not generic rigidity or a claim about infinitesimal motions.

Here is a quantitative count, using the parameterization of [batch 1218, §1](../effective-three-column-1218/theorem.md). Fix all nine ordered cross lengths. Set $p=0$, $x=(|p-x|,0)$, and parameterize $u$ and $v$ on their specified circles about $x$ by unit directions
$$
\pm (1-t^2,2t)/(1+t^2)
$$
with one real variable each and four choices of charts in all. For $w=y,z$ the two rows
$$
2a\cdot w=|a|^2+|p-w|^2-|a-w|^2,\qquad a=u,v,
$$
locate $w$ by Cramer's rule. Clearing each row by its own $1+t^2$ leaves degree at most two in that variable, since $|a|^2=|x|^2+|a-x|^2+2x\cdot(a-x)$. Hence the determinant $D$ and each numerator $U_w,V_w$ have total degree at most four. At a genuine realization $D\ne0$.

Set
$$
F_w=U_w^2+V_w^2-|p-w|^2D^2,\qquad G=F_y^2+F_z^2.
$$
The polynomial $G$ has degree at most 16. In a neighborhood of a genuine parameter pair, every real zero of $G$ yields a genuine configuration by the two row systems, since nonoverlap, strict obtuseness and $D\ne0$ persist. A nonconstant continuous arc of such zeros starting there would move $u$ or $v$ by local injectivity of the charts, fixing $p,x$ and contradicting the cited theorem. Thus in any chart with a realization $G$ is not identically zero, and each genuine parameter pair is a singular point of the squarefree part $H$ of $G$: a smooth point would give just such an arc by the implicit function theorem.

Choose a directional derivative of $H$ coprime to $H$. Indeed for each real irreducible factor one need only avoid the directions for which that factor's derivative is identically zero, a proper linear subspace; the product rule and squarefreeness then give coprimality. As in the elementary resultant argument in batch 1218, two coprime real polynomials of total degrees at most 16 have at most $32\cdot16=512$ common real points. To recall why, rotate generically to make leading coefficients in the second variable nonzero constants. The Sylvester determinant is nonzero by coprimality over the rational function field and has degree at most $32\cdot16$ in the first variable. Thus there are finitely many common points. Rotate generically again to separate their first coordinates, obtaining the bound. A nonzero constant factor gives no common zeros.

The count is at most $4\cdot512$ choices per nine recorded lengths. Taking the indicated base length fills the list. The sum-of-squares and singular-point step counts real solutions even in a chart with spurious positive-dimensional complex components.

## 2. Farthest triples in convex position

Let $X\subseteq A$ be in strictly convex position and $Y\subseteq A$ be arbitrary. Suppose each triple of distinct points of $X$ has at most $c$ common long neighbors in $Y$. The number of ordered long incidences $(x,y)\in X\times Y$ is then at most
$$
3c|X|+2|Y|. \tag{T}
$$

For the proof we supply the order-three count and the coverage argument. Let $h=|X|$. The case $h\le2$ is immediate. Lift $x$ to $(x,|x|^2)$. Each neighborhood $N_y$ in $X$ is a strict upper cut on this lift: evaluate $|x|^2-2y\cdot x$ and choose a threshold slightly below $\min(\Lambda)^2-|y|^2$. Because there are finitely many incidences, perturb the lifted sites into general position preserving all these strict cuts and strict convex position of their planar projections. We may assume no four lifted points coplanar, no three projections collinear, and no two different projected segments parallel. The perturbation is only for finding a collection of triples in the original finite incidence graph.

Vary a two-dimensional slope $s$. The scores are $z_i+s\cdot x_i$ on the perturbed lifts $(x_i,z_i)$. A selectable triple consists of the three highest scores with a strict gap below them. At most $3h-8$ triples are selectable. For $h=3$ this is clear. For $h\ge4$, let $f_j$ count lifted triples whose plane has exactly $j$ sites strictly above it. Every subset of $h'\ge3$ sites has $h'-2$ upper triangles, since their projections triangulate a convex $h'$-gon. Counting after deleting zero, one or two sites gives
$$
f_0=h-2,\quad
f_1=h(h-3)-(h-3)f_0=2(h-3),
$$
$$
f_2=\binom h2(h-4)-\binom{h-3}2 f_0-(h-4)f_1=3(h-4)
$$
(the $h=4$ last count is zero directly).

In the slope plane each triple region is convex, being given by linear inequalities. Its boundaries belong to ties at the third/fourth threshold. The diagram has $V=f_1+f_2$ finite vertices: three scores tie with one or two strictly higher. Each such vertex has three incident edges with successive angles less than $\pi$, since locally we choose the highest or lowest of three linear forms with noncollinear gradients. At infinity each directed ray of the diagram corresponds to a projected chord whose supporting line has exactly two sites on the higher side. There are $h$ such oriented choices by cyclic order, one from each starting vertex. Conversely each such tie direction gives a ray, since on its tie line, sufficiently far in that direction, every other height comparison has the sign of the leading projection. For $h=4$ a full tie line cannot occur: a third projected site is not collinear with the pair, so its score crosses that of the tied pair along the line. The same argument excludes a full line for every $h\ge4$: other crossings occur at distinct positions by noncoplanarity and one crossing changes the count above the tied pair.

There is no bounded connected component of the diagram: an extremal vertex of such a component would have all three outgoing edges in a common half-plane. Intersect with a sufficiently large disk and add its boundary circle; the resulting graph is connected. It has $V+h$ vertices, $(3V+h)/2+h$ edges including the rim, and $1+(V+h)/2=3h-8$ faces inside by Euler's formula. This proves the count.

For $r=|N_y|\ge3$ at least $r-2$ distinct selectable triples lie inside $N_y$. Start with a generic slope and threshold realizing the strict cut for $N_y$. For each $p\in N_y$ interpolate the score-minus-threshold functional linearly to one isolating $p$ strictly, keeping coefficient one on the height coordinate. Such an isolating functional exists because $p$ is extreme in the planar projection. All sites outside $N_y$ remain negative and $p$ remains positive. The endpoint can be chosen generically so that other members leave one at a time, and the slope path misses all diagram vertices and is not contained in a tie line. Stop once exactly three members are positive. Up to that time all top triples lie inside $N_y$ and each diagram edge crossing replaces one member. The reached triple contains $p$. These walks all start at the same triple and cover all $r$ members, hence use at least $1+(r-3)$ distinct triples. The $r=3$ case needs no walk.

Count the pairs of a selectable triple and a common neighbor in $Y$. The count is at most $3ch$ and at least $\sum_{y\in Y}(|N_y|-2)_+$. This proves (T) without assuming the neighborhoods themselves are intervals.
