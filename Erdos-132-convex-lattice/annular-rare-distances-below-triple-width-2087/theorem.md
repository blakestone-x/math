# From three close labels to two and one: a quotient argument on annuli

Let $S$ be a set of $n\ge5$ planar points of minimum separation one. A realized length is **rare** if at most $n$ unordered pairs are at that distance. Write $D$ for the diameter. Suppose that all positive radii about some $O$, possibly a site, lie in $[r,r+W]$ with
$$
            0\le W<3,\qquad b=\sqrt{1-W^2/9},\qquad
                         r\ge 5\,000\,000/b^2.                    \tag{1}
$$

**Local theorem.** Suppose every realized length strictly below $D$ is nonrare. Then the following three restrictions hold, for closed intervals throughout:

1. In $I_3=[120/b,.09rb]$, every bin of width $.70b$ contains at most two distinct realized lengths below $D$.
2. In $I_2=[300/b,.006rb]$, every bin of width $.065b$ contains at most one distinct realized length below $D$.
3. In $I_1=[2000/b,.001rb]$, no length at most $.9D$ is realized.

Here a bin means an arbitrary real interval; count only lengths also in the specified $I_j$. Equivalently these are successive obstructions under the sole-rarity hypothesis. The diameter is always rare: a diameter pair uniquely realizes opposite extreme projections along its own direction and therefore on an open interval of directions. Over a half-turn the unordered extreme pair of a convex polygon changes at most once for each edge normal modulo $\pi$, giving at most as many pairs as hull vertices. The collinear case is immediate.

These are local implications. In particular realizing **any** length in $I_1$ at most $.9D$ guarantees two distinct rare distances. A population consequence is given separately below. The argument extends the bisector mechanism of [2085](../annular-rare-distances-below-double-width-2085/theorem.md) but does not use that theorem. The new issue is that a pair of very close labels might both be nonrare.

## 1. The broad window

Orient each pair with length in $I_3$ counterclockwise along the minor arc about $O$. Such a pair excludes the center, coincident rays and opposite rays, since its length $H$ satisfies $W<H<r$. All angles are in radians. At a pin of radius $x$, the outward radial component of the vector to a target of radius $y$ is
$$
           P=\frac{y^2-x^2-H^2}{2x}
            =y-x-\frac{H^2-(y-x)^2}{2x}.
$$
Thus $|P|/H\le W/H+H/(2r)\le .07b$. Choose either the forward or the backward side and look at all targets on that side with lengths in a bin of width $.70b$ inside the broad window. Their radial span is at most
$$
         W(1+W/(2r))+.09\cdot .70 b^2 < W+.064b^2 \le 3 .
$$
Their tangential coordinates, up to common sign, are $\sqrt{H^2-P^2}$. On the convex cone $|P|\le.07bH$, $H>0$, the absolute partial derivatives with respect to $H,P$ are at most $1.003,.071b$. Hence their span is below $.92 b$. Four targets would need radial span at least $3\sqrt{1-.92^2b^2}$ by unit separation. But
$$
            3\sqrt{1-.92^2b^2}-W\ge 1.5(1-.92^2)b^2>.064b^2 .
$$
Consequently there are at most three such targets on each side. Three different labels in the bin cannot all be nonrare, on summing outdegrees. This proves restriction 1.

## 2. A graph for each thinner window

For $k=2$ and then $k=1$ suppose the bound for $I_{k+1}$ proved but that for $I_k$ false. Fix $k$ distinct realized lengths below $D$ in $I_k$ (at most $.9D$ if $k=1$), of total spread at most $\delta b$, and call their directed edges arrows. Use the parameters of the corresponding row:
$$
\begin{array}{c|ccccc}
k&\delta&\Delta& p & q & c\\\hline
2&.065&.70&250&.075&.32\\
1&0&.065&1200&.0058&.032
\end{array}
$$
Here $\Delta b$ is the preceding bin width, $[p/(rb),qb]$ is an angular sector to be used below, and $cb$ is a one-target comparison bound. We have $2c<\Delta$ and $\delta+c<\Delta$. If $k+1$ distinct lengths below $D$ in $I_{k+1}$ are found with spread $\le\Delta b$, this is a contradiction.

