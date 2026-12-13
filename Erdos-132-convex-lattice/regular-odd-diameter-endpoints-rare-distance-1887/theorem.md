# Two rare distances with any regular odd diameter polygon

**Theorem.** Let a finite set of n distinct planar points have the
vertices of a regular odd k-gon, k≥5, as the **exact set of all
diameter endpoints**. Besides the diameter, some other positive
distance occurs on at most n unordered pairs. There is no condition
on how many further points are added or where, other than preserving
this diameter-endpoint hypothesis.

In fact, when the second-largest distance occurs more than n times,
we exhibit either the third-largest distance or a chord of the
junction polygon as a rare length. We do not assert that the
third-largest always works. This is a special case of the
[Erdős–Pach two-rare-distances question](https://www.erdosproblems.com/132).

## 1. Normalization and the inner disk intersection

Write A for the given polygon vertices and S for all other sites.
Normalize the second-largest distance to one. Put θ=π/k and c=cos θ.
The circumradius R of A satisfies
```
       D=2R cos(θ/2)>1,      2R cos(3θ/2)≤1,
```
so 1/2<R<1. The diameter occurs k times, on the cyclic longest
chords in A.

No pair X,Y of S is at unit distance. Indeed all sites would be in
the unit lens of X,Y. In coordinates X,Y=(±1/2,0), two other points
on the same closed side have distance <1: for y_U≥y_V≥0 we have
```
      |U−V|²≤(x_U−x_V)²+y_U² < (|x_U|+1/2)²+y_U²≤1.
```
Thus every diameter would join opposite sides, impossible on the
odd cycle of longest chords (step (k−1)/2 is coprime to k).

All S lie in K, the intersection of the closed unit disks at A.
Since R<1 the origin is interior. For a noncentral point the
farthest vertices have angular positions nearest the opposite ray.
There are one or two. The two-way ties occur exactly on the k rays
opposite the side midpoints. Each ray has exactly one boundary point
of K. Thus a boundary point contacts one vertex at unit distance,
or two at one of the k **junctions**. Write s,j,t for the numbers
of nonjunction boundary sites, junctions and interior sites of S.

If A has no unit pairs, there are only s+2j≤n unit pairs. We may
assume the unit length occurs more than n times. Then
```
     R=1/(2 cos(3θ/2)),     n=k+s+j+t,    k+s+2j>n,    j>t,
```
since the next outer chord below the diameter occurs k times.
In particular at least one junction is present.

The junctions have radius
```
                 r=√(1−R² sin²θ)−Rc,
```
by r²+2Rrc+R²=1. All points of K have radius ≤r by considering
the farthest vertex, and 0<r<1/2 since Rc>1/2. In fact K has
diameter
```
                         y=2r cos(θ/2)
```
attained only on longest chords of its junction polygon. To see this,
a diameter endpoint of K lies on the boundary. At a nonjunction
point it would be a local maximum on an open unit arc of distance
to the other endpoint. That other endpoint cannot be the arc's
center in A, since each member of A has a diameter mate. The only
local maximum on the circle would have distance at least one,
whereas K has diameter ≤2r<1. Thus both endpoints are junctions,
proving the assertion.

## 2. Level comparisons

For a junction let z_h denote the distance to a vertex whose
angular separation from it is π−hθ for h=1,3,5. Thus
```
                z_h²=R²+r²+2Rr cos(hθ).
```
The two farthest contacts give z₁=1; z₃ is its next active
distance, attained twice, and any further active distance is
≤z₅. Write x=2R cos(5θ/2) for the largest outer length below
one, setting x=0 for k=5 when none exists. We need
```
     k≥7:         z₃>y>max(x,z₅,R);
     k=5:         R>z₃>y>x=0.                               (1)
```

Here are exact comparisons. Put u=r/R, P=4c²−2c−1,
Q=8c³−6c+1 and H(v)=v²+2cv−Q. Then
```
      H(u)=0,    y/D=u,    x/D=P,    H(P)=8c(c−1)(2c²−1)<0.
```
Since P≥0, this gives y>x. Also, for h=3,5,
```
       (z_h²−y²)/R²=4c(c+1)(B_h u−P),
       B₃=2c−1,           B₅=8c³−8c²−2c+3.
```
We have B₃²H(P/B₃)=−16c(c−1)²(2c²−1)<0, proving z₃>y.
For k≥7 we have c>9/10 (for example (9/10)²<(cos(π/7))²
by the alternating Taylor lower bound through degree six at
22/49). Then B₅>0 and
```
 B₅²H(P/B₅)=8(1−c)(2c²−1)
         ·(32c⁶−32c⁵−24c⁴+32c³−7c+1)>0.
```
For both B₅ and the final factor all coefficients in powers of
c−9/10 are positive by expansion. This gives z₅<y. Further
H(11/20)<0 already at c=9/10 and decreases for larger c;
hence y/R=√(2+2c)u>1. For k=5 use c=(1+√5)/4 and
R=1/(2 sin θ) to get 4/5<R<9/10 and
r=(√3−cot θ)/2<1/4. Thus u<1/2<−2 cos(3θ), giving z₃<R.
This proves (1).

## 3. Nonjunction boundary sites

For a boundary site with just one unit contact, write ψ∈[0,θ)
for its absolute angular offset from the ray opposite its unique
support. Its radius is
```
        w=√(1−R² sin²ψ)−R cos ψ.
```
Its greatest nonunit distance to A is
```
          d(ψ)²=1−4Rw sin θ sin(θ−ψ).
```
Indeed the next farthest vertex is separated by π−(2θ−ψ).
It is unique if ψ>0, and there are two at ψ=0. The product
w sin(θ−ψ) decreases strictly since
```
    w′/w=R sin ψ/(w+R cos ψ) ≤ tan θ < cot θ ≤ cot(θ−ψ).
```
Hence d(ψ)≥d(0), with equality only at ψ=0.

Moreover d(0)>max(z₃,R). First
```
   1−d(0)²=4R(1−R) sin²θ,         1−z₃²=8Rrc sin²θ.
```
Here 2rc>1−R is equivalent to r²<1−R, which follows from
r<1/2, R<3/4 for k≥7 and the separate k=5 bounds above.
For k≥7 the R bound also follows from
2 cos(3θ/2)=√(2+2c)(2c−1). Finally
```
      d(0)²−R²=(1−R)(1+R−4R sin²θ)>0
```
as θ≤π/5<π/4.

Let d₃ be the third-largest distinct length of the whole set.
If s>0 then d₃≥d(0)>max(z₃,R). By (1) the only pairs at
d₃ join A to nonjunction or interior sites. Each interior site
contributes at most two such pairs by circle intersection:
the origin, the sole exception in principle, has distance R.
Each nonjunction site can contribute at most one, plus one
extra only for ψ=0; at most k such sites exist. Thus
```
               μ(d₃) ≤ s+k+2t ≤ n
```
by j>t.

## 4. No nonjunction boundary sites

Now s=0. For k=5, if t=0 then d₃=z₃ and μ(d₃)=2j≤n by (1).
If t>0, an interior site has farthest active distance ≥R,
strictly greater unless it is the origin. Thus d₃≥R>z₃. If
d₃>R at most 2t pairs contribute. If d₃=R the only interior
site is the origin and the count is k. Both suffice.

Let k≥7. If j+t≤k, then d₃≥z₃ since j>0. By (1) all pairs
at that rank join A to S, at most two per S site since
d₃≥z₃>R. This gives μ(d₃)≤2(j+t)≤n.

If j+t>k then j>k/2 because j>t. Some two selected junctions
must be adjacent on the odd cycle of longest junction chords,
since an independent subset of that cycle has size at most
(k−1)/2. In particular y occurs. By (1) no chord of A and
no junction-to-A distance equals y. Interior sites contribute
at most two pairs each to A at y>R. All pairs within K at y
are longest junction chords, at most j of them. Consequently
```
                     μ(y) ≤ j+2t ≤ n,
```
because t<j≤k. This completes the proof.

The optional command `python3 -B verify.py` (assertions enabled)
checks the polynomial identities and rational margins of §2 by
exact arithmetic. It is not a search over polygon sizes.
