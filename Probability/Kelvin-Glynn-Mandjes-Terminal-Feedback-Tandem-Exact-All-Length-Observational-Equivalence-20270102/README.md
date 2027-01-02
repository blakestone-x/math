# Exact observational equivalence of exponential tandems with terminal feedback

**Source question answered:** Glynn–Mandjes, arXiv:2612.50664v1 §5.3.2, explicitly leave open whether fully matched end-to-end records distinguish the service-rate assignment in a two-station tandem with terminal feedback. They do not.

For any number m≥2 of stable FCFS exponential tandem stations with terminal iid Bernoulli feedback and Poisson external input only at the first station, matched and unmatched boundary records identify exactly the number of stations, external rate, exit probability, and unordered service-rate multiset. Every rate permutation preserves the complete matched boundary law.

The proof uses the classical Tsoucas–Walrand service-clock coupling, an exact deterministic interval-capacity identity valid for all input histories, and causal closure of the feedback loop preserving traversal order and external customer identities. Classical interchangeability and Weber's causal-feedback extensions are explicitly credited. Aggregate station-count/load identification and the two-station feedback probability reconstruction are already in the source; the arbitrary-length reconstruction and exact matched equivalence classification are the new scope.

For one station, unmatched records identify only the product qμ (effective exit rate), while matched records identify μ and q separately; the latter is already implied by the same-source internal rank-free result #1302 and is included with an alternative short formula, not as a new claim.

Primary source: https://arxiv.org/abs/2612.50664v1. No claim for arbitrary internal routing, non-FCFS service, finite buffers, active data collection, or finite-sample rates. Source-level answer and original scope distinguished from inherited machinery. External priority and acceptance provisional.

Files: paper.tex; verification; supplementary exact service-word checker and output.
