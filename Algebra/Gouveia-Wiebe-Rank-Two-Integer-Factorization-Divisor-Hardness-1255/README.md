# Nonnegative integer rank two is divisor-hard

For strictly positive, binary-encoded 3×3 integer matrices of ordinary rank two, this paper gives a deterministic polynomial-time many-one reduction from interval divisor decision. It classifies **every** two-generator factorization of its constructed matrices by a divisor in the prescribed interval, up to swapping the two generators.

The consequences are:

- deterministic divisor-hardness and a deterministic polynomial-time Turing reduction of integer factorization;
- NP-completeness under **zero-error randomized reductions of expected polynomial running time**, using the established divisor hardness;
- deterministic NP-completeness **conditional** on a polylogarithmic prime-gap hypothesis.

No unconditional deterministic NP-hardness is claimed. In particular the deterministic 3-SAT reduction asked for by Reduction Research Q025 is not established. This is a complexity lower bound and exact randomized classification, not an algorithm for integer factoring.

## Files

- [Paper PDF](paper.pdf) and [LaTeX source](paper.tex).
- [Coordinating independent mathematical audit](coordinating-cold-audit.md) and [second independent mathematical audit](independent-cold-audit.md).
- [Supplementary direct exact-lattice enumeration](check.js) and [replay](replay.txt); these are backstops, not the proof.
- [Primary-source and priority note](PRIOR-ART.md).
- [SHA-256 manifest](SHA256SUMS).

Two independent internal mathematical reviews passed the exact frozen source. This is not formal verification in Lean, external peer review, or a comprehensive priority certification.
