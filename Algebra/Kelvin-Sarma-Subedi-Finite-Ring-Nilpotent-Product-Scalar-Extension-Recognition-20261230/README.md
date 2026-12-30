# Nilpotent-product profiles and exact finite scalar-extension recognition

[Proof PDF](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](VERIFICATION.md) · [Exact checker](verify.js) · [Actual checker output](verification.log)

**Status:** two independent internal analytical PASS reviews; external review and priority provisional.

For every finite associative ring, including nonunital, all-length nilpotent-product probabilities determine exactly the multiset of simple-module cardinalities of its semisimple quotient. They cannot generally distinguish a matrix ring from a field with matching module size. But for a prime-field algebra of known dimension bound D, only D exact original two-factor probability measurements after specified scalar extensions of degree <8D² determine the entire Wedderburn quotient. This extends to mixed characteristic via prime reductions, without recovering the radical.

The 1987–1988 Kovacs full-matrix formula is exact prior and is **not** claimed new. The simple forward semisimple formula follows from standard algebra. New scope is the inverse classification and finite recognition, in relation to [Sarma–Subedi](https://arxiv.org/abs/2610.07892)'s arbitrary-ring prospect.

Run `node verify.js` for an exact arithmetic replay of 642 type fixtures and 4,212 synthetic probability probes. Compile `pdflatex manuscript.tex` twice. No data or fitted estimates; checker supplements the unbounded proof.

