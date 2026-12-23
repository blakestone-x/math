# Complete actual three-one infinite-tail ordering
Pinned Lean4.19.0 commit 6caaee842e94, Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b. Five actual compiler EXIT0 sources with standard axioms only. For each genuine exactly three-one word pair common length n≥260 at p=1/16, strict independent race compares by mean, hence no strict triangle anywhere in this infinite range. Generalized two-component theorem also handles cancellation of any common higher terms.
Dependencies: earlier complete two-one infinite-tail and 0248/0250 low-count profile modules, actual source kernel/rank and sparse proof. Use same pinned workspace with `export LEAN_PATH=.:$(lake env printenv LEAN_PATH)`, compile serially:
```sh
lean -o RiisThreeOneProfileFormal.olean RiisThreeOneProfileFormal.lean
lean -o RiisTwoComponentTailFormal.olean RiisTwoComponentTailFormal.lean
lean -o RiisThreeOnePairFormal.olean RiisThreeOnePairFormal.lean
lean -o RiisThreeLeadingGapFormal.olean RiisThreeLeadingGapFormal.lean
lean -o RiisThreeOneTailFormal.olean RiisThreeOneTailFormal.lean
```
Both source 2/3-one infinite dependencies now fully Lean-proved; remaining finite cases n<260, high-count arithmetic tail and residual catalog exhaustion are separate. This is not full Q2.

