# Lean formalization of the finite-grid combinatorial core

40 declarations across two modules. The first covers actual grid walks, cut crossing, exclusion of three edge-disjoint walks, one-cut bridges, cycle-cut incidence and leaf extremality. The second defines the quotient by internal-edge connected components and proves the actual ordinary-edge quotient is acyclic, with at most four degree-one vertices per connected component, constructing the requisite leaf-block witnesses. Overlap-to-theta extraction, cyclomatic count and the strip geometric optimization arguments remain prose.

Run `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh` with Lean 4.30.0-rc1 and Mathlib commit `a090f46da78e9af11fee348cd7ee47bf8dd219d2`.
