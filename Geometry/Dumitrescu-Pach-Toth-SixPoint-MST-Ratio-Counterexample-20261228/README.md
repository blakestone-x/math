# Six points do not suffice: exact counterexample to Dumitrescu–Pach–Tóth Conjecture 1

**Status:** internally independently audited exact finite counterexample, two independent mathematical/source checks and two separate exact integer checker strategies. Priority provisional, no external peer review. For points (1,0),(3,1),(5,4),(1,4),(0,2),(2,2), the maximum sum of bipartition MST lengths is strictly less than the original MST. This refutes the paper's n≥6 conjecture at n=6; the proved n≥12 theorem remains intact, n=7…11 unclassified here. Robust under small perturbations. No floating-point assumption.

[Proof and 31-partition table](Proof.md) · [Audit A](Audit-A.md) · [Audit B](Audit-B.md) · [Source](https://arxiv.org/abs/2312.09916)

Run `node check-kruskal.js` and `node check-independent-prufer.js`. The independent Prüfer-word replay exhausts 2,367 labeled trees across full and split sets; lower full 11491/1000, upper max 11449/1000. [Actual Lean finite counterexample package](Formal-SixPointMST/) independently replayed. It proves every nontrivial bipartition has ratio ≤11449/11491<1 with genuine minimum existence and finite cut-connected tree criterion, real Euclidean square-root weights. Exact radical maximizer and robustness stay prose.

[Two-page review note (PDF with diagram and all 31 partition bounds)](review-note.pdf) · [Editable LaTeX](review-note.tex). Substantial AI assistance and independent-audit status disclosed.
