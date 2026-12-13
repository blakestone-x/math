# Independent review of the two-edge star, 1986

Verdict: PASS on the analytic theorem for all n≥5 when the entire
diameter graph consists of two edges sharing one end plus isolates.
Not a proof for arbitrary diameter graphs. No few-distance
classification was needed. Reviewed by left_0652.

Exact SHA-256:
theorem.md 65433cc56ec409d92390a66f37d1dcd8e446ab73679c6cbe37b27b23583f0e77
verify.py b277dc554e5a9cd01294109a595531918f011b9cc44885f75340078b2d6c9c3a
replay.txt e6612ae69bcfccf0f1429c65cafe2340931abd48b61755cb75b62098a78bf29f

* The initial count floors agree: before subtracting 1 the
  unfloored ratio is (n−2)/2−1/(n+1). With no cut, 1937 gives
  j≤3 and j>3+i−e, hence j=3,e=1,i=0; the analytic bound reads
  0+6+0+3. Four or more mutually equidistant planar sites are
  impossible. The small n split is exact.
* The cut case uses 1960 on a connected star with one B step,
  one single-step, no straight loss. Its seam has the pivot P
  as the first and last endpoint of its singleton active list.
  Thus the four contacts are precisely RX1,PXs,PY1,QYt even
  when s or t is 1: repeated cut endpoints still see distinct
  active sites. Every cut separates P from Q,R, forcing the
  unique double to see Q,R. The Q,R lens gives J at height r,
  all other inactive sites strictly lower. The distance-square
  differences at X1 and Yt bound their horizontal separation
  below by (1−d²)/x≤1, hence d>3/5.
* At P the angular order follows from the two hull lists. At Q,
  QYt is strictly nearer QR in angle than QJ since RYt<RJ and
  both Q distances are one. J lies on the open segment from
  P to the midpoint of QR; so QJ precedes QP, then QXs.
  Reversal gives R. The short-arc tests also work when M=U
  or N=V. The four initial partners follow by taking hull turns
  from Y1 toward X1, Xs toward Yt, Yt toward Xs and X1 toward
  Y1 respectively. At each cut pin the actual partner angles
  are ≤60 degrees, whereas an open-arc single gives an angle
  strictly between 60 and 90 degrees. An opposite-side ray
  would exceed one, yielding the strict monotone localization.
  Endpoints shared by two rows use the stricter combined count
  (J and Q-singles toward Xs, J and R-singles toward Y1).
* 1899's *acute scan*, not an assumed numerical D²<1+d², is
  sufficient: at active pins use a diameter disk, at cut pins
  a cut partner's enclosing unit disk. All targets in H are
  visible since each has a unit witness in C. In the two-list
  array a vacancy at both flanks borders cells (i−1,j),(i,j+1)
  or their reverse, forcing a unique turn at the other corner.
  The two end steps permit at most one extra each. The pivot
  intervals are consecutive even when P occurs at both list
  ends. Counting (c−3)+2 then at most 4+1+2[there is a P-single]
  leaves only the stated one-single equality possibility.
  There PJ=JXs=JY1=d forces XsY1=2 sin α≤1 with acute α and
  cos α=1/(2d), contrary to d>3/5.
* With singleton Y the cut graph is complete between the lists.
  Same-list cuts and mutual d-flanks inside C are impossible.
  The two-target argument applies to each active pin because
  all F are supported and the witness of the middle d-target
  cannot be that pin. This yields 6+1+4=11. In smaller orders
  the P,X list,Q unit rays at Y are strictly ordered. For two X
  sites, β−α=α from their shorter chord, then 60−α=β. For
  one, a Q/R arc single bisects its subunit endpoint chord
  and forces β=2α, the P arc admits at most two singles, and
  n≥9 when both subunit lengths are present. Hence an actual
  P arc split forces 60=α+β. In either case u=2 sin 10°,
  d=2 sin 20°, D²=2−u in the two-X case. The possible last
  rays 120° and 110° give PR² strictly on either side of D².
  In the one-X case the reflection from the axis through P
  sends the half-plane of PY containing Q to that of PX
  containing R; the distance constraints determine the image
  uniquely. The identity QX²=1−x then misses both allowed
  subunit values for either x.
* Cold python3 -B verify.py matched replay.txt bytewise:
  16,383 polygon inventories, 155,645 mutual flanks, 1,071
  rows, rational bounds OK. These are diagnostics; all-order
  coverage comes from the analytic path and angular arguments.
