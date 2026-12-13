# Extremal words and simultaneous realization on embedded spines

We use the notation of [the theorem](theorem.md). The angle brackets
in the construction are in units of α, except for γ and the core
directions which are in radians.

## 1. Uniform quantifiers

Fix h≥4 and any h finite paths with positive edge counts t_c. At any
nonempty subset of their nonleaf vertices prescribe nonempty lists of
run orders L≥2. Adjacent choices are allowed, and one can prescribe a
profile at every pivot. Let t_max=max t_c and let N be the sum of the
prescribed run orders. Put

    γ = 1/(100h(1+t_max)),       0<σ=D−1≤γ²/(10^6(1+N)).           (7)

For **every** such D and every 0<m≤w, we construct a configuration
with those run orders attaining (2). Each core path is retained as
a diameter path with only the indicated leaves adjoined, plus isolated
sites. This includes prescriptions exclusively on internal vertices
flanked by two other nonleaf vertices in the same spine. The realization
itself needs no lower bound of four on h: the recipes below work for
h≥2 (for h=1 the exceptional unit contact in §4 would need replacing).
The h≥4 hypothesis in the theorem is for the general geometric inputs
of 2150. Angular variables z,l, when needed, are determined by D,m.

Specifically, p=D²−1 gives m≤w<p/√3<2σ, so α<3σ, 1<l<1.09.
Conversely fixed normalized tilts 0≤z≤1/2 are accessible at arbitrarily
small scales: take α positive and small, and set

    c=4 sin²(α/2),     D=(cos(zα)+√(c−sin²(zα)))/(1−c),
    m=2D sin(α/2).

Then D>1 tends to 1, and the cosine identity of §2 of the theorem
holds. It gives m≥σ; also D cos(zα)>1 by c>sin²(zα), so p−m²>0.
The squared identity there therefore gives m≤w. There is no limit
replacement in the incidence counts.

## 2. Exact layouts on one fan when m≥σ

Put the leaves of a run at coordinates 0,…,L−1 on the radius-D
circle about their pivot. A sign ± at index i prescribes a single
on the unit circle about this pivot at coordinate i±z. The two
signs coincide for z=0. An extra point below is also a single on
that circle. Only prescribed signs and shared witnesses are to be
minimum contacts with leaves. We arrange that all single spacings
are ≥l, with path steps precisely the successive gaps <T.

* **A₀<l.** Mark every even index +. These records are connected
  by gaps 2<2l, so H−j=ceil(L/2)−1.
* **A₀≥l, z<1/4.** Use all complete pairs (4i,4i+1) with signs
  −,+. For L≡1 mod 4 add a final − at L−1. Between a pair and
  the next − at 4i+4 add a single at 4i+5/2. The pair step is
  A₀∈[l,T); each step about the extra point is 3/2−z∈[l,T).
  Its distance from every leaf in angular units is at least 1/2>z.
  Thus j=1. For L=4a′+b′ with 0≤b′≤3 the respective H counts are
  2a′, 2a′+1, 2a′+2, 2a′+2.
* **z≥1/4, B₀≥l.** Use consecutive blocks of length 3, or length
  4 at z=1/4. In each complete block place a + at its first and
  a − at its last index. A three-block uses one step B₀∈[l,T).
  In a four-block add a single at the midpoint of the block (two
  steps of 5/4). Between blocks the gap is exactly A₀=T, so their
  paths are distinct. If there is a partial last block, place a +
  at its first index, starting one further path. This gives H−j
  equal to the number of complete blocks.
* **B₀<l, z<1/2.** Use the same complete pairs (4i,4i+1) with
  signs −,+. At L≡0 mod 4 append a + at L−1 and at L≡1 append
  a − at L−1. Within a pair the gap is A₀; the gap to the next
  pair or to an appended minus is 1+B₀; that to an appended plus
  is 2. All are in [l,2l). Thus j=1, H=floor(L/2)+1.
* **z=1/2.** Use singles at 1/2+2i for 0≤i<ceil(L/2). The gap
  is 2=T; every leaf has exactly one witness. Thus H=L and
  j=ceil(L/2).

In every row the first leaf has a witness and H−j=G(L). For z<1/2
a sign at one index is strictly farther than z from every other
integer. If any trailing unmarked leaves remain, the last record is
a plus followed by one or two such leaves. Extend that last path by
one extra step of length l for each trailing leaf. The site added
for the j-th such leaf lies z+j(l−1)>z beyond it. If another leaf
is still ahead, z≤1/4 and j=1, so the site is strictly more than z
short of it. These extra sites have no leaf contacts.

Now join successive runs. Relative to the last leaf, the last single
is at an offset u≥−z; relative to the next first leaf its prescribed
first single has offset v=±z. Set the gap between these leaves to

    u+2l−v > 1.

Put one extra single halfway between the two singles, an l step
from each. It is strictly more than z from each bordering leaf,
since u+l≥l−z>z and l−v≥l−z>z. All other cross-run comparisons
are farther. This merges one path per join, giving S_v−C_v=K_v.
In particular these bridges do not double count a path even through
several successive runs.

## 3. Embedding and all off-list comparisons

