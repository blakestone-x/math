# Internal verification receipt

Date: January 2, 2027. Final integrated LaTeX source: 36,498 UTF-8 bytes. Mathematical proof notes: initial complete 19,247-byte proof, then expanded 24,104-byte proof with multi-support gluing. Both versions received independent full audit passes by Jordan and Binary. Parent reconstructed the main arguments. Final-source fidelity and PDF compilation are separate gates.

## Independently checked claims

- Equal-degree Azumaya comparison over semilocal rings via the residue multiplicity of a Morita progenerator and Nakayama. Nilpotent affine comparison uses established étale cohomology and Brauer injection; no surface-only vanishing extrapolation.
- Principal conductor criterion: identity-preserving module lift modulo q^N, denominator cancellation in multiplication (q²) and reduced characteristic law index j (q^j), choice N≥max(4,n+1), actual center via integrality and normality, and same-center globalization.
- Nonlinear discrepancy condition: bilinearity vanishing on scalar arguments, content ideal controlling both nonscalar inputs, I^N a²W containment in IM, preserving full laws; finite-support and arbitrary scalar-conductor cases. The basic quadratic-sandwich limitation for two residual simple factors is explicit.
- Threefold symbol fixture: prime-to-characteristic n, cyclic unramified residue extension via Eisenstein at y, fractional valuation division proof, nonzero Brauer class on the generic z-divisor, and a square-zero radical in the split template there. The final manuscript also gives a direct stable DVR lattice argument proving the residue of any Azumaya representative of the split generic algebra is split. The obstruction is to principal congruence, not to actual realization, since the scalar-conductor construction succeeds.
- Single-point coordinate conductor movement: standard étale neighborhood over the scalar base, simple-root lift in an Artinian quotient, polynomial h_i with prescribed coordinate jet, actual local self-map with Jacobian identity at the support. Flat pullback of a split matrix order, full characteristic law compatibility, local GL_n conjugator lift and fiber-product gluing on reduced coordinate crossings. Target generic class is not pulled back.
- Multi-support delta: Jordan and Binary independently passed the complete 24,104-byte proof, including standard étale neighborhoods over common semilocal V, monic residue polynomials and Chinese remainder non-root choices at all other points, pairwise comaximal moved conductors, exact lattice module CRT and localization-based closure, and final quotient/law product. Independent affine-linear systems may differ by point; no arbitrary parameter system is claimed.

## Source and novelty provenance

Classical primary inputs: Stacks Project 0A2J (Azumaya/Brauer), 025A, 0G1A, 03PA (étale local structure); Milne's Etale Cohomology, Chapter IV (Azumaya characteristic polynomials); Auslander–Goldman regular-ring Brauer injection (not essential to the direct DVR split residue argument); quantum-torus example in MIT OCW 18.706 Lecture 18. Earlier fixed surface Brauer vanishing was established and cited in the predecessor.

The pinned fixed-center and unramified surface predecessor is commit 6a91bb17711ea404b0771ae3c79ccb7e1d53efc1. Adjacent fixed-threefold cyclic-prime classification e85c3d362578f8f180a724f652a110f4bb11a3fd is credited as different scope. Live canonical archive checked at 359a2466120d199e401a7480637b1417e1666487; exact commit query “normal-crossing conductor” found no match. Fresh current/rolling 90-day and older searches screened fixed-center PI orders, conductor congruence, Azumaya local splitting, normal-crossing deformation and adjacent order moduli. No exact same-center coordinate-conductor quotient-preserving transfer located; external priority and peer review remain provisional.

## Fidelity boundaries

No arbitrary fixed generic Brauer comparison for all higher-dimensional orders; no unrestricted singular/noncoordinate denominator deformation; no actually ramified class at finite support; no infinite fixed-class formal tower; no global module or discriminant ideal equality. The method counterexample is expressly not a fiber nonexistence result. The coordinate theorem changes a split template by a flat local self-map; it preserves its entire finite quotient and laws, not necessarily its unrestricted module. Trace laws of finite orders are scalar-valued by normality, and their ideal images are compared only on the prescribed quotient.

## Build status

Final exact 36,498-byte source independently received full manuscript fidelity PASS from Jordan, including the stable DVR lattice argument. The pinned predecessor was directly verified on GitHub at the specified immutable commit. The parent ran two clean pdfTeX passes, produced ten pages, and visually inspected every rendered page. No warning or overfull box was reported. No external expert acceptance or Lean proof is claimed.