Every arrow advances by an angle $\omega$ satisfying
$$
                    .999H/r<\omega<1.01H/r,                    \tag{2}
$$
where $H$ is its length: use $\sqrt{H^2-W^2}\le (r+W)\omega$ and $\omega\le 2\arcsin(H/(2r))$. An arrow deviates from the forward tangent at **either end** by at most $\tau b$, where $\tau=.014$ for $k=2$ and $.0021$ for $k=1$, by the projection formula and $\arcsin v\le v/\sqrt{1-v^2}$.

Call two different points **siblings** if they have a common predecessor or a common successor. The following bounds hold for siblings $Y,Z$:
$$
 \begin{array}{c|cc}
 k& |YZ|\text{ upper bound}&
              \text{absolute tangential component at }Y\text{ upper bound}\\\hline
 2&3.01&.13b\\
 1&3.01&.011b
 \end{array}                                                     \tag{3}
$$
Indeed, in the frame at the common neighbor, their radial span is at most three by §1. There the tangential difference for $k=2$ is at most
$1.001\cdot .065 b +.014\cdot 3 b$
by the same derivative bound on the smaller cone $|P|\le.013bH$. For $k=1$ it is at most $.0021\cdot3b$ on the cone $|P|\le.002bH$. This proves the length bound. Transport the tangent by at most $.00606b$ or $.00101b$ respectively by (2), costing at most that angle times $3.01$. This gives (3). In particular the line of two siblings is within $.14$ radians of the radial line, since their distance is at least one.

### Comparison

For siblings $Y,Z$, either of these two conditions on a positive-radius site $V$ suffices:
* $V$ is joined to $Y$ by an arrow, in either direction;
* $V$ is at absolute minor polar angle in $[p/(rb),qb]$ from $Y$.

In both cases $|VY|,|VZ|\in I_{k+1}$ and
$$
                       \big|\,|VY|-|VZ|\,\big|<cb .             \tag{4}
$$
These are metric assertions only; the strict diameter check will be supplied separately. For the sector condition, write $H=|VY|$. Then
$$
 2r\sin(p/(2rb))\le H\le W+(r+W)qb .
$$
In either condition the following bounds hold:
$$
\begin{array}{c|ccc}
 k& H\text{ lower bound}& H\text{ upper bound}&
 \text{angle of }YV\text{ to a tangent at }Y\text{ upper bound}\\\hline
 2&249/b&.076rb&.051 b\\
 1&1199/b&.0059rb&.0056 b
\end{array}
$$
The length bounds follow by $\sin t\ge t-t^3/6$ and (1); for angles use $W/H+H/(2r)$ as before. Allowing $3.01$ on either side leaves room in $I_{k+1}$. For (4), take the absolute projection of $YZ$ on $YV$ and add $|YZ|^2/(2H)$, an upper bound on the absolute length difference by expanding the square and using the projection lower bound on $|VZ|$. The result, divided by $b$, is at most
$$
  .13+3.01\cdot .051+\frac{3.01^2}{2\cdot249}<.32
  \quad\text{or}\quad
  .011+3.01\cdot .0056+\frac{3.01^2}{2\cdot1199}<.032 ,
$$
respectively.

## 3. The quotient and its capacities

Each chosen length has a margin of more than $3.01$ below $D$. At $k=1$ this holds by the assumed failure of restriction 3 (the one length is at most $.9D$). At $k=2$, since there are more than $2n$ arrows and §1 bounds each side degree by three, there must be two successive arrows: otherwise the sum of undirected degrees is at most $3n$. The two vectors differ in direction by at most $.028b$, so their sum has length greater than $1.9$ times the smaller, proving the margin as the chosen labels are at least $300/b$ and differ by at most $.065b$.

