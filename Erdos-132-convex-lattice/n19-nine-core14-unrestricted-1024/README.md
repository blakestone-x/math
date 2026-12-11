# Unrestricted fourteen-core obstruction for n=19 and at most nine distances

## The finite geometric theorem

There is no set X of nineteen distinct planar points with at most nine distances containing a fourteen-point subset K such that:

1. K determines at most seven distances; and
2. each distance determined by K occurs on at least twenty unordered pairs of X.

There is **no restriction on diameter incidence at any site of K**, and no hull, forest, bipartiteness, or strict-interior hypothesis. This theorem subsumes the earlier marked-core obstructions. It does not close the general nineteen-point problem.

## Application to a nine-distance counterexample

In the established counterexample branch, D is the diameter and every other distance has multiplicity at least 20. Fix any other distance e (in particular the second-largest distance d). If the union of the D-pairs and e-pairs had a vertex cover of size at most 5, enlarge the cover to five sites and take its fourteen-site complement K. This K avoids D and e, so has at most seven distances. By g(6)=13 it has exactly seven; all seven are non-D distances and therefore each has multiplicity at least 20 in X. The theorem gives a contradiction. Thus

    tau(G_D union G_e) >= 6 for every distance e != D.

The absence of D from the old core palette is essential in this application: no multiplicity-at-least 20 claim is made for D. The finite theorem itself simply assumes the seven old multiplicity bounds explicitly.

For h=6 and e=d, all D- and d-pairs touch the six strict hull sites, so this cover number is exactly 6. Equivalently, the maximum independent set of G_D union G_d has size 13. For any independent subset T of the six-site hull in this union graph, the nonextreme d-neighborhood has size at least |T|: otherwise H minus T together with that neighborhood would be a cover of size at most 5. Nonextreme includes hull-side points that are not strict hull vertices. This is a structural reduction, not a proof that h=6 is impossible.

## Complete core classification

We use Amit–Claude, *The largest planar seven-distance sets*, v3, Theorem 22 and the final paragraph of Section 9:
https://hexagonmath.org/pdf/2610.00534v3

The theorem classifies **all** fourteen-point sets with at most seven distances, not just diameter-inactive cores. It gives R14, R15 minus one vertex, R13 plus its center, and 81 triangular-lattice classes. The final paragraph confirms that every lattice class lies in E1, E2, or F. The source code explicitly tests all 120+120+15=255 fourteen-point subsets of these parents; duplicated similarity classes are harmless. The separate exact polygon checks bound extensions of R14 and R15-minus-one under at most nine distances by 15 and 16 points. The remaining R13-plus-center case is checked directly below.

## Seven-anchor candidate coverage

The checker finds seven base sites such that every anchor triple has nonzero determinant modulo the selected prime. Thus every anchor triple is also noncollinear in the exact real realization. This property is asserted for every one of the 255 lattice bases and the R13-plus-center base; it is not assumed from a hull condition.

Let O be the seven old squared distances of K. An added site has at most two distances outside O to the seven anchors. If at least three anchor distances are old, a noncollinear triple gives one of the 343 old-radius assignments. Otherwise at least five anchor distances use only the two new values; three are equal, and their noncollinear anchor triple determines the added site as its unique circumcenter. All 35 triples are tested in both ways.

Coordinates and constructed sites lie in the fixed base number field. In circular coordinates (z, conjugate(z)), squared distance is the product of coordinate differences. For lattice cores, reduction uses p=1009 and a primitive cube root; for R13-plus-center it uses p=1093 and a primitive thirteenth root. The seven old squared values and 0 are distinct after reduction. Every division used for trilateration or circumcenters is by a determinant nonzero in the residue field. Hence all actual candidates reduce consistently, including any actual new lengths, without a transcendental or denominator exception.

## Necessary multiset tests and safe collisions

A reduced candidate is retained only when its fourteen base distances have at most two values outside the old residue set. Five candidates are then selected **with repetition**. Their base distances and mutual distances together must have at most two outside-old residues. For each of the seven old residues, the count on all 171 pairs must be at least 20.

There is no distinguished-new-distance count, no diameter-inactive test, and no assumption that the two new residues differ from one another, from old residues, or from 0. Such collisions can only hide a palette obstruction or increase reduced old counts, so every actual extension survives these necessary tests. Distinct actual sites may have equal residue coordinates; repeated candidate coordinates are deliberately permitted, and their zero mutual distance is handled by the same palette test.

Existing-base residue candidates are removed only by an exact lift. For an old-triple construction, injectivity of old values together with 0 implies that the assigned radii equal the actual radii of that base site; nonsingular trilateration gives the same actual point. For a circumcenter construction, equal reduced radii from a base site to the triple imply equal actual radii by the same injectivity, so uniqueness of the circumcenter identifies that site. The JavaScript source asserts these existing-site identities. There is no global injectivity assumption for new sites.

## Exact replays

The standalone JavaScript checker finds zero extensions for all 255 lattice bases and R13-plus-center. The largest lattice candidate set has 18 residues; the polygon case has no non-base candidates at all. Independently implemented Python enumerates 2,522,626 lattice five-element multisets with repetition, also with zero survivors. All 255 per-base candidate counts agree via their ordered-vector SHA256:

    80a4f74b8fff2bd3c0e3c928a62e470d9b00fb562100076f30bd79bcde154f14

The Python implementation inherited generic marked-set notation but sets the marked set equal to the entire fourteen-site base in every row. Consequently its ordinary-site extra sets are empty and no inactive-site or identified-d test can restrict the search. Its anchor selection is explicitly from all fourteen sites with seven anchors. Exact caches only reuse identical fixed-base constructions or tests; the compact output records all 255 cases.

Replay:

    node check.js > receipt.json
    python audit.py > audit.out
    python r14.py > r14.out
    python r15minus.py > r15minus.out
    python compare.py

Only compact results and reproducible sources are published, not large candidate ledgers.
