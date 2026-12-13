# A two-rank budget for separated insertions inside long diameter paths

Let the n distinct planar sites have largest three distinct distances
D>1>d in this normalization. Write μ for unordered pair counts and put

    p=D²−1,    δ=1−d²,    w=√(D²−1/4)−√3/2.

The entire diameter graph, apart from isolated sites, is obtained as
follows.

* Start with h≥4 disjoint paths, with positive edge counts t₁,…,t_h.
  Put M=Σ(t_j−2)₊. This counts edges of these paths joining two
  nonleaves.
* Choose a nonempty set of pairwise **nonadjacent** internal pivots U,
  each flanked in its path by at least two edges on **each** side.
  Thus W,P,U,Q,V are consecutive in that order for some W,V.
  Add k_U≥1 pendant neighbors to each chosen U. Each new vertex has
  just its one diameter to U. There are no other changes.

In particular the enlarged components have at least three nonleaf
spine vertices. The condition allows chosen pivots two steps apart,
and allows unmodified paths of any positive size. It does not permit
adding leaves at the end pivots of the spine.

A cut is a unit pair between inactive sites (sites not incident to
diameters). Ordinary jumps are the pairs of opposed gaps between
consecutive component blocks, as in §1. At each jump with cuts count
the number of connected components of its cut graph on participating
sites minus one; let ℓ be their sum.

**Theorem.** If δ≤p and μ(1)>n then

    μ(1)+μ(d) ≤ 2n+M−ℓ−2 Σ_U (k_U−2)₊.                      (1)

This is a rank-sum bound, not an assertion of rarity for arbitrary
path or caterpillar forests.

### Inputs

* [G: forest scan](../high-deficit-arbitrary-diameter-forests-2081/scan.md),
  §1 only through (S1), not the high-deficit no-skipping argument.
* [R: path account](../path-forest-two-rank-sum-2171/theorem.md),
  §§1–4 at δ≤p.
* The local interfaces used in R, in particular
  [A §§2–5](../adjacent-diameter-hinge-account-2146/theorem.md)
  and [F §§2–4](../mixed-fork-hinge-account-2154/theorem.md).

## 1. Inserting a row of leaves

Call the original path vertices the core actives. Remove all inserted
leaves, retaining the inactive sites too; primes denote counts on this
retained set, with the **original** lengths always used as labels.
Write q for the number of chosen pivots and u=Σ_U k_U, so n′=n−u.

By G §1 the active order consists of the two rows of each component
in opposite blocks. Removing the new leaves simply shortens their
rows. Indeed WP crosses both UQ and every new UL, and QV crosses
both UP and UL, forcing L between P and Q on the short mate arc at
U. Equivalently this is the intermediate-leaf rule of G. The ends
of the blocks and the ordinary jumps persist. All old actives still
have diameter partners; the inactive sites and cuts are unchanged.
Cuts cross the diameters, cannot split a mate block and thus remain
at the same jumps with unchanged ℓ. From the matching transversal
and same-row scan in G §1,

    D≤sec(π/(2h))<1.084,  p<.172,  D≤√2 d,  d>.909,
    x=PQ<d,   UW<d,   UV<d.

Here d>.909 uses δ≤p. These are statements at the original ranks.

For one insertion list the mates along that short arc as

    P=L₀,L₁,…,L_k,L_{k+1}=Q,      k=k_U.

By nonadjacency of chosen pivots, P has just W,U as diameter
partners and Q has just U,V. For X other than U,W,V, we therefore
have XP,XQ≤1. By (S1) the squared distance to X is strictly convex
along the arc as a function of angle: all its rays at U are acute
to UX, and the varying term is a negative multiple of the cosine.
Consequently XL_i<1 for 1≤i≤k, and a d contact there requires

    i=1 and XP=1,    or    i=k and XQ=1.

In fact the two neighboring values cannot both be at most d²,
and every intermediate value is at most d² by rank. Each of these
two alternatives gives at most one such pair. For example, set
P=(0,0), L₁=(a,0), U=(a/2,H) with H>0; a<1 by the same-row scan.
An X with XP=1, XL₁=d has fixed abscissa r=(a²+δ)/(2a)≤1.
A nonpositive ordinate would give UX²≥D²+1−ar>D². There is
only one positive choice. Reflect at Q. Thus for this U at most
two pairs of the two ranks are lost to all such X together,
both at d. Pairs between inserted leaves at distinct pivots may
be overcounted; that is harmless.

