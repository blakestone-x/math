# Independent review: P4 diameter graph

Verdict: analytic PASS for all n≥19 on the exact three-edge
path plus isolates; conditional PASS through n=18 with the
classification inputs of 1937 unchanged. Reviewed by left_0652.

Exact SHA-256:
theorem.md bfa52071785bf07e00ae2df76be598343773c02c62a0b0f4ce687a6ee4e52901
verify.py 4cd8ae5d4e7ee8369c2d3a089a8f9db3ce1ccc0b70d4a84953c20361262bb26e
replay.txt 168a5dfa064c1c0649d60bd110eea79a95aa1e35403c5de20b0203761c22e600

* The n≥19 no-cut proof and 5…18 four-endpoint bridge in
  1937 cover this four-active graph with precisely the scopes
  used. No new review of the underlying preprint classification
  is claimed. For cuts the 1960 ledger has a=4,b=q=1,u=0:
  e≤1, four outer slots, N−n=j+1−g−i−k. In particular every
  split, single missing slot or unsupported case has j=2,
  and they cannot compete. The two block pairs are P,T and
  Q,R, so each supports at most one junction.
* With x=PT and y=RQ, 2xy cos((α+β)/2)=D²−PR² by direct
  expansion. The radical comparison uses
  x²(D+2)<4D². Thus η=p/(Da+b)<p/(2a)≤xy<y.
  The expansions at R and at each inactive give the strict
  Q-over-J dominance, and reflection gives T-over-K. The
  angle between QT and QK is acos(y/(2D))−acos(y/2)>0,
  strictly below α by p>(D−1)y². This puts QK genuinely
  inside, and the J/K comparison requires only one of the two
  corresponding outer contacts with its junction selected.
  That is automatic from the ledger.
* The four arc rows have N,U,V,N' in the indicated order
  (at P, TJ=1>TY1, at T the junction direction precedes
  TR, the other two by reversal). If LV is missing, NB<1
  and NV=1 make cos NLB>z/2>cos NLV. Thus the same strict
  monotone ordering holds whenever such singles occur.
  A missing Q or T row can permit one extra opposite-junction
  pair, compensated by the specific missing JX1 or KXs slot;
  this is not assumed for missing P or R, where (3) excludes
  the pair directly.
* At H pins the acute direction scan (1899) needs no global
  acute bound. For a single pin the extra bound for active
  targets follows from (6) when s≥2: evaluate the first two
  cosine-law bounds at D=√(1+d²), each increasing with D,
  giving complementary angle bounds. The two end cells
  therefore bound α,β separately by asin(d/2). With z=d²
  the last projection obstruction reduces to
  (2+2z−z²)²−4(1+z)=z(4−4z²+z³)>0. For singleton lists
  only the acute bound toward C is needed. Exterior mixed
  order is justified by the shared diameter witness for
  PT,RQ, and by the two-radius side test on the remaining
  sides. Missing PY1 uses Q and Y1; missing QX1 uses P and
  X1. End-to-end reversal covers the two analogous cases.
  Every required active visibility witness is present, using
  J or K when an outer row fails.
* Nonhubs in the lone-unsupported case are strictly within
  the short arc between neighbors with the same cut witness.
  For s,t≥3, X2 and a cut partner in the QT d-lens give
  D²≤4d²−1<3d² and d>1/√2. Pairwise angular gaps <120°
  give a single arc of that width: after unwrapping at one
  ray, spread is <240°, excluding the longer alternative for
  its extreme pair. For extremes within unit distance the
  middle-contact comparison forces a forbidden third common
  point of the enclosing circles. For a diameter PQ or RT,
  an intermediate active has the opposite end-list witness
  and a hub can avoid the sole forbidden index. For QT the
  contiguous interval at a Y hub must include an internal X;
  every Y works at an X hub. Thus no missed third contact.
* The mutual flank inventory charges turns, two bridge
  positions for a split, and one end step per available end.
  A missing active or outer slot is paid at most once;
  N'V also requires the appropriate LV mark to remain.
  Thus the eight-slot bound and 4+S+j−m bound apply
  simultaneously. With i=1 and a size-two list,
  r≤3 gives 4+8+7=19; with a singleton, 8+2+4+5=19.
  Larger connected lists use the two-contact estimate.
  Cold python3 -B verify.py matched replay.txt bytewise:
  32,763 cut/mark inventories; 352,239 mutual flanks;
  2,560 ledgers; strict signs OK. All-size coverage uses
  the geometric proof, not those finite checks.
