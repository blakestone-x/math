# One varying subtraction move suffices for outcome complexity

Strengthens the companion [fixed-cardinality result](../Parfenov-Vyalyi-NAND-Ordinary-Subtraction-Complexity-0216/): there is one fixed finite base S0 and constants w>D>0 such that the normal-play one-heap losing-indicator question for S0 ∪ {wn−D}, n≥3, is PSPACE-complete for unary n and binary heap, EXPTIME-complete for binary n and heap. Misère and arbitrary explicit/succinct fixed-arity NAND boundary versions follow. This addresses Parfenov–Vyalyi arXiv:2606.01175v1 §5.

The proof explicitly relies on Ananthanarayanan's earlier **formal** circular-tape simulation theorem, fully credited. New complexity reductions are internally cold-audited and exact illustrative checker independently replayed, not independently formalized or externally peer-reviewed. No original exponential-period or modular-simulation claim.

Run `python3 checker.py` for exact toy clockwise tests; full unbounded reduction in proof.tex. Receipts included. Primary theorem: [pinned manuscript](https://github.com/AniruthAnanth/subtraction-machines/blob/f6ccb565789bf52daa20c95d0e1df3ba408f2995/paper/circular-tapes.tex).


[Compiled proof PDF](proof.pdf) and [root exact regression replay](independent-root-replay.txt). The [fixed-cardinality companion](../Parfenov-Vyalyi-NAND-Ordinary-Subtraction-Complexity-0216/README.md) independently establishes the full source questions.