It remains to count W and V, both retained. From W the distances
strictly decrease from P to Q along the arc, and from V they
strictly decrease from Q to P. To see the first, put U at the
origin, the UP ray at angle zero and UQ at α>0. With
β=∠UPW the ray UW is on the side toward Q at angle π/2−β/2,
since PW=PU and PW crosses UQ. This angle exceeds α as both
α,β<π/3. Apply the cosine rule. The other case is the reflection.

Each of the two sides thus loses at most min(k,2) pairs of the
two ranks, including at most one at one. On the W side it loses
none unless WQ≤d; on the V side none unless PV≤d. Designate
the corresponding windows Q–U–P–W and P–U–Q–V, respectively,
whenever their diagonal is at most d. At equality every lost
length on that side exceeds d and can only be one: indeed this
requires k=1, since the k lengths are distinct. We include
this case. The center edges of the designated windows
are UP and UQ. No window is designated twice: a center edge has
at most one chosen endpoint. This remains true if two insertion
pivots share P as a path neighbor. Write b_U for the number
designated by U and b=Σ b_U≤M. We obtain

    Δ = μ(1)+μ(d)−μ′(1)−μ′(d) ≤ Σ_U [2+b_U min(k_U,2)],
    Δ−b ≤ Σ_U 2 min(k_U,2) = 2u−2 Σ_U(k_U−2)₊.              (2)

The loss of units is at most 2q. Since n≥2q and μ(1)>n, the
retained set still realizes one. It need not be rich at one.
D is unchanged.

## 2. The retained account without a richness assumption

We show that on the retained set

    μ′(1)+μ′(d) ≤ 2n′+M−ℓ−b.                               (3)

We use the **local proof** of R, not its conditional theorem on
a smaller population. For clarity we spell out the hypotheses
and where the necessary unspent units will come from.

Use R §2 notation locally: l=Σ(t_j−1) is the seam count; o,g,e
count occupied jumps and vacancies with one and zero unit legs;
c counts cut endpoints; a counts missing outer unit arms of the
occupied jumps. Off the active and cut polygon let s,j₀,ε,i
count singles, ordinary nonseam junctions, selected seams and
pins, respectively. Let v count window diagonals at one. R (2)
is the literal staircase count

    n′    = 2h+l+c+s+j₀+ε+i,
    μ′(1) = 2h+c+o−ℓ−g−2e−a+s+2j₀+2ε+v.

It uses only the unit scan, cut order and support arcs of the
paths, valid by R §§1–2: the matching and row bounds hold at the
old threshold d and one remains attained. If no d remains, this
already gives μ′(1)≤2n′−ℓ since o≤h and v≤M≤l, proving (3).
In particular we never substitute the next lower rank for d.

Suppose d remains. Here are the raw terms of R §§1–4, before
weakening any sum by the population of unit pairs.

* The active scan and the unit-disk witnesses in R §1 require the
  path structure, h≥4 and the displayed scale bounds of §1 above.
  All hold on the core. R §2's pin, cut, ordinary-gap and regular
  tests then give c−o+a+2i+g+2e, plus two per regular component,
  two per terminal panel, and one per single assigned there or
  at a separate fork bisector. These are the local A and F
  payments with exactly R §2's extensions behind each terminal
  edge. In particular the pivot-mark exclusion uses δ≤p, not a
  lower bound on j₀. There is no need to find a jump free of
  junction marks by unit richness: A §3 and F §3 orient marks
  between regular components consistently forward around the
  component cycle and charge regular-to-nonregular marks to
  the nonregular end. Between nonregular ends use their shared
  mark table once. The simultaneous demands and receipts use the
  same two incident jumps and actual cut partners as in R §2.
  These assignments work also across the cyclic seam. None
  estimates a multiplicity in a further restriction.
* Reserve one per remaining single and the window bases
  3−[diagonal≥d], plus each d diagonal separately. Each window
  costs at most two inward slots and one inner tie, as in R §3.
  Only a window with diagonal ≥d can need a further payment.
  R §3 pays such a demand by a single in the tie, or, for the
  seam-pair tie with both slots, by the directed single or
  terminal saving on the indicated side. This uses only actual
  slot use, the seam and radial comparisons and the previous
  panel bounds. It does not draw on unused **bases** at other
  windows. Each ordinary single belongs to just one account.

Thus the total d allowance, writing r for the number of single-edge
components and using l=h−r+M, is

    c−o+a+2i+g+2e + 2r+4(h−r)+3M−v+s
      = 2n′+M−ℓ−μ′(1).

We will save one per designated window. With a d-diagonal
the base is only two: a separate justification for the saving
is needed in that case. The d-diagonal itself always keeps its
separate payment.

## 3. A short-root test at a designated window

