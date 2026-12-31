# Sharp fixed-parameter approximation threshold for connected k-center by vertex cover

Connected k-center in the separate-metric model admits a deterministic factor-two approximation in time 2^{O(w log(w+2))} poly(input), where w is vertex cover size. Exact feasibility parameterized by w+k is W[2]-complete, and a factor strictly below two would imply FPT=W[2]. The proof uses disjoint tree-witness matching and a Set Cover gap construction. Eube–Röglin's treewidth approximation is explicitly credited; no general-treewidth factor-two upper bound is claimed.

[Paper (PDF)](paper.pdf) · [Manuscript](paper.md) · [Finite diagnostic](checker.py). Reproduce with python3 checker.py.
