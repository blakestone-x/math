# Formal scope

[Sharp.lean](Sharp.lean) contains 17 component theorems checked in Lean 4.19.0 at commit `6caaee842e94` with mathlib4 release v4.19.0 at `c44e0c8ee63ca166450922a373c7409c5d26b00b`. [Replay output](replay.txt) records the axioms reported by Lean. Only `propext`, `Classical.choice` and `Quot.sound` occur.

| Results | Scope |
|---|---|
| `endpoint_cap`, `large_degree`, `through_flux`, `terminal_cutoff` | Real degree inequalities and an integer cutoff. The last lemma scales the coarse terminal bound by 720. A value below $5/6+1/1000$ requires the integer lower bound to be less than 601. |
| `two_orientations`, `tau_identity`, `bridgeless` | Algebra of the two orientations, the polarized Dirichlet identity and its consequence under the given tau bound. The graph and energy hypotheses are inputs. |
| `run`, `slope` | Combination of two run estimates with $z=s^2/N$ and $r=s/N$, and the polynomial inequality $27a^2\le(2+a^2)^3$ behind the derivative bound. |
| `branch`, `children` | The single-child inequality and its sum for a list of arbitrary length, with the exponential chord inequality supplied as a hypothesis. |
| `optimizer`, `coefficient` | Exact quadratic excess for $2L/3+n/L$ and the squared leading constant, using $t^2=3n/2$. |
| `triangle_min`, `triangle_lower`, `tree_collect`, `regroup` | Square completion for a triangle target, collection of the tree terms from the star sum, and the rational cost saving in the 32-slot comparison. |

The stochastic reduction, graph decompositions, polynomial and terminal computations, metric graph inputs, analytic estimates, tree counting argument and the full asymptotic theorem remain outside this formalization. The [previous project's Lean files](../../lean/README.md) cover other parts of the earlier argument.

## Replay

Use a mathlib4 checkout at the pinned commit with dependencies and imported modules built. With Lean and Lake on the path, run from this directory

```bash
MATHLIB_DIR=/path/to/mathlib4 ./replay.sh
```

The script checks the pin and exits on compilation errors, warnings or proof placeholders.
