# Three isolated centers and a P₃ forbid every occupied low flank

**Theorem.** In the nineteen-point exactly-nine-distance
counterexample setting of Erdős–Pach #132, take nine strict hull
vertices and six second-length spoke centers with induced center
diameter graph a three-vertex path plus three isolates. Normalize
the second length to one. **No hull vertex can have two center
diameter partners at mutual distance below one whose junction
is occupied.** In the census this removes the last 20 witnessed
labels from the 389 labels of
[1567](../n19-h9-three-isolates-p3-witnessed-two-slack-excluded-1567/theorem.md).
The remaining 369 labels are not claimed realizable or excluded.

## The high-mark profiles

Suppose there is such a witness. By 1567 there are eight marks
(unit hull pairs) and five occupied junctions. Write D,m for the
diameter and minimum, and p=D²−1. By
[1559](../n19-h9-three-isolates-p3-cycle-obstruction-1559/theorem.md)
and the seven low distance ranks with ratio bound two through
one, we have
```
     1/128 ≤ m < .18,       1/80 < sqrt(3)m < p ≤ 1/3.
```
Every occupied junction is a distinct nonvertex at unit distance
from the indicated two centers and at low distance (below one)
from all other hull vertices and all other occupied junctions.

Repeat the 1559 incidence tests. For each of the twenty labels
take the least triple of sorted diameter, mark and occupied
junction lists under cyclic shifts and reversal on **all nine**
hull vertices; only those three lists are used. Reflect the
plane when needed so the displayed order is counterclockwise.
Read the entries of each list two digits at a time. The #
column is the size of the fiber, so this is a many-to-one
map, with all twenty inputs accounted for exactly once.
```
id #   diameters          marks              junctions
 0 1   030414152627       0205131625283738   0734455667
 1 2   030414152728       0205131617252638   0834455778
 2 1   030414152728       0205131617252638   2334455778
 3 1   030415162627       0205141725283738   0734455667
 4 1   0304151627         0205141726283738   0734455667
 5 1   0304151628         0205141718262738   0834455668
 6 1   0304152627         0205141625283738   0734455667
 7 2   0304152728         0205141617252638   0834455778
 8 1   0304152728         0205141617252638   2334455778
 9 1   0304161728         0205061415182738   0834466778
10 2   0405151626273738   0306141725283648   0845566778
11 2   04051516262738     0306141725283748   0845566778
12 2   040515162738       0306141726283748   0845566778
13 2   0405162738         0306151726283748   0112233445
```
Rows 12 and 13 are covered by modes 6 and 2, respectively, of
[1539](../n19-h9-four-isolates-no-step-two-diameter-1539/theorem.md).
Indeed row 12 has 67 and 78 occupied; row 13 has 12
and 23 occupied. Those interval tests only use the indicated
distances and junctions, D≤2/sqrt(3), the minimum bounds
and the low rank test, not the induced graph.

## An opposed-pair chart for rows 0 through 11

Let P_i be the hull positions and R the positive quarter-turn.
Take P₀=(0,0), P₁=(r,0). Use the pair of slots
```
     (3,5) in 0–2,       (4,5) in 3–8,       (4,6) in 9–11.
```
Their positions A,B have distances (D,1) and (1,D) respectively
to 0,1. By reflection in the perpendicular bisector, and hull
order, the length s=|A−B| satisfies rs=p. Indeed the first
abscissa is (r²+p)/(2r) and the second its reflection. Hence
```
     a=(r+s)/2,    b=(r−s)/2,    h=sqrt(1−b²),
     A=(a,h),      B=(b,h).
```
Both r and s are low. In rows 0–2 put 4 on the perpendicular
bisector of 01 with radius D from 0. In rows 9–11 do the same
for 5, with radius one in row 9, D otherwise. Always take the
positive ordinate.

Additional initial positions:

* In 0–3 and 6–8 take P₂ to be P₅ turned clockwise 60° about
  0, by the three marks 02,05,25 and hull order.
* In 4,5 place P₂ at unit radius from 0, with polar angle α
  and parameter t=sin(α/2) in [0,3/4]. Indeed 12≤1 implies
  cos α≥r/2>0.
* In 6–9 place P₃ by turning P₄ clockwise about 0 through
  angle α, with t=sin(α/2) in [0,1/2]. Here 03 and 04 are
  diameters and 34≤1.

Use cos α=1−2t² and sin α=2t sqrt(1−t²).

## Circle steps

Construct each remaining hull site i on a baseline AB using
its two prescribed radii from the profile. In the following
table i:AB lists one step, in order.
```
 rows        steps
 0,6         6:12   7:23   8:23
 1,2,7,8     6:12   7:12   8:23
 3,4         6:12   7:12   3:07   8:23
 5           6:12   7:12   8:12   3:08
 9           8:13   2:08   7:12
 10          2:56   7:12   3:06   8:24
 11          2:56   7:12   3:07   8:24
```
Orient the baseline so that i follows B before returning to A
in cyclic order. Take the left intersection. Finally construct
the five listed junctions at radii one on their center pairs,
taking the left intersection in center order by the positive
short arcs as in
[1430](../n19-h9-six-centers-full-junctions-excluded-1430/theorem.md).
This uses the direction with shorter cyclic step on nine: the
open chain with no intervening center contains at most the three
noncenters.

For any such step with positions U,V, radii q,r' and
l=|V−U|, E=(V−U)/l, the result is
```
  U+zE+sqrt(q²−z²) RE,     z=(l²+q²−r'²)/(2l).
```
Use the prescribed square on any marked or diameter baseline;
the difference of the squared radii is 0 or ±p. For equal
radii use z=l/2. Unit components lie in [−1,1]. All hull
sites lie in the upper closed half-plane with both coordinates
bounded in absolute value by D. Check all hull triple orientations
and pair distances against the profiles, including each new
junction against all earlier sites.

## Replay

Use the rank test of 1567 in stages. Clip low squares to
[1/128²,1], also listing s² separately. Start at the least
of their upper endpoints and upper bounds on m² from
1/30 and p²/3. Six times take the least of one, four times
the current bound and every listed upper endpoint whose
interval begins above the bound. These bound consecutive
squared ranks. The final bound must reach 1/4 and all listed
lower endpoints.

Use dyadic step 2^(−34), signed 128-bit products, positive
divisors and integer-corrected square roots on the nonnegative
part. The rounded-down upper bound for 1/30 remains above
.18² and the lower test at 1/80 rounds down. Bisect r,s in
[1/128,1], and t where used as specified above, simultaneously
through depth 18 with closed children. Run with assertions enabled:
```sh
g++ -std=c++20 -O3 verify.cpp -o verify
(python3 -B masks.py && ./verify) | diff -u replay.txt -
```
All 889,064 leaves close. This proves the witness exclusion,
not a converse to the strict-gap test.
