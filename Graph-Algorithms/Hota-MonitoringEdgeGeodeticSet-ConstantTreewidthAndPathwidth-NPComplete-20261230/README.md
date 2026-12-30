# Monitoring Edge-Geodetic Set is NP-complete at constant treewidth and pathwidth

We prove NP-completeness on connected, simple, unweighted graphs with treewidth at most 21 and pathwidth at most 30, even with those decompositions supplied. The same holds for Budgeted Monitoring Edge-Geodetic Set with unit costs and profits, by asking to monitor every edge. Thus the constant-width hardness alternative in §7 of Ashlesha Hota, arXiv:2612.31946v1, holds for both problems.

The reduction uses discrete rectangle hitting, a five-hub shortest-path visibility construction, and a private slot-lock mechanism. Hota's own visibility-to-monitoring reduction (Lemma 2) then transfers the hardness and the width bounds. No optimal width threshold is asserted.

- [Paper (PDF)](manuscript.pdf)
- [LaTeX source](manuscript.tex)
- [Reproducibility and verification](VERIFICATION.md)
- [Exact finite diagnostic](verify.js)
