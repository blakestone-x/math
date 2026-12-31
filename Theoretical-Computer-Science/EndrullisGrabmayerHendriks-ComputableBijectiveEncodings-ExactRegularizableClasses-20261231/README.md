# Exact regularizability under computable bijections

Which language families can be made **precisely** the regular languages by an algorithmic re-encoding of every input word?

This paper answers the first question posed in Endrullis, Grabmayer and Hendriks (LICS 2015). Let (X) be a countably infinite effectively presented set and let `Γ` be any nonempty finite alphabet. A family of subsets of X is exactly the family of inverse images of regular languages under some computable bijection onto `Γ*` if and only if it

1. is a Boolean algebra containing every finite set;
2. has an atomless quotient modulo finite sets (every infinite member splits into two infinite members);
3. has a uniformly decidable membership enumeration with decidable infinitude of finite Boolean combinations.

The construction matches the infinite cells of successively refined partitions, then pairs actual points using the deepest infinite cell containing the starting point. For each earlier matched set, only finitely many point pairs can fail to respect membership. The class is closed under finite changes, so these discrepancies do not affect exact class equality.

A companion theorem characterizes the stronger requirement of uniform exact conversion of indices in a specified presentation, using an exact cardinality test. An explicit halting-set example separates this stronger requirement from the infinitude-only presentation. The ordinary non-effective criterion is recorded as a specialization of classical atomic rank-one Boolean algebra theory (McCoy 2002, Proposition 3.3).

- [Paper (PDF)](manuscript.pdf)
- [LaTeX source](manuscript.tex)
- [Original question (2015)](https://arxiv.org/abs/1501.04835)
- [Author's current open-problem list (updated December 17, 2026)](https://joerg.endrullis.de/research/finite-state-transducers/)
- [October 2026 partial containment result, Theorem 12.6](https://joerg.endrullis.de/assets/research/transducer-degrees-note.pdf)

The 2026 containment theorem and negative context-free example are credited, as is the classical non-effective Boolean algebra classification.
