# A sharp matching formula for minimum chords in diameter fans

Use the hypotheses and notation of
[the sibling payment](../sibling-minimum-overload-payment-2150/theorem.md).
Thus the diameter graph of n distinct planar sites is a forest with
h≥4 edge-bearing components; D>1>d are the top three distances,
m is the minimum, s=(1−d²)/m, w=√(D²−1/4)−√3/2. Assume

    m≤w,        s+m≥√3.

The classes A,B,I are the active sites, the other sites with a unit
partner, and the rest; their sizes are a,b,i. E_A counts minimum pairs
touching A, e(B) minimum pairs within B, and J_B the sites of B with
at least two unit partners. All pairs are unordered.

At each pivot v with g_v>0 take the graph of minimum chords joining
two leaves of the diameter graph with common diameter mate v. Keep
only leaves incident to such chords. Write

* k_v for the number of these leaves, g_v for the number of chords;
* r_v for the number of path components (called runs), with their
  orders L₁,…,L_r, each at least two;
* M_v for the maximum matching size **in this chord graph**.

Then k_v=ΣL_j, g_v=k_v−r_v and M_v=Σ floor(L_j/2). As in 2150,
the group of v consists of these k_v leaves, plus v only when
g_v≥2. The groups are disjoint. U_free is the number of active sites
outside the groups without a minimum neighbor in B.

**Theorem.** Put

    R* = Σ_{v:g_v>0} (M_v−1−[g_v≥2]).

Then

    E_A+e(B) ≤ a+b−J_B−U_free+R*.                         (1)

If s+m>√3 strictly, likewise

    μ(m) ≤ n+4i₀+2i₁−U_free−(J_B−E₂)+R*,                  (2)

with i₀,i₁,i₂ the counts in I having zero, one and at least two
d-partners, respectively, and E₂≤i₂ the number of minimum pairs
from B to the last class. Here μ is multiplicity of an unordered
distance. The residual R* is **signed**. It is no greater than
the residual in 2150, and for g_v≥2 the contribution is at most
floor(k_v/2)−2. In particular there is no positive charge for up
to five participating leaves, and the three-leaf path of two
chords gives a saving of one. The two-leaf contribution is zero,
not minus one; its pivot is outside the group.

The exact slack and its equality test are given below. For **every**
finite list of nonempty run profiles (any positive number of runs,
each with any order ≥2) and any h≥4 at least the number of these
profiles, [the construction](sharp.md) attains equality in both
inequalities simultaneously with those profiles on different
pivots, s+m>√3, m=w and I empty. Thus the formula is pointwise
sharp as a function of the profiles. Sharpness under extra rank
richness or a specified order n is not asserted.

## 1. The two angular steps

By 2150 §§1–3, D<1.084 and m<.102. The active minimum edges are
precisely the g_v chords. Each active site has at most one minimum
neighbor in B; degree at least three in the diameter graph precludes
one. At a participating leaf X any such neighbor Z has v as its
only unit support. Call X selected if it has Z. Repetition of Z
at two leaves is allowed. The singles of B (those with one unit
support) are divided by support into lists on unit circles. Each
list spans an arc of length ≤π/3 and induces a union of paths by
the minimum chords. Count singleton paths too. With C the total
number of these paths, e(B)=b−J_B−C.

Work at one pivot v; omit the subscript where unambiguous. Put

    α=2 asin(m/(2D)),        λ=2 asin(m/2).

The leaves lie on its radius-D circle, with mutual distances at
most one. Their directions thus lift to one interval of length
less than π/3: lifting around one direction first gives range
<2π/3, so the pairwise bounds hold on that interval. Minimum
spacing is at least α, and equality gives exactly the adjacent
minimum chords. This proves the run description, including after
dropping leaves not incident to a chord. The matching formula
is the elementary matching number of a disjoint union of paths.

We have

    α<λ<3α/2,

since λ/α≤D/√(1−m²/4). For a selected leaf at angle θ the angle
of Z is θ±t, where

    2D cos t=D²+1−m²,       0≤2t≤α.

