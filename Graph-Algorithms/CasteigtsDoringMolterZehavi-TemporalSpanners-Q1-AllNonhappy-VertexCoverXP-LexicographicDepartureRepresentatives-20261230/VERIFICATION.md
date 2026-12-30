# Verification

Two mathematical reviewers independently reconstructed the lexicographic departure emulation, equal-time representative target case, in/out skeleton bounds, representative first-edge check, exact local objective separation and both optimization directions. The faster nonstrict/proper case has a separate anchor reroot argument.

Run `python verify.py` for deterministic finite diagnostics. The first diagnostic checks actual temporal reachability and representative certificates on generated strict and nonstrict graphs with repeated labels, simultaneous labels, strict lexicographic differences and exactly tied departure vectors. The second diagnostic independently checks faster rooted tree certificates on nonstrict and proper strict graphs. The included log records all exact outcomes. These finite tests do not substitute for the proof.

The four-page PDF was compiled twice without warnings and visually inspected.

## Source and priority

A. Casteigts, M. Döring, H. Molter, M. Zehavi, *Minimum Temporal Spanners in Happy Graphs*, [arXiv:2604.24227v2](https://arxiv.org/html/2604.24227v2), September 25, 2026, §5 Question 1. The current source's Theorem 9, Lemma 10 and Algorithm 1 already prove happy-graph XP using tree skeletons and local leaf choices, and the source already establishes W[1]-hardness of this parameter. Those ingredients are credited, not claimed as new. The new result handles arbitrary non-happy temporal graphs, in particular strict nonproper simultaneous-label ties. No FPT claim or feedback-vertex-number classification is made.

Current own-repository, live WRS catalog (14,045 records) and source/topic checks did not find the general non-happy result; targeted direct source and literature checks are provisionally clear.
