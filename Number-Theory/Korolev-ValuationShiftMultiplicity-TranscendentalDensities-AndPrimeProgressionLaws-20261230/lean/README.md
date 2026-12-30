# Korolev valuation-shift: exact isolated perturbation and finite multiplicity structure

Lean formalization of the exact discrete arithmetic in the manuscript on all integer bases q≥2. No primality assumption.

Main theorems:

* isolated_depth_shift: for every q≥2, N≥1 and natural r<(q−1)q^N, the depth defined by exactly-divisible signed differences satisfies d(r+q^N)=d(r)+1_{r=N}. The proof treats every candidate ancestor index t, including t≥r, using exact signed integer divisibility. Low, middle, and high index statements are individually verified. No factorization into primes is needed.
* depth_child: d(r+q^r)=d(r)+1 for every r≥0. seed_multiple_depth and seed_nonzero_depth establish the actual seed classes. shift_residue, chain_properties, all_cells and arbitrarily_large_cells prove preservation of residue and occurrence at arbitrarily large indices of all allowed depth/residue cells (i=0 and depth≥1, or i≠0 and depth≥2). nonzero_residue_min_depth proves the exclusion of depth1 in nonzero residues.
* ancestor_transfer and ancestor_subset_exact: exact laminar ancestor-chain structure via signed modular divisibility. hit_transfer and hit_ancestor_set prove the corresponding actual finite hit-set relation. depth_at_rank and unique_level prove unique hit at each depth 1,…,M(a), and no other hit depths, for each positive integer a. Thus the disjoint depth-level representation underlying the counting theorem is a literal verified finite assertion.
* exactVal_exists_unique proves existence and uniqueness of the exact power-divisibility exponent of every positive n, for every integer q≥2; hit_exactVal and actual_preimages identify the cardinal of the hit set with the actual inverse-image multiplicity of n↦n−v_q(n). No abstract, unverified valuation axioms are assumed. exact_progressions proves the union of q−1 divisibility residue classes j=1,…,q−1; positive_hit_residue proves the mod-q stratum of each positive index hit.

The asymptotic discrepancy, infinite digit series and subspace-theorem transcendence, natural-boundary argument, and source novelty comparison are not formalized here. The exact isolated combinatorial shift, all-residue cell recurrence, and disjoint-depth multiplicity count used by those analytic arguments are fully verified.

## Reproduction

Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2 with its pinned dependencies. Set MATHLIB_ROOT, optionally LEAN_BIN and MATHLIB_DEPS, run build.sh. The script verifies pins, compiles Full.lean and fresh-import checks Check.lean in a new temporary build, validates exactly 40+40 matching standard-or-fewer axiom reports. Source-only pinned stdin replay passed all 40 with no warnings or errors. Independent fresh pinned file/importer replay passed EXIT=0, all 40+40 matching standard-or-fewer reports; see portable-replay.log.
