# Repeated-degree Seidel switching on antiregular graphs

Exact formulas for every order, answering the repeated-degree selector Q question in Section 7 of [Gervacio (2026), arXiv:2612.42550v1](https://arxiv.org/abs/2612.42550v1). This is not the distinct middle-degree selector R or the modular selector family. It gives both labelled and isomorphism preperiods and periods.

- `manuscript.pdf`: standalone proof with the frozen eight-step residual recursion and odd-order interval argument.
- `manuscript.tex`: editable manuscript.
- `check.py`: exact finite base and independent adjacency-bitset replay; Python 3 standard library only. Run `python3 check.py` from this directory.
- `check.log`: replay output: all 499 orders 2 through 500 checked, including isomorphism witnesses.

Two independent internal mathematical reviews reconstructed the proof, and a separate JavaScript replay tested orders through 800. These checks are not a formal Lean proof or independent human peer review. Source examples and the earlier general equivariance observation are credited. AI assistance disclosed.


[Actual Lean signed switching-walk core](lean/README.md): 102 declarations, root 204 reports; all residual lengths have exact least preperiod, least period and half-period last-step flip in Lean. The Graph supplement below now proves the complete even labelled graph reduction; odd and isomorphism-period statements remain prose.


[Lean actual even labelled graph theorem](lean/README.md): complete canonical even graph orbit, exact least preperiod and period, 205 declarations and 410 clean pinned module/importer reports. Odd and isomorphism dynamics remain prose.


[Full even-order labelled and isomorphism classification Lean](lean/README.md): 238 actual theorems, pinned module/importer replay476 reports, exact preperiod and period in both senses. Odd-order graph theorem remains prose.
