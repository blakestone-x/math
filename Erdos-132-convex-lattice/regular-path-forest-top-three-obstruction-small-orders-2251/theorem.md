# A nineteen-point rank-three obstruction: a five-vertex path and an edge

There are **nineteen** distinct points whose entire diameter graph
is a five-vertex path, a disjoint edge and twelve isolates. For their
four largest distinct lengths D > A > B > E the multiplicities on
unordered pairs are
```
        μ(D) = 5,     μ(A) = 20,     μ(B) = 20,     μ(E) = 9.
```
There are no A-pairs between diameter isolates (no unit cuts after
normalizing A to one), and 0 < (A²−B²)/(D²−A²) < 1. The minimum
occurs exactly three times.

Thus even in this specific two-component, low-deficit, no-cut
class, richness of the second rank need **not** force rarity of
the third. This is **not** a counterexample to Erdős–Pach #132:
the fourth and minimum are both rare, as is the diameter.

We give the example in a family. We use the two regular rings of
K. Vesztergombi, [*On large distances in planar sets*](https://doi.org/10.1016/0012-365X%2887%2990027-6),
Discrete Math. 67 (1987), 191–198, with the third layer of
[2089](../top-three-rank-obstruction-2089/theorem.md) and the outer
deletion rule of [2100](../top-three-path-forest-obstructions-2100/theorem.md).
The latter theorem assumed at least four deleted vertices and
used only inner directions with both partners retained. The
one-hole examples already occur in [2224 §5](../regular-path-fourth-distance-rarity-2224/theorem.md).
Here we include two and three holes, allow arbitrary inner subsets
and give the fourth and minimum counts, including small orders.
No priority or general extremal claim is made.

## 1. Deletions and exact counts

Take any odd H≥7 and index directions modulo H by **diameter
traversal**: index j has argument j(π−a), where a=π/H. Equivalently
j corresponds to ordinary regular polygon index j(H−1)/2.
Put c=cos a, C=cos 3a and f_b(x)=1+x²+2bx. Take the positive
roots r,q specified by
```
   D²=2+2c,      A²=2+2C=f_c(r),      B²=f_C(r)=f_c(q),     E=rD.
```
Keep the following sites.

* On the outer ring of radius one, delete a nonempty subset T of
  h indices. Require every pair of successive deletions in cyclic
  traversal order to have forward spacing at least three, including
  the wrap (spacing H for a single deletion). Thus the retained
  runs have sizes L₁,…,L_h≥2 and H=Σ(Lᵢ+1).
* Keep every direction on the middle ring of radius r.
* On the inner ring of radius q take any subset Z of t directions,
  0≤t≤H.

Write e for the number of runs of size two and set
```
   M = Σ max(0,Lᵢ−3) = H−4h+e,
   b = |Z ∩ {j±1 : j∈T}|.
```
The set in braces has 2h members, so for fixed t precisely
max(0,t−H+2h)≤b≤min(t,2h) are possible. Then n=2H−h+t, and
```
   μ(D)=H−2h,     μ(A)=n+M−(t−h),     μ(B)=n+(t−h)−b,     μ(E)=H.   (1)
```
The minimum is as follows:

* If t=0, it is 1−r with multiplicity H−h.
* For t>0 it is r−q with multiplicity t, with one exception.
  When H=7 and Z contains ordinary angular neighbors (traversal
  stride ±2), it is 2q sin a with multiplicity exactly the number
  of those unordered neighbor pairs in Z, at most t.

In particular A and B are both rich (each occurs more than n times)
exactly when
```
                   h+b < t < h+M.                              (2)
```
For a given deletion pattern some inner subset works precisely at
the integer orders 2H+1 through 2H+M−1, an empty interval for
M≤1. Indeed (2) is necessary, and for h<t<h+M one can take
b=0 since h+M=H−3h+e≤H−2h.

## 2. The nineteen-point instance

Use H=9, T={0,6}. The outer runs are 1,2,3,4,5 and 7,8. Choose
Z={0,2,3}, or any three members of {0,2,3,4,6}. Then h=2,
e=1, M=2, t=3 and b=0. Formula (1) and the minimum calculation
give the claimed result. This is the least order in **this family
with h≥2** allowing (2): H=7 then requires the two runs 2 and 3,
so M=0, and for H≥9 one needs n≥2H+1. At H=9 the alternative two
runs 3 and 4 have M=1, and three runs are all of size two.
Nothing here excludes smaller examples outside the construction.

## 3. Checking the four ranks

We supply scalar checks to cover H=7,9,11 as well as larger H.
We have c>.9 as in 2089: cos(π/7) exceeds √3/2 and is a root
of 8x³−4x²−4x+1, increasing there and negative at .9.
Hence C=4c³−3c>.216. Since f_c(.59)−A²=−.6519+7.18c−8c³
is negative and decreasing for c≥.9, while f_c(1)>A²,
we have .59<r<1. Also A²−B²=2r(c−C)>0,
B²>1+.59²+2(.216)(.59)>1.60, and .26<B−1≤q<r.
All the sites are distinct, and the gap ratio in the introduction
equals r. Direct substitution gives
```
      B²−E²=(1−r)²(1+r)>0,      2(c−C)=(1−r)(1+r+2c).
```

For the three largest ordinary angular offsets (H−1)/2 and
the two preceding it, the deviations from opposition are a,3a,5a.
On the outer ring the corresponding lengths are D,A and
J=2cos(5a/2). Here J<E, since
```
 J/D=1−2(1−c)(2c+1),       1−r=8c(1−c²)/(1+r+2c)
```
and 4c(1+c)<(2c+1)(1+r+2c). On outer–middle pairs the
first two lengths are A,B; on outer–inner pairs the first is B.
For the next lengths in both lists use
```
 [B²−f_{cos 5a}(r)]/[2(c−C)] = 2r cos 2a,
 [B²−f_C(q)]/[2(c−C)]        = q,
 [B²−E²]/[2(c−C)]            = (1−r²)/(1+r+2c) < .20.
```
Both first quantities exceed .20 since 2a<π/3 and q>.26.
All later offsets give shorter lengths. Within the two smaller
rings the largest squared length is 2r²(1+c)=E², attained only
on the H middle-ring farthest pairs, by strict coordinate
monotonicity of x²+y²+2cxy at positive radii. In particular no
pair among the isolates has length A. All D,A,B,E occur even
when t=0.

The offsets at deviations a and 3a are exactly strides ±1 and
±3 in traversal order. Thus the diameter graph is precisely
the stated paths on Lᵢ vertices, with H+t isolates. Of the H
outer stride-three edges, deleting h vertices loses 2h incidences,
with e duplicate losses: a forward stride-three pair of holes
is exactly one size-two run between them. Every surviving outer
vertex still has two middle neighbors at A and two at B.
Each inner vertex has two possible outer partners at B, with
exactly b missing incidences in total. Consequently
```
   μ(A)=H−2h+e+2(H−h),           μ(B)=2(H−h)+2t−b,
```
proving (1).

## 4. Checking the minimum

We have q>2r−1 by
```
   B²−f_c(2r−1)=(1−r)²(2c+r−1)>0,
```
so r−q<1−r. Distances between rings are bounded below by the
radial differences, with equality precisely in the same direction.
For H≥9, C≥1/2 gives r≥√3−1>.73, hence q>.46. Now
```
   4c sin a < 4π/9 < .46(1+.73+1.8) < q(1+r+2c),
```
so 1−r=8c sin²a/(1+r+2c)<2q sin a. This includes H=9 and
H=11 and puts every same-ring distance above both gaps.

For H=7 the same cubic at .9009 and .9011 has opposite signs.
Substitution in the defining equations gives
```
 .9009<c<.9011,   .43<sin a<.44,   .222<C<.224,
 .600<r<.603,     .298<q<.302.
```
For example f_c(.600)<2.444<A²<2.448<f_c(.603) and
f_c(.298)<1.6264<B²<1.6337531<f_c(.302).
It follows that 2r sin a>1−r and
```
             2q sin a < r−q < 2q sin(2a).
```
These strict comparisons give exactly the minimum counts stated,
with no tie between a radial and an angular minimum.

## Reproduction

Run `python3 -IB verify.py` and compare [replay.txt](replay.txt).
The [diagnostic](verify.py) isolates cos(π/H) as the largest
root of the Chebyshev polynomial of the second kind of degree H−1
and uses outward integer bounds for every ring and offset class.
Intended ties at the top ranks follow exactly from the defining
equations. It enumerates every permissible deletion set containing
zero and every inner subset at H=7,9,11. This is a check on the
small cases, not the proof for unbounded H.