Indeed the difference of the squares of D²+1−m² and
2D cos(α/2) is (D²−1−m²)²−3m²≥0, with equality exactly
at m=w. Thus the witnesses occur in nondecreasing lifted order,
with equality allowed. Their lift has length <π/3+α<π; it
agrees up to translation by a multiple of 2π with the lift of
the singleton list at v, since every pair has the same unique
short signed difference. In particular witness path indices
are nondecreasing too. Witnesses on one path have angular
differences in λ times the integers, even if that path contains
additional sites not chosen by any leaf.

## 2. Two consecutive selections using one path

Within a single run suppose leaves at consecutive indices j,j+1
are selected using the same singleton path. Their witnesses have
difference among α, α−2t, α+2t. It is a nonnegative multiple
of λ and at most 2α<2λ. There are exactly two possibilities:

* the same witness, 2t=α and the signs are +,−;
* outward witnesses, 2t=λ−α and the signs are −,+.

In either case the next two positions j+2,j+3, if in this run,
**cannot** be selected on this same path. Indeed measure the
candidate witness angle from the witness at j+1. For the
shared-witness case the possibilities are α or 2α at j+2,
and 2α or 3α at j+3. None is a multiple of λ, since
α<λ<2α<2λ<3α<3λ. For the outward case they are α or
2α−λ at j+2, and 2α or 3α−λ at j+3. The former two lie
strictly between zero and λ and the latter strictly between
λ and 2λ. Reversing the lift proves the same exclusion at
j−1,j−2. This uses the shared endpoint m=w, not a strict
tilt assumption.

For any interval of L positions of one run, the number H of
selected leaves using one specified path is therefore at most

    H ≤ floor(L/2)+1.                                      (3)

Indeed form blocks of consecutive successes. Each has size
one or two, with at least one failure separating successive
blocks and at least two after each size-two block except
possibly the last block. If there are q doubles and u singletons
with q≥1, then L≥2q+u+(q+u−1)+(q−1)=2H−2. The cases q=0
follow directly.

## 3. Overlay, slack and equality

Let C_v be the number of singleton paths supported by v and S_v
the number of selected participating leaves. Read all selected
leaves in order. At each record its run index and its witness
path index. Both indices are nondecreasing. Denote by F_v the
set of distinct recorded index pairs. Then

    |F_v| ≤ r_v+C_v−1.

If there is a record, each new pair uses at least one increase,
of which there are at most (r_v−1)+(C_v−1) in total. If there
is none the bound holds since r_v≥1. Thus a path extending
through a gap between runs is not given a fresh path credit:
the run change already pays for the split. A simultaneous
increase can only help.

For f in F_v let L_f be the number of positions from the first
to the last leaf recorded with that pair, inclusive, and H_f
the number recorded. These intervals are disjoint and each lies
within its run; they may contain unselected leaves. Consequently

    S_v = Σ_f H_f ≤ Σ_f floor(L_f/2)+|F_v|
                    ≤ M_v+r_v+C_v−1.                      (4)

Let C_other count the singleton paths with support outside the
set of pivots with g_v>0. The number of missing active-to-B
incidences within a group is k_v−S_v+[g_v≥2]. Using this in
the active count E_A and subtracting C in the count of e(B),
the right side of (1) minus its left side is exactly

    C_other + Σ_v (M_v+r_v+C_v−1−S_v),                  (5)

where here and below v ranges over g_v>0. This is nonnegative.
More precisely each summand is the sum of three nonnegative
integers

    M_v−Σ_f floor(L_f/2),
    r_v+C_v−1−|F_v|,
    Σ_f (floor(L_f/2)+1−H_f).

Thus (1) is an equality exactly when C_other and all these
quantities vanish. No path with a common witness has been
credited twice. Finally 2150 §4 counts the remaining minimum
edges independently of the groups and uses only the strict
threshold for that step. Substituting (1) there proves (2).