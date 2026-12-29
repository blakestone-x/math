# Lean verification: cooperative-coloring gadget core

Verified eight declarations with pinned Lean 4.30.0-rc1 and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. The proof module and fresh importer compiled, with 16 standard-or-fewer axiom reports; wire matching is axiom-free. No admissions or extra axioms.

The formalized statements cover a minimum bad legally edge-deletable family, exact forced terminal, disjoint gadget list-extension equivalence, Boolean implication wire, matching endpoint separation, opposite orientation, exact clause selector and all-equal truth around an alternating finite cycle. These are actual combinatorial gadget identities.

Degree and graph-class preservation, the 3-partite SAT reduction, dummy insertion, all padding constructions and the final complexity inference remain independently audited prose.

Run `LEAN_BIN=/path/to/lean LEAN_DEPS=/path/to/pinned/packages bash build.sh` with compiled Mathlib and package libraries at the checked dependency commits.
