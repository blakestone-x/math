# Independent internal review of the path-forest construction, 2100

**PASS** for these exact SHA-256 digests:

* theorem.md 52a463f08b5b88d3072ea2528fb33834ec6e4c26ec3c539375c79c12b5792639
* verify.py 530f551812ed97e827f139048875b8f3653a2e63047dde6eddf4b3d0773a54bd
* replay.txt 4379c6e424020782baf56f16cec627fee538127d27092e2cb6e8b10486e568b3

This is a nonauthor review of the deletion theorem, not a new
independent review of the concentric-ring input 2089. I checked the
latter's scope: odd $H\ge13$, all three exact surviving ranks by
offset, the two-ring antecedent of Vesztergombi, and the radial
inequalities used here. No assumption of angular genericity enters.
In particular deleting an outer vertex can remove a pair but cannot
promote another pair **into** a tied value. All three values remain
realized by the positive counts below.

* Multiplication by $m=(H-1)/2$ sends step one to offset $m$
  and step three to $m-1$ modulo $H$, since $2m\equiv-1$.
  One deletion separated from the next by $L_i+1$ leaves an
  induced path on $L_i$ vertices. No outer isolate survives since
  $L_i\ge2$. The forbidden inner positions from distinct deleted
  centers could overlap only at traversal offset two, impossible
  even at the cyclic wrap. All $H-2h$ remaining positions are
  eligible, independently: each contributes precisely two $B$-pairs.
* Each deleted vertex removes two incidences of the step-three
  graph. Each doubly removed edge is corrected once and is a
  single length-three gap, since a sum of two gaps is at least six.
  The orientation by forward three is unique as $H>6$, regardless
  of $\gcd(H,3)$. Thus the outer contributions are $H-2h$ and
  $H-2h+e$ at $D,A$ respectively. The full middle ring supplies
  $2(H-h)$ pairs at each of $A,B$. The smaller-ring comparisons
  exclude every extra isolate-isolate pair at these levels.
* $M=H-4h+e$ counts the excess path lengths because the only
  negative summand in $\sum(L_i-3)$ is a two-vertex path. These
  formulas yield exactly the two excesses $M+h-t$ and $t-h$.
  Their strict simultaneous positivity is equivalent to
  $h<t<h+M$; the proposed choices satisfy the upper index bound.
  I checked the stated parity restrictions and the $31$-site
  example separately.
* The punctures do not affect the $t$ aligned minimum pairs.
  Indeed $\sin(\pi/H)<1/4$ as $\pi<13/4$, so
  $1-r<.5/3.34<.15$ and $q>2r-1>.70$. Hence
  $r-q<1-r<2q\sin(\pi/H)$, strictly below all same-ring
  nonzero lengths. Distinct directions strictly increase the
  relevant radial separation. Thus the minimum has exactly
  $t$ pairs for every permitted selection, not just a chosen one.

Cold `python3 -IB verify.py` replay matched the receipt byte-for-byte.
Independently there are $\binom{H-2h-1}{h-1}$ ordered gap lists
for each order and component count by subtracting three from each
gap. Summing over the diagnostic range gives 4,489 lists, or 60,579
rows after weighting by $H-2h$, agreeing with the checker.
The theorem gives examples, not an upper bound or a counterexample
to the two-rare-distance problem. No external review is implied.
