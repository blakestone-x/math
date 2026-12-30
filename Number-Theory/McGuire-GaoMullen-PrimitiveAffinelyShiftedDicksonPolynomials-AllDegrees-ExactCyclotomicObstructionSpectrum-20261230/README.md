# Primitive affine shifts of Dickson polynomials: full asymptotic classification

For every degree n >= 3, finite field F_q, a != 0 and horizontal shift c, classify the primitive polynomials D_n(X-c,a)-b as b varies. The exact irreducibility condition uses one global sign, the radical of n, and the modulus four when 4 divides n. The primitive asymptotic is uniform in a,c and even allows n growing logarithmically in log q.

The new feature is the complete even-degree obstruction criterion. If kappa is the ratio of the roots of Z^2+cZ+a, then:
- kappa outside the n-th roots of unity: the ordinary primitive-density main term;
- kappa of odd order dividing n: either no primitives or twice the ordinary density, according to the admissible sign modulo four;
- kappa of even order dividing n: no primitive polynomials, exactly.

The unshifted odd case extends Gary McGuire's December 2026 theorem beyond q = +/-1 modulo n. The even unshifted obstruction and classical Gao–Mullen irreducibility theory are credited. The proof combines affine Frobenius cycles, exact shared-zero valuations and elementary cyclotomic power identities with the Fu–Wan character sum estimate.

Files: manuscript.pdf, manuscript.tex, check.py (finite diagnostic), check-output.txt, VERIFICATION.md.

[Lean formalization](Lean/DicksonOrbit/README.md): exact modular affine-cycle arithmetic, prime-power geometric sums, Hull–Dobell criterion and admissible-sign uniqueness.
