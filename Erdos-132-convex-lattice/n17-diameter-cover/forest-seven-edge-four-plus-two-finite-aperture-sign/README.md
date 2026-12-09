# Aperture exclusions for finite (4,2) core charts

Of the [2,307 finite (4,2) core charts](../forest-seven-edge-four-plus-two-finite/README.md) of the 17-point Erdős–Pach seven-edge support problem, 719 have no point in the open physical phase chamber. This leaves 1,588 finite charts not decided here. The manually separated [periodic branches](../forest-seven-edge-four-plus-two-periodic-exclusion/README.md) and other seven-edge gap profiles are not counted. No conclusion on the full 17-point problem follows.

The inherited enumeration gives 105 canonical marked words, six change positions with four copies of α and two of β, and cleared Laurent squared distances by multiplication by z⁴w², where z=exp(iα), w=exp(iβ). The checker regenerates the same 2,307 rows (not distinct curves or embeddings): an irreducible first collision factor, no forced zero or extra unit in lexicographic normal form, and more than eight distinct normal forms. Only the necessary aperture conditions α,β>0, β<π/3, 2α+β<π/2 are used to exclude the 719 rows.

Write x=tan(α/2), y=tan(β/2). Then
0<x<tan(π/8)=√2−1<5/12,
0<y<1/√3<578/1000,
and 0<y<(1−2x−x²)/(1+2x−x²) by the tangent subtraction formula applied to π/4−α. Choose any interval L/D<x<H/D and parametrize x=(L+Hu)/(D(1+u)) with u>0. For a constant cap, put y=(578/1000)v/(1+v) with v>0. For a curved cap, put y=(B/A)v/(1+v), where with X=L+Hu, T=D(1+u), A=T²+2TX−X² and B=T²−2TX−X². Every physical point with x in the interval has such a positive v. The curved expression may parametrise unphysical points where x is above √2−1; this merely weakens exclusion and never drops a physical point.

The checker uses three sufficient certificates: a sign on the whole interval (0,5/12) with the curved cap; a sign on that interval with the constant cap; or signs on both (0,2/15) with the constant cap and (13/100,5/12) with the curved cap. The latter two open intervals overlap and cover (0,5/12); the witnessing signs and chosen real/imaginary components may differ. Replace z,w by (1+ix)/(1−ix),(1+iy)/(1−iy), clearing rational denominators to bidegrees of the chosen chart polynomial. All actual phase denominators are nonzero. If the real part or imaginary part of the resulting complex polynomial has all its nonzero coefficients of one strict sign and is not identically zero, it cannot vanish on u,v>0. All coefficients are exact integers after clearing. No finite sampling or numerical root decisions enter.

Run python verify.py with SymPy 1.14. The standalone replay enumerates the shapes and all rejected rows by first-factor bidegree.
