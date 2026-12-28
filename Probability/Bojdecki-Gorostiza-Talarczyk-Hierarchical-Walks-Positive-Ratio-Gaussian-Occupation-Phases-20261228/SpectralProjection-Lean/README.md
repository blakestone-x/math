# Actual hierarchical ball/sphere averaging and infinite-rate generator eigenvalues

Formal companion to BGT arXiv:1201.5084 general positive-ratio §4.4 and equilibrium §4.3 proofs. Source analytic §2 spectral facts are classical Dawson–Gorostiza–Wakolbinger prior. The module checks their actual averaging and generator algebra, not a novelty claim for classical spectral theory, nor a formal proof of the new stochastic occupation limits.

## Actual configuration carrier and averaging operators

An ambient configuration is a function ℕ→Fin M (alphabet labels of cyclic group order M). For a fixed baseline alphabet element (zero), finite deviations form the actual hierarchical group carrier after identifying the alphabet with the cyclic group; `finiteDev_update` proves changing one coordinate preserves that carrier. The theorems `A_finiteDev_congr`, `E_finiteDev_congr`, `S_finiteDev_congr` prove these operators on finite-deviation starting configurations depend only on field values on the finite-deviation carrier. This avoids any dependence on values assigned to extraneous infinite-support ambient configurations.

A_i f(x) is the average of f after updating coordinate i to each of the M labels. E_0 is identity and E_(j+1)=A_j E_j; sequential averaging over lower j coordinates is exactly the ball-radius-j averaging. The module proves A is linear for differences, idempotent, any two A_i commute, and E_i E_j=E_max(i,j). Defining D_j=E_j−E_(j+1) gives actual idempotent D_j and D_iD_j=0 for different indices.

Define S_j f(x) by averaging E_j f after updating coordinate j to any label other than x_j (uniform on M−1 choices). With zero-based coordinate j, this is the sphere of distance j+1. `sphere_identity` proves S_j=(M E_(j+1)−E_j)/(M−1), for M>1. The three exact sphere eigenactions on D_j modes are S_i D_j=D_j for i<j, S_j D_j=−D_j/(M−1) and S_i D_j=0 for i>j, all on actual field functions, not abstract imported projection relations.

`E_delta` proves the actual point kernel E_j δ_z(x) is M^(−j) if x,z have identical coordinates i≥j, zero otherwise. Thus `D_delta_diagonal` gives the exact weight (1−1/M)M^(−j).

## Exact finite and infinite generator

For arbitrary real rate sequence r_i indexed by distance i+1, `gen_eigen` proves the actual finite sum negative generator Σ_{i<n}r_i(I−S_i) acts on D_j for j<n by scalar λ_j=M r_j/(M−1)+Σ_{j<i<n}r_i. The infinite negative generator is defined using the actual real infinite sum; `infinite_gen_eigen` proves summability on every D_j field mode and the exact eigenvalue M r_j/(M−1)+Σ_{i>j}r_i for every summable real rate sequence. Under the manuscript's one-based distance probabilities r_(j+1), this is precisely its λ_j=M r_(j+1)/(M−1)+Σ_{k≥j+2}r_k. No truncation proxy is used for the infinite eigenvalue.

Not formalized: ℓ² Hilbert strong operator resolution, semigroup spectral exponentiation, tail-ratio asymptotic kernel and critical slowly varying normalizers, the occupation covariance and remote-past moment estimates, equilibrium construction or Gaussian functional limit. These remain rigorously audited prose in the actual new-result manuscripts.

## Replay

Rename frozen files HierarchicalProjection.lean, Check.lean, build.sh in same directory. Run LEAN_BIN=/path/to/lean HIERARCHY_DEPS=/path/to/.lake/packages bash build.sh. Exact Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2 and eight other pinned dependencies verified by the wrapper; prebuilt cache required. Author fresh object and standalone importer EXIT0, 27 distinct declarations, 54 total axiom reports (26 standard full propext, Classical.choice, Quot.sound and 1 propext, Quot.sound), no warnings/errors/admissions/custom axioms. Local pinned build, not public CI/independent expert review.

Source SHA-256 739168894e3136a94653df870a0482e4cf21721892e73d5724d96b727e59a159 (11,758 bytes), importer c7a08dfec4e1324612138df51eb22a589c8985be5068042fa6155291e3728014 (2,520 bytes), script 3307e1d471c3733f32fad8c5a1086dd5ac4682ba881bf391f96b2841690c3f17 (1,655 bytes); author log SHA-256 54ab61e5b4f0d0894d9afa2bd48ba4afce706107b56f25e8d61a2731ef90eba0. Independent director exact-source module and importer both EXIT0, 27 axiom reports each (26 standard full, one propext/Quot.sound), no warnings/errors/admissions/custom axioms. Logs SHA256 116c987ec9c4252810da3d754b13628dc9058fbba8832f6e45e7d21116d6ef71 and a594cb0105aefe6c319b109d3c0a055ca5a72c76f30fb09f6016bfdbbf89756d.
