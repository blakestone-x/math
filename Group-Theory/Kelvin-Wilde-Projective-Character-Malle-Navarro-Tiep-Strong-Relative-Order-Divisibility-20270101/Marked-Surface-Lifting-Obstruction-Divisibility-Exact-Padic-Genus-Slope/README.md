# Arithmetic of marked surface lifting obstructions

A consequence of the [published projective Wilde theorem](https://github.com/blakestone-x/math/blob/ede3ce880b6620c8201ba806e93a0ad09e488151/Group-Theory/Kelvin-Wilde-Projective-Character-Malle-Navarro-Tiep-Strong-Relative-Order-Divisibility-20270101/paper.tex).

For any finite central extension of a finite group, prescribe puncture conjugacy classes and exact images of multiple nonseparating generators of a based surface-group homomorphism. After quotienting the central ambiguity of the puncture lifts, there is a well-defined lifting obstruction in a finite abelian group K. The manuscript proves divisibility for every Fourier coefficient of the counts separated by this obstruction:

- The divisor includes a power of the least common multiple of the specified orders, including the order of the **ordered product** of the fixed generator images, and explicit puncture-centralizer factors.
- Each integer obstruction count loses at most the order of K intersected with the derived subgroup, rather than the entire scalar kernel.
- This general loss bound is sharp at every prime and for arbitrarily large p-power loss, witnessed by products of Heisenberg central extensions on the unmarked torus.
- As the number of free handles grows, an exact lower p-adic valuation slope is recovered from a finite rational exponential sum. With one prescribed generator and the identity lifting obstruction, that slope recovers the greatest p-part of an ordinary character degree of the extension having nonzero trace there, equivalently of projective character degrees in the specified scalar sectors.

## Prior and scope
Lee's ordinary character divisibility (arXiv:2612.50201v1, Propositions 5.1, 5.3, 6.1) is prior. Classical twisted surface character formulas (Turaev arXiv:0706.0160; Vu The Khoi, DOI10.1142/S021821651100911X) and the reduced lifting-invariant construction (Wood and Roberts–Venkatesh) are also credited. The new contribution is the arithmetic lifting-obstruction extension, marked ordered-product factor, precise integer loss with sharpness, and p-adic valuation law, not a new topological lifting construction or classical count formula.

The counts are labelled based homomorphisms, not connected-cover or unpointed weighted counts. No equidistribution or nonorientable-surface claim.

An exact finite checker verifies 3,365 fixtures and 6,607 cyclotomic Fourier coefficients; it includes 142 strict marked product-order improvements and eight failures of the unadjusted integer divisor. These diagnostics do not substitute for the analytic proofs. No external peer review or formal proof-assistant certification claimed.
[PDF](paper.pdf) | [Editable manuscript](paper.tex) | [Exact checker](checker.js)
