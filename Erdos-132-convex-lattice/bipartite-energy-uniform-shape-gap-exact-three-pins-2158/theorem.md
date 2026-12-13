# A uniform shape gap in planar bipartite distance energy, and the exact three-pin optimum

For sets $P,Q$ of $m,n$ distinct planar points respectively, overlap allowed, put
$$
 r_d=\#\{(p,q)\in P\times Q: |p-q|=d\},\qquad E(P,Q)=\sum_{d>0}r_d^2 .
$$
The pairs are ordered; zero distances are excluded. With $M=m(m-1)$ define
$$
 U_m(n)=n^2+2mMn-M^2,\qquad \Delta=U_m(n)-E(P,Q).
$$
We use the common-circle reduction from [2148 §1](../bipartite-distance-energy-first-correction-2148/theorem.md) and the collinear bound of [2149 §2](../bipartite-energy-collinear-defect-three-pin-equality-2149/theorem.md).

**Theorem A (uniform shape gap).** For each fixed integer $m\ge3$, there are $c_m>0$ and $n_m$ such that whenever $n\ge n_m$,
$$
           \Delta\ge c_m\sqrt n
$$
unless $m=3$ and $P$ is equilateral. This is uniform even over pin configurations varying with $n$, including arbitrarily small perturbations of the exceptional shape. For any **fixed** noncollinear $P$ other than an equilateral triple one has the stronger $\min_{|Q|=n}\Delta=\Theta_P(n)$. No sharp exponent in the uniform gap is asserted.

**Theorem B (exact three-pin maximum).** For all sufficiently large integers $n$, with $j=n\bmod36$,
$$
 \max_{|P|=3,\ |Q|=n} E(P,Q)=n^2+36n-36-D_j ,
$$
where the entries in each row run from left to right:

| Residues | $D_j$ |
|---|---|
| 0–11 | 90, 100, 100, 90, 94, 76, 54, 70, 82, 90, 82, 70 |
| 12–23 | 54, 76, 94, 90, 100, 100, 90, 100, 100, 90, 86, 74 |
| 24–35 | 54, 70, 82, 90, 82, 70, 54, 74, 86, 90, 100, 100 |

All maximizers have equilateral pins. Section 5 gives an exact finite rule describing the maximizing target sets, including the possible overlaps. The onset here, as in 2148, is not numerically evaluated. There is no assertion that these optima apply to a single set counted on unordered pairs.

## 1. The common ordered list

For the low-defect analysis take $\Delta<n$. Then $E\ge n^2$ for large $n$. By 2148 §1 there is $T>0$ with all targets on the union of the $m$ circles of radius $T$ centered at the pins: a single target off the union would cost at least $n$. Moreover $r_T=n+M$, since the bound in 2148 (3) loses at least $2n-1$ if its excess is at most $M-1$. This equality requires every pair of circles to have two intersections, all of them selected, and no triple intersection. Indeed each point on $b$ circles contributes $b-1\le\binom b2$ to the excess.

For $d>0$ other than $T$, each ordered profile $(i,j)$, $i\ne j$, consists of targets on the circle at pin $i$ at distance $d$ from pin $j$. Each profile has at most two slots. These profiles count every $d$-incidence at least once. Thus $r_d\le2M$, with equality only when all slots are present without duplicated incidences. Write $z=|P\cap Q|$. From $\sum_{d>0,d\ne T}r_d=(m-1)n-M-z$ we obtain
$$
           \Delta=2Mz+\sum_{d>0,d\ne T}r_d(2M-r_d).                \tag{1}
$$
The positive bins other than $T$ with $r_d<2M$ therefore carry at most $\Delta$ incidences in total.

Let $F$ be the increasing list of the values
$$
                    w=(d^2-T^2)/(2T)
$$
from the positive bins $d\ne T$ of size $2M$, called full. Write $N=|F|$, $K=1+\Delta$. When $\Delta=o(n)$ we have
$$
              2MN=(m-1)n-M-z+O(\Delta),\qquad N\asymp_m n.
$$
On the circle at a fixed pin $i$, use angular coordinates modulo $2\pi$. For a second pin $j$ at distance $a>0$, let $S_a$ be the set of directions of the two slots for each $w\in F$, so $|S_a|=2N$. We use the subscript to denote this directed side, even if another side has equal length. Measured relative to the ray toward $j$, the directions are the two signs of
$$
            x_a(w)=\arccos\left(\frac{a}{2T}-\frac{w}{a}\right)
               \in(0,\pi).                                       \tag{2}
