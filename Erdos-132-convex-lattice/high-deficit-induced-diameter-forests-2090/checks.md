# Supplementary checks of the finite incidences

Run

~~~sh
python3 -IB verify.py | cmp - replay.txt
~~~

The code requires only Python 3.10+ and its standard library. The proofs of [the theorem](theorem.md), [anchors](anchors.md) and [folded ends](folded.md) are analytic. The diagnostics are not a finite reduction and do not assume the abstract diagrams have geometric realizations.

For each component use a word of single steps between the two simultaneous steps bounding it. The first endpoint pair and the word recover every incidence and every full and stripped row. The script tests all binary words of lengths from zero through 13 for a single component, through 6 and 5 respectively for two components, and through 4, 3 and 2 respectively for three. These are labelled diagrams; no isometry identification is intended.

For each diagram form the conflict graph of its diameter edges directly by endpoint equality or adjacency. An include/exclude recursion independently maximizes cardinality of a conflict-free subset. The tests check the endpoint conflict-clique argument and the stripped-length bounds. In the diagrams with induced matching number at least four, the script fixes the necessary one- and two-sided choices and solves the residual conflict problem. It checks the loads of all diameters and the fan, one- and two-step inequalities against an actual maximum subset; then it checks both terminal orientations with the corresponding prescribed facing edges in the subset. In particular the $TR$ load uses the maximum choice containing the terminal edge $PU$. The two orientation counts in the connected case are output separately.
