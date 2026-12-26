# Triangle-free extremal C5 graph lemma, M8 endpoint, exact knapsack in Lean

**Status:** actual Lean 4.30.0-rc1 fresh pinned module and standalone checker, separate exact importer and mathematical scope audit passed. Standard axioms only.

Formalizes the full elementary C5 class deficiency case as actual finite SimpleGraph edge bound under a specified surjective consecutive-edge class map and exact source order range. Includes P=0 and P>0, conditional M8 inverse class arithmetic, and exact weighted knapsack optimum with attaining item list. Does not formalize the deep Strong Brandt–Thomassé classification, D4 reduction, factor-critical matching structure or lower construction; the full conjectures are prose audited, not Lean-verified.

Run `bash build.sh` with Lean 4.30.0-rc1 and nine pinned built dependency directories (TRIANGLE_EXTREMAL_DEPS).

[Lean](TriangleExtremal.lean) · [Scope audit](scope-audit.md) · [Independent importer](independent-importer.md) · [Build](build.sh) · [Main mathematical proof](../../Graph-Theory/Ahanjideh-Ekim-Yildiz-Triangle-Free-Full-Degree-Matching-Conjectures-20261226/README.md)
