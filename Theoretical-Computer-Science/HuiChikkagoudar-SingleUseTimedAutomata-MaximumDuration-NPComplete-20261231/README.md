# Maximum-duration recognition for single-use upper-bound timed automata

The source question in Hui–Chikkagoudar, [A Formal Model For Real-Time Parallel Computation](https://arxiv.org/abs/1301.0040), §2.1.1, is NP-complete for the paper's explicitly introduced single-use, well-formed timed automata. Hardness persists for deterministic binary acyclic graphs, fixed threshold 2, every guard x<1, and one reset and test edge per clock globally. A polynomial witness bound applies even with cycles.

- [Manuscript](manuscript.pdf)
- [Complete proof](freeze.md)

Related classical antecedents include Courcoubetis–Yannakakis (1992), La Torre–Mukhopadhyay–Murano (2002) on richer acyclic weighted automata, and Al-Bataineh–Reynolds–French (2016), [general diagonal-free WCET via zones](https://arxiv.org/abs/1610.09795), §6 Theorem 6.1. The latter's complexity depends on the generated zones; the exact restricted-model NP classification is the result here. No unrestricted repeated-use classification is claimed.
