# Lean: Ulyanov's exact two-vertex boundary theorem

This package gives a full finite proof of the two-vertex equivalence and reverse direction of Problem 7.1 of the 33rd Workshop on Cycles and Colourings, together with the general parity-subgraph criterion. It uses literal finite graph and group objects, not a precomputed graph census.

## Graph and flow model

The graph is a finite vertex type V and finite edge type E with maps src,dst:E→V (an arbitrary fixed orientation). The assumption `loopless` excludes loops, and `cubic` says the ordinary incidence degree of each vertex is three. Distinct edges are separate type elements, so the construction applies to finite simple cubic graphs and also loopless cubic multigraphs. `Reach` is the equivalence closure of the actual edges in a chosen spanning subgraph; its finite components include isolated vertices. Incidence sums count the two endpoints of each edge. In ZMod 4 the signed boundary subtracts the destination contribution; in ZMod 2 this sign vanishes. The Z2² nowhere-zero assignment is represented by its two literal ZMod 2 coordinates (at least one nonzero per edge); Z4 labels are actual ZMod 4 elements (nonzero per edge).

Three-edge colorings are actual maps E→Fin 3. The predicate `ProperColor` requires every color exactly once at every vertex, established equivalent locally to injectivity on incident edges for loopless cubic graphs. `DeletedColor G U` requires injectivity of the color map on edges incident to each remaining vertex whose other endpoint also remains; this is exactly proper edge coloring of the induced graph after deleting U. Colors on removed edges may be arbitrary. `Bicritical` universally quantifies pairs of distinct vertices and this deletion property.

## Exact proved statements

**UlyanovIncidence (16 declarations).** A binary edge incidence vector has zero sum in each component. Conversely, every prescribed vertex vector with these zero sums is realized by a binary edge assignment, using explicit path incidence vectors with boundary δu+δv and a representative in each reach equivalence class. The theorem `inc_surjective_components` is the full incidence image characterization over any finite graph, without requiring a preexisting spanning-tree realization theorem.

**UlyanovParity (55 declarations).** For every boundary (p,q) over Z2², `admissible2_criterion` proves that it is admissible iff a spanning edge set F has degree parity p and each F-component has q-sum equal to its cardinality mod 2. For every Z4 boundary b, `admissible4_criterion` proves the analogous literal iff with degree parity given by reduction mod 2 and each component b-sum equal to twice its cardinality mod 4. These equivalences construct nowhere-zero edge labels, not just necessary constraints. The parity-reduction homomorphism and injective even-lift homomorphism are actual finite group maps. The general `parity_slice_bijection` and `support_two_slice` prove a bijective, zero-total-preserving transfer between the groups when p has even support of size at most two, for arbitrary q with no size restriction on its support.

**UlyanovColor (33 declarations).** The finite injective partial-color extension lemma realizes every deletion coloring as a coloring of the whole graph with all three colors occurring once at every undeleted vertex. The parity of each color count at the two removed vertices is identical, by cubic handshaking. If the graph is not three-edge-colorable, exactly one color has odd count at both; permuting the three nonzero labels produces every Z2² two-vertex charge. Conversely, every such nowhere-zero boundary yields a genuine deletion coloring by decoding the nonzero labels and using the interior parity and cubic count. The three nonzero Z4 charges (2, 1 and 3) correspond exactly to the Z2² charges (0,1), (1,1) and (1,0), respectively, through the previously proved support-two parity transfer. In particular no unformalized path/cycle coloring lemma is needed.

The literal end-to-end theorems are:

* `local_color2_iff`: for fixed distinct endpoints in any loopless cubic graph with no proper three-edge coloring, deletion is three-edge-colorable iff the given nonzero opposite pair charge is admissible over Z2².
* `local_color4_iff`: the same for each of the three nonzero Z4 charges.
* `bicritical_group2` and `bicritical_group4`: bicriticality iff every nonzero two-vertex opposite boundary is admissible over the respective group.
* `almost2_bicritical` and `almost4_bicritical`: if every nontrivial zero-total boundary over the respective group is admissible, the graph is bicritical.

This does not assert the still-open forward implication from bicriticality to admissibility of arbitrary higher-support boundaries. The optional additional adjacent-support-three result and cycle-space enumeration bounds in the paper are not claimed formalized here.

## Reproduction

Use Lean 4.30.0-rc1 (commit 714601ba), pinned Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2 with built dependencies. Set MATHLIB_ROOT and LEAN_BIN; run `bash build.sh`. All three named modules are compiled into a fresh temporary directory, and each separate fresh importer prints the exact same axiom dependencies. Only standard axioms (propext, Classical.choice, Quot.sound or fewer) are accepted. Finite ZMod and small color-table checks use kernel decision only. No admitted theorem, native decision, or additional axiom is used.
