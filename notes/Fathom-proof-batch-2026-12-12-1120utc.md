# Fathom proof batch 1120: growing columns for a Dyck-pattern triangle

[A243366](https://oeis.org/A243366) counts Dyck paths by the number \(k\) of occurrences of UDUUDU, including overlaps. [Minimumnz's written proof](https://github.com/lefttosolve2/open-math-agents/pull/121774) gives the known result for every fixed \(k\).

[The extension](../A243366/growing-occurrences-1120/theorem.md) gives a correction for each fixed column, an explicit uniform crossover at \(k\) of order \(\sqrt n\), and a saddle formula through a small positive linear range \(k\le\epsilon n\). In the crossover, the fixed-column prediction is multiplied by \(\exp(1.91264376535\ldots\,k^2/n)\). The exact constant behind that decimal is specified by derivatives of the critical radius.

The accompanying direct automaton, rational root-isolation, and literal Dyck-word checks also verify the exact avoidance constant proposed in [A243412](https://oeis.org/A243412). This is a classical proof of the extension, not a Lean formalization or a submission to Left to Solve.
