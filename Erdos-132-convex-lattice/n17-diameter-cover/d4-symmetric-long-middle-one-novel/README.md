# Long-middle symmetric short arc: no one-novel true crossing at seventeen points

**Theorem.** Let an ordinary seventeen-point planar set determine at most eight distances and have diameter vertex-cover number at least four, and let a degree-four diameter vertex have unit-neighbor angular gaps (a,b,a), with 0<a<b and δ=2a+b<π/3. Every true crossing relative to that star reveals at least two distinct novel distances in its two anchor-incidence lists. More sharply, the surviving one-novel support with identical lists (a,b,N,U) permits at most one additional point in any at-most-eight-distance extension; the other three rows permit none. This does not investigate crossings revealing two or three novel distances, or the other angular regimes.

Start with the independently replayed [long-middle manuscript](../d4-symmetric-long-middle/README.md) and its [addendum](../d4-symmetric-long-middle/one-novel-addendum.md). A true crossing with only one distinct novel tag there had both contacts and was reflected about the arc bisector, with both near-to-far lists one of
    (a,b,N,U), (b,N,δ,U), (N,b,δ,U), (N,a+b,δ,U),
where N denotes the sole novel angleified incidence label and U the unit. No actual existence or algebraic root uniqueness in these four rows is needed below.

## 1. Exhaustive directed cover of the four support phases

Use diameter coordinates P=(0,0), Q=(1,0), and anchors above PQ. Put γ=δ/2, β=b/2, and
    X0=1/2−sin γ, X1=1/2−sin β, X2=1/2+sin β, X3=1/2+sin γ,
    H=sqrt(1−X3²), Y_O=H−cos γ,
    Y0=Y3=H, Y1=Y2=Y_O+cos β.
The geometric sign of H comes from the separating diameter line. These equations follow from reflection, both opposite contacts, and the unit circle about O=(1/2,Y_O). They give the four squared incidences X_i²+Y_i² from P; also the near one is identically 1−2 sin γ. For each profile there are two known nonunit incidences among slots 0,1,2: require their exact old squared chord values 2−2 cos(t). The third gives the squared chord value S_N for the sole novel incidence. The trig routine uses directed Taylor enclosures; no approximate root location is a premise.

Domain bounds for the phase test are 0<a<b, δ<π/3, and δ>1/2. For the last, the near distance is strictly less than the old longest chord ell_δ in all four rows (if it is novel it precedes a shorter old tag). The unit far incidence then gives 1≤PA0+A0A3<2ell_δ<2δ. The initial closed rectangle 0≤a≤.35, 0≤b≤1.05 contains all possibilities. Subdivide the longest interval; branches meet along the split; discard only a certified domain violation, impossible H, or a separated old-incidence identity. Trigonometric arguments can be clipped above at 22/21 for δ and a+b, by the strict premise δ<π/3<22/21. Every nonexcluded phase cell lies in one of the following fixed closed rational boxes, each with radius 10^-9 in both coordinates, where each center is given by its numerator over 10^12:

| row | center a | center b | visited cells | max depth | enclosed leaves |
|---|---:|---:|---:|---:|---:|
| a,b,N,U | 260624213984 | 448798950513 | 577 | 61 | 3 |
| b,N,δ,U | 232041623598 | 402764963587 | 767 | 61 | 3 |
| N,b,δ,U | 194870985110 | 503023109076 | 725 | 62 | 3 |
| N,a+b,δ,U | 255787861653 | 339090686443 | 1067 | 63 | 4 |

In the extension check run on the **whole** fixed box, including possible infeasible parameter values there; only its enclosure properties are used. No phase is discarded for failing a numerical root solver or a small denominator.

## 2. Candidate enumeration without free hidden palette variables

Let K consist of the six distinct squared lengths revealed by the star and crossing: the four old nonunit chords, the novel incidence, and unit. Let R=|OP|²=|OQ|², also known as a function of the two phases. All seven support vertices are diameter endpoints. Each diameter endpoint X with mate Y uniquely maximizes (X−Y)·(Z−Y) over the set by Cauchy's inequality and the diameter bound. Thus the seven support vertices are in strict convex position and no three are collinear.

For any additional point classify its seven incidences as K, hidden first length, hidden second length. At least three are in one class. If three are in K, trilateration from their noncollinear reference triple gives a unique candidate for each assignment of three values in K. If three have the same hidden length, their circumcenter is the unique candidate, without knowing that length. For each of the 35 reference triples there are 6³ known assignments and one circumcenter, giving 7,595 rules per phase. This covers even extensions with two genuinely new distance levels and does not assert that the two hidden labels are distinct from R.

For a triple of reference positions X,Y,Z and squared distances r,s,t to a proposed point p, solve
    2(Y−X)·p=|Y|²−|X|²+r−s,
    2(Z−X)·p=|Z|²−|X|²+r−t.
