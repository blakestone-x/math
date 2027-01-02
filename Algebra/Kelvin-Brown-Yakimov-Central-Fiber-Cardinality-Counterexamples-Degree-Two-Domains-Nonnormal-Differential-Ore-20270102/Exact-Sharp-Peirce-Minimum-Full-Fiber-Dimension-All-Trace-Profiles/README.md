# Sharp central-fiber dimensions from Braun’s trace-branch multiplicities

For each admissible trace-branch profile of a prime affine PI algebra over an algebraically closed field, let `d_i` be the distinct simple-module dimensions and `a_{ji}` the reduced-characteristic multiplicity of simple i in branch j. The **exact minimum full fiber dimension** is

**L = Σᵢ,ₗ dᵢ dₗ maxⱼ(aⱼᵢ aⱼₗ).**

Each primitive Peirce corner has dimension at least the corresponding maximum; all these bounds are attained simultaneously, even by affine domains in every characteristic. The minimizing radical is square-zero, or zero in the Azumaya case. A split order over a curve and a cyclic étale skew Laurent domain over a surface both attain the formula.

For PI degree n and at least two trace branches, the sharp universal minimum is n²+n for odd n and n²+n+1 for even n (attainable with two branches). This is a minimum over all such profiles, not a bound sharp at each prescribed branch count.

[Ten-page proof (PDF)](paper.pdf) · [LaTeX](paper.tex) · [Verification](VERIFICATION.md) · [Exact diagnostic](check_exact.py)

This extends the exact trace-branch multiplicity classification and repairs the missing trace-ring hypothesis in Brown–Yakimov (2018), not Braun's original 1985 additivity principle. It does not characterize higher radical layers or exact minima at a prescribed higher Loewy length. Internal independent audits passed; external priority and review provisional.
