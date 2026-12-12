# Fifteen spokes with one sterile center: excluding three inner nonvertices

**Theorem.** In a nineteen-point exactly-nine-distance counterexample
to Erdős–Pach #132, suppose the seven strict hull vertices H are all
diameter-active. Suppose exactly five pairs in H and exactly fifteen
spokes from H to the remaining twelve sites I have the second-largest
length d. Assume one hull center is sterile (no spoke). Then I has at
least ten strict vertices of its own convex hull.

This excludes only the three-nonvertex stratum; it does not exclude
the cases of zero, one or two inner nonvertices.

## Setup

Write D for the diameter of the full configuration and R for that
of I. With the notation of the
[spoke bound](../n19-h7-spoke-bound-1234/theorem.md), the six
nonsterile centers have six short arcs. If t sites are unsupported
and j junctions are occupied, 15=12-t+j, so t<=3. Every supported
site is strict in I. If exactly three sites N of I are nonvertices,
then t=3 and all six junctions are occupied. The three remaining
supported sites S are single contacts, necessarily smooth. Neither
S nor N can meet an R-pair. Thus the R-graph is on the six
junctions B, and the nine sites S union B are strictly convex.

### Nine circular sites with at most six lengths

We use the following small adjustment to Lemma B of the
[nine-site proof](../n19-h6-four-hull-cycle-1216/theorem.md).
Nine such circular sites cannot occur in I even if the three
additional sites are not strict. The earlier Kneser and grid
arguments apply unchanged on grids of order 10 through 13: a
tenth site on the circle is forbidden by the
[ten-circle cap](../n19-nine-circle10-1022/theorem.md) and at most
a center is available off it.

On the full nine-grid the earlier argument allowed three additional
**noncentral** sites. Here we also insert the center explicitly.
In the specialized coordinates (w^i,w^(−i)) modulo 1009, w of order
nine, the four old squared distances are distinct and exclude 0
and 1. The squared distance is the product of coordinate differences.
A noncentral extra site has at most three new distances, each occurring
at most twice on the grid. At least three grid anchors therefore have
old squared radii. As in Lemma B, solve from every triple and old
assignment by subtracting the equations, with determinants checked
invertible. This places a genuine candidate in the cyclotomic field
and permits reduction. A grid residue would force the same three
actual old radii and hence the actual grid site, impossible. The
center residue cannot occur for such a candidate either, because
its radius is 1. The checker recovers 27 possible nongrid residues,
adjoins the center (0,0), and tests triples **with repetition**
including all mutual distances. Only the triple of three centers
fits the budget of three new residues, impossible for distinct sites.

Consequently I determines all seven lower lengths: otherwise its
nine strict sites have at most six lengths and Lemma A of the
linked proof makes them circular. If they have six, all three extra
sites qualify with zero exceptions. Thus R is the third-largest
global length.

## Reducing the junction graphs

Label the sterile center H_6 and the others H_0,...,H_5 cyclically.
Use B_i for the junction of H_{i-1},H_i, indices modulo six.
Enumerate all 599 nonempty meeting-or-crossing graphs of R-pairs
in this cyclic order. For the outer masks reuse the 167 candidates
from the [one-sterile proof](../n19-h7-sterile-sixteen-spokes-1250/theorem.md);
their generation uses only the hull, activity, fan, sterile and
diagonal tests, not the inner contact count.

Apply the good-center test against nonsterile partners only: if
B_i and B_{i+1} share an R-neighbor, H_i has no nonsterile d-partner
and its nonsterile D-partners must contact that R-neighbor. This is
the [two-pair projection](../n19-h7-two-pair-alignments-1237/theorem.md).
For a nonside R-pair of junctions apply the diameter transfer to
both outgoing centers and both incoming centers. Even if the other
end of a center's list is R-inactive, the two opposite-side tests
hold by strict convex order and the cap argument, exactly as in the
[three-pair reduction](../n19-h7-three-pair-strata-1243/theorem.md).
No transfer is used for a side.

These tests exclude 508 inner graphs. In 89 further cases there is
an independent four-set T among B with each of the two sites of B
outside T having at most two R-neighbors in T. Take W consisting
of T, S and any two of N. It has at least seven strict vertices
and at most six lengths. If six, the two sites B minus T are
qualified extensions (the only outside length is R), and each
preserves strict convexity of T union S. Thus Lemma A gives eight
or nine strict vertices in W, all circular. Nine is impossible by
the grid argument above. If eight, the relaxed seven-of-eight
support test of the three-pair reduction forces both extensions
onto this circle, impossible. For this application only the stated
two strict extensions are needed: among the eight circular vertices
at least the seven T union S are strict in I. No claim is made
about the third outside site, the unused member of N.

Two inner masks remain. For 03 14 15 25 the only outer row has
```
 D-pairs: 03 04 14 15 25 26 36
 d-pairs: 02 05 16 35 46.
```
Use the [path-order lemma](../n19-h7-two-pair-path-order-1245/theorem.md)
on 3,0,4,1,5 in H. The three flanks 34,01,45 are below d and
their occupied junctions are B_4,B_1,B_5. Both junction distances
are R. The three-edge chords 13 and 05 are both at most d, so must
be equal by that lemma. Only 05 is marked d, a contradiction.