For a circumcenter both differences vanish. All 35 reconstruction determinants on the fixed boxes are separated from zero. Every rule explicitly assigns an outward rectangle for its candidate point, then outward squared intervals for the seven incidences. The checker rejects a rule if a candidate incidence necessarily exceeds one, or if among the seven candidate incidences plus R there are at least three pairwise disjoint intervals all disjoint from K. The latter intervals necessarily give at least three distinct hidden squared lengths. Greedy earliest right-endpoint selection finds a set of mutually disjoint closed intervals; only strict separation is counted. These filters are necessary even without checking mutual distances of candidate points.

### Reference aliases, including rules which only nearly reproduce a reference

A known rule assigning to the triple exactly the known distances from an existing support point is not an additional point, by uniqueness. Further rules near support points are handled as follows, without assuming exact numerical alias equality.

If candidate p were extra and its distance square to a support reference B had upper bound eps below every supported squared length (including R), it consumes a genuinely hidden **short** value. Test all scenarios that R equals one of the six K labels permitted by its interval, and also that R is distinct:
* If R is distinct, the budget of two hidden values is already consumed by R and the short value. For every other reference Y with candidate incidence interval above eps and disjoint from all explicit labels except the actual tag of BY, that incidence must equal BY (or there is no candidate). Retain two such forced incidences to reject the rule.
* If R equals a K label, substitute that label in the base reference tag matrix. Aside from the very short value, one hidden value may remain. Choose all other reference incidences above eps whose possible explicit label is only their actual BY tag. Different tag groups must have disjoint candidate intervals to count this test. The second hidden length can interfere with at most one group. If after dropping the largest group at least two incidences remain, two incidences are forced equal to the corresponding ones from B.

Thus for either scenario p shares its distances to two distinct refs Y,Z with B. It must be B itself or the reflection of B in line YZ. The reflection is separated because its squared displacement is
    4 det(Z−Y,B−Y)²/|Z−Y|² ≥ 4 det(Z−Y,B−Y)².
Here |Z−Y|≤1 for the actual support. The checker takes an outward certified lower bound for this right-hand side over every pair Y,Z distinct from B, and needs eps smaller than that lower bound. It rejects the near rule only if every equality/distinct scenario for R passes. This procedure does not need exact field factorization or a root-identification equality such as R=N.

## 3. Exact extension results

| row | rules | known reference alias | excess diameter | excess hidden labels | near-reference alias | remaining rules |
|---|---:|---:|---:|---:|---:|---:|
| a,b,N,U | 7595 | 104 | 4591 | 2760 | 70 | 70 |
| b,N,δ,U | 7595 | 104 | 4070 | 3397 | 24 | 0 |
| N,b,δ,U | 7595 | 104 | 4377 | 3090 | 24 | 0 |
| N,a+b,δ,U | 7595 | 104 | 4119 | 3348 | 24 | 0 |

The surviving 70 *rules* in the first row are not claimed to describe 70 distinct points. The union of their outward boxes has a common enclosing rectangle of squared diameter at most 33111674134154/10^27 < 3.32·10^-14. This is smaller than every supported squared length. Moreover every surviving rule forces two pairwise disjoint hidden square intervals above this bound (counting R as appropriate). If two distinct additional points from the cluster were present, their strictly positive squared distance would be at most the rectangle bound and different from all six K labels and both hidden lengths forced by either rule. That would introduce a ninth length. There is therefore at most one extra point. Combined with the previously excluded one-novel rows this proves the theorem.

## 4. Portable two-novel extension improvement

In the earlier two-phase crossing reduction, when two novel incidences are exposed, the support reveals seven lengths and at most one hidden value remains. One may now keep only five of the seven support references for the reconstruction sieve. Among those five incidences either three use known labels or three equal the hidden value. Hence only C(5,3)(7³+1)=3,440 explicit candidate rules on the two phase variables are needed, independent of any free hidden label variable. Test incidence compatibility against all seven references and across chosen extra points. This is a finite reduction, not an exclusion of any two-novel profile.

More generally, if h labels remain hidden and at least 2(h+1)+1 no-three-collinear references are available, the same argument removes all free hidden label parameters from construction of the finite candidate pool. The pair-distance compatibility and total-palette checks still have to be done.

## Reproduction

Run the standalone JavaScript checker under Node and compare the supplied receipt. Fixed-point denominator is 10^27, every arithmetic endpoint is rounded outward, and square roots use an exact integer square root with upward or downward endpoint rounding. At a point angle the odd (13) and even (14) Taylor sums bound sine and cosine below and above; the actual evaluated angles are nonnegative and below π/2, so their monotone endpoint bounds extend to interval inputs. Bisections cover closed boxes; any unresolved depth, unsupported reconstruction determinant or non-closed residual cluster aborts. No ambient set enumeration and no finite decimal approximation of phases are premises.
