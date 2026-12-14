# Repeated translations live on a small induced distance set

Let $P$ be a set of $n\ge2$ distinct points in the Euclidean plane,
$\Lambda$ its set of distinct **positive squared** distances and
$$
 d=|\Lambda|,\qquad s=\dim_{\mathbb Q}\langle\Lambda\rangle_{\mathbb Q},
 \qquad r=d-s .
$$
No zero-sum condition is imposed on the $r$-dimensional space
of rational relations. Write $\mu(t)$ for the number of unordered
pairs with label $t$. For $u\ne0$ put
$$
 X_u=\{x\in P:x+u\in P\},\qquad R(u)=|X_u|.
$$
A displacement repeats if $R(u)\ge2$. Its incident sites are
called **active**; let $A$ be the set of all such sites, $a=|A|$.
This terminology concerns translations, not the diameter graph.
We allow four collinear sites and three-term progressions.
Write $\Lambda(Y)$ for the positive squared distances on $Y$.

**2973. Theorem.** There is a set $T\subseteq\Lambda$, of size at
most $4r$, containing **all** of $\Lambda(A)$, even the labels of
pairs not themselves translated. Moreover each $x\in A$ sees labels
outside $T$ only at inactive sites on at most two lines; at most two
such neighbors have any one fixed label.

In more detail, the following estimates hold:
$$
 \begin{aligned}
 S&=\{|u|^2:R(u)\ge2\},& |S|&\le2r,\\
 N(t)&=\bigcup_{|u|^2=t}\Lambda(X_u),& |N(t)|&\le r,\\
 H&=\{\text{larger diagonal label of a translation parallelogram}\},
      & |H|&\le r .
 \end{aligned}                                                    \tag{1}
$$
Take the common label when diagonal lengths tie. In fact for every
nonempty $U\subseteq\Lambda$,
$$
                  \left|\bigcup_{t\in U}N(t)\right|
                    \le r+|U|-1.                                  \tag{2}
$$
Thus the active sites number $O(r\log(2+r))$, with no dependence on
$n$. The ordered translation excess
$$
             E=\sum_{u\ne0}R(u)(R(u)-1)
