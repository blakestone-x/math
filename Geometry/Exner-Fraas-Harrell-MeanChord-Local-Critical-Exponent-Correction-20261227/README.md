# Corrected local mean-chord critical exponent for closed planar curves

Two independent internal mathematical/source audits passed for both the antipodal case and all arc separations. Corrected threshold p_c(u)=3 csc²(πu/L), rather than 1+3/(2 sin²(πu/L)) in EFH (2007), with strict local maximum below and saddle above in uniform tangent topology. Antipodal p_c=3 rather than 5/2. DKL centrally symmetric p=3 local result credited; full general-separation Fourier/Chebyshev proof is separate. The critical endpoint itself and global optimality remain open. Exact coefficient replay n=3..100 supplements the all-n proof. No accepted erratum or historical priority claim.

[General theorem](all-separations.md) · [Audit A](all-separations-audit-a.md) · [Audit B](all-separations-audit-b.md) · [Antipodal proof](antipodal.md) · [Antipodal audit A](antipodal-audit-a.md) · [Antipodal audit B](antipodal-audit-b.md) · [Exact checker](check-chebyshev.py)


**Critical line now resolved:** at p=3 csc²(πu/L), the circle is a strict uniform local maximizer iff sin²(πu/L)>15/19, and a saddle otherwise. Exact positive sixth-order coefficient 8376/6385729 at the transition. Dual internal audits and independent exact checker replay passed. This supersedes the earlier critical-endpoint open caveat above; global optimality remains out of scope.

[Critical proof](critical-line.md) · [Audit A](critical-audit-a.md) · [Audit B](critical-audit-b.md) · [Exact checker](critical-sixth-checker.js)


[Lean exact critical quartic and sixth-order certificate](Formal-Critical/README.md): 36 standard-only declarations independently kernel-replayed; actual algebraic sign transition and rational Fourier coefficient recurrence, not whole analytic local theorem.
