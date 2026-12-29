# Rigorous PSPACE-completeness repair for literal one-letter deterministic FC-Datalog

**Status:** independently internally audited proof (revised literal syntax accepted); priority provisional, no external review. Substantial AI assistance.

[Bell–Day–Freydenberger, arXiv:2501.10344v2, Corollary 24](https://arxiv.org/abs/2501.10344) asserts PSPACE-completeness, but the proof needs repair under the printed one-letter equation syntax, as [Senellart–Gnatenko's public audit/repair sketch](https://github.com/PierreSenellart/dbtheory-complexity-lean/blob/c2de63a8a8acb4b14e315280500e4f739853de91/results/2025/icdt29-thm321/REPORT.md) notes. We give a complete, all-word semantically deterministic construction: one nonnullary recursive configuration relation plus nullary Ans (both occur in the syntactic SCC); fixed unary alphabet and fixed word a. The syntax-level impossible SCC clause avoids self-occurring LHS. PSPACE membership includes semantic local/global determinism recognition via systems of word equations, not a claim of polynomial recognition for arbitrary alphabets.

The earlier unary proof strategy and repair suggestion, and the source evaluation upper bound, are credited; our contribution is a complete corrected construction under the literal syntax and strengthened fixed-word/one-nonnullary relation scope.
[Paper](manuscript.pdf) · [TeX](manuscript.tex) · [proof](proof.md) · [audit](audit.md).
