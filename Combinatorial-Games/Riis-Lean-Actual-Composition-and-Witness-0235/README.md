# Actual p16 common-composition theorem and source unequal triangle
Lean 4.19.0 commit 6caaee842e94, Mathlib pin c44e0c8ee63ca166450922a373c7409c5d26b00b. Both actual exit0, standard axioms only, no sorry/admit/native_decide. Riis source arXiv:2612.33153v1 previously establishes common-composition criterion in broader bias range and known unequal triangle; these are independent formal re-verification specialized p16, not novel source discoveries.
Dependencies: previous Lean Riis packages, especially 0222–0227 genuine descriptor/rank assembly. In pinned environment and `export LEAN_PATH=.:$(lake env printenv LEAN_PATH)`, copy files and compile:
```sh
lean -o RiisP16CompositionFormal.olean RiisP16CompositionFormal.lean
lean -o RiisP16WitnessFormal.olean RiisP16WitnessFormal.lean
```
Witness actual independent word race signs proved by exact integer certificate using a proved faster evaluator; full p16 inequality direction existence now formally verified. Source common-composition reduction also formally proved, including all ≤1 one count exclusion. Complete p16 Q2 mathematical proof is separately published; remaining absence half is not yet fully Lean-proved (2/3-one, finite catalog arithmetic exhaustive search, tail gap and final assembly).


See the previous [structural coverage and actual gates](../Riis-Lean-Structural-Coverage-0227/README.md), [complete mathematical solution](../Riis-One-Sixteenth-Full-Q2-0119/README.md). The source unequal-length witness is Riis's prior example, and Lean now verifies the three actual race claims. Whole equal-length exclusion still not fully machine formalized.