Consider Q–U–P–W with WQ≤d; the other designation is reflected.
Suppose its P→Q slot is used. By the actual slot definition in
R §§1–2 there is a retained Y with
YP=1 and YQ=d. We do not require its realization to be a
particular kind of single. These distances exclude Y=U,W,V.
For any inserted L at U, the strict arc inequality of §1 gives
YL<1, so YL≤d in the **original** set. Also r=UY≤1 since only
P,Q remain as mates of U and neither is Y.

Use directed angles at U from UP toward UQ, writing λ for UL,
α for UQ and ψ for UY, with 0<λ<α<π/3. All three mate rays
are acute to UY since Y sees their endpoints within one and
D>1. Use the representative −π/2<ψ<π/2, so the comparisons
are in a common short interval. Now YP>YQ≥YL implies

    α/2 < ψ ≤ (α+λ)/2 < α.

Indeed the first comparison puts UY nearer UQ than UP in
angle and the second puts it at least as near UL as UQ.
There is no limiting or realizability assumption on a
hypothetical L coinciding with Q.

The equation YP=1 gives f(r)=0 with

    f(t)=t²−2Dt cos ψ+p.

Since cos ψ>cos α=1−x²/(2D²)>1−1/(2D²), we have f(p/D)<0
and f(1)<0. For the latter use 2−1/D²>D for 1<D<1.084
by factoring (D−1)(1+D−D²)>0. Thus r≤1 must be the small
root, r<p/D. Subtracting the two squared distances gives

    δ = 2rx sin(ψ−α/2) < p x²/D² < p d²/D²,
    δ < p/(1+2p) < p−2w².

The last strict comparison follows from w=p/(√(D²−1/4)+√3/2)
<p/√3 and 1+2p<3. Consequently R §4 excludes inner ties
in **every** window: its two radial endpoints give
1−X(θ)J′²≥(p−(D−1)w²)/D>p−2w² on the indicated interval,
and the list monotonicity gives the same strict exclusion for
the two actual half-lists. In particular this designated window
uses at most its two slots.

## 4. A single cannot be needed from both directions

This lemma is for simultaneous use of the preceding test.
Suppose the two neighbors U,W of P in the core path are both
insertion pivots. Write Q–U–P–W–T in order. There is no single
Y at P furnishing **both** slots P→Q and P→T, i.e.

    YP=1,   YQ=YT=d.

Here single means ordinary site with just the one active unit
support. We need the statement only when both slots are actually
used. The proof uses neither a hypothetical perturbed leaf nor
a limiting angle.

First, D<1.045 and p<.093. Indeed the path contains at least
five consecutive nonleaf vertices from Q through T. In one
projective half-turn the core diameters have h ordinary turns
between distinct components and one turn at each nonleaf.
To recall the order argument, as the outward normal rotates,
opposite supporting contacts progress along the active polygon;
each oriented diameter gives strict contacts at its two ends.
Disjoint diameter endpoints alternate, and diameters sharing
an end are ordered by their other endpoints. Thus the two
ordered rows of each path give successive diameters in path
order, up to reversal and change of orientation of a whole
block. Each ordinary turn γ contributes at least 2√p/D:
add consecutive oriented diameter vectors and exchange their
heads to get 2D cos(γ/2)≤2. For any two consecutive nonleaf
turns a,b the opposite cross length in that window is at most
one. By the window coordinates of R §1 its square is

    D²−2xy cos((a+b)/2),  x=2D sin(a/2),  y=2D sin(b/2),

so a+b≥(x+y)/D≥√(2p)/D. Use two disjoint pairs among
the five turns to obtain (8+2√2)√p/D≤π. This increasing
expression exceeds 22/7 at D=1.045 (square with √2>1.4142).
The asserted bounds follow.

Take P=(0,0), U=(D,0), W=D(cos β,sin β), and write
α=∠PUQ, α′=∠PWT. By crossing, the coordinates are

    Q=D(1−cos α,sin α),
    T=D(cos β−cos(β+α′),sin β−sin(β+α′)).

Here α,α′,β∈(0,π/3). The ray PY is between PU and PW
by R §1 since P has a window on either side. Put θ=∠UPY,
θ′=∠YPW, θ+θ′=β and S=sin α+sin α′. Apply §3 at U
and W, respectively. With r=UY and ψ as there, and primed
symbols for the other side,

    sin θ = r sin ψ < (p/D) sin α,
    sin θ′ = r′ sin ψ′ < (p/D) sin α′.

Thus both sines are below .093, giving sin(β/2)<.093
and cos(β/2)>.995. For y=UW we have

    y = D(sin θ+sin θ′)/cos((θ−θ′)/2) < p S/.995.

