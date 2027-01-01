# End-to-end formal classification

The core classification in this manuscript has now been verified in Lean 4. The final theorem `Orthoscheme.full_orthoscheme_classification` states that for **all positive real step lengths** a, b, c, the actual Dehn tensor of the rectangular orthoscheme vanishes if and only if a = b = c. This is not a finite search or a theorem with an assumed rational-angle classification.

- [Unconditional classification and build instructions](LeanUnconditionalClassification/README.md)
- [Explicit theorem statement and axioms printed by Lean](LeanUnconditionalClassification/statement-check.log)
- [Question 2.2 and rationally commensurable length corollaries](LeanSliceCorollaries/README.md)
- [Independent final source and import checks](LeanUnconditionalClassification/clean-source.log), [fresh import](LeanUnconditionalClassification/clean-check.log).

The nine prerequisite packages have 251 source declaration reports; the final classification adds 23, and the explicit slice corollaries add three, for **277 reports in the unconditional chain**. An additional 26-report historical KKPR companion is independent and is not a dependency of the final theorem. Source and fresh-import checks match, with only the standard Lean axioms `propext`, `Classical.choice`, and `Quot.sound`; no `sorry`, normalized-place hypothesis, KKPR interface, or other mathematical premise is used in the final theorem.

The formal statement is the literal Dehn tensor, and its classical scissors-congruence interpretation uses Sydler's theorem as cited in the manuscript. Sydler's theorem and a model of geometric dissections have not themselves been formalized here.

The final proof also contains an independently checked short 2-adic argument for the rational-angle step that replaces the manuscript's use of the earlier KKPR classification. See the final package's README for that argument and reproducible build instructions.
