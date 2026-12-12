# Four isolates: an occupied low flank requires two unsupported sites

**Theorem.** In the nineteen-point exactly-nine-distance counterexample
setting of Erdős–Pach #132 with nine strict hull vertices, six
second-length spoke centers, and a single diameter between centers,
suppose a noncenter has two center diameter partners at mutual
distance below the second length and their junction is occupied.
Then at least two nonvertices have no spoke. This reduces the
511 labels of [1539](../n19-h9-four-isolates-no-step-two-diameter-1539/theorem.md)
to 216 (212 at step one, four at step three). It does not eliminate
either remaining step or replace the flank hypothesis by a bare
strict-gap inequality.

## Equality in the minimum count

Use the notation and tests of
[1536](../n19-h9-six-centers-four-isolates-strict-gap-1536/theorem.md).
The strict hull vertices H have diameter D≤2/sqrt(3). Normalize
the second length to one. There are e unit hull pairs (marks).
The ten remaining sites I have all distances to H at most one;
a unit pair from I to H is a spoke. The six vertices having
spokes are C, the others V. Write Y for the sites in I with
spokes, t=|I−Y|, j for the number of occupied junctions of
successive center disks. Thus t≤b=e+j−10. An occupied junction
has unit distance to its two centers.

Let S(v) be the diameter partners of v, N(v)=S(v)∩C. Let A be
the active hull vertices, Z=H−A, J=Y∪Z. The four members of C
with no diameter partner in C form F. Recall from 1536 the sets
M₀ of hull sides with identical singleton diameter neighborhoods
and E of exceptional members of F which may have minima to Y.
Set k=|M₀|+|E|+|Z|≤3.

For a vertex P with two diameter partners at mutual distance x,
the distance from P into their two closed unit disks is at least
```
        w(x)=sqrt(D²−x²/4)−sqrt(1−x²/4).
```
Equality occurs only at the nearer intersection, by projection
onto the perpendicular bisector. If the two partners are centers
and the junction occupied this distance is attained by the
junction, since the other intersection is farther than one.
For the hypothesized occupied low flank this gives, with m
the minimum,
```
 m < w(1)=sqrt(D²−1/4)−sqrt(3)/2 < .18,
 p=D²−1>m²+sqrt(3)m.
```
Here w is strictly increasing. Thus 1536 gives
```
              5 ≤ k+2t+t(t−1)/2.
```
If t≤1 then t=1, k=3 and **every bound** of its final minimum
count is attained. In particular:

* every M₀ side has length m;
* every active vertex outside F has a minimum to I∪Z;
* every member of E has a minimum to Y, and if Z is nonempty
  its sole vertex has a minimum to F;
* the strictly convex J has all sides of length m.

Call an occupied flank at a vertex of V a **tight witness** when
the pair of centers is in M₀. If one exists, the occupied
junction gives m≤w(m), and the vertex, in A−F, has a minimum to
I∪Z, contained in the two unit disks. Hence
```
 w(m)=m,       p=m²+2m sqrt(1−m²/4)>2m,       m<1/6.       (1)
```
For the middle inequality use m<.18 and for the last p≤1/3.
A further consequence: if Z is empty, every v in A−F with at
least two diameter partners has exactly two, forming an occupied
pair in M₀. Indeed every partner pair has distance x≥m, so the
minimum to I forces w(x)≤m and therefore x=m; by 1536 an
active-active minimum belongs to M₀. The I-site must be at unit
distance from every partner by uniqueness. There are at most
two contacts and they occupy their junction.

## An exposed inactive vertex

Suppose there is a tight witness and Z={z}. Its minimum neighbor
in F is f; let P be any diameter partner of f. At z take the
ray toward f as angle zero. Put q=z−P. By (1) and |q|≤1,
```
 cos angle(q,f−z)=(D²−|q|²−m²)/(2m|q|) ≥ sqrt(1−m²/4).
```
Also |q|≥D−m>sqrt(1−m²/4)>.99 by (1). Choose an exposing unit
normal n at z for H. It has positive dot product with q and
negative dot product with f−z. Reflect so q makes positive angle
α with the zero ray; α cannot be zero. Thus
```
    0<α<asin(1/12),    angle(n)=90°+β,    0<β<α.
```

Both neighbors of z in J belong to Y and are at distance m.
Their rays are in (−180°+β,β) by exposure and are separated
from each other and the zero ray by at least 60°. The more
clockwise ray u (unit length) thus has angle −a with
120°≤a<180°−β. Take a supporting center R of the corresponding
site z+mu, and write v=z−R. Then 5/6<1−m≤|v|≤1, n·v>0 and
```
 cos angle(q,v) ≥ (|q|²+|v|²−4/3)/(2|q||v|)>1/5.
```
Indeed the quotient increases in each length up to one, and
the lower inputs .99 and 5/6 suffice. Hence v has angle γ with
```
 β<γ<asin(1/12)+acos(1/5)<acos(1/10),
```
using n·v>0 to select the side of β. The last comparison
follows by cosine addition (the cosine exceeds .99/5−1/12).
Now 120°<a+γ<180°+acos(1/10), so u·v/|v|<−1/10. But
|v+mu|=1 gives u·v/|v|≥−m/(2|v|)>−1/10. This excludes Z
nonempty whenever there is a tight witness under t=1.

## The only case without a tight witness

The checker repeats the 1536 census and considers **all** labels
with its occupied low flank witness, k=3 and b≥1, before the
additional filters in 1539. For each tight-witness label with
Z empty it finds a violation of the last consequence of (1).
Without a tight witness the only label, in full hull order, has
```
 C=3,4,5,6,7,8        Z empty        E={4,7}
 diameters    03 04 15 16 27 28 38
 marks        02 05 14 17 26 37 48
```
and junctions 34 and 78 occupied.

Use distances in two-digit notation. Noncenters 0 and 2 have
minima to I and their two center partners have occupied
junctions. Thus w(34)=m=w(78), giving 34=78=x. Vertex 4 in E
has a minimum to Y. By step 1 of the local applications in 1536,
its supporting center must be a diameter partner of 0 other
than 4, hence 3. It follows that x≥1−m.

Place 3,8 at (−D/2,0),(D/2,0), with the chain 4 through 7
above the line. The swapped distances x,1 make 4 and 7
reflections, at (−y/2,h),(y/2,h) respectively, with
```
 y=(1−x²)/D ≤ (2m−m²)/D < 2m,
 h=sqrt(1−(D+y)²/4)>2/3.
```
Indeed D+y<1.16+2(.18)−.18²=1.4876. Vertices 5,6 are strictly
above 47 by hull order and in both unit disks about 3,8. The
supporting lines of the disk at 8 through 4 and the disk at
3 through 7 bound this part of the lens: both vertices have
abscissas strictly between those of 4,7. The first and last
edge slopes on 4,5,6,7 therefore lie between ±(D+y)/(2h).
By strict convexity the directed edges turn monotonically
clockwise between those two directions: the interior angles
of the convex quadrilateral at 4 and 7 are acute, and its
turns at 5 and 6 sum to the sum of those two acute angles.
Hence every edge has horizontal projection at least h times
its length. This gives y≥3hm>2m, impossible.

## Replay

The proof above works for any b≥1, but discards a label here
only if b=1 and the occupied low flank is present. Combine
with 1539's previously checked modes by the same relabeling
test; no interval step is new. In the 511 labels, the exposed
vertex, empty-Z pivot test and exceptional lens respectively
remove 280, 14 and one.
```sh
python3 -B verify.py | diff -u replay.txt -
```
