# Partial search orders for breadth-first and depth-first search

For both ordinary BFS and DFS, the Partial Search Order Problem admits deterministic J(P)n^{O(1)}-time algorithms, where J(P) is the number of order ideals of the given partial order P. Thus both problems are XP by poset width and have O*(2^n)-time algorithms, including extracting a compatible ordering.

This answers the two algorithmic questions in Scheffler (EJC 32(4), 2025, #P4.5), §4.2 and §7, for ordinary BFS and DFS. The source's prior algorithms handle forgetful searches; the present algorithms use union-closed reachable layer prefixes for BFS and an ideal-interval component recurrence for DFS. No claim for lexicographic variants or FPT is made.

- [Paper (PDF)](manuscript.pdf)
- [LaTeX source](manuscript.tex)
- [Verification](VERIFICATION.md)
- [Exact diagnostic](verify.py)


## Graph search-tree recognition companion

[All six BFS/DFS variants in XP by the number of leaves](TREE-RECOGNITION.md), answering the corresponding parameter question of Krowiorz–Scheffler. [Reproducible diagnostic](verify-trees.py) checks 40,533 rooted small cases.
