# Extended large-population speed for branching Lévy selection

**Status:** two independent analytical audits passed. External review and priority pending.

[Proof PDF](manuscript.pdf) · [Editable LaTeX](manuscript.tex) · [Verification](VERIFICATION.md)

For the selected branching Lévy systems of [Ding–Shi, arXiv:2612.46562v1](https://arxiv.org/abs/2612.46562), under the source's construction assumptions and finite first absolute moment of the selected Lévy motion, we determine the entire leading large-capacity limit.

With genuine branching, v_N increases to **min{b, inf_{θ>0} κ(θ)/θ}**, where b is the essential upper endpoint of the selected motion at time one and κ is the extended cumulant. If κ is finite somewhere the usual variational infimum is recovered; if κ is everywhere infinite the exact limit is b (possibly infinite).

The cap is essential: a zero-moving parent producing infinitely many offspring in expectation at negative displacement has infinite cumulant but identically zero selected speed. With no branching the speed is the finite selected-motion mean.

The lower proof uses finite reproduction and displacement clipping, a one-root restart (a source mechanism), and the classical Biggins BRW theorem with a compact infimum exchange. The source fixed-N construction and speed theorems and prior selected BRW results are credited. No correction-rate, killing or infinite-negative-mean claim.

Compile with `pdflatex manuscript.tex` twice. Analytical proof.

