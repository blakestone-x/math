# Corrected reductions for graph-metric Min-Sum-Radii

This note identifies three failures in the literal reductions of [Kumar, Müller, Ordyniak and Schmidt, SWAT 2026](https://doi.org/10.4230/LIPIcs.SWAT.2026.26): the weighted vertex-cover construction always admits a spurious zero-label solution, and both unweighted subdivision constructions fail to cover new interior vertices. We give explicit connected counterexamples and three corrected direct reductions establishing the source's original W[1]-hardness statements:

- unrestricted **weighted** MSR parameterized by vertex cover plus center cap (also binary-weight NP-hardness);
- **unweighted Allowed-Centers-MSR** parameterized by center cap plus radius budget;
- **unweighted Allowed-Centers-MSR** parameterized by center cap, allowed-set size and feedback vertex number.

The paper preserves the original theorem statements with corrected proofs. It makes no unrestricted unweighted MSR or classical unweighted Allowed-Centers-MSR classification claim.

[Manuscript (PDF)](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](VERIFICATION.md)
