# Technical verification and scope

- The frozen 8,473-byte general-split proof was independently reconstructed by the mathematical lead and two cold reviewers (all HARD).
- Direct primary-source inspection: Gallone et al., arXiv:2511.07664, supplementary (S.1)–(S.5); Kabluchko, arXiv:1010.1902 Theorem 1.1; Chernozhukov–Chetverikov–Kato, arXiv:1412.3661 Proposition 2.1; Li–Shao, PTRF122 (2002) Theorem 2.1, equation (2.3).
- The December 25 repository manuscript at commit 65ff304d8e2de69bd2d24a4b292dfd714a41285f already establishes the uniform-phase joint Gumbel law and all leading positive and reciprocal moments. The actual manuscript was inspected and is explicitly cited. Its uniform-phase scope does not include the nonidentical phase split laws and arbitrary cross-spectrum treated here.
- Targeted current/historical, repository, Kelvin, WRS and AIRR checks found no exact match for this broader theorem with cross-correlation uniformly separated from one.
- The theorem does not cover the near-perfect-correlation regime, convergence of centered Gumbel moments, or discrete FPUT approximation errors. The actual source's positive-maxima convention and opposite-sign characteristic convention are both included.
- LaTeX compiled twice without warnings or overfull boxes; all five PDF pages were rendered and visually checked.
