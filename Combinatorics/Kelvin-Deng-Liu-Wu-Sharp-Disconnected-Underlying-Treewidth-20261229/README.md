# Sharp underlying treewidth for disconnected excluded minors

**Status:** internally independently audited theorem.

For a forbidden graph X with connected components X_i, its underlying treewidth lies between the maximum of the individual component-exclusion values and one more than that maximum. A colored subtree packing argument gives the upper bound with explicit binding, preserving linearity of the component bindings. Consequently the sharp maximum over disconnected forbidden graphs of treedepth h ≥ 2 is exactly 2h−2 (h=1 gives zero).

The matching lower mechanism gives an exact increment for repeated copies of any connected graph Y with at least two vertices: utw(M(sY)) = utw(M(Y))+1 for s ≥ 2. More generally, if two component-exclusion classes have nonempty intersection and finite underlying treewidth v, then the full disconnected exclusion class has underlying treewidth at least v+1. The K1 exception is explicit.

Deng–Liu–Wu (arXiv:2612.42730v1) prove the connected upper bound 2h−3 and establish the disconnected lower example at 2h−2. Their previous disconnected upper bound is 2h−1. The paper closes precisely this one-unit gap and abstracts the repeated-component/colored-subtree mechanisms. It does not claim the source's prior polynomial-dependence result or determine every individual disconnected X.

- [Manuscript PDF](manuscript.pdf)
- [LaTeX source](manuscript.tex)
- [Verification](VERIFICATION.md)
