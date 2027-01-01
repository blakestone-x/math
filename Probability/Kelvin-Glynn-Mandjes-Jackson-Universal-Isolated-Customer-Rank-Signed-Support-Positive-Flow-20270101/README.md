# Universal isolated-customer rank in Jackson networks

An exact graph characterization answering the question left after Proposition 4 in [Glynn–Mandjes, arXiv:2612.50664v1](https://arxiv.org/html/2612.50664v1).

For a loopless open routing graph with a specified exit set, universal full rank of the isolated-customer reconstruction holds precisely when no nonzero ternary signing vanishes at the exits and gives each zero-signed node either no signed predecessors or both signs. The sufficiency follows from the PBH criterion; the converse constructs positive rational transition rates respecting generator row sums, a negative uncontrollable eigenmode, and a stable choice by scaling service rates.

- Ordinary zero forcing is sufficient but not necessary (explicit six-node example).
- Deciding universal rank is coNP-complete, even on two-layer acyclic networks with nonexit outdegree ≤3, by transferring the established equal-union problem of Jacobs–Jamison.
- This concerns the rank criterion in source Eq. (10), not full observational identifiability after it fails, or universal rank when the routing matrix is fixed.

Classical sign-controllability, sign-solvability and equal-union complexity are credited. The explicit constrained-rate realization is the key new source-relative result.

Files: paper.tex, checker.js, checker-output.json, VERIFICATION.md.

[PDF](paper.pdf) · [LaTeX](paper.tex) · [Verification](VERIFICATION.md)
