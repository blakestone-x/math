# Generic four collinear anchors with six distinct distances

**Theorem (computer-assisted).** Let four collinear points have successive gaps proportional to 1:u:v, with u,v>0, and suppose their six anchor lengths are distinct. If a planar set containing these anchors has at most eight distinct positive distances and at least seven points in total, then (u,v) is a zero of some nonzero integer polynomial of total degree at most five and coefficient ℓ₁-norm at most 12,960. In particular, if u and v are algebraically independent over Q, at most **six total points** are possible. This is a necessary locus, not a list of feasible exceptional ratios, and does not solve the general 17-point Erdős–Pach problem.

The seven-point conclusion does not assume exactly four points on the anchor line: the same radius-tuple argument also counts any additional collinear points.

## Affine profiles

Normalize the anchors to A=(0,1,1+u,1+u+v). Six distinct squared palette entries are known, namely the squares of 1,u,v,1+u,u+v,1+u+v in that labeled order. The remaining two are variables X,Y (add artificial distinct positive colors if necessary). A point's ordered tuple of four anchor radii squared uses the eight labels, and no label occurs three times, since a circle meets the horizontal line in at most two points. The two profile identities, for j=2,3, are

    rⱼ+(Aⱼ−1)r₀−Aⱼr₁+Aⱼ(1−Aⱼ)=0.

Given such a tuple with numerical radii, x=(r₀−r₁+1)/2 and y²=r₀−x². It describes at most two locations in the entire plane (at most one when y=0), whether or not the point actually lies off the line. This treats additional points on or off the anchor line uniformly: no separate fifth-point argument is needed. Anchors themselves are never represented because one of their radii is zero; the palette is positive.

The coefficient columns of X,Y in these affine rows have degree at most one and coefficient ℓ₁-norm at most six. The augmented column has degree at most three and coefficient norm at most 60: each old squared color has norm at most nine and the constant term contributes at most six. Also allow affine rows expressing that any one of the eight palette colors is zero or any two are equal. Their column degrees and norms are smaller than these same bounds. Any square minor of any such system has degree ≤5 and ℓ₁-norm ≤3!·6·6·60=12,960. This includes all variable-coefficient and augmented minors and hence protects both rank and affine consistency.

## Exact generic calculation

Set T=12,961 and specialize u=T, v=T⁶. The map sends distinct monomials of total degree at most five to distinct powers of T, of exponent at most 30. A nonzero polynomial with the above norm cannot vanish after this substitution: its highest term dominates the rest. The absolute integer value is at most 12,960·T³⁰. The checker proves with Lucas–Lehmer that p=2⁵²¹−1 is prime and verifies p is larger than that bound. Thus reduction modulo p preserves every zero/nonzero minor, both for the affine-system restrictions and all palette degeneracy tests. The separate replay uses integer elimination over the rationals at the same exact specialization, with no modular arithmetic.

At the specialization the program enumerates all ordered four-tuples of the eight labels with no triple repetition and all their affine constraints, without using radius order, positivity, or mutual distances. There are 584 consistent profiles. Each surviving profile whose affine equations do not force a zero/equal palette entry has rank two, and there are 552 distinct such palettes, each supporting **exactly one** profile. If a palette had a profile and therefore an off-anchor point, the profile fixes the palette entirely; its one tuple describes at most two locations total. The modular checker also allows rank-one and rank-zero flats in its exhaustive search, but none of those has a surviving profile. In particular this test is an overcount, and no valid configuration is discarded by the omission of all positivity and geometric edge tests.

At any actual (u,v) where no nonzero guarded minor vanishes, the variable and augmented ranks and all affine consistency decisions agree with the specialization. A profile that is part of a valid palette cannot force a zero or equality and so must be one of the rank-two types; two different profiles cannot be simultaneously consistent there. Therefore any such configuration has at most six points. Contrapositively a set of at least seven points forces one of the stated minor polynomials to vanish. Every claim comes from an exact rank test, not from inferring real behavior of a numerical sample.

## Replay

`node verify_six_line_generic_modular.js` checks the modular specialization and counts. `node verify_six_line_generic_rational.js` independently enumerates the exact affine palettes by fraction-free integer elimination at the same substitution. Both use only Node 18+. The exceptional bounded algebraic locus is not classified.