$$
This is increasing in $w$, and the extreme values $0,\pi$ are excluded by the two-slot condition. Of all selected points on this circle at most $\Delta+3$ are omitted: at most $\Delta$ at positive nonfull distances other than $T$ from $j$, at most two at distance $T$ from $j$, and at most one at zero. In particular for any two directions from $i$ the two angular sets differ by $O(K)$ elements in **absolute** angular coordinates, uniformly in the geometry.

## 2. Reflections and moments

Let sides $a,b$ meet at angle $\theta\in(0,\pi)$ at $i$. Each angular set is invariant under reflection about its own side line. Consequently each set differs by $O(K)$ elements from its rotation by $2\theta$, and also by its negative or any bounded multiple: compose the two reflections and use the symmetric difference bound of §1.

Let $Z_j$ be the average of $e^{\mathrm i j x}$ over either angular set, referenced to its own side line. For $j=1,2$ we have
$$
           |1-e^{2\mathrm i j\theta}|\,|Z_j|=O(K/N).
$$
The cosine of the relative angle has variance $1/2+\Re Z_2/2-(\Re Z_1)^2$. Since $|\sin2\theta|\le2\sin\theta$ and $|Z_1|\le1$, the deviation from $1/2$, times $|\sin2\theta|$, is $O(K/N)$. By (2), the variance of the common uniform list $F$ equals $a^2$ times that cosine variance, and likewise using $b$. Hence
$$
           |a^2-b^2|\,|\sin 2\theta|\le O((a^2+b^2)K/N).          \tag{3}
$$
The estimate needs no upper bound on $T$ and contains no inverse power of a shrinking side length.

In a fixed nonequilateral nondegenerate triangle, some nonright angle has unequal adjacent sides (otherwise the two nonright angles force all sides equal). Thus (3) excludes any sequence with $\Delta=o(n)$ in that fixed shape. Any noncollinear pin set with $m\ge4$ contains such a triangle: if one triangle is equilateral, a fourth pin cannot be equilateral with each of its sides. More explicitly, normalize a longest pair to distance one. If every off-line pin makes an equilateral triangle with this pair, there is only one such pin, since the two possible apices are $\sqrt3$ apart. Another pin lies strictly inside the longest segment and with one end and the apex makes a nonequilateral triangle. This proves the fixed-shape lower bound by contradiction. The matching order upper follows by putting $n$ targets on one circle about a pin, giving $E\ge n^2$.

## 3. A small shift in two ordered coordinates

Suppose the uniform assertion fails. Pass to a sequence with $K=o(\sqrt n)$, discarding collinear cases by the uniform $\Omega_m(n/\log n)$ bound of 2149. Choose a nonequilateral nondegenerate pin triangle as above, rescaling its longest side to one; all lengths including $T$ and the list $F$ are measured in this scale. Write its side lengths as $1\ge b\ge c>0$, and let $B$ be the angle opposite $b$.

We claim there is a vertex with unequal adjacent sides and a shift $0<\delta=O(K/N)$ such that each of its two angular sets differs by $O(K)$ entries from its translate by $\delta$.

* If $c\le .9$, use $B$, with adjacent sides $1,c$. Since $0<B<\pi/2$, the distance of $4B$ from $2\pi\mathbb Z$ is positive and at most $\pi|\sin2B|=O(K/N)$ by (3). Take this distance as $\delta$. This also covers sequences approaching a right angle.
* If $c>.9$, then $\cos B=(1+c^2-b^2)/(2c)$ lies between $c/2$ and $1/(2c)$. Thus $|\sin 2B|$ is bounded below and (3) gives $1-c^2=O(K/N)$. All angles are $\pi/3+O(K/N)$ by the cosine rule and the bounded derivative of arccosine near $1/2$. Choose an angle $\theta\ne\pi/3$ with unequal adjacent sides. For scalene triangles take the largest angle; in a nonequilateral isosceles triangle either base angle works. Take $\delta=|6\theta-2\pi|$.

These are signed multiples of the rotations in §2. Reuse $a,b$ for the two unequal adjacent lengths at the chosen vertex. All constants below are independent of the possible coalescence of pins.

