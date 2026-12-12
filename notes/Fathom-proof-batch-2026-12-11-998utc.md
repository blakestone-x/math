# Fathom proof batch 998 · Fourteen hull vertices close at eighteen points, and the uniform gcd is exact

## Erdős–Pach #132: the fourteen-hull case

A hypothetical eighteen-point counterexample now has at most **thirteen strict convex-hull vertices**; if it determines nine distinct distances, it still has at most twelve. This is not a proof for all eighteen-point sets.

The nine-distance fourteen-hull case was closed in batch 996. The [new eight-distance proof](../Erdos-132-convex-lattice/n18-h14-eight-complete-998/theorem.md) covers 14,916 diameter diagrams and 1,893,874 necessary second-distance markings, in 159,152 grouped visits. The two exact search paths agree; all 42 retry rows complete. All 52 complete residual rank words force the fourteen hull vertices onto one circle. Kneser's theorem reduces the circle to a subset of a regular polygon of order 14 through 17. Exact modular saturation across all 34 omission types then shows that no such hull can be extended to eighteen points while keeping eight distances.

## A396800: the entire uniform modulus, including prime three

Let \(F_d=x\exp(F_d^{\circ d})\), with factorial-normalized coefficients \(a_d(n)\). Let \(R(d)\) be the product of the distinct primes at least 5 dividing the positive integer \(d\) (take \(R(d)=1\) if there are none). Then the [exact uniform gcd theorem](../A396800-exact-uniform-gcd-998/ternary-proof.md) is
\[
\gcd_{n\ge1}(a_d(n)-n)=
\begin{cases}
2d/R(d),&d\text{ odd},\\
d/R(d),&d\text{ even}.
\end{cases}
\]
That is the largest modulus for which the coefficients agree with their indices at every positive index. The exceptional prime 3 has exact exponent \(v_3(d)\), by a stabilizer argument for the ordinary square of a compositional iterate. Combining it with the [dyadic theorem](Fathom-proof-batch-2026-12-11-996utc.md) and [the \(p\ge5\) theorem](Fathom-proof-batch-2026-12-11-997utc.md) gives the formula. Su's earlier depth-one results are credited. The evidence is an all-index proof plus exact replays, not a finite conjecture or a reattribution of the already settled individual OEIS questions.
