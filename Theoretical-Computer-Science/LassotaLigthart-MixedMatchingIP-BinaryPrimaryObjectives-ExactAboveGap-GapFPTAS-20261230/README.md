# Binary-objective gap algorithms for the full mixed matching-IP backdoor model

**Result.** Extends the capacitated-factor gap algorithms to the full mixed variable-plus-constraint backdoor of Lassota–Ligthart (ICALP 2025 and expanded arXiv:2503.05548v2). For fixed numbers of arbitrary rows and columns and numerically bounded matrix coefficients, binary signed primary objectives admit randomized exact bounded above-optimum gap tests and a gap-FPTAS. The baseline is the deterministic ordinary variable-backdoor optimum after removing only the additional rows.

The source's exact binary-objective optimization question is not claimed solved without a gap bound or approximation. Its circuit proximity, ordinary optimizer and matching reduction are prior and used explicitly.

[Paper](manuscript.pdf) · [Source](manuscript.tex) · [Exact diagnostic](verify.py) · [Log](verification.log) · [Verification](VERIFICATION.md) · [Lean Graver compression and gap core](../CapacitatedBFactors-BidirectedIntegerFlows-BinaryCapacityGraverProximity-ExactGap-GapFPTAS-20261230/Lean/GraverCompression)
