# Fraction-field Ext for Nagata's infinite-dimensional domain

Theorem: In the exact uncountable-field Nagata construction of Sather–Wagstaff and Totushek, arXiv:2612.48791v1, Ext²_R(Q,R) is always nonzero. Ext¹_R(Q,R) is nonzero precisely if a variable block has dimension one; otherwise it vanishes. The first nonzero degree is therefore 1 or 2 exactly. This answers source Question 2.9 affirmatively. The stronger Question 2.8, asking unbounded nonvanishing, remains unresolved here.

The proof combines classical nonzero-ideal completion, Thorup's local polynomial completeness theorem, and a concrete semilocal descending tower. The tower's difference map has a nonzero fraction-field-vector-space cokernel, giving a two-extension. A localization patch removes finitely many singleton blocks in degrees ≥2. The paper also provides precise higher-degree tower sequences, without claiming unboundedness.

The source's infinite projective dimension of Q is prior input, not used to infer Ext against R. Thompson's earlier Nagata full-cosupport result assumes a countable coefficient field, unlike the present source. No external refereeing or Lean verification claimed.

## General finite-character domains companion

The [general theorem](finite-character-README.md) classifies principal completion through the connected components of maximal ideals sharing nonzero primes, proves second fraction-field Ext nonvanishing when the graph is connected and countably infinite under the stated completeness hypotheses, and constructs regular polynomial localizations in every dimension at least two over every uncountable field. [PDF](finite-character-paper.pdf) · [TeX](finite-character-paper.tex) · [verification](finite-character-VERIFICATION.md). This is not the full Nakamura localization question or the Nagata higher-Ext problem.
