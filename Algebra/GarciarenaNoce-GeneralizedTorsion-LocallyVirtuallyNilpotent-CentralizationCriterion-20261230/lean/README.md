# Relative generalized torsion: quotient algebra and invariant positive cone

This Lean module formalizes the exact centralization-quotient algebra and the analytic unipotent-flag mechanism in the Garciarena–Noce relative generalized torsion criterion (arXiv:2612.45372v1). It also integrates these into a full conditional equivalence with explicitly stated equivariant orbit realization and the source's positive-functional input. The construction of that realization for every finitely generated virtually nilpotent group, the source amenability theorem, local finite-witness argument and decision algorithm remain prose.

## Actual arbitrary-group algebra

`normalOrbit g` is the actual normal closure of g and `relative g` the subgroup commutator of it with the whole group, using Mathlib's commutator convention (equivalent subgroup to the opposite convention used in the source). `GT g` is an actual nonempty finite product of conjugates equal to identity.

* `relative_le_iff_center` proves for every normal subgroup K that the relative commutator subgroup is contained in K iff the image of g is central in G/K.
* `relatorCentralization` proves the actual equality to the normal closure of commutators with an arbitrary generating set S (not merely inclusion for finite generators).
* `cyclicImage` identifies the image of the orbit normal closure in the centralization quotient with the cyclic subgroup of the image of g. `quotient_torsion_iff_finite` proves its finiteness iff that image has finite order. `gt_relative_torsion` checks the direct necessary implication for every group.
* `relativeTorsion_iff_noInvariant` is the exact iff with absence of an invariant real-valued homomorphism nonzero on g. The map is a multiplicative hom into Multiplicative ℝ from the actual normal closure. Both directions are proved: the relative commutator lies in every invariant kernel; and an infinite cyclic quotient gives a concrete nonzero invariant map by its integer-power isomorphism. No amenability or virtual nilpotence assumed in these group-theoretic results.

## Actual common lowering flag and closed cone mechanism

`commSeries H k` is the explicit iterated subgroup commutator series (starting H at k=0). For any equivariant homomorphism p from the actual orbit normal closure into the additive real module, `stage` is the span of the images lying in the corresponding subgroup, starting at the whole space.

* `commOrbit_vec`, `stageLower`, `stageZero` derive the exact primal lowering property from actual group commutators and orbit-span hypotheses, with termination when the supplied commutator series becomes trivial.
* `actualDualFlag` derives the annihilator ascending flag and the contragredient lowering property; `continuousFlag_lower` transfers it to actual continuous linear functionals.
* `subRatio`, `descRatio`, `chooseRatio`, `scaledChoose` prove the binomial coefficient scaling limits independently from the descending-factorial recurrence using existing pinned real-limit lemmas (no additional unavailable Mathlib module). `binomial_apply`, `pow_tail_zero`, `scaledOrbit_limit` prove the actual normed-space operator limit, with the correct coefficient 1/a!.
* `commonFlag_fixed` proves a nonzero simultaneous fixed vector in any closed cone invariant under a family of linear operators with one common lowering flag. It uses the exact minimal nonzero cone/flag index and maximal nonzero power argument, with genuine topological limit closure. No pointedness or convexity is needed until averaging.
* `finiteQuotient_average` is an actual finite-quotient sum over coset representatives of a fixed vector, nonzero by pointedness and invariant by permutation of quotient cosets; not a stipulated Reynolds property.
* `OrbitCone` is the closed intersection of evaluation halfspaces. `invariantPositive` proves existence of a nonzero G-fixed vector in this cone with strictly positive evaluation at the identity, from explicit separating evaluations, representation equivariance, positive cone input, and a terminated common flag.

## Integrated criterion

`continuousDual_invariantHom` applies the preceding results to the actual continuous dual of a real normed space with an equivariant orbit-spanning homomorphism p, a continuous group action, a normal finite-index H (finite quotient instance), and trivial final commutator series. It derives the common flag rather than assuming it; proves the dual orbit evaluation cone is separating from the literal span hypothesis; obtains a positive fixed continuous functional; and constructs an actual G-invariant nonzero homomorphism on the orbit normal closure.

The final `relativeCriterion_of_model` proves

```lean
GT g ↔ IsOfFinOrder (QuotientGroup.mk' (relative g) g)
```

under explicit hypotheses of an equivariant orbit-spanning real normed model, normal finite-index H with terminated commutator series, and the positive-functional implication for non-GT elements. These premises are exactly the external realization and amenability steps of the prose proof, not premises restating the desired iff. In particular the source Lemma 2.5 positive-functional existence, construction of the finite-dimensional abelianization model for all finitely generated virtually nilpotent groups, local finite-witness extension and Malcev-based algorithm are not formalized. The full locally virtually nilpotent theorem remains the audited prose conclusion, supported by these checked core arguments.

## Verification

44 actual theorem declarations compile cleanly with Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. All standard axioms only. No `sorry`, `admit`, `native_decide`, or project-specific axioms. Author source compiled exactly via stdin; included independent importer and portable pinned build provide fresh separate-module verification.
