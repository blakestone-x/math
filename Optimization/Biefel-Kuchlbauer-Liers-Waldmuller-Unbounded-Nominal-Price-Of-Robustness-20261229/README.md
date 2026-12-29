# Unbounded nominal price of robustness for path and general-subpath flows

Answers the literal static open question in Biefel–Kuchlbauer–Liers–Waldmüller §3.6: for every fixed Γ≥2, even simple directed acyclic networks with positive integer capacities exhibit arbitrarily large nominal price of robustness in both PM and GM. The explicit N-stage network has ordinary maximum flow N+Γ, robust optimum one, and largest nominal value among robust-optimal solutions Γ+1, hence exact ratio (N+Γ)/(Γ+1). The known Γ=1 equality is credited. No new claim about the different prior-derived general-vs-path robust value conjecture.

[PDF](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](VERIFICATION.md)

**Status:** dual independent internal hard audits; provisional priority, not externally reviewed.

**Companion:** [Exact unbounded separation of path and general-subpath PoR on the same instances, and dynamic transfer](Strict-Model-Separation-And-Dynamic-Transfer/README.md). Answers the source's second static comparison question for every Γ≥2; both fixed-horizon transfers use the credited source mechanism.

**Lean:** [Actual unbounded-price DAG family](Lean/README.md), 66 independently compiled declarations covering concrete finite capacity, path/subpath loads, robust optima and unbounded ratio. The separate strict-separation and dynamic-transfer results remain prose.

**Complexity companions:** [Integral arc model](Integral-Arc-Model-Complexity/README.md) strongly NP-complete on unit DAG multigraphs for every fixed Γ≥1 (simple graph zero) and [integral general subpath model](Integral-General-Model-Capacity-Two-Complexity/README.md) strongly NP-complete on simple DAGs with capacity≤2 for every fixed Γ≥1. These resolve the source's integral model complexity questions; model scopes differ.
