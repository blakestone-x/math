# Local Lean verification of the actual finite electrical replacement kernel

`PlanarReplacement.rational_target` verifies actual finite two-terminal Dirichlet edge energy, simultaneous copied-edge floor bounds and exact rational parameter construction under explicit seed `UnitMin` and `EdgeFloor` premises. Planarity, Dirichlet minimum existence, Kirchhoff/effective-resistance equivalence and numeric icosahedron certificate remain prose.

Author elaboration and independent fresh local pinned module/importer both returned exit 0, 22 distinct standard-only axiom reports and no compiler warnings. No `sorry`, `admit` or native decision axioms. These checks do not formalize the entire parent result and are not public clean-checkout CI.

Reproduce with Lean 4.30.0-rc1 and the nine package pins in `build.sh`; set `PLANAR_REPLACEMENT_DEPS` and `LEAN_BIN` to the pinned cache and compiler, then `bash build.sh`. [Full axiom report](AXIOMS.txt).