$$
is $O(r^3\log^3(2+r))$. Only the finitely many realized differences
contribute. Section 4 gives finite estimates, examples and a
necessary test for a counterexample to [Erdős–Pach #132][ep].
There is **no** new unconditional cutoff or claim about arbitrary
rotations.

## 1. The side graph and a maximum principle

Take $p,p+u,p+v,p+u+v$ in $P$, $u,v\ne0$. We call this list a
translation parallelogram, allowing coincidences. A coincidence
means $u=\pm v$ and gives a three-site arithmetic progression.
Conversely, distinct starts of a repeated displacement always give
such a list. Its side labels $t=|u|^2,\lambda=|v|^2$ and its
diagonal labels $h\ge l$ (the two numbers $|u\pm v|^2$) satisfy
$$
 h\ge t+\lambda>\max(t,\lambda),\qquad
 D=e_t+e_\lambda-\tfrac12(e_h+e_l)\in\mathcal R,\qquad
 \mathcal R=\{b\in\mathbb Q^\Lambda:\sum_j b_j j=0\},               \tag{3}
$$
where $e_j$ is the label unit vector, $e_0=0$. The formula includes
$l=0$. Every positive internal label occurs with nonzero coefficient
in $D$: a smaller diagonal coinciding with a side cancels only half
a unit, and $h$ cannot be a side. Choosing a row for each distinct
$h$ gives independent rows by the largest nonzero label, so
$|H|\le r$.

On $\Lambda$ make the undirected graph of all side pairs
$\{t,\lambda\}$, including loops. Its incident vertices are $S$ and
its neighbors of $t$ are exactly $N(t)$. Choose one witness (3)
for each edge as needed.

We will use that if a finite nonnegative matrix $Q$ has row sums
at most one, and from every row there is a path of positive
transitions to a row of sum less than one, $I-Q$ is invertible
with nonnegative inverse. Indeed, a nonzero null vector would
propagate its maximum absolute value along such a path until the
strict loss. The same argument propagates a negative minimum
if $(I-Q)x\ge0$ but $x$ has a negative entry.

Take an inclusion-minimal family of edges covering $S$. Each has
an endpoint private to that edge in the family. Restrict its
witness rows to one private column per edge, in matching order.
Divide a loop row by two. The result is $I-Q$ of the indicated
type: the diagonal-label terms give the nonnegative entries of
$Q$ before subtraction, and following the $h$ term either exits
the chosen columns (strict loss) or strictly increases the label.
Thus the family has at most $r$ edges, proving $|S|\le2r$.

For (2), let $J=\bigcup_{t\in U}N(t)$, and suppose $J\ne\varnothing$.
For every $\lambda\in J$ choose a row (3) with $t=t_\lambda\in U$.
Replace each positive term $e_{t_\lambda}$ by $e_{t_0}$ for one fixed
$t_0\in U$, leaving $e_\lambda$ alone even in a loop. The change
has rank at most $|U|-1$. Restricted to columns $J$, the altered
matrix is $I-Q$ as above, plus $\mathbf 1 e_{t_0}^{\mathsf T}$ if
$t_0\in J$. Here $Q$ uses half-weights for both diagonal labels,
and the strictly increasing escape still uses $h$. The update
preserves invertibility: a null vector would obey
$x=-x_{t_0}(I-Q)^{-1}\mathbf1$, which at $t_0$ forces $x_{t_0}=0$.
Thus the original rows have rank at least $|J|-|U|+1$, as claimed.
This also treats the fixed-label bound $|N(t)|\le r$ when $t$
is its own neighbor.

## 2. A common exceptional support

For each parallelogram put
$$
 w=\delta_p-\delta_{p+u}-\delta_{p+v}+\delta_{p+u+v},\qquad
 F_w(y)=\sum_{x\in P}w_x e_{|x-y|^2}.
$$
Here $\delta_p$ is a site basis vector. Both $\sum w_x$ and
$\sum w_x x$ vanish. Expansion of squared distances therefore gives
$F_w(y)-F_w(p)\in\mathcal R$ for every $y\in P$.

First take a basis from all the rows $D$ in (3) for their span.
The union $I$ of its supports contains every internal positive label
of every parallelogram, because this holds for the full row family
and expansion in the basis cannot introduce new columns. In
particular $F_w(p)$ is supported in $I$. Extend the basis by rows
$F_w(y)-F_w(p)$ until it spans both families. Each initial row
uses at most four labels and each added row introduces at most
four more. The union $T$ of supports has size at most $4r$;
equivalently $T$ is the union of $I$ with the supports of all
$F_w(y)$. Hence for every $L\notin T$ in $\Lambda$,
$$
                  \sum_{|x-y|^2=L} w_x=0
               \quad\text{for all }w,\ y\in P.                       \tag{4}
$$

For a three-site progression the weights up to sign are $1,-2,1$.
A nonempty balanced selection would include all three sites, but a
circle cannot contain three distinct collinear points. Thus no site
of such a progression sees $L$. In a four-site list the signs
alternate around the list in parallelogram order (also when flat).
If $x$ in that list sees $L$ at $y$, then $y$ is equidistant
from $x$ and at least one of the two opposite-sign sites. The two
perpendicular bisectors are independent of $L$. To finish, we
must rule out $y$ in a *different* parallelogram, not just the same one.

## 3. Why no two active sites can be joined outside the support

Suppose $L\notin T$ joins sites of two four-site parallelograms
$X,Y$. Make the $4\times4$ biadjacency matrix of that label between
the two lists; they may overlap. Every row and every column is
balanced by (4), so has zero, two or four ones.

A $4$-cycle would have four distinct physical sites: the two rows
are different sites, as are the two columns, and every required
cross pair has positive distance. The two column sites are the two
intersections of equal-radius circles about the row sites. Their
midpoint equals the row midpoint, giving a parallelogram with
side label $L$ in $I$, impossible. Thus no degree is four: another
nonempty vertex on the same side would force a $4$-cycle, and
there must be another by the opposite degrees.

The nontrivial components are cycles. At each step between two
successive vertices on one side the signs switch, so a cycle
has equally many vertices on each side, an even number. Only an
$8$-cycle remains. Number it so that $Y_i$ sees $X_i,X_{i+1}$,
indices modulo four. Then $X_0+X_2=X_1+X_3$, since opposite-index
sites are the same sign, and similarly for $Y$.

Center $X$ at zero, writing it as $x,z,-x,-z$. The sum $Y_0+Y_2$
is perpendicular to $x-z$: the two corresponding side midpoints
cancel and each residual vector is perpendicular to its side.
Likewise $Y_1+Y_3$ is perpendicular to $x+z$. These sums are equal,
so both vanish unless $X$ is collinear. In that case, for a base
length $b$ the sum of the two residuals on opposite sides is either
zero or has magnitude $2\sqrt{L-b^2/4}$, by the two choices of
normal and the common label. But the base lengths $|x-z|,|x+z|$
are distinct since $x,z$ are nonzero collinear vectors. Thus a
common nonzero sum is again impossible, including the tangent case.

Now $X,Y$ have the same center. Any positive cross edge $p,q$ is
either antipodal, already internal to $X$, or gives four distinct
sites $p,q,-p,-q$ constituting a parallelogram, even if collinear.
Either way $L\in I$, a contradiction. This proves
$\Lambda(A)\subseteq T$.

In particular each outside neighbor of an active $x$ is inactive.
Two distinct neighbors at one label on the same bisector of
$x,x'$ would have midpoint $(x+x')/2$ by reflection. They would
themselves belong to a parallelogram. Hence there is at most one
such neighbor per bisector and at most two in all at that label.