## The opposite matching

It remains to exclude 03 14 25, a perfect matching on B. This part
only uses the inner distances, strictness of S union B and the
ten-circle cap. In particular it does not presume any symmetry of
the junction coordinates.

Choose one endpoint per edge and take the nine-set W consisting of
these three endpoints, S and N. Among the eight transversals take
one maximizing the number k of distances in W. It has k<=6 since
W omits R. Each chosen endpoint z is a strict vertex of W, and
replacing it by its mate produces another transversal. Hence the
mate has only old distances to W minus z in either of these cases:

* k=6, since W then uses all lengths of I below R;
* deleting z leaves k distances, by maximality of k.

In both cases its distance to z is strictly greater than the old
maximum. When k<6 and deleting z lowers k we leave this possible
endpoint unrestricted.

### Rigid labels

Use the [Amit–Claude v3](https://hexagonmath.org/pdf/2610.00534v3)
nine-site classification, Section 8.2 and Proposition 18, and the
[g7-v3 tables](https://github.com/alonamit1729/planar-distance-sets/tree/g7-v3/seven-distances).
The exact arithmetic in `mates.py` is adapted from batch 1237.
It isolates real roots to width at most 10^(-35), bounds all
squared distances outward at an integer scale divisible by 10^21,
certifies coincident lines by polynomial remainders and checks
nonzero orientation signs in twice-dot-product coordinates. The
strict vertices are the sites on a supporting line with another
site, excluding all middle points of collinear triples.

For each possible strict endpoint z subject to the old-distance
rule, choose the first three other strict vertices i,j,l. They
are noncollinear. Enumerate the k³ old squared radii r,s,t to
these anchors. An assignment already realized in W is impossible
by uniqueness of trilateration. With squared distances D_xy write
```
 A=D_ij, B=D_il, U=A+B-D_jl, det=4AB-U²,
 p=A+r-s, q=B+r-t, M=2Bp-Uq, L=2Aq-Up.
```
Require Mp+Lq=2r det. For x in W and v=D_ix, the squared distance
to x times det equals
```
 (r+v)det - M(A+v-D_jx) - L(B+v-D_lx).
```
Require possible positivity, overlap with an old squared length
times det for x other than z, and the possibility of exceeding
the old maximum times det for x=z. All interval tests reject
only certified impossibilities.

In the invertible map of twice-dot-products along ij,il from i,
the proposed mate has coordinates (p,q). It must be possible to
keep six strict vertices of W including z strictly convex together
with the mate, since the original strict nine in I include S and
all six matching endpoints. Try every such six-set. Reject an
exactly collinear triple or a point for which every line to
another point has certified sites on both sides.

If h>=8 strict vertices of W are certified circular, at most 9-h
mates can be on that circle. Certify circularity by the vanishing
remainder of (a+b-c)²-4ab for the three opposite squared-length
products on a quadruple with three noncollinear anchors. Nonzero
remainders are not used as proof of noncircularity. Discard these
certified circular assignments and accordingly require only
3-(9-h) possible indices z. Otherwise require three. Unrestricted
endpoints always count as possible.

Of 814 rigid root labels, three have nonpositive lengths, 457 have
fewer than six strict vertices, and 352 fail the individual test.
The two remaining labels each have k=6, do not use the circular
allowance, and have exactly three possible indices, each with one
assignment.

* Pattern 34, endpoints 0,5,6: two mates have identical ordered
  assignments on the same triple, impossible.
* Pattern 546, endpoints 0,2,3: test the three mates simultaneously
  with each of the four potential six-sets of old strict sites
  containing the endpoints. None passes strict support. The checker
  uses one common twice-dot-product map along the first three
  strict vertices u,v,w of W. For a mate with computed squared
  radii h_x its v-coordinate is D_uv+h_u-h_v, and likewise for w.

### Flexible patterns

It remains possible that a maximizing W is flexible. In patterns
124 and 520 every deletion preserves all k lengths, respectively
five and six. Replacing any endpoint gives another maximizing
nine-set, hence not rigid by the preceding test. It must have the
same flexible pattern, as the two have different k. The overlap
on eight sites identifies their pair colors up to a bijection.
The checker tries every deleted index and all eight-site maps,
extending an injective color assignment as pairs appear. On each
pattern all 108 such bijections also identify the deleted vertex's
distances to every common site. Thus z and its mate have identical
radii to the common eight, including a noncollinear triple, again
impossible.

## Replay and scope

Use Python 3.10+ and SymPy 1.14 with assertions enabled. The first
script imports batch 1250; its initial output is the earlier replay.
For the second obtain the original pinned tables (hashes checked):
```sh
python3 junctions.py
base=https://raw.githubusercontent.com/alonamit1729/planar-distance-sets/g7-v3/seven-distances
curl -fsS "$base/certificates/L9.json" -o L9.json
curl -fsS "$base/fifteen/solutions9.json" -o solutions9.json
python3 mates.py
```
Indices in the classification are zero-based. See `receipt.txt`.
No completeness assumption on seven-distance twelve-site examples
is used. This proof excludes m=3, not every fifteen-spoke mask.

