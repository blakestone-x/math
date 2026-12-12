# Four isolates leave one full diameter graph and six marks

**Theorem.** In the nineteen-point exactly-nine-distance counterexample
setting of Erdős–Pach #132, suppose there are nine strict hull
vertices and six second-length spoke centers, with just one diameter
between centers. Number the hull vertices 0 through 8 cyclically,
starting at the unique vertex of diameter degree two. Up to this
labeling the following conditions are necessary:

* The **full** diameter graph consists of 04,05,16,27,38.
* There are exactly six marks (second-length hull pairs), chosen
  from 03,06,15,17,26,28,37,48.
* The centers form a run of six consecutive hull vertices with
  the following four occupied junctions:
```
        centers      occupied
        123456       12 23 34 56
        234567       23 34 56 67
        345678       34 56 67 78
```

The 84 combinations are a residual census, not a claim of
realizability. In each the sole center diameter joins the ends
of the run. These are not neighbors on the full hull.

## Transfer to selected eight-vertex charts

Start with [1548](../n19-h9-four-isolates-full-support-1548/theorem.md): all ten
nonvertices are supported and after normalizing the second length
to one, the diameter D and minimum m satisfy
```
 p=D²−1 ≤ m²+sqrt(3)m,        D≤2/sqrt(3),
 m ≥ p/(sqrt(D²−1/4)+sqrt(3)/2).
```
There are 114 labels. The checker repeats the preceding incidence
tests and restricts to the branch without occupied low flanks as
proved there. The 84 six-mark labels rotate to the exact Cartesian
product above. We exclude the 30 seven-mark labels next.

As in [1543](../n19-h9-four-isolates-consecutive-centers-1543/theorem.md)
select eight hull vertices by omitting any one. Try all cyclic
labelings and reversals of the eight, reflecting so that labels
0 through 7 are counterclockwise. Only **original** occupied
junctions whose two centers are retained count. Each such
nonvertex has exactly its two indicated unit contacts, and its
other distances to the selected hull vertices and to all other
such junctions are low (below one). Test these exact patterns
on the selected eight; all unlisted distances are low.
```
 mode       diameters          marks                     occupied
  0         04 15 26 37        03 05 14 16 25 27 36      any three sides
 14,17,37   03 04 15 16 27     02 05 14 17 26 37         23 45 67
                                  less the mode pair
```
Thus mode 14, for example, omits the mark 14. The modes cover
16,6,4,4 labels respectively, counting the lowest available
mode for each.

## Mode 0

Use the three successive links of
[1539](../n19-h9-four-isolates-no-step-two-diameter-1539/theorem.md).
Here A_i is vertex i and B_i vertex 4+i for i=0,...,3. They are
at distance D. For each link i=0,1,2, the swapped cross distances
one make B_i,B_{i+1} reflections across the perpendicular bisector
of A_i A_{i+1}. Thus, with unit direction e_i on that baseline,
```
 A_{i+1}=A_i+x_i e_i,   B_{i+1}=B_i−y_i e_i,    x_i y_i=p,
 z_i=(x_i−y_i)/2,       f_i=sqrt(p+z_i²),        g_i=sqrt(1−z_i²),
 x_i=f_i+z_i,           y_i=f_i−z_i,             (c_i,s_i)=(g_i,f_i)/D.
```
Indeed B_i−A_i=f_i e_i+g_i Re_i, with R a positive quarter-turn.
Use A₁=(0,0), B₁=(0,D) and
```
 e₀=(c₀,−s₀),   e₁=(c₁,s₁),   K=(1−2s₁²,2c₁s₁),   e₂=c₂ K+s₂ RK.
```
The ordinate of e₂ is nonnegative since 2 asin(s₁)+asin(s₂)<π
by p≤1/3 and z_i²≤1/4. Test the additional mark 03, list all low
hull squares including 47, and test every triple of junctions
on sides of the selected octagon.

Use parameters sqrt(p) in [1/128,.578] and the z_i in
[−1/2,1/2]. The bounds follow from the low baselines and
D≤2/sqrt(3); rounding .578 down still covers 1/sqrt(3).
The shorter baseline length can also be evaluated by p divided
by the longer.

## Modes 14,17,37

Use the selected-vertex construction of 1543, modifying the
missing mark only. Write P_i for positions, s=23 and z=07. Put
```
 P₀=(0,0),   P₂=(1,0),   F=(a,sqrt(1−a²)),   P₃=P₂+sF.
```
When 37 is marked we have p=sz, a=(z−s)/2 and P₇=zF as
in 1543 by reflection. In mode 37 take p independently and
use a=(p−s²)/(2s) from 03=D.

The link on 01 gives vertices 4,5, and the link on 12 gives
vertices 6,7. On a complete link AB with baseline length x and
unit direction E, take the two points at distances D,1 and 1,D
to A,B on the left:
```
 y=p/x,     M=(A+B)/2+sqrt(1−(x−y)²/4) RE,
 U=M+(y/2)E,           T=M−(y/2)E.
```
The first goes at U, the second at T. For a single point specified
by radii r,q to A,B, use
```
 A+t'E+sqrt(r²−t'²) RE,     t'=(x²+r²−q²)/(2x).
```

* In mode 17 take P₁=(t,−u). The first link is complete; build
  just vertex 6 of the second link at radii D,1.
* In mode 37 take P₁=(t,−u) and both links complete, giving
  P₇ on the second.
* In mode 14 take t=12, u the ordinate of vertex 4. Since
  17=1, place vertex 1 to the left on directed 27 with radii
  t,1 by the single-point formula (cosine (t²+p)/(2tD)).
  Build only vertex 5 on 01 at radii 1,D. Take
  P₄=(sqrt(D²−u²),u), with positive abscissa by 24≤1.
  Construct both 6 and 7 on 12, intersecting the two coordinate
  enclosures for P₇.

All parameters lie in [0,1], with s,z and t in mode 14 bounded
below by 1/128 (s,z likewise in the other modes when used);
mode 37 replaces z by p in [0,1/3]. Vertex 1 is below 02 and
within one of each endpoint, so its abscissa lies in [0,1].
Each link direction E has nonnegative abscissa. Vertices 3
through 7 are above 02 and within one of at least one endpoint,
so their ordinates lie in [0,1].

## Replay

As in 1543 use the left unit intersection on each required
directed side by center order. Include all low squares to
nonincident selected vertices and all mutual squares for the
three junctions. Test low squares in stages, clipping to
[1/128²,1] or using the stronger displayed lower bound on m
in the missing-mark modes. Start at the least of 1/4 and
listed upper endpoints. Six times take the least of one,
four times the current bound and each listed upper endpoint
whose interval starts above that bound. This bounds successive
squared ranks since the seven low lengths have successive ratios
at most two through one. Require the final bound to reach 1/4
and every listed lower endpoint.

Use dyadic step 2^(−34), signed 128-bit products, positive
divisors and integer-corrected square roots on the nonnegative
part. Clip low baselines to [m,1] using the applicable minimum
lower bound, or to the corresponding squared range; clip unit
components to [−1,1]. Bisect all four parameters simultaneously
with closed children through depth 14. With assertions enabled:
```sh
g++ -std=c++20 -O3 verify.cpp -o verify
(python3 -B masks.py && ./verify) | diff -u replay.txt -
```
All 14,802,784 leaves close.
