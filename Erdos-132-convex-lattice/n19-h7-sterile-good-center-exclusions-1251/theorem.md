# No good center in the one-sterile sixteen-spoke sector

**Theorem.** Under the hypotheses of the
[sixteen-spoke reduction](../n19-h7-sterile-sixteen-spokes-1250/theorem.md)
there is no good center: no two spoke contacts of the same center
have a common inner diameter neighbor. This leaves 827−60=767
of its e=4 rows and 290−8=282 of its e=5 rows. The remaining
rows are not claimed realizable.

We use the earlier labeling for a nineteen-point exactly-nine-distance
counterexample with seven strict hull vertices H, all diameter-active.
Normalize the diameter to one. Assume e=4 or 5 pairs in H at the
second distance d, sixteen d-spokes to the twelve remaining sites I,
and one sterile vertex H_6. All sites of I are supported and strict
in I, and their diameter R is the third-largest distance. The minimum
distance mu occurs at least twenty times. As before d>1/2 and
12 mu<=pi R by the perimeter bound.

## Gaps from a good center

Suppose U is good. Its contacts A,E with a common R-neighbor C
cannot be smooth, since smooth sites have no R-neighbors. Thus the
earlier mask test for good centers is exact. In every such residual
row the checker finds a nonsterile diameter partner V of U.

By the [good-center projection](../n19-h7-two-pair-alignments-1237/theorem.md)
we may write C at the origin, A,E=(a,±b) and U=(-v,0), where
a²+b²=R², a>=sqrt(3) R/2 since AE<=R, and v>0. Moreover |V|=d
and V_x>=R²/(2a)>=R/2. Thus v>=1-d by UV=1, and
```
   Delta = d²-R² = v²+2av >= v²+sqrt(3) R v,
   1-d² = v²+2v V_x >= v²+Rv.
```
Here v=UC>=mu. If Delta<=mu, then v+sqrt(3) R<=1, so d>=sqrt(3) R.
Consequently 2R²<=mu<=pi R/12 and R<=pi/24. Then
d²<=R²+mu<=3(pi/24)²<1/4, impossible. Hence Delta>mu.

Also 1-R>mu. For R>=1/sqrt(3), adding the two inequalities gives
1-R²>=2v²+(1+sqrt(3))Rv>mu(1+R).
For smaller R use mu<=pi R/12.

## A bound at both ends of a diameter

At a hull vertex J fix a diameter partner K. An ordinary minimum
neighbor S is a site of I or a hull vertex having no common diameter
partner with J. Then KS>=1-mu>R and KS is not one, so KS=d. There
are at most two such neighbors by circle intersection.

**Claim.** The two ends of any diameter JK together have at most
two minimum neighbors in I, counting pairs with multiplicity at
their hull end. Suppose instead that J has two and K at least one.
The two at J have directions at angles ±theta to JK, with
```
        2 mu cos theta = 1+mu²-d².
```
Thus 0<theta<pi/2 and theta>=pi/6, since their mutual separation
2 mu sin theta is at least mu. Every minimum neighbor of K in I
has the same unsigned angle to KJ. Choose one, and choose a minimum
neighbor of J on the opposite side of JK. In coordinates J=(0,0),
K=(1,0) the chosen sites are
(mu cos theta,mu sin theta) and (1-mu cos theta,-mu sin theta)
up to reflection. Their squared separation is
```
   1-4 mu cos theta+4 mu² = 2d²-1+2mu² <= R².
```
It follows that
```
 mu²+sqrt(3) R mu <= Delta <= 1-d²-2mu²
                  <= sqrt(3) mu-3mu².
```
This forces R<=1-4mu/sqrt(3). But using cos theta<=sqrt(3)/2,
```
  2d²-1+2mu² >= 1-2sqrt(3) mu+4mu²
              > (1-4mu/sqrt(3))²,
```
since 0<mu<=pi R/12<sqrt(3)/2. This contradiction proves the claim.

## Charging all minimum pairs

As in the sixteen-spoke proof, Delta>mu implies nested supports at
any minimum pair inside I or inside H. Indeed, exclusive contacts
would give 2 Delta<=2 mu by subtracting four squared distances.
Thus there are at most 16−6=10 minimum pairs inside I by consecutive
arc contacts. Every minimum pair in H touches H_6 since two
nonsterile centers each have at least two contacts and share at
most one. A hull vertex of diameter degree at least two has **no**
minimum neighbor in I: such a neighbor would be a common d-contact
of two of its diameter partners, forbidden at an occupied junction
by the sixteen-spoke reduction.

The good rows have just three labeled diameter graphs. Digits denote
the original H labels.

* **03 14 25 26** or **03 14 25 36**. These are two isolated
  diameter edges and one three-vertex path with H_6 as a leaf.
  The isolated edges contribute at most four H-I minimum pairs in
  all, by the claim. The middle of the path contributes none.
  The two leaves each have at most two ordinary minimum neighbors.
  This counts all remaining H-I pairs and all ordinary H-H pairs,
  because every H-H minimum touches H_6. At most one shared-partner
  minimum pair is left: the two leaves of this path. This gives
  at most 4+4+1=9 minimum pairs touching H.
* **03 14 25 26 36**. Here 14 is isolated and the path is
  0,3,6,2,5. The isolated edge contributes at most two H-I minimum
  pairs and the two leaves at most four. The three internal vertices
  contribute none. For a minimum pair H_i,H_6 each diameter partner
  of either end must be at distance at least 1-mu>R from the other,
  hence joined at one or d. On each of these rows the checker finds
  at most one candidate i. Thus this time at most seven minimum
  pairs touch H.

Together at most nineteen pairs have length mu, impossible.

## Replay

Run `python3 good.py` with assertions enabled. It imports the preceding
sixteen-spoke checker and replays its rows using the same conventions.
Pass `--good` to list every good row and its common-neighbor sets.
The counts by the three graphs above are respectively 28,28,4 when
e=4 and 4,4,0 when e=5. See `receipt.txt` for the default output.

