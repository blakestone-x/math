# Wild-matching Ramsey stability for triangle-core graphs

**Status:** independently internally audited; external priority provisional. Resolves the recent Conjecture 2.2 for every connected graph whose 2-core is a triangle, including arbitrary attached trees, via explicit polynomial-factor comparison. Nonbipartite matching-immune cores more generally admit a conditional all-k result and unconditional density-one stability. The general conjecture remains open, including arbitrary higher clique cores at every k. Classical Ramsey recurrences, binary coloring, source polynomial-growth theorem and matching immunity credited. [Proof](Proof.md) · [audit A](Audit-A.md) · [audit B](Audit-B.md).

## All short odd-cycle classes and nonbipartite growth

[Proof](Odd-Cycle-Classes.md) · [audit A](Odd-Cycle-Audit-A.md) · [audit B](Odd-Cycle-Audit-B.md). Exact logarithmic wild Ramsey stability for the class O_p={C3,C5,…,C_{2p+1}}, and inherited Steiner v2 iterated-log superexponential lower bound for every fixed nonbipartite graph. Classical Steiner/OpenAI lower bounds explicitly prior; transfer via twin matching contraction to odd closed walks. Individual longer odd-cycle all-k stability remains open.

## Lean-checked actual finite core

[Actual two-copy and odd-cycle transfer](Formal-Two-Copy/README.md) proves the model-specific finite graph construction, exact wildcard matching, odd walk contraction, and odd simple cycle extraction. Fresh root replay passed all 36 declarations; the asymptotic Ramsey theorem remains analytical.
