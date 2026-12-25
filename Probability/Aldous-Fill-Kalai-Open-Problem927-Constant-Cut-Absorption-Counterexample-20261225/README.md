# Aldous–Fill / Kalai Open Problem 9.27: bounded cut parameter does not bound mean absorption polylogarithmically

**Status:** candidate full negative answer to the original open question, two fresh independent cold mathematical audits passed. The finite numeric negative answer (κ≤4, no fixed polylog bound) has now passed author and independent Lean source replay; no clean-checkout or external peer review. Priority provisional.

An explicit family of finite strictly downward Markov chains has cut parameter κ≤4 but maximum expected absorption time Θ(√n). For every fixed upper bound K>1 on κ there are chains with mean absorption time polynomial in n. A branching version of the classical consecutive-heads waiting-time chain, unfolded through a finite deadline, has bounded success indegree and proves the cut inequality for **every** allowed subset.

- [Paper PDF](proof.pdf) · [LaTeX](proof.tex) · [Exact audited source](audited.tex)
- [Cold audit 1](audit-predual.md) · [Cold audit 2](audit-geometry.md)
- [Exact regression diagnostics](regression.md) — all 8,701 subsets in three small actual chains checked, with separate exact absorption recursion
- [Original Aldous–Fill §9.6.3](https://www.stat.berkeley.edu/~aldous/RWG/Book_Ralph/Ch9.S6.html)

The book's classical winning-streak chain (Example 9.8) is credited; the new counterexample mechanism is the branching and time-unrolling with bounded incoming success mass. [Audited endpoint addendum](boundary-addendum.md): if κ≤1+a/n for a≥0, the maximum mean absorption time is at most e^(2a+4). In particular κ≤1 forces a universal bound. The bound e^4 is not claimed sharp.

- [Lean-verified finite-kernel endpoint theorem](formal/README.md): eight compiled declarations incl. tail-sum mean recurrence and κ≤1+a/n bound. This does not formalize the K>1 counterexample or full probability realization.


[Actual negative answer: Lean finite stochastic kernel and tail-sum proof](formal/counterexample/README.md). The arbitrary K>1 strengthening and separate measure-space formulation remain prose.
