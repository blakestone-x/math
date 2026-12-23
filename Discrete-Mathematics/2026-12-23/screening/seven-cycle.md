# Shannon capacity of the seven-cycle

**FAILED** — screened only. No new result or Lean file.

[Open Problem Garden](https://www.openproblemgarden.org/op/shannon_capacity_of_the_seven_cycle) asks “What is the Shannon capacity of $C_7$?” Write $a_d$ for the largest number of words in $\{0,\dots,6\}^d$ such that every pair differs by at least two steps around the seven-cycle in some coordinate. The target is $\Theta(C_7)=\sup_{d\ge1}a_d^{1/d}$. This is the standard equivalent root-limit definition. The Garden's extra division by $d$ inside the root contributes a factor tending to 1.

This measures the zero-error rate of communication with cyclic confusability. The five-cycle has a known capacity. The seven-cycle is the next odd case. A finite code of size $M$ gives a checkable lower bound $M^{1/d}$.

### Three independent references

- [Itty, Rosin, Carstensen and Reichman, abstract](https://arxiv.org/abs/2607.21517) give finite codes.
- [Buys, Polak and Zuiddam, introduction](https://arxiv.org/abs/2607.29681) discuss the open question and report AI-assisted lower bounds formalized in Lean.
- [Tandon, abstract and introduction](https://arxiv.org/abs/2608.30273) gives a recursive construction and calls the exact value unknown.

### Resolution check · 2026-12-23 UTC

I searched arXiv for “Shannon capacity” by newest announcement, including the July AI results, and Crossref for “Shannon capacity seven cycle”. [Pulikkoonattu, 20 December, abstract and §VI](https://arxiv.org/abs/2612.33533v1) reports a Codex-assisted certificate targeting 3.25885212577686563 and identifies a counting estimate needed for the proposed bound. This is a target for comparison, not an independently verified record. I found no exact determination in the records searched.

**First expert check.** Distinguish a finite record at one block length from an improved capacity bound. In a recursive certificate, check the argument converting local counts into separated codes of unbounded length.
