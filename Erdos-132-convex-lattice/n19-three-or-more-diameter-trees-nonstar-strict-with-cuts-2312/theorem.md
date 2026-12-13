# At least three diameter trees including a nonstar: a strict-gap obstruction with cuts

**Theorem.** Let nineteen distinct planar sites have a diameter
forest with $L\ge3$ nontrivial components, at least one of them
not a star. Count a single edge as a star. Suppose there are at
least nine active sites (diameter endpoints). Normalize the
second-largest distance to one, assume that a pair of diameter
isolates has length one (a **cut**), and write $m,D$ for the
minimum distance and the diameter. If
$$
                       m<w:=\sqrt{D^2-1/4}-\sqrt3/2 ,
$$
then either the unit distance or the minimum occurs on at most
nineteen unordered pairs. In particular two different distances
occur on at most nineteen unordered pairs each.

The key is to count **unmatched** sites with a unit support.
Each matched double requires its own pivot in the diameter
forest, but each unmatched site costs a possible minimum pair.
Together these constraints force a single seven-vertex path
of minimum edges to span a cut. The remaining diameter directions
make the path too short.

Earlier results such as
[2157](../mixed-diameter-hinges-and-stars-2157/theorem.md),
[2172](../three-components-two-hinges-2172/theorem.md) and
[2180](../three-components-one-hinge-2180/theorem.md)
apply to specified mixtures of stars and four-vertex paths at
general orders; [2081](../high-deficit-arbitrary-diameter-forests-2081/theorem.md)
uses a condition on the third distance. Here we allow all
nonstar tree shapes and avoid a third-rank assumption, at the
stated fixed order and with a strict gap and a cut. The all-star
results [2086](../diameter-star-forests-all-deficits-2086/theorem.md)
and [2183](../three-diameter-stars-low-deficit-2183/theorem.md)
are separate; no unit-or-minimum conclusion for them is asserted
here.

## 1. Original and retained counts

Let $a$ be the number of active sites in the original set, so
$9\le a\le17$ by the cut. The $a-L$ diameter pairs are rare.
Suppose $\mu(1),\mu(m)\ge20$, where $\mu$ denotes multiplicity
on unordered pairs. Square brackets around conditions denote
indicators. Define
$$
 R_j=1+\text{number of edges in a longest path of tree }j,
 \qquad R=\sum_{j=1}^L R_j,\qquad u=a-R .
$$
In particular $R$ counts retained **vertices**, not edges.
Also write
$$
 d=\#\{j:R_j\ge3\},\qquad e=\#\{j:R_j=3\}.
$$
Thus $d$ counts components with at least two edges, while
$d-e$ counts the nonstars. We have $d-e\ge1$, $R\ge2L+2\ge8$
and $u\ge0$.

Use [1960 §§1–2](../unit-cut-diameter-component-ledger-1960/theorem.md)
on the **original** set. We recall how the count of repetitions
there is identified with $u$. Each active is strictly exposed
by a diameter disk at a mate. Cut endpoints are strictly exposed
by a unit disk at a cut partner. A cut crosses all diameters and
all disjoint unit pairs. Take the two chains of active sites
between the ends of a fixed cut, both ordered forwards around the
hull. Diameters give cells in these two lists, ordered
coordinatewise since disjoint diameters cross by strict diagonal
sum. Every index occurs. Each step advances one or both indices
by one. There are $L$ simultaneous steps per half-period: one between successive components and one at
the wrap interchanging the lists. Indeed a simultaneous step
starts a disjoint component while a single step adds an edge
with one shared endpoint. These simultaneous steps, the
**jumps**, each pair two gaps between active sites.

A pivot is an active site of diameter degree at least two. Each
maximal run of like single steps lists the mates of a pivot. An
intermediate mate occurs only once, so it is a leaf. Setting
aside the intermediate mates leaves each pivot with two mates,
and hence each component becomes an induced path on its original
pivots plus two end leaves. For a component consisting of an
edge there is simply nothing to set aside. In each component a
longest path has exactly the pivots as internal vertices: the
retained path achieves this and no longer one is possible.
Thus the retained sizes are $R_j$, with **$R-2L$ pivots** in
all. A pivot of degree $h$ gave $h-1$ consecutive single steps
in the original list, with $h-2$ repetitions. These count just
the intermediate leaves, so the straight-step defect of 1960
is exactly $u$. No site is removed from any multiplicity.

