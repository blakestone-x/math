# Exact edge-open packing for rooted graph products in Lean

This formalization accompanies Blake Stone, *Exact edge-open-packing formula for every rooted graph product*, immutable public commit `62ee6ad7b325e1c9b0c792a5a89c0abef91c81d5`, path `Graph-Theory/BresarDravecHedzetSamadi-EdgeOpenPacking-RootedGraphProducts-ExactFormula-20261231/manuscript.tex`. The byte-identical manuscript is included as `source.tex` (Git blob `9bb753a2f502c082c716d968c13d75a91f6e5993`; SHA-256 `8e4cb80d2fa1b2453f1c8405346ebf06974bcdc165080c129d2f5eb55cdfb66f`).

## Full mathematical main theorem

`EOP.source_rooted_formula` proves every branch of the manuscript's exact finite rooted-product formula. The graph model is a literal finite simple loopless graph. The rooted product has vertices (v,h), internal H edges within each fixed v and G edges between roots. A packing is an actual induced star forest (isolated selected vertices allowed), with an explicit parent/center map; adjacency between selected vertices is equivalent to a parent–leaf edge. The score counts noncenter vertices and hence exactly the selected edges. `EOP.starCondition_iff_forest`, `EOP.forest_ordered_edge_card`, and `EOP.rho_eq_starEdgeOpt` prove equivalence with the local induced-star-forest criterion forbidding an edge whose two endpoints both have degree at least two, and verify that the score is exactly half the number of ordered induced edges. This is the edge-open packing model in the source, not a hypothetical component recurrence.

For the rooted factor H,r, A is the maximum score avoiding r; B avoids r and all its neighbors; C=ρ(H) is unrestricted; D is the maximum with root selected and centered. The theorem states, with n=|V(G)|, c=C−A, d=D−A in the branches where A=B, that ρ(G∘H)=nA plus:
* cα(G) if B<A;
* ρ(G) if A=B and c=0;
* α(G) if A=B, c=1, d=0;
* σ(G) if A=B, c=d=1;
* W_c(G) if A=B, c≥2.

All maxima are actual finite maxima, with existence proofs. `EOP.exact_rooted_profile` establishes both directions of the structural reduction by projecting a product forest into base and copy forests, counting the actual edges, bounding each root role, and explicitly constructing a product forest realizing every base profile. `EOP.local_inequalities` and `EOP.large_root_gain` verify the exhaustive factor inequalities, including c≥2⇒D=C. All five cases are then proved by actual induced-forest transformations, including replacing larger stars by their isolated leaves in the weighted matching regime.

The source factor-profile formulas are proved separately:
* `EOP.D_factor_formula`: the centered-root factor maximum equals the maximum over independent root-neighbor sets S of |S| plus the packing optimum outside the closed neighborhood of {r}∪S. The proof splits and merges actual forests.
* `EOP.sigma_factor_profile`: the maximum cardinality of an induced star forest equals the maximum |I|+|L| with independent centers I and independent leaves L disjoint from I, each leaf adjacent to exactly one center. This is the source α(G[N₁(I)]) profile.
* `EOP.Wc_factor_profile`: the weighted maximum of induced unions of singleton and edge components equals the maximum (c+1)|M|+c|S| over an induced matching M and an independent S outside the closed neighborhood of its endpoints. The actual nonisolated matching and singleton decomposition, converse merge, and matching-component cardinalities are proved.

This package establishes the complete mathematical five-case main formula. The parent manuscript's corona specializations, sharp-profile example, and computational complexity or performance claims are not separately formalized. The source's prior results and attributions remain unchanged.

## Reproduction

Lean 4.30.0-rc1, Mathlib commit `a090f46da78e9af11fee348cd7ee47bf8dd219d2`.

```sh
MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean ./build.sh
```

The script validates exact source hashes, builds all twelve modules into a new temporary directory, reimports all completed objects, and compares all 111 theorem axiom reports byte-for-byte. Only standard axioms propext, Classical.choice, Quot.sound are permitted. No custom axioms, admissions, native_decide, or precompiled local object files are used.
