# Independent analytic audit — 2001, path + edge with q=2

PASS. Exact general_132_persistent_2125/p3q2_v1:

- theorem.md d2eaa7ffa8f4117c8f776e595ac3c1701410b1c80990e825745dd2385ac3250e
- verify.py ea8c8349eafcf5cc8e815a4f94aa5bd09fe070272c4b4c8872485e98155522b8
- replay.txt a3ae890c0927f4ad05c17fa245d4afb30c5d3f57340a284096eb7eac0655f67c

Cold python3 -B verify.py | diff -u replay.txt - returned no
differences: 51,719 word/mark patterns, 558,106 mutual pairs,
132 ledger cases and 2,850 radial samples. The proof is analytic.

## Geometry

The two occupied separators in 1960 exhaust the component gaps,
leaving the eight outer contacts and no active unit entries.
The partitions PT|SQR and PS|QRT have just QR as a joint
two-element class. The only feasible junction is the bisector
point nearer P. Direct subtraction gives the stated strict
BL<BP when BQ,BR<=1. The quadrilateral midpoint identity uses
both PQ and ST as diagonals; D²<=2d²<1+d², as required.

In table (5) the bracketing contacts remain unit to the opposite
neighbor independently of whether their own marks survive. For
the P row these use the last Z,W and first X,Y cells; for S,T
the last X,Y and first Z,W; for Q,R one bound is L and the
other a cut contact. A missing mark implies j=1, so in the
deficient row the remaining endpoint is actual. Relative to
M's open mate semicircle, the two cosine inequalities force
every single between U and V even if the normal V position
on M's circle itself is infeasible. Distance to the nearer
or farther neighbor is strictly monotone in the stated direction.
On a deficient row the farther of two singles from the actual
endpoint U bounds their mutual distance strictly; on an intact
Q,R row when L is absent the BL inequality supplies the
unselected-endpoint test. The d-disk meeting the P-unit circle
can have at most one tight member strictly beyond its feasible
endpoint in the same half-turn. The lost P-end mark accordingly
pays the only extra possible single-junction contact.

Visible witnesses are genuine in F: cut partners, present outer
marks and L at Q or R when needed. All H flanks meet 1899.
On a deficient active-cut side the two 1963 witnesses have
lengths D,1; the opposite outer contact must survive, their
separation is subunit and they lie on the same side of the
given side. The other side types use a common-radius calculation
or two actual cut partners. Thus even an exterior single's
far-chain scan charges just the two neighboring positions.
The unsupported singleton in (3) has at most two contacts by
the strict intermediate sign, including width π/2.

## Ledger and equality gates

Each cut interval end can expose one turn or a two-corner
component break. The only exceptions beyond the two staircase
accounts and the actual k absent marks come from neighboring
blocks at the two ends of S,T and next to Q,R. A missing
entry replaces its flank rather than adding another. A shared
position between the S,T rows uses both slots, and the two
groups together therefore use at most 2+b_S+b_T. The two L
extras account only for their own surviving P mark, so a
deficient P row has at most one L-to-cut and one L-to-single.
The resulting arithmetic agrees also when both staircases
are singleton cells. For the single-cell overrun all first
four marks must be present since PT and SR require both
respective reverse tests. Equality in the R and P rows forces
the indicated B,X,Y ties; the R slots force b_R=0.

Reflection about the PS bisector indeed puts X below and Y
above PS at separation one; squared PX=2(1−sqrt(1−PS²/4)).
In the PL frame x<0 since 2wx=−δ. With PZ_u missing, the
reflected B gives −4u_0 x=δ and then u_0=w/2 forcing m=(a+h)/2,
outside the radial cap. With PZ_u retained both Q charges
are obligatory; in particular RW_v implies QW_v=1. Reflection
of W_v and X forces B on PL above P, and the other reflected
pair Y,Z_u has equal positive ordinate and separation <=1,
so the angle to PL is <=π/6. Expanding QX²−BX² gives
p+wx−2(h−1)m=0. Both branches h<=1 and h>1 contradict
δ/2< p/(h+a), the latter with m<9/20 and h+a>20/11.
No transfer from the q=1 candidate is needed.

Scope: n>=19, diameter graph a two-edge path plus disjoint
edge and isolates, both gap pairs carry cuts. Not a statement
about one occupied gap or no cut. No formal or external review.
Independent reviewer: left_0652.
