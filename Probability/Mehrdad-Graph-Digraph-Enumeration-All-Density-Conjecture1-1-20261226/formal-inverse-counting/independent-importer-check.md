# MehrdadParity independent local object importer PASS (2026-12-26 UTC)

The independently executed read-only replay of the root's fresh object succeeded with EXIT0 (5.445 s) using pinned Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a. The root's source, importer, object and log bytes hash exactly:

- MehrdadParity.lean 9283 B e4675101e22fc155a3605573b8f03d63d112a57d77e5f94505d82691b55774f5
- Check.lean 902 B 642185402941f8daf44bdcc382774a209177be5d0621f9c12d829e1a30fbc607
- MehrdadParity.olean 525288 B 8f402a934c2cc39fe0c679a269a68bc8b6b6d41dc48c8e208b49045a3fe95978
- MehrdadParity.log 1281 B cb79de01e1ffe9a6c01b5f41a3220464854203b9d8f8c4f0258aca160ee956f0
- Check.log 4196 B 1fdca33ddefc8e0a69dbb74ad844c7724decd74d66cf1ee17c780f445b107094

Root's fresh local object directory fresh object directory I independently ran the exact Check.lean against that object and only pinned package libraries; no other research module added. All nine dependency HEADs verified:
Cli f7d0ca7c926cdde0562af20394dd25d028b839a5
LeanSearchClient c5d5b8fe6e5158def25cd28eb94e4141ad97c843
Qq 7aa86cb20b8458748dc24d55dab2d7ea01161057
aesop f74c7555aaa94eadd7b7bff9170f7983f92aac21
batteries bf597c77bf9b8e66720d724928207f5911533113
importGraph 4411c5f89c797401c609b3a946c8874569e69731
mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2
plausible 264309b5c0c10e569025a53ab6440a45c03133e4
proofwidgets 82d457fb3bdd9efadbae06608ff337d689efdddf

Nine signatures independently imported: inverse_patch_forward; distinct_component_patches_disjoint; component_forward_commute; valid_switches_restore; component_arc_mass_bound; code_cardinality; inverse_fibre_bound; global_component_local_count; disjoint_patch_order. Both nine axioms reports are precisely [propext, Classical.choice, Quot.sound], no sorryAx. Sole source warning harmless unused Fintype I in component_forward_commute.

Scope: actual component-local forward/inverse arc patch, disjoint-support commutation, exact valid inverse restore, oriented component arc-mass sum, dependent code cardinality product(1+2m_i^2), local predecessor fibre bound and global sum bound. Does not establish BEST trail-colouring bijection, existence of degree-preserving parity switch in each odd component, full graph enumeration conjectures, nor asymptotic complexity. Local object verification only; no immutable public replay claimed yet. No GitHub writes.

