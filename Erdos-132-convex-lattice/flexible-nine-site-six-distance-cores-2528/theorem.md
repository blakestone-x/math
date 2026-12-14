# The two flexible nine-site cores in planar sets with at most nine distances

Amit–Claude [Proposition 18][ac] identifies two one-parameter
patterns among the nine-site cores determining at most six distances.
Here we classify extensions of these two flexible patterns at order
at least 19, with a budget of **nine** distances, and bound the
parameter degree already at order 16. We do not assume the extension
has a rigid ten-site core.

## 1. Statements and normalization

Use triangular coordinates $(x,y)$ for $x+y\exp(\pi i/3)$ with
squared norm $g(x,y)=x^2+xy+y^2$, and write $d(a,b)=g(a-b)$ (a
**squared** distance). The two lists $T_I(s)$ below are our definitions,
in indices $0,\ldots,8$.

* $I=124$:
$$
\begin{gathered}
 (0,0),(3-s,-3-s),(-2s-6,s+9),(-s-3,3-s),(-2s,s+3),\\
 (-s-3,-s-3),(6,0),(-2s-6,s+3),(0,6).
\end{gathered}
$$
* $I=520$:
$$
\begin{gathered}
 (s+1,1-s),(1-s,1+s),(s+1,0),(0,1-s),\\
 (1-s,0),(0,1+s),(0,0),(2,0),(0,2).
\end{gathered}
$$

Admit real $s$ only when all entries in the corresponding row
$O$ below are positive and pairwise distinct:
$$
\begin{aligned}
 O_{124}&=3(s^2+3,\ s^2+6s+21,\ s^2+6s+9,\ 12,\ s^2+12s+39),\\
 O_{520}&=(4s^2,\ (s-1)^2,\ (s+1)^2,\ 1+3s^2,\ 3+s^2,\ 4).
\end{aligned}
$$
These are the squared-distance palettes by direct substitution on
36 pairs, checked by the program against rows 124 and 520 (zero-based)
of the [pattern table][pat]. Dividing by the first entry gives the
formulas of Proposition 18 with the original parameter $s$ for 124
and $1/s$ for 520. The latter change omits no genuine solution:
the source parameter cannot be zero since its square is a length
label. The source's exhaustiveness of those parametrizations, not
the source's extension result for **seven** distances, is the
input for interpreting the two explicit families as all flexible
patterns in that list.

**Theorem (computer-assisted).** Suppose a set of $n$ distinct planar
sites has at most nine positive distances and contains a similar
copy of an admitted $T_I(s)$.

1. If $n\ge16$, then $s$ is algebraic of degree at most **four**.
   A reproducible list of possible irreducible factors is given below.
2. If $n\ge19$, the only parameters are those shown, and all occur.
   The counts in this table are per individual parameter, with the
   indicated core fixed at the displayed coordinates, counting
   distinct sets of further points (not ordered choices).

| core | parameters | $n=19$ | $n=20$ | $n=21$ | $n\ge22$ |
|---|---|---:|---:|---:|---:|
|124| $-7,-6,0,1$ |99|15|1|0|
|520| $-2,-1/2,1/2,2$ |66|12|1|0|

3. At $n\ge19$, all such sets are similar to triangular-lattice subsets
   and have exactly nine positive distances, of which exactly five
   occur on at most $n$ unordered pairs. Forgetting the distinguished
   core, the numbers up to similarity (including reflections) are:

| order | having 124 | having 520 | union |
|---|---:|---:|---:|
|19|30|27|47|
|20|5|5|6|
|21|1|1|1|