## 4. Finite estimates, examples and the scope for rare distances

Put
$$
 B=\sum_{u:R(u)\ge2}R(u),\quad
 q=n-1-\dim_{\mathbb Q}\langle P-P\rangle_{\mathbb Q},\quad
 m(F)=\sum_{t\in F}\mu(t).
$$
These are respectively the number of ordered pairs whose own
vector repeats, the rational affine nullity, and an unordered
scalar pair count. In particular $B$ need **not** be $2m(S)$.
We have
$$
 \begin{aligned}
 a&\le (4r+1)^2,\qquad
 B\le\min\{a(a-1),2m(S)\},\\
 E&\le \min\{qB,\ ((r+1)^2-1)B,\ 2a\,m(H)\}.                    \tag{5}
 \end{aligned}
$$
Indeed a planar set with at most $k$ positive labels has at most
$(k+1)^2$ sites: for each site $z$ in complex coordinates take
the product over the labels $t$ of
$(w-z)(\bar w-\bar z)-t$. The products are independent on the
sites by diagonal evaluation and have bidegrees at most $(k,k)$.
Apply this to $A$ and each $X_u$ using (1). For nonempty $X_u$,
the $R(u)$ rows $\delta_{x+u}-\delta_x$ are independent since
edges of a fixed translation form disjoint paths. Subtracting one
reference row from the others gives $R(u)-1$ independent rational
affine relations. These observations and the definitions prove
all but the last estimate of (5).

For each midpoint $c$ let $k_c$ count unordered pairs of distinct
sites centered there and $\epsilon_c=1_{c\in P}$. The usual
ordered additive energy counts equal differences or equal sums:
$$
 2n^2-n+E=\sum_c(2k_c+\epsilon_c)^2,\qquad
 E=4\sum_c k_c(k_c-1+\epsilon_c).
$$
Include sites themselves as possible midpoints, and use
$\sum k_c=\binom n2,\ \sum\epsilon_c=n$.
When a summand contributes, its $2k_c$ endpoints are active,
by pairing any two opposite pairs or by using the center.
All but at most one pair there have label in $H$: any pair at
least as long as another is a larger or tied diagonal. With a
center site all qualify by a progression. Thus $k_c-1+\epsilon_c$
is bounded by the number of $H$ pairs there, proving (5).