For either angular set $S$, every half-open arc of length $\delta$ contains at most
$$
           |S|\delta/(2\pi)+O(K)=O(K)                            \tag{4}
$$
directions. Indeed connect each member to its translate by $\delta$ if present. There are $O(K)$ paths, counting isolated sites, since each has one missing successor. A path of $l$ points contributes at most $1+l\delta/(2\pi)$ hits: lift its arithmetic progression of step $\delta$ to the real line and count translates of the half-open arc that meet it, each containing at most one term. A cycle of $l$ points contributes exactly $l\delta/(2\pi)$ hits because it is a regular $l$-gon and $l\delta$ is a multiple of $2\pi$.

On the ordered indices $1,\ldots,N$ of $F$, let $f$ send $i$ to the index with $x_a$-coordinate increased by exactly $\delta$ when this exists, leaving it undefined otherwise. Define $g$ the same way with $x_b$. Each partial map is strictly increasing and undefined at only $O(K)$ indices: the only extra loss on passing from the full circle to the positive semicircle comes from a terminal arc of length $\delta$, controlled by (4). Each defined shift of indices is positive and $O(K)$, again by (4). Moreover there are only $O(K)$ adjacent pairs where either map is undefined on the pair or its index shift changes. Indeed each missing input spoils at most two pairs; across adjacent defined inputs a change requires at least one missing output strictly between the two images, and these skipped outputs are disjoint.

