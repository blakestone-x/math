# Technical audit and literature record

The complete 23,957-byte frozen proof was independently reconstructed by the research coordinator, geometry, discovery/adversarial, and literature-review lanes. Audits covered:
- Exact annealed count-weighted finite-record law, including ratio-of-expectations conditioning rather than random-normalization bias.
- Uniform first-K Perron product attraction on the nonnegative simplex, for every sequence p_k tending to p*.
- Six-type primitivity and the exact spine change of density, positive two-step interior move, and quantitative ancestor-boundary escape.
- Projective construction of a locally finite rooted graph, local marked metric coupling, reverse spine recurrence, uniqueness of the infinite component and exact cluster marks.
- Fixed-supercritical nested conditioning with positive limiting event, exterior flags and membership limits, then p decreasing to p* via the uniform finite-record comparison.

The eight-page manuscript compiles with two clean pdflatex passes; all pages were visually inspected. No Lean formalization is claimed.

## Primary literature checked

- Alves–Baldasso–Moreira–Teixeira, arXiv:2606.11503v1, actual Section 12 Open Problem 1a–b; Sections 5–6 (Lemma 5.4 and Propositions 5.7–5.8, Theorems 6.1–6.2), Section 7 (Theorems 7.1–7.2, Lemma 7.3 and Remark 17). Source endpoint convention, branching process, critical growth and unconditioned local graph limit explicitly retained.
- Hambly–Kumagai, CMP 295 (2010), 29–69 DOI10.1007/s00220-009-0981-3. Actual author paper introduction states the fixed-terminal diamond model already has a critical infinite component, hence does not need an IIC in their setting. Final discussion explicitly mentions random blow-ups with no infinite-degree vertices as a future setting that may require an IIC.
- Kesten, *The incipient infinite cluster in two-dimensional percolation*, PTRF 73 (1986), 369–394 DOI10.1007/BF00776239. Classical critical-boundary and supercritical equivalence is credited.
- Kurtz–Lyons–Pemantle–Peres, *A conceptual proof of the Kesten–Stigum theorem for multi-type branching processes*, 1997 pp.181–185 (author PDF). Classical multitype Perron spine antecedent credited.
- Neroli arXiv:2610.10469v1 actual full text concerns fixed critical exponents rather than the annealed locally finite marked IIC; no incipient/Benjamini/local-weak IIC theorem found.

Direct current and historical searches including rolling 90 days, own repo exact IIC terms and source ID, Kelvin index, and WRS/AIRR raw title indices were screened December 31; no matching theorem found. The claim is the equivalent locally finite annealed constructions on this exact hierarchical model, not a first generic IIC or spine theorem. No quenched limit, metric-radius conditioning equivalence, or equality to the unconditioned random underlying graph law is asserted.