Take one diameter in each of three components. Two directions
modulo $\pi$ differ by at most $\pi/3$. Orient their diameter
vectors at that angle. Exchanging heads preserves the sum vector
of norm at least $\sqrt3D$ and gives two lengths at most one
because the components differ. Hence
$$
                         D\le2/\sqrt3<1.16.                    \tag{1}
$$

## 2. Paying for unmatched doubles

Among isolates write $B$ for the sites with a unit partner,
$C\subseteq B$ for the cut endpoints, $E=B\setminus C$, and
$I$ for the unsupported sites. Put
$$
 i=|I|,\qquad b=|B|=19-R-u-i,\qquad c=|C|.
$$
These count all such sites, including hull vertices. A support
is a unit partner. Each site of $E$ has one or two supports, all
active, by the local degree bound of
[1030](../second-distance-local-degree2-1030/README.md)
(the cut supplies at least two isolates). Let $j$ count **all** sites of $E$
with two supports, called doubles. Let $1\le r\le L$ count jumps containing
cuts. Each cut joins the two gaps of just one jump by 1960,
and $c\ge2r$.

The original-set counts of 1960 give at most
$a-d-u-2r=R-d-2r$ active units, at most $4r$ active-to-cut-site
units (the first and last contacts on each shore), and at most
$c-r$ cuts. Every active unit is included, even if incident to
an intermediate leaf. Thus
$$
 20\le\mu(1)\le(R-d-2r)+4r+(c-r)+(b-c+j),
 \qquad 1+u+i+d-r\le j\le b-c .
$$
In particular
$$
 2(u+i)\le18-R-d-c+r\le17-R-d.                               \tag{2}
$$
If $R\ge9$, then $2(u+i)\le7$ by $d\ge1$. If $R=8$,
then $2(u+i)\le8$ but $u\ge1$. Thus always $i\le3$ and
$2\le b\le10$.

Let $\varepsilon$ count minimum pairs in $A$, the full active set.
The local pair estimates of
[2106 §1](../minimum-distance-rarity-supported-forests-2106/theorem.md)
apply to a forest with $D<5/4$ before imposing sibling separation:
only leaves at a common pivot can be at distance at most $w$.
They use Ptolemy or projection for sites without a common mate,
and a three-edge path if a pair with a common mate includes
a nonleaf. Thus minimum pairs in $A$ join leaf siblings, and only
consecutive leaves at any one pivot can be minimum, by chord
increase on their short arc. Here all mate rays at a pivot
lie in a sector of width at most $\pi/3$, since the pivot is
strictly extreme and every chord has length at most $D$.

For a component with $R_j\ge4$, its two endpoint pivots are
distinct and both have leaves. Its leaf count is two plus its
number of omitted leaves, so subtracting at least two nonempty
lists bounds the sibling minimum count by its omitted count.
For $R_j=3$ the leaves all have one pivot, costing at most
one more than the omitted count. For $R_j=2$ there is no
sibling pair. Consequently
$$
                         \varepsilon\le u+e .                \tag{3}
$$

Apply case (a) of the
[mixed theorem of 2221](../strict-gap-matched-seam-geometry-2221/mixed.md)
to the full set: there are at least three nontrivial components, (1) holds
and $m<w$ by assumption.

* The $q$ minimum pairs between $A$ and $B$ form a matching.
  Every support of a matched site in $B$ must be a diameter
  mate of its matching active. A cut site has an inactive
  support, so $q\le b-c$. Write $v=b-c-q$ for the number of
  unmatched sites of $E$. At least $j-v$ doubles are matched;
  their matching actives are distinct pivots. Therefore
  $$
                             j-v\le R-2L .                   \tag{4}
  $$
* The minimum graph on $B$ has maximum degree two and no cycle
  of order at most eleven. Since $2\le b\le10$, it is a union
  of $k\ge1$ paths (including isolated sites), with $b-k$ edges.
