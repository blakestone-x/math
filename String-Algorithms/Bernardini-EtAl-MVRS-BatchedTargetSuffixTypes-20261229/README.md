# Offline many-query MVRS with shared target suffix types and linear total readout

For a fixed finite forbidden dictionary of total retained size m, group valid suffix contexts by the longest forbidden-pattern suffix that prefixes them; the cross-boundary sink sets then agree exactly within each type. Build the linear core’s compressed reverse BFS once per distinct type g≤min(q,m+1) for q queries. The resulting deterministic offline algorithm runs in O(L+Z+(m+1)(1+g)) time and O(L+Z+m) words for total context input L and output lengths Z, preserving exact shortest witnesses. Addresses a parameterized offline improvement for [Bernardini et al. arXiv:2612.39154v1 §8 Question 3](https://arxiv.org/abs/2612.39154), improving dictionary work for repeated types and large batches. No universal speedup when all q≤m types are distinct, no online or optimal batch claim. Two independent hard audits and source/topic recent prior gate provisionally clear; core and classical string primitives credited.

[PDF manuscript](manuscript.pdf) · [LaTeX source](manuscript.tex)

[Companion exact single-instance deterministic linear algorithm](../Bernardini-EtAl-MVRS-DeterministicLinear-AllAlphabets-20261229/README.md).

**Status:** internally audited mathematical proof, not external peer review or absolute priority determination.
