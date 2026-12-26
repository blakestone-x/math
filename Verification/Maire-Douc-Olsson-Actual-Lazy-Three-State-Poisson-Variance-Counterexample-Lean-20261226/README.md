# Actual strictly lazy three-state cyclic Poisson variance counterexample

**Status:** Machine-checked exactly as stated in the Lean source. The author direct build, a fresh root proof module and standalone importer, and an independent standalone import all returned exit 0; the 32 printed axiom reports contain only propext, Classical.choice and Quot.sound. No sorry, admit or custom axioms.

The theorem `MDO.exact_strictly_lazy_rational_counterexample` checks the literal finite rational transition schedules on three states and three phases, common stationary uniform law, centered observable, strict positivity, laziness, reversibility, an actual phasewise Peskun improvement, exact forward/backward Poisson equations and uniqueness of centered solutions. The computed exact Poisson variance-form difference is positive. The relation of that expression to the stochastic asymptotic variance and the extension to every period are in the independently audited [mathematical manuscript](../../Probability/Maire-Douc-Olsson-Cyclic-Peskun-Ordering-Remark5-Lazy-Counterexamples-20261226/README.md), not this Lean theorem. Andrieu's prior resolvent derivative is credited there.

[Actual theorem](MDO.lean) · [Fresh build log](root-build.txt) · [Independent object importer](independent-import-audit.md) · [Build script](build.sh)

For reproducibility prepare the official Lean 4.30.0-rc1 and pinned Mathlib cache, set MDO_DEPS to that exact package directory and LEAN_BIN to the matching Lean executable, then run bash build.sh. This creates fresh objects and imports the named declaration list from Check.lean. No external priority or peer-review claim.
