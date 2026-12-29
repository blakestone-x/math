# Independent mathematical verification

Primary Theorem 1.1 of Artstein-Avidan–Chor–Ostrover explicitly leaves its equality characterization untreated. The same-body theorem of Fryš and coauthors and the prior repository touching-cone criterion/endpoint classification are credited as dependencies. We do not claim to independently establish general mixed-area support.

**Independent check 1 — PASS:** reconstructed the dimension lower bound using centered projected surface measure; verified projection rank and uniform face/vertex bounds, limiting projections and the Klee argument; checked local normal-fan skeleton descent, simplex normal-ray rigidity, Alexandrov–Fenchel equality, comparability by touching-cone inclusion, segment obstruction, and exact support-vector cell classification. This audit also proposed the stronger low-dimensional summand exclusion.

**Independent check 2 — PASS:** first independently derived the dimension and projection lemma; after inspecting the proposed proof verified all other structural steps, not a second blind reconstruction of the entire argument. In particular checked generic rank conditions and finite vertex bound, nonsimple/redundant active sets, relative-interior normal cone dimensions, and strict feasibility of finite cells. A separate exact direct support-gap certificate for a truncated simplex was checked. It is an illustrative corollary, not additional scope beyond the full-dimensional simplex-summand result.

**Fresh check of the strengthened summand theorem — PASS:** independently rebuilt the proper-face projection and nonpoint argument, avoiding any assumption that the projected summand has interior. Verified area-measure spanning via Cauchy projection and the dimension inequality in the original full-dimensional partner. Point summands are deliberately excluded from the obstruction.

The exact Fraction vertex-and-face checker was independently executed by the director in Python 3.12.16. It passed 243 rational four-dimensional cases at order two, including redundant-cap boundary cases, proving only those finite supporting examples; proof applies generally as above.

Two scoped literature and current repository checks found the existing all-order criterion and endpoint equality work, plus the classical same-body and geometric dependencies, but no matching polytopal-reference reduction or restricted simplex-reference classification. The searches are not exhaustive and priority remains provisional. No Lean or external peer-review claim. The unrestricted intermediate-order equality question remains.
