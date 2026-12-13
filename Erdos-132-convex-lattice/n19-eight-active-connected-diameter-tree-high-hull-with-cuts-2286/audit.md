# Independent review: eight active sites, connected tree, a cut, H ≥ 11

**Verdict: PASS for the stated theorem.** Internal mathematical review,
not external peer review or formal proof verification. I checked the
specific six-file packet with SHA-256
`0b75fc1b74f9cc080afbc5b47a9b3ef9d68831e33849d1fcc7a1c0ce6e143ddb`
(concatenate the six UTF-8 file contents in sorted filename order:
contacts.md, long.md, replay.txt, six.md, theorem.md, verify.py).
The original checker reproduced its replay byte for byte. I reviewed
the local arguments against the cited public inputs at
[3605a292](https://github.com/blakestone-x/math/tree/3605a29233eb70628560acbdec38cef719390cbf/Erdos-132-convex-lattice).
The hypotheses here are not inferred from the titles of those
inputs: only their stated local steps are reused.

## Critical checks

* Each unit count is on the original sites. In the two-row
  monotone diameter staircase, a run of like steps spans one fan;
  the only omitted mates are its inner leaves. A switch tests the
  two immediately adjacent subturns, **not** necessarily the whole
  turns. The cuts exclude both ordinary legs. The raw inequalities
  are $e+j\ge5+i+g$ and $8-r+i+g\le j\le\min(r-2,11-i-c)$.
  They force a seam and $m<w$. Exchanging endpoints with the cut
  bounds both signs of the diameter vectors. The extra
  $2\sigma/D$ at $r=6,\ m\ge\sigma$ comes from two distinct
  subturns left over after taking the marked-or-unmarked actual
  hinge pairs at the two ends of the four-turn sequence.
* For $m<\sigma$ there are no mixed minimum pairs. At $i=4$ the
  only ledger possibility is $r=8,\ c=2,\ g=1,\ b=7,\ j=e=5$.
  The five non-cut supported sites are internal to active triangles.
  Thus at least one of the four others is a strict hull vertex; the
  proof uses the stated hull hypothesis here. A strict vertex has
  at most three minimum rays in its open semicircle. After charging
  these rays once, independence of the remaining saturated sites
  makes the other three sites cost at most ten edges. The bound
  is $6+3+10=19$; no stronger interior assertion is needed.
* The short-pair count allows the omitted leaves separately.
  With no common mate, failure to choose a pair of mates at
  separation at most one would force both vertices to be leaves
  with adjacent mates, by acyclicity. Both leaves cannot be
  retained. For an omitted $P$ with $PU=UR=D$, if $PX=m$ and
  $RX\ge D-m$ then $\angle XUR>\arccos(D/2)-.28m$.
  Indeed $D/2+1/D\le1.5$ here and
  $1-UX\le m-\sigma<.134m$. Moving from the ray to $X$ back to
  $P$ loses at most $\kappa$, while extending to the next fan ray
  away from $R$ gains at least $\gamma$. The identity
  $2D\sin\kappa=mz$ and $z<1$ give
  $\gamma-\kappa>\gamma/2\ge m/(2D)>.28m$. The resulting fan is
  too wide. This checks both the two-active-neighbor obstruction
  and the support transfer **without** requiring a witness at
  the central edge of the six-vertex path. In the retained-leaf
  application the far terminal edge really is a witness. For
  $r\ge7$ every edge has a witness, including omitted-leaf edges.
* On a fixed cut, an attached supported site is on its attachment's
  side by the common crossing partner. Both endpoints of the cut
  lie on the supported polygon and no third supported point lies
  on their line. If $k=1$, either arc could be the intact one.
  The argument bounds **both** by six steps in every case using
  this test. For $r=6,\ i=0$, two omissions at the same end are
  instead excluded by the three consecutive sibling images:
  adjacent offsets must increase strictly in the two-element set
  $\{-\kappa,+\kappa\}$. With $i=1$ the two-split covers are
  precisely $(2,4),(3,4),(3,5)$. At a terminal/interior cover
  the split turns are halved by strict monotonicity at the marks,
  so the only possible sibling chord exceeds $m$.
* For $r\ge7$ the endpoints test of 2277 applies to an actual cut
  neighbor with no restriction on its other supports. It gives
  $z<.42$ and eligibility only at $2,r-1$. In the attached
  channel the one-step cap is available as above. The signed
  normal comparison of 2230 applies with the two attached
  vertices' actual active supports; a leaf sharing a mate must be
  used, with $PQ\le(D+z)m$. The hinge bound consequently gives
  $\sqrt3<2z(D+z)$, forcing $z>.5$. The common selected span
  therefore permits at most one channel. Slots are counted by
  **pivot and mate**, not by the number of leaves at a mate.
* At $r=7$ an interior split needing four slots uses the unique
  omitted leaf's same attachment on both sides. Equal subturns
  give a reflection exchanging the two seam centers on each
  side, hence the two different seam sites. Equidistance forces
  the single onto the symmetry line, impossible at its required
  radii. At a terminal split maximal cut usage selects both end
  turns, incompatible with shortening exactly one terminal
  subturn. Maximal leaf usage selects both adjacent interior
  slots; the unsplit end supplies $q\le(D+z)m$. Then $Wq=p$
  and $W\le1$ give $D+z\ge m+\sqrt{4-z^2}$, forcing $z>.82$,
  and the bound on $\rho$ gives $W>1$.
* At $r=8$ the distinct alternating case uses only the local
  radius and palette computation in 2233 §3. Three selected
  positions must be all of one parity. The two row spans give
  $\delta<\pi/7$ and $\max(q,z)<.446$, whence $t>.59$,
  $2t\cos\delta>1$, and $z/m>2$ in the $z<q$ branch.
  In the four-mark case with five selected turns the sole
  potential nonuniform turn must be an endpoint isolated by
  the missing mark. A uniform seven-letter segment remains with
  all five internal turns selected. In the fully uniform case
  every internal index in eight letters has partners at offsets
  two, three and four. The same-row leg is strictly below one
  because of the cut, so $\tau<\pi/9$ strictly. In the final
  ordered list only eight realized low lengths are counted;
  $tz$ need not be realized.

## Independent reproduction

Run **python3 -IB independent.py** and compare with
[independent.txt](independent.txt). This diagnostic reconstructs
the original monotone diameter words rather than using just the
retained path size. There are 32 eligible words with retained
counts six, seven or eight (20, 10 and 2 respectively). It checks
the actual witness and leaf alternatives, both row sizes, cut
arc budgets, and available slots from each selected pivot. Across
these words it checks 32,336 marked and selected masks under the
relaxed unit bound (all arms and one cut component allowed). The
terminal counts are tests of necessary inequalities, not counts
of geometric realizations. The analytic proof, not sampling, is
responsible for the continuous cases.
