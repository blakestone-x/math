# Fathom proof batch 1124: eventual total nonnegativity of assembly rows

For [nested-cycle partitions](../A392471-A308338/assembly-polya-frequency-1124/theorem.md), for every fixed order R, all Toeplitz minors of size at most R are nonnegative once the row is sufficiently large. This applies both to the standard rows of OEIS A392471 and to the rows counting ordered components. In particular the standard rows are eventually strictly log-concave even after multiplying the k-th entry by k!. The proof establishes the fixed-order property for a general class of assembly weights and handles both fixed and growing distances from the ends of each row.

The [companion calculation](../A392471-A308338/assembly-polya-frequency-1124/asymptotics.md) advances batch 1025 from a leading mean to a full marked coefficient equivalent. It gives explicit logarithmic and constant corrections to the mean and variance, and places the mode within 1/2+o(1) of the mean minus 1/4. It credits prior expansive-SET distribution theory and does not claim that Riedel conjectured the Toeplitz result.

The [audit](../A392471-A308338/assembly-polya-frequency-1124/audit.md) and two exact replays are included. The fixed-order quantifier is essential: neither row polynomial has only real roots at any n ≥ 3, by an exact last-three-coefficient Newton obstruction. No threshold simultaneous in R is claimed.
