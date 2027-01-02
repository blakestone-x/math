# Verification record

Date: 2027-01-02. Scope: exact full central fibers on the abelianization locus of all finite-dimensional two-step nilpotent Lie algebras in arbitrary characteristic $p>0$.

## Independent internal checks

- The authoring lane proved the result directly from PBW commutator expansions and elementary field theory. The proof handles characteristic two, nonperfect $k$, arbitrary residue fields, abelian $d=0$, vanishing radical, and complements $V,W$.
- Kelvin/root independently reconstructed and checked the central image, contraction equality, fiber tensor product, field-radical presentation, generic rank, and explicit star family. For the full star stratification, root identified the additional Nakayama justification that fibers are nonzero and $V(P)=V(t_1,\ldots,t_m)$; this is present in the manuscript.
- Jordan independently cold-verified the original central-Lie-ideal formulation and the stronger derived-ideal formulation, including the precise geometric versus residue-field character distinction: geometric one-dimensional representations exist throughout $V(P)$, whereas a one-dimensional representation over $\kappa(Q)$ itself requires $s=0$. Both checks returned PASS.
- The final authoring and root mathematical reviews distinguished the arithmetic field dimension from the radical and from the algebraically closed maximal-center statement.

No formal Lean proof or finite-computational proof of this theorem is claimed. The PBW and field arguments are symbolic and all-dimensional; the manuscript attributes the classical generic PI calculation and Braun's 2007 factoriality theorem.

## Prior, differentiation, and limits

Primary source search: actual Ait Mohamed arXiv:2612.13493v1, Section 4, Props. 4.3--4.4 and Example 4.6; Braun 2007 DOI 10.1016/j.jalgebra.2006.08.034 and University of Haifa's record; Brown--Yakimov arXiv:1702.04305v4, Theorem 3.1; Chenevier arXiv:0809.0415v2, Theorem 2.16 and Lemma 2.17. The latter is exact prior for determinant-law inseparability-exponent divisibility, so there is no new determinant-law claim.

Adjacent older results searched included Brown--Gordon arXiv:math/9911234 (ramification for semisimple Lie and quantum algebras), modular nilpotent enveloping centers arXiv:2111.13432, and generic PI/center theory. Targeted queries for the center's image on abelianization, full two-step modular central fibers, fixed PI degree unbounded inseparable arithmetic fiber degree, alpha-p invariants of simultaneous translations, and normal differential Ore full fiber dimensions produced related constructions and background but no exact match. Root independently conducted recent-90-day and older targeted searches and likewise found adjacent results only; external priority is provisional.

The existing repository's Kelvin differential Ore predecessor (#1363, commit 8955afcf3a1eff044e69d727cc67486c72ca3e0e) determines closed-point semisimple ranks and counts but not these full fibers. The Brown--Yakimov correction (commit 300ab588c16a146aad0fbaabec098fc9022756b0) concerns failure of the missing trace-closure hypothesis with nonnormal centers. This note is different: the explicit star family has factorial (hence normal) center, and its closed fibers have huge radical, while its generic point of the abelianization locus has large semisimple arithmetic field. The result does not assert any failure of Brown--Yakimov under their stated algebraically closed maximal-center-ideal hypotheses.

The exact wording of the remark after Theorem 8 in Braun's 1985 *An additivity principle for p.i. rings* (DOI 10.1016/0021-8693(85)90020-1) could not be independently reopened from available public sources; no claim about that remark is made.

## Document fidelity

LaTeX built twice via the available pdfTeX format; final log has no overfull/underfull boxes, unresolved citations, warnings or errors. The final PDF is four US-letter pages. All four pages were rendered with Poppler as images and visually inspected in a contact sheet; mathematical notation, paragraph flow, references and page numbers are legible. Source and PDF checksums are in MANIFEST.sha256.

Final release check: root rechecked the complete nontruncated live Algebra tree (3,612 entries) at `82f52b38b06c9bed4d325ceb333d8816b20f5006`, direct primary Ait v1 and Braun 2007, and reviewed the full mathematical source. Exact final manuscript and rendered PDF received independent fidelity PASS; the final 90-day and older search found adjacent work, no exact earlier classification. This is not a priority certificate.
