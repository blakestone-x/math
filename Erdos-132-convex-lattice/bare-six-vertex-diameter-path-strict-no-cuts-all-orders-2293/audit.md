# Independent 2293 mathematical audit: FINAL PASS

Authored none of the new P6 argument. My 2265 is an independently checked
public input; I checked its local uses again rather than relying on the
weak-gap conclusion to infer any strict-gap claim. Reviewed theorem
85eda763713d05a0b0c6bde98d80e63a9bd94c6ea3d41108eaf3db9e98dd2268,
verify.py 869cfe322cb97f5183b261a362b0a1658a88afedcd0fd4a99cc2d037fcdb87e8,
replay.txt 0703513cbc7fd8b94699f49882aeecd90c7ac56f9c0fcaa12cd0d0607f6a4858.
Cold execution exactly matches; reviewed the nine linked files at
b1938aa83a8485ebd71c83c6ad68e8078ee57016. The theorem is n>=20, one
bare five-edge diameter path and no unit cut, m<w. Its n>=19 corollary
uses 2249 for n=19 only and 2265 for m>=w. No 2267 extrapolation or
held inputs are required.

1. All 120 cyclic orders with A first reduce to ACEBDF and its reverse
by disjoint diameter crossings. The diagonal sum filter gives just the
three switches and two same-row legs: BE really is a permitted unit
despite being an ordinary side, AF is not. The positive-arc/no-triple
interface of 2255 applies. Counting all six junctions in e+j>=7+i is
correct. At e=5, alternation and the equal two-step leg sums force a
common turn (factor 2 cos((alpha+beta)/2)>0). Equality of the switch
and leg then gives sin(2 alpha)=cos(3 alpha/2), hence alpha=pi/7 since
4 alpha<pi; this is exactly 2224, with all isolates allowed. At smaller
e the endpoint exchange of v5 and -v1 uses AE and BF, both <=1; the
two disjoint successive-turn pairs give the other 4 tau. The angular
polynomial endpoint in (3) fails even at 1.2604. In particular the
stated D/d squared margin against 1.618^2 below is strictly positive.

2. Without a common mate the two cross arms in Ptolemy are at most unit.
With a common mate, z' cos(y/2) is bounded at z'=1, and
(2-D)sqrt(1-1/(4D^2)) decreases since its derivative multiplied by
the radical is -1+1/(2D^3). These give strict exclusion of active
distances <=w. The cone at each active subtends <60 degrees. A middle
supported minimum neighbor of a supported pin must have normal within
60 degrees of the opposite pin normal: subtract the two intervals and
use the two minimum angular gaps separately. This contradicts normal
difference <=D+m. For m<=w/sqrt(2), an unsupported pin with four or
more supported minimum neighbors would require the normal arc of span
<120 degrees to include two whole nearest-neighbor cells of width
>=60 degrees each. Its supported degree is therefore <=3. The small
branch indeed forces i=3,e=4,j=6. At larger m the straight-line graph
of isolate pairs <=w is planar by the diagonal test; three rays in an
active cone violate minimum separation by the 30-degree test. Hence
at most 2n such pairs overall, excluding a second rich length <=w.
For e=4 with both legs marked, reflecting B and E about the bisector
of AF is valid even at BE=1. Projecting the alternating sum on the
normal to the mean direction yields exactly the displayed sine
identity. One unequal inner turn makes only its left side nonzero;
one unequal outer turn gives a multiplier >1. The all-equal case
makes both legs and all switches agree within their own classes, not
four marks. Thus the stated ordinary-junction alternatives are complete.

3. Without a marked leg the terminal seam projects radially, giving
the strict d>1/D bound. Otherwise AF=x, BE=y may include y=1, but
both still satisfy x,y<=1. The two opposite witnesses in 1963's
local comparison allow equality on all non-diameter cross arms. In
the AE=1 coordinates the signed junctions turn inward by subtracting
theta0, rho0. Expansion gives BF^2=1+2p+2xy cos(theta+rho); xy>=p,
so both angles are in (pi/3,2pi/3). For actual X,Y,
delta<=1-XY^2<=p^2/(2xy sin u sin v)<=2p/3, regardless of BE=1.
The gap between (5-2D^2)/3 and (2-D)^2 is (D-1)(7-5D)/3>0;
the square margin for D/d follows from the rational endpoint.

4. AC,DF,AF lose against EF,AB,CD respectively by strict diagonal
sum. CE=d would force AE=1 and thus X actual. The two unit rays at A
are ordered by their distances to F, giving CE<CX<=d; reversal
handles BD. The exact 1908 threshold was checked: an active pin with
three supported d-neighbors requires a diameter to an isolate. The
transpose at an unsupported pin requires an isolate unit witness at
the middle active target, which is why missing-center exceptions are
counted explicitly. Four selected junctions omit at most one incident
center, five or six omit none.

5. At neighboring pivots the two other diameters cross, placing both
bisectors on the same side of the pivot edge. The signed Cartesian
expansion and rationalization in (9) check; the ratio of the larger
half-sine to the smaller is <=2/p by the product lower bound. The
central seam estimate uses only geometric neighbors to bound the
whole opposite arc. At A, cos(FAB)>AF/2 even at BF=1 follows from
p>sigma*AF^2. Since cos(XAB)>=D/2>AF/2, equality FX=1 puts X strictly
opposite F about AB, and likewise Y opposite E, with no selection
assumption. The angle at A to S_B is positive and strictly less than
that to X by the triangle and CX<1. Every ray to K from A is acute
to AB. This validates both the signed first comparison to X and the
strict AZ*>sigma at a crossing with the ray AS_B (which is not AB).
The latter handles the other parts of the B arc by short-arc clipping
even when Y is absent. Reversal fixes X. When X alone is absent and
S_B Y=d, an A single has greater angular deviation from AY, still
<pi, contradicting the isolate diameter bound. The corresponding
E/F exclusion is disjoint. Thus at most four contact endpoints are
allowed with a single missing ordinary junction; with neither missing
only XY is allowed. Interior isolates are strictly within a disk
containing the entire convex body. The mixed, active and isolate bounds
sum to <=20 with all endpoints included.

The independent supplement (Python 3 / SymPy 1.14.0) enumerates the
crossing orders and repeats the ledger with the weaker unpruned active
cost 5-e, giving maximum 20 in each orientation. It checks exact
rational margins and symbolic Cartesian identities; no numerical
sampling is used as proof.
