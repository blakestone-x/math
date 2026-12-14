# Ten-site six-distance cores: one nonlattice extension at nineteen sites

Write $(t,k)$-core for a subset of size $t$ determining at most $k$
positive distances. Reflections are allowed in similarities. A distance
is rare if its multiplicity on unordered pairs is at most the order $n$.

**Theorem (computer-assisted).** Let $n\ge19$ and let the full planar set
of $n$ distinct points determine at most nine positive distances.
It contains a $(10,6)$-core if and only if it contains an $(11,6)$-core
**or** is the vertex set of a regular 18-gon together with its center.
The alternatives are disjoint. This concerns existence, not containment
of a specified marked core in a larger one.

Together with [2517][prev] the full distribution up to similarity for
sets with a $(10,6)$-core is:

| order | 8 distances, 4 rare | 9 distances, 5 rare | 9 distances, 8 rare |
|---:|---:|---:|---:|
| 19 | 1 | 53 | 1 |
| 20 | 0 | 6 | 0 |
| 21 | 0 | 1 | 0 |

There are no others. In particular, for $n\ge19$ with exactly nine
distances and fewer than five rare distances, **any three distance
graphs together have vertex-cover number at least $n-9$**. Otherwise
deleting a smaller cover leaves ten sites missing those three labels.
For eight distances and fewer than four rare distances the analogous
bound holds for any two graphs. These are necessary conditions, not
a resolution of [Erdős–Pach #132](https://www.erdosproblems.com/132).

In the exceptional example take alternate vertices and the center to
obtain a $(10,6)$-core. Any eleven points include at least ten polygon
vertices; a subset of more than half a cyclic group has every group
difference by translation and counting, so all nine chords occur.
Chords have multiplicity 18 except for the diameter of multiplicity
9; the 18 new radii augment the 3-step chord count to 36.

[prev]: https://github.com/blakestone-x/math/blob/06a5fb76cfcd5cb7ca06be5b000cbeac1cdd7498/Erdos-132-convex-lattice/eleven-site-cores-in-nine-distance-sets-2517/theorem.md
[ac]: https://hexagonmath.org/pdf/2610.00534v3#page=5
[data]: https://github.com/alonamit1729/planar-distance-sets/tree/c2b14bc8c617fbcb1ef8eea993b1185acc4d5642/seven-distances/data
[old]: https://github.com/blakestone-x/math/blob/f17812d58a8cba53e9fe08ea1256c15f4e4de18b/Erdos-132-convex-lattice/n17-ten-point-core/README.md

## 1. Imported data and exact base frames

We rely on [Amit–Claude v3, Propositions 5 and 6][ac] and the
associated [data files][data] for the completeness of the ten-site
input, including the irreducible defining polynomials. We do not
reprove the source classification. Compare the earlier
[seventeen-point eight-distance calculation][old]. Our task here
allows up to four new lengths, including points not determined by
three old-radius contacts. The proof of the main dichotomy does not
use the counts in 2517.

Use the 228 ten-site patterns, whose entries are color indices on
pairs in lexicographic order, and their 229 tuples of normalized squared
lengths (pair 01 has length one). The 199 rational tuples and 30
number-field tuples have 282 embeddings in total, not necessarily
different similarity types. With $K=\mathbb Q[T]/(f)$ write $\theta$
for the class of $T$, using $f=T$ in the rational case. Coefficients
are ascending. All relevant real embeddings of a tuple will be treated
together. The set $O\subset K$ of old squared lengths has size five
or six. Write $b=9-|O|$.

Put anchor 0 at the origin. Let $D_{ij}$ be the squared length in the
tuple (zero on the diagonal). With $G_{ij}=(D_{0i}+D_{0j}-D_{ij})/2$,
choose basis indices $u,v$ giving
$$
  G_*=\begin{pmatrix}A&B\\B&C\end{pmatrix},\qquad
  \Delta=AC-B^2
$$
invertible even after the reduction below. The anchor coordinates are
$P_i=G_*^{-1}(G_{ui},G_{vi})^\top$. Write $g$ for the quadratic form
of $G_*$ and $\langle\ ,\ \rangle$ for its bilinear form. All 45
squared distances are checked over $K$ and in the residue field.

## 2. Generators and a simultaneous finite-field test

Each added point is of at least one of the following types:

* The point is equidistant from three anchors. Those anchors are
  noncollinear (a line meets a circle in at most two points), and
  the point is determined by the two independent bisectors.
* Two distinct anchors $P_i,P_j$ have old positive squared distances
  $r,s$ to the point. Indeed, if the first type is absent, each new
  distance occurs at most twice on these ten contacts, leaving
  $10-2b\ge2$ old contacts.

Enumerate every such triple and all pairs with ordered $r,s\in O$,
allowing $r=s$. For the second type, set
$$
  (u,v)=P_j-P_i=e,\quad L=g(e),\quad
  Je=(-Bu-Cv,Au+Bv),\quad t=\frac{r-s+L}{2L}.
$$
Here $u,v$ are local variables. Since $Je$ is perpendicular to $e$
and $g(Je)=\Delta L$, both branches are
$$
  Z+\xi Je,\qquad Z=P_i+te,\qquad \xi^2=h=(r/L-t^2)/\Delta. \tag{1}
$$
Use both signs even for formal nonreal roots. A tangency gives one
point. Positivity tests are unnecessary for this upper search.

For each polynomial choose a prime $p\equiv3\bmod4$ and root
$a$ of $f$ modulo $p$ (search order in the code). Reduce $\theta$
to $a$. All coefficient denominators used for these data are units,
all old labels and zero stay distinct, and $\Delta$ is a unit.
The verifier also checks on every triple $L,r,s\in O$ that
$$
 4Lr-(r-s+L)^2\equiv0 \pmod{(\theta-a,p)}
 \ \Longrightarrow\ 4Lr-(r-s+L)^2=0\text{ in }K. \tag{2}
$$
This is four times the two-vector Gram determinant for triangle
squared sides $L,r,s$, and equals $4L^2\Delta h$ in (1).
Thus no genuine noncollinear triple degenerates, its bisector
system is invertible in reduction, and no distinct pair of roots
of a given (1) coalesces. In the last assertion $Je$ remains nonzero.

To justify simultaneous reduction, start from
$\mathbb Z_{(p)}[\theta]$ localized at the kernel of evaluation
$\theta\mapsto a$ into $\mathbb F_p$. The initial map is well defined
by monicity and irreducibility of $f$. All frame and generator
divisions above are by units in this local ring. Adjoin a square
root of each $h$ in an algebraic closure of $K$. This gives a finite
integral extension; the maximal ideal extends to a proper ideal by
Nakayama's lemma, and passage to a maximal ideal over it gives a
residue map into an algebraic closure of $\mathbb F_p$. Each root
maps into $\mathbb F_{p^2}$, and this is one map for the whole
configuration, not independent choices for different pairs.
For a different physical embedding, transport back through an
extension of that embedding to algebraic closures before reducing.

Represent $\mathbb F_{p^2}$ by adjoining $\mathrm i^2=-1$.
For $h$ reduced in $\mathbb F_p$, the square of $h^{(p+1)/4}$
is $h$ or $-h$; in the latter case multiply by $\mathrm i$.
The code enumerates both signs in this representation. Equal
squared distances remain equal, so reducing can only decrease
the number of labels. We must still prevent different positions
from collapsing, and must not infer lifts of arbitrary modular
equalities.

## 3. Certifying each residue, including collisions

Let $Y$ be a generated residue. For its ten squared contacts $d_i$
to the reduced anchors, require at most $b$ distinct residues outside
the old palette. This is necessary, and initially **includes** possible
old anchor positions. A hit is any $i$ for which $d_i$ is the reduction
of a member of $O\cup\{0\}$; denote that unique member by $s_i$.

Make a list of affine equations on a putative position $X$:
$$
 2\langle X,P_j-P_i\rangle=D_{0j}-D_{0i}+c_{ij},
 \quad c_{ij}=
 \begin{cases}
 0& d_i=d_j,\\
 s_i-s_j& i,j\text{ hits}.
 \end{cases}
$$
Use only the indicated pairs. These are **tentative** equations,
not assumptions about characteristic zero. At least one row is
available by the generators. The code performs the following lift
certificates, which all pass.

**Rank two modulo $p$.** Solve the first row and a row independent of
it over $K$. Check that the resulting $X$ reduces to $Y$, that every
hit is exact, and that the exact list of contacts reduces entrywise
to $(d_i)$ with the same number of distinct entries. Thus all equalities
in that list lift. Any actual position reducing to $Y$ was generated
by a genuine triple or a genuine old-radius pair. The certified $X$
satisfies that same definition: equalities for the triple lift and
old labels are injective in reduction. For the triple the solution
is unique; for the pair (2) separates the two branches. Thus the
actual point must be $X$. In particular a residue equal to a core
site represents only that site (also checked directly).

**Rank one modulo $p$.** There is no genuine defining triple, by
(2). Take the first two hits; the code checks at least two exist
and none of the non-anchor residues has a zero contact. The anchors
themselves give rank two. Form (1) with $r,s$ the lifted hits.
If $h=0$, use $Z$; otherwise retain both formal roots. The coefficient
pair (constant, coefficient of $\xi$) of contact $k$ is
$$
 \left(g(Z-P_k)+h\,g(Je),\quad
  2\Delta[u(Z-P_k)_2-v(Z-P_k)_1]\right),
$$
with second entry taken to be zero in the tangent case.
Check that each hit is exactly $(s_k,0)$ and that equal residues
have equal pairs. All hit anchors are checked collinear on the
defining line. Consequently any other defining pair of old-radius
contacts has the same two formal solutions when $h\ne0$; when
$h=0$ it has the same single solution, since $Z$ is on the line
through its two anchors and satisfies both equations. By (2)
at most one solution reduces to $Y$. Therefore all anchor contacts
at an actual lift have exactly the residue equality pattern here too.

This proves injectivity on possible positions, and preserves the
exact size of the palette of a core plus one added point. In the
rest of the proof assume there is no $(11,6)$-core. Discard a
residue if the core and its ten contacts together use fewer than
seven labels. This lower cutoff is applied **only after** the
preceding certification.

## 4. Common budget and endpoint identification

First let $n=19$. Choose nine distinct surviving positions, increasing
in the verifier's fixed order. Maintain the **union** of all residues
outside $O$ from contacts to the core and between chosen points;
prune when its size exceeds $b$. The sweep gives 434,545 generated
positions summed after within-tuple deduplication. Of 8,918 positions
reaching the lift check, 2,290 are anchor positions. The lower
cutoff leaves 6,022 positions across all tuples. At depth nine:

| residue label count | containing an $(11,6)$-core in residue | not containing one |
|---:|---:|---:|
| 8 | 2 | 0 |
| 9 | 673 | 1 |

These are search leaves, not asserted similarity types or even all
asserted realizations. No final residue label is zero.
At nine labels, a genuine lift with at most nine labels has the
identical partition of all pairs by equality. At the two leaves
with eight labels every point has a single certified $K$-lift,
and the code verifies that the entire lifted palette still has
eight labels. Thus no modular collision can invalidate this table
for an actual configuration.

The core test asks whether the edges of some $d-6$ labels have a
vertex cover of size at most eight, where $d$ is the leaf's label
count. This is equivalent to leaving eleven sites with at most
six labels. Branching on each endpoint of one uncovered edge
is exhaustive. The lone leaf passing that test for **absence**
is checked to have a hub equidistant from all others and a connected
2-regular single-label graph on the other eighteen. On the resulting
circle the cycle takes a constant angular step up to sign. A reversal
revisits the preceding point; a half-turn also fails. Thus the step
has order eighteen and these are exactly the regular vertices.
Existence was shown directly at the start.

Finally if $n>19$ and there is no $(11,6)$-core, every choice of
nine further points over the same ten anchors gives this exception.
Two such choices differing at one point would give regular
18-gons with centers sharing eighteen sites, hence at least sixteen
common rim vertices. Three determine the circle and one determines
the regular polygon on it, so the sets would coincide. This proves
the theorem at every claimed order.

## Reproduction

Use Python 3.10+ with assertions enabled, standard library only.
Put the two files from [the pinned data directory][data] unchanged
next to `verify.py`, run `python3 -IB verify.py` there and compare to
`replay.txt`. The two SHA-256 digests checked are:

```text
39a9595682162a7e9e5ec48d65c6a1f42210856668349bd4ced5fadf8cd6cc3f  L10.json
0009b7ebf3dce76c4d57d6e4f11688f239736307eed1a6a7b57964b41139b3b6  solutions.json
```
