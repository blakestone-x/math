# Verification and prior-art scope

Status: two independent analytical reconstructions passed all parts A–C on December 30, 2026. Neither is an empirical computation or a Lean/formal proof.

## Independent review

Both reviewers checked the complete stated scope, including:
- the exact Balcar–Jech–Pazák decomposition and its hypotheses (complete ccc, no extra set-theoretic assumption);
- continuity of the complement graph from the order-sequential topology by increasing lower approximants; no assumption that the Scott square has product topology;
- directed closure, irreducibility and nonprincipality of the disjoint-pair witness, including arbitrary powers via zero padding;
- the exact residual interval, including zero and nonzero Maharam projections;
- the joint-meet obstruction and topology equivalences, with ordinary product domain specified;
- all positive implications as established earlier, and the non-ccc counterexample and homogeneous special case.

The reviews independently identified the same editorial point: the appropriate property is distributivity of finite meets over arbitrary joins, not the much stronger complete-distributive-lattice property. This has been corrected. There were no analytical defects reported.

## Primary prior and internal overlap

Direct primary versions read: Xi–Shen–Zhao arXiv:2608.11598v1 and journal DOI 10.1016/j.topol.2026.109976 (also arXiv:2608.00408v1); Ji–Xu arXiv:2608.08484v1 Lemma 3.1 and Theorem 3.4; Balcar–Główczyński–Jech math/9612207v1 Theorem 5.1; Balcar–Jech–Pazák math/0312473v1 Section 2. The prior Xi square obstruction also has a Topology by Example Lean development; this is not a formalization of our converse.

Direct immutable repository tree at commit `9ac829cd21f113ec7d98fdd56457ef29cfebb0c6` located the earlier positive theorem in Topology/Maharam-Algebras-Exact-Forward-Submeasure-Scott-Sobriety-20261226. Its full manuscript was compared, and Theorems 1–3 credited explicitly. The prior expressly leaves a general converse unclaimed. The present paper proves the ccc square converse, the exact residual criterion, and the meet/product converses.

Targeted recent ninety-day, earlier literature and proof-registry searches (including AIxiv, EulerSolve, Luminary, Omega, and Lean/Topology by Example) found the cited earlier results but no matching ccc converse. These searches are not exhaustive; no claim of first discovery, human peer review, or external acceptance is made.

