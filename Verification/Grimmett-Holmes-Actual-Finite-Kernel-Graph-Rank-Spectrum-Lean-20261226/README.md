# Machine-checked finite coalescence rank spectrum and kernel closure

Actual finite consistent map laws, maximal feasible support witnesses by averaging, idempotent kernel graph closure, exact rank spectrum and clique/chromatic equality, short pair-compression word ≤(n−r)n². Actual fresh pinned Lean, 86 standard axiom reports; i.i.d. asymptotic link and numerical LP/NP implementation remain prose.

- [Proof](GHCoalescence.lean)
- [Standalone importer](Check.lean)
- [Build script](build.sh)
- [Fresh build receipt](build-receipt.txt)
- [Independent importer](independent-importer.md)
- [Independent source-scope audit](scope-audit.md)
- [Full audited prose proof](../../Probability/Grimmett-Holmes-All-Coalescence-Numbers-Kernel-Graph-LP-Complexity-20261226/README.md)
- [Primary source](https://arxiv.org/abs/2510.13572)

To reproduce, set GH_COALESCENCE_DEPS to exact built pinned dependencies listed by build.sh and LEAN_BIN to the matching Lean 4.30.0-rc1 executable. Run bash build.sh. The script checks all git pins and compiles from fresh temporary objects. Only standard axioms in the shown proof and importer reports; no local added axioms or placeholders. No clean public dependency bootstrap, unrestricted formal theorem, external expert review or established priority claim.
