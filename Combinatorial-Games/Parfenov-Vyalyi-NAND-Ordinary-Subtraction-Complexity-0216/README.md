# Ordinary one-heap subtraction-game outcome complexity

Parfenov–Vyalyi, arXiv:2606.01175v1 §5, asked for PSPACE/EXP completeness of fixed-arity NAND recurrence evaluation. The theorem here establishes both for ordinary normal-play (and misère) one-heap subtraction games, with one fixed move cardinality d; heap written in binary, moves unary for PSPACE and binary for EXP. The arbitrary explicit/succinct boundary formulations of the source are also covered.

**Status:** Complete proof internally cold-audited, exact small regression passed; external priority and external peer review remain outstanding. This does not claim original exponential period discovery or the separate multidimensional problems. Ananthanarayanan's earlier modular NOR circuit and circular-tape simulation and Srikumar's reported counter are credited. 

Read proof.tex. Run `python3 checker.py` (small exact illustrative replay, not the asymptotic proof). See the two audit/replay receipts. The prior 36,784-byte mathematical proof was independently audited; subsequent changes are attribution/status only.


[Compiled proof PDF](proof.pdf) and [independent root exact regression](independent-root-replay.txt). 

[One-varying-move strengthening](../Parfenov-Vyalyi-NAND-One-Varying-Move-Complexity-0221/README.md): fixed base move set, a single varying move; prior circular-tape theorem credited.
