# Reproduction

The four endpoint-deletion rules are from Strinyi and Andai, arXiv:2612.48703v1, Section 5.1 following Definition 9. Conjecture 1 makes both complement-invariance assertions. The recursive class is the disjoint-union/complete-join closure discussed in the source immediately after the conjecture.

Run `python3 check_counterexample.py`. The two exact methods use recursive ordered-list tests and bottom-up bitmask interval DP, respectively. Each method checks all 40,320 orderings of each graph and produces 464 successes for H and zero for G. The stored stdout is `check_output.txt`. Complementarity and the explicit spanning paths are tested. The paper justifies the completeness of enumeration and proves the hereditary extension. The manuscript was compiled twice by pdfLaTeX, all four pages rendered and visually inspected.
