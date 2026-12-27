# Counterexample to Cookson–Shah ordered no-envy plus EF1 for the size-8 key matroid

**Status:** Two independent internal cold audits, plus director independent enumeration. Priority provisional.

Explicit valuations in {0,1,2,3,4,5} disprove the stronger allocation property posed in Appendix B of arXiv:2608.31121. The 864 admissible allocations contain 232 ordinary EF1 and 44 ordered-no-envy allocations, but zero satisfying both; strictly positive valuations retain failure. This is not a counterexample to the main ordinary four-agent EF1 question, which remains open. Reproducible exact enumeration and a ten-row finite certificate included.

[Proof](Proof.md) · [Audit A](Audit-A.md) · [Audit B](Audit-B.md) · [Checker](check.js)

[Actual full finite counterexample in Lean](KeyEight-Lean/): author and director pinned local builds pass, including literal feasible allocation semantics and EF1/ordered-not-both conclusion.
