# Exact colored extremal size for cyclic nested matchings

A direct extremal refinement of [Damnjanović–Gupta–Maccarello, arXiv:2612.45604v1](https://arxiv.org/abs/2612.45604v1). For a cyclic $n$-vertex host whose edges are exactly the pairs of circular distance at least $s$, let $m_s=\binom n2-n(s-1)$. Given arbitrary nonnegative nesting capacities $b_j$, write $B=\sum b_j$ and $t=\#\{j:b_j\text{ odd}\}$. The exact maximum number of colored edges with no color exceeding its capacity is $m_s$ if $t\ge n$, otherwise $\min(m_s,nB-\binom t2)$. The exact minimum edge-deletion cost over full colorings is the deficit from $m_s$.

The source's complete Ramsey threshold (Theorem 1.4), decomposition, short bands and long-tail thrackle construction are prior. This is a modest exact partial-extremal corollary, not an original complete Ramsey theorem. It includes all long tails and zero capacities, not arbitrary circulant or nonuniform threshold hosts. See [manuscript.tex](manuscript.tex), [VERIFICATION.md](VERIFICATION.md), and [checker.py](checker.py).

[Compiled manuscript](manuscript.pdf) · [Verification](VERIFICATION.md).
