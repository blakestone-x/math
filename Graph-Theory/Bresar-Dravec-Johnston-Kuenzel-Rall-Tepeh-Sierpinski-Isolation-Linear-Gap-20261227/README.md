# Generalized Sierpiński isolation: unbounded and linear gap

**Status:** Both mathematical manuscripts independently audited twice; the scoped local certificates were independently replayed in Lean. Historical priority and external review remain provisional.

The [main theorem](paper.md) gives a negative answer to Problem 6.4 of Brešar–Dravec–Johnston–Kuenzel–Rall–Tepeh ([2025 source](https://arxiv.org/abs/2508.16338)): the gap between the specified isolation lower and upper parameters is not universally bounded. Explicit connected graph families attain exact linearly growing gaps; combined with the general upper bound, the worst-case growth is linear in graph order. The [bounded-degree companion](bounded-degree-companion.md) constructs a connected maximum-degree-four family with gap 2n/13 and exact counts, rather than relying on unbounded degree or disconnected unions.

[Audits: main](audit-main-a.md), [companion](audit-companion-a.md), [both](audit-both-b.md). Source definitions and prior inequalities credited. The manuscript contains hand-checkable disjoint mandatory clause certificates and reproducible JS checks. The [Lean component](Formal-Local/README.md) proves the actual local finite graph minima and robust packing without testing all possible selection subsets; extension to every attached host graph remains a prose proof. No subcubic, higher recursion, or separate extra named count.

## Subsequent full-family formal verification

The [actual connected degree-four unbounded-gap family](Formal-Full-Family/README.md) now also has a full Lean proof of the exact family minima, connectedness, maximum degree and unbounded gap. Independent pinned replay checked both modules and 86 unique declarations. This supersedes the earlier local-only formalization scope (universal upper gap and disjoint padding still prose).
