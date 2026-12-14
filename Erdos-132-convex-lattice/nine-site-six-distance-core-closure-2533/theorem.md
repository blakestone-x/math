# Nine-site to ten-site closure inside planar sets with at most nine distances

A \((u,v)\)-core is a subset of \(u\) distinct sites determining at most
\(v\) positive distances. Count multiplicities on unordered pairs.
Call a distance rare if its multiplicity is at most the order \(n\)
of the entire set.

**Theorem (computer-assisted).** For every planar set of order \(n\ge19\)
with at most nine positive distances, existence of a \((9,6)\)-core
is equivalent to existence of a \((10,6)\)-core. The latter need not
be chosen to contain the specified nine sites.

In particular, [2521][ten] gives the following **full classification
counts up to similarity**, including reflections, for the class with
a \((9,6)\)-core:

| order | 8 distances, 4 rare | 9 distances, 5 rare | 9 distances, 8 rare |
|---|---:|---:|---:|
| 19 | 1 | 53 | 1 |
| 20 | 0 | 6 | 0 |
| 21 | 0 | 1 | 0 |

There are no others. Equivalently the class consists of the
\((11,6)\)-core class from [2517][eleven] and the regular 18-gon
with center. These descriptions are unmarked: they do not count
choices of the nine sites.

**Cover corollary.** At exactly nine distances and fewer than five rare
distances, the union of **any three** distance graphs has vertex-cover
number at least \(n-8\), for \(n\ge19\). At exactly eight distances and
fewer than four rare distances the same bound holds for any two.
Otherwise deleting a smaller cover leaves at least nine sites using
at most six distances, contrary to the table. This necessary condition
does not settle [Erdős–Pach #132](https://www.erdosproblems.com/132).

[ten]: https://github.com/blakestone-x/math/blob/94b13d53eca54c136a0f197e276143a1298b4cc6/Erdos-132-convex-lattice/ten-site-six-distance-cores-2521/theorem.md
[eleven]: https://github.com/blakestone-x/math/blob/06a5fb76cfcd5cb7ca06be5b000cbeac1cdd7498/Erdos-132-convex-lattice/eleven-site-cores-in-nine-distance-sets-2517/theorem.md
[flex]: https://github.com/blakestone-x/math/blob/64740c17dd1b5b6c1e481d844e96d7e17c6c80fb/Erdos-132-convex-lattice/flexible-nine-site-six-distance-cores-2528/theorem.md
[nona]: https://github.com/blakestone-x/math/blob/4e77e80fc65aa0a3f40e94935b3f6d20f1400f9a/Erdos-132-convex-lattice/regular-nonagon-sharp-rigidity-2531/theorem.md
[ac]: https://hexagonmath.org/pdf/2610.00534v3#page=13
[pat]: https://github.com/alonamit1729/planar-distance-sets/blob/c2b14bc8c617fbcb1ef8eea993b1185acc4d5642/seven-distances/certificates/L9.json
[sol]: https://github.com/alonamit1729/planar-distance-sets/blob/c2b14bc8c617fbcb1ef8eea993b1185acc4d5642/seven-distances/fifteen/solutions9.json

## 1. Input and reductions

The reverse implication is immediate by dropping a site. To prove the
forward implication choose nine anchors as in the hypothesis, together
with any ten other sites. It suffices to extract some \((10,6)\)-core
inside those nineteen, so the computation is independent of the full
order. Throughout, a label is a **squared** positive distance.

We use the nine-site classification of [Amit–Claude v3, Proposition
18][ac] and its [pattern table][pat] and [solution data][sol] as
inputs, including exhaustiveness of the algebraic tuples, defining
irreducible polynomials and flexible parametrizations. We do not
reprove this catalogue or use its seven-distance extension conclusion.
There are 635 patterns (zero-based numbering, pairs ordered
lexicographically). The 633 rigid ones have 637 tuples counting each
defining number field once, not separately counting embeddings.
Use all tuples, without requiring all their embeddings to be feasible.

* In row 97 the cycle \(0,5,7,1,6,4,2,3,8\) acting by one shift
  preserves every label, checked directly. Thus this permutation is
  induced by a Euclidean isometry: images of three noncollinear anchors
  define one, and trilateration gives every other image. Such anchors
  exist since nine collinear points force at least eight distances.
  This isometry fixes the centroid and has order nine, so is a rotation
  with orbit the regular nonagon. By [2531][nona] the nineteen sites
  are the full regular 18-gon with its center. The nine original
  vertices with the center use only five labels.
* For the flexible rows 124 and 520, [2528, §1][flex] restricts the
  parameters respectively to \(-7,-6,0,1\) and
  \(-2,-1/2,1/2,2\), in its triangular coordinates. Use the
  exact squared lengths from its formulas, checked against the rows.
  The existence of a ten-site core does not follow just from the
  rarity count there; we test it here.
* For all other rows use every tuple in the solution data. The table of
  anchors \(P_0,\ldots,P_8\) supplies \(D_{ij}=|P_i-P_j|^2\)
  in \(K=\mathbb Q[T]/(f)\), with zero diagonal. The monic
  defining polynomial and field elements have coefficients in
  ascending order. For rational data use \(f=T\). This same
  notation applies to the eight rational instances above.

Let \(O\) be the set of old labels, \(k=|O|\in\{4,5,6\}\),
\(b=9-k\). We adapt the simultaneous reduction and lifting arguments of
[2521][ten] and [2528][flex]. The new issue at \(k=4\) is a site with
**no** old contact, not necessarily equidistant from three anchors.

## 2. Positions and defining equations

Put \(P_0=0\). The dot products \(G_{ij}=(D_{0i}+D_{0j}-D_{ij})/2\)
supply a two-vector basis \(P_u,P_v\) with metric matrix
\[
 M=\begin{pmatrix}A&B\\B&C\end{pmatrix},
 \qquad \Delta=AC-B^2\ne0 .
\]
The basis is chosen invertible even after reduction (§3). Recover
each \(P_i\) as \(M^{-1}(G_{ui},G_{vi})^\top\).
Check all squared distances in \(K\) and in reduction. Write
\(g(e)=\langle e,e\rangle\) for the form with matrix \(M\).

An added point \(X\) has at most \(b\) distinct new labels among
its nine contacts. Enumerate the following generators.

1. Three equal contacts force the circumcenter of a noncollinear
   triple. Solve its two linear bisector equations.
2. Two or more old contacts allow us to choose two circles centered at
   distinct anchors with prescribed old squared radii \(r,r'\in O\),
   including equal radii.
3. If neither applies then the number of old contacts is at least
   \(9-2b\), so \(k\le5\). With one old contact at \(P_a\) there
   are eight other contacts and at most five distinct new labels.
   Thus some two of those contacts agree. Use the old circle and the
   bisector of those two anchors.
4. With zero old contacts and no triple, necessarily \(k=4\), and the
   nine contacts split into four disjoint pairs and a singleton. The
   three remaining four-label tuples (rows 61, 123, 330) have **no
   four coincident bisectors**. Indeed the code projectively normalizes
   all 36 rows
   \[
    (2M(P_j-P_i),D_{0j}-D_{0i})
   \]
   in reduction, and checks maximum multiplicity strictly below four.
   Normals remain nonzero since \(D_{ij}\) stays nonzero, so any
   actual coincidence would persist. Hence at least two of the four
   bisectors through \(X\) are distinct and independent. Try all
   independent pairs. This case does not require a circle generator.

For a circle generator write \(e=P_j-P_i=(u,v)\), \(L=g(e)\),
\(Je=(-Bu-Cv,Au+Bv)\). Then \(Je\perp e\) and \(g(Je)=\Delta L\).
Set \(a=i,\ H=r-r'+L\) in case 2; use \(H=D_{aj}-D_{ai}\) in
case 3. In both cases the solutions are
\[
 X=P_a+t e+\xi Je,\qquad t=H/(2L),\qquad
 \xi^2=h=(r/L-t^2)/\Delta .
\]
Both signs are used; a tangency gives one point. The defining linear
equation is \(2\langle X-P_a,e\rangle=H\).

## 3. Simultaneous residue computation

For each \(f\), find a prime \(100003\le p<150000\) with
\(p\equiv3\bmod4\) and a root of \(f\) in \(\mathbb F_p\)
by direct search. Use that evaluation for reduction. All data
denominators are invertible, \(O\) and zero have distinct residues,
and \(\Delta\) is a unit. In each of the following checks, zero in
reduction is required to be zero in \(K\):

* \(4Lr-(r-r'+L)^2\) for all \(r,r',L\in O\);
* \(4D_{ij}r-(D_{aj}-D_{ai})^2\) for all distinct \(a,i,j\)
  and \(r\in O\) when \(k\le5\);
* all two-vector determinants of anchor differences when \(k=4\).

The first expression is four times a triangle Gram determinant and
therefore safeguards case 1. The last safeguards case 4 because \(M\)
stays invertible. The circle tests safeguard \(4L^2\Delta h\), so
every nontangent generator retains two distinct branches.

More formally use the ring \(\mathbb Z_{(p)}[T]/(f)\) localized at
the kernel of evaluation. All generator divisions are by units
there. Adjoin the finitely many required square roots inside an
algebraic closure of \(K\). This is a finite integral extension;
the maximal ideal extends to a proper ideal by Nakayama's lemma.
Reducing modulo a maximal ideal above it gives one **common**
map to an algebraic closure of \(\mathbb F_p\). Any real realization
of the anchors and further points can be transported back by an
extension of its field embedding before this step; no order or
positivity from a conjugate realization is used. All square roots
map into \(\mathbb F_{p^2}=\mathbb F_p[\mathrm i]\) with
\(\mathrm i^2=-1\). Raising a radicand to \((p+1)/4\) gives a
square root of it or of its negative; in the latter case multiply
by \(\mathrm i\). Try both signs at every generator. Equal
labels necessarily remain equal under the common map.

## 4. No collapse of sites and no spurious anchor equalities

Test each generated residue position with at most \(b\) nonold
contact residues, including anchor positions provisionally. Write
\(d_i\) for the nine contact residues and call \(i\) a hit if its
residue belongs to the image of \(O\cup\{0\}\), writing \(s_i\)
for the unique lift in that set. Impose the tentative equations
\[
 2\langle X,P_j-P_i\rangle=D_{0j}-D_{0i}+c,\quad
 c=\begin{cases}0& d_i=d_j,\\ s_i-s_j&i,j\text{ hits}.\end{cases}
\]
Include only specified rows; the two prescriptions agree in overlap.
There is at least one row from any generator. We verify rather than
assume the apparent coincidences.

* If two rows are independent in reduction, solve in \(K\).
  The code checks the same position after reduction and directly
  verifies every contact equality and prescribed hit in \(K\).
  (The exact contact count equals the residue count and the
  reductions agree entry by entry.) This solution satisfies the
  equations of every possible actual defining generator: genuine
  equalities and hits are among the tested rows. For an independent
  linear system it is the only solution; for a circle system its two
  signs, if distinct, remain separated under reduction. Thus an
  actual lift with this residue must be this very position.
* Otherwise the code verifies a hit exists and all tentative normals
  are proportional in \(K\). Cases 1 and 4 cannot be defining systems
  by §3. Use the first row \(2\langle X,e\rangle=h_0\) and the
  first hit \(P_a\) with radius squared \(r=s_a\); take the
  preceding circle formula with \(H=h_0-2\langle P_a,e\rangle\).
  For \(Z=P_a+te\), the constant and linear coefficients in \(\xi\)
  of contact \(i\) are
  \[
     g(Z-P_i)+h g(Je),\qquad 2\Delta\det(e,Z-P_i).
  \]
  At \(h=0\) set the latter coefficient to zero. The verifier tests
  equality of coefficient pairs for all equal-residue contacts and
  the pair \((s_i,0)\) for every hit. It also checks every hit
  anchor lies in \(P_a+Ke\). Thus both formal solutions satisfy
  every possible actual defining circle system. When distinct they
  exhaust it; when coincident all those systems are tangent there
  as well, since the parallel defining lines share the solution
  and every hit center is on the perpendicular there. Again the
  corresponding generator signs stay separated in reduction.
  In the tangency case the code records the exact lifted position
  after checking its residue.

Consequently no distinct sites in an actual configuration can
collapse. A residue equal to an anchor is checked to lift to that
anchor, so remove those positions. Every remaining contact
partition, including hits, is exact for any actual lift. If at
most \(b-3\) new labels occur at one further site, that site with
all nine anchors already uses at most six labels. Discard it in
a search for **absence** of any ten-site core.

## 5. Unmarked terminal test

Enumerate increasing subsets of ten surviving positions. Maintain
the union of all nonold label residues among contacts to anchors
and to one another. Prune at size above \(b\), or insufficient
remaining sites. For every terminal subset the code checks no
pair has residue zero, and either:

* there are nine residue labels, so there can be no merger among
  actual positive labels (there are at most nine); or
* there are eight, every position was recovered explicitly in
  \(K\) in §4, and recomputation in \(K\) also yields eight labels.

Thus for any actual configuration the terminal color partition
on the 171 pairs is the true one. If it has \(d\) colors, try
all choices of \(d-6\) colors and test whether their edges admit
a vertex cover of size at most nine. The recursive test is exact:
one endpoint of an uncovered edge must be used; try each and
remove all incident edges. Such a cover is equivalent to a
\((10,6)\)-core, which may omit some of the anchors. All terminal
subsets have such a cover. This is an upper search, not a claim
that all residue positions are real.

The 636 rigid tuples tested comprise \(3,52,581\) with
\(4,5,6\) old labels respectively. The maximum bisector
multiplicities for rows \(61,123,330\) in reduction are \(2,3,3\).
The audit totals below add counts across tuples; positions are
deduplicated within each tuple only. Checked includes the anchors;
retained is after excluding anchors and immediate cores.

| inputs | generated positions | checked | retained | 8-label leaves | 9-label leaves |
|---|---:|---:|---:|---:|---:|
| rigid except 97 | 1,033,545 | 26,959 | 19,142 | 21 | 4,038 |
| 124 | 9,820 | 148 | 100 | 0 | 0 |
| 520 | 6,988 | 148 | 112 | 0 | 264 |

Thus the reduction excludes all nineteen-site failures of the
forward implication, completing the proof.

## Reproduction

With Python 3.10+ (standard library; assertions enabled), place the
raw pinned [L9.json][pat] and [solutions9.json][sol] next to the verifier
and run `python3 -IB verify.py`. Compare the output with `replay.txt`.
The verifier checks the two SHA-256 digests:

```text
3a7bb14d49d597d6a7a6824e99582a7acf3008ac24f8557e169463875c65b49d  L9.json
0e7088ce81a0f313a44b77cfcf09688c2b7ada618068b8e285f4e265a596feb2  solutions9.json
```