Project Q−T on the unit normal (−sin(β/2),cos(β/2)).
Its projection is

    D[S cos(β/2)−(2−cos α−cos α′)sin(β/2)].

Since QT≤1 (same row), we obtain S<(1+.093)/.995<1.10.
The diagonal QW≤1 gives

    p ≤ 2xy cos((α+β)/2) ≤ 2Dy sin α,   x=2D sin(α/2).

Apply also the reflected inequality. Each sine in S is thus
greater than .995/(2·1.045·1.10)>.43, hence less than .67.
But the small root in §3 now gives

    r = p/(D cos ψ + √(1−D²sin² ψ)) < .70p,

since √(1−.67²)>.74 and √(1−1.045²·.67²)>.71.
The same holds at W. Therefore y<1.045·.70p S/.995<.81p.
Both sines must exceed 1/(2·1.045·.81)>.59, contradicting
S<1.10. All decimal bounds here are rational.

## 5. Simultaneous savings including WQ=d

If WQ<d, its base of three spends at most two: either P→Q
is unused or §3 removes the tie. This saves one using neither
a single nor a panel payment.

Consider WQ=d, with base two. Separate the following regimes
**globally**, so they never compete for a single.

* If δ>p−2w² then P→Q is unused by §3. The seam at U
  cannot be selected. In fact for its geometric junction J
  and any inserted L at U, let t=UJ≤w. From the perpendicular
  bisector frame, J lies on the inward bisector from U, so

      0 < 1−JL² ≤ 2tD(1−cos(α/2))
                  ≤ 2w(D−√(D²−x²/4)) < .16p.

  The strict left inequality follows from L being strictly
  between the two extreme mate rays. For the upper bound use
  w<p/√3 and D−√(D²−x²/4)<1−√3/2. But
  δ>p−2w²>.88p; hence d<JL<1, impossible for an actual
  J. An inner tie must therefore involve an ordinary single.
  Pay it with that single, leaving only the opposite slot
  against the base. As in R §3, single-tie payments belong
  to distinct half-lists. If a seam overrun in a different,
  undesignated window uses a directed single, its strict
  comparison in R §3 excludes that single from every tie
  for which we could be charging it. Terminal payments do not
  use a central single. No additional overrun is needed here.

* If δ≤p−2w² there are no center ties anywhere by R §4,
  so no ordinary overrun payment occurs anywhere. If P→Q
  is unused, only the opposite slot remains. If it is used,
  pay it from a separate single allowance as follows.

  In the spelling Q–U–P–W, R §3's slot analysis for a
  d-diagonal applies. Passing would require WQ=1; the
  initial seam sees Q at one, and at an interior P the other
  seam sees Q strictly closer than W does by projection from
  W. A terminal outer junction is past PW, while the radial
  step on PW is strictly closer than d to Q by convexity
  on PW. Thus the use is by a single Y at P with angle
  θ from PU satisfying θ₀<θ<β, where β=∠UPW and
  θ₀=asin(x/2)−α/2 as in R. Any central single has an
  unused unit, even if it belongs to the other window's
  half-list or lies on a bisector. The only other possibility
  is a terminal outer single with β/2<θ<β.

  For that case write J′ for the seam at P (supported at U,W).
  Its P-direction is the bisector. R §4 gives YJ′<d since
  0≤θ≤β; actual selection of J′ is unnecessary. As in
  R §3, any ordinary W-list position Z or corresponding
  polygon neighbor N with WN=1 satisfies QZ≤d (taking Z=N
  in the latter case), and WQ, WP, WJ′, WZ occur in this
  ray order. This includes a cut or facing active neighbor.
  The ray WY is acute to WP on the WJ′ side, with WY<1.
  Now

      cos ∠QWZ ≥ 1/(2d) > WY/(2d) = cos ∠QWY.

  Thus WZ precedes WY and YZ≤YJ′<d. The independent
  before-radial saving A §5, with the interface in R §2,
  pays one unit from this terminal panel. That test applies
  also when the center fits its base before the saving:
  here its two slots already fit. In particular this uses
  no additional credit at the opposite panel of a jump.

  A terminal panel can be asked only by its one window, and
  different panels retain the simultaneous transfer rule in
  A §5. The only way to ask for a central single twice would
  be at a common support P, from inserted neighbors U,W
  on opposite sides. This is precisely §4's impossibility.
  At distances three or more the supports in question differ.

These cases leave at least one unspent unit per designation,
including any designation with its diagonal exactly d.
This proves (3). Adding (2) gives (1). The proof is analytic.
