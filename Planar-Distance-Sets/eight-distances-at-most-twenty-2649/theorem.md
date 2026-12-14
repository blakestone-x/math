# At most twenty points with eight planar distances, and a rigidity lemma for odd diameter cycles

**2649 · discrete geometry · computer-assisted in the fourteen-point extension step only.**

Let $g_2(k)$ be the maximum size of a planar set with **at most** $k$ distinct positive distances. Distances are Euclidean and all sites are distinct. Write $R_j$ for the vertices of a regular $j$-gon, and call a *label* a squared distance; using labels changes neither the number of distances nor their order.

**Theorem A.**
$$
19\ \le\ g_2(8)\ \le\ 20.
$$
The bounds also hold for the maximum with **exactly** eight distances. If a twenty-site example exists, every fourteen of its sites determine all eight distances. Its convex hull has at most fifteen vertices; its diameter graph, after removing isolates, has exactly one of these forms:

* a thirteen-cycle;
* a graph on fourteen or fifteen vertices, not a single cycle, with minimum vertex-cover size seven.

This does not assert existence in any of the remaining cases. Neither $g_2(8)=19$ nor the unrestricted Erdős–Pach rare-distance conjecture follows here.

**Theorem B.** For $m\ge 3$, suppose a set of $2m+1$ planar points has diameter graph a cycle through all the points and determines at most $m+1$ distances. It is similar to $R_{2m+1}$. Equivalently, in a larger set whose nonisolated diameter graph is this cycle, the same conclusion for its vertices assumes the distance bound only **on the cycle vertices**, counting *all* their pairwise distances, not just graph edges.

**Proposition C.** If a planar set with at most eight distances contains a fourteen-site subset with at most seven distances, then it has at most nineteen sites. Equality here forces the filled triangular-lattice hexagon of side two, up to similarity.

## Sources, context, and proof dependencies

