# Diameter forests of arbitrary stars and three-edge paths

Let the whole diameter graph of n distinct planar sites have h≥4
nontrivial components. Suppose each such component is either

* a star with any positive number of leaves, including a single
  edge or a path on three vertices; or
* a path on four vertices (a hinge).

Allow any cyclic order, any number of isolated sites and every
choice of unit pairs after normalizing the second distance to one.

**Theorem.** At least two distinct distances occur on at most n
unordered pairs each. More precisely, if the second and third
largest distinct distances are both attained on more than n pairs,
then the minimum occurs on at most n pairs.

This includes mixtures of stars with hinges. It does not allow
an arbitrary tree with two or more adjacent nonleaf vertices:
the only nonstar permitted is the path with exactly three edges.
The conclusion cannot in general be obtained just from the top
three distances; see the [path examples](../top-three-path-forest-obstructions-2100/theorem.md).

## 1. Ranks and the first pruning

Normalize the three greatest distances as D>1>d; these exist
by [2106 §3](../minimum-distance-rarity-supported-forests-2106/theorem.md).
Write μ for multiplicities, m for the minimum, z for the number of
hinges and

    σ=D−1,     p=D²−1,     δ=1−d²,     w=√(D²−1/4)−√3/2.

The diameter has at most n−h pairs. Suppose μ(1),μ(d)>n. By
[2081](../high-deficit-arbitrary-diameter-forests-2081/theorem.md)
we have δ<p. The case z=0 is excluded by the
[star theorem](../diameter-star-forests-all-deficits-2086/theorem.md).

We use

* [P: short sibling pruning](../short-sibling-pruning-credit-2156/theorem.md);
* [L: the mixed account](../mixed-fork-hinge-account-2154/theorem.md),
  with the [local savings](../adjacent-diameter-hinge-account-2146/theorem.md);
* [H: the hinge-only proof](../diameter-hinges-with-adjacency-rarity-2153/theorem.md)
  and [C: the original minimum count](../separated-diameter-hinges-rare-distance-2140/theorem.md).

At every star with t≥3 leaves prune all but the two extreme
leaves. Let q be the number of these stars, u=Σ(t−2) the number
of deleted sites (summing here over those stars), and L_d the
number of original d-edges lost. By P,

    L_d≤2q≤2u,     λ:=2u−L_d≥0.

No unit is lost. All h nontrivial components persist, with
the q stars now two-edge paths (forks). Denote by f the
number of forks after pruning, including those already present.
No new isolated vertices are created. The same unit cuts and
their endpoint lists are retained: a cut crosses every spoke
and cannot split a leaf block, whose two ends have been kept.

The retained size is n−u, and the original ranks persist **literally**:
D and one still occur, and μ(d)−L_d>n−2q≥0 since each pruned
star originally contained at least four sites. Removing points
does not create intermediate lengths. The unit count is rich
at the retained size. We do not infer richness of d there.
Using (1) of L with k local savings and cut excess ℓ gives

    2n+2−L_d ≤ 2(n−u)+z−ℓ−k,
    k+λ+ℓ ≤ z−2.                                           (1)

Thus z≥2 and at least two hinges must fail to save.

## 2. Which scale is forced?

We justify the use of H §§1–2 for the local comparisons
underlying (1); we do not apply the hinge-only theorem to a
configuration with forks. The additional fork components do
not affect any of the following tests.

* The h ordinary turns contribute ≥2√p/D each. Every hinge
  contributes ≥√(2p)/D in internal turns, and internal fork
  turns are extra nonnegative contributions. This is the same
  projective count as H §1: a fork inserts one shared-pivot
  turn between its two consecutive spokes, leaving the facing
  diameter on either side next to the ordinary jump. Thus
  D<1.045, p<.093 and 1.13σ<w<2σ/√3.
* At a hinge the center and panel tests of L §4 apply with
  either neighbor a fork. In particular the tests against
  a before-radial single and every actual leaf-list position
  include the possible unit polygon flank at a fork neighbor.
  At a hinge facing an ordinary turn, QR′,VR≤1 and UR′≤d
  in the notation of H: use the facing neighbor's edge RR′.
  The extra fork leaf is behind the facing end in the scan.
* If m>w, every retained separation exceeds w, so no hinge
  seam is selected. By H §2's local comparisons, a nonsaving
  hinge must have PV=1 and both inward uses past radial, and
  charges internal turns totaling >7/8 and an ordinary turn
  >π/4 at its chosen large side. Two such hinges with different
  ordinary turns contradict the projective total. With a
  common turn apply [2144](../adjacent-hinges-shared-turn-test-2144/theorem.md):
  the hinges are adjacent, their two required positions Z have
  PZ>w, and the shared-jump computation uses only their facing
  labels and the lower bounds on the other turns. Indeed the
  extra internal fork turns only strengthen 2144 (3); all of
  2144 (1), (2), (4)–(6) concern the two actual hinge frames,
  their positions Z and the one common ordinary turn. No site
  deletion is used for this comparison.
  Thus m≤w.
* If δ/m+m≤√3, then δ≤p−2w² by w²+√3 w=p and monotonicity.
  The radial-bracket and before-radial tests in H §2 now save
  one at every hinge, contradicting (1). These comparisons use
  only a lower bound m on the actual separations, not attainment
  of m after pruning: the reversed-ray comparison uses
  δ≤√3ρ−ρ² for m≤ρ≤1 by concavity and δ<p<.093. Here ρ is
  the actual leaf-to-single separation. The ordinary positions
  used for the tests are all retained sites.

