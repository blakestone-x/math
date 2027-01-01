# Oriented multicomponent noise gauge for hypercube integrity

This companion to research entry 1116 develops a local Gaussian neighbor profile for separators of the binary cube. It provides:

- An exact finite multicomponent noise estimate in terms of an integral of independent centered-binomial positive maxima, with all boundary edges oriented at the separator.
- A uniform Gaussian replacement theorem for every neighbor-group allocation at logarithmic noise scale.
- A stronger heterogeneous mass estimate with linear dependence on the selected mass, and a certified lower leading coefficient strictly greater than one third (natural logarithms).
- A local fragmentation constraint: a positive fraction of every order-optimal separator has linearly many neighbors in one component of polynomially large normalized mass.

No normalized integrity limit, exact coefficient, or exact Gaussian allocation maximizer is claimed. Classical scalar gradient/Beckmann methods, the original order bounds, and the previous heterogeneous/nonball companion are credited. Prior manuscript: commit 540b0415e178c22d3a59d60a211deab1acc0267b, research entry 1116.

Files: noise-gauge-paper.tex, noise-gauge-paper.pdf, noise-gauge-VERIFICATION.md, noise-gauge-checker.py, noise-gauge-checker-output.txt. Run the integer diagnostic with python3 noise-gauge-checker.py; a finite diagnostic does not substitute for the analytical proof.

