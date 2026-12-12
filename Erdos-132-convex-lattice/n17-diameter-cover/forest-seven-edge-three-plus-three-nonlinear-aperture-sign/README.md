# Nonlinear (3,3) first-factor sign exclusions

Within the 1,103 nonlinear mixed finite-core charts of the seven-edge, 17-point (3,3) reduction, 336 admit no point even in the phase aperture. There is no restriction to approximate phases or to a specially chosen number field. The 767 complementary charts are not decided by this test; this is not the full 17-point Erdős–Pach problem.

Use the [mixed-linear chart census](../forest-seven-edge-three-plus-three-mixed-linear-exclusion/README.md) for the original coordinates and rows. Regenerate all canonical shapes and all factors in the 36 differences among the first nine sorted cleared distances, retaining irreducible factors of bidegrees both at least two which neither identify a nonunit label with the unit nor force zero, and leave more than eight distinct remainders. Comparing polynomial normal forms is exactly the inherited census, and returns 1,103 (shape,marked gaps,first factor) rows. Counts here are chart rows, not distinct supports or angles.

Let r²=−3, with r=i√3. Every physical pair α,β>0 with α+β<π/3 is represented by independent u,v>0. Set x=√3 tan(α/2) in (0,1), u=x/(1−x); set y=tan(β/2)/tan((π/3−α)/2) in (0,1), v=y/(1−y). The tangent subtraction formula gives tan((π/3−α)/2)=√3/(3+4u). Hence
z=(3(1+u)+ru)/(3(1+u)−ru),  w=((3+4u)(1+v)+rv)/((3+4u)(1+v)−rv).
The denominators cannot vanish. For a rational polynomial f of bidegree (I,J), substitute these ratios, clearing both denominators to exponents I and J. Write the resulting polynomial as A+rB with integer coefficients after clearing rational factors. If either A or B has a nonempty set of nonzero coefficients of one sign, it is nonzero throughout the positive quadrant. Consequently the original chart has no physical pair. Zeros among the coefficients cause no issue; the zero polynomial never passes. The checker multiplies pairs in Z[r] by (a,b)(c,d)=(ac−3bd,ad+bc), and counts each chart row exactly once.

By bidegree, the exclusions are (2,2):176, (2,3):22, (2,4):35, (3,2):21, (3,3):7, (3,4):4, (4,2):58, (4,3):5, (4,4):6, (5,3):2. Run python verify.py with SymPy 1.14. No external files are required.
