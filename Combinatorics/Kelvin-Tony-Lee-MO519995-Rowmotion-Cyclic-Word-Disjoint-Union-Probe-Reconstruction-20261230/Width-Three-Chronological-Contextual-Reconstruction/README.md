# Width-three chronological and contextual rowmotion reconstruction

**Theorem.** The total antichain polynomial and the first \(n+1\) chronological sizes of the rowmotion orbit starting at the empty antichain determine every \(n\)-cell Young diagram of width at most three, up to transpose, even against arbitrary-width competitors. This is an exact all-size theorem; the chronological sizes need not be provided beyond that prefix.

**Contextual corollary.** Two adaptive disjoint-union orbit-polynomial probes suffice, with second probe (if needed) a connected ordinal sum of antichains having exactly \(m-1+2k(k+1)\) vertices, where \(m\) is the empty orbit length and \(k=\min(n,m-1)\). This is \(O(n^3)\). Thus the full chronological cyclic-word multiset also determines width-three diagrams.

**Scope:** This does not solve the original orderless orbit-polynomial reconstruction question or the width-three conjecture using only the total and empty-antichain orbit histograms. We use the order of sizes, or equivalently additional contextual probes. Earlier exact invariant lists/gate dynamics and arbitrary-poset contextual decoding are credited.

[Proof PDF](paper.pdf) · [LaTeX](paper.tex) · [Verification](VERIFICATION.md) · [Author checker](checker.js) · [Cold independent exact checker](cold-checker.js) · [Cold independent symbolic checker](cold-symbolic.py)

Two independent nonauthor analytical audits passed the complete case analysis and improved size bound. External review and priority remain provisional.

[Primary source: Tony Lee, MathOverflow 519995](https://mathoverflow.net/questions/519995).