Consequently, on the original set,

    m≤w<.052,     δ/m+m>√3,     d>.95.                       (2)

In particular P applies in its strengthened form. For every
star originally pruned let r_O count consecutive minimum gaps
of the original leaf list, and put

    B_* = Σ max(r_O−1,0).

By P (2),

    λ ≥ 2B_*.                                              (3)

This consumes no minimum-graph credit. It is a refinement of
the loss in the original d-count.

## 3. Pin deletion and the protected-hinge count

Use the **original** classes A of diameter endpoints, B of other
sites with a unit partner and I of all remaining sites. Write
a,b,i for their sizes. Let I₀,I₁,I₂ denote the respective classes in I of
sites of d-degree zero, one and at least two in the entire
original set; write i₀,i₁,i₂ for their sizes. Let J_B be the
number of sites of B with two or more unit partners anywhere.
Pruning leaves B, I and every unit incidence unchanged, although
it may affect some d-degrees.

On the pruned set equation (2) of L gives the population bound

    J_B ≥ i+f+z+1+u.                                       (4)

Indeed μ(1) exceeds n−u by at least u+1. With o occupied
jumps, a_L missing outer arms, g,e vacancies with one and zero
unit legs, and v≤z unit hinge diagonals, the count of ordinary
and seam junctions off the cut polygon is at least

    i+f+2z+u+1−v−o+ℓ+g+2e+a_L.

In addition at least 2o−a_L cut endpoints have an active
unit partner as well as a cut partner, one per list retaining
an arm. This proves (4), including adjacent cuts.

On δ=p−2m² call a hinge protected if its two seam sites J,J′
occur with UJ=QJ′=m in the labels of H. Let r count them
on the original set. Off this equality surface put r=0.
Deleting I₀ and I₁ as well as the indicated star leaves gives

    2i₀+i₁+λ+ℓ+r ≤ z−2.                                    (5)

In detail, the simultaneous deletions lose at most L_d+i₁
original d-pairs (any duplicate loss is counted on the safe
side). There are at least 2q active sites outside I₁, so
μ(d)−L_d−i₁>n−2q−i₁≥0. Again the actual three ranks persist,
the unit count stays rich, and no diameter component vanishes.
All pivot-to-seam minimum pairs at protected hinges survive:
the pivots belong to hinges, the seam sites are in B and
the two active supports of each remain. These are the same
junctions by uniqueness. If r>0, m is therefore still
attained. The equality δ=p−2m² then persists, so H §3's
[protected-hinge calculation](../protected-two-seam-hinge-2139/theorem.md)
applies locally. It uses the inward ray and ordinary end
comparisons checked in L §4, and saves at least r units.
If r=0 use no savings. Apply L at the new size to obtain

    2n+2−L_d−i₁ ≤ 2(n−u−i₀−i₁)+z−ℓ−r,

as claimed. No mark or saving from the first application of L
has been added to this new application.

## 4. The minimum count before any deletions

Let F_A be the number of hinge pivots (U,Q) with **no** minimum
neighbor. Let E₂ count minimum edges between B and I₂. We show

    μ(m) ≤ n+4i₀+2i₁+B_*−F_A−(J_B−E₂),    E₂≤i₂.             (6)

Apply [the sibling credit (3)](../sibling-minimum-overload-payment-2150/theorem.md)
on the original set: h≥4 and both inequalities in its hypotheses
follow from (2), the second strictly. Its E₂ obeys the displayed
bound and uses distinct multiply supported B sites. Its U_free
includes every pivot counted in F_A: a hinge has no two pendant
siblings, and the pivot is not a leaf of any other parent. Its
remainder R is at most B_* since the only possible sibling pairs
at m in a whole star are consecutive leaves (short-arc chord
monotonicity), and a star of two leaves contributes nothing to R.
Thus (6) follows. In particular no nonempty single-support class
used to pay for a short sibling chord has been debited to J_B,
and there is no new use of a pruned-set minimum graph.

## 5. No duplicate credits

Off δ=p−2m² each of the 2z hinge pivots gives a distinct unit
in F_A or J_B−E₂. Indeed an inactive minimum neighbor is unit
from both mates and is the unique actual seam at those mates.
The hinge seam has just those two supports by its local formula,
unchanged by the presence of other stars: their sites have no
diameter with this hinge. If that seam met I₂ at m, inheritance
and the two bisector heights in C §4 would give δ=p−2m².
Distinct hinge pivots have different mate sets. This proves
the claimed bound without adding the population estimate (4)
to these individual credits. Since 4i₀+2i₁+B_*≤2z by (3),(5),
(6) gives μ(m)≤n.

On δ=p−2m² each of the z−r unprotected hinges has at least
one pivot counted by F_A. Use this and, separately, (4):

    F_A≥z−r≥2i₀+i₁+λ+2,
    J_B−E₂≥i₀+i₁+z+1≥2i₀+i₁.

These cover (6) by (3). All credits have been counted in
the undeleted configuration.

Thus if the second and third ranks are both rich, the minimum
is rare. The diameter is rare in every case, completing the proof.
The argument is analytic.
