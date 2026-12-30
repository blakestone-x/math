# Reproduction record

2026-12-30: independent clean temporary output directory and separate source/import kernel runs. Exit 0 twice, 40 reports each, all standard axioms only, no warnings, errors, sorry or new axioms. Source and import output are byte-identical.

- AttachmentEntropy.lean: 9d585a9d137760c69c9d278e28bfaa8a30b9182c636d7288763f311577557d5b
- CheckAttachmentEntropy.lean: 83bbafa0cec457aade10cf3988b7eb76fcd1866ae3963d5b5e88cb9351f0faa9

The formalization covers the deterministic finite entropy and analytic scalar conditions, not the complete stochastic limit theorem.
