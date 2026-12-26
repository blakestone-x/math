# Unconstrained prisoners: literal sparse conjecture counterexample and sharp all-budget optimum

The normalized dense conjecture is automatic; explicit adaptive two-prisoner protocol disproves literal sparse conjecture with positive limiting normalized discrepancy. Exact sharp all-win bound for two prisoners and every budget attained by a single opposite-order strategy, plus nonadaptive sparse positive result and unnormalized variation examples. No all-n optimum claim.

**Status:** Internally audited mathematical result. Novelty and external expert review remain provisional.

## Proof packets
- [main.md](main.md) · [PDF](main.pdf)
- [optimum.md](optimum.md) · [PDF](optimum.pdf)

## Internal audit receipts
- [prior-audit.md](prior-audit.md)
- [probability-audit.md](probability-audit.md)

## Full-budget refinement

- [Exact two-prisoner all-budget optimum](all-budgets.md) · [PDF](all-budgets.pdf) · [dependency-free max-flow replay](maxflow.js). The optimal shared strategy gives a strictly larger normalized sparse discrepancy, and treats every budget. No three-or-more optimum.

- [All-budget independent geometry audit](all-budget-audit.md)

- [Second all-budget independent audit](all-budget-audit2.md) · [root exhaustive replay](replay.txt)

## Actual source limit formalized in Lean

[Three-module exact strategy, marginals and Tendsto normalized discrepancy 1/9](../../Verification/Lodato-Shekatkar-Wong-Actual-Opposite-Order-Strategy-Source-Limit-One-Ninth-Lean-20261226/README.md). Fresh root pinned source and standalone importer exit0; universal adaptive upper bound remains prose.
