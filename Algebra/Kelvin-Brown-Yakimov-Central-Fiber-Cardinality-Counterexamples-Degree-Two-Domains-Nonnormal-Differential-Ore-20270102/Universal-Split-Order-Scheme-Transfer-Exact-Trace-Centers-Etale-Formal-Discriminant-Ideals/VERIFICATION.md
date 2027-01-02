# Verification record

Candidate theorem independently audited by two separate mathematical reviewers before manuscript drafting; both passed.

## Exact inputs

- Original transfer paper pinned at commit 614338ebf4c72dc7dc3d98356f3ad5d5a9c6ffee, file Universal-Split-Order-Domain-Transfer-Exact-Central-Fibers-And-Trace-Profiles/paper.tex. Its stated scope stops at closed points, not global scalar rings or nonreduced trace fibers.
- Original discriminant scheme paper pinned at 88686c44dbf63193e648012325dc0b4170ebc377, Pointed-Pfaffian-Discriminants-Exact-DVR-And-Pinched-Valuation-Gaps/paper.tex.
- Direct source Strano Section 2, not misnumbered Proposition 5.7, proves representability and smoothness of Isom. Stacks Tag 07M7 explicitly gives an étale neighborhood B→B' with B'/JB'≅B/J lifting a given point of a smooth affine B-algebra.
- Brown–Yakimov arXiv1702.04305v4 Eq2.2 trace ring and §2.3 discriminant definitions; Procesi2011.04909v1 Thm2.18 coefficient identities.

## Independent checks

1. Entropic cold reconstruction (05:06 UTC) passed exact global coefficient equality by the estimate c_j(F(a))−c_j^ord(a)∈w^(L−j)t B for L≥max(3,n), including all denominator vanishing loci. Ordinary coefficient interpolation yields D_A⊗B exactly; no normalization substitutions.
2. Scalar intersection of T with generic center commutes with flat base change, via finite commutator-kernel argument, so actual Z(T_R) equals Z(T_A)⊗B. Both distinguished scalar subalgebras preserved across all thickenings because B/t^r is C-flat; no intrinsic-center base-change assumption.
3. Flat étale/Henselian splitting lift with controlled congruence identifies full A and T lattices, even where w vanishes, because w remains regular after flat extension. Difference of comparison map and inverse lands in w^(L−1)tM_n⊂tA. One compatible splitting gives all t^r sections.
4. Jordan independent discriminant audit passed and strengthened local completion comparison to global étale neighborhood plus splitting of D(J), jointly faithfully flat. Ordinary determinant interpolation (not polarization) proves ideal extension in any characteristic, including two. Modified determinants likewise. Actual ideals descend in common scalar rings D and Z, and in C/B for C-valued reduced trace. Original order-list ideals over distinguished scalar rings also compare by same argument.
5. n=1 trivial; normality equivalence by retraction, no local freeness of original order or normality needed. Output generic domain follows from explicit Ore construction and w,t invertibility in generic fraction.

## Prior-art scope

Dreamer direct archive/main and rolling90-day/older screen found adjacent PI discriminant and arithmetic work but not this bridge. An additional targeted 90-day search for PI order domain transfer, trace-center discriminant ideals and Azumaya denominator deformation, plus older keywords, returned Brown–Yakimov, classical Azumaya lifting, and recent Ait Mohamed arXiv2612.13493v1 (Dec 8 2026, Thm B). Ait Mohamed computes discriminant and Brauer ramification in a prescribed quantized-Weyl Ore family; it does not give arbitrary split-order transfer preserving full trace scalar algebras and ideals. This is a bounded search, not an external originality certificate.

The 29,013-byte draft received an independent final mathematical fidelity PASS; the parent changed formatting only, compiled the final LaTeX twice with no unresolved references or overfull boxes, and visually inspected all eight pages. The manifest records the delivered files. No claim of formal Lean or external peer review. No numerical diagnostics substitute for the proof.