If $Y,Z$ are siblings then they have **identical predecessor and successor sets**. In fact take any arrow incident with $Y$ and call its other endpoint $V$. Now $|VZ|$ is strictly below $D$ by the margin and (3). By (4), it must be one of the chosen lengths, or we have $k+1$ distinct forbidden lengths since $\delta+c<\Delta$. Its directed role is the same: viewed at $V$, the tangential component toward $Y$ has absolute value exceeding $3.01$, so moving the target by at most that distance cannot change the sign. Interchange $Y,Z$ for the reverse inclusion.

On the nonisolated sites take the equivalence relation of equality of the two neighbor sets. Two different members of one class are siblings (at least one set is nonempty), and conversely by the preceding paragraph. Each class has at most three members by §1. The directed graph of the classes therefore consists of paths and cycles, with each step a complete bipartite graph directed from one class to the next:

* No arrow joins members of the same class, as otherwise equality of neighbor sets would give a loop.
* Two successors of one site are siblings, and likewise for predecessors. As every member of a class has exactly the same neighbor sets, this gives at most one successor class and at most one predecessor class.
* Equality of the sets at the other end of a step gives all arrows between the two classes.

## 4. The obstruction after a large class

Call a class **large** when it has more than $k$ members. Consider a large class $T$ with a predecessor class. Fix any $Y\in T$ and a predecessor $X$; by completeness $X$ sends arrows to all members of $T$.

Every positive site $V$ at forward angle from $Y$ in $[p/(rb),qb]$ sees all members of $T$ at lengths in $I_{k+1}$ below $D$ with total spread $<\Delta b$. Indeed (4) compares their lengths with $|VY|$, and $2c<\Delta$. The diameter check follows by projection: the vector $XY$ differs from $YV$ by less than $.07$ radians using the two tangent estimates, so
$$
                 D\ge |XV|>|YV|+.9|XY|>|YV|+3.01.
$$
Thus there are at most $k$ different lengths to $T$. Consequently all such $V$ lie on the union of at most three lines, namely the perpendicular bisectors of the pairs of $T$. For $k=1$ even one fixed pair suffices: its bisector contains all those sites and also $X$.

### How far a path can advance

Each line meets the closed annulus in at most two segments of length at most
$$
              2\sqrt{(r+W)^2-r^2}<4.90\sqrt r.                 \tag{5}
$$
Indeed the bound follows by taking the outer chord when the line misses the inner open disk and by subtracting the inner half-chord on each side otherwise.

Follow the class path from $T$, choosing arbitrary representatives after $Y$. For a cycle repeat as needed, counting unwrapped angular advance from $Y$. Every step advances by (2); the first step is already above $p/(rb)$.

* For $k=2$, the path cannot reach $.068b$. Otherwise take the first points reaching each of
$$
              .002b,\ .013b,\ .024b,\ .035b,\ .046b,\ .057b,\ .068b.
$$
Each overshoot is at most $.00606b$, so all seven are inside the sector and have pairwise separations in angle above $.0049b$. Their distances exceed $2r\sin(.00245b)>4.90\sqrt r$ by (1). This is impossible in at most six segments as in (5).
* For $k=1$, put $H$ equal to the chosen length, let $s$ be the advance from $X$ to $Y$, and put $u=1.01H/r$. The path cannot reach $.0057b$. Otherwise take the first points reaching $.0023b-s$ and $.0046b-s+u$. Both levels are above $p/(rb)$, and even the second crossing is at most
$$
            .0046b-s+2u < .0046b+1.021H/r\le .005621 b .
$$
Both points lie on the same bisector as $X$, and the three are separated pairwise in angle by at least $.0023b$. Their distances exceed $4.90\sqrt r$ since $2r\sin(.00115b)>4.90\sqrt r$. This contradicts (5).

No cycle can therefore contain such a class $T$, since its repeated traversal would eventually exceed the relevant limit. On a path, **all** members of every later class lie in the tested sector of every $Y\in T$, by the arbitrary choice of representatives.

### Two large classes cannot follow one another

Suppose $T'$ is a large class later on that path. The entire array of distances between $T,T'$ consists of at most $k$ distinct lengths. Indeed each lies in $I_{k+1}$ below $D$ as just proved. The difference between any two entries in a fixed column or fixed row is below $cb$ by (4): (4) uses only the magnitude of the angle, so applies in both directions. Thus the array has spread below $2cb<\Delta b$.