On the $x_a$ interval spanned by the list, $x_b=H(x_a)$ with
$$
 H(x)=\arccos(A+B'\cos x),\qquad
 A=(b^2-a^2)/(2Tb),\quad B'=a/b>0 .
$$
This is smooth and increasing into $(0,\pi)$ throughout that interval. Its second derivative has the sign of
$$
        (1-A^2-(B')^2)\cos x-AB'(1+\cos^2 x).
$$
Indeed the positive factor is $B'/\sin^3 H(x)$. Since $a\ne b$, this polynomial is not identically zero and there are at most two zeros. Mark also the adjacent index pairs whose closed $x_a$ intervals meet these zeros, at most four pairs.

Take an integer $L=O(K)$ bounding both shifts. Discard starting indices $i$ whose next $2L$ steps would run off the list, or whose interval $[i,i+2L]$ meets a marked adjacent pair or a bad pair for either shift. Only $O(K^2)=o(N)$ indices are discarded. At any surviving $i$, both shifts are defined and constant in this neighborhood. In particular $g(f(i))=f(g(i))$. With $x=x_a(w_i)$ and $y=x_a(w_{g(i)})>x$ this gives
$$
                 H(y)-H(x)=\delta=H(y+\delta)-H(x+\delta).
$$
But $H'$ is strictly monotone from $x$ through $y+\delta$, contradicting equality of the two translated integrals of $H'$. This proves Theorem A.

## 4. Three equilateral pins: independent orbit budgets

We now prove Theorem B. Bounded defect at every sufficiently large $n$ is possible for equilateral pins by 2149 §4, or directly by the construction below. Thus by Theorem A, all maximizers for sufficiently large $n$ are equilateral and §1 applies. Normalize the side to one. Then $T>1/2$, $T\ne1/\sqrt3$ by the intersection and no-triple rules. We **allow** $T=1$ until its separate cost is computed.

Here $M=6$. On the circle of each pin orient local axes so the rays to the other pins are at $0^\circ$ and $60^\circ$, using reflections if necessary. A target at angle $\phi$ has squared distances to those pins
$$
         f(\phi),\ f(\phi-60^\circ),\qquad
         f(x)=T^2+1-2T\cos x .
$$
In this section angles are in degrees. We identify labels modulo $360$ and sign, so labels coincide exactly when their $f$ values coincide. Orbits have the form $\{\pm\theta+60j:j=0,\ldots,5\}$ with $0\le\theta\le30$. Both labels of each target belong to a single orbit; different orbits have disjoint labels. Every selected target already contributes at least one distance $T$, and all the $T$ incidences are counted separately.

A slot is one angular choice at one pin. Except for the six intersections (necessarily selected), every slot gives a different actual target since a coincidence would supply another $T$ contact. Keep a graph with vertices the labels, edges the two labels of a slot, and capacities counting identical edges across all pins. Occupying $x$ ordinary slots on an edge adds $x$ to both endpoint loads, or $2x$ at a loop. The cost of a positive non-$T$ bin of load $v$ is $v(12-v)$ by (1). Each zero contact instead costs 12.

First consider orbits not containing the label for $T^2$.

* **C.** For $0<\theta<30$, label the six vertices by the representatives $\theta+60j$ modulo sign. The two signed angles for each vertex give one edge to each adjacent vertex. Hence a six-cycle with capacity six on each edge, totaling 36 slots.
* **Z.** At $\theta=0$ the vertices $0,60,120,180$ form a path with three edges of capacity six. This case is ordinary only when $T\ne1$.
* **H.** At $\theta=30$ the vertices $30,90,150$ form a path of two edges of capacity six with a loop of capacity three at each endpoint. Indeed the angles $30,210$ give equal-label pairs, and the four other angles give the two adjacent pairs twice each per pin.

The angle for $T^2$ is $\alpha=\arccos(1/(2T))\in(0,90)$, excluding $30$. The twelve slots incident to this vertex are the six mandatory intersections seen twice each. Delete that vertex and its incident slots, retaining these six actual targets. Each contributes one remaining contact, to the third pin. Its two slot representations give the same remaining label, so the six slots on each side of the deleted vertex give three actual contacts at that neighbor.

* **P.** If $T\ne1$, then $\alpha\ne60$, so the deletion is from a six-cycle. It leaves a path on five vertices, initial loads $(3,0,0,0,3)$, with four edges of capacity six.
* **J.** If $T=1$, delete the vertex $60$ of Z. The three targets giving label zero are the pins themselves: all are mandatory intersections. There are exactly three zero contacts, of total cost 36. The remaining vertices $120,180$ have initial loads $(3,0)$, one edge of capacity six. There is no separate Z orbit.

All capacities in the remaining graphs can be chosen independently: the only repeated targets were the deleted slots, replaced once by their actual intersections. Conversely every configuration under the reduction yields these choices. The generic C orbits are available in arbitrary finite number, by choosing different $\theta$ outside the exceptional orbit. Complete C orbits cost zero.

## 5. Optimization and all maximizers

For each graph $G$ let $G(k)$ denote the smallest cost obtained by selecting exactly $k$ of its available slots, starting at the stated initial loads. Include the extra 36 in J. Do not include the six mandatory targets in $k$. Compute by ranging each edge count from zero through its capacity and summing the vertex costs. The [standard-library checker](verify.py) uses integers only; run `python3 -IB verify.py` and compare with [replay.txt](replay.txt). There are respectively 117649, 343, 784, 2401, 7 count vectors for C, Z, H, P, J.

For $1\le i,j\le35$ the checker verifies
$$
                C((i+j)\bmod36)<C(i)+C(j).
$$
Thus no minimizing set has two partially selected ordinary C orbits: replace both by an optimal choice of their residue and, if needed, a complete orbit to keep exactly the same number of targets. Take the remaining optional C cost on $0,\ldots,35$, allowing $k=0$.

Combine cost arrays by minimum addition modulo 36:
$$
 (A*B)(r)=\min_{i+j\equiv r\pmod{36}}(A(i)+B(j)).
$$
With $L$ supported only at 6, $L(6)=0$ for the mandatory count, the arrays in the ordinary and overlapping cases respectively are
$$
            L*H*P*Z*C,\qquad L*H*J*C .
$$
The first is the displayed table of Theorem B; the second is strictly larger at every residue, as checked in the replay. In each case the convolution is an actual optimum once $n\ge101$ **within this orbit model**: every choice totals at most $6+18+24+18+35=101$ targets before padding, and any nonnegative remaining multiple of 36 is filled by complete ordinary C orbits. In particular, fixing $T=2$ in the first case gives defect at most 100 for all $n\ge101$ without using the common-circle reduction. For the unrestricted upper bound we also require $n$ sufficiently large for Theorem A and §1.

Equivalently, for every sufficiently large $n$ all maximizers, up to similarities, are obtained as follows. Use equilateral pins of side one and any $T>1/2$ other than $1/\sqrt3$ or 1. Select all six intersections. Choose counts in H, P, Z and at most one ordinary partial C orbit whose total plus six is congruent to $n$ modulo 36, and whose actual summed cost equals $D_{n\bmod36}$. Within each edge capacity choose any slots realizing those counts. Fill to $n$ with complete ordinary C orbits. The graph reduction proves necessity and sufficiency, and in particular no maximizing target set overlaps the pins. $\square$
