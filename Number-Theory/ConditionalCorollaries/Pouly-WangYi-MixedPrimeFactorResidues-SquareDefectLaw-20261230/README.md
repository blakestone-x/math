# Conditional consequence: mixed prime-factor residue frequencies

This note derives fixed-modulus all-order \(\Omega,\omega\) words along fixed nonproportional affine forms and arithmetic progressions **conditional on the validity of Pouly's stated all-order corrected Elliott theorem**. Its prose proof invokes Dirichlet GRH; the pinned formal wrapper imports its nonvanishing through New.grh. We did not replay or independently certify that upstream dependency.

- Pure \(\Omega\bmod q_i\) and pure \(\omega\bmod q_i\) words have limiting frequency \(\prod_i q_i^{-1}\).
- The joint law of the \(\Omega\) residue vector and the full integer defect vector \(D_i=\Omega(L_i)-\omega(L_i)\) is product-uniform residues independent of the explicit CRT-local defect law.
- For mixed same-site prescribed residues, the exact mass is \(\prod_i q_i^{-1}\Pr(D_i^*\equiv u_i-v_i\bmod q_i\ \forall i)\), not generally a product of the two same-site marginal probabilities.
- Shrinking angles give a conditional uniform mode estimate from the cited prior; growing-modulus TV is only asserted via an unspecified slow diagonal.
- This does not establish the raw \(k\ge3\) integer-valued joint count theorem or any first unconditional solution.

[Manuscript PDF](manuscript.pdf) · [LaTeX](manuscript.tex)

Inputs: [Pouly, Hexagon 2612.02133v2](https://hexagonmath.org/2612.02133v2), Corollaries 1.2–1.3, [pinned formal wrapper](https://github.com/Vulkin-prog/affine-elliott-lean/blob/0ab1014590b54c25ad1ccee5bb29ad43281ac785/ElliottUnconditional.lean), and [Wang–Yi, arXiv:2610.16394](https://arxiv.org/abs/2610.16394), Lemma 3.1. Two independent internal mathematical reviews support the conditional reduction; external input validity is not certified here. Independent research with substantial AI assistance.