Order both classes by increasing radius. The order is strict: each sibling displacement has angle less than $.14$ to a radial line by (3), so cannot have equal endpoint radii by the radial component formula and $r$ large. Moreover every displacement in the increasing order makes angle below $.14$ with the outward ray at its initial site. Indeed a negative radial component would give a radial decrease, since its magnitude exceeds $.9$ times the displacement length and the quadratic correction is at most $3.01^2/(2r)$. Hence any increasing displacement in $T$ has positive dot product with any increasing displacement in $T'$, using the sector width at most $.075$.

For two rows $P,Q$ in increasing order, the differences $|PV|^2-|QV|^2$ thus increase strictly over the columns $V$, by expansion. This is impossible for a constant array with two or more columns ($k=1$). With $k=2$ and three columns, the array must take two values and every row comparison must give all three possible signed differences of squared values, in order negative, zero, positive. In the first column the entries must increase strictly down the three rows, again impossible.

### An initial large class

A step between two large classes is equally impossible when the earlier one lacks a predecessor. Indeed this step is complete and uses at most the $k$ chosen lengths; both classes have the same sibling estimates and the interclass angles are at most $.00606b$. The very same array proof applies.

## 5. The directed count

If a component has successive class sizes $m_i$, the difference of its number of arrows and $k$ times its number of vertices is
$$
                      \sum_i m_i(m_{i+1}-k)
$$
using cyclic subscripts on a cycle and appending a zero on a path. A positive term requires a large target with a predecessor. A cycle has none, and a path has at most one by §4. For $k=2$ this positive term is at most two, paid for by the terminal term at most $-2$. For $k=1$ it is at most one if the large target has size two, paid for by the terminal term at most $-1$. If its size is three, its three members are on one circle about the predecessor, hence noncollinear, and can have no common successor: any other center at the prescribed distance from all three would coincide with the predecessor. The triple itself is therefore terminal and its cost of three pays the positive term of two.

Summing gives at most $kn$ arrows, contradicting the $k$ nonrare labels. This proves the two inductive restrictions and the local theorem. $\square$

## 6. A population corollary

**Corollary.** If the positive radii have width at most $0\le W<3$ and
$$
                    n\ge \frac{200\,000\,000}{1-W^2/9},
$$
there are two distinct rare lengths. This concerns a restricted family of [Erdős #132](https://www.erdosproblems.com/132); it does not settle arbitrary planar sets.

Take $r$ equal to the least positive radius and $R=r+W$. Split the positive sites into four radial bands of width at most $3/4$, assigning endpoints once. Some band contains at least $(n-1)/4$ sites. Ray separations there are at least $.66/R$, since for minor angle $\theta$ the squared distance is at most $(3/4)^2+R^2\theta^2$. Thus
$$
                 R\ge\frac{.66(n-1)}{8\pi}>\frac{5\,000\,003}{b^2} ,
$$
giving (1). By averaging, a window of angular width $.00094b$ contains at least $.00094b(n-1)/(8\pi)>7000/b$ sites in that band. Each pair therein has length at most $3+.00094b(r+3)<.001br$.

Select the first, a middle and the last in this angular order. Each of the two successive steps spans at least $3400/b$ gaps, so has length at least $2r\sin(3400\cdot.66/(2bR))>2000/b$. They are therefore in $I_1$ and the vectors differ in direction by at most $.0042b$. The sum has length greater than $1.9$ times the shorter step; thus the shorter step is below $.9D$. The last obstruction of the local theorem gives the result. $\square$

**Numerical checks.** The accompanying scalar checker `verify.py` uses rational inequalities with $1/(rb^2)\le1/5\,000\,000$, $\pi<22/7$, $\sin x\ge x-x^3/6$, $\cos x\ge1-x^2/2$ for small nonnegative angles, and the stated arcsine bound. Run `python3 -IB verify.py` with assertions enabled; compare against `replay.txt`. This is not a search over configurations.
