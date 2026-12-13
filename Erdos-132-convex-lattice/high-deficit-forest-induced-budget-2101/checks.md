# Reproduction of the allowances

The proof is analytic. With Python 3.10 or later and no external packages, run

~~~sh
python3 -IB verify.py | cmp - replay.txt
~~~

For every stripped path of 1 to 12 edges this diagnostic puts zero or one additional leaf at each pivot, and for 1 to 7 edges it also allows two. It recovers the actual turn diagonals from the expanded consecutive edge list, computes the induced matching number by direct independent-set recursion on the edge conflict graph, and enumerates every nonadjacent pivot selection avoiding degree three and higher. It checks the allowance in (3), the pendant-bracket bound, the positive-component cost (7), and the rigidity $R_j=a_j=4\rho_j$ used in the extreme profile. The one- and two-edge special allowances do not require the full graph to have a single component.

The last checks allow at most one selected endpoint per facing edge and enumerate the admissible ordinary contact and junction masks using the geometric exclusions. They include both ways of blocking the same leg at a vacant jump. The two cutoff rows reproduce the integer substitutions from [the consequences](consequences.md). This is a finite check on the accounting, not an enumeration of geometric realizations or a proof by reduction to the tested paths.