This excludes the two flexible patterns from a possible nineteen-site
failure of [Erdős–Pach #132](https://www.erdosproblems.com/132).
It does not treat the rigid nine-site patterns or resolve that problem.
The specialization step builds on [Amit–Claude, §8.3][ac]; the
residue-and-lift test adapts the ten-site method of [2521](https://github.com/blakestone-x/math/blob/94b13d53eca54c136a0f197e276143a1298b4cc6/Erdos-132-convex-lattice/ten-site-six-distance-cores-2521/theorem.md) to a
possible single old contact and a bisector. All steps needed for
the displayed families are given here.

[ac]: https://hexagonmath.org/pdf/2610.00534v3#page=13
[pat]: https://github.com/alonamit1729/planar-distance-sets/blob/c2b14bc8c617fbcb1ef8eea993b1185acc4d5642/seven-distances/certificates/L9.json

## 2. Generators over a variable parameter

Call the nine original sites anchors. Each further site $X$ can
contribute at most $b=9-|O|$ new squared distances to them.
Use the following generators, with all anchor choices:

* The circumcenter of three noncollinear anchors.
* Intersections of two circles centered at different anchors with
  ordered squared radii in $O$, repetitions allowed.
* For 124 also intersect an old-radius circle at one anchor with
  the bisector of two **other** anchors.

Indeed, a repeated distance to three anchors gives the first case.
Otherwise the new labels occur at most twice each and leave at least
$9-2b$ old contacts. This is three for 520 and one for 124.
If there is only one, the other eight contacts are four equal pairs.

Write $B(x,y)=g(x+y)-g(x)-g(y)$ and $J(u,v)=(-u-2v,2u+v)$,
so $B(Je,f)=3\det(e,f)$ and $g(Je)=3g(e)$. The circumcenter
of $a,a+e,a+f$ is
$$
 a+\frac{g(f)Je-g(e)Jf}{3\det(e,f)}.
$$
Skip an identically vanishing determinant. For the other cases impose
$d(X,a)=r$ and $d(X,b_1)-d(X,b_2)=c$:
for two circles use $a=b_1$ and $c=r-r'$; for a bisector use $c=0$.
Put $e=b_2-b_1$, $L=g(e)$, $H=c+d(a,b_2)-d(a,b_1)$.
Both solutions, including coincidence at tangency, are
$$
 X=\frac{6La+3He+Je\sqrt{3(4Lr-H^2)}}{6L}
$$
with either square-root sign. These formulas have polynomial
numerators (possibly with one radical) and polynomial denominators.
At any admissible parameter the circle divisors are nonzero. A
vanishing circumcenter divisor means that **this triple** is collinear
and cannot define an actual point by three equal distances. Thus
every needed generator exists before specialization, with denominator
nonzero at the parameter where it is used. In particular no
division by an unknown new-label difference is made.

For the symbolic enumeration, enumerate anchor permutations preserving
all pairwise distance polynomials by extending partial permutations.
They form groups of order 3 and 6, respectively, acting by actual
isometries at each admissible parameter. One representative of each
unordered triple or pair suffices, retaining both orders of the
assigned squared radii and all possible third circle centers for a
bisector. The full orbit is restored below. The groups need not be
the entire specialized symmetry groups.

## 3. Specialization certificate

Write a generator $X=(W+V\sqrt R)/D$, polynomials with integer
coefficients. If $R$ is a square in $\mathbb Q(s)$, split it into
the two polynomial choices (one for zero), setting the radical
part to zero. The square test takes coefficients from the leading
term down and verifies the square. By unique factorization and Gauss's
lemma an integer polynomial that is a square in $\mathbb Q(s)$
has an integer polynomial square root.

Contacts to the anchors, multiplied by $D^2$, are represented by
polynomial pairs
$$
 (p_i,q_i)=\big(g(W-DP_i)+g(V)R,\ B(W-DP_i,V)\big),
$$
meaning $p_i+q_i\sqrt R$. In a split branch use $V=0,R=0$.
Take distinct pairs and remove the old ones $(D^2o,0)$, $o\in O$.
Let $N$ be the number left.

If $N>b$, at least $N-b$ distinct equalities must occur among
the $N$ values and the old palette, counting new–new and new–old
comparisons. To see this, each group of $k$ new values collapsing
to one needs at least $k-1$ equal pairs, or at least $k$ comparisons
if collapsing to an old value. For every comparison of difference
$(p,q)$ factor the nonzero polynomial
$$
 p^2-Rq^2\qquad\text{(or just $p$ for split branches).}
$$
This is necessary for either sign. Keep each irreducible factor
present in at least $N-b$ **different comparisons for that branch**;
do not count multiplicities in one polynomial. Omit factors of $D$
and those of old-label differences or old labels, for the reasons in
§§1–2. Any possible parameter for this branch is a root of a kept
factor. In particular specializing a nonsquare to zero or a square
cannot escape a needed equality.

If $N\le b$, discard a branch with an identically zero contact
since it cannot give a distinct real point. The verifier checks
that **all remaining such branches are rational functions**.
Restore all image points under the polynomial symmetry groups,
using the affine map on the triangle of indices $(0,6,8)$ or
$(6,7,8)$ respectively. These triangles always have coordinates
$(0,0),(c,0),(0,c)$ for $c=6,2$. Cancel common polynomial factors
and normalize signs in homogeneous coordinates. Compute the reduced
rational functions of all their anchor contacts.

Add to the exceptional list all factors of numerators of differences
of distinct such contact functions, including comparisons with old
labels. Again omit factors forbidden by admissibility. Outside the list
all functions used by actual points can be compared just as over
$\mathbb Q(s)$: a defined generating expression stays defined after
cancellation. A generic coincidence cannot split, and unrelated
denominator poles do not exclude any actual choice. Distinct actual
points require distinct generic positions. Enumerate subsets of
generic positions with combined new anchor labels numbering at most
$b$, ignoring all mutual distances. The numbers by subset size
$0,1,\ldots,6$ are
$$
 (1,19,54,78,60,24,4),\qquad (1,22,39,43,30,12,2).
$$
There are no larger subsets. Hence seven further points require a
specialization. The primitive positive-leading factors, generated
in the verifier by the function named generic, have counts

| core | degree 1 | degree 2 | degree 3 | degree 4 | total | with real roots |
|---|---:|---:|---:|---:|---:|---:|
|124|20|96|28|18|162|138|
|520|18|81|16|65|180|162|

This proves assertion 1. These lists are upper bounds, not claims
of realizability. The remaining test starts over at each special
polynomial, without any symmetry or generic point restrictions.

## 4. One simultaneous residue search for every real conjugate

For each factor $f$ with at least one real root take
$K=\mathbb Q[s]/(f)$, making $f$ monic in the field computation.
Use the indexed distance table $D_{ij}$ of the anchors reduced into $K$.
All computations with $K$ are polynomial arithmetic modulo $f$;
division is by solving the multiplication system over the rationals.
The verifier finds a prime $p\equiv3\bmod4$ and a root of $f$ modulo
$p$. It checks the entries of $O$ and zero stay distinct. Use origin 0
and two anchor vectors as basis, choosing indices with invertible
Gram matrix even in reduction. Its entries come from
$(D_{0i}+D_{0j}-D_{ij})/2$. Denote this matrix by
$G=\left(\begin{smallmatrix}A&B\\B&C\end{smallmatrix}\right)$,
$\Delta=AC-B^2$. Use the corresponding bilinear form $\langle,\rangle$
and squared norm $g_G$. Recover site coordinates by applying $G^{-1}$
to the two inner products against the basis. The code checks the
entire table both in $K$ and in reduction.

For $e=(u,v)$ in these new coordinates put
$J_Ge=(-Bu-Cv,Au+Bv)$. It is perpendicular to $e$ and its
squared norm is $\Delta g_G(e)$. The circle generators above now read
$$
 X=a+t e+\xi J_Ge,\qquad t=H/(2L),\qquad
 \xi^2=h=(r/L-t^2)/\Delta,
$$
with the same geometric $L,H$ as before. Circumcenters are obtained
by solving the two bisector equations. Check in every applicable case
that the following quantities, if zero after reduction, are already
zero in $K$:

* $4Lr-(r-r'+L)^2$ for all triples of old labels (guards both
  two-circle tangency and triangle degeneracy, since this is four
  times a two-vector Gram determinant);
* $4Lr-(D_{kj}-D_{ki})^2$ for 124, for every distinct triple $k,i,j$
  with $L=D_{ij}$ and every old $r$ (circle and bisector tangency).

Thus no defining circumcenter loses an invertible system and no two
distinct roots for a circle generator coalesce. In the latter case
$4L^2\Delta h=4Lr-H^2$ and $J_Ge$ remains nonzero.

For precision, start with the local ring of the order
$\mathbb Z_{(p)}[s]$ in $K$ at the kernel of this residue map.
All displayed divisors for actual generators are units there.
Adjoin square roots of the finitely many $h$ in an algebraic
closure; this is a finite integral extension. The maximal ideal
extends to a proper ideal by Nakayama's lemma. A maximal ideal over
it gives a **common** reduction into an algebraic closure of
$\mathbb F_p$. Since the radicands reduce into $\mathbb F_p$,
the needed images lie in $\mathbb F_{p^2}$. The program represents
this field with $\mathrm i^2=-1$; raising $h$ to $(p+1)/4$ yields a
square root of $h$ or $-h$, so multiply by $\mathrm i$ in the latter
case and try both signs. One search suffices for all real conjugates:
pull each realization back through an extension of its embedding to
algebraic closures, then apply the same residue argument. We never use
conjugation to preserve positivity. Equal squared labels stay equal.

## 5. No collapse of distinct positions

Consider every generated residue $Y$ with at most $b$ nonold residues
among its nine contacts $d_i$. Initially allow even the anchor
residues. If $d_i$ reduces from a member of $O\cup\{0\}$, call $i$
a hit and write $s_i$ for that unique member. Set up the following
tentative equations for each pair for which a right side is specified:
$$
 2\langle X,P_j-P_i\rangle=D_{0j}-D_{0i}+c,\qquad
 c=\begin{cases}
 0&d_i=d_j,\\
 s_i-s_j&i,j\text{ hits}.
 \end{cases}
$$
The two prescriptions agree when both apply. The list is nonempty
by the generators. Every left side has nonzero reduction since
$D_{ij}$ is a unit. We **verify** lifts rather than assuming
congruences hold in characteristic zero.

* If the rows have rank two modulo $p$, solve the first and a row
  independent of it over $K$. Check that the result reduces to $Y$,
  all hits are exact and its contact list reduces to $(d_i)$ with the
  same size of value set. Thus all internal equalities lift. Every
  actual preimage is given by some definition in §2. The checked
  result satisfies that definition too, by these equalities and
  injectivity on old labels. A genuine defining triple gives just one
  solution, and §4 separates the signs in the circle cases. Thus this
  is the unique possible lift. An anchor residue is checked back to
  the anchor itself.
* Otherwise the verifier checks that there is at least one hit, and
  all row normals are proportional over $K$. There cannot be a
  defining triple by §4. Use the first hit $a=P_k$ with squared
  radius $s_k$ and the first row $2\langle X,e\rangle=h_0$.
  In §4's circle formula take $L=g_G(e)$,
  $t=(h_0-2\langle a,e\rangle)/(2L)$ and $r=s_k$.
  With $Z=a+te$ the constant and linear coefficients in $\xi$
  of contact $i$ are
  $$
  g_G(Z-P_i)+h\,g_G(J_Ge),\qquad
  2\Delta\det(e,Z-P_i).
  $$
  In a tangency set the second coefficient to zero. The code checks
  all hits give $(s_i,0)$ and every equality of contacts gives
  identical coefficient pairs. It also checks every hit anchor lies
  on $a+K e$. Hence the formal solutions satisfy every possible
  defining circle system of an actual lift. If there are two solutions
  they exhaust that system. If there is only one, its first-row line
  and every other defining line agree because they are parallel and
  share the solution. Every hit center lies on the perpendicular
  through $Z$, so the other defining circle is also tangent there.
  Again §4 separates the two signs whenever needed.

This proves at most one actual position per residue. For rational
roots of $f$ the verifier also recovers the lift explicitly in a
rank-one case whenever $h$ is a rational square, by matching signs.
Leaving any other position in the upper search is safe.

## 6. Full count and exact acceptance

Remove the anchors. Enumerate increasing subsets of remaining residues
while maintaining the union of nonold squared labels to anchors and
among all selected sites. Prune a branch at more than $b$ such
labels, or insufficient remaining positions to reach ten additions.
Test every node with at least ten additions **and continue beyond it**.
The no-collapse proof and common reduction ensure every actual
extension is represented.

For 124 the 372,528 within-field distinct generated positions
(summed over fields) give 4,248 needing the lift test, including
1,242 anchors. For 520 the corresponding counts are 302,220,
5,529 and 1,458. The respective numbers of nodes at depths
$10,11,12$ are $(396,60,4)$ and $(264,48,4)$, with none deeper.
At each such node the verifier confirms a linear factor, the
parameter values and counts in §1, and explicit rational lifts
of **all** points. It transforms the lifts back to the original
triangular coordinates, checks all nine anchors and recomputes
all squared distances on the full set, verifying distinctness,
exactly nine labels and five rare distances. Thus these nodes
are all realized. For fixed anchors the lifts are unique and different
nodes have different sets of positions. This establishes the fixed
counts without a positivity inference from finite fields.

Finally normalize a shortest pair to $0,1$ in the triangular plane.
Division by its vector $(u,v)$ sends a difference $(a,b)$ to
$$
 \big((u+v)a+vb,\ -va+ub\big)/g(u,v).
$$
Every resulting coordinate is checked integral. The unit vectors in
this lattice are exactly the six rotations of $(1,0)$ by multiples of
$60^\circ$, by $x^2+xy+y^2=1$. Consequently any similarity after
normalization is a translation and a lattice rotation, possibly
composed with reflection. The code takes the least sorted
representative after subtracting the lexicographic minimum under
all twelve linear choices (swap coordinates for a reflection).
This gives precisely the unmarked counts in §1.

## Reproduction

Run `python3 -IB verify.py` with assertions enabled (Python 3.10+,
SymPy 1.14) and compare to `replay.txt`. The two short pattern
rows are embedded; no external data files are needed. Factoring and
real-root counting use SymPy's exact integer/rational polynomial
operations. The lists of exceptional factors are returned as sorted
ascending-coefficient primitive tuples with positive leading term;
the transcript includes the SHA-256 of each list in Python's default
JSON serialization.