Take paths c=0,…,h−1 and j=0,…,t_c within path c. Put
e(x)=(cos x,sin x), R=D/(2cos(γ/2)), φ_c=cπ/h. The core sites are

    X_{cj} = (−1)^j R e(φ_c+jγ).

A pivot's zero reference ray points toward the origin. Insert its
prescribed leaves at radius D about it and its singles at radius one
about it, at the angular offsets specified above. Begin the first
run at zero. These offsets in radians are bounded in absolute value
by 8(1+N)α: a run uses at most L+1 angular units, the last single
offset is at most z+2(l−1)<1, and inter-run leaf gaps are below 4.
At each pivot the two original mate rays make angles ±γ/2 about
the reference, so these inserted rays are strictly interior. All
within-list distance comparisons are exactly the stated angular
comparisons by the chord and cosine rules. The new leaves have only
their pivot as diameter mate, as checked next.

The ideal location for each group of insertions at X is the point
on its reference ray at distance D, of radius D−R about the origin
in the opposite direction to X. Actual insertions lie within .002γ²
of this ideal, since the radial change is at most σ and the angular
change costs at most 8D(1+N)α. The same estimate allows an additional
angular offset γ²/1000 used in §5. Both ideal radii lie between .49
and .51. Distinct core indices have unoriented line separation at
least γ, and different components have separation >2γ. Thus all
distances between distinct indices, before perturbation, are at least
2(.49)sin(γ/2)>.48γ. For pairs involving an ideal insertion the
sum of radii is at most D. Their squared distance for distinct indices
is at most

    D²−4(.49)² sin²(γ/2) < 1−.22γ².

For two core sites, consecutive path neighbors have distance exactly
D. All other core pairs have angular separation at most π−2γ since
same-component odd index differences other than one are at least
three, and even differences stay on the near side. Their distances
are at most D cos γ/cos(γ/2)<1−.30γ². These elementary bounds
use (7), γ<.01, sin(γ/2)>.499γ and
cos(γ/2)−cos γ=2 sin(3γ/4) sin(γ/4)>.37γ².

Consequently every unintended comparison between indices is >m
and <1−.08γ², even after both displacements. The sole comparisons
at one index are its intended pivot radii and the small distances
inside its cluster. The latter are all below .004γ². Thus the
spectrum indeed starts D,1,d with d<1−.08γ²: there is a single
in each nonempty profile and a genuine leaf minimum pair. In
particular δ>.08γ², so (1) and (3) hold strictly in their
δ-tests. Here (3) uses q<2m. Each single has just its pivot as
support. There are no extra minimum siblings, even if a core endpoint
is itself a leaf at the same pivot. Formula (6) of the theorem gives
equality at all the prescribed pivots and globally.

## 4. No real tilt: m<σ

Use the same leaves, taking inter-run leaf gaps 2, and no singles.
To realize one while keeping B empty, adjust just the first two
components in §3. Keep φ₀=0. Set

    η=2 acos(1/(2R)),      φ₁=t₀ γ+η,

and choose the overall sign of the second path so that the closest
line pair (last index of path 0, first of path 1) has opposite
directions at separation π−η. Rotate its insertions with it.
This pair is at distance one. Here γ<η<2γ by the core bounds
of §3. All other line separations between the two paths are
>2γ. The remaining components are unchanged and still at line
separation >2γ since all path widths are <1/(100h). Thus the
same estimates give precisely one unintended unit, between
core sites, and d<1−.08γ². All participating leaves are
unselected and K_v=0 at every pivot, giving equality by (6).

## 5. Why the angular thresholds are open

For each row of the table take a core path of four edges, choose
its middle pivot, and keep the other paths single edges. Use the
unadjusted geometry of §3 and (7). In particular these failures
occur with two nonpendant mates at the chosen pivot. We show
failure at the closed endpoint even if the larger, original 2159
coefficient Σ floor(L/2)−1−[g_v≥2] is used at this pivot.

* If A₀,B₀≥l, use five leaves at 0,…,4 and mark indices
  0,1,3,4 by −,+,−,+. Gaps of the four singles are A₀,B₀,A₀,
  all in [l,T]. We have E_A=8, at least three counted single
  pairs, and right side 6+4+0=10 with the old coefficient.
* At z=1/2 use three leaves at 0,1,2 and singles at 1/2,5/2.
  We have E_A=5, one closed pair and right side 4+2−1=5.
* In the remaining cases, including m<σ, use two leaves at
  0,1 and five singles beginning at angle γ²/1000 radians
  and then spaced by λ radians. These are farther than m from
  all leaves and support their own minimum edges. At angular
  threshold 2λ included they contribute seven pairs, four
  consecutive and three at separation two. Here E_A=1 and
  the right side is 2+5+0=7. For m<σ these singles already
  realize one, so §4's adjustment is not used.

For the fixed examples in this section take N equal to the number
of leaves used, and (7) suffices for all stated offsets and bounds.
All comparisons not specified are controlled as in §3. These examples
also violate any larger open threshold. At the fixed tilt z=1/4
the first example has T=3/2 and proves uniform optimality.

See [the main statement](theorem.md). Run `python3 -IB verify.py` and
compare the output with `replay.txt` for supplementary finite
diagnostics; no computation is used in the analytic proof.