* [Alon Amit and Claude (Anthropic), *The Largest Planar Seven-Distance Sets*, v3](https://hexagonmath.org/pdf/2610.00534v3) (AC). We use Lemma 8 (diameter graphs), Theorem 9 (Altman and Fishburn on convex polygons) and **the computer-assisted Theorem 22** (all fourteen-point sets with at most seven distances). The extension verifier here starts *after* that classification and does not replace its proof. Theorem B adapts the geometry of AC Lemma 11 for thirteen vertices; the growing sets of upper-rank chords below give a uniform argument. Our hull reduction adapts AC Lemma 10.
* [X. Wei, G. Li, Y. Cong and F. Gao, *Distance Sets with Diameter Graph Being Cycle*, Taiwanese J. Math. 18 (2014), 1981–1990](https://doi.org/10.11650/tjm.18.2014.4030), Theorems 4–5 and Conjecture 6. They prove regularity for $C_7$ with five distances in the ambient set, and $C_9$ with six; these are each one more than the respective bound in Theorem B. For $k\ge7$ their conjectural cycle has order $2k-3$ under $k$ distances; Theorem B gives order $2k-1$ under $k$ distances, **not** their conjecture.
* The lower construction is known. See [T. Ahmed and H. Snevily, *Sparse Distance Sets in the Triangular Lattice*, Electron. J. Combin. 20(4) (2013), P33](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v20i4p33/pdf/), pp. 3–4, and [L.-R. Bao and W.-H. Yu, *Constructions of Large m-Distance Sets on Triangular Lattice*](https://arxiv.org/pdf/2509.00880v1), Conjecture 2 and Construction 3.1.2. A maximum restricted to the eight smallest lattice distances is not a general planar upper bound.
* Comparison (literature check 2026-12-14, not a priority claim): AC Theorem 1 gives $g_2(7)=16$; with just the hull and cover estimates below this implies $g_2(8)\le24$, as explained in Section 1. This is a deduction from their seven-distance theorem, not an eight-distance result attributed to them. We did not locate a sharper general eight-distance bound in the sources checked. The proof below instead uses the full fourteen-site classification and a one-label extension test.

## 1. Hull and diameter reduction

A collinear set of $n$ sites has at least $n-1$ distances, seen from either end, so assume noncollinearity. Let $X$ have $n\ge20$ points with at most eight distances and let $h$ be the number of **vertices** of its convex hull. Other boundary points, if any, are not counted in $h$.

By AC Theorem 9 the strictly convex vertex set determines at least $\lfloor h/2\rfloor$ distances. Thus $h\le17$. If $h=16$ or $17$ this is equality; in the odd case equality forces $R_{17}$, and in the even case (here $h\ge8$) it forces $R_{16}$ or $R_{17}$ with one vertex removed. Use circumradius one, center zero. All eight distances are already used. In the deleted-vertex case each cyclic step still occurs, since removing one vertex destroys only two of the seventeen pairs of that step.

Choose a nonvertex site $q$. It lies in the polygon and $r=|q|<1$, even on an open hull edge, by strict convexity of the unit disk. It is not the center: a unit chord of $R_j$ requires $6\mid j$, false for 16 and 17. Each distance to the vertices occurs at most twice by circle intersection. This is impossible for seventeen vertices, and for sixteen forces each of the eight distances to occur twice.

The sum of the **distinct squared** chord lengths of $R_j$ is $j$ for odd $j$ and $j+2$ for even $j$: from any vertex the total over the other vertices is $2j$ by the zero vector sum, counting each label twice except the even antipodal label 4, counted once. For $R_{16}$ we would need
$$
36=\sum_v |q-v|^2=16(1+r^2)<32.
$$
For $R_{17}$ with vertex $v_0$ removed we would need
$$
34=\sum_v |q-v|^2=16(1+r^2)+2q\cdot v_0<34.
$$
Therefore $h\le15$.

Write $a$ for the number of diameter endpoints, and $\tau$ for the minimum size of a set meeting every diameter pair. AC Lemma 8 gives $a\le h$ (a diameter endpoint is exposed by a disk about its mate). Unless the active graph is a single cycle, it has an independent set of at least $\lceil a/2\rceil$ among these endpoints, so $\tau\le\lfloor a/2\rfloor$. If it is a single cycle, $a$ is odd and $\tau=(a+1)/2$. In particular $\tau\le8$.

For comparison alone, without Theorem B or Proposition C, deleting a minimum diameter cover from any such $X$ leaves at most seven distances. Hence AC Theorem 1 gives $n-8\le n-\tau\le16$, that is, $n\le24$; smaller $n<20$ already satisfy this.

With Proposition C, *every* fourteen-site subset of $X$ uses all eight labels. Thus **every** label graph has cover number at least $n-13$: deleting a smaller cover would leave at least fourteen sites without that label. For $n\ge21$, this forces $n=21$, $\tau=8$, $a=15$ and a single fifteen-cycle. Its vertices have at most eight distances, so Theorem B with $m=7$ forces $R_{15}$. Fourteen of those vertices have at most seven distances, impossible. For $n=20$ we have $\tau\ge7$, excluding $a\le12$ and forcing a cycle if $a=13$; the fifteen-cycle is excluded exactly as above. In every remaining case $\tau=7$.

For the lower bound take the points
$$
(i+j/2,\sqrt{3}j/2),\qquad i,j\in\mathbb Z,\quad
\max(|i|,|j|,|i+j|)\le2.
$$
The row sizes are $3,4,5,4,3$. Evaluating the form $u^2+uv+v^2$ on all nonzero differences gives precisely $1,3,4,7,9,12,13,16$ (also checked by `lower`). There is a fourteen-site seven-label subset, for example by deleting three alternating corners and any two further points. Indeed, length four joins only opposite corners (the hexagon lies in the radius-two disk, meeting its circle just at those corners), and AC Theorem 22 gives exactly seven labels on any such fourteen sites. This proves Theorem A subject to B and C.

## 2. Proof of Theorem B: upper ranks grow between opposite chord scales

Work only with the $h=2m+1$ cycle vertices; the diameter graph on them is unchanged. Scale the diameter to one. They are in strictly convex position; write them in counterclockwise order as $p_j$ with indices modulo $h$. Disjoint diameter pairs cross (AC Lemma 8): otherwise they are opposite sides of a convex quadrilateral whose diagonals have strictly larger total length. Deleting the endpoints of any diameter from the graph leaves a path alternating across that diameter line. Of the remaining $2m-1$ points, $m$ are on one side and $m-1$ on the other, so the diameter joins indices differing by $\pm m$. The two diameter neighbors of $p_j$ must therefore be $p_{j+m},p_{j+m+1}$.

### Monotonicity from both ends

A chord of step $k$, $1\le k\le m$, is $[p_j,p_{j+k}]$. From a fixed vertex its lengths strictly increase with $k$ in either cyclic direction. Indeed the bisector of the side $p_b p_{b+1}$ crosses the polygon from the midpoint to $p_{b+m+1}$, equidistant from both by the preceding description. These are the endpoints of the section since the side is supporting and the opposite vertex is extreme. The open section is interior, so the vertices $p_{b+m+2},\ldots,p_{b+2m+1}=p_b$ are strictly on the $p_b$ side of the bisector. Taking $b=j+k$ and $1\le k<m$ puts $p_j$ among them. Reverse the order for the other direction.

There are at least $m$ lengths on the cycle vertices. If exactly $m$, every side has the shortest length. If exactly $m+1$, ranking the lengths from shortest to longest, each step-$k$ chord has rank $k$ or $k+1$, since it is the $k$-th entry of a strictly increasing list of $m$ lengths.

### Geometry of small and large steps

Identify the plane with $\mathbb C$. Let $w_j=p_{j+m}-p_j$ be a unit vector and $\gamma_j$ the positive counterclockwise angle from it to $p_{j+m+1}-p_j$. The rays around each vertex respect the cyclic vertex order within an angle less than $\pi$. Since the base is a nondiameter side,
$0<\gamma_j<\pi/3$. We have
$$
w_{j+m+1}=-e^{i\gamma_j}w_j,\qquad
p_{j+1}-p_j=(e^{i\gamma_{j+m+1}}-1)w_{j+m+1}.
$$
Thus the side length is $s(\gamma_{j+m+1})$ with $s(A)=2\sin(A/2)$; its direction is $ie^{i\gamma_{j+m+1}/2}w_{j+m+1}$. Dividing consecutive side directions and using the first identity twice gives the exterior angle at $p_j$
$$
\epsilon_j=\gamma_j+\tfrac12(\gamma_{j+m}+\gamma_{j+m+1}).
$$
Both the angle and the expression lie in $(0,\pi)$, so the equality is not just modulo $2\pi$. Summing gives $\sum_j\gamma_j=\pi$. Equal sides now imply equal angles and regularity. We may therefore suppose there are $m+1$ distances, and the angles take two values $\alpha<\beta$ with counts $a,b>0$, $a+b=h$ and $a\alpha+b\beta=\pi$.

Read the cyclic word of angles in steps of $m+1$ in the index. This visits all positions since $2(m+1)\equiv1\pmod h$. Two formulas, in the notation of AC Lemma 11, apply at every position:

* A step-$(m-1)$ chord has squared length
$$
f(A,B)=1-8\sin(A/2)\sin(B/2)\cos((A+B)/2)
$$
for adjacent letters, in either order. In fact $3m\equiv m-1\pmod h$, so its vector is $w_j+w_{j+m}+w_{j+2m}$. Dividing by $w_j$ gives $1-e^{-iA}+e^{-i(A+B)}$ with $A=\gamma_{j+m}$ and $B=\gamma_{j+2m}$. These are consecutive in reverse order. The derivative $f_A=-4\sin(B/2)\cos(A+B/2)$ is strictly negative, since $A,B<\pi/3$; similarly for $f_B$.
* A step-two chord from $p_{j-1}$ to $p_{j+1}$ has squared length
$$
F(A,B,C)=s(A)^2+s(C)^2+2s(A)s(C)\cos\epsilon,\qquad
\epsilon=B+(A+C)/2,
$$
where $(A,B,C)=(\gamma_{j+m},\gamma_j,\gamma_{j+m+1})$ are three consecutive letters. This is the sum-of-two-sides formula with exterior angle $\epsilon$. It decreases strictly in $B$ since $0<\epsilon<\pi$. While $\epsilon\le\pi/2$ it increases strictly in either outer argument: for example
$$
F_C=2\cos(C/2)(s(C)+s(A)\cos\epsilon)-s(A)s(C)\sin\epsilon
\ \ge\ s(C)(2\cos(C/2)-2\sin(A/2))>0.
$$

As $j$ varies the formulas count every consecutive pair and triple with its position, including wraparound. Both $\alpha\alpha$ and $\beta\beta$ cannot occur, because together with a mixed pair they would give three penultimate-step lengths. One occurs since the word is odd and not constant. Thus one letter is isolated (never immediately repeated), the other has a repeated pair, and step $m-1$ takes exactly two lengths.

### Rank expansion and the two cases

For $1\le k\le m-1$ let $U_k$ be the set of **ordinary polygon indices** $j$ where $[p_j,p_{j+k}]$ has rank $k+1$ and write $H_k=|U_k|$. Then $H_1=b>0$ and $H_{m-1}<h$. Extending either end of an upper-rank chord strictly increases its length, so
$$
U_{k+1}\supseteq U_k\cup(U_k-1)\qquad(1\le k<m-1).
$$
All these sets are nonempty and proper by the two endpoint counts and inclusion. Translation by one generates the entire cyclic group, so even a periodically repeating word cannot make a nonempty proper set invariant. Consequently
$$
H_{m-1}\ge b+m-2.
$$

* If $\beta$ is isolated, $2b$ adjacent pairs are mixed, and the other $h-2b$ are $\alpha\alpha$, giving the **larger** penultimate length. Hence $3b\le m+3<h$. There are $b$ runs of $\alpha$ of total length $h-b>2b$; one has length at least three. The triples $\alpha\beta\alpha,\alpha\alpha\alpha,\alpha\alpha\beta$ occur and their $F$ values are strictly increasing in that order. The last comparison uses $(3\alpha+\beta)/2<\pi/2$, from the total angle sum with more than these four letters. This gives three lengths at step two, impossible.
* If $\alpha$ is isolated, the $2a$ mixed pairs give the larger penultimate length. Thus $2a\ge b+m-2$, or $3a\ge3m-1$. Isolation gives $a\le m$, hence $a=m$ and $b=m+1$. The $m$ runs of $\beta$ have lengths one except for a single run of length two. The triples $\alpha\beta\alpha,\beta\beta\alpha,\beta\alpha\beta$ occur, with
$$
F(\alpha,\beta,\alpha)<F(\beta,\beta,\alpha)<
F(\beta,\beta,\beta)<F(\beta,\alpha,\beta).
$$
The intermediate $\beta\beta\beta$ is only a comparison value; $2\beta<2\pi/(m+1)\le\pi/2$ justifies both outer-argument comparisons. Again step two has at least three lengths.

This includes $m=3$: steps two and $m-1$ are the same, the expansion has one strict increment, and the two run tests use respectively $b\le2$ or three $\beta$ runs of lengths $1,1,2$. No independence of the two chord formulas is required. In every case unequal sides are impossible, proving B.

## 3. Proof of Proposition C: allowing one unrestricted extra label

By AC Theorem 22, a fourteen-site set with at most seven distances uses exactly seven. Up to similarity the possibilities are $R_{13}$ with center, $R_{14}$, $R_{15}$ with one vertex removed, and 81 triangular-lattice pieces whose squared labels after scaling are
$$
\Pi=\{1,3,4,7,9,12,13\}.
$$
All tests permit **at most** one additional label. It can be smaller than the old minimum or greater than the old maximum. A nominal extra label that is absent or duplicates an old label costs nothing: only realized labels outside the core palette are counted. The extension points need not be on a lattice or in a polygon.

### Circular cores

Normalize the regular $j$-gon to circumradius one. The old vertices on the circle are the first $\min(14,j)$ powers of a primitive complex $j$-th root $\zeta$, including the zeroth power. Their squared chord labels are $2-t-t^{-1}$ for nonidentity $j$-th roots $t$; they persist after the one deletion for $j=15$. Include the center and label 1 for $j=13$. The center is already occupied for $j=13$ and is a possible **new** point for $j=14,15$, using the extra label 1.

For any other new point $q\ne0$, at most two old vertices on the circle can see it at the single extra distance by circle intersection. Among five fixed old vertices, some triple must see only old labels. Write $u=q,\ v=\overline q,\ z=uv$ in complex coordinates. Each chosen vertex $t$ and assigned old squared label $c$ give
$$
z-t^{-1}u-tv=c-1.
$$
The three rows are invertible: multiplying each by $t$ gives a signed, permuted Vandermonde system. Thus all three unknowns, and in particular **all** squared distances to the old points, lie in the cyclotomic field with denominators from the anchor determinant. We do not assume the original extra label was algebraic.

The verifier `circles` enumerates the $\binom53 7^3=3430$ assignments for each core modulo $p=2730001$. It checks primality by trial division and exact multiplicative orders $13,14,15$ of $2242308,28383,1284398$, respectively. Since $p\nmid j$, these elements are roots of $\Phi_j$ by the factorization of $x^j-1$ into cyclotomic factors and their exact orders. Hence substitution defines reduction from $\mathbb Z[\zeta]$ and from its localization at the inverted anchor determinants, nonzero modulo $p$ by the same Vandermonde calculation. The seven old labels and zero remain distinct. The code solves the linear system and requires $z=uv$ and at most one residue outside the old labels among *all* resulting distances to the core (including $z$ for the old center when $j=13$). Collapsing an extra label onto an old one or onto zero never rules out a true solution.

The surviving distinct pairs $(u,v)$ modulo $p$ are exactly:

| core | residue pairs |
|---|---|
| $R_{13}$ with center | the 13 root/inverse pairs and $(0,0)$ |
| $R_{14}$ | the 14 root/inverse pairs |
| $R_{15}$ minus a vertex | all 15 root/inverse pairs |

Here a residue match **does imply** the corresponding equality in characteristic zero for any genuine solution. For each listed known point the three squared distances to the anchors are old labels or zero, even for the omitted vertex; the center occurs in this table only when 1 is old. Reduction is injective on those eight values, so the assigned old labels equal the known point's three exact labels. Invertibility gives that very point, not a different lift. This argument does not discard a nonzero solution just because it reduces to a previously occupied point.

Thus the first core cannot grow; the second can add only the center; the third can add only the center and the omitted vertex. Their maxima are $14,15,16$, respectively, attained by those additions.

### Lattice cores

Here is a small independent enumeration of the required $\Pi$ pieces and all their possible one-label extensions. The prior classification is used for the list of **types**, not as a downloaded coordinate file.

**Generating the cores.** Place a realized unit pair at $(0,0),(1,0)$. For squared labels $a,b\in\Pi$ to this pair, a candidate has coordinates
$$
(X/2,\ \pm\sqrt H/2),\qquad X=1+a-b,\quad H=4a-X^2\ge0.
$$
Include a point on the line only once if $H=0$. For any two off-line sites, rationality of their squared mutual distance forces their positive $H$ values to have the same squarefree part $d$ by the cross term. Thus `boards` partitions the candidates by $d$, including all line sites and both anchors on each board. The line alone is too small (unit separation, diameter $\sqrt{13}<4$). Only $d=3$ has at least fourteen sites, a board of size 46. Write $(X,Y)$ for the point $(X/2,\sqrt3 Y/2)$, so four times the squared distance is the form $Q(X,Y)=X^2+3Y^2$ on differences.

The code joins board sites if their label is in $\Pi$. Starting with both anchors it generates all fourteen-cliques in increasing index order: branch on the least remaining index, passing only later neighbors compatible with all choices, then skip that index. Prune only if even taking every available index cannot reach fourteen; stop a branch at fourteen. The integer coordinates of the retained sites have $X\equiv Y\bmod 2$ (also checked). Normalize by six rotations by multiples of $60^\circ$, each optionally followed by reflection, translating the lexicographically least point to zero and taking the least sorted tuple. These are isometries. Conversely, every unit segment of this lattice has one of six directions, so after alignment of a unit segment these symmetries and translations suffice. This gives 81 cores, each realizing all seven labels.

**All single-point candidates.** For a new point $P$ there are two exhaustive sources:

1. If any distance to the core occurs at least three times, those three distinct sites lie on a circle centered at $P$, hence are noncollinear. Include the circumcenter of every noncollinear core triple.
2. Otherwise at most two core sites see $P$ at a label outside $\Pi$. Choose three pairwise disjoint noncollinear triples in the core. This is always possible greedily: at each selection at least eight sites remain and at most four lie on any line. One of these triples sees only $\Pi$ labels. For each triple and all $7^3$ assignments include the solution of the two linear difference equations below.

For a triple $U,V,W$ in doubled coordinates and assigned squared labels $a,b,c$, subtraction gives
$$
2(V_x-U_x)P_x+6(V_y-U_y)P_y=Q(V)-Q(U)+4(a-b),
$$
and the analogous row with $W,c$. The determinant is nonzero for a noncollinear triple. Equal assignments give the circumcenter independently of the common radius. The routine `trial` returns the rational Cramer coordinates as a primitive integer triple with positive common denominator. This construction may include spurious solutions, so remove duplicates and old points, recompute every squared distance, and retain a candidate just when at most one label outside $\Pi$ occurs. No restriction is imposed on how small such a label may be.

**Simultaneous extensions.** The search `grow` adds candidates in increasing order, carrying the union of extra squared labels from all added-to-old and added-to-added pairs, as reduced exact fractions. That union never shrinks; recurse precisely when its size is at most one. Any feasible subset is reached by its unique increasing list. The counts across the 81 fixed normalized cores, without quotienting extensions by further isometries, are

| points added | 0 | 1 | 2 | 3 | 4 | 5 | 6 |
|---|---:|---:|---:|---:|---:|---:|---:|
| rooted extensions | 81 | 520 | 982 | 860 | 410 | 78 | 0 |

The verifier would fail at the first six-point extension; any larger set would contain one. At five additions the rational coordinates all have denominator one in the doubled convention and every resulting set normalizes to the filled side-two hexagon of Section 1, checked as an equality of point sets. This proves Proposition C and completes the proof.

## Reproduction and limits

Use Python 3.10+ with assertions enabled, standard library only:

```sh
python3 -B verify.py > check.txt
cmp check.txt replay.txt
```

The computation uses integers, reduced fractions and finite-field arithmetic, with no numerical tolerances. It checks the lower example and the extension part of Proposition C. The growing-rank proof and the hull/cover arguments are analytic. No claim of formal verification, external peer review, or an unrestricted classification of nineteen-site sets is made.
