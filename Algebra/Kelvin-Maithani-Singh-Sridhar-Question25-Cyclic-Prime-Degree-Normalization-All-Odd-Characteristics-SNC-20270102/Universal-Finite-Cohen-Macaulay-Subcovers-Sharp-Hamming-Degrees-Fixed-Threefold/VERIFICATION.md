# Verification record

Date January 2, 2027. Internally verified mathematical proof; external priority provisional.

## Exact proof notes

1. Main exact proof 24,475 UTF-8 bytes. Jordan-Diagnostic independently gave FULL PASS. Root reconstructed the grade, AS torsor and universal extension argument, requested independent challenge. Checks include:
   - geometric free constant-group action on the complement, localization of invariants and finite étale quotient;
   - finite commutative CM horizontal local factors free over regular C by parameters, preserving grade at the removed locus, including nilpotents and no quotient-first CM assumption;
   - Hartogs equality Γ(U_B,O)=B_j and connectedness, H¹(U_B,O)=0, henselian Artin–Schreier surjectivity, absence of nontrivial p-group monodromy;
   - actual S-algebra map from the section to A, exact |H| choices, injectivity, freeness over A, every horizontal generic component and separable degree divisibility;
   - Hamming parity-check min distance, exact rank and degree, all primes p and a≥2; separated-coordinate version;
   - root-of-free-order small CM algebra under F-finiteness and optimal separable enlargement;
   - explicit p=2 Koszul chain map with multiplier xyz, fixed socle class, scalar summands vanish on H²;
   - cyclic Frobenius factorization through free F at all localizations, F-finite purely inseparable CM cover, no assertion of full F-nilpotence or finite cover in non-F-finite case.
2. General quotient and original MSS source appendix exact 7,047 bytes. Root and Jordan-Diagnostic independently reconstructed FULL PASS (explicit characteristic p and commutative B wording clarified in final source). This generalizes fixed-locus proof to arbitrary regular finite cover with p-group fixed loci of codimension≥3, extends to a normal prime-to-p complement (no regularity/free-over-cover claim for A^N), and proves exact MSS Remark2.3/2.4 universal degree statement after algclosed coefficient extension and completion.
3. Fixed threefold and normal CM cover refinement exact 11,615 bytes. Jordan-Diagnostic and Odd independently gave FULL PASS; root reconstructed the entire proof. Checks include independent simple-pole Artin–Schreier characters, rank p^s finite free complete intersection, R1 via each Eisenstein local factor plus étale remaining factors, complete local domain and S2, triple-independent forms and exact fixed-locus support, actual punctured quotient, universal CM containment for merely normal CM A, exact pro-p quotient and Frobenius-fixed local cohomology via AS, and no same-rank word bound or free-over-singular-A assertion.
4. Integrated exact 43,053-byte source includes all three proofs with scope clarifications. Jordan and Odd independently reviewed the entire integrated mathematical source and gave FULL PASS. Final PDF source differs only in bibliographic and typography adjustments; exact local source size 43,236 bytes. Two pdfTeX passes succeeded; the director visually inspected all 11 pages. Manifest binds the final source and PDF.

## Prior and source gate

- MSS primary arXiv:2511.19800v3 was directly read, Theorem2.2 and Remarks2.3/2.4. They already state existence of small CM algebra T and non-CMness of S; those are explicitly credited and not claimed new. Their diagonal invariant examples have independent fixed-block codimension ≥3. The new theorem says every completed finite CM horizontal factor must contain that actual regular cover and exactly quantifies its minimum degree.
- Kemper 1999 linear modular bireflection obstruction, Bhatt 2014 small CM algebra nonexistence via Witt cohomology, Carvajal–Rojas 2018 Claim5.2.5 (Liedtke observation) on AS fixed cohomology, Dao–Maddox–Pandey 2024 purely inseparable F-nilpotence permanence, Ando arXiv:2608.17879v2 December15 2026 perfection as big CM, Ajit–Lee et al. arXiv:2611.00204v1 adjacent AS torsor applications, classical Hamming code credited. No classical ingredient asserted novel.
- Direct Stacks tags 03BM, 07S7, 0AVZ, 0A3J/0A3K, 03VD, 00N7 and 0EC0 cover the quotient, depth, AS, monodromy, systems-of-parameters and Kunz steps.
- Canonical actual main read at 0604234434a9d381c2371192ffe8e9dc45aa7387, compared with c3f2e12f57627529d390ecda01894fe7ab527ebf; six intervening commits, relevant algebra additions independent hypergrid and unramified mixed char2, no matching CM-degree theorem. Local-inertia and elementary-abelian enlargement exact dual-audited companions credited as previous results; no duplicate claim of earlier radical bound or no-free-order theorem.
- Rolling Oct4–Jan2 and older searches on finite CM algebra separable degree, p-group torsors, modular invariants, Hamming codes, and Frobenius weak F-nilpotence located adjacent primary literature noted above, no exact universal subcover/minimal degree/Hamming saturation theorem; refreshed fixed-threefold gate included Shimomoto–Tavanfar (2023) on small CM modules, not the finite algebra degree theorem. This is a novelty screen, not a priority certificate.

The p-group/Artin–Schreier argument and Hamming code are proved exactly; no finite computations are needed to establish the general theorem. All examples have checkable monic equations, group action, fixed supports, and explicit parity-check specification.
- Additional independent Matroid full audit of the main proof and fixed-threefold refinement; no weaker fixed-base hypothesis substituted. Explicit distinction between the regular-cover and singular CM-cover conclusions checked.
