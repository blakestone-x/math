# Garbage concentration under Fermi competition

**Candidate correction with two independent internal mathematical audits; not external peer review or Lean formalization.**

Primary source: Hsin-Lun Li, [*Payoff Polarization and Garbage Concentration in a Stochastic Garbage Disposal Game*, arXiv:2610.27842v1](https://arxiv.org/abs/2610.27842v1), 20 October 2026.

The model assigns an independent Poisson clock to every edge, uses payoff-dependent Fermi win probabilities, and transfers a fixed fraction of a winner's garbage to the loser. The source Theorem 5 claims that for complete disposal all garbage eventually remains concentrated at one vertex at each time for every connected graph. This cannot hold: on a three-node path, both leaf loads can remain positive forever with strictly positive probability, because the center may win every contest. This also answers negatively the corresponding universal partial-disposal concentration question in Section 6.

The manuscript proves:
- an exact criterion for positive probability of permanently following a prescribed winner-to-loser orientation: its outdegree-minus-indegree score strictly decreases on each arc;
- existence of such an orientation on every finite graph, sink-limit classification and exponential draining of nonsinks;
- counterexamples for **every connected bipartite graph with at least three vertices** and every noncomplete connected complete multipartite graph, for all disposal efficiencies;
- almost-sure eventual strict payoff ranking, fixed contest orientation, and concentration at the unique lowest-payoff vertex on complete graphs.

No all-noncomplete-graph classification, all-graph almost-sure fixation or individual convergence, or reachable-sink positivity for complete disposal is claimed. The source's two-agent result is credited.

[Manuscript PDF](manuscript.pdf) and [LaTeX source](manuscript.tex). The explicit convergent product in the proof certifies positive probability for every strictly positive reward and Fermi parameter; simulations are not needed. Prior-art checks are provisional; this is an internally audited AI-assisted research manuscript.


**Further theorem:** [All-graph ballistic payoff velocity and finite rational zonotope candidates](BallisticVelocityAllGraphs/README.md). Supersedes source dispersion lower bound independently; separate from garbage concentration and fixation claims.


[Lean 4 finite orientation and rational component-average core](lean/README.md) independently checked; stochastic arguments remain prose.


**Full all-graph continuation:** [Almost-sure orientation fixation, exact velocity support, garbage convergence and fixed heterogeneous rates](AllGraphsAllFixedRatesFixation/README.md) excludes tied velocity edges and resolves the general individual-convergence question. Concentration characterized by strict orientation sinks; complete graphs exactly those with concentration for all positive fixed rates and positive initial loads.


[Exact ancestral relaxation exponents](ExactAncestralRelaxationRates/README.md) characterizes the pathwise coordinate, sink and vector decay for every partially disposing fixed-rate network after fixation. No mean rates asserted.


[Joint logarithmic nonsink fluctuations](LogLoadBrownianFluctuations/README.md) gives the exact conditional Brownian directed last-passage limit, with common drivers across active nonsinks. Classical queueing and DAG transfer antecedents credited.
