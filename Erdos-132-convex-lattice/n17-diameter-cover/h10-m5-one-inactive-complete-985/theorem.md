# Ten hull vertices, five diameters: the one-inactive sector is impossible

**Theorem.** In the 17-point Erdős–Pach #132 reduction, no configuration with ten strict hull vertices and five diameters has exactly one diameter-inactive hull vertex. The all-active perfect-matching case is not excluded here.

With nine active diameter endpoints and five edges, the diameter forest has four nontrivial components. That is the entire exactly-one-inactive scope. Apply the [ten-hull geometric marking and rank rules](https://github.com/blakestone-x/math/blob/5425fcba5fb57d8e3f2cba9fb30ab62b9b562872/Erdos-132-convex-lattice/n17-diameter-cover/h10-upper-diameters-972/theorem.md), including at least four hull second-distance pairs from the two-spoke capacity of the seven nonextremes. No eight-diameter-only marking cap is applied.

Independent Python and JavaScript counts match on five dihedral diameter types and 3,774 admissible marked hull inputs. The two disjoint rank shards reach 3,287 terminal inputs, of which 3,183 close directly in 22,400,214 visits. The other 104 complete all top-gap chambers in exact retries (3,993,228 visits, maximum 27,036). They produce only two occurrences of one full hull word. Its doubled planar Gram mixed cubic minors have coefficient rank 120 modulo 1009, and thus full rational rank, contradicting a positive squared distance. No search budget or unresolved label is treated as an exclusion.

Run python3 verify.py, optionally --accelerated, to regenerate the independent denominator and replay the raw ledgers, exact retries and sole Gram certificate.
