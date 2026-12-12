# Closing the last thirteen-hull unique-diameter template by C9 diameter leaves

## Scope

**Theorem.** A nineteen-point, exactly-nine-distance counterexample to Erdős–Pach132 with thirteen strict hull vertices cannot have a unique diameter.

The new argument here excludes the single exact hull template recorded in `template72.json`. It combines with the earlier unbalanced-cap and balanced single-template reductions. It does NOT exclude all h13 configurations, other diameter multiplicities, or the full n19 problem.

## Exact reduction to a twelve-site diameter C9 with three leaves

The [unbalanced-cap reduction1039](https://github.com/blakestone-x/math/blob/4430989c11f9d99e8f464ec8ffd6a05ee700bc6a/Erdos-132-convex-lattice/n19-nine-h13-m1-unbalanced-1039/theorem.md) and [balanced single-template reduction1040](https://github.com/blakestone-x/math/blob/aa85d60e6add1c9d50c32d5e71eb695694506cf5/Erdos-132-convex-lattice/n19-nine-h13-m1-balanced-reduction-1040/theorem.md) leave, up to dihedral hull relabeling,

    D: 06
    d: 05,07,08,16,18,28,29,39,3-10,4-10,4-11,5-11,5-12,6-12,

where d is the second-largest distance and every omitted hull pair is strictly shorter than d. Delete vertex6, removing the unique D-pair. The remaining twelve hull sites determine at most eight distances, with largest distance d, and remain in strict convex position.

The nine core sites, now written in cyclic CONVEX HULL order, are

    C=(0,2,3,4,5,8,9,10,11).

Their length-d graph is the star cycle joining indices i to i+4 modulo9, hence a simple diameter C9. The three added hull sites7,12,1 have respectively the unique d-neighbor C_0,C_4,C_5 among the core sites. Thus their three parent indices have cyclic gaps1,4,4. The exact-single-parent requirement is crucial: this is the complete d-mask, not a subgraph. `structure.py` verifies all these facts directly from `template72.json` and checks all18 dihedral actions.

We prove that no such twelve-site configuration has at most eight distances. The nonextreme population and equality m_d=20 are not needed in this final leaf obstruction; they were used to establish the preceding exact template.

## Exhaustive population-free C9 classification being used

The [rank-classification theorem1007](https://github.com/blakestone-x/math/blob/6fb1edd5fb879b4cff532349da3170b4e3c05abb/Erdos-132-convex-lattice/n18-eight-c9-rank-1007/theorem.md) applies to ANY planar diameter C9 whose vertices use at most eight distances. Its rank search, SSS constraints and positive-polynomial exclusions are population-free. It leaves only the regular nonagon and eight canonical nonregular classes

    59,134,291,293,325,343,344,361.

Canonical classes are modulo cyclic rotations/reflections and order-preserving rank compression. In particular canonical relabeling preserves the cyclic gap multiset of our three parents. No n18 multiplicity, hull count, diameter-cover theorem or forest conclusion is transferred.

Class325 admits no extra site with at most eight distances, by the [finite-model saturation theorem1008](https://github.com/blakestone-x/math/blob/ad460f1d05a45f2a8ed204fb45d991509afc16b6/Erdos-132-convex-lattice/n18-eight-c9-finite-1008/finite-models.md). Class361 similarly admits no extra site by [its exact saturation theorem1007](https://github.com/blakestone-x/math/blob/6fb1edd5fb879b4cff532349da3170b4e3c05abb/Erdos-132-convex-lattice/n18-eight-c9-word361-1007/theorem.md). These two are immediately impossible. The remaining cases are handled below, including every real algebraic embedding and exceptional parameter.

## The finite six-distance classes59 and291

Use the exact coordinate models and complete old-triple/circumcenter enumeration from the finite-model theorem1008. Class59 uses Q(sqrt(5)); class291 uses either irreducible field

    Q[q]/(304q²-296q+1),  Q[q]/(208q²-128q+1).

All geometric embeddings are covered by the abstract field computations; no numerical root or inequality filter is used in the new leaf tests. For a six-distance core and at most eight distances overall, among seven fixed noncollinear anchors an added point either has three old distances or three equal new distances. Old-distance triples determine a unique point by subtracting squared-distance equations; equal-new triples give their unique circumcenter. Thus the exhaustive enumeration covers every added point. Each candidate with at most two new core distances is retained.

For each retained non-core candidate Q, compute its exact diameter-parent set

    J(Q)={i: |Q-C_i|²=d²}.

The new checkers `sat59.py`, `sat291.py`, `sat291b.py` regenerate the entire finite candidate lists and make exact field-equality tests. They assert:

- Class59: no candidate has |J(Q)|=1.
- Class291, polynomial304q²-296q+1: no candidate has |J(Q)|=1.
- Class291, polynomial208q²-128q+1: every singleton parent belongs to {2,5,8}, and these are exactly the possible singleton-parent indices.

The first two cases cannot provide even one required leaf. In the last case, the three distinct required parents would have to be exactly {2,5,8}, whose cyclic gaps are3,3,3. No rotation/reflection changes1,4,4 to3,3,3. This excludes all finite six-distance cases. Candidates with multiple diameter parents are not accepted as leaves even if one of their parents is desired.

## The one-parameter seven-distance classes134 and293

Use the exhaustive rational parameterization and exact candidate classification in the [published family theorem1013](https://github.com/blakestone-x/math/blob/9cfbbb087823f2a8e56d383f288c1a25af310dfa/Erdos-132-convex-lattice/n18-eight-c9-family-a-1013/theorem.md). Coordinates are (x,y/sqrt(3)), with

    E=2-u, b=2-u-u², s=uE,
    V0=(E,b), V1=(s,0), V2=(E,-b),

followed by their120-degree rotations. The source proof excludes the c=0 and u=2 degeneracies explicitly, so this model covers every actual realization up to similarity.

The complete five-circle-anchor old-triple calculation leaves the origin and six residual rational-coordinate rows (duplicates permitted), each subject to

    F(u)=u⁴+8u³-48u²+32u+16=0.

The checker `familyA.py` freshly repeats all3430 old assignments and their exact one-new-distance tests. For each of the six surviving rows (X/Z,Y/Z), and each of the nine core sites V_i=(a_i,b_i), it additionally verifies

    gcd(F, (X-a_i Z)²+(Y-b_i Z)²/3-d² Z²)=1

in Q[u]. Here d² is the model distance between sites0 and4, the diameter rank in both words. Thus no noncenter residual candidate can have a diameter incidence to ANY core site, in any real embedding. Denominators are nonzero at every admissible realization by the original triple-trilateration conditions.

The remaining origin lies strictly inside an equilateral triangle formed by any nonzero120-degree core orbit. It cannot be one of the added strict hull sites. Hence neither family supplies a required diameter leaf.

## The one-parameter seven-distance classes343 and344

Use the exhaustive coordinate and exceptional-parameter classification in the [published second family theorem1013](https://github.com/blakestone-x/math/blob/9cfbbb087823f2a8e56d383f288c1a25af310dfa/Erdos-132-convex-lattice/n18-eight-c9-family-b-1013/theorem.md). The c=0 branch was excluded there. In its polynomial model

    b=1+t-t²/2,
    V0=(1,b), V1=(1,-b), V2=(-t/2,-3t/2),

with120-degree rotations, every admissible extension is covered by2948 deterministically generated candidate/consistency rows. The published exhaustive two-method filtering leaves no generic additions and precisely exceptional rows0,115,229,396,1138,2360, with the irreducible parameter factors recorded in `filteredB.json`.

`familyB.py` reruns the published generator, reconstructing those exact indices rather than treating them as arbitrary supplied points. Row0 is asserted to be the origin. For each of the other five rows, let G be the product of all its retained exceptional parameter factors. For each of the nine core sites it verifies the same diameter-incidence gcd above equals1, now in Q[t], and verifies gcd(G,Z)=1. These45 exact gcds exclude every noncenter diameter incidence for all exceptional real parameters. The origin is again inside a120-degree core orbit triangle, so is not a strict hull leaf.

The coverage of the exceptional list is an explicit dependency on the published exact filters; their already-proved completeness is not replaced by numerical samples or assumed from the six surviving indices.

## Regular nonagon: exact nine-length obstruction

Normalize the core circumradius to1 and let zeta=exp(2pi*i/9). Its diameter is d=2cos(pi/18). For a noncenter added point Q, its nine distances to the nine vertices cannot all differ in an at-most-eight-distance set. Thus Q lies on a perpendicular bisector of two vertices, one of the nine radial reflection lines through a core vertex. Reflection in this line preserves the core. If Q has a unique diameter parent C_j, that parent must be fixed by the reflection: otherwise its distinct reflected vertex is a second diameter parent. For odd nine there is just one fixed core vertex, so Q=r C_j for a real signed radius r.

The equation |Q-C_j|=d gives r=1+d or r=1-d. The outward solution r=1+d is impossible: for every other core vertex V, |r C_j-V|²-(r-1)²=2r(1-C_j dot V)>0, exceeding the subset diameter d. Therefore each required leaf is uniquely Q_j=-(d-1)C_j.

Write a=d-1>0. One leaf gives the four distances with squared values

    1+a²+2a cos(2kpi/9), k=1,...,4,

in addition to its diameter incidence. The core contributes four squared chords

    2-2cos(2kpi/9), k=1,...,4.

Our parent set contains two adjacent vertices, so their two leaves also have squared separation

    a²(2-2cos(2pi/9)).

These nine values are pairwise distinct. `regular-interval.py` proves this by exact rational interval arithmetic: x=2cos(2pi/9) is the unique root in(1,2) of x³-3x+1, isolated by a sign change in a specified rational interval. Recurrence E_0=2,E_1=x,E_k=xE_{k-1}-E_{k-2} gives2cos(2kpi/9). A positive rational interval for d is checked by squaring against2-E_4. The nine derived rational intervals are pairwise disjoint, establishing the distinction without floating-point comparisons. Printed decimal bounds are merely human-readable summaries of rational proofs.

This yields nine distances already in the twelve-site subset, contradicting its at-most-eight budget. A separate optional finite-field radial-candidate calculation corroborates the regular case but is not needed for the theorem.

## Conclusion and replay

Every class in the exhaustive C9 list is excluded. Thus the single remaining mask72 is impossible. Combined with the preceding exact h13 unique-diameter reductions, this completes precisely that sector.

Run `python3 verify.py` for fresh exact structure checks, all finite candidate enumerations, familyA enumeration plus54 new gcds, familyB deterministic regeneration plus45 new gcds, and the regular rational-interval proof. SymPy and Python standard library suffice. Optional `python3 regular.py && python3 radial.py` replays the separate modular corroboration; it is not a proof dependency. Large generated familyB candidate data live only in a cleaned temporary directory and are not packaged.

This is a classical exact proof with reproducible algebraic computations, not a Lean formalization. Prior C9 classification/saturation results and the root's regular-interval argument are used explicitly; no claim is made that the general Erdős–Pach132 problem is settled.
