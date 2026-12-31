# Technical scope and proof checks

## Source
Paul Krogmeier and P. Madhusudan, *Synthesizing DSLs for Few-Shot Learning*, Proc. ACM Program. Lang. 9 (OOPSLA2), Article 295 (October 2025), DOI [10.1145/3763073](https://doi.org/10.1145/3763073), [arXiv:2508.16063v2](https://arxiv.org/abs/2508.16063). The actual text at the end of §6.3 (p.22) leaves the size-order analogue of Theorem 6.1 open, noting suspected nonregularity but possible decidability. Definitions 4.3.1–4.3.9 specify extension, adequacy, expression ordering and tie-permitting generalization; Definition 4.5.1 gives tree-automaton-computable semantics; Def. 3.2.1, Fig. 1 and Appendix A.2 give the grammar-tree encoding used here. The source does not formalize size, so the theorem covers three additive node-count conventions explicitly.

The arithmetic antecedent is the Davis–Putnam–Robinson–Matiyasevich theorem, credited via Matiyasevich 1971 (DOI 10.1070/IM1971v005n01ABEH001004) and Jones 1982 (DOI 10.2307/2273588). The new reduction is from one fixed c.e.-complete positive integer set via its fixed Diophantine polynomial.

## Scope
The synthesized object grammar is acyclic, as is the extended grammar reachable from its start S. The fixed base grammar generating all terminal terms has one recursive nonterminal T unreachable from S. All synthesized start languages are finite. The ordinary-grammar result does not assert the same upper bound for macro grammars or undecidability for every particular base language. The source's depth theorem is unaffected.

## Checks
Independent mathematical reconstruction by three other research lanes checked the frozen proof (SHA-256 65933c80afd004472548ae6376f29057e80b24faf52d412b2a2f3fac9efa7a26): exact source formulation; all three node-count conventions; positive DPRM circuit and fixed parameters; regular semantic mode selection; no unintended shorter valid parse; multiplication alignment and constant terms; ordinary grammar meta-encoding; fixed nonregularity and recursive enumerability. The primary author and problem queries, recent and historical searches, own repository and raw WRS/AIRR indices found no matching result. This is a scoped source search, not a categorical priority guarantee.

The diagnostic constructs actual expanded parse trees and checks 1,296 positive integer tuples for each of three node-count conventions (3,888 total). It is supplemental to the symbolic all-integer proof. PDF compiled twice without warnings and all five pages were inspected.
