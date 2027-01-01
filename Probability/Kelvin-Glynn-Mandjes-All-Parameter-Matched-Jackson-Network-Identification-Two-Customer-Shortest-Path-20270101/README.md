# Rank-free identification of finite FIFO Jackson networks from two matched customers

This proves full identification for every stable finite open FIFO Jackson network in which **every labeled station has positive external Poisson input**. It includes all self-transition probabilities, assuming a self-return joins the tail. Only customer-matched arrival and permanent departure times and entry labels are needed. The law of the first two customers with the third-arrival censoring event is enough; no active arrival selection, exit labels, internal queue readings, rank or genericity assumption is required.

Glynn–Mandjes (arXiv:2612.50664v1) use isolated-customer rank and establish generic identification without self-transitions. Their rank condition is not needed here: an exact two-customer response matrix has triangular leading coefficients by shortest exit distance, yielding the single-customer generator at all admissible values. One higher-order diagonal response identifies the physical self-return service rate. The prior same-source universal isolated rank theorem is explicitly credited and is not duplicated.

No claim is made for zero-input hidden stations, unmatched records, non-FIFO disciplines, numerical conditioning, or finite-sample rates. This is a mathematical law-identification theorem. Classical queue-inference and paired-observation methods are prior; no absolute priority assertion.

Files: manuscript; verification; exact service-event enumeration checker and output (supplementary). The accepted analytical proof uses finite-state uniformization and shortest paths, not numerical simulation.

