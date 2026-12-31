# Exact finite tripartite stabilizer entanglement distribution

[Manuscript PDF](paper.pdf) · [Proof source](paper.md) · [Exact replay](Diagnostics/finite-replay.py) · [Replay log](Diagnostics/finite-replay.log)

A closed finite counting formula gives the joint distribution of local pure factors, the three Bell-pair counts and GHZ factors for uniformly random tripartite qubit stabilizer states at every system size. The mathematical theorem counts Lagrangians over every finite symplectic field and includes prime-qudit stabilizer ensembles. It uses the local-radical flags, compatible pair anti-isometries and an exact count of transverse Lagrangian completions.

The formula directly recovers the fixed-offset boundary law over every finite field, independently of the random-graph approximation in the companion crossover paper. The proof includes a uniform moment tail estimate and exact finite probability normalization.

The classical tripartite normal form (Bravyi–Fattal–Gottesman, Looi–Griffiths), bipartite distribution (Dahlsten–Plenio), standard finite symplectic counts, and He’s [WRS-P006582-v1](https://worldresearchstate.com/research/papers/WRS-P006582/v/1/) fixed-offset graph GHZ marginal are credited. The exact finite tripartite census is distinct from that graph-asymptotic antecedent. The new scope is the complete finite tripartite signature census, not the classification itself or an extension to arbitrary composite stabilizer conventions.

Diagnostics sum all signature counts exactly for 500 field/partition combinations and enumerate individual small Lagrangians over q=2,3,5, comparing each normal-form signature count.