By [Guth–Katz, Theorem 1.1][gk], $a/\log(2+a)=O(r)$ when $a>0$;
(5) then gives $a=O(r\log(2+r))$ and $E\le a^3$ gives the stated
asymptotic. Neither estimate can drop all logarithmic losses:
on $m\times m$ square grids, $n=m^2,\ a=n,\ s=1$ and
$d=O(n/\sqrt{\log n})$ by the grid estimate recalled in the
same introduction. There are $\Omega(n)$ displacements of
multiplicity $\Omega(n)$ (both coordinate offsets below $m/2$
in absolute value). Hence $E=\Omega(n^3)$ there. On the other
hand the constants $2,4$ in $|S|\le2r,\ |\Lambda(A)|\le4r$ are
attained by a single generic parallelogram: take two independent
side vectors with squared norms and mutual dot product linearly
independent over $\mathbb Q$. Such positive definite Gram data
exist, for example $1,\sqrt2,\sqrt3/4$. Then $a=4,d=4,s=3$
and the two side labels repeat vectors.

**Separate failure test for #132.** Suppose $n\ge5$ and at most
one label is rare, meaning realized on at most $n$ unordered pairs.
Write $L_0=\lfloor(1+\sqrt{1+8d})/2\rfloor$, $b=n-a$,
$\eta=\binom n2-(d-1)(n+1)$. Then
$$
 \begin{aligned}
 B&\le 2\eta+4r(n+1),\\
 (n+1)\max(0,d-4r-1)&\le \binom b2+a\min\{b,2L_0\}.              \tag{6}
 \end{aligned}
$$
Every $F\subseteq\Lambda$ has $m(F)\le\eta+|F|(n+1)$, by charging
at least $d-|F|-1$ labels outside it; apply (5) to $S$.
On a line the inactive sites have all pair distances distinct,
since equal lengths on one line give equal displacements after
orientation. So there are at most $L_0$ inactive sites per line.
The outside-$T$ pairs number at most
$\binom b2+a\min\{b,2L_0,2(d-|T|)\}$ by the bisector bound.
At least $d-|T|-1$ such labels are not rare, proving (6).

For another finite interface, [2960, (10) and §§4–5][2960] show
that whenever $n\ge36,\ d\le2n/3$ and $2(n-1-q)>3s+12r$, the
set lies on a regular odd polygon, with possibly its center added.
Then $A$ is empty: four concyclic parallelogram sites would form
a rectangle, and a progression using the center would require
antipodes. A parallelogram using the center and three vertices
would require two unit radius vectors adding to a third, hence
a $60$-degree separation between a summand and the sum, impossible
at odd order. Thus any active site under the first two conditions
forces the reverse weak rank inequality.

These tests do not turn equality of distances into equality of
vectors. In the usual equal-distance energy, many coincidences
can be related by rotations without a repeated displacement. Even
two congruent triangles need not give a rational affine relation:
take $0,1,\mathrm i$ and their rotate-translate by a unit complex
number transcendental over $\mathbb Q(\mathrm i)$ and a translation
outside the resulting countable field. Separating the translation,
then the rotation coefficient, proves affine independence over
$\mathbb Q$.

## Verification and context

The proof is analytic. Run **python3 -IB verify.py** (Python 3.10+,
assertions enabled) and compare with [replay.txt](replay.txt).
This enumerates subsets of eight fixed point rosters, using ordinary
integer coordinates or a symbolic generic planar projection with
two disjoint blocks of base-three power exponents. Within each
block the monomials of distinct unordered pairs of powers have
different exponents, so their integer coefficient tuples give
exact rational ranks and, for a sufficiently large transcendental
parameter, lexicographic order. The tests include collapsed and
flat parallelograms, overlapping lists, balanced eight-cycles
including collinear bases, and the bounds on the full active set.
They are not a proof by finite sampling.

Compare the rational affine weight method in [2960][2960] and
the ordinary distinct-distance estimate in [Guth–Katz][gk].
The translation support and balanced-block arguments here do not
assume few distances or convex position. Literature checked
December 14, 2026; no historical priority claim.

[ep]: https://www.erdosproblems.com/132
[2960]: https://github.com/blakestone-x/math/blob/dbe8fadedcc83e86b02dfd171bb083de0cb336bc/Planar-Distance-Sets/almost-full-rational-affine-rank-2960/theorem.md
[gk]: https://arxiv.org/pdf/1011.4105v3#page=1