* The number of minimum pairs between $I$ and its complement
  is at most $3i-\tau$, with $\tau$ the minimum vertex-cover
  size inside $I$ for that distance. On at most three vertices
  the internal edge count minus $\tau$ is at most $[i=3]$
  (only a triangle can give positive difference).

Adding the minimum counts gives
$$
 \begin{aligned}
 20&\le\mu(m)\le \varepsilon+q+(b-k)+3i+[i=3]\\
   &\le u+e+(b-c-v)+(b-k)+3i+[i=3],\\
 2R+u+c+v+(k-1)&\le17+i+e+[i=3].
 \end{aligned}                                                 \tag{5}
$$
The pivot bound (4) and unit budget imply
$$
               v\ge j-R+2L\ge1+u+i+d-r-R+2L.
$$
Substitute this **lower** bound on unmatched sites into the
left side of (5). After cancellation of $i$ we get
$$
          R+2u+2L+(d-e)+(c-r)+(k-1)\le16+[i=3].              \tag{6}
$$
In particular we have not assumed that all doubles are matched,
or that an unmatched double can be discarded for free.

## 3. Equality leaves only two component lists

Since $R+2u=a+u\ge9$, $L\ge3$, $d-e\ge1$, $c-r\ge r\ge1$
and $k\ge1$, the left side of (6) is at least $9+6+1+1=17$.
Equality is forced throughout:
$$
     a=R=9,\quad u=0,\quad L=3,\quad d-e=1,\quad
     c=2,\quad r=1,\quad k=1,\quad i=3 .
$$
All components are actual paths, because $u=0$. Exactly one has
at least four vertices. In decreasing order their sizes must be
$(5,2,2)$ or $(4,3,2)$. In either case $b=19-9-3=7$, and
the minimum graph on $B$ is one path on all seven vertices.
The two cut endpoints belong to $B$, so the triangle inequality
along their subpath gives
$$
                              1\le6m .                          \tag{7}
$$

Choose four disjoint diameters: the two terminal edges of the
nonstar path and one edge from each other component. In cyclic
order of their directions modulo $\pi$, at least three gaps
are between components, since only the two terminal edges can
be from the same component. For a gap $x$ orient the vectors
at that angle. After exchanging heads the sum has length
$2D\cos(x/2)$. Across components each exchanged length is at
most one. Within the same component at most one can equal $D$,
since two would give a four-cycle. This allows the possible
extra diameter link in the four-vertex path; an induced matching
of four is **not** assumed.

Put $\alpha=\arccos(1/D)$ and
$\beta=\arccos((1+1/D)/2)$. Every gap is at least $2\beta$,
and between components at least $2\alpha\ge2\beta$. Thus even
counting only two between-component gaps at the stronger rate,
$$
                          4\alpha+4\beta\le\pi .
$$
At $D=9/8$ the cosine of $\alpha+\beta$ is
$(136-\sqrt{595})/162<112/162<1/\sqrt2$, and the angles
increase with $D$. Therefore $D<9/8$. But
$w^2+\sqrt3w=D^2-1$ gives
$$
                   6m<6w<\frac{6(D^2-1)}{\sqrt3}
                           <\frac{6\cdot17}{64\sqrt3}<1 .
$$
This contradicts (7) and proves the theorem. $\square$

## Reproduction

The proof is analytic. The optional [diagnostic](verify.py)
enumerates all nonincreasing lists $(R_1,\ldots,R_L)$ with
$3\le L\le8$, parts at least two, largest part at least four
and sum at most seventeen. It allows every original excess
$u$ with $9\le R+u\le17$, every $i$ leaving at least two
supported isolates, every $r,c,j$ in the unit bounds, every
$v$ satisfying (4), and all $1\le k\le b$,
$0\le\varepsilon\le u+e$. The two integer rows before the directional test have
$(j,v,q)=(4,1,4)$ and $(5,2,3)$ respectively. They are not
realizability claims. The [replay](replay.txt) also checks the
direction-color counts and numerical bounds by rational arithmetic.

Run `python3 -IB verify.py | cmp - replay.txt` here with assertions.
This diagnostic is not formal proof-assistant verification.
Linked inputs were read at
[commit dbc4137](https://github.com/blakestone-x/math/tree/dbc4137f03d35c208495fb8eb2623bcbf4227971/Erdos-132-convex-lattice).
