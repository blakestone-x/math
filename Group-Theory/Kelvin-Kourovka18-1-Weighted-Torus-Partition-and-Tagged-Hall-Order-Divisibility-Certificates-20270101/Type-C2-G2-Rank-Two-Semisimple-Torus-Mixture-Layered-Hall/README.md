# Order-divisibility matchings in the symplectic and exceptional rank-two groups

**Result.** For each prime power q, the finite groups Sp4(q), PSp4(q), and G2(q) admit a bijection to the cyclic group of the same order such that the order of each group element divides its matched cyclic order. The proof covers q=2 and all defining characteristics, without assuming simplicity.

**Method.** Exact semisimple-part torus mixtures dominate cyclic prime-to-p order laws. A general high-unipotent-layer criterion uses the defining-prime parts of noncentral semisimple centralizers; the remaining Hall downsets are handled by explicit cyclic quotient projections and root-geometric regularity. The exceptional order-three reserve in type G2 is treated separately. The proof for the full symplectic group follows by elementary central lifting.

**What is new here.** This is an independent family-specific structural argument for a general assertion previously claimed by Amiri (Kourovka Notebook 18.1, journal article DOI 10.1016/j.jpaa.2024.107632). It does not claim historical priority for the assertion, resolution of a currently open general conjecture, a defect in the published journal proof, or a proof for arbitrary finite groups. Classical maximal-torus and centralizer results are explicitly credited; earlier Kelvin rank-one and A2 structural proofs are predecessors.

**Files.** `paper.tex` contains complete analytic arguments; `check_c2.js` verifies exact small-field PSp4 order histograms and maximum Hall violation; `check_g2.js` verifies finite torus root-lattice and arithmetic fixtures. Run each with Node.js. These diagnostics are not formal proofs or substitutes for the analytic arguments. The G2 checker does not enumerate full groups.

**Status.** Internal proof audits and computational diagnostics are recorded in VERIFICATION.md. External peer review and formal proof-assistant verification are not established. No additional claims about higher-rank groups or the general Amiri argument are made.
