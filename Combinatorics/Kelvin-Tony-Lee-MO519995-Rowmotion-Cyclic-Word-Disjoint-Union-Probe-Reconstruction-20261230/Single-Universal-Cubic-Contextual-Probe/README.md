# One universal cubic-size contextual probe for rowmotion

For arbitrary finite posets with supplied common bounds \(B\) on antichain size and \(L\) on orbit period, a single fixed connected probe \(R(B,L)\) of size \(O((B+1)(L+1)^3)\) recovers the entire multiset of cyclic rowmotion antichain-size words from the observed orbit-polynomial multiset of \(P\sqcup R\).

The construction packs nonempty offset-one cycles into an ordinal sum, isolates each by length and exponent bands, and recovers primitive necklaces **and actual orbit lengths/multiplicities** by divisor inversion. Prime substitute tags recover target lengths 1 and 2 without an empty probe. No unmodified target orbit polynomial data are required.

This strengthens the [earlier multiple-probe contextual-equivalence theorem](https://github.com/blakestone-x/math/tree/ee63ce8d160ba1a2c896a9827bde3ce6de3b6353/Combinatorics/Kelvin-Tony-Lee-MO519995-Rowmotion-Cyclic-Word-Disjoint-Union-Probe-Reconstruction-20261230), addressing the contextual question in [MO519995](https://mathoverflow.net/questions/519995). It is not the first contextual equivalence, not ordinary orderless histogram reconstruction, and not general poset injectivity.

[Proof PDF](paper.pdf) · [LaTeX](paper.tex) · [Verification](VERIFICATION.md) · [Exact checker](checker.js).

Two independent analytical reviews passed. External review and priority remain provisional.

**Limitation:** No finite list of fixed probes reconstructs cyclic words uniformly over unbounded posets, even connected width two. For each prime target period n≥5 within the prescribed bound, at least one probe period must be divisible by n. Both independent audits cleared this impossibility and prime necessity result.

