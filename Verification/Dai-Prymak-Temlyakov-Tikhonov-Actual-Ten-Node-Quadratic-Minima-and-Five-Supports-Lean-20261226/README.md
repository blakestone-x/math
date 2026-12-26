# Exact finite ten-node L² quadrature obstruction in Lean

This formalization proves the explicit dimension-three example in the Dai–Prymak–Temlyakov–Tikhonov research packet. The all-dimension generic separation and smooth embedding remain prose-audited, not claimed formalized.

- [Original mathematical proof and source context](../../Analysis/Dai-Prymak-Temlyakov-Tikhonov-Exact-L2-Quadrature-Signed-Positive-Sharp-Separation-20261226/README.md)
- [DaiNodeCert](DaiNodeCert.lean): exact 252 five-node positive-infeasibility and 120 three-node signed-infeasibility dual certificates.
- [DaiActual](DaiActual.lean): actual real quadratic identities, strict full-support normalized ten-point probability, minimum signed nodes 4, minimum positive nodes 6, arbitrary repeated list lower bounds.
- [DaiFiveSupports](DaiFiveSupports.lean): exactly nine consistent five-node supports, every such exact rule has negative weight.
- [DaiFiveRank](DaiFiveRank.lean): each five-column set independent, exact real solution unique.
- [Pinned full build](build-rank.sh): Lean 4.30.0-rc1, explicitly pinned Mathlib dependencies, fresh object directory, all four modules and standalone [importer](CheckRank.lean). Set DAI_RANK_DEPS to the pinned built packages directory and LEAN_BIN to the pinned Lean compiler.
- [Exact SHA-256](SHA256SUMS).
- Actual independent root replay: [certificate](root-cert-build.txt), [actual](root-actual.txt) and [importer](root-importer.txt), [five support](root-five.txt) and [importer](root-five-importer.txt), [rank](root-rank.txt) and [final importer](root-rank-importer.txt). Source builds and separate importers exited 0, final importer checks 28 declarations, all standard Lean axioms only.

Internal machine verification is not external peer review or mathematical priority. The source proposition and finite example were matched; general all-n proof remains separate.
