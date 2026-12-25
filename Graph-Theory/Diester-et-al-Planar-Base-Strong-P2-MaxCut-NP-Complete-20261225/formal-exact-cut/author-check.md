# Exact strong-P₂ Max Cut–Vertex Cover reduction: author fresh pinned Lean replay PASS

Source Diester-Kuhn-Rapp-Schneider-Ueckerdt-Question37-Planar-Base-MaxCut-Full-Strong-P2-NP-Completeness-Exact-Vertex-Cover-Reduction-Reviewed-v2-20261225.md, §§1–3 Eq(1)–(5). Complete exact finite cut optimization theorem on explicitly enumerated graphs, both ordinary and full product optima, verified by Lean. The planar embedding, degree bound, recognizability, polynomial-time reduction and NP-completeness section remain prose-audited; no formal NP-completeness or graph-planarity assertion. No new historical priority claim.

Actual finite enumeration: V source vertices, E source edges, endpoints u,v:E→V, one arbitrary orientation per undirected edge. EdgeSimple u v says endpoints distinct and no duplicate unordered edge. GadgetVertex=V⊕(E×Bool), false triangle vertex and true pendant vertex; GadgetEdge=E×Fin4, explicit original-edge, two triangle-side and pendant-edge endpoints. ProductEdge=V⊕(E×(Fin2×Fin2)), internal clone edge and all four cross edges. Actual Bool cuts on these vertices, cutCount is finite integer sum of distinct-side edge indicators. ProductCut is cutCount on actual product edge endpoints, not optimized abstract objective alone. Both gadget_edge_simple and product_edge_simple prove no loops or duplicate unordered edge if source enumeration is simple. product_adjacency_exact proves enumerated adjacency exactly same-base differing clones OR original-base edge. Thus the full simple undirected product, not a subgraph or a double-counted objective. Every finite simple graph admits such an enumeration by choosing endpoint order; this translation is elementary and the module does not rely on a Mathlib SimpleGraph strong-product definition.

Proof chain: exact internal and cross clone identity using finite Bool/Fin3 kernel decisions, explicit ternary encode/decode; full_product_spin_identity sums over actual finite endpoints. Private leaf/triangle edge energy and ternary spin penalties; finite private_upper/private_attains proven by decidable enumeration of all 3⁴ cases by kernel, not native evaluator. gadget_energy_identity exact sum of local private contributions and original penalties. active_reward and active_penalty translate to covered edges and active vertices. cover_extension adds one endpoint per uncovered edge, giving actual cover and cardinal bound. Then universal objective upper for any cut, actual achieving spins from any minimum cover; encode back to actual maximizing clone Bool cut. minimum_cover_exists minimizes cardinal over powerset, not assumed. Ordinary base triangle+leaf cut bound and explicit maximizing cut. exact_reduction proves both actual optima with no missing existential or upper-bound hypothesis.

Actual standalone-imported final proposition, printer:
StrongP2MaxCut.exact_reduction.{u_1, u_2} {V : Type u_1} {E : Type u_2} [Fintype V] [Fintype E] [DecidableEq V]
  (u v : E → V) :
  ∃ C,
    StrongP2MaxCut.IsCover u v C ∧
      (∀ (D : Finset V), StrongP2MaxCut.IsCover u v D → C.card ≤ D.card) ∧
        (∀ (σ : StrongP2MaxCut.GadgetVertex V E → Bool),
            StrongP2MaxCut.cutCount (StrongP2MaxCut.gadgetU u v) (StrongP2MaxCut.gadgetV v) σ ≤ 3 * ↑(Fintype.card E)) ∧
          (∃ σ,
              StrongP2MaxCut.cutCount (StrongP2MaxCut.gadgetU u v) (StrongP2MaxCut.gadgetV v) σ =
                3 * ↑(Fintype.card E)) ∧
            (∀ (σ : StrongP2MaxCut.GadgetVertex V E × Fin 2 → Bool),
                StrongP2MaxCut.productCut (StrongP2MaxCut.gadgetU u v) (StrongP2MaxCut.gadgetV v) σ ≤
                  12 * ↑(Fintype.card E) + ↑(Fintype.card V) - ↑C.card) ∧
              ∃ σ,
                StrongP2MaxCut.productCut (StrongP2MaxCut.gadgetU u v) (StrongP2MaxCut.gadgetV v) σ =
                  12 * ↑(Fintype.card E) + ↑(Fintype.card V) - ↑C.card

All 13 local source axiom reports and 5 standalone importer reports are subsets of [propext, Classical.choice, Quot.sound], no nonstandard axioms, sorry or admit. Private local upper uses only propext; private_attains and product_edge_simple use [propext, Quot.sound]. Other ten source reports standard trio.

Exact files (durable staging prefix Diester-Planar-Strong-P2-Exact-Cut-Vertex-Cover-Reduction-Lean- plus filename and date suffix):
- StrongP2MaxCut.lean 17714 B 18820c1f41587749483b39a1825da41c49a7263dcdacb567f986faf1cca69cb6
- Check.lean 528 B e2eb65ba3c2ef8add033db7aefd0f572bcd7da07b391593a58459af43d8c7a45
- build.sh 1647 B a30cdcbb944a6a86e15f73b7b12b74168303b963722422203a16cf804a7567f5
- lean-toolchain 29 B 1098ca8368e0db12138f33b070187e1f6527984ae0451a587b20e3e661f96a76
- lakefile.lean 245 B 49e67cafdd3c5dea02be039e5a79e6788e83695f49e694dcb85f21520a35faa5
- lake-manifest.json 3186 B 81da166f668f55ae71dbc21eaecc1e533aaec9cb0f6e1d8f89147ccfdf0719f0

Lean 4.30.0-rc1 commit714601baf118066cbf3f282361339c6d06665b2a, Mathlib pin a090f46da78e9af11fee348cd7ee47bf8dd219d2. Wrapper verifies nine dependency pins, creates wholly fresh proof object dir, compiles with lean -j1, separately imports actual compiled module in standalone modern Check.lean. Author EXIT0 source and EXIT0 importer. Object SHA b86aad8465812c1db79569be9e6719e7eafe7b35d5c1dc01d69785d69923bcf8. Warnings unused local variables/simp/sequence focusing, nonerrors. Reproduce exact sources with pinned toolchain, lake exe cache get; chmod +x build.sh; ./build.sh. Alternate pinned cache via STRONG_P2_MAXCUT_DEPS and executable via LEAN_BIN. Independent public-source rebuild still required; author fresh verification not independent. Full mathematical Eq1–5 verified, no claim about formal planarity/degrees, source NP-completeness reductions or external peer review.
