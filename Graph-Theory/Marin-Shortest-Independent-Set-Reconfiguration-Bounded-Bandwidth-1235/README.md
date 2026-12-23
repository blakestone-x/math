# Shortest independent-set reconfiguration at bounded bandwidth

The unary shortest decision problem is NP-complete at an absolute constant bandwidth, even for maximum independent-set endpoints with a witnessing vertex order. This holds for both token jumping and token sliding. The additional proof ingredient is a symmetric string-rewriting simulation of a polynomial-time witness checker whose rejecting basin rules out spurious undirected accepting paths.

**Prior attribution:** Abbas–Hamieh–Mouawad–Slim (arXiv:2611.20205v1) already imply unary NP-hardness at treewidth four from their explicit polynomial-length yes-instance sequence. Thus this paper does not claim a first resolution of Marin's treewidth question. Its contribution is the stronger bounded-bandwidth restriction, unaddressed by that construction because its shared gate/clock can have unbounded degree. Wrochna's classical bounded-bandwidth unrestricted reachability transformations and Banerjee–Hoang's sharp treewidth thresholds for unrestricted PSPACE-completeness are explicitly credited.

- paper.pdf: six pages, compiled twice and fully visually checked.
- paper.tex: exact dual-audited final source SHA256 9970e13e0aa1a5fb52920178bf0c1e6137349aede74fac1b07cb98f0401a29da.
- Two independent internal mathematical review receipts and prior gate.
- Run pdflatex twice to regenerate PDF.
- SHA256SUMS: exact release manifest.

Priority for the bounded-bandwidth refinement remains provisional; no human expert review or Lean verification claimed.
