# Weighted geometric point landmarks from spanning path covers

For a finite connected graph with positive real edge lengths and any spanning collection of disjoint paths, the original vertices can be distinguished by distances to at most **rank(B_X)+1 ≤ k+c** geometric point landmarks. Here B_X is the incidence matrix of omitted edges, k is the number of paths (including isolated vertices), and c is the cycle rank.

The proof uses the root-farthest construction of [Chen–Ma, Theorem 3.1 and Lemma 2.4](https://arxiv.org/abs/2612.46608v1), followed by common sufficiently small displacements of selected landmarks inside edges. Positive integer edge lengths admit a quarter-unit displacement. Any finite enlargement of the target set by points lying on forest edges has the same bound, by subdivision. Unit stars show sharpness.

The original unweighted vertex-landmark conjecture is already proved by Chen–Ma; this work is a distinct weighted geometric extension with arbitrary path covers. We claim neither an arbitrary weighted vertex-only result nor a single resolving set for all points of a metric graph.

Two independent analytic reviews passed, with three separate exact diagnostics (see VERIFICATION.md). Run the included Python and JavaScript checkers with Python 3 and Node.js, respectively. The manuscript is standalone LaTeX.
