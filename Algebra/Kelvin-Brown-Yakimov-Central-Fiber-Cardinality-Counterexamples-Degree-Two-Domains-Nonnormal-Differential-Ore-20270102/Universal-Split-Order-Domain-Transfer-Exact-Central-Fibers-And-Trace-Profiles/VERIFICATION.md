# Verification record

## Exact statement

Generically split prime affine PI finite order A over its affine domain center C, algebraically closed k arbitrary characteristic. A finite-over-center affine PI domain R, same degree, over polynomial/Laurent-localized center B admits a C-algebra retraction B→C recovering A as entire central specialization. Hence simultaneous closed fibers; actual trace-point partitions and all integer multiplicity rows correspond. Normality iff normality. No fixed-center, nonsplit-original, trace-scheme, or generic-Brauer preservation claim.

## Analytic checks

- Denominator sandwich w M_n(C)⊂A⊂w^-1 M_n(C) established without requiring w a unit at closed points.
- Ambient tensor Weyl and quantum tori free Azumaya domains by PBW, closed matrix fibers and scalar extensions; after substitution and inverting wt, domain recovered. Base-change algebra is free and so embeds.
- Explicit split quotient modulo w³t works over nonreduced arbitrary coefficients: diagonal projections using distinct k eigenvalues and shift/derivative operators yield matrix units, including small characteristic.
- Lift all matrix units preserving identity, localize determinant already unit modulo t, basis products error w³t; two w^-1 denominators leave twM inside tA_B. Exact reduction and unital algebra closure verified.
- Center B without C normality: F fixes scalar matrices; generic scalar criterion + flat base change of ordinary commutator kernel. No integral-closure assumption substituted.
- B/t polynomial/Laurent over C, retraction fixed coordinate choice works all points simultaneously. B normal implies C normal by applying retraction to a/b integral over C.
- Normalization finite and birational, ̅B/t a domain with w nonzero; both reduced coefficient sides integral, equality after inverting w descends. Interpolation gives coefficients over normalization for combinations of A elements then specialization at same auxiliary scalar values.
- Coefficient partition lemma: trace ring generated centrally, coefficient polynomials interpolated over infinite k show trace-closure. For central z, polynomial (T−z)^n distinguishes scalar values in every characteristic. Actual trace contractions exactly normalization coefficient classes, even duplicate fused branches. Braun identity lifts give integer root exponents d_i a_i, not reduced trace values.

## Prior and external status

Braun 1985 and Brown–Yakimov 2018 directly credited for multiplicity formula. OpenAI's September 24, 2026 preprint, §3 Lemma 3.1, directly checked in official repository; matrix lifts to symbol division algebras for rank and rational-formula evaluation, not integral order/fiber/trace transfer. It credits Ivanyos–Qiao–Subrahmanyam 1508.00690v2 §§4.3,5.2 and 1512.03531v6 §4; both cited as related. Targeted older and rolling-90-day queries through January 2, 2027 found no exact combined theorem. This is not a proof of originality.

Analytic proof is the verification basis; no computational proof or Lean formalization asserted. Independent cold reconstruction and final 22,973-byte TeX fidelity PASS (two distinct trace-branch proofs: coefficient-partition and common simple/support; third cold reviewer independently checked the full nonnormal deformation). Root checked the complete argument and final source. The original frozen TeX SHA-256 is 5c0e328abb07335d2d5d6b34de994216b720d7080dbde3646a2fce773a8076cd; final edits are citation to the threshold predecessor and font/section-label portability only. Final TeX SHA-256 5d6c2c0389742e910a85ad6d5795130ab3aa870087effc3f9f7ac745cef1ba03 and PDF SHA-256 c0e4e3ed618cffc0e3b19b7db28c0db7e62f86dbd64a6122ebfe637e0428a21e. Six-page PDF built twice with no warnings or overflow; all pages rendered and inspected. Direct OpenAI immutable a2bbc6fd79ca59f967fa6599169d1e688ca75185 section source (blob 16974b03d7f35e6fec8b7445f5334cc2780dc7f1) independently inspected, explicitly only matrix element lifts and rational evaluation, not the transfer here. The denominator deformation precursor is credited at 07ad4f8bbca5ad310bb018edf488d227408bdb2c. No external peer acceptance claimed.
