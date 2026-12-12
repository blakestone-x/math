# Factor-two rank gaps and the last full trapezoids at sixteen spokes

**Theorem.** In the seven-hull four-pair sixteen-spoke sector of the
[shared-apex reduction](../n19-h7-four-pair-shared-apex-1315/theorem.md),
no full marked trapezoid remains possible. Its 35 remaining incidence
labels reduce to thirteen: ten one-mark and three without either
kind of marked instance. This does not exclude the entire sector or
settle the nineteen-point problem.

## A global bound on consecutive distance ratios

In any nineteen-point exactly-nine-distance counterexample to
Erdős–Pach #132 let
```
 λ₁ < λ₂ < … < λ₉
```
be the distances. Every length other than the diameter occurs at
least twenty times, since the diameter already occurs at most
nineteen times. **For 1<=k<=8 we have λ_{k+1}<=2λ_k.**

In fact for **any** finite set of N planar points, each distance
λ occurring on more than N pairs forces a distance in (λ,2λ].
If none exists, distance at most λ defines an equivalence relation
by the triangle inequality. Every λ-pair is a diameter of its own
class. By the [classical planar diameter bound, Theorem 2](https://www.renyi.hu/~pach/publications/beginnings020713.pdf#page=4),
the number of these pairs is at most the sum of the class sizes,
namely N, a contradiction.

For completeness, the diameter bound follows by rotating the
direction of orthogonal projection through one half-turn. For a
noncollinear class, the unordered pair of extreme vertices is
constant between the directions normal to hull edges; there are
at most as many such directions modulo π as hull vertices. Every
diameter pair is attained in an open interval of directions: in
its own direction the two extrema are unique, since any tie at
either extreme would give a longer distance to the other endpoint.
The collinear case has at most one diameter pair. This proves the
bound and hence all eight consecutive inequalities.

In particular, with R=λ₇ every low length (one of the first seven)
lies in [R/64,R]. If low lengths u<v satisfy 4^j u²<v² then their
ranks differ by at least j+1. This does **not** give a positive
lower bound for the difference between the two largest lengths.

## The three local cases

Write D=λ₉, normalize λ₈=1, and take the hull vertices in cyclic
order B,P,C,A,F,Q,d or its reverse. Lowercase d is a site. Let X,Y
be distinct inner sites. Require
```
 BF=BA=PQ=Cd=D,  BQ=FP=PX=BX=FY=QY=1,  XY=R.
```
Add exactly the following further unit pairs in each case:
```
 0    Pd,Ad
 1    BC,QC
 2    QC,Ad.
```
All other pairs on these nine sites are low. The checker needs only
these sites and the global low-rank bounds just proved.

## Core coordinates

Use the first trapezoid and BA alone, not the second trapezoid of
the shared-apex proof. Take B as origin and the internal bisector
of BF and BA as positive horizontal axis. In the notation of
that proof, with ℓ(z)=sqrt(1−z²/4),
```
 a=BP, b=FQ, g=FA, p=D²−1=ab, L=ℓ(a−b), R=ℓ(a)+ℓ(b)−L,
 K=(1−R²)/p=(1+R)(1/2−p/(8(1+ℓ(a))(1+ℓ(b))))/(L+ℓ(a)+ℓ(b)−1),
 s=g/(2D), c=sqrt(1−s²), F=D(c,−s), A=D(c,s),
 H=(a+b)/(2D), k=L/D, u=Hc+ks, v=kc−Hs, e=(u,v), f=(v,−u),
 tₓ=(2a−b)/(4(L+ℓ(a))), tᵧ=(2b−a)/(4(L+ℓ(b))),
 X₀=e/2+tₓ f, Y₀=e/2+tᵧ f,
 P=ae, Q=F−be, X=F−bX₀, Y=aY₀.
```
As there, the opposite circle choices for X and Y violate the
bounds on FX and BY. This places P on A's side of BF; the
specified cyclic order is now clockwise since B,P,F is clockwise.

Put h=max(a,b,g) and (α,β,γ)=(a,b,g)/h. The three charts in
x,y,h in [0,1] use (1,y,x), (x,1,y) and (x,y,1), respectively.
The scalar A,B,G in code are α,β,γ, and X,Y used as vectors are
the offsets X₀,Y₀. For the following two blocks use n equal to
the squared length divided by h² and the squared-length deficit
from 1 divided by h², respectively:
```
 BP FQ FX PY FA AQ AX         length²/h²
 XY AP AY                    (1−length²)/h².
```
For example, writing (V)y for vertical coordinate, one has
```
 n[AQ]=γ²+β²+2γβv,  n[AX]=γ²+β²|X₀|²+2γβ(X₀)y,
 n[XY]=αβK,  n[AP]=2αγv,  n[AY]=2αγ(Y₀)y.
```
Hence AY<=R requires 2γ(Y₀)y>=Kβ. Also FX<FQ and PY<BP since
|tₓ|,|tᵧ|<=1/(2sqrt(3)). We compare n within a block, reversing
the order for deficits. Three extra factored comparisons are:
```
 (AP²−AY²)/(2αγh²) = (Y₀)y−v,
 (AX²−AQ²)/(βh²)   = β(|X₀|²−1)+2γ((X₀)y−v),
 (FA²−AX²)/(βh²)   = −β|X₀|²−2γ(X₀)y.
```
The actual ratios are positive even on boxes touching zero.

## Reconstruction

Let J denote counterclockwise rotation by 90 degrees.

* **Case 0.** The two unit distances to P,A fix
  `d=(A+P)/2−J(A−P)sqrt(1/AP²−1/4)`
  because d is to the right of oriented PA. Add the low lengths
  dB, dX, dQ, dF, dY. No position for C is required.
* **Case 1.** The unit triangle BQC fixes
  `C=(Q+sqrt(3)JQ)/2` since C is to the left of BQ.
  Add CP, CA, CF, CX, CY. No position for d is required.
* **Case 2.** Include the fourth parameter w=AC in [0,1]. It
  must satisfy the low bounds and AQ+w>=1. With U=Q−A put
  ```
  r=(AQ²+w²−1)/(2AQ²),
  z=rU−sqrt(w²/AQ²−r²) JU,         C=A+z,
  t=(w²−p)/(2w²),
  d=A+tz+sqrt(1/w²−t²) Jz.
  ```
  These are the projections from QC=Ad=1, Cd=D. The signs are
  forced: C is right of AQ, d left of AC. Negative radicands
  exclude the box when certified. Add CP, CA, CB, CX, CY, CF,
  dP, dB, dX, dQ, dF, dY.

## Exact cover and incidences

For all low entries check [R/64,R] by absolute squared intervals.
Add strict comparisons from disjoint intervals to the core
comparisons above. Seven steps of strict increase are impossible:
the bitset test starts with all immediate predecessors and takes
six more predecessor steps. Additionally, on the core graph, give
each strict edge weight one, increasing it to j+1 if the squared
intervals certify a factor strictly greater than 4^j. Starting
with lower bounds zero for ranks minus one, every relaxation
`l[v]=max(l[v],l[u]+weight)` is sound by the ratio lemma. A
value reaching seven excludes the box; eight passes are tried.
Neither convergence nor the use of every possible edge is required.

Bisect unresolved boxes in all three coordinates for cases 0 and
1, and in all four for case 2. Include common faces and subdivide
when a required positive divisor lacks a positive lower bound.
Intervals use integer endpoints scaled by 2^34 with range checks,
outward products via signed 128-bit arithmetic and square roots by
a seed corrected with exact integer comparisons. True radicands
are nonnegative. Through depth twelve the cases have 37,789,
24,286 and 787,008 leaves, respectively, with none unresolved.

The incidence script pins the original 35 residual rows. It checks
the complete induced hull graphs in both cyclic orders, the R-edge
XY, and the complete spoke lists for X and Y, which are R-active
and so not smooth. Cases 0, 1 and 2 cover ten, two and ten rows.
Together these are precisely the surviving full-instance labels.

Run with Python 3.10+, GCC C++20 and assertions enabled:
```sh
python3 ../n19-h7-five-pair-all-strict-fifteen-1310/verify.py --residual > rows.txt
python3 ../n19-h7-strict-shorter-spoke-residuals-1311/verify.py rows.txt --residual > all.txt
python3 ../n19-h7-four-pair-shared-apex-1315/verify.py all.txt --residual > single.txt
g++ -std=c++20 -O3 ranks.cpp -o ranks
(./ranks && python3 verify.py single.txt) | diff -u receipt.txt -
```
Use `--ledger` on the final Python call to see the case and chosen
(B,P,C,A,F,Q,d,X,Y) tuples, or `--residual` to emit the thirteen
remaining labels.
