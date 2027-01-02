# Rational joint witnesses for shared-source PI tensors over fixed smooth surfaces

An exact **many-target, shared-source** criterion over the fixed smooth surface \(k[x,y]\) at its origin (and fixed local surface), for prescribed irreducible reduced joint multiprojective support with nondegenerate marginals.

Such a support is realizable with the stipulated tensor table precisely when the existing normalized toric compatibility incidence has a point or rational-curve witness with that joint projective image closure. The construction realizes the **entire labeled multigraded joint fiber algebra** as the reduced coordinate multicone, using a single compatible scalar and homogeneous weight per shared corner. It handles nonzero and zero triples simultaneously, without introducing extra central variables or field-root extensions.

A finite generic branch corollary reduces the prescribed-support problem to the forced comparison identities and the residue fields of a finite comparison algebra over its function field. For curves one of the branches must be rational (genus zero), including inseparable cases; there is no arbitrary-ground-field oracle claim.

- [Paper](paper.pdf) and [source](paper.tex): exact equivalence, saturated face character extension, homogeneous construction, and finite branch test.
- [Checker](check.js): `node check.js`. Exact deterministic tests of common-denominator clearing, active and zero products, homogeneous degrees and multidegree collision preservation in genuinely shared-source tables; 440,560 checks passed.
- [Verification](VERIFICATION.md): source pins, prior-art gate, independent audits and build evidence.

The existing variable-normal-center normalized toric and reduced multicone criteria, and fixed-surface geometry-only support theorem, are explicitly credited. The new result treats only irreducible joint supports, not arbitrary reducible or nonreduced schemes, or prescribed nonsplit Brauer classes. It is not an unrestricted classifier for all possible PI orders. Internal audits are not external peer review.
