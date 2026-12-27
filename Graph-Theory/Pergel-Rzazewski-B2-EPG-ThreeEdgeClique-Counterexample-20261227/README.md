# Two-bend EPG clique requires four grid edges to cover

Two independent mathematical/source audits passed; coordinating reviewer also independently enumerated all edge midpoints and ran the exact Python checker successfully. The 11 paths form a clique in a 6×6 grid, every 3-edge set fails to cover all paths, and an explicit 4-edge cover succeeds. This answers the explicit three-edge subquestion of Problem 2 (2017) negatively for a fixed EPG representation. The general prior-derived upper bound gives 4≤c(2)≤7; exact c(2), minimum witness size and abstract re-representation question remain open/not asserted.

[Proof and 11-path certificate](paper.md) · [Python exact checker](checker.py) (`python checker.py`) · [Audit A](audit-a.md) · [Audit B](audit-b.md)
