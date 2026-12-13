# When regular even diameter endpoints force a strictly higher third rank

Let n distinct planar sites have second-largest distinct distance one.
Assume that their exact set A of diameter endpoints is a regular even
k-gon, k≥4. Let its center be zero, its radius R>1/2 and put θ=π/k,
a=R cos θ, b=R sin θ. The largest polygon chord below the diameter
is x=2a. Suppose x<1 and the second-largest distance occurs more
than n times.

**Theorem.** Write K for the intersection of the closed unit disks
at A, and
```
            r = √(1−b²)−a.
```
Then r≥1/2. In the strict case r>1/2 the third-largest distance d
satisfies **d>x**. More precisely, there is a nonjunction boundary
site X of K incident with a unit pair outside A, and for every such
X its second-farthest active distance lies strictly between x and one.

This excludes all active-active pairs at the third rank in that
case. It does not bound the total third multiplicity.

## Proof

Since R<1/(2 cos θ)≤1/√2, the origin is interior to K. All sites
outside A are in K. Their farthest vertices in A are nearest in
angle to the opposite ray, with two tied maxima exactly opposite
the gap midpoints (apart from the central tie at radius R<1).
Thus K has k junctions on the gap-midpoint rays by evenness, each
of radius r and with two unit contacts to A. Every other boundary
site has exactly one such contact; call these sites singles. Also
r is the largest radius in K, by the same farthest-vertex test.

Let j,s,t count sites outside A at junctions, singles and interior
positions in K, respectively. In the absence of any outside unit
pair the unit count would be 2j+s≤n. Thus r≥1/2. If r>1/2, opposite
junctions cannot both be occupied, so j≤k/2. In the absence of
a single incident with an outside unit pair, the only units outside
A are among the j+t other sites, at most j+t pairs by the elementary
planar diameter bound. This would give at most 3j+s+t≤n unit pairs.
Thus a single X as asserted must exist.

For clarity, the diameter bound follows by listing the diameter
endpoints in cyclic order. They are strictly exposed and any two
disjoint diameters must cross by the strict diagonal-sum inequality.
Consequently the lexicographic list of oriented diameters (i,j)
lifted to i<j<i+h on h endpoints is nondecreasing in both indices.
Each step uses at least one of the 2h coordinate increments per
period. The cases of at most two endpoints are immediate.

Consider such a single X and its unit neighbor Y outside A.
The farthest point of K from X is a junction. Indeed, in the
interior of an open unit arc centered at P∈A a local maximum
could only be at Z=P+(P−X)/|P−X|. Since −P∈A, every point T∈K
has projection onto P/R at most 1−R<R by |T+P|≤1. This rules
out Z, whose projection would exceed R. A maximum cannot be
interior to K either.

Choose axes so that a nearest junction direction to the ray
opposite X is the positive horizontal direction. Its junction
J=(r,0) maximizes distance to X over the junctions, so |X−J|≥1.
The two adjacent vertices are (a,±b). Reflecting if necessary,
write X=(−h,t₀), h>0, t₀≥0. Its unique supporting vertex is
(a,−b), while (a,b) is next farthest (possibly tied for second).
The angular deviation from the negative horizontal is at most θ.
Hence h≥t₀ cot θ, and
```
     (h+a)²+(t₀+b)²=1,       0≤t₀<b,
```
since t₀≥b would give h≥a and a left side at least 4R²>1.

Now |X−J|≥1 gives h+r≥√(1−t₀²). Substituting for h and r yields
```
 √(1−(t₀+b)²) ≥ 2a + √(1−t₀²)−√(1−b²) > 2a.
```
Thus already the horizontal difference h+a exceeds x. Since the
other vertex (a,b) is not the unique support, X has a mixed
distance strictly between x and one, as claimed.
