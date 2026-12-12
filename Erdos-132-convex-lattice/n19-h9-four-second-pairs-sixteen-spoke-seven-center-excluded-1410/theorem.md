# Four hull marks and sixteen spokes exclude seven centers

**Theorem.** Consider a nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132 with nine strict hull vertices
and exactly four hull pairs at the second-largest length. If
there are exactly sixteen spokes at that length, there cannot
be exactly seven centers with spokes.

No further support hypothesis is needed, by
[1385](../n19-h9-sixteen-spoke-seven-center-one-unsupported-excluded-1385/theorem.md).
This excludes only the indicated seven-center row.

## The last label

Use the [one-label reduction](../n19-h9-four-second-pairs-seven-center-one-label-1407/theorem.md).
Take the nine strict hull vertices in counterclockwise order
0 through 8, with reflection allowed. Normalize the second length
to one and use D for the diameter. The data are
```
   noncenters   0,2
   diameters    05 15 16 26 37 48
   gap          56
   marks        04 06 25 27
   p=D²−1 ≤ 3−2sqrt(2) < 43/250.
```
A mark is a unit hull pair. Call the seven distances below one
low. Every other hull pair is low. In the cyclic order of the
seven centers, all junctions of their unit disk intersection
except 56 are occupied by actual sites outside the nine strict
hull vertices. Each such site has exactly its two indicated
unit contacts, and all pairs between these sites are low.
Only X at 45 and Z at 34 will be needed.

## A trapezoid, an apex and one more center

Write P_i for vertex i, and use labels also for distances, as
in 02. Put
```
 a=02,   b=56,   r=45,   ℓ(v)=sqrt(1−v²/4).
```
These three primary variables are low. With
P₀=(−a/2,0) and P₂=(a/2,0), both P₅ and P₆ are above the
horizontal axis by convexity. Subtracting squared distances
to P₀ and P₂ gives their horizontal coordinates p/(2a) and
−p/(2a) and equal heights. Thus
```
 p=ab,    E=(a+b)/2,    H=ℓ(a−b),    L=sqrt(D²−b²/4),
 P₅=(b/2,H),            P₆=(−b/2,H).
```
Vertex 1 is below 02 and equidistant at D from P₅ and P₆,
hence P₁=(0,H−L). To avoid cancellation use
```
              P₁=(0,−aT),     T=(a+2b)/(4(L+H)).
```

Let e=(x,y) be the unit vector from P₅ to P₄, and f=(y,−x)
its clockwise perpendicular. The vector P₀−P₅=(−E,−H) is
on the f side by strict order 0,4,5. Since 04=1 and 05=D,
its components in this basis are
```
       t=p/r,    u=(r+t)/2,    h=sqrt(D²−u²)=ℓ(r−t),
       P₀−P₅=u e+h f.
```
Indeed the first component is (D²+r²−1)/(2r); the second
is positive because 0,4,5 are not collinear. Therefore
```
       x=(hH−uE)/D²,    y=−(hE+uH)/D²,    P₄=P₅+r e.
```
We have t<3 since u≤D and 2D<3.

The two unit-circle intersections at 45 are
`P₅+(r/2)e ± ℓ(r) f`. The minus sign gives squared
distance to P₀ of
```
       t²/4+(h+ℓ(r))² = 2−r²/2+rt/2+2hℓ(r) > 1,
```
impossible for X. Subtract the plus intersection from P₀,
rationalizing h−ℓ(r), to obtain
```
 k=(2r−t)/(4(h+ℓ(r))),   g=e/2+k f,     X=P₀−t g.
```
The eleven primary low lengths used are
```
       02 56 45 01 14 24 46 0X 1X 2X 6X.
```
No distance is assigned to the vacant junction, and no
distance involving the actual vertex 7 is tested.

## Two extensions

Let J be counterclockwise quarter-turn. Write
```
 move(O,Y,w)=Y−(w²/2)(Y−O)−w ℓ(w) J(Y−O).
```
This rotates a unit radius clockwise through the short angle
with chord w. Put w=XZ. Both X and Z are on P₄'s circle;
X follows Z in the counterclockwise boundary order, on an arc
shorter than π. Hence
```
                          Z=move(P₄,X,w).
```
The six additional low lengths are
```
                     0Z 1Z 2Z 5Z 6Z XZ.
```
At Z the outward unit normals turn counterclockwise from
Z−P₃ to Z−P₄ by an angle in (0,π), by the positive short
arcs in center order and convexity. Reversing both radii
preserves the turn. Thus for q=34,
```
                          P₃=move(Z,P₄,q).
```
Append the seven low lengths
```
                     03 13 23 35 36 3X 34.
```
In particular 3X is not 37. Array entry 7 in the checker
stands for X. Neither rotation requires that single sites be
absent from any arc.

## Exact interval certificate

Use the rich factor-two bound as in
[1374](../n19-h9-three-second-pair-eight-center-complete-1374/theorem.md).
Each low length occurs at least twenty times, so its successor
is at most twice as large. Indeed otherwise distance at most
that low length defines equivalence classes by the triangle
inequality. Its pairs are diameters in their classes, at most
nineteen pairs in total by the planar diameter theorem. Thus
all seven low lengths lie in [1/128,1). Use the closed interval
[1/128,1] for a,b,r,w,q.

The verifier adapts the outward interval and rank arithmetic
of [1399](../n19-h9-four-second-pairs-sixteen-spoke-eight-center-75-labels-1399/theorem.md).
The primary range checks include p≤43/250, t≤3 and u²≤D².
At every stage reject a low square disjoint from [1/16384,1].
Draw strict comparison edges solely from disjoint intervals
of squares. A chain of eight low lengths is impossible. Also
propagate zero-based lower ranks: along a strict increase
from x to y at least one rank is gained, and if 4^j x²<y²
then at least j+1 ranks are gained by the factor-two rule.
Reaching rank seven is impossible. Comparisons inherited from
a parent interval remain valid under subdivision.

Bisect a,b,r simultaneously through depth fourteen, starting
at depth zero. At every primary depth d≥6 also try w by
bisection through depth d+1, and at that last w-depth try q
through depth twelve. A surviving secondary trial only permits
further primary subdivision; a primary box is rejected on the
extensions only when no trial survives. All splits are closed.
Intervals have integer endpoints in units of 2^(−34), using
signed 128-bit products. Square roots on the nonnegative part
are bounded by integer correction of floating seeds. An entirely
negative radicand cannot represent actual geometry. All divisors
have strictly positive lower bounds.

With GCC C++20 and assertions on:
```sh
g++ -std=c++20 -O3 verify.cpp -o verify
./verify > actual.txt
diff -u replay.txt actual.txt
```
The output counts primary leaves and secondary trials (internal
nodes included). There are 215,216 primary leaves and none
unresolved. The last necessary label is impossible, proving
the theorem.